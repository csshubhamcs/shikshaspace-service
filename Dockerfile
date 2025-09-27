# Simple multi-stage Dockerfile for shikshaspace-service
FROM gradle:8-jdk17 AS builder

WORKDIR /app

# Copy Gradle files
COPY build.gradle settings.gradle gradlew ./
COPY gradle gradle

# Make gradlew executable
RUN chmod +x gradlew

# Copy source
COPY src src

# Build application
RUN ./gradlew bootJar

# Runtime stage
FROM openjdk:17-jre-slim

WORKDIR /app

# Copy JAR from builder
COPY --from=builder /app/build/libs/*.jar app.jar

# Expose port
EXPOSE 7501

# Run application
ENTRYPOINT ["java", "-jar", "app.jar"]
