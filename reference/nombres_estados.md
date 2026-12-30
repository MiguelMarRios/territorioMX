# Listas de estados y municipios

`nombres_estados()` devuelve los 32 estados. `nombres_municipios()`
devuelve los municipios de uno o varios estados, o todos.
`ubicar_municipios()` dice en qué estado está cada municipio.

## Usage

``` r
nombres_estados()

nombres_municipios(estado = NULL)

ubicar_municipios(x)
```

## Arguments

- estado:

  Uno o varios estados, en cualquier forma que acepte
  [`limpiar_estados()`](https://miguelmarrios.github.io/territorioMX/reference/limpiar_estados.md).
  Con `NULL`, todos.

- x:

  Claves de municipio (cvegeo) o nombres.

## Value

Un vector de texto.

## Examples

``` r
nombres_estados()
#>  [1] "Aguascalientes"      "Baja California"     "Baja California Sur"
#>  [4] "Campeche"            "Coahuila"            "Colima"             
#>  [7] "Chiapas"             "Chihuahua"           "Ciudad de México"   
#> [10] "Durango"             "Guanajuato"          "Guerrero"           
#> [13] "Hidalgo"             "Jalisco"             "México"             
#> [16] "Michoacán"           "Morelos"             "Nayarit"            
#> [19] "Nuevo León"          "Oaxaca"              "Puebla"             
#> [22] "Querétaro"           "Quintana Roo"        "San Luis Potosí"    
#> [25] "Sinaloa"             "Sonora"              "Tabasco"            
#> [28] "Tamaulipas"          "Tlaxcala"            "Veracruz"           
#> [31] "Yucatán"             "Zacatecas"          
nombres_municipios("CDMX")
#>  [1] "Azcapotzalco"           "Coyoacán"               "Cuajimalpa de Morelos" 
#>  [4] "Gustavo A. Madero"      "Iztacalco"              "Iztapalapa"            
#>  [7] "La Magdalena Contreras" "Milpa Alta"             "Álvaro Obregón"        
#> [10] "Tláhuac"                "Tlalpan"                "Xochimilco"            
#> [13] "Benito Juárez"          "Cuauhtémoc"             "Miguel Hidalgo"        
#> [16] "Venustiano Carranza"   
ubicar_municipios(c("09015", "15106"))
#> [1] "Ciudad de México" "México"          
```
