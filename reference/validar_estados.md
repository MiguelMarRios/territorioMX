# Revisar nombres de estados

Revisa sin cambiar nada y avisa de cada tipo de problema: nombres que no
coinciden con el catálogo, mayúsculas, falta de acentos y nombres que no
se reconocen.

## Usage

``` r
validar_estados(x, mensajes = TRUE)
```

## Arguments

- x:

  Vector con nombres o claves de estados.

- mensajes:

  Si es `TRUE`, explica qué hizo.

## Value

De forma invisible, un vector lógico: `TRUE` para cada nombre que ya
estaba bien escrito.

## See also

[`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md)
para corregirlos.

## Examples

``` r
validar_estados(c("Jalisco", "JALISCO", "Nuevo Leon", "Narnia"))
#> ! 3 estados no coinciden con el catálogo: “JALISCO”, “Nuevo Leon” y “Narnia”
#> • En mayúsculas: “JALISCO”
#> • Sin acentos o sin eñe: “Nuevo Leon”
#> ✖ No se reconocen: “Narnia”
#> ℹ Usa `limpiar_estados()` para corregirlos.
```
