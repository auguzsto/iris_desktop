FROM intersystems/iris-community:latest-cd

COPY --chown=irisowner:irisowner init.sh /tmp/init.sh
COPY --chown=irisowner:irisowner init.sh /tmp/SecurityApplications.xml
RUN chmod +x /tmp/init.sh