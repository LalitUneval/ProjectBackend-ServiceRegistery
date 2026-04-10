# Use a lightweight Java 21 image
FROM eclipse-temurin:21-jre-alpine

# Set the author label as you wanted
LABEL authors="Lalit"

# Set the working directory inside the container
WORKDIR /app

# Copy the JAR file from your target folder to the container
# Note: You must run 'mvn clean package' on your machine first
COPY target/service-Registry-0.0.1-SNAPSHOT.jar app.jar

# Expose the default Eureka port
EXPOSE 8761

# Start the Service Registry
ENTRYPOINT ["java", "-jar", "app.jar"]