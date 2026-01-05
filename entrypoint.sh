#!/bin/bash

set -e

/usr/bin/brsaneconfig4 -a \
    name=${DEVICE_NAME} \
    model=${DEVICE_MODEL} \
    nodename=${DEVICE_NODE}
/opt/brother/scanner/brscan-skey/brscan-skey-exe -l
/opt/brother/scanner/brscan-skey/brscan-skey-exe
