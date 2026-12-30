# Genera data/estados.rda y data/municipios.rda.
# Fuente: INEGI, Censo de Poblacion y Vivienda 2020, en la tabla df_mxmunicipio_2020
# del paquete mxmaps (Diego Valle-Jones, licencia BSD-3).
# Uso: Rscript data-raw/territorios.R ruta/a/mxmaps
ruta <- commandArgs(TRUE)[1]
e <- new.env()
load(file.path(ruta, "data/df_mxmunicipio_2020.RData"), e)
m <- as.data.frame(e$df_mxmunicipio_2020)
m <- m[order(m$region), ]
municipios <- data.frame(
  cve_ent = m$state_code,
  nombre_estado = enc2utf8(m$state_name),
  cve_mun = m$municipio_code,
  cvegeo = m$region,
  nombre_municipio = enc2utf8(m$municipio_name),
  poblacion = as.integer(m$pop)
)
s <- unique(m[c("state_code", "state_name", "state_name_official", "state_abbr", "state_abbr_official")])
estados <- data.frame(
  cve_ent = s$state_code,
  nombre_estado = enc2utf8(s$state_name),
  nombre_oficial = enc2utf8(s$state_name_official),
  abreviatura = s$state_abbr_official,
  sigla = s$state_abbr,
  poblacion = as.integer(tapply(municipios$poblacion, municipios$cve_ent, sum)[s$state_code])
)
row.names(estados) <- row.names(municipios) <- NULL
stopifnot(nrow(estados) == 32, nrow(municipios) == 2469, !anyDuplicated(municipios$cvegeo),
          all(nchar(municipios$cvegeo) == 5), sum(municipios$cve_ent == "09") == 16)
save(estados, file = "data/estados.rda", compress = "xz")
save(municipios, file = "data/municipios.rda", compress = "xz")
