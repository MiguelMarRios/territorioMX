test_that("se reconocen formas comunes de escribir estados", {
  x <- c("DF", "Distrito Federal", "CDMX", "edomex", "Estado de M\u00e9xico", "QUERETARO",
         "Veracruz de Ignacio de la Llave", "Michoacan", "nuevo leon", "Q. Roo", "Coah.", "9", 15)
  esperado <- c("Ciudad de M\u00e9xico", "Ciudad de M\u00e9xico", "Ciudad de M\u00e9xico", "M\u00e9xico",
                "M\u00e9xico", "Quer\u00e9taro", "Veracruz", "Michoac\u00e1n", "Nuevo Le\u00f3n",
                "Quintana Roo", "Coahuila", "Ciudad de M\u00e9xico", "M\u00e9xico")
  expect_equal(limpiar_estados(x, mensajes = FALSE), esperado)
})
test_that("los errores de escritura se corrigen por parecido", {
  expect_equal(limpiar_estados(c("Chiuahua", "Tamaulipaz", "Zacatekas"), mensajes = FALSE),
               c("Chihuahua", "Tamaulipas", "Zacatecas"))
  expect_true(is.na(limpiar_estados("Narnia", mensajes = FALSE)))
})
test_that("los formatos devuelven lo pedido", {
  expect_equal(limpiar_estados("coahuila", "oficial", FALSE), "Coahuila de Zaragoza")
  expect_equal(limpiar_estados("coahuila", "clave", FALSE), "05")
  expect_equal(limpiar_estados("coahuila", "abreviatura", FALSE), "Coah.")
  expect_equal(limpiar_estados("coahuila", "sigla", FALSE), "COAH")
  expect_error(limpiar_estados("coahuila", "otro"))
})
test_that("los vacíos se respetan", {
  expect_equal(limpiar_estados(c(NA, "", "Jalisco"), mensajes = FALSE), c(NA, NA, "Jalisco"))
  expect_equal(limpiar_estados(character(), mensajes = FALSE), character())
})
test_that("los mensajes cuentan lo que pasó", {
  expect_message(limpiar_estados(c("DF", "Narnia")), "No se reconoci")
  expect_message(limpiar_estados("Jalisco"), "ya estaban bien")
  expect_message(limpiar_estados("Chiuahua"), "parecido")
  expect_message(v <- validar_estados(c("Jalisco", "JALISCO", "Nuevo Leon", "narnia")), "no coinciden")
  expect_equal(v, c(TRUE, FALSE, FALSE, FALSE))
  expect_message(validar_estados("Sonora"), "bien escrito")
  expect_message(validar_estados(c("Sonora", "Jalisco")), "Los 2")
})
