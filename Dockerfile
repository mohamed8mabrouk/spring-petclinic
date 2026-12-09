FROM eclipse-temurin:21-jre
LABEL org.opencontainers.image.source="https://github.com/mohamed8mabrouk/spring-petclinic.git"
WORKDIR /app
COPY app.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]
