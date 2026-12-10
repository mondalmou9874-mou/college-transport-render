# Put the exported ROOT.war (Eclipse: Export > WAR file, name it ROOT.war) next to this file.
FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*
COPY ROOT.war /usr/local/tomcat/webapps/ROOT.war
# Default: file database inside the container (erased on redeploy). Override DB_URL for a permanent database.
ENV DB_URL=jdbc:h2:/usr/local/tomcat/collegetransport
EXPOSE 8081
