# Primeros pasos con territorioMX

Casi cualquier base mexicana con estados o municipios trae nombres
escritos a su manera: “DF”, “EDOMEX”, “Queretaro de Arteaga”, “GUSTAVO A
MADERO”. Antes de unirla con otra tabla o con un mapa hay que dejarlos
iguales. Este paquete hace eso y avisa de lo que no pudo resolver.

``` r

library(territorioMX)
```

## Una tabla sucia

``` r

encuesta <- data.frame(
  entidad   = c("DF", "D.F.", "Edo. de Mexico", "EDOMEX", "Queretaro de Arteaga", "Q. Roo"),
  municipio = c("GUSTAVO A MADERO", "Alvaro Obregon", "Naucalpan", "Ecatepec", "Queretaro", "Benito Juarez"),
  hogares   = c(320, 210, 180, 400, 95, 60)
)
encuesta
#>                entidad        municipio hogares
#> 1                   DF GUSTAVO A MADERO     320
#> 2                 D.F.   Alvaro Obregon     210
#> 3       Edo. de Mexico        Naucalpan     180
#> 4               EDOMEX         Ecatepec     400
#> 5 Queretaro de Arteaga        Queretaro      95
#> 6               Q. Roo    Benito Juarez      60
```

## Revisar antes de cambiar

[`validar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/validar_estados.md)
y
[`validar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/validar_municipios.md)
sólo miran y cuentan qué tipo de problemas hay.

``` r

validar_estados(encuesta$entidad)
#> ! 6 estados no coinciden con el catálogo: “DF”, “D.F.”, “Edo. de Mexico”,
#>   “EDOMEX”, “Queretaro de Arteaga” y “Q. Roo”
#> • En mayúsculas: “DF”, “D.F.” y “EDOMEX”
#> ℹ Usa `limpiar_estados()` para corregirlos.
```

## Limpiar

``` r

limpiar_estados(encuesta$entidad)
#> ℹ Revisando 6 estados distintos.
#> ✔ Se corrigieron 6: “DF → Ciudad de México”, “D.F. → Ciudad de México”, “Edo.
#>   de Mexico → México”, “EDOMEX → México”, “Queretaro de Arteaga → Querétaro” y
#>   “Q. Roo → Quintana Roo”
#> [1] "Ciudad de México" "Ciudad de México" "México"           "México"          
#> [5] "Querétaro"        "Quintana Roo"
```

Con los municipios conviene dar el estado. En México hay 229 municipios
que comparten nombre con otro, y sin estado no hay forma de saber de
cuál se habla:

``` r

limpiar_municipios("Benito Juarez")
#> ℹ Revisando 1 municipio distinto.
#> ✖ 1 nombre existe en más de un estado: “Benito Juarez”. Indica `estado`.
#> [1] NA
limpiar_municipios("Benito Juarez", estado = c("Quintana Roo"))
#> ℹ Revisando 1 municipio distinto.
#> ✔ Se corrigió 1: “Benito Juarez → Benito Juárez”
#> [1] "Benito Juárez"
```

## Completar la tabla

[`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md)
encuentra las columnas por su nombre, limpia y agrega las claves del
INEGI:

``` r

completa <- completar_territorio(encuesta, poblacion = TRUE)
#> ℹ Usando la columna municipio y el estado de entidad.
#> ℹ Revisando 6 municipios distintos.
#> ✔ Se corrigieron 6: “GUSTAVO A MADERO → Gustavo A. Madero”, “Alvaro Obregon →
#>   Álvaro Obregón”, “Naucalpan → Naucalpan de Juárez”, “Ecatepec → Ecatepec de
#>   Morelos”, “Queretaro → Querétaro” y “Benito Juarez → Benito Juárez”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio, poblacion.
completa
#>   cve_ent    nombre_estado cve_mun cvegeo    nombre_municipio poblacion
#> 1      09 Ciudad de México     005  09005   Gustavo A. Madero   1173351
#> 2      09 Ciudad de México     010  09010      Álvaro Obregón    759137
#> 3      15           México     057  15057 Naucalpan de Juárez    834434
#> 4      15           México     033  15033 Ecatepec de Morelos   1645352
#> 5      22        Querétaro     014  22014           Querétaro   1049777
#> 6      23     Quintana Roo     005  23005       Benito Juárez    911503
#>                entidad        municipio hogares
#> 1                   DF GUSTAVO A MADERO     320
#> 2                 D.F.   Alvaro Obregon     210
#> 3       Edo. de Mexico        Naucalpan     180
#> 4               EDOMEX         Ecatepec     400
#> 5 Queretaro de Arteaga        Queretaro      95
#> 6               Q. Roo    Benito Juarez      60
```

La columna `cvegeo` es la clave geoestadística de cinco dígitos: con
ella se une la tabla a cualquier otra fuente del INEGI o a un mapa
municipal.

## Claves que perdieron el cero

Excel y [`read.csv()`](https://rdrr.io/r/utils/read.table.html)
convierten `"09015"` en `9015`.
[`formatear_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md)
lo regresa:

``` r

formatear_cvegeo(c(9015, 1001, "15106"))
#> [1] "09015" "01001" "15106"
as_nombre_municipio(c(9015, 1001, 15106))
#> [1] "Cuauhtémoc"     "Aguascalientes" "Toluca"
```

## Convenciones

Las columnas que agrega el paquete siguen al INEGI: `cve_ent` (dos
dígitos), `cve_mun` (tres dígitos dentro del estado) y `cvegeo` (cinco
dígitos, la unión de ambas). Los nombres van en `nombre_estado` y
`nombre_municipio`.
