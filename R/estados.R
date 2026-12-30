alias_estados <- c(
  "distrito federal" = "09", "df" = "09", "d f" = "09", "cdmx" = "09", "cd mx" = "09",
  "ciudad de mexico" = "09", "cd de mexico" = "09",
  "estado de mexico" = "15", "edomex" = "15", "edo mex" = "15", "edo de mexico" = "15",
  "mexico" = "15", "mex" = "15",
  "veracruz llave" = "30", "michoacan" = "16", "coahuila" = "05",
  "queretaro de arteaga" = "22", "qroo" = "23", "q roo" = "23", "bcs" = "03", "bc" = "02",
  "baja california norte" = "02", "nl" = "19", "slp" = "24", "chis" = "07"
)

tabla_estados <- function() {
  e <- territorioMX::estados
  llaves <- c(normalizar(e$nombre_estado), normalizar(e$nombre_oficial),
              normalizar(e$abreviatura), normalizar(e$sigla), names(alias_estados))
  clave <- c(e$cve_ent, e$cve_ent, e$cve_ent, e$cve_ent, unname(alias_estados))
  unique(data.frame(llave = llaves, cve_ent = clave))
}

# Devuelve la clave de cada estado y el paso con que se encontró
encontrar_estados <- function(x) {
  t <- tabla_estados()
  e <- territorioMX::estados
  out <- rep(NA_character_, length(x)); paso <- rep(NA_character_, length(x))
  txt <- as.character(x)
  ok <- txt %in% e$nombre_estado
  out[ok] <- e$cve_ent[match(txt[ok], e$nombre_estado)]; paso[ok] <- "correcto"
  cod <- is.na(out) & !es_vacio(txt) & grepl("^\\s*[0-9]{1,2}\\s*$", txt)
  out[cod] <- formatear_cve_ent(txt[cod], mensajes = FALSE); paso[cod & !is.na(out)] <- "clave"
  n <- normalizar(txt)
  f <- is.na(out) & !es_vacio(txt) & n %in% t$llave
  out[f] <- t$cve_ent[match(n[f], t$llave)]; paso[f] <- "texto"
  f <- is.na(out) & !es_vacio(txt) & !cod
  if (any(f)) {
    j <- parecido(n[f], t$llave, 0.25)
    out[f] <- t$cve_ent[j]; paso[f][!is.na(j)] <- "aproximado"
  }
  list(cve_ent = out, paso = paso)
}

formato_estado <- function(cve, formato) {
  e <- territorioMX::estados
  col <- switch(formato, nombre = "nombre_estado", oficial = "nombre_oficial", clave = "cve_ent",
                abreviatura = "abreviatura", sigla = "sigla")
  e[[col]][match(cve, e$cve_ent)]
}

#' Limpiar nombres de estados
#'
#' Convierte nombres de estados escritos de muchas formas ("DF", "Edomex",
#' "QUERETARO", "Veracruz de Ignacio de la Llave", "Michoacan", "9") en un
#' solo formato. Avisa qué cambió y qué no pudo reconocer.
#'
#' Pasos, en orden: nombres ya correctos, claves numéricas, coincidencias
#' después de quitar acentos, mayúsculas y signos (incluye abreviaturas y
#' nombres antiguos como "Distrito Federal") y, al final, coincidencias
#' aproximadas para errores de escritura.
#'
#' "México" a secas se lee como el Estado de México, como hace el INEGI.
#'
#' @param x Vector con nombres o claves de estados.
#' @param formato Qué devolver: `"nombre"` (uso común, como "Coahuila"),
#'   `"oficial"` ("Coahuila de Zaragoza"), `"clave"` ("05"), `"abreviatura"`
#'   ("Coah.") o `"sigla"` ("COAH").
#' @param mensajes Si es `TRUE`, explica qué hizo.
#' @return Un vector de texto del mismo largo que `x`, con `NA` donde no se
#'   reconoció el estado.
#' @seealso [validar_estados()] para revisar sin cambiar nada.
#' @examples
#' limpiar_estados(c("DF", "edomex", "QUERETARO", "Veracruz de Ignacio de la Llave", "Michoacan"))
#' limpiar_estados(c("Nuevo Leon", "Yucatan"), formato = "clave")
#' @export
limpiar_estados <- function(x, formato = c("nombre", "oficial", "clave", "abreviatura", "sigla"), mensajes = TRUE) {
  formato <- match.arg(formato)
  r <- encontrar_estados(x)
  out <- formato_estado(r$cve_ent, formato)
  if (isTRUE(mensajes)) {
    u <- !duplicated(as.character(x)) & !es_vacio(x)
    total <- sum(u)
    cambio <- u & r$paso %in% c("clave", "texto", "aproximado")
    aprox <- u & r$paso %in% "aproximado"
    falta <- u & is.na(r$cve_ent)
    txt <- paste("Revisando", total, pl(total, "estado distinto.", "estados distintos."))
    avisar(TRUE, "i" = "{txt}")
    if (any(cambio)) {
      n <- sum(cambio); muestra <- lista(paste(x[cambio], "\u2192", formato_estado(r$cve_ent[cambio], "nombre")))
      txt <- paste(pl(n, "Se corrigi\u00f3", "Se corrigieron"), n)
      avisar(TRUE, "v" = "{txt}: {muestra}")
    }
    if (any(aprox)) {
      txt <- paste(sum(aprox), pl(sum(aprox), "se encontr\u00f3 por parecido de escritura. Rev\u00edsalo.", "se encontraron por parecido de escritura. Rev\u00edsalos."))
      avisar(TRUE, "!" = "{txt}")
    }
    if (any(falta)) {
      n <- sum(falta); muestra <- lista(x[falta])
      txt <- paste(pl(n, "No se reconoci\u00f3", "No se reconocieron"), n)
      avisar(TRUE, "x" = "{txt}: {muestra}")
    }
    if (!any(cambio) && !any(falta)) avisar(TRUE, "v" = "Todos los estados ya estaban bien escritos.")
  }
  out
}

#' Revisar nombres de estados
#'
#' Revisa sin cambiar nada y avisa de cada tipo de problema: nombres que no
#' coinciden con el catálogo, mayúsculas, falta de acentos y nombres que no se
#' reconocen.
#'
#' @inheritParams limpiar_estados
#' @return De forma invisible, un vector lógico: `TRUE` para cada nombre que
#'   ya estaba bien escrito.
#' @seealso [limpiar_estados()] para corregirlos.
#' @examples
#' validar_estados(c("Jalisco", "JALISCO", "Nuevo Leon", "Narnia"))
#' @export
validar_estados <- function(x, mensajes = TRUE) {
  validar(x, territorioMX::estados$nombre_estado, encontrar_estados(x)$cve_ent,
          formato_estado(encontrar_estados(x)$cve_ent, "nombre"), "estado", "limpiar_estados", mensajes)
}

validar <- function(x, correctos, clave, limpio, que, funcion, mensajes) {
  x <- as.character(x)
  bien <- x %in% correctos
  u <- !duplicated(x) & !es_vacio(x)
  mal <- u & !bien
  if (isTRUE(mensajes)) {
    if (!any(mal)) {
      txt <- if (sum(u) == 1) paste0("El ", que, " est\u00e1 bien escrito.") else paste0("Los ", sum(u), " ", que, "s distintos est\u00e1n bien escritos.")
      avisar(TRUE, "v" = "{txt}")
    } else {
      may <- mal & x == toupper(x) & grepl("[A-Z]", x)
      min <- mal & x == tolower(x) & grepl("[a-z]", x)
      tilde <- mal & !is.na(limpio) & chartr(acentos, sin_acentos, limpio) == x
      nada <- mal & is.na(clave)
      n <- sum(mal); muestra <- lista(x[mal])
      txt <- paste(n, pl(n, paste(que, "no coincide"), paste0(que, "s no coinciden")), "con el cat\u00e1logo:")
      avisar(TRUE, "!" = "{txt} {muestra}")
      if (any(may)) { m1 <- lista(x[may]); avisar(TRUE, "*" = "En may\u00fasculas: {m1}") }
      if (any(min)) { m2 <- lista(x[min]); avisar(TRUE, "*" = "En min\u00fasculas: {m2}") }
      if (any(tilde)) { m3 <- lista(x[tilde]); avisar(TRUE, "*" = "Sin acentos o sin e\u00f1e: {m3}") }
      if (any(nada)) { m4 <- lista(x[nada]); avisar(TRUE, "x" = "No se reconocen: {m4}") }
      avisar(TRUE, "i" = "Usa {.fn {funcion}} para corregirlos.")
    }
  }
  invisible(bien)
}
