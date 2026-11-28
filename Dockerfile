FROM maven:4.0.0-rc-4-eclipse-temurin-21 AS builder

WORKDIR /app

COPY pom.xml .

#RUN mvn dependency

COPY /src  ./src

RUN mvn clean

RUN mvn package -DskipTests

FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

COPY --from=builder /app/target/springbootapp.jar .

ENTRYPOINT ["java", "-jar","springbootapp.jar"]