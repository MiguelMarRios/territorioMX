#' Estados de México
#'
#' Las 32 entidades federativas, con su clave del INEGI, su nombre de uso
#' común, su nombre oficial, sus abreviaturas y su población en 2020.
#'
#' @format Un data frame de 32 filas:
#' \describe{
#'   \item{cve_ent}{Clave de la entidad, de dos dígitos: `"01"` a `"32"`.}
#'   \item{nombre_estado}{Nombre de uso común, como "Coahuila" o "Veracruz".}
#'   \item{nombre_oficial}{Nombre oficial, como "Coahuila de Zaragoza".}
#'   \item{abreviatura}{Abreviatura del INEGI, como "Coah.".}
#'   \item{sigla}{Sigla en mayúsculas, como "COAH".}
#'   \item{poblacion}{Población total en 2020.}
#' }
#' @source INEGI, Censo de Población y Vivienda 2020, por medio del paquete
#'   mxmaps de Diego Valle-Jones.
#' @seealso [municipios], [nombres_estados()]
#' @examples
#' head(estados)
"estados"

#' Municipios de México
#'
#' Los 2,469 municipios y alcaldías del Censo 2020, con sus claves del INEGI
#' y su población. Es la tabla de referencia de todo el paquete.
#'
#' Los nueve municipios creados después de 2020 no aparecen aquí: están en
#' [cambios_municipales] y [a_municipios_2020()] los lleva a su municipio de
#' origen. En
#' Oaxaca, 20318 y 20319 se llaman los dos "San Pedro Mixtepec": para ellos
#' sólo sirve la clave.
#'
#' @format Un data frame de 2,469 filas:
#' \describe{
#'   \item{cve_ent}{Clave de la entidad, de dos dígitos.}
#'   \item{nombre_estado}{Nombre de uso común del estado.}
#'   \item{cve_mun}{Clave del municipio dentro de su estado, de tres dígitos.}
#'   \item{cvegeo}{Clave geoestadística completa, de cinco dígitos: la unión de
#'     `cve_ent` y `cve_mun`. Es la que sirve para unir tablas.}
#'   \item{nombre_municipio}{Nombre del municipio.}
#'   \item{poblacion}{Población total en 2020.}
#' }
#' @source INEGI, Censo de Población y Vivienda 2020, por medio del paquete
#'   mxmaps de Diego Valle-Jones.
#' @seealso [estados], [nombres_municipios()]
#' @examples
#' municipios[municipios$nombre_municipio == "Benito Juárez", ]
"municipios"
