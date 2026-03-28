#!/bin/bash

# A list of servers, one per line. 
SERVER_LIST='/vagrant/servers'

# Options for the SSH command.
SSH_OPTIONS='-o ConnectTimeout=5'

usage() {
  # Display the usage and exit 
   echo "Usage: ${0} [-nsv] [-f FILE] COMMAND"
   echo 'Execute COMMAND as a single command on every server.' >&2
   echo " -f FILE   Use FILE for the list of servers. Default ${SERVER_LIST}." >&2
   echo ' -n        Dry run mode. Dispaly the COMMAND that would have been executed and exit it. ' >&2
   echo ' -s        Execute the COMMAND using sudo on the remote server.' >&2
   echo ' -v        Verbose mode. Display the server name before executing COMMAND.' >&2
   exit 1
}


# Make sure script does not begin execution with superuser privilege.
if [[ "${UID}" -eq 0 ]]
then 
  echo "Error: Do not execute as root or sudo. Use the -s option instead." >&2
  usage
fi 

# Parse the option 
while getopts f:nsv OPTION
do 
  case ${OPTION} in 
    f) SERVER_LIST="${OPTARG}" ;;
    n) DRY_RUN='true' ;;
    s) SUDO='sudo' ;;
    v) VERBOSE='true' ;;
    ?) usage ;;
  esac
done

# Remove the options while leaving the remaining arguments.
shift "$(( OPTIND - 1 ))"

# If the user doesn't supply at least one argument, provide help for them. 
if [[ "${#}" -lt 1 ]]
then 
  usage 
fi 

# Anything that remains on the command line is to be treated as a single command.
COMMAND="${@}"


# Make sure the SERVER_LIST file exists.
if [[ ! -e "${SERVER_LIST}" ]]
then 
  echo "Cannot open server list file ${SERVER_LIST}." >&2 
  exit 1
fi 

# Expect the best, prepare for the worst.
EXIT_STATUS='0'


# Loop through the SERVER_LIST
for SERVER in $(cat ${SERVER_LIST})
do 
  if [[ "${VERBOSE}" = 'true' ]]
  then 
    echo "${SERVER}"
  fi 

  SSH_COMMAND="ssh ${SSH_OPTIONS} ${SERVER} ${SUDO} ${COMMAND}"

  # if it's a dry run, don't execute anything, just echo it.
  if [[ "${DRY_RUN}" = 'true' ]]
  then 
    echo "DRY RUN: ${SSH_COMMAND}"
  else 
    ${SSH_COMMAND}
    SSH_EXIT_STATUS="${?}"

    # Capture any non-zero exit status from SSH_COMMAND and report to the user.
    if [[ "${SSH_EXIT_STATUS}" -ne 0 ]]
    then 
      EXIT_STATUS="${SSH_EXIT_STATUS}"
      echo "Execution on ${SERVER} failed." >&2
    fi 
   fi 
done

exit ${EXIT_STATUS} 
