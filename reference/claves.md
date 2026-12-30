# Revisar y corregir claves del INEGI

Las claves geoestadísticas pierden sus ceros iniciales cuando se leen
como números: la clave `"09015"` (Cuauhtémoc, Ciudad de México) se
vuelve `9015`. Estas funciones devuelven las claves con el largo
correcto y revisan que existan.

## Usage

``` r
formatear_cve_ent(x, mensajes = TRUE)

formatear_cvegeo(x, mensajes = TRUE)

es_cve_ent(x)

es_cvegeo(x)
```

## Arguments

- x:

  Claves, como texto o como números.

- mensajes:

  Si es `TRUE`, avisa cuántas claves no existen.

## Value

`formatear_*()` devuelve un vector de texto, con `NA` donde la clave no
existe. `es_*()` devuelve un vector lógico.

## Details

`formatear_cve_ent()` devuelve claves de dos dígitos y
`formatear_cvegeo()` de cinco. `es_cve_ent()` y `es_cvegeo()` dicen si
cada clave existe.

## See also

[`as_nombre_municipio()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md)
para pasar de clave a nombre.

## Examples

``` r
formatear_cvegeo(c(9015, 1001, "15106"))
#> [1] "09015" "01001" "15106"
formatear_cve_ent(c(9, "9", "09", 33))
#> ! 1 clave de estado no existe en el catálogo y quedó como NA: “33”
#> [1] "09" "09" "09" NA  
es_cvegeo(c("09015", "09999"))
#> [1]  TRUE FALSE
```
