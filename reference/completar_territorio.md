# Completar una tabla con estado, municipio y claves

Recibe una tabla que sólo trae el municipio, la clave o el estado, y le
agrega las columnas que falten: `cve_ent`, `nombre_estado`, `cve_mun`,
`cvegeo` y `nombre_municipio`. Así cualquier tabla queda lista para
unirse con otra o con un mapa.

## Usage

``` r
completar_territorio(
  data,
  municipio = NULL,
  estado = NULL,
  clave = NULL,
  poblacion = FALSE,
  mensajes = TRUE
)
```

## Arguments

- data:

  Un data frame.

- municipio, estado, clave:

  Nombres de las columnas con el municipio, el estado y la clave de
  cinco dígitos, como texto. Son opcionales.

- poblacion:

  Si es `TRUE`, agrega la población de 2020 del municipio o, si la tabla
  no trae municipios, del estado.

- mensajes:

  Si es `TRUE`, explica qué hizo.

## Value

`data` con las columnas nuevas al principio. Las columnas que ya
existían con esos nombres se reemplazan por las del catálogo.

## Details

Si no le dices qué columnas usar, las busca por nombre: por ejemplo,
`municipio`, `nom_mun` o `alcaldia` para el municipio, y `estado`,
`entidad` o `nom_ent` para el estado. La clave tiene preferencia sobre
el nombre.

## Examples

``` r
datos <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN", "Tlalpan"),
                    entidad = "Ciudad de Mexico", hogares = c(120, 85, 60))
completar_territorio(datos)
#> ℹ Usando la columna alcaldia y el estado de entidad.
#> ℹ Revisando 3 municipios distintos.
#> ✔ Se corrigió 1: “COYOACAN → Coyoacán”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio.
#>   cve_ent    nombre_estado cve_mun cvegeo nombre_municipio   alcaldia
#> 1      09 Ciudad de México     007  09007       Iztapalapa Iztapalapa
#> 2      09 Ciudad de México     003  09003         Coyoacán   COYOACAN
#> 3      09 Ciudad de México     012  09012          Tlalpan    Tlalpan
#>            entidad hogares
#> 1 Ciudad de Mexico     120
#> 2 Ciudad de Mexico      85
#> 3 Ciudad de Mexico      60

casos <- data.frame(clave = c(15106, 9015), casos = 1:2)
completar_territorio(casos, clave = "clave", poblacion = TRUE)
#> ℹ Usando la clave de la columna clave.
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio, poblacion.
#>   cve_ent    nombre_estado cve_mun cvegeo nombre_municipio poblacion clave
#> 1      15           México     106  15106           Toluca    910608 15106
#> 2      09 Ciudad de México     015  09015       Cuauhtémoc    545884  9015
#>   casos
#> 1     1
#> 2     2
```
