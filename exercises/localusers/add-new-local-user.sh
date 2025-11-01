#!/bin/bash

if [[ $UID -ne 0 ]]
then
	echo "superuser privileges required"
	exit 1
fi

if [[ $# -lt 1 ]]
then
	echo "$(basename ${0}): missing username"
	exit 1
fi

USERNAME=${1}
shift
COMMENT="${*}"

useradd -c "${COMMENT}" -m "${USERNAME}"
if [[ ${?} -ne 0 ]]
then
	echo "${USERNAME} account has not been created"
	exit 1
fi

PASSWORD=$(date +%s%N | sha256sum | head -c48)
echo ${PASSWORD} | passwd --stdin ${USERNAME}

if [[ ${?} -ne 0 ]]
then
	echo "password has not been set"
	exit 1
fi

passwd -e ${USERNAME}

echo ${USERNAME}
echo ${PASSWORD}
echo ${HOSTNAME}