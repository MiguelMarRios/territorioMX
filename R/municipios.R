# Devuelve el cvegeo de cada municipio, el paso y si quedó ambiguo
encontrar_municipios <- function(x, estado) {
  m <- territorioMX::municipios
  n <- length(x)
  txt <- as.character(x)
  if (is.null(estado)) {
    ent <- rep(NA_character_, n)
  } else {
    if (length(estado) == 1) estado <- rep(estado, n)
    if (length(estado) != n) cli::cli_abort("{.arg estado} debe tener largo 1 o el mismo largo que {.arg x}.")
  }
  # Cada combinación de municipio y estado se resuelve una sola vez
  llave <- if (is.null(estado)) txt else paste(txt, as.character(estado), is.na(txt), is.na(estado), sep = "\r")
  u <- !duplicated(llave)
  if (!all(u)) {
    r <- encontrar_municipios(x[u], if (is.null(estado)) NULL else estado[u])
    return(lapply(r, `[`, match(llave, llave[u])))
  }
  if (!is.null(estado)) {
    ent <- encontrar_estados(estado)$cve_ent
  }
  out <- rep(NA_character_, n); paso <- rep(NA_character_, n); ambiguo <- rep(FALSE, n)
  cod <- !es_vacio(txt) & grepl("^\\s*[0-9]{4,5}\\s*$", txt)
  out[cod] <- formatear_cvegeo(txt[cod], mensajes = FALSE); paso[cod & !is.na(out)] <- "clave"
  llaves <- list(correcto = m$nombre_municipio, texto = normalizar(m$nombre_municipio),
                 esqueleto = esqueleto(m$nombre_municipio))
  buscar <- list(correcto = txt, texto = normalizar(txt), esqueleto = esqueleto(txt))
  grupos <- split(seq_len(n), ifelse(is.na(ent), "", ent))
  for (gi in seq_along(grupos)) {
    g <- names(grupos)[gi]
    i <- grupos[[gi]]
    filas <- if (nzchar(g)) which(m$cve_ent == g) else seq_len(nrow(m))
    for (k in names(llaves)) {
      p <- i[is.na(out[i]) & !ambiguo[i] & !es_vacio(txt[i]) & !cod[i]]
      if (!length(p)) break
      for (j in p) {
        h <- filas[llaves[[k]][filas] == buscar[[k]][j]]
        if (length(h) == 1) { out[j] <- m$cvegeo[h]; paso[j] <- k }
        if (length(h) > 1) ambiguo[j] <- TRUE
      }
    }
    p <- i[is.na(out[i]) & !ambiguo[i] & !es_vacio(txt[i]) & !cod[i]]
    for (j in p) {
      h <- filas[startsWith(llaves$texto[filas], paste0(buscar$texto[j], " "))]
      if (length(h) == 1) { out[j] <- m$cvegeo[h]; paso[j] <- "inicio" }
      if (length(h) > 1) ambiguo[j] <- TRUE
    }
    p <- i[is.na(out[i]) & !ambiguo[i] & !es_vacio(txt[i]) & !cod[i]]
    if (length(p) && nzchar(g)) {
      j <- parecido(buscar$texto[p], llaves$texto[filas], 0.2)
      out[p] <- m$cvegeo[filas[j]]; paso[p][!is.na(j)] <- "aproximado"
    }
  }
  if (!is.null(estado)) {
    otro <- cod & !is.na(out) & !is.na(ent) & substr(out, 1, 2) != ent
    out[otro] <- NA; paso[otro] <- NA
  }
  list(cvegeo = out, paso = paso, ambiguo = ambiguo, sin_estado = is.na(ent))
}

formato_municipio <- function(cvegeo, formato) {
  m <- territorioMX::municipios
  col <- switch(formato, nombre = "nombre_municipio", clave = "cvegeo")
  m[[col]][match(cvegeo, m$cvegeo)]
}

#' Limpiar nombres de municipios
#'
#' Corrige nombres de municipios y alcaldías escritos en mayúsculas, sin
#' acentos, con abreviaturas o con errores de escritura, y los devuelve como
#' aparecen en el catálogo del INEGI o como clave.
#'
#' En México hay 229 municipios que comparten nombre con otro; hay siete
#' "Benito Juárez". Por eso conviene dar el `estado`. Sin él, los nombres
#' repetidos quedan como `NA` y la función avisa cuáles son. Las coincidencias
#' aproximadas sólo se buscan cuando se conoce el estado.
#'
#' Pasos, en orden: claves numéricas, nombres ya correctos, coincidencias sin
#' acentos ni signos, coincidencias sin palabras que suelen sobrar ("de",
#' "San", "Heroica", "Alcaldía"…), nombres incompletos que sólo pueden ser
#' uno ("Naucalpan" por "Naucalpan de Juárez") y, con estado, coincidencias
#' aproximadas.
#'
#' @param x Vector con nombres de municipios o claves de cinco dígitos.
#' @param estado Estado de cada municipio, en cualquier forma que acepte
#'   [limpiar_estados()]. Puede tener largo 1 o el de `x`.
#' @param formato `"nombre"` o `"clave"` (cvegeo de cinco dígitos).
#' @param mensajes Si es `TRUE`, explica qué hizo.
#' @return Un vector de texto del mismo largo que `x`.
#' @seealso [validar_municipios()], [completar_territorio()]
#' @examples
#' limpiar_municipios(c("CUAUHTEMOC", "Gustavo A Madero", "Alvaro Obregon"), estado = "CDMX")
#' limpiar_municipios(c("Toluca", "Metepec", "Naucalpan"), estado = "Edomex", formato = "clave")
#'
#' # Sin estado, los nombres repetidos no se pueden resolver
#' limpiar_municipios(c("Benito Juarez", "Ecatepec de Morelos"))
#' @export
limpiar_municipios <- function(x, estado = NULL, formato = c("nombre", "clave"), mensajes = TRUE) {
  formato <- match.arg(formato)
  r <- encontrar_municipios(x, estado)
  out <- formato_municipio(r$cvegeo, formato)
  if (isTRUE(mensajes)) {
    clave_u <- paste(x, if (is.null(estado)) "" else estado)
    u <- !duplicated(clave_u) & !es_vacio(x)
    cambio <- u & r$paso %in% c("clave", "texto", "esqueleto", "inicio", "aproximado")
    aprox <- u & r$paso %in% "aproximado"
    amb <- u & r$ambiguo & is.na(r$cvegeo)
    falta <- u & is.na(r$cvegeo) & !r$ambiguo
    txt <- paste("Revisando", sum(u), pl(sum(u), "municipio distinto.", "municipios distintos."))
    avisar(TRUE, "i" = "{txt}")
    if (any(cambio)) {
      n <- sum(cambio); muestra <- lista(paste(x[cambio], "\u2192", formato_municipio(r$cvegeo[cambio], "nombre")))
      txt <- paste(pl(n, "Se corrigi\u00f3", "Se corrigieron"), n)
      avisar(TRUE, "v" = "{txt}: {muestra}")
    }
    if (any(aprox)) {
      txt <- paste(sum(aprox), pl(sum(aprox), "se encontr\u00f3 por parecido de escritura. Rev\u00edsalo.", "se encontraron por parecido de escritura. Rev\u00edsalos."))
      avisar(TRUE, "!" = "{txt}")
    }
    if (any(amb)) {
      n <- sum(amb); muestra <- lista(x[amb])
      txt <- paste(n, pl(n, "nombre existe", "nombres existen"), "en m\u00e1s de un estado:")
      avisar(TRUE, "x" = "{txt} {muestra}. Indica {.arg estado}.")
    }
    if (any(falta)) {
      n <- sum(falta); muestra <- lista(x[falta])
      txt <- paste(pl(n, "No se reconoci\u00f3", "No se reconocieron"), n)
      avisar(TRUE, "x" = "{txt}: {muestra}")
      if (is.null(estado)) avisar(TRUE, "i" = "Con {.arg estado} tambi\u00e9n se buscan errores de escritura.")
    }
    if (!any(cambio | amb | falta)) avisar(TRUE, "v" = "Todos los municipios ya estaban bien escritos.")
  }
  out
}

#' Revisar nombres de municipios
#'
#' Revisa sin cambiar nada y avisa de cada tipo de problema.
#'
#' @inheritParams limpiar_municipios
#' @return De forma invisible, un vector lógico: `TRUE` para cada nombre que
#'   ya estaba escrito como en el catálogo.
#' @seealso [limpiar_municipios()] para corregirlos.
#' @examples
#' validar_municipios(c("Coyoacán", "COYOACAN", "Tlalpan", "Springfield"), estado = "CDMX")
#' @export
validar_municipios <- function(x, estado = NULL, mensajes = TRUE) {
  r <- encontrar_municipios(x, estado)
  validar(x, territorioMX::municipios$nombre_municipio, r$cvegeo, formato_municipio(r$cvegeo, "nombre"),
          "municipio", "limpiar_municipios", mensajes)
}
