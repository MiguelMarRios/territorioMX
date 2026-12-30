# Municipios de México

Los 2,469 municipios y alcaldías del Censo 2020, con sus claves del
INEGI y su población. Es la tabla de referencia de todo el paquete.

## Usage

``` r
municipios
```

## Format

Un data frame de 2,469 filas:

- cve_ent:

  Clave de la entidad, de dos dígitos.

- nombre_estado:

  Nombre de uso común del estado.

- cve_mun:

  Clave del municipio dentro de su estado, de tres dígitos.

- cvegeo:

  Clave geoestadística completa, de cinco dígitos: la unión de `cve_ent`
  y `cve_mun`. Es la que sirve para unir tablas.

- nombre_municipio:

  Nombre del municipio.

- poblacion:

  Población total en 2020.

## Source

INEGI, Censo de Población y Vivienda 2020, por medio del paquete mxmaps
de Diego Valle-Jones.

## Details

Los nueve municipios creados después de 2020 no aparecen aquí: están en
[cambios_municipales](https://miguelmarrios.github.io/territorioMX/reference/cambios_municipales.md)
y
[`a_municipios_2020()`](https://miguelmarrios.github.io/territorioMX/reference/a_municipios_2020.md)
los lleva a su municipio de origen. En Oaxaca, 20318 y 20319 se llaman
los dos "San Pedro Mixtepec": para ellos sólo sirve la clave.

## See also

[estados](https://miguelmarrios.github.io/territorioMX/reference/estados.md),
[`nombres_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md)

## Examples

``` r
municipios[municipios$nombre_municipio == "Benito Juárez", ]
#>      cve_ent    nombre_estado cve_mun cvegeo nombre_municipio poblacion
#> 286       09 Ciudad de México     014  09014    Benito Juárez    434153
#> 388       12         Guerrero     014  12014    Benito Juárez     15442
#> 1819      23     Quintana Roo     005  23005    Benito Juárez    911503
#> 1972      26           Sonora     071  26071    Benito Juárez     21692
#> 2078      29         Tlaxcala     045  29045    Benito Juárez      6211
#> 2120      30         Veracruz     027  30027    Benito Juárez     16120
#> 2415      32        Zacatecas     004  32004    Benito Juárez      4493
```
