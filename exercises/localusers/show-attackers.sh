#!/bin/bash

usage() {
	echo "Usage: $(basename $0) FILE_NAME"
	echo "Summarize the failed login attempts."
	exit 1
}

if [[ ${#} -ne 1 ]]
then
	echo "$(basename $0): wrong number of arguments." >&2
	usage
fi

FILE_NAME="${1}"

if [[ ! -f ${FILE_NAME} ]]
then
	echo "$(basename $0): ${FILE_NAME} does not exists." >&2
	usage
fi

LIMIT=10

echo "Count, IP, Location"
grep -i "failed" ${FILE_NAME} | awk '{print $(NF - 3)}' | sort | uniq -c | sort -nr | while read COUNT IP
do
	if [[ ${COUNT} -gt ${LIMIT} ]]
	then
		echo "${COUNT}, ${IP}"
	fi
done