# Multi-Server Runner (Bash)

A simple Bash script for executing commands across multiple Linux servers from a single machine using SSH.

It removes the need to manually log into each server and helps speed up routine administrative tasks.

---

## Environment

Tested in a Vagrant-based setup with one controller node and two managed nodes:

* admin01 → controller
* server01 → managed node
* server02 → managed node

All nodes are connected on a private network.

---

## Setup

### 1. Configure host resolution

On the controller node:


echo "10.1.200.202 server01" | sudo tee -a /etc/hosts
echo "10.1.200.203 server02" | sudo tee -a /etc/hosts


---

### 2. Create server list

echo -e "server01\nserver02" > myservers


---

### 3. Make script executable


chmod 755 multi-server-runner.sh


---

### 4. Configure SSH access (optional but recommended)


ssh-copy-id server01
ssh-copy-id server02


---

# Multi-Server Runner (Bash)

A simple Bash script for executing commands across multiple Linux servers from a single machine using SSH.

It removes the need to manually log into each server and helps speed up routine administrative tasks.

---

## Environment

Tested in a Vagrant-based setup with one controller node and two managed nodes:

* admin01 → controller
* server01 → managed node
* server02 → managed node

All nodes are connected on a private network.

---

## Setup

### 1. Configure host resolution

On the controller node:


echo "10.1.200.202 server01" | sudo tee -a /etc/hosts
echo "10.1.200.203 server02" | sudo tee -a /etc/hosts


---

### 2. Create server list


echo -e "server01\nserver02" > myservers


---

### 3. Make script executable


chmod 755 multi-server-runner.sh


---

### 4. Configure SSH access (optional but recommended)


ssh-copy-id server01
ssh-copy-id server02


---

## Usage


./multi-server-runner.sh [-nsv] [-f FILE] "COMMAND"


---

## Options

* `-f FILE` → specify server list file
* `-n` → dry run (prints commands without executing)
* `-s` → run command with sudo on remote servers
* `-v` → display server names during execution

---

## Examples

Run uptime on all servers:


./multi-server-runner.sh -f myservers "uptime"
```

Check disk usage:


./multi-server-runner.sh -f myservers "df -h"
```

Dry run:


./multi-server-runner.sh -n -f myservers "uptime"
```

---

## Notes

* Commands should be wrapped in quotes
* SSH key-based authentication is recommended for smooth execution
* Works best in environments where nodes are reachable via hostname

---

## Possible Improvements

* Parallel execution
* Output formatting (e.g., colored status)
* Logging for command results

---

## Summary

A lightweight utility for running commands across multiple servers using standard SSH, designed for efficiency and simplicity in day-to-day operations.
## Usage


./multi-server-runner.sh [-nsv] [-f FILE] "COMMAND"
```

---

## Options

* `-f FILE` → specify server list file
* `-n` → dry run (prints commands without executing)
* `-s` → run command with sudo on remote servers
* `-v` → display server names during execution

---

## Examples

Run uptime on all servers:


./multi-server-runner.sh -f myservers "uptime"


Check disk usage:


./multi-server-runner.sh -f myservers "df -h"


Dry run:


./multi-server-runner.sh -n -f myservers "uptime"

---

## Notes

* Commands should be wrapped in quotes
* SSH key-based authentication is recommended for smooth execution
* Works best in environments where nodes are reachable via hostname

---

## Possible Improvements

* Parallel execution
* Output formatting (e.g., colored status)
* Logging for command results

---

## Summary

A lightweight utility for running commands across multiple servers using standard SSH, designed for efficiency and simplicity in day-to-day operations.

