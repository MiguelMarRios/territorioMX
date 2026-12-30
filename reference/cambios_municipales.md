# Municipios creados después del Censo 2020

Los nueve municipios que aparecen en el Marco Geoestadístico de
diciembre de 2025 y no en el Censo 2020, con el municipio o los
municipios de los que se separaron. Sirve para llevar datos con la
geografía nueva a la de 2020, o al revés, saber qué municipios de 2020
perdieron territorio.

## Usage

``` r
cambios_municipales
```

## Format

Un data frame con una fila por par municipio nuevo y municipio de
origen:

- cvegeo_nuevo, nombre_nuevo:

  Clave y nombre del municipio nuevo.

- cvegeo_origen, nombre_origen:

  Clave y nombre del municipio de 2020 del que se separó.

- pct_superficie:

  Porcentaje de la superficie del municipio nuevo que salió de ese
  origen.

San Felipe, en Baja California, se formó con partes de Mexicali y de
Ensenada; Juan José Ríos, en Sinaloa, con partes de Ahome, Guasave, El
Fuerte y Sinaloa. El primer origen de cada uno es el que tenía a su
cabecera.

## Source

INEGI, Marco Geoestadístico, 2020 y diciembre de 2025: los orígenes
salen de cruzar los polígonos de los dos.

## Examples

``` r
cambios_municipales
#>    cvegeo_nuevo          nombre_nuevo cvegeo_origen        nombre_origen
#> 1         02007            San Felipe         02002             Mexicali
#> 2         02007            San Felipe         02001             Ensenada
#> 3         04013            Dzitbalché         04001              Calkiní
#> 4         12082             Las Vigas         12053           San Marcos
#> 5         12083              Ñuu Savi         12012 Ayutla de los Libres
#> 6         12084 Santa Cruz del Rincón         12041         Malinaltepec
#> 7         12085           San Nicolás         12023       Cuajinicuilapa
#> 8         24059        Villa de Pozos         24028      San Luis Potosí
#> 9         25019              Eldorado         25006             Culiacán
#> 10        25020        Juan José Ríos         25001                Ahome
#> 11        25020        Juan José Ríos         25011              Guasave
#> 12        25020        Juan José Ríos         25010            El Fuerte
#> 13        25020        Juan José Ríos         25017              Sinaloa
#>    pct_superficie
#> 1              43
#> 2              57
#> 3             100
#> 4             100
#> 5             100
#> 6             100
#> 7             100
#> 8             100
#> 9             100
#> 10             55
#> 11             33
#> 12             10
#> 13              2
```
