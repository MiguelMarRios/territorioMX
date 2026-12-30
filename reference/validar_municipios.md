# Revisar nombres de municipios

Revisa sin cambiar nada y avisa de cada tipo de problema.

## Usage

``` r
validar_municipios(x, estado = NULL, mensajes = TRUE)
```

## Arguments

- x:

  Vector con nombres de municipios o claves de cinco dígitos.

- estado:

  Estado de cada municipio, en cualquier forma que acepte
  [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md).
  Puede tener largo 1 o el de `x`.

- mensajes:

  Si es `TRUE`, explica qué hizo.

## Value

De forma invisible, un vector lógico: `TRUE` para cada nombre que ya
estaba escrito como en el catálogo.

## See also

[`limpiar_municipios()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_municipios.md)
para corregirlos.

## Examples

``` r
validar_municipios(c("Coyoacán", "COYOACAN", "Tlalpan", "Springfield"), estado = "CDMX")
#> ! 2 municipios no coinciden con el catálogo: “COYOACAN” y “Springfield”
#> • En mayúsculas: “COYOACAN”
#> ✖ No se reconocen: “Springfield”
#> ℹ Usa `limpiar_municipios()` para corregirlos.
```
