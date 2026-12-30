candidatas <- list(
  cvegeo = c("cvegeo", "cve_geo", "clave_municipio", "cve_municipio", "clave_mun"),
  municipio = c("nombre_municipio", "municipio", "nom_mun", "alcaldia", "mun"),
  estado = c("nombre_estado", "estado", "entidad", "nom_ent", "cve_ent", "entidad_federativa", "ent")
)

columna <- function(data, dada, tipo) {
  if (!is.null(dada)) {
    if (!dada %in% names(data)) cli::cli_abort("La columna {.val {dada}} no est\u00e1 en {.arg data}.")
    return(dada)
  }
  n <- names(data)
  hit <- n[match(candidatas[[tipo]], tolower(n), nomatch = 0)]
  if (length(hit)) hit[1] else NULL
}

#' Completar una tabla con estado, municipio y claves
#'
#' Recibe una tabla que sólo trae el municipio, la clave o el estado, y le
#' agrega las columnas que falten: `cve_ent`, `nombre_estado`, `cve_mun`,
#' `cvegeo` y `nombre_municipio`. Así cualquier tabla queda lista para unirse
#' con otra o con un mapa.
#'
#' Si no le dices qué columnas usar, las busca por nombre: por ejemplo,
#' `municipio`, `nom_mun` o `alcaldia` para el municipio, y `estado`,
#' `entidad` o `nom_ent` para el estado. La clave tiene preferencia sobre el
#' nombre.
#'
#' @param data Un data frame.
#' @param municipio,estado,clave Nombres de las columnas con el municipio, el
#'   estado y la clave de cinco dígitos, como texto. Son opcionales.
#' @param poblacion Si es `TRUE`, agrega la población de 2020 del municipio o,
#'   si la tabla no trae municipios, del estado.
#' @param mensajes Si es `TRUE`, explica qué hizo.
#' @return `data` con las columnas nuevas al principio. Las columnas que ya
#'   existían con esos nombres se reemplazan por las del catálogo.
#' @examples
#' datos <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN", "Tlalpan"),
#'                     entidad = "Ciudad de Mexico", hogares = c(120, 85, 60))
#' completar_territorio(datos)
#'
#' casos <- data.frame(clave = c(15106, 9015), casos = 1:2)
#' completar_territorio(casos, clave = "clave", poblacion = TRUE)
#' @export
completar_territorio <- function(data, municipio = NULL, estado = NULL, clave = NULL,
                                 poblacion = FALSE, mensajes = TRUE) {
  if (!is.data.frame(data)) cli::cli_abort("{.arg data} debe ser un data frame.")
  cc <- columna(data, clave, "cvegeo")
  cm <- columna(data, municipio, "municipio")
  ce <- columna(data, estado, "estado")
  if (is.null(cc) && is.null(cm) && is.null(ce))
    cli::cli_abort(c("No encontr\u00e9 columnas de municipio, estado ni clave.",
                     "i" = "Ind\u00edcalas con {.arg municipio}, {.arg estado} o {.arg clave}."))
  m <- territorioMX::municipios
  if (!is.null(cc)) {
    avisar(mensajes, "i" = "Usando la clave de la columna {.field {cc}}.")
    k <- formatear_cvegeo(data[[cc]], mensajes = mensajes)
  } else if (!is.null(cm)) {
    txt <- if (is.null(ce)) cm else paste(cm, "y el estado de", ce)
    avisar(mensajes, "i" = "Usando la columna {txt}.")
    k <- limpiar_municipios(data[[cm]], if (is.null(ce)) NULL else data[[ce]], "clave", mensajes)
  } else {
    k <- NULL
  }
  if (!is.null(k)) {
    i <- match(k, m$cvegeo)
    nuevo <- m[i, c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio", if (poblacion) "poblacion")]
  } else {
    avisar(mensajes, "i" = "La tabla s\u00f3lo trae estados: uso la columna {.field {ce}}.")
    e <- limpiar_estados(data[[ce]], "clave", mensajes)
    s <- territorioMX::estados
    nuevo <- s[match(e, s$cve_ent), c("cve_ent", "nombre_estado", if (poblacion) "poblacion")]
  }
  row.names(nuevo) <- NULL
  viejo <- data[setdiff(names(data), names(nuevo))]
  out <- cbind(nuevo, viejo)
  agregadas <- setdiff(names(nuevo), names(data))
  if (length(agregadas)) {
    txt <- paste(agregadas, collapse = ", ")
    avisar(mensajes, "v" = "Columnas agregadas: {txt}.")
  }
  if (inherits(data, "tbl_df") && requireNamespace("tibble", quietly = TRUE)) out <- tibble::as_tibble(out)
  out
}
