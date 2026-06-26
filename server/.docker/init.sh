#!/bin/bash

healthcheck() {
    while ! iris session IRIS 2>/dev/null; do
        echo "IRIS is not ready yet. Retrying in 3 seconds..."
        sleep 3
    done
    echo "IRIS is up and running!"
}

load() {
    iris session IRIS -U USER "##class(%SYSTEM.OBJ).LoadDir(\"/home/irisowner/src\",\"ck\",,1)"
}

configs() {
    iris session IRIS -U USER "##class(Config.Api.Gateway).Create()"
}

healthcheck
load
configs