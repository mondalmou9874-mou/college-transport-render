FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*
COPY CollegeTransport.war /usr/local/tomcat/webapps/CollegeTransport.war
EXPOSE 8081
CMD ["catalina.sh", "run"]