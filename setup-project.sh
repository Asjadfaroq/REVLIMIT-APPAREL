#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== RevLimit Apparel Setup Script ===${NC}"

# Check for Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}Error: Node.js is not installed. Please install Node.js v20+ and try again.${NC}"
    exit 1
fi

echo -e "${YELLOW}Step 1: Installing Root Dependencies...${NC}"
npm install
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to install root dependencies.${NC}"
    exit 1
fi

echo -e "${YELLOW}Step 2: Installing Client Dependencies...${NC}"
cd client
npm install
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to install client dependencies.${NC}"
    exit 1
fi
cd ..

echo -e "${YELLOW}Step 3: Configuring Environment Variables...${NC}"

# Root .env
if [ ! -f .env ]; then
    echo -e "Creating .env from example..."
    cp .env.example .env
    echo -e "${GREEN}.env created.${NC}"
else
    echo -e ".env already exists. Skipping."
fi

# Client .env
if [ ! -f client/.env ]; then
    echo -e "Creating client/.env from example..."
    cp client/.env.example client/.env
    echo -e "${GREEN}client/.env created.${NC}"
else
    echo -e "client/.env already exists. Skipping."
fi

echo -e "${GREEN}=== Setup Complete! ===${NC}"
echo -e "You can now run the application using: ${YELLOW}./start-application.sh${NC}"
