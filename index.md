# territorioMX

English \|
[Español](https://miguelmarrios.github.io/territorioMX/README.es.md)

Cleans, checks and completes data on Mexican states and municipalities.

Almost every Mexican dataset spells place names its own way: “DF”,
“EDOMEX”, “Queretaro de Arteaga”, “GUSTAVO A MADERO”. They have to match
before you can join them to another table or a map, and that is usually
done by hand, state by state. This package does it for you and tells you
what it changed and what it could not resolve.

Function names, messages and documentation are in Spanish.

## Installation

``` r

# install.packages("pak")
pak::pak("MiguelMarRios/territorioMX")
```

## How it works

``` r

library(territorioMX)

limpiar_estados(c("DF", "edomex", "QUERETARO", "Veracruz de Ignacio de la Llave", "Michoacan", "Narnia"))
#> ℹ Revisando 6 estados distintos.
#> ✔ Se corrigieron 5: “DF → Ciudad de México”, “edomex → México”, “QUERETARO →
#>   Querétaro”, “Veracruz de Ignacio de la Llave → Veracruz” y “Michoacan →
#>   Michoacán”
#> ✖ No se reconoció 1: “Narnia”
#> [1] "Ciudad de México" "México"           "Querétaro"        "Veracruz"        
#> [5] "Michoacán"        NA
```

For municipalities, give the state too: 229 municipalities in Mexico
share their name with another one. Seven are called “Benito Juárez”.

``` r

limpiar_municipios(c("CUAUHTEMOC", "Gustavo A Madero", "Alvaro Obregon", "Iztapalpa"), estado = "CDMX")
#> ℹ Revisando 4 municipios distintos.
#> ✔ Se corrigieron 4: “CUAUHTEMOC → Cuauhtémoc”, “Gustavo A Madero → Gustavo A.
#>   Madero”, “Alvaro Obregon → Álvaro Obregón” y “Iztapalpa → Iztapalapa”
#> ! 1 se encontró por parecido de escritura. Revísalo.
#> [1] "Cuauhtémoc"        "Gustavo A. Madero" "Álvaro Obregón"   
#> [4] "Iztapalapa"
```

[`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md)
finds the columns by name, cleans them and adds the INEGI codes:

``` r

encuesta <- data.frame(
  entidad = c("DF", "Edo. de Mexico", "EDOMEX", "Q. Roo"),
  municipio = c("GUSTAVO A MADERO", "Naucalpan", "Ecatepec", "Benito Juarez"),
  hogares = c(320, 180, 400, 60)
)
completar_territorio(encuesta)
#> ℹ Usando la columna municipio y el estado de entidad.
#> ℹ Revisando 4 municipios distintos.
#> ✔ Se corrigieron 4: “GUSTAVO A MADERO → Gustavo A. Madero”, “Naucalpan →
#>   Naucalpan de Juárez”, “Ecatepec → Ecatepec de Morelos” y “Benito Juarez →
#>   Benito Juárez”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio.
#>   cve_ent    nombre_estado cve_mun cvegeo    nombre_municipio        entidad
#> 1      09 Ciudad de México     005  09005   Gustavo A. Madero             DF
#> 2      15           México     057  15057 Naucalpan de Juárez Edo. de Mexico
#> 3      15           México     033  15033 Ecatepec de Morelos         EDOMEX
#> 4      23     Quintana Roo     005  23005       Benito Juárez         Q. Roo
#>          municipio hogares
#> 1 GUSTAVO A MADERO     320
#> 2        Naucalpan     180
#> 3         Ecatepec     400
#> 4    Benito Juarez      60
```

And if Excel dropped the leading zeros from your codes:

``` r

formatear_cvegeo(c(9015, 1001, "15106"))
#> [1] "09015" "01001" "15106"
```

## Functions

| To | Use |
|----|----|
| Fix names | [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md), [`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md) |
| Check without changing | [`validar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/validar_estados.md), [`validar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/validar_municipios.md) |
| Complete a table | [`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md) |
| Repair codes | [`formatear_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`formatear_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`es_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`es_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md) |
| Go from name to code and back | [`as_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_nombre_municipio()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_nombre_estado()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md) |
| Look up | [`nombres_estados()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md), [`nombres_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md), [`ubicar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md) |
| Bring 2025 codes to the 2020 geography | [`a_municipios_2020()`](https://miguelmarrios.github.io/territorioMX/reference/a_municipios_2020.md) |
| Reference tables | `estados`, `municipios`, `cambios_municipales` |

## How well it works

Taking the 2,469 municipalities in the catalog, stripping accents,
changing the case and deleting one random letter from each name,
[`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md)
with the state recovers 99.6% and assigns none to the wrong
municipality. What it does not recognize it leaves as `NA` and reports:
better that than a wrong join.

## Sources

Catalog of the 2,469 municipalities in INEGI’s 2020 Census, taken from
Diego Valle-Jones’s [mxmaps](https://github.com/diegovalle/mxmaps)
package. The nine municipalities created since then are in
`cambios_municipales`, with the municipality each one came from.

The idea and the style come from
[territorial](https://bastianolea.github.io/territorial/), Bastián Olea
Herrera’s package for the communes and regions of Chile.

## Citation

``` r

citation("territorioMX")
```

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the
  [AGPL-3](https://miguelmarrios.github.io/territorioMX/LICENSE.md):
  keep the author’s credit, and if you distribute a tool built on this
  code, or offer it online, publish its source code under the same
  licence.
- **Closed products:** if you do not want to publish your code, write to
  <p42538@correo.uia.mx> for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them
  for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them
  too.

If you use it in an article, report, map, class or news story, cite it
as:

> Martínez Ríos, M. Á. (2026). *territorioMX: Corrige nombres y claves
> de estados y municipios de México* (version 0.2.5).
> <https://github.com/MiguelMarRios/territorioMX>

Cite the institution that produced the data too.
