#' Revisar y corregir claves del INEGI
#'
#' Las claves geoestadísticas pierden sus ceros iniciales cuando se leen como
#' números: la clave `"09015"` (Cuauhtémoc, Ciudad de México) se vuelve
#' `9015`. Estas funciones devuelven las claves con el largo correcto y
#' revisan que existan.
#'
#' `formatear_cve_ent()` devuelve claves de dos dígitos y `formatear_cvegeo()`
#' de cinco. `es_cve_ent()` y `es_cvegeo()` dicen si cada clave existe.
#'
#' @param x Claves, como texto o como números.
#' @param mensajes Si es `TRUE`, avisa cuántas claves no existen.
#' @return `formatear_*()` devuelve un vector de texto, con `NA` donde la clave
#'   no existe. `es_*()` devuelve un vector lógico.
#' @seealso [as_nombre_municipio()] para pasar de clave a nombre.
#' @examples
#' formatear_cvegeo(c(9015, 1001, "15106"))
#' formatear_cve_ent(c(9, "9", "09", 33))
#' es_cvegeo(c("09015", "09999"))
#' @name claves
NULL

rellenar <- function(x, largo) {
  if (is.factor(x)) x <- as.character(x)
  if (is.numeric(x)) {
    entera <- !is.na(x) & x == round(x) & x >= 0
    out <- ifelse(entera, formatC(x, width = largo, flag = "0", format = "d", big.mark = ""), NA_character_)
  } else {
    out <- trimws(as.character(x))
    ok <- !is.na(out) & grepl("^[0-9]+$", out) & nchar(out) <= largo
    out <- ifelse(ok, formatC(out, width = largo, flag = "0"), NA_character_)
    out <- gsub(" ", "0", out, fixed = TRUE)
  }
  out
}

revisar_claves <- function(x, largo, validas, que, mensajes) {
  out <- rellenar(x, largo)
  out[!out %in% validas] <- NA
  malas <- !es_vacio(x) & is.na(out)
  if (any(malas)) {
    n <- sum(malas); muestra <- lista(x[malas])
    txt <- paste(n, pl(n, "clave de", "claves de"), que, pl(n, "no existe en el cat\u00e1logo y qued\u00f3", "no existen en el cat\u00e1logo y quedaron"), "como NA:")
    avisar(mensajes, "!" = "{txt} {muestra}")
  }
  out
}

#' @rdname claves
#' @export
formatear_cve_ent <- function(x, mensajes = TRUE) {
  revisar_claves(x, 2, territorioMX::estados$cve_ent, "estado", mensajes)
}

#' @rdname claves
#' @export
formatear_cvegeo <- function(x, mensajes = TRUE) {
  revisar_claves(x, 5, territorioMX::municipios$cvegeo, "municipio", mensajes)
}

#' @rdname claves
#' @export
es_cve_ent <- function(x) !is.na(formatear_cve_ent(x, mensajes = FALSE))

#' @rdname claves
#' @export
es_cvegeo <- function(x) !is.na(formatear_cvegeo(x, mensajes = FALSE))
