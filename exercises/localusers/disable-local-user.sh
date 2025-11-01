#!/bin/bash

usage() {
	echo "Usage: $(basename $0) [-dra] USER_NAME [USER_NAME]..." >&2
	echo "Disables, deletes, and optionally archives a local account."
	echo "	-d: Deletes account."
	echo "	-r: Removes home dir associated with account."
	echo "	-a: Creates an archive of the home directory associated with the accounts(s) and stores the archive in the /archives directory."
	exit 1
}

archive() {
	local ARCHIVE_FILE="${ARCHIVE_DIR}/${USER_NAME}.tgz"
	local HOME_DIR="/home/${USER_NAME}"

	if [[ ! -d ${HOME_DIR} ]]
	then
		echo "${HOME_DIR} does not exists."
		return
	fi

	mkdir -p ${ARCHIVE_DIR}
	tar -zcf ${ARCHIVE_FILE} ${HOME_DIR} &> /dev/null
	if [[ ${?} -ne 0 ]]
	then
		echo "${ARCHIVE_FILE} has not been created."
	else
		echo "${ARCHIVE_FILE} has been created."
	fi
}

delete() {
	if [[ "$(id -u ${USER_NAME})" -lt 1000 ]]  &> /dev/null
	then
		echo "${USER_NAME}'s account cannot be deleted."
		return
	fi
	userdel ${USER_NAME} &> /dev/null
	if [[ ${?} -ne 0 ]]
	then
		echo "${USER_NAME}'s account has not been deleted."
	else
		echo "${USER_NAME}'s account has been deleted."
	fi
}

disable() {
	if [[ "$(id -u ${USER_NAME})" -lt 1000 ]] &> /dev/null
	then
		echo "${USER_NAME}'s account cannot be disabled."
		return
	fi
	chage -E 0 ${USER_NAME} &> /dev/null
	if [[ ${?} -ne 0 ]]
	then
		echo "${USER_NAME} account has not been disabled"
	else
		echo "${USER_NAME} account has been disabled"
	fi
}

remove() {
	local HOME_DIR="/home/${USER_NAME}"

	rm -r ${HOME_DIR} &> /dev/null
	if [[ ${?} -ne 0 ]]
	then
		echo "${HOME_DIR} has not been removed."
	else
		echo "${HOME_DIR} has been removed."
	fi
}

if [[ $UID -ne 0 ]]
then
	echo "superuser privileges required." >&2
	exit 1
fi

readonly ARCHIVE_DIR="/archives"

ARCHIVE=0
DELETE=0
REMOVE=0

while getopts adr OPTION
do
	case ${OPTION} in
		a) ARCHIVE=1 ;;
		d) DELETE=1 ;;
		r) REMOVE=1 ;;
		?) usage ;;
	esac
done
shift "$(( OPTIND - 1 ))"

if [[ ${#} -lt 1 ]]
then
	echo "$(basename ${0}): missing argument(s)." >&2
	usage
fi

for USER_NAME in ${@}
do
	echo "${USER_NAME}:"
	if [[ ${ARCHIVE} -eq 1 ]]
	then
		archive
	fi
	if [[ ${DELETE} -eq 1 ]]
	then
		delete
	else
		disable
	fi
	if [[ ${REMOVE} -eq 1 ]]
	then
		remove
	fi
done