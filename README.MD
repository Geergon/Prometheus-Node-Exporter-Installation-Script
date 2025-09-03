# Prometheus Node Exporter Installation Script

This Bash script automates the installation and configuration of Prometheus Node Exporter on a Linux system.

## ⚠️ Warning

This script must be run with **root** privileges (using `sudo`).

## ⚙️ Usage

1.  Make the script executable:
    ```bash
    chmod +x node_exporter-install.sh
    ```
2.  Run the script:
    ```bash
    sudo ./node_exporter-install.sh
    ```

## 📋 What the Script Does

1.  **Download and Installation**:
    * Downloads the specified version of Node Exporter from GitHub.
    * Unpacks the archive and moves the `node_exporter` executable to `/usr/bin/`.
2.  **User Setup**:
    * Creates a non-login system user named `node_exporter` for security.
    * Assigns ownership of the executable to this user.
3.  **Systemd Configuration**:
    * Creates a `node_exporter.service` file in `/etc/systemd/system/`.
    * Configures the service to run as the `node_exporter` user.
    * Sets the service to restart automatically on failure.
4.  **SELinux**:
    * If SELinux is enabled, the script attempts to set the correct file context for the executable.
5.  **Firewall Configuration**:
    * Adds a permanent rule to `firewalld` to open TCP port **9100**, which is the default port for Node Exporter.
    * Reloads the firewall to apply the changes.
6.  **Service Startup**:
    * Reloads the `systemd` daemon.
    * Enables and starts the `node_exporter` service.
    * Displays the status of the service and the version of Node Exporter.

## 📝 Configuration

By default, Node Exporter listens on port `9100`. After the script has finished, you can verify that it is running by checking the service status or by running:

```bash
curl http://localhost:9100/metrics
