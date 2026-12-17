# Linux Server Health Monitoring & Troubleshooting Toolkit

A lightweight, Bash-based toolkit for monitoring Linux server health, diagnosing network connectivity issues, analysing system logs, checking services, and generating health reports.

The toolkit provides a simple command-line interface with both interactive and direct command execution modes.

## Features

### 1. System Health Monitoring
- Monitor CPU usage.
- Check memory utilization.
- Monitor system load average.
- Check disk space and inode usage.
- Identify top resource-consuming processes.
- Detect zombie processes.

### 2. Network Diagnostics
- Display network interfaces.
- Check the default gateway and routing information.
- Test network connectivity using ping.
- Verify DNS resolution.
- Check TCP port connectivity.
- Display listening network sockets.

### 3. Log Analysis
- Detect failed SSH login attempts.
- Identify suspicious source IP addresses.
- Find frequently targeted usernames.
- Detect system errors.
- Identify Out-of-Memory (OOM) events.
- Detect disk-related errors and segmentation faults.

### 4. Service Monitoring
- Check systemd service status.
- Identify inactive services.
- Detect failed system services.

### 5. Guided Troubleshooting
- CPU-related diagnostics.
- Memory-related diagnostics.
- Disk space troubleshooting.
- Network connectivity troubleshooting.
- Service-related troubleshooting.

### 6. Report Generation
- Generate timestamped health reports.
- Combine system monitoring and diagnostic results.
- Support optional scheduled reporting through cron.

## Project Structure

```text
server-health-toolkit/
│
├── bin/
│   └── shmt
│
├── lib/
│   └── common.sh
│
├── modules/
│   ├── health.sh
│   ├── network.sh
│   ├── logs.sh
│   ├── services.sh
│   ├── troubleshoot.sh
│   └── report.sh
│
├── config/
│   └── toolkit.conf
│
├── samples/
│   ├── auth.log
│   └── syslog
│
├── tests/
│   └── run_tests.sh
│
├── install.sh
├── README.md
└── .gitignore
```

## Requirements

- Linux operating system.
- Bash 4.0 or later.
- `iproute2` for network information.
- `iputils-ping` for connectivity checks.
- `procps` for process and system information.
- `systemd` for service monitoring.
- Appropriate permissions to read system logs.

Some optional commands may not be available on every Linux distribution.

## Installation

### Step 1: Clone the repository

```bash
git clone https://github.com/divyabelkhude29/Linux-Server-Health-Monitoring-Toolkit.git
```

### Step 2: Navigate to the project directory

```bash
cd Linux-Server-Health-Monitoring-Toolkit
```

### Step 3: Install dependencies

For Ubuntu/Debian:

```bash
sudo apt update
sudo apt install -y bash procps iproute2 iputils-ping
```

### Step 4: Run the installation script

```bash
bash install.sh
```

The installer places the toolkit command in:

```text
~/.local/bin/shmt
```

If needed, add this directory to your PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

## Usage

You can run the toolkit directly from the project directory.

### 1. Interactive Menu

```bash
bash bin/shmt
```

The interactive menu provides:

```text
1) Health
2) Network
3) Logs
4) Services
5) Troubleshoot
6) Report
q) Quit
```

Select the required option to perform the corresponding diagnostic.

### 2. Run All Checks

```bash
bash bin/shmt all
```

This runs the available system health, network, log, and service checks.

### 3. Run Individual Modules

```bash
bash bin/shmt health
bash bin/shmt network
bash bin/shmt logs
bash bin/shmt services
bash bin/shmt troubleshoot
```

### 4. Analyse Sample Logs

Run the following command to test log analysis using the included sample files:

```bash
bash bin/shmt logs samples/auth.log samples/syslog
```

The sample logs demonstrate failed login detection, suspicious IP identification, system errors, OOM events, and segmentation faults.

### 5. Generate a Report

Open the interactive menu:

```bash
bash bin/shmt
```

Select:

```text
6) Report
```

The toolkit generates a timestamped report according to its report configuration.

### 6. Optional Scheduled Reports

To configure the optional hourly cron reporting:

```bash
bash install.sh --cron
```

Review the generated cron entry and verify that the scheduled command is configured correctly for your environment.

## Running Tests

The project includes a test script for validating the toolkit's main functionality.

Execute:

```bash
bash tests/run_tests.sh
```

The test suite checks:

- Failed login counting.
- Top source IP identification.
- Top username identification.
- OOM event detection.
- Segmentation fault detection.
- Health monitoring execution.
- CPU information output.
- Input validation.

A successful test run should display:

```text
8 passed, 0 failed
```

## Configuration

The configuration file is located at:

```text
config/toolkit.conf
```

It contains toolkit settings such as log file locations and monitoring configuration.

Review this file before running the toolkit on a different Linux distribution.

For RHEL-based distributions, typical log paths are:

```bash
AUTH_LOG="/var/log/secure"
SYS_LOG="/var/log/messages"
```

Service names may also differ:

```text
Ubuntu/Debian: ssh, cron
RHEL-based:    sshd, crond
```

Only trusted users should be allowed to modify the configuration because it is sourced as Bash shell code.

## Exit Codes

| Exit Code | Meaning |
|---|---|
| 0 | All checks completed without warnings or failures |
| 1 | Warnings detected |
| 2 | Failures detected |
| 3 | Usage or setup error |

## Permissions

Some system monitoring operations require elevated permissions.

If log access or service information is restricted, run the relevant command with `sudo`:

```bash
sudo bash bin/shmt all
```

Use elevated permissions only when necessary.

## Running on Windows with WSL 2

This project can also be tested on Windows using Windows Subsystem for Linux (WSL 2).

1. Install WSL 2 and an Ubuntu distribution.
2. Open the Ubuntu terminal.
3. Navigate to the project directory.
4. Install the required Linux packages.
5. Run the installation and test commands.

Example:

```bash
cd /mnt/c/Users/LENOVO/Downloads/server-health-toolkit/server-health-toolkit

bash install.sh

bash tests/run_tests.sh

bash bin/shmt all
```

**Note:** WSL does not behave exactly like a dedicated Linux server. Some systemd services, disk mount statistics, and system logs may differ depending on WSL configuration. For full server monitoring, use a Linux virtual machine or physical Linux server.

## Limitations

- Some checks depend on Linux utilities installed on the host.
- Access to protected system logs may require sudo.
- Service monitoring depends on systemd availability.
- Network and disk results can vary between Linux distributions and WSL environments.
- Cron-based reporting requires a working cron service.

## Future Enhancements

- Web-based monitoring dashboard.
- Email notifications for critical alerts.
- Historical health metrics and trend analysis.
- Custom alert thresholds.
- Remote server monitoring through SSH.
- Export reports in additional formats.

## Technologies Used

- **Bash Shell Scripting**
- **Linux Command-Line Utilities**
- **Systemd**
- **Cron**
- **Git and GitHub**
- **WSL 2 / Ubuntu** for Windows-based development and testing.
