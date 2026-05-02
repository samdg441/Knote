FROM maven:3.9-eclipse-temurin-21-alpine AS builder
WORKDIR /build
COPY . .
RUN mvn -DskipTests clean package

FROM eclipse-temurin:21-alpine
WORKDIR /opt
ENV PORT=8080
EXPOSE 8080
COPY --from=builder /build/target/*.jar /opt/app.jar
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar /opt/app.jar"]
