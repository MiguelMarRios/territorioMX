# Herramientas internas de texto

acentos <- "\u00e1\u00e9\u00ed\u00f3\u00fa\u00fc\u00f1\u00e0\u00e8\u00ec\u00f2\u00f9\u00e2\u00ea\u00ee\u00f4\u00fb\u00e4\u00eb\u00ef\u00f6\u00c1\u00c9\u00cd\u00d3\u00da\u00dc\u00d1\u00c0\u00c8\u00cc\u00d2\u00d9\u00c2\u00ca\u00ce\u00d4\u00db\u00c4\u00cb\u00cf\u00d6"
sin_acentos <- "aeiouunaeiouaeiouaeioAEIOUUNAEIOUAEIOUAEIO"

# Minúsculas, sin acentos, sin signos y con un solo espacio
normalizar <- function(x) {
  x <- tolower(enc2utf8(as.character(x)))
  x <- chartr(acentos, sin_acentos, x)
  x <- gsub("[^a-z0-9]+", " ", x)
  trimws(x)
}

vacias <- c("de", "del", "la", "las", "los", "el", "y", "municipio", "alcaldia",
            "delegacion", "heroica", "h", "villa", "san", "santa", "santo")

# Sin palabras que suelen sobrar o faltar
esqueleto <- function(x) {
  p <- strsplit(normalizar(x), " ", fixed = TRUE)
  vapply(p, function(w) paste(w[!w %in% vacias], collapse = " "), "")
}

# Coincidencia aproximada: la opción única más parecida, si se parece bastante
parecido <- function(x, opciones, tolerancia = 0.2) {
  out <- rep(NA_integer_, length(x))
  for (i in seq_along(x)) {
    if (is.na(x[i]) || !nzchar(x[i])) next
    d <- utils::adist(x[i], opciones)[1, ]
    lim <- max(1, floor(tolerancia * nchar(x[i])))
    j <- which(d == min(d))
    if (min(d) <= lim && length(j) == 1) out[i] <- j
  }
  out
}

lista <- function(x, n = 6) {
  x <- unique(as.character(x[!is.na(x)]))
  resto <- length(x) - n
  if (resto > 0) x <- x[seq_len(n)]
  x <- paste0("\u201c", x, "\u201d")
  txt <- if (length(x) > 1) paste(paste(x[-length(x)], collapse = ", "), "y", x[length(x)]) else x
  if (resto > 0) txt <- paste0(txt, " y ", resto, " m\u00e1s")
  txt
}

pl <- function(n, uno, varios) if (n == 1) uno else varios

pl <- function(n, uno, varios) if (n == 1) uno else varios

avisar <- function(mensajes, ...) if (isTRUE(mensajes)) cli::cli_inform(c(...), .envir = parent.frame())

es_vacio <- function(x) is.na(x) | !nzchar(trimws(as.character(x)))
