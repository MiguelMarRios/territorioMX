# Limpiar nombres de estados

Convierte nombres de estados escritos de muchas formas ("DF", "Edomex",
"QUERETARO", "Veracruz de Ignacio de la Llave", "Michoacan", "9") en un
solo formato. Avisa qué cambió y qué no pudo reconocer.

## Usage

``` r
limpiar_estados(
  x,
  formato = c("nombre", "oficial", "clave", "abreviatura", "sigla"),
  mensajes = TRUE
)
```

## Arguments

- x:

  Vector con nombres o claves de estados.

- formato:

  Qué devolver: `"nombre"` (uso común, como "Coahuila"), `"oficial"`
  ("Coahuila de Zaragoza"), `"clave"` ("05"), `"abreviatura"` ("Coah.")
  o `"sigla"` ("COAH").

- mensajes:

  Si es `TRUE`, explica qué hizo.

## Value

Un vector de texto del mismo largo que `x`, con `NA` donde no se
reconoció el estado.

## Details

Pasos, en orden: nombres ya correctos, claves numéricas, coincidencias
después de quitar acentos, mayúsculas y signos (incluye abreviaturas y
nombres antiguos como "Distrito Federal") y, al final, coincidencias
aproximadas para errores de escritura.

"México" a secas se lee como el Estado de México, como hace el INEGI.

## See also

[`validar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/validar_estados.md)
para revisar sin cambiar nada.

## Examples

``` r
limpiar_estados(c("DF", "edomex", "QUERETARO", "Veracruz de Ignacio de la Llave", "Michoacan"))
#> ℹ Revisando 5 estados distintos.
#> ✔ Se corrigieron 5: “DF → Ciudad de México”, “edomex → México”, “QUERETARO →
#>   Querétaro”, “Veracruz de Ignacio de la Llave → Veracruz” y “Michoacan →
#>   Michoacán”
#> [1] "Ciudad de México" "México"           "Querétaro"        "Veracruz"        
#> [5] "Michoacán"       
limpiar_estados(c("Nuevo Leon", "Yucatan"), formato = "clave")
#> ℹ Revisando 2 estados distintos.
#> ✔ Se corrigieron 2: “Nuevo Leon → Nuevo León” y “Yucatan → Yucatán”
#> [1] "19" "31"
```
