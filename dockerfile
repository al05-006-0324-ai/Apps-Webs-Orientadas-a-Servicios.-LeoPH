# Usa la imagen oficial de Tomcat 11 con Java 21, ideal para tu proyecto
FROM tomcat:11.0-jdk21

# Elimina la aplicación por defecto de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copia el contenido de tu proyecto (carpeta raíz) a webapps/ROOT en Tomcat
# Esto hará que tu aplicación sea accesible directamente desde la raíz del sitio
COPY app /usr/local/tomcat/webapps/app

# Expone el puerto estándar de Tomcat
EXPOSE 8080

# Comando para iniciar Tomcat
CMD ["catalina.sh", "run"]