# Cómo contribuir

¿Encontraste un municipio que no se reconoce, una variante común de un
nombre o un error en el catálogo? Abre un
[issue](https://github.com/MiguelMarRios/territorioMX/issues) con un
ejemplo mínimo: el texto tal como viene en tus datos, el estado y lo que
esperabas.

Para proponer cambios en el código:

1.  Haz un fork y una rama nueva.
2.  Agrega una prueba en `tests/testthat/` que falle sin tu cambio.
3.  Corre `devtools::check()` y asegúrate de que no haya errores,
    advertencias ni notas.
4.  Abre un pull request explicando qué cambia.

El código y los mensajes del paquete están en español.
