#!/bin/bash -eu

SCRIPT_DIR=$(cd `dirname $0` && pwd)
WORK_DIR=${SCRIPT_DIR}/work_rcars4_xen
mkdir -p ${WORK_DIR}
MACHINE=s4sk
USING_DOMU=no

Usage () {
    echo "Usage:"
    echo "    $0 <board_option> <options>"
    echo "board_option:"
    echo "    s4sk:         Build for S4SK board(default)"
    echo "    spider:       Build for Spider board"
    echo "options:"
    echo "    -h | --help:          Show this help"
    exit
}
for arg in $@; do
    if [[ "$arg" == "s4sk" ]]; then
        MACHINE=s4sk
    elif [[ "$arg" == "spider" ]]; then
        MACHINE=spider
    elif [[ "$arg" == "-h" ]] || [[ "$arg" == "--help" ]]; then
        Usage; exit
    elif [[ "$arg" == "-u" ]] || [[ "$arg" == "--domu" ]]; then
        USING_DOMU=yes
    fi
done

cd ${WORK_DIR}
cp -f ../rcar-s4-xen.yaml ./

rm -rf yocto-${MACHINE}/build-dom*/conf
moulin rcar-s4-xen.yaml \
    --MACHINE ${MACHINE} \
    --ENABLE_DOMU ${USING_DOMU} \

ninja
ninja full.img.gz

