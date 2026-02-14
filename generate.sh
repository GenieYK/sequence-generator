#!/bin/sh

if [ -L $0 ]; then
    SEQUENCE_GENERATOR_ROOT=$(dirname $(readlink $0))
else
    SEQUENCE_GENERATOR_ROOT=$(cd $(dirname $0); pwd)
fi

export SEQUENCE_GENERATOR_ROOT

SEQUENCE_NAME=$1
CONFIG=$SEQUENCE_GENERATOR_ROOT/config_files/$SEQUENCE_NAME
SEQUENCE_FILE=$SEQUENCE_GENERATOR_ROOT/state/$SEQUENCE_NAME

[ ! -f $CONFIG ] && exit 200

. $CONFIG

[ _$STRING_LENGTH = _ ] && exit 201

if [ ! -e $SEQUENCE_FILE ]; then
    echo 0 > $SEQUENCE_FILE
fi

NUMBER=$(cat $SEQUENCE_FILE)
echo $NUMBER + 1 | bc > $SEQUENCE_FILE

printf "${PREFIX}%0${STRING_LENGTH}d${POSTFIX}\n" $NUMBER
