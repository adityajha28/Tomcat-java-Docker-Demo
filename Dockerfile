# Stage 1: Build WAR with Maven + JDK 21
FROM maven:3.9-eclipse-temurin-21 AS builder
WORKDIR /app

COPY pom.xml .
RUN mvn -B dependency:go-offline

COPY src ./src
RUN mvn -B clean package -DskipTests

# Stage 2: Deploy WAR onto Apache Tomcat 11
FROM tomcat:11.0-jre21-temurin-noble
RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=builder /app/target/hello.war /usr/local/tomcat/webapps/hello.war

EXPOSE 8080
CMD ["catalina.sh", "run"]