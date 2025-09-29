FROM bellsoft/liberica-openjdk-alpine-musl:17

WORKDIR /app

COPY . .

RUN chmod +x gradlew
RUN ./gradlew bootJar

RUN cp build/libs/*-SNAPSHOT.jar app.jar

EXPOSE 7502

# Use fixed JAR name
CMD ["java", "-jar", "app.jar"]
