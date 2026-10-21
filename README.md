# Linux System Admin Toolkit

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub last commit](https://img.shields.io/github/last-commit/Akshay94os/linux-system-admin-toolkit)](https://github.com/Akshay94os/linux-system-admin-toolkit/commits/main)
[![GitHub issues](https://img.shields.io/github/issues/Akshay94os/linux-system-admin-toolkit)](https://github.com/Akshay94os/linux-system-admin-toolkit/issues)

A comprehensive collection of essential scripts and tools designed for efficient Linux system administration.

---

## 📖 Overview

The **Linux System Admin Toolkit** is a curated repository of scripts and utilities aimed at simplifying and automating common system administration tasks on Linux-based operating systems. From monitoring system resources to managing users, network configurations, and performing routine maintenance, this toolkit provides ready-to-use solutions to enhance productivity and ensure system stability.

**Key Value Proposition:**
*   **Automate Repetitive Tasks:** Reduce manual effort for routine operations.
*   **Streamline Operations:** Simplify complex administrative procedures with easy-to-use scripts.
*   **Enhance System Management:** Gain better control and insights into your Linux systems.
*   **Improve Troubleshooting:** Quickly diagnose and resolve common system issues.

**Target Audience:** System administrators, DevOps engineers, IT professionals, and Linux enthusiasts looking for practical tools to manage their systems more effectively.

**Current Status:** This project is in its initial development phase, with a focus on building a robust foundation of core utilities.

---

## ✨ Features

This toolkit aims to cover a wide range of system administration needs. While specific scripts will be added over time, the planned features include:

*   **System Monitoring:**
    *   CPU, Memory, Disk I/O, and Network usage monitoring.
    *   Process monitoring and management (top processes, kill by name/PID).
    *   Service status checks (systemd, init.d).
*   **Log Management:**
    *   Log file rotation and archival.
    *   Searching and filtering log entries for specific events or errors.
    *   Real-time log tailing.
*   **User & Group Management:**
    *   Automated user creation, modification, and deletion.
    *   Group management and membership assignment.
    *   Password policy enforcement.
*   **Network Management:**
    *   Network interface configuration (IP addresses, routes).
    *   Firewall rule management (iptables, firewalld).
    *   Network connectivity testing and troubleshooting.
*   **Disk & File System Management:**
    *   Disk space analysis and cleanup utilities.
    *   File system health checks and repair.
    *   Automated backup and restore scripts.
*   **Security & Hardening:**
    *   Basic security checks (open ports, weak permissions).
    *   SSH hardening configurations.
    *   Vulnerability scanning integration (future).
*   **Automation & Scheduling:**
    *   Integration with `cron` for scheduled tasks.
    *   Script chaining for complex workflows.

---

## 🛠️ Tech Stack

The toolkit is primarily built using standard Linux tools and scripting languages to ensure broad compatibility and ease of use.

*   **Languages:**
    *   `Bash`: For core system automation, command-line utilities, and orchestration.
    *   `Python3`: For more complex logic, data processing, and potential API interactions.
*   **Core Utilities:**
    *   `awk`, `sed`, `grep`: For text processing and log analysis.
    *   `systemctl`, `journalctl`: For service management and system logging.
    *   `netstat`, `ss`, `ip`: For network diagnostics.
    *   `df`, `du`, `fdisk`, `mount`: For disk and file system management.
    *   `useradd`, `usermod`, `groupadd`: For user and group management.
*   **Version Control:** `Git`

---

## 🏗️ Architecture

The toolkit follows a simple, modular architecture, where each script is designed to perform a specific task or set of related tasks.

*   **Modular Design:** Scripts are organized into logical categories (e.g., `monitoring/`, `network/`, `users/`) to promote reusability and maintainability.
*   **Command-Line Interface (CLI):** All scripts are designed to be executed directly from the command line, often accepting arguments for customization.
*   **Minimal Dependencies:** Scripts primarily rely on built-in Linux utilities and standard scripting language libraries to minimize external dependencies.
*   **Idempotent Operations:** Where applicable, scripts are designed to be idempotent, meaning running them multiple times will yield the same result without unintended side effects.

```
.
├── scripts/
│   ├── monitoring/
│   │   ├── system_health.sh          # Checks CPU, Memory, Disk usage
│   │   └── process_monitor.py        # Monitors specific processes
│   ├── network/
│   │   ├── firewall_config.sh        # Manages iptables/firewalld rules
│   │   └── network_scanner.sh        # Scans local network for devices
│   ├── users/
│   │   ├── manage_users.sh           # Adds, modifies, deletes users
│   │   └── group_manager.sh          # Manages system groups
│   ├── disk/
│   │   ├── disk_cleanup.sh           # Cleans temporary files, old logs
│   │   └── fs_check.sh               # Checks filesystem integrity
│   └── logs/
│       └── log_analyzer.py           # Parses and summarizes log files
├── README.md
├── LICENSE
└── .gitignore
```
*(Note: The directory structure above is illustrative and will evolve as scripts are added.)*

---

## 🚀 Getting Started

Follow these steps to get the Linux System Admin Toolkit up and running on your system.

### Prerequisites

Before you begin, ensure you have the following installed on your Linux system:

*   **Linux-based Operating System:** (e.g., Ubuntu, CentOS, Debian, Fedora)
*   **Git:** For cloning the repository.
    ```bash
    # On Debian/Ubuntu
    sudo apt update && sudo apt install git -y
    # On CentOS/RHEL
    sudo yum install git -y
    ```
*   **Bash:** Most Linux systems come with Bash pre-installed.
*   **Python 3:** For Python-based scripts.
    ```bash
    # On Debian/Ubuntu
    sudo apt install python3 python3-pip -y
    # On CentOS/RHEL
    sudo yum install python3 python3-pip -y
    ```
*   **Sufficient Permissions:** Many administrative tasks require `sudo` or root privileges.

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/Akshay94os/linux-system-admin-toolkit.git
    cd linux-system-admin-toolkit
    ```

2.  **Make scripts executable:**
    Navigate into the `scripts` directory and make the scripts executable. You might want to do this selectively or for all of them.
    ```bash
    # Change into the scripts directory
    cd scripts

    # Make all .sh and .py files executable (use with caution, review first)
    find . -type f \( -name "*.sh" -o -name "*.py" \) -exec chmod +x {} \;

    # Or, make specific scripts executable
    # chmod +x monitoring/system_health.sh
    # chmod +x network/firewall_config.sh
    ```

3.  **Add scripts to your PATH (Optional, but recommended for convenience):**
    To run scripts from any directory, add the `scripts` directory (or specific subdirectories) to your system's `PATH` environment variable.

    ```bash
    # Get the absolute path to your scripts directory
    SCRIPTS_DIR=$(pwd) # If you are in the 'linux-system-admin-toolkit/scripts' directory

    # Add to your shell's configuration file (e.g., ~/.bashrc or ~/.zshrc)
    echo 'export PATH="'"$SCRIPTS_DIR"':$PATH"' >> ~/.bashrc
    source ~/.bashrc # Apply changes
    ```
    Alternatively, you can create symlinks to specific scripts in a directory already in your PATH, like `/usr/local/bin`:
    ```bash
    # Example for a single script
    sudo ln -s "$(pwd)/monitoring/system_health.sh" /usr/local/bin/syshealth
    ```

### Configuration

Most scripts will be designed to work out-of-the-box or accept command-line arguments for configuration. Some might utilize environment variables for sensitive data or common settings.

*   **Environment Variables:**
    *   `TOOLKIT_LOG_DIR`: (Optional) Specify a custom directory for toolkit-specific logs.
    *   `TOOLKIT_CONFIG_PATH`: (Optional) Path to a global configuration file (e.g., `~/.config/toolkit.conf`).

    Example `.env` (or similar for specific scripts):
    ```ini
    # .env - Example for a specific script
    # This might be used by a backup script
    BACKUP_DESTINATION="/mnt/backups"
    BACKUP_RETENTION_DAYS=7
    ```

---

## 🏃 Usage

Once installed, you can run the scripts from your terminal. Here are some hypothetical examples based on the planned features:

### Basic Usage Examples

1.  **Check System Health:**
    ```bash
    # If added to PATH as 'syshealth'
    syshealth

    # Or, run directly
    ./scripts/monitoring/system_health.sh
    ```
    *(Expected output: Current CPU, Memory, Disk, and Network usage statistics.)*

2.  **Monitor Top Processes:**
    ```bash
    ./scripts/monitoring/process_monitor.py --top 5
    ```
    *(Expected output: A list of the top 5 processes by CPU or Memory usage.)*

3.  **Clean Up Old Logs:**
    ```bash
    sudo ./scripts/disk/disk_cleanup.sh --logs --days 30
    ```
    *(Expected output: Confirmation of old log files removed, freeing up space.)*

4.  **Add a New User:**
    ```bash
    sudo ./scripts/users/manage_users.sh --add --username johndoe --group developers --shell /bin/bash
    ```
    *(Expected output: User `johndoe` created and added to the `developers` group.)*

5.  **Check Open Ports:**
    ```bash
    ./scripts/network/network_scanner.sh --open-ports
    ```
    *(Expected output: A list of currently open ports on the system.)*

### CLI Commands (Illustrative)

Each script will have its own set of arguments and options. You can typically use the `--help` flag to see available options for a specific script.

```bash
./scripts/monitoring/system_health.sh --help
# Usage: system_health.sh [OPTIONS]
# Options:
#   -c, --cpu      Show CPU usage
#   -m, --memory   Show Memory usage
#   -d, --disk     Show Disk usage
#   -n, --network  Show Network usage
#   -a, --all      Show all metrics (default)
#   -h, --help     Display this help message
```

---

## 🧑‍💻 Development

If you're looking to contribute or extend the toolkit, follow these guidelines for setting up your development environment.

### Setting up Development Environment

1.  **Fork the repository:**
    Go to the [GitHub repository](https://github.com/Akshay94os/linux-system-admin-toolkit) and click the "Fork" button.

2.  **Clone your forked repository:**
    ```bash
    git clone https://github.com/YOUR_USERNAME/linux-system-admin-toolkit.git
    cd linux-system-admin-toolkit
    ```

3.  **Create a new branch:**
    ```bash
    git checkout -b feature/your-new-script-name
    ```

4.  **Install development dependencies (if any):**
    For Python scripts, you might use a virtual environment:
    ```bash
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements-dev.txt # If a dev requirements file exists
    ```

### Running Tests

As the toolkit grows, unit and integration tests will be implemented. For now, manual testing of scripts is essential.

*   **Bash Scripts:** Use `shellcheck` for linting.
    ```bash
    sudo apt install shellcheck # On Debian/Ubuntu
    shellcheck scripts/your_script.sh
    ```
*   **Python Scripts:** Use `pytest` for testing and `flake8` or `black` for linting/formatting.
    ```bash
    pip install pytest flake8 black
    pytest scripts/tests/test_your_script.py # If tests exist
    flake8 scripts/your_script.py
    black scripts/your_script.py
    ```

### Code Style Guidelines

*   **Bash:**
    *   Follow [ShellCheck](https://www.shellcheck.net/) recommendations.
    *   Use meaningful variable names.
    *   Include comments for complex logic.
    *   Use `set -euo pipefail` at the beginning of scripts for robust error handling.
*   **Python:**
    *   Adhere to [PEP 8](https://www.python.org/dev/peps/pep-0008/) style guide.
    *   Use `black` for automated formatting.
    *   Include docstrings for functions and modules.

---

## ☁️ Deployment

For a system administration toolkit, "deployment" typically means making the scripts readily available and executable on target systems.

*   **Making Scripts Executable:** As described in the [Installation](#installation) section, ensure scripts have execute permissions (`chmod +x`).
*   **Adding to PATH:** Add the toolkit's `scripts` directory to the system's `PATH` environment variable or create symlinks in `/usr/local/bin` for global access.
*   **Version Control:** For managing scripts across multiple servers, consider using configuration management tools (Ansible, Puppet, Chef) to deploy and update the toolkit from this Git repository.
*   **Cron Jobs:** Integrate specific scripts into `cron` for scheduled execution (e.g., daily backups, hourly monitoring checks).

---

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1.  **Fork the Project**
2.  **Create your Feature Branch** (`git checkout -b feature/AmazingFeature`)
3.  **Commit your Changes** (`git commit -m 'Add some AmazingFeature'`)
4.  **Push to the Branch** (`git push origin feature/AmazingFeature`)
5.  **Open a Pull Request**

Please ensure your pull requests adhere to the following:
*   **Clear Description:** Explain the purpose of your script/feature.
*   **Code Quality:** Follow the [Code Style Guidelines](#code-style-guidelines).
*   **Testing:** Ensure your script works as intended and handle edge cases.
*   **Documentation:** Update the `README.md` if your contribution adds new features or changes existing usage.

---

## ⁉️ Troubleshooting

Here are some common issues and how to resolve them:

*   **Permission Denied:**
    *   **Issue:** When trying to run a script, you get `Permission denied`.
    *   **Solution:** Ensure the script has execute permissions: `chmod +x path/to/your_script.sh`. For administrative tasks, you might need `sudo`.
*   **Command Not Found:**
    *   **Issue:** You've cloned the repo but can't run scripts by just typing their name.
    *   **Solution:**
        1.  Ensure you are in the correct directory (e.g., `cd scripts`).
        2.  Run the script with `./` prefix (e.g., `./monitoring/system_health.sh`).
        3.  Add the `scripts` directory to your system's `PATH` environment variable (see [Installation](#installation)).
*   **Missing Dependencies:**
    *   **Issue:** A Python script fails with a `ModuleNotFoundError`.
    *   **Solution:** Install the required Python packages using `pip` (e.g., `pip install requests`). If a `requirements.txt` exists, `pip install -r requirements.txt`.
*   **Script Fails Unexpectedly:**
    *   **Issue:** A script exits without clear error messages or produces incorrect output.
    *   **Solution:**
        1.  **Check for `set -euo pipefail`:** If present, it helps scripts exit early on errors.
        2.  **Add `set -x`:** Temporarily add `set -x` at the beginning of Bash scripts to enable debug mode, showing each command executed.
        3.  **Review Logs:** Check system logs (`journalctl`, `/var/log/*`) for related errors.
        4.  **Run with `sudo`:** Some operations require root privileges.

---

## 🗺️ Roadmap

*   Expand the library of scripts for all listed feature categories.
*   Implement a centralized configuration system for the toolkit.
*   Develop a simple CLI wrapper to easily discover and run scripts.
*   Add more advanced monitoring and alerting capabilities.
*   Integrate with external APIs for cloud resource management (e.g., AWS, Azure, GCP).
*   Improve error handling and logging across all scripts.
*   Create comprehensive unit and integration tests.

---

## 📄 License & Credits

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

**Developed by:**
*   Akshay94os

**Acknowledgments:**
*   Inspired by the vast open-source community and countless system administrators who share their knowledge and tools.