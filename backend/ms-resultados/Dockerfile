# Imagen para desplegar ms-resultados en Render.
# Se construye desde la carpeta backend/ (dockerContext en render.yaml).

# 1) Compilación con el wrapper de Gradle
FROM eclipse-temurin:17-jdk AS compilacion
WORKDIR /fuente
COPY . .
# gradlew puede venir con saltos de línea de Windows: se limpian y se marca como ejecutable
RUN tr -d '\015' < gradlew > gradlew.lf && mv gradlew.lf gradlew && chmod +x gradlew \
    && ./gradlew :ms-resultados:bootJar --no-daemon -q

# 2) Imagen final, solo con el JRE y el jar
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=compilacion /fuente/ms-resultados/build/libs/ms-resultados.jar app.jar
# El plan gratuito de Render tiene 512 MB y 0,1 CPU: se limita la memoria de la JVM y se acelera
# el arranque (compilador JIT simple e inicialización diferida de Spring): ~1 minuto en vez de ~2,5.
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=65 -XX:+UseSerialGC -Xss512k -XX:TieredStopAtLevel=1"
ENV SPRING_MAIN_LAZY_INITIALIZATION=true
EXPOSE 8082
CMD ["java", "-jar", "app.jar"]
