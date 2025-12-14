# JDK 25 (Temurin)
FROM eclipse-temurin:25-jdk


# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiamos el JAR generado por Gradle
COPY build/libs/spring_crud-0.0.1-SNAPSHOT.jar app.jar

# Comando de arranque
ENTRYPOINT ["java","-jar","app.jar"]