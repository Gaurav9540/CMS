# FROM tomcat:9.0-jdk17-temurin
# RUN rm -rf /usr/local/tomcat/webapps/*
# COPY target/*.war /usr/local/tomcat/webapps/ROOT.war
# EXPOSE 8080
# CMD ["catalina.sh", "run"]

FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY target/JWT-with-Spring-Security-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
# CMD ["java", "-jar", "app.jar"]
ENTRYPOINT ["java", "-jar", "app.jar", "--server.port=8080", "--server.address=0.0.0.0"]


