#' Convertir entre nombres y claves
#'
#' Atajos para pasar de nombre a clave y de clave a nombre, sin mensajes. Los
#' nombres se limpian antes de buscarlos.
#'
#' @param x Nombres o claves.
#' @param estado Para municipios, el estado de cada uno. Ver [limpiar_municipios()].
#' @return Un vector de texto del mismo largo que `x`.
#' @examples
#' as_cve_ent(c("Oaxaca", "edomex"))
#' as_nombre_estado(c(9, "15"))
#' as_cvegeo("Toluca", estado = "México")
#' as_nombre_municipio(c(15106, "09015"))
#' @name convertir
NULL

#' @rdname convertir
#' @export
as_cve_ent <- function(x) limpiar_estados(x, "clave", mensajes = FALSE)

#' @rdname convertir
#' @export
as_nombre_estado <- function(x) limpiar_estados(x, "nombre", mensajes = FALSE)

#' @rdname convertir
#' @export
as_cvegeo <- function(x, estado = NULL) limpiar_municipios(x, estado, "clave", mensajes = FALSE)

#' @rdname convertir
#' @export
as_nombre_municipio <- function(x, estado = NULL) limpiar_municipios(x, estado, "nombre", mensajes = FALSE)

#' Listas de estados y municipios
#'
#' `nombres_estados()` devuelve los 32 estados. `nombres_municipios()` devuelve
#' los municipios de uno o varios estados, o todos. `ubicar_municipios()` dice
#' en qué estado está cada municipio.
#'
#' @param estado Uno o varios estados, en cualquier forma que acepte
#'   [limpiar_estados()]. Con `NULL`, todos.
#' @param x Claves de municipio (cvegeo) o nombres.
#' @return Un vector de texto.
#' @examples
#' nombres_estados()
#' nombres_municipios("CDMX")
#' ubicar_municipios(c("09015", "15106"))
#' @export
nombres_estados <- function() territorioMX::estados$nombre_estado

#' @rdname nombres_estados
#' @export
nombres_municipios <- function(estado = NULL) {
  m <- territorioMX::municipios
  if (is.null(estado)) return(m$nombre_municipio)
  e <- as_cve_ent(estado)
  if (anyNA(e)) cli::cli_abort("No se reconoce el estado {.val {estado[is.na(e)]}}.")
  m$nombre_municipio[m$cve_ent %in% e]
}

#' @rdname nombres_estados
#' @export
ubicar_municipios <- function(x) {
  k <- as_cvegeo(x)
  territorioMX::municipios$nombre_estado[match(k, territorioMX::municipios$cvegeo)]
}
