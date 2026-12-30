# Llevar claves municipales a la geografía de 2020

Reemplaza las claves de municipios creados después del Censo 2020 por la
del municipio del que se separaron, para unir datos recientes (como la
Encuesta Intercensal 2025 o el Marco Geoestadístico 2025) con tablas de
2020. Cuando un municipio nuevo salió de varios, se usa el primero y se
avisa, porque sus datos no se pueden repartir sin más información.

## Usage

``` r
a_municipios_2020(x, mensajes = TRUE)
```

## Arguments

- x:

  Claves municipales de cinco dígitos.

- mensajes:

  Si es `TRUE`, dice cuántas claves cambió.

## Value

Las claves, con las de municipios nuevos reemplazadas.

## Examples

``` r
a_municipios_2020(c("09007", "24059", "25020"))
#> ✔ Reemplacé 2 claves de 2 municipios creados después de 2020.
#> ! “Juan José Ríos” salió de más de un municipio: lo asigné al primero de
#>   `cambios_municipales`.
#> [1] "09007" "24028" "25001"
```
