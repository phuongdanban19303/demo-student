# Stage 1: Build
FROM gradle:8.14.3-jdk17 AS builder

WORKDIR /build

COPY . .

RUN gradle build -x test --no-daemon


# Stage 2: Runtime
FROM eclipse-temurin:17-jdk-jammy

WORKDIR /app

COPY --from=builder /build/build/libs/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]