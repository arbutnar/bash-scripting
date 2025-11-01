if [[ ${#} -ne 2 ]]
then
	echo "${0}: wrong number of arguments" >&2
	exit 1
fi

PARENT_DIR="${1}"

mkdir -p ${PARENT_DIR}

INDEX=0

while [[ ${INDEX} -lt ${2} ]]
do
	DIR_NAME=ex$([[ ${INDEX} -lt 10 ]] && echo "0${INDEX}" || echo "${INDEX}")
	mkdir -p "./${PARENT_DIR}/${DIR_NAME}"
	INDEX=$((INDEX + 1))
done
