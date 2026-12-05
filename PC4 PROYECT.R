dir.create("resultados", showWarnings = FALSE)

datos <- read.csv("C:/Users/Nicolás Alfaro/Documents/PC4-SISTEMAS/practica.csv", na.strings = "NA")
completos <- na.omit(datos)

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  media = c(mean(completos$horas), mean(completos$puntaje)),
  desviacion_estandar = c(sd(completos$horas), sd(completos$puntaje))
)

write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

png("resultados/dispersion.png")
plot(
  completos$horas,
  completos$puntaje,
  xlab = "Horas de práctica semanal",
  ylab = "Puntaje sobre 20",
  main = "Horas de práctica y puntaje"
)
dev.off()

prueba <- cor.test(completos$horas, completos$puntaje)

writeLines(
  c(
    paste("Registros recibidos:", nrow(datos)),
    paste("Registros analizados:", nrow(completos)),
    "Registro excluido: E11",
    paste("Correlación (r):", round(prueba$estimate, 4)),
    paste("Valor p:", round(prueba$p.value, 6)),
    paste("Intervalo de confianza:", paste(round(prueba$conf.int, 4), collapse = " a "))
  ),
  "resultados/correlacion.txt"
)

writeLines(capture.output(sessionInfo()), "resultados/sesion.txt")