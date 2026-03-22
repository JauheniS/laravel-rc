# Laravel RoadRunner + Cycle ORM Skeleton

<p align="center">
  <a href="https://laravel.com" target="_blank">
    <img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo">
  </a>
</p>

This repository provides a high-performance **Laravel** skeleton pre-configured with the **RoadRunner** application server and **Cycle ORM**. It is optimized for scalability and modern PHP development using a containerized infrastructure.

---

## 🚀 Key Features

- **Laravel 13+**: The latest version of the world's most popular PHP framework.
- **RoadRunner Server**: High-performance PHP application server, load balancer, and process manager (via [roadrunner-php/laravel-bridge](https://github.com/roadrunner-php/laravel-bridge)).
- **Cycle ORM**: A DataMapper ORM for PHP, designed for long-running applications and clean architecture (via [wayofdev/laravel-cycle-orm-adapter](https://github.com/wayofdev/laravel-cycle-orm-adapter)).
- **Docker-First Architecture**: Fully containerized environment using PHP 8.5+, PostgreSQL, and Redis.
- **Makefile Integration**: Streamlined project management with simple commands for common tasks.
- **Pre-configured Services**: Includes built-in support for Redis caching and PostgreSQL database.

---

## 🛠 Prerequisites

Ensure you have the following installed on your system:

- **Docker** and **Docker Compose**
- **Make** (standard on Linux/macOS, available via WSL or MinGW on Windows)

---

## ⚡ Quick Start

Follow these steps to get your application up and running in minutes:

1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/wayofdev/laravel-rc.git
    cd laravel-rc
    ```

2.  **Initial Setup**:
    The project includes a `make first-run` command that handles the entire initialization process:
    - Copies environment files (`.env` and `.rr.yaml`)
    - Builds the Docker images
    - Starts the containers
    - Installs Composer dependencies
    - Generates the Laravel application key
    ```bash
    make first-run
    ```

3.  **Access the Application**:
    - **Main Application**: [http://localhost:8080](http://localhost:8080)
    - **Health Check**: [http://localhost:2115](http://localhost:2115)
    - **RoadRunner RPC**: `localhost:6001`

---

## ⚙️ Configuration

### Environment Variables
Configure your application by editing the `app/.env` file. This file is created automatically from `.env.example` during the initial setup (Dev Docker).

### RoadRunner Server
Server settings, worker limits, and static file serving are configured in `app/.rr.yaml`. RoadRunner is set to serve the application on port `8080` by default.

---

## 🏗 Infrastructure Details

The Docker Compose environment includes:

- **App Container**: Running PHP 8.5 with RoadRunner server.
- **PostgreSQL**: Primary database for application storage.
- **Redis**: Fast, in-memory data store for caching and session management.

---

## 📜 License

This project is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
