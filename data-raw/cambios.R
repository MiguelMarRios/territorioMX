# Genera data/cambios_municipales.rda: municipios del Marco Geoestadístico de
# diciembre de 2025 que no están en el Censo 2020, con su municipio de origen
# y el porcentaje de su superficie que salió de cada uno. Los porcentajes se midieron
# cruzando los polígonos del Marco Geoestadístico 2020 y el de diciembre de 2025; el
# primer origen de cada municipio es el que tenía a la mayor parte de su población.
load("data/municipios.rda")
nuevo <- c("02007", "02007", "04013", "12082", "12083", "12084", "12085", "24059", "25019", "25020", "25020", "25020", "25020")
nnom <- c("San Felipe", "San Felipe", "Dzitbalch\u00e9", "Las Vigas", "\u00d1uu Savi", "Santa Cruz del Rinc\u00f3n", "San Nicol\u00e1s",
          "Villa de Pozos", "Eldorado", rep("Juan Jos\u00e9 R\u00edos", 4))
orig <- c("02002", "02001", "04001", "12053", "12012", "12041", "12023", "24028", "25006", "25001", "25011", "25010", "25017")
pct <- c(43, 57, 100, 100, 100, 100, 100, 100, 100, 55, 33, 10, 2)
cambios_municipales <- data.frame(cvegeo_nuevo = nuevo, nombre_nuevo = nnom, cvegeo_origen = orig,
                                  nombre_origen = municipios$nombre_municipio[match(orig, municipios$cvegeo)],
                                  pct_superficie = pct)
stopifnot(!anyNA(cambios_municipales$nombre_origen), !any(nuevo %in% municipios$cvegeo),
          all(tapply(pct, nuevo, sum) == 100))
save(cambios_municipales, file = "data/cambios_municipales.rda", compress = "xz")
