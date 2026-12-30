# Estados de México

Las 32 entidades federativas, con su clave del INEGI, su nombre de uso
común, su nombre oficial, sus abreviaturas y su población en 2020.

## Usage

``` r
estados
```

## Format

Un data frame de 32 filas:

- cve_ent:

  Clave de la entidad, de dos dígitos: `"01"` a `"32"`.

- nombre_estado:

  Nombre de uso común, como "Coahuila" o "Veracruz".

- nombre_oficial:

  Nombre oficial, como "Coahuila de Zaragoza".

- abreviatura:

  Abreviatura del INEGI, como "Coah.".

- sigla:

  Sigla en mayúsculas, como "COAH".

- poblacion:

  Población total en 2020.

## Source

INEGI, Censo de Población y Vivienda 2020, por medio del paquete mxmaps
de Diego Valle-Jones.

## See also

[municipios](https://miguelmarrios.github.io/territorioMX/reference/municipios.md),
[`nombres_estados()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md)

## Examples

``` r
head(estados)
#>   cve_ent       nombre_estado       nombre_oficial abreviatura sigla poblacion
#> 1      01      Aguascalientes       Aguascalientes        Ags.   AGS   1425607
#> 2      02     Baja California      Baja California          BC    BC   3769020
#> 3      03 Baja California Sur  Baja California Sur         BCS   BCS    798447
#> 4      04            Campeche             Campeche       Camp.  CAMP    928363
#> 5      05            Coahuila Coahuila de Zaragoza       Coah.  COAH   3146771
#> 6      06              Colima               Colima        Col.   COL    731391
```
