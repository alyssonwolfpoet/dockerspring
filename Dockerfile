# Etapa 1: Build com Maven
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

# Copia apenas o pom.xml e baixa dependências primeiro (melhora cache)
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Agora copia o restante do projeto
COPY src ./src

# Compila o projeto, gera o JAR (sem testes)
RUN mvn clean package -DskipTests

# Etapa 2: Imagem leve para execução
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

# Copia o JAR da etapa de build
COPY --from=builder /app/target/matriculese-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

# JVM otimizada para produção
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]
