# Convertir entre nombres y claves

Atajos para pasar de nombre a clave y de clave a nombre, sin mensajes.
Los nombres se limpian antes de buscarlos.

## Usage

``` r
as_cve_ent(x)

as_nombre_estado(x)

as_cvegeo(x, estado = NULL)

as_nombre_municipio(x, estado = NULL)
```

## Arguments

- x:

  Nombres o claves.

- estado:

  Para municipios, el estado de cada uno. Ver
  [`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md).

## Value

Un vector de texto del mismo largo que `x`.

## Examples

``` r
as_cve_ent(c("Oaxaca", "edomex"))
#> [1] "20" "15"
as_nombre_estado(c(9, "15"))
#> [1] "Ciudad de México" "México"          
as_cvegeo("Toluca", estado = "México")
#> [1] "15106"
as_nombre_municipio(c(15106, "09015"))
#> [1] "Toluca"     "Cuauhtémoc"
```
