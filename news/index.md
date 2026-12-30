# Changelog

## territorioMX 0.2.5

- Cambia la licencia de MIT a AGPL-3. Para productos cerrados hay
  licencia comercial con el autor, y los nombres y logos no van
  incluidos: ver COMERCIAL.md.

## territorioMX 0.2.4

- El nombre lleva MX en mayúsculas: ahora es
  [`library(territorioMX)`](https://github.com/MiguelMarRios/territorioMX),
  antes [`library(territoriomx)`](https://rdrr.io/r/base/library.html).
  Las funciones son las mismas.

## territorioMX 0.2.3

- `citation("territorioMX")` da la versión instalada.

## territorioMX 0.2.2

- [`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md)
  y
  [`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md)
  resuelven cada combinación de municipio y estado una sola vez: una
  tabla de un millón de filas pasa de minutos a segundos.

## territorioMX 0.2.1

- Corrección en `cambios_municipales`: San Felipe salió de Mexicali y
  también de Ensenada; Juan José Ríos, de Ahome, Guasave, El Fuerte y
  Sinaloa. Los orígenes se verificaron cruzando los polígonos del Marco
  Geoestadístico 2020 y el de 2025.
- Nueva columna `pct_superficie`: cuánto del municipio nuevo salió de
  cada origen.

## territorioMX 0.2.0

- Nuevos `cambios_municipales` y
  [`a_municipios_2020()`](https://miguelmarrios.github.io/territorioMX/reference/a_municipios_2020.md):
  los nueve municipios creados después del Censo 2020 (en Baja
  California, Campeche, Guerrero, San Luis Potosí y Sinaloa) y el
  municipio del que se separó cada uno.

## territorioMX 0.1.0

- Primera versión.
- [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md)
  y
  [`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md)
  corrigen nombres y los devuelven como nombre o clave.
- [`validar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/validar_estados.md)
  y
  [`validar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/validar_municipios.md)
  revisan sin cambiar nada.
- [`completar_territorio()`](https://miguelmarrios.github.io/territorioMX/reference/completar_territorio.md)
  agrega estado, municipio y claves a cualquier tabla.
- [`formatear_cvegeo()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md)
  y
  [`formatear_cve_ent()`](https://miguelmarrios.github.io/territorioMX/reference/claves.md)
  recuperan los ceros perdidos.
- Catálogos `estados` y `municipios` del Censo 2020.
