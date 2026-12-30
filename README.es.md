# territorioMX

[English](https://miguelmarrios.github.io/territorioMX/README.md) \|
Español

[![R-CMD-check](https://github.com/MiguelMarRios/territorioMX/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MiguelMarRios/territorioMX/actions/workflows/R-CMD-check.yaml)

Limpia, revisa y completa datos de estados y municipios de México.

Casi cualquier base mexicana trae los nombres escritos a su manera:
“DF”, “EDOMEX”, “Queretaro de Arteaga”, “GUSTAVO A MADERO”. Antes de
unirla con otra tabla o con un mapa hay que dejarlos iguales, y eso
suele hacerse a mano, estado por estado. Este paquete lo hace por ti y
te dice qué cambió y qué no pudo resolver.

## Instalación

``` r

# install.packages("pak")
pak::pak("MiguelMarRios/territorioMX")
```

## Así funciona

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

Con los municipios conviene dar el estado, porque en México hay 229
municipios que comparten nombre con otro. Hay siete “Benito Juárez”.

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
encuentra las columnas por su nombre, limpia y agrega las claves del
INEGI:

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

Y si Excel se comió los ceros de las claves:

``` r

formatear_cvegeo(c(9015, 1001, "15106"))
#> [1] "09015" "01001" "15106"
```

## Funciones

| Para | Usa |
|----|----|
| Corregir nombres | [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md), [`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md) |
| Revisar sin cambiar | [`validar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/validar_estados.md), [`validar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/validar_municipios.md) |
| Completar una tabla | [`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md) |
| Arreglar claves | [`formatear_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`formatear_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`es_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md), [`es_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md) |
| Pasar de nombre a clave y al revés | [`as_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_nombre_municipio()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md), [`as_nombre_estado()`](https://miguelmarrios.github.io/territorioMX/reference/convertir.md) |
| Consultar | [`nombres_estados()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md), [`nombres_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md), [`ubicar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/nombres_estados.md) |
| Pasar claves de 2025 a la geografía de 2020 | [`a_municipios_2020()`](https://miguelmarrios.github.io/territorioMX/reference/a_municipios_2020.md) |
| Catálogos | `estados`, `municipios`, `cambios_municipales` |

## Qué tan bien funciona

Con los 2,469 municipios del catálogo, quitando acentos, pasando a
mayúsculas o minúsculas y borrando una letra al azar en cada nombre,
[`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md)
con estado recupera el 99.6% y no asigna ninguno a un municipio
equivocado. Lo que no reconoce lo deja como `NA` y lo dice: es
preferible a una unión equivocada.

## Fuentes

Catálogo de los 2,469 municipios del Censo de Población y Vivienda 2020
del INEGI, tomado del paquete
[mxmaps](https://github.com/diegovalle/mxmaps) de Diego Valle-Jones. Los
nueve municipios creados después de 2020 están en `cambios_municipales`,
con el municipio del que salió cada uno, y
[`a_municipios_2020()`](https://miguelmarrios.github.io/territorioMX/reference/a_municipios_2020.md)
lleva sus claves a la geografía del Censo.

La idea y el estilo vienen de
[territorial](https://bastianolea.github.io/territorial/), el paquete de
Bastián Olea Herrera para comunas y regiones de Chile.

## Cómo citar

``` r

citation("territorioMX")
```

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado,
  con la licencia
  [AGPL-3](https://miguelmarrios.github.io/territorioMX/LICENSE.md):
  conserva el crédito del autor y, si distribuyes una herramienta hecha
  con este código o la ofreces por internet, publica su código con la
  misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a
  <p42538@correo.uia.mx> para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los
  uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales
  crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *territorioMX: Corrige nombres y claves
> de estados y municipios de México* (versión 0.2.5).
> <https://github.com/MiguelMarRios/territorioMX>

Cita también a la institución que produjo los datos.
