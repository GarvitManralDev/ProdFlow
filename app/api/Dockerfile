# ==================================================
# BUILD STAGE
# ==================================================

# Naming this stage "build" lets us reference it later.
FROM eclipse-temurin:21-jdk AS build

# Set the working directory inside the container.
WORKDIR /src

# Copy Maven Wrapper configuration and project files.
# .mvn gets its own COPY: when a directory is one of several sources,
# Docker copies its contents, not the directory itself.
COPY .mvn .mvn
COPY mvnw pom.xml ./

# Download Maven dependencies before copying source code.
RUN ./mvnw -B -q dependency:go-offline

# Copy application source code into the container.
COPY src ./src

# Compile and package the Spring Boot application.
# -DskipTests skips test execution.
# Expected output: /src/target/api.jar
RUN ./mvnw -B -q package -DskipTests


# ==================================================
# RUNTIME STAGE
# ==================================================

# Use Java 21 JRE instead of JDK.
# We only need to execute the JAR, not compile Java code.
# This keeps the final image smaller.
FROM eclipse-temurin:21-jre

# Configure JVM memory usage and OutOfMemoryError handling.
# Use up to 75% of detected container memory for the heap.
# Exit if the JVM encounters an OutOfMemoryError.
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError"

# Create a dedicated non-root user for better security.
# UID 10001 identifies this user inside the container.
RUN useradd --uid 10001 app

# Set the runtime working directory.
WORKDIR /app

# Copy the executable JAR from the build stage.
# We copy only the JAR, not the JDK, Maven or source code.
COPY --from=build /src/target/api.jar app.jar

# Run the application as the non-root user.
USER 10001

# Document that the application listens on port 8080.
# This does not publish the port to the host machine.
EXPOSE 8080

# Define the main process that starts the application.
ENTRYPOINT ["java", "-jar", "app.jar"]
