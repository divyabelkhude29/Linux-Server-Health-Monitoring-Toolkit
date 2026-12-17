# Linux Server Health Monitoring & Troubleshooting Toolkit

A Bash toolkit that checks server health, diagnoses network problems and analyses logs.

## Quick start
    unzip server-health-toolkit.zip && cd server-health-toolkit
    bash install.sh            # add --cron for hourly reports
    bash bin/shmt              # interactive menu
    bash bin/shmt all
    bash bin/shmt logs samples/auth.log samples/syslog   # demo
    bash tests/run_tests.sh

## Features
- Health: CPU, memory, load, disk, inodes, top processes, zombies
- Network: interfaces, default route, ping, DNS, TCP ports, listening sockets
- Logs: failed SSH logins by IP and user, errors, OOM, disk errors, segfaults
- Services: systemd status and failed units
- Troubleshooting: guided CPU, memory, disk, network and service checks
- Reports: timestamped text files, optional cron schedule

## Structure
    bin/shmt            command-line entry point
    lib/common.sh       shared output helpers
    modules/            one file per feature
    config/toolkit.conf thresholds, hosts, services, log paths
    samples/  tests/    demo logs and tests

## Exit codes
0 healthy, 1 warnings, 2 failures, 3 usage or setup error.

## Requirements
Linux with Bash 4+. Optional: iproute2, iputils-ping, procps, systemd.
On RHEL-based systems set AUTH_LOG=/var/log/secure and SYS_LOG=/var/log/messages,
and use service names sshd and crond.

## Notes
The config file is sourced as shell code, so only trusted users should be able to edit it.
Reading system logs may need sudo.
