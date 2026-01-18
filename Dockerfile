# Etape 1 : Image de base avec Maven pour construire l'application
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copie des fichiers de configuration Maven
COPY pom.xml .
COPY .mvn .mvn
COPY mvnw .

# Telecharge les dependances (mise en cache si pom.xml n'a pas change)
RUN mvn dependency:go-offline -B

# Copie du code source
COPY src ./src

# Construit l'application

RUN mvn clean package -DskipTests

# Etape 2 : Image runtime avec OpenJDK
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

# Copie le JAR depuis l'etape de build
COPY --from=build /app/target/*.jar app.jar

# Expose le port 8080
EXPOSE 8080

# Commande pour lancer l'application
ENTRYPOINT ["java", "-jar", "app.jar"]