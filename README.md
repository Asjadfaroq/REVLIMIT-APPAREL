# RevLimit Apparel

## Overview
**RevLimit Apparel** is a premium e-commerce platform dedicated to high-performance motorcycle gear. We offer a curated selection of racing suits, leather jackets, gloves, and accessories designed for safety, style, and speed.

## Features
- **Product Catalog**: Browse our high-quality collection.
- **Secure Shopping**: Full cart functionality and secure checkout process.
- **User Accounts**: Manage orders and profile details.
- **Admin Dashboard**: Comprehensive management for products, orders, and users.

## Technology Stack
- **Frontend**: React, Vite, Tailwind CSS, Material UI, Redux Toolkit.
- **Backend**: Node.js, Express.js.
- **Database**: MongoDB.

## Getting Started

### Prerequisites
- Node.js (v20+)
- MongoDB

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/yourusername/revlimit-apparel.git
    cd revlimit-apparel
    ```

2.  **Quick Setup (Recommended):**
    We have provided a setup script to install dependencies and configure environment variables automatically.
    ```bash
    ./setup-project.sh
    ```

    *Alternatively, you can install dependencies manually using `npm install` in both the root and `client` directories.*

3.  **Run the Application:**
    Start the development server and client using the start script:
    ```bash
    ./start-application.sh
    ```
    - Client: http://localhost:3000
    - Server: http://localhost:8000

### Manual Setup
If you prefer to set up manually:
1.  Run `npm install` in the root directory.
2.  Run `npm install` in the `client` directory.
3.  Copy `.env.example` to `.env` and configure it.
4.  Copy `client/.env.example` to `client/.env` and configure it.
5.  Run `npm run dev`.

## License
This project is licensed for personal and modification use.
