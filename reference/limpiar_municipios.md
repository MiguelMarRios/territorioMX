# Limpiar nombres de municipios

Corrige nombres de municipios y alcaldías escritos en mayúsculas, sin
acentos, con abreviaturas o con errores de escritura, y los devuelve
como aparecen en el catálogo del INEGI o como clave.

## Usage

``` r
limpiar_municipios(
  x,
  estado = NULL,
  formato = c("nombre", "clave"),
  mensajes = TRUE
)
```

## Arguments

- x:

  Vector con nombres de municipios o claves de cinco dígitos.

- estado:

  Estado de cada municipio, en cualquier forma que acepte
  [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md).
  Puede tener largo 1 o el de `x`.

- formato:

  `"nombre"` o `"clave"` (cvegeo de cinco dígitos).

- mensajes:

  Si es `TRUE`, explica qué hizo.

## Value

Un vector de texto del mismo largo que `x`.

## Details

En México hay 229 municipios que comparten nombre con otro; hay siete
"Benito Juárez". Por eso conviene dar el `estado`. Sin él, los nombres
repetidos quedan como `NA` y la función avisa cuáles son. Las
coincidencias aproximadas sólo se buscan cuando se conoce el estado.

Pasos, en orden: claves numéricas, nombres ya correctos, coincidencias
sin acentos ni signos, coincidencias sin palabras que suelen sobrar
("de", "San", "Heroica", "Alcaldía"…), nombres incompletos que sólo
pueden ser uno ("Naucalpan" por "Naucalpan de Juárez") y, con estado,
coincidencias aproximadas.

## See also

[`validar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/validar_municipios.md),
[`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md)

## Examples

``` r
limpiar_municipios(c("CUAUHTEMOC", "Gustavo A Madero", "Alvaro Obregon"), estado = "CDMX")
#> ℹ Revisando 3 municipios distintos.
#> ✔ Se corrigieron 3: “CUAUHTEMOC → Cuauhtémoc”, “Gustavo A Madero → Gustavo A.
#>   Madero” y “Alvaro Obregon → Álvaro Obregón”
#> [1] "Cuauhtémoc"        "Gustavo A. Madero" "Álvaro Obregón"   
limpiar_municipios(c("Toluca", "Metepec", "Naucalpan"), estado = "Edomex", formato = "clave")
#> ℹ Revisando 3 municipios distintos.
#> ✔ Se corrigió 1: “Naucalpan → Naucalpan de Juárez”
#> [1] "15106" "15054" "15057"

# Sin estado, los nombres repetidos no se pueden resolver
limpiar_municipios(c("Benito Juarez", "Ecatepec de Morelos"))
#> ℹ Revisando 2 municipios distintos.
#> ✖ 1 nombre existe en más de un estado: “Benito Juarez”. Indica `estado`.
#> [1] NA                    "Ecatepec de Morelos"
```
