#!/bin/bash

./install.sh

mkdir -p ${PREFIX}/bin/

cp *.py ${PREFIX}/bin/
cp mitofinder ${PREFIX}/bin/
cp ./arwen/arwen ${PREFIX}/bin/
cp Mitofinder.config ${PREFIX}/bin/
cp -r ./mitfi ${PREFIX}/bin/mitfi

chmod +x ${PREFIX}/bin/arwen
chmod +x ${PREFIX}/bin/mitofinder

touch ${PREFIX}/bin/install.sh.ok


# modify config file
CONFIG_BIN_VARIABLE="${PREFIX}/bin/"
sed -i "s|CONFIG_BIN|${CONFIG_BIN_VARIABLE}|g" ${PREFIX}/bin/Mitofinder.config
sed -i "s|CONFIG_BIN|${CONFIG_BIN_VARIABLE}|g" ${PREFIX}/bin/mitfi/mitfi_config.txt

# set mitofinder variables
mkdir -p ${PREFIX}/etc/conda/activate.d ${PREFIX}/etc/conda/deactivate.d
cat <<EOF >> ${PREFIX}/etc/conda/activate.d/mitofinder.sh
export CONFIG_BIN_VARIABLE=${PREFIX}/bin/
EOF

cat <<EOF >> ${PREFIX}/etc/conda/deactivate.d/mitofinder.sh
unset CONFIG_BIN_VARIABLE
EOF
