# JAR déjà construit et testé par le job package de GitHub Actions
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY docker-artifact/roombook-api-1.0.0-SNAPSHOT.jar app.jar
RUN useradd --create-home appuser
USER appuser
ENTRYPOINT ["java", "-jar", "app.jar"]
