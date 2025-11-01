#!/bin/bash

if [[ $UID -ne 0 ]]
then
	echo "superuser privileges required"
	exit 1
fi

read -p 'Enter username: ' USERNAME
read -p 'Enter name: ' COMMENT
read -p 'Enter password: ' PASSWORD

useradd -c "${COMMENT}" -m "${USERNAME}"
if [[ ${?} -ne 0 ]]
then
	echo "account was not able to be created"
	exit 1
fi

echo "${PASSWORD}" | passwd --stdin "${USERNAME}"

echo "${USERNAME} ${PASSWORD} ${HOSTNAME}"
