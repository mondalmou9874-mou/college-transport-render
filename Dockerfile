FROM tomcat:10.1-jdk17

# Remove default ROOT app and deploy our WAR as ROOT
RUN rm -rf /usr/local/tomcat/webapps/*
COPY ROOT.war /usr/local/tomcat/webapps/ROOT.war

# Bind Tomcat connector to Render's dynamic $PORT (default 8081 locally)
ENV PORT=8081
CMD ["sh", "-c", "sed -i \"s/port=\\\"8081\\\"/port=\\\"${PORT:-8081}\\\"/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
