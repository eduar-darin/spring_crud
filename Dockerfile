# Etapa 1: Build con Gradle y JDK 25
FROM eclipse-temurin:25-jdk AS build
WORKDIR /workspace

# Copiamos todo el proyecto
COPY . .

# Ejecutamos Gradle para limpiar y construir el JAR
# Usa el wrapper para garantizar versión reproducible
RUN ./gradlew clean bootJar -x test

# Etapa 2: Runtime con JDK 25
FROM eclipse-temurin:25-jdk
WORKDIR /app

# Copiamos el JAR generado en la etapa anterior
COPY --from=build /workspace/build/libs/*.jar app.jar

# Comando de arranque
ENTRYPOINT ["java","-jar","app.jar"]