#!/bin/bash

if [[ $UID -ne 0 ]]
then
	echo "superuser privileges required" >&2
	exit 1
fi

if [[ $# -lt 1 ]]
then
	echo "$(basename ${0}): missing username" >&2
	exit 1
fi

USERNAME=${1}
shift
COMMENT="${*}"

useradd -c "${COMMENT}" -m "${USERNAME}" &> /dev/null
if [[ ${?} -ne 0 ]]
then
	echo "${USERNAME} account has not been created" >&2
	exit 1
fi

PASSWORD=$(date +%s%N | sha256sum | head -c48)
echo ${PASSWORD} | passwd --stdin ${USERNAME} &> /dev/null

if [[ ${?} -ne 0 ]]
then
	echo "password has not been set" >&2
	exit 1
fi

passwd -e ${USERNAME} &> /dev/null

echo ${USERNAME}
echo ${PASSWORD}
echo ${HOSTNAME}