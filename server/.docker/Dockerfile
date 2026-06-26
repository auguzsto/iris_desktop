FROM intersystems/iris-community:latest-cd

COPY --chown=irisowner:irisowner init.sh /tmp/init.sh
COPY --chown=irisowner:irisowner password.txt /tmp/password.txt
RUN chmod +x /tmp/init.sh