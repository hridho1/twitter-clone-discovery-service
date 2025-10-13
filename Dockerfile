FROM gradle:8.7-jdk17 AS build
WORKDIR /workspace

# Copy build files first to leverage Docker layer caching
COPY build.gradle settings.gradle gradlew gradlew.bat ./
COPY gradle gradle

# Copy application sources
COPY src src

# Build the Spring Boot executable jar
RUN ./gradlew bootJar --no-daemon


FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the fat jar from the build stage
COPY --from=build /workspace/build/libs/*SNAPSHOT.jar app.jar

EXPOSE 8761
ENTRYPOINT ["java","-jar","app.jar"]
