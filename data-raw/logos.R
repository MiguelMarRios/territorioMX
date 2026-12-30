# Logos de los siete paquetes. Cada uno es una gráfica hecha con datos reales.
#   territorioMX  límites municipales alrededor de la ciudad de Oaxaca (INEGI)
#   contextoMX    árboles en la calle por AGEB, centro de la Ciudad de México (Censo 2020)
#   hwiseMX       distribución municipal de viviendas sin agua entubada en 9 estados (CONAPO 2020)
#   encuestasMX   ingreso por hogar y su intervalo de confianza en 14 estados (ENIGH 2024)
#   ensanutMX     adultos con diagnóstico de diabetes, un rayo por estado (ENSANUT 2024)
#   graficasMX    viviendas que reciben agua diario, por estado; en rojo, la Ciudad de México (ENIGH 2024)
#   eleccionesMX  cuántos municipios hubo en cada nivel de participación, elección presidencial de 2024 (INE)
# Uso: Rscript logos.R carpeta_con_la_letra carpeta_de_salida carpeta_de_mapas [los que quieras]
suppressPackageStartupMessages({library(ggplot2); library(sf)})
sf_use_s2(FALSE); a <- commandArgs(TRUE); letra <- a[1]; salida <- a[2]; kit <- a[3]; cuales <- a[-(1:3)]
systemfonts::register_font("Franklin", plain = file.path(letra, "LibreFranklin-Bold.ttf"))
hexagono <- function(r = 1) { a <- pi / 180 * c(30, 90, 150, 210, 270, 330, 30); st_polygon(list(r * cbind(cos(a), sin(a)))) }
caja <- function(x0, y0, x1, y1) st_polygon(list(cbind(c(x0, x1, x1, x0, x0), c(y0, y0, y1, y1, y0))))
corte <- -0.45
ventana <- st_sfc(st_intersection(hexagono(), caja(-1, corte, 1, 1))); base <- st_sfc(st_intersection(hexagono(), caja(-1, -1, 1, corte)))
recorta <- function(g) { g <- st_sf(g); st_agr(g) <- "constant"; suppressWarnings(st_intersection(st_make_valid(g), ventana)) }
encuadra <- function(g, centro, ancho, y = 0.27) { st_geometry(g) <- (st_geometry(g) - centro) * (2 / ancho) + c(0, y); st_crs(g) <- NA; recorta(g) }
logo <- function(nombre, capas, fondo, color, letra = "white", tam = 4.3) {
  p <- ggplot() + geom_sf(data = ventana, fill = fondo, colour = NA) + capas + geom_sf(data = base, fill = color, colour = NA) +
    geom_sf(data = st_sfc(st_difference(hexagono(), hexagono(0.955))), fill = color, colour = NA) +
    annotate("text", x = 0, y = -0.58, label = nombre, family = "Franklin", colour = letra, size = tam) +
    coord_sf(xlim = c(-0.87, 0.87), ylim = c(-1, 1), expand = FALSE, datum = NA) + theme_void()
  ggsave(file.path(salida, paste0(nombre, ".png")), p, device = ragg::agg_png, width = 1.74, height = 2, dpi = 600, bg = "transparent"); cat("Listo:", nombre, "\n")
}
va <- function(x) !length(cuales) || x %in% cuales

if (va("territorioMX")) { library(contextoMX)
  oax <- st_transform(obtener_contexto(c("Oaxaca", "Puebla", "Guerrero", "Veracruz"), variables = "poblacion", geometria = TRUE, mensajes = FALSE), 6372)
  ctr <- st_coordinates(st_transform(st_sfc(st_point(c(-97.0, 17.2)), crs = 4326), 6372))[1, ]
  logo("territorioMX", geom_sf(data = encuadra(oax, ctr, 170000), fill = "#FFFFFF", colour = "#161616", linewidth = 0.22), "#FFFFFF", "#161616") }

if (va("contextoMX")) { library(contextoMX)
  ag <- st_transform(obtener_contexto(c("CDMX", "Edomex"), variables = "pct_pob_arboles", nivel = "ageb", geometria = TRUE, mensajes = FALSE), 6372)
  ctr <- st_coordinates(st_transform(st_sfc(st_point(c(-99.155, 19.405)), crs = 4326), 6372))[1, ]
  g <- encuadra(ag, ctr, 22000); g$k <- cut(g$pct_pob_arboles, c(-1, 5, 20, 45, 75, 100))
  logo("contextoMX", list(geom_sf(data = g, aes(fill = k), colour = "white", linewidth = 0.06, show.legend = FALSE),
       scale_fill_manual(values = c("#E9EFEA", "#BCD6BF", "#84B78C", "#3F8F55", "#0F5A2E"), na.value = "#DADDDB")), "white", "#0B3B20") }

if (va("hwiseMX")) { library(hwiseMX); c0 <- cobertura_mx
  v <- split(log10(pmax(c0$sin_agua_entubada, 0.1)), c0$nombre_estado); v <- v[lengths(v) >= 38]; v <- v[order(-vapply(v, stats::median, 0))]
  v <- v[round(seq(1, length(v), length.out = 9))]; azul <- grDevices::colorRampPalette(c("#CFE3E6", "#7FB3BD", "#2F7C8C", "#124650"))(length(v))
  capas <- lapply(seq_along(v), function(i) { d <- stats::density(v[[i]], from = -1.05, to = 2, n = 300, bw = 0.16)
    x <- -0.95 + 1.9 * (d$x + 1.05) / 3.05; y <- 0.60 - 0.125 * (i - 1) + 0.36 * d$y / max(d$y)
    geom_sf(data = recorta(st_sf(geometry = st_sfc(st_polygon(list(rbind(cbind(x, y), c(0.95, -1), c(-0.95, -1), c(x[1], y[1]))))))), fill = azul[i], colour = "white", linewidth = 0.28) })
  logo("hwiseMX", capas, "white", "#0D3640") }

if (va("encuestasMX")) { library(encuestasMX)
  e <- leer_encuesta("enigh", 2024, "concentrado", mensajes = FALSE); r <- calcular_indicador(e, "ingreso_corriente", por = "cve_ent", mensajes = FALSE)
  nac <- calcular_indicador(e, "ingreso_corriente", mensajes = FALSE)$estimacion; r <- r[order(r$estimacion), ][round(seq(1, 32, length.out = 14)), ]; n <- nrow(r)
  ex <- function(z) -0.66 + 1.22 * (z - min(r$li)) / (max(r$ls) - min(r$li)); y <- seq(-0.36, 0.62, length.out = n)
  barras <- st_sf(geometry = st_sfc(lapply(seq_len(n), function(i) caja(ex(r$li[i]), y[i] - 0.0085, ex(r$ls[i]), y[i] + 0.0085))))
  puntos <- st_sf(a = r$estimacion > nac, geometry = st_buffer(st_sfc(lapply(seq_len(n), function(i) st_point(c(ex(r$estimacion[i]), y[i])))), 0.029))
  linea <- st_sf(geometry = st_sfc(caja(ex(nac) - 0.005, -1, ex(nac) + 0.005, 1)))
  logo("encuestasMX", list(geom_sf(data = recorta(linea), fill = "#9A9A9A", colour = NA), geom_sf(data = recorta(barras), fill = "#262626", colour = NA),
       geom_sf(data = recorta(puntos), aes(fill = a), colour = NA, show.legend = FALSE), scale_fill_manual(values = c("#262626", "#D0021B"))), "white", "#8E1027") }

if (va("ensanutMX")) { es <- read.csv(file.path(kit, "estados.csv.gz"), check.names = FALSE)
  z <- sort(unlist(es[es$id == "ensanut_2024.adultos_a0301.si", -1])); stopifnot(length(z) == 32); an <- pi / 2 - (seq_along(z) - 1) / 32 * 2 * pi; r <- 0.2 + 0.40 * z / max(z)
  g <- st_sf(k = z, geometry = st_sfc(lapply(seq_along(z), function(i) { w <- 0.078; s <- seq(-w, w, length.out = 9) + an[i]
    st_polygon(list(rbind(cbind(0.17 * cos(s), 0.17 * sin(s)), cbind(r[i] * cos(rev(s)), r[i] * sin(rev(s))), 0.17 * c(cos(s[1]), sin(s[1]))))) })))
  st_geometry(g) <- st_geometry(g) + c(0, 0.19)
  logo("ensanutMX", list(geom_sf(data = recorta(g), aes(fill = k), colour = NA, show.legend = FALSE), scale_fill_gradientn(colours = c("#F9B4C0", "#E2476B", "#8C0F4A"))), "white", "#4A0A33") }

if (va("graficasMX")) { es <- read.csv(file.path(kit, "estados.csv.gz"), check.names = FALSE)
  z <- sort(unlist(es[es$id == "enigh_2024.viviendas_dotac_agua.diario", -1])); z <- z[-1]; n <- length(z); rojo <- names(z) == "e09"   # sin el más bajo, para que queden 31 y el centro caiga en una barra
  x <- seq(-0.80, 0.80, length.out = n); w <- 0.0185; h <- corte + 1.12 * z / 100
  g <- st_sf(k = rojo, geometry = st_sfc(lapply(seq_len(n), function(i) caja(x[i] - w, -1, x[i] + w, h[i]))))
  logo("graficasMX", list(geom_sf(data = recorta(g), aes(fill = k), colour = NA, show.legend = FALSE), scale_fill_manual(values = c("#BDBDBD", "#FF2A2A"))), "#161616", "#161616") }

if (va("eleccionesMX")) { library(eleccionesMX); d <- obtener_votos("presidencia", 2024, mensajes = FALSE); q <- pmin(pmax(d$participacion, 34), 91.9)
  k <- table(cut(q, seq(34, 92, 2), right = FALSE)); n <- length(k); x <- seq(-0.8, 0.8, length.out = n); f <- 30; w <- 0.0235   # cada boleta son 12 municipios
  b <- do.call(rbind, lapply(seq_len(n), function(i) { m <- round(k[i] / 12); if (m > 0) data.frame(x = x[i], y = corte + 0.03 + 0.058 * (seq_len(m) - 1), a = seq(34, 90, 2)[i] >= 60) }))
  g <- st_sf(a = b$a, geometry = st_sfc(lapply(seq_len(nrow(b)), function(i) caja(b$x[i] - w, b$y[i], b$x[i] + w, b$y[i] + 0.044))))
  logo("eleccionesMX", list(geom_sf(data = recorta(g), aes(fill = a), colour = NA, show.legend = FALSE), scale_fill_manual(values = c("#9FA9D1", "#1D2550"))), "white", "#1D2550") }
