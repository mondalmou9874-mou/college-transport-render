FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*
COPY ROOT.war /usr/local/tomcat/webapps/ROOT.war
ENV DB_URL=jdbc:h2:/usr/local/tomcat/collegetransport
EXPOSE 8081