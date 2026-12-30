#' Municipios creados después del Censo 2020
#'
#' Los nueve municipios que aparecen en el Marco Geoestadístico de
#' diciembre de 2025 y no en el Censo 2020, con el municipio o los
#' municipios de los que se separaron. Sirve para llevar datos con la
#' geografía nueva a la de 2020, o al revés, saber qué municipios de 2020
#' perdieron territorio.
#'
#' @format Un data frame con una fila por par municipio nuevo y municipio de
#'   origen:
#' \describe{
#'   \item{cvegeo_nuevo, nombre_nuevo}{Clave y nombre del municipio nuevo.}
#'   \item{cvegeo_origen, nombre_origen}{Clave y nombre del municipio de 2020 del que se separó.}
#'   \item{pct_superficie}{Porcentaje de la superficie del municipio nuevo que salió de ese origen.}
#' }
#' San Felipe, en Baja California, se formó con partes de Mexicali y de
#' Ensenada; Juan José Ríos, en Sinaloa, con partes de Ahome, Guasave, El
#' Fuerte y Sinaloa. El primer origen de cada uno es el que tenía a su
#' cabecera.
#' @source INEGI, Marco Geoestadístico, 2020 y diciembre de 2025: los
#'   orígenes salen de cruzar los polígonos de los dos.
#' @examples
#' cambios_municipales
"cambios_municipales"

#' Llevar claves municipales a la geografía de 2020
#'
#' Reemplaza las claves de municipios creados después del Censo 2020 por la
#' del municipio del que se separaron, para unir datos recientes (como la
#' Encuesta Intercensal 2025 o el Marco Geoestadístico 2025) con tablas de
#' 2020. Cuando un municipio nuevo salió de varios, se usa el primero y se
#' avisa, porque sus datos no se pueden repartir sin más información.
#'
#' @param x Claves municipales de cinco dígitos.
#' @param mensajes Si es `TRUE`, dice cuántas claves cambió.
#' @return Las claves, con las de municipios nuevos reemplazadas.
#' @examples
#' a_municipios_2020(c("09007", "24059", "25020"))
#' @export
a_municipios_2020 <- function(x, mensajes = TRUE) {
  x <- rellenar(x, 5)
  cm <- territorioMX::cambios_municipales
  primero <- cm[!duplicated(cm$cvegeo_nuevo), ]
  i <- match(x, primero$cvegeo_nuevo)
  cambia <- !is.na(i)
  if (any(cambia)) {
    nuevos <- unique(x[cambia])
    x[cambia] <- primero$cvegeo_origen[i[cambia]]
    txt <- paste0("Reemplac\u00e9 ", sum(cambia), pl(sum(cambia), " clave", " claves"), " de ", length(nuevos),
                  pl(length(nuevos), " municipio creado", " municipios creados"), " despu\u00e9s de 2020.")
    avisar(mensajes, "v" = "{txt}")
    dobles <- intersect(nuevos, cm$cvegeo_nuevo[duplicated(cm$cvegeo_nuevo)])
    if (length(dobles)) {
      txt <- lista(cm$nombre_nuevo[match(dobles, cm$cvegeo_nuevo)])
      avisar(mensajes, "!" = "{txt} sali\u00f3 de m\u00e1s de un municipio: lo asign\u00e9 al primero de {.code cambios_municipales}.")
    }
  }
  x
}
