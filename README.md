# Static Site Server on AWS

This project demonstrates the process of setting up a remote Linux server on AWS EC2, configuring it with an Nginx web server, and deploying a simple static website using a Bash script with `scp`.

This project was completed as part of the [DevOps Projects collection on roadmap.sh](https://roadmap.sh/projects/static-site-server).


---

## Features

* Infrastructure provisioned on AWS EC2.
* Nginx installed and configured to serve static content.
* Automated deployment from a local machine to the server via a Bash script.
* Secure handling of credentials using a git-ignored configuration file.

---

## Technologies Used

* **Cloud Provider:** AWS (EC2)
* **Operating System:** Ubuntu 22.04 LTS
* **Web Server:** Nginx
* **Deployment:** Bash, `scp` (Secure Copy Protocol)
* **Version Control:** Git & GitHub

---

## Setup and Deployment Guide

Follow these steps to set up the server and deploy the website.

### Part 1: Server Setup (One-Time)

1.  **Launch an AWS EC2 Instance:**
    * Use a `t2.micro` instance with an **Ubuntu Server** AMI to stay within the free tier.
    * Create and download a new **Key Pair** (`.pem` file) for SSH access.
    * Configure the **Security Group** to allow traffic on:
        * **SSH** (port 22) - from your IP address for security.
        * **HTTP** (port 80) - from anywhere (`0.0.0.0/0`) so the website is public.

2.  **Connect to the Server:**
    ```bash
    ssh -i /path/to/your-key.pem ubuntu@your_server_ip
    ```

3.  **Install Nginx:**
    ```bash
    sudo apt update
    sudo apt install nginx -y
    ```

4.  **Set Directory Permissions:**
    Change the ownership of the web root directory to the `ubuntu` user so you can copy files to it without permission errors.
    ```bash
    sudo chown -R ubuntu:ubuntu /var/www/html
    ```

### Part 2: Local Setup & Deployment

1.  **Clone the Repository:**
    ```bash
    git clone [https://github.com/your-username/your-repo-name.git](https://github.com/your-username/your-repo-name.git)
    cd your-repo-name
    ```

2.  **Create Your Configuration File:**
    Make a copy of the configuration template. This file is listed in `.gitignore` and will not be committed to the repository.
    ```bash
    cp deploy_config.sh.example deploy_config.sh
    ```

3.  **Add Your Credentials:**
    Open the new `deploy_config.sh` file with a text editor and fill in the path to your `.pem` key file and your server's public IP address.

4.  **Make the Script Executable:**
    This command gives your machine permission to run the script.
    ```bash
    chmod +x deploy.sh
    ```

5.  **Run the Deployment Script:**
    Execute the script to securely copy your website files (`index.html`, etc.) to the server.
    ```bash
    ./deploy.sh
    ```

Your website is now live! You can view it by visiting your server's public IP address in a web browser.
