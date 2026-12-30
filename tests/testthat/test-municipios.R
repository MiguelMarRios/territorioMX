test_that("los municipios de la Ciudad de México se limpian", {
  x <- c("CUAUHTEMOC", "Gustavo A Madero", "Alvaro Obregon", "Alcald\u00eda Coyoac\u00e1n", "Magdalena Contreras")
  expect_equal(limpiar_municipios(x, "CDMX", mensajes = FALSE),
               c("Cuauht\u00e9moc", "Gustavo A. Madero", "\u00c1lvaro Obreg\u00f3n", "Coyoac\u00e1n", "La Magdalena Contreras"))
  expect_equal(limpiar_municipios("Iztapalapa", "09", "clave", FALSE), "09007")
})
test_that("el estado resuelve los nombres repetidos", {
  expect_true(is.na(limpiar_municipios("Benito Juarez", mensajes = FALSE)))
  expect_message(limpiar_municipios("Benito Juarez"), "m\u00e1s de un estado")
  expect_equal(limpiar_municipios(c("Benito Juarez", "Benito Juarez"), c("CDMX", "Quintana Roo"), "clave", FALSE),
               c("09014", "23005"))
  expect_equal(limpiar_municipios("Ecatepec de Morelos", mensajes = FALSE), "Ecatepec de Morelos")
  expect_equal(limpiar_municipios("ECATEPEC", "Edomex", mensajes = FALSE), "Ecatepec de Morelos")
  expect_equal(limpiar_municipios("Benito Juarez", "Quintana Roo", mensajes = FALSE), "Benito Ju\u00e1rez")
})
test_that("los errores de escritura se corrigen sólo con estado", {
  expect_equal(limpiar_municipios("Iztapalpa", "CDMX", mensajes = FALSE), "Iztapalapa")
  expect_true(is.na(limpiar_municipios("Iztapalpa", mensajes = FALSE)))
  expect_message(limpiar_municipios("Iztapalpa"), "Con `estado`")
  expect_equal(limpiar_municipios("Naucalpan", "Edomex", mensajes = FALSE), "Naucalpan de Ju\u00e1rez")
})
test_that("las claves se aceptan y se revisan contra el estado", {
  expect_equal(limpiar_municipios(c("9015", "15106"), mensajes = FALSE), c("Cuauht\u00e9moc", "Toluca"))
  expect_true(is.na(limpiar_municipios("15106", "CDMX", mensajes = FALSE)))
})
test_that("el estado debe tener un largo válido", {
  expect_error(limpiar_municipios(c("a", "b", "c"), c("CDMX", "Jalisco")), "largo")
})
test_that("validar_municipios avisa sin cambiar nada", {
  expect_message(v <- validar_municipios(c("Coyoac\u00e1n", "COYOACAN", "Springfield"), "CDMX"), "No se reconocen")
  expect_equal(v, c(TRUE, FALSE, FALSE))
})
test_that("las conversiones funcionan", {
  expect_equal(as_cve_ent(c("Oaxaca", "edomex")), c("20", "15"))
  expect_equal(as_nombre_estado(c(9, "15")), c("Ciudad de M\u00e9xico", "M\u00e9xico"))
  expect_equal(as_cvegeo("Toluca", "M\u00e9xico"), "15106")
  expect_equal(as_nombre_municipio(c(15106, "09015")), c("Toluca", "Cuauht\u00e9moc"))
  expect_equal(ubicar_municipios(c("09015", "15106")), c("Ciudad de M\u00e9xico", "M\u00e9xico"))
  expect_length(nombres_municipios("CDMX"), 16)
  expect_length(nombres_municipios(), 2469)
  expect_length(nombres_estados(), 32)
  expect_error(nombres_municipios("Narnia"), "No se reconoce")
})
