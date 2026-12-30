# territorioMX 0.2.5

* Cambia la licencia de MIT a AGPL-3. Para productos cerrados hay licencia comercial con el autor, y los nombres y logos no van incluidos: ver COMERCIAL.md.

# territorioMX 0.2.4

* El nombre lleva MX en mayúsculas: ahora es `library(territorioMX)`, antes `library(territoriomx)`. Las funciones son las mismas.

# territorioMX 0.2.3

* `citation("territorioMX")` da la versión instalada.

# territorioMX 0.2.2

* `limpiar_municipios()` y `completar_territorio()` resuelven cada combinación de municipio y estado una sola vez: una tabla de un millón de filas pasa de minutos a segundos.

# territorioMX 0.2.1

* Corrección en `cambios_municipales`: San Felipe salió de Mexicali y también de Ensenada; Juan José Ríos, de Ahome, Guasave, El Fuerte y Sinaloa. Los orígenes se verificaron cruzando los polígonos del Marco Geoestadístico 2020 y el de 2025.
* Nueva columna `pct_superficie`: cuánto del municipio nuevo salió de cada origen.

# territorioMX 0.2.0

* Nuevos `cambios_municipales` y `a_municipios_2020()`: los nueve municipios creados después del Censo 2020 (en Baja California, Campeche, Guerrero, San Luis Potosí y Sinaloa) y el municipio del que se separó cada uno.

# territorioMX 0.1.0

* Primera versión.
* `limpiar_estados()` y `limpiar_municipios()` corrigen nombres y los devuelven como nombre o clave.
* `validar_estados()` y `validar_municipios()` revisan sin cambiar nada.
* `completar_territorio()` agrega estado, municipio y claves a cualquier tabla.
* `formatear_cvegeo()` y `formatear_cve_ent()` recuperan los ceros perdidos.
* Catálogos `estados` y `municipios` del Censo 2020.
