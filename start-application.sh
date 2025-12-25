#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Starting RevLimit Apparel ===${NC}"

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${RED}Error: .env file not found.${NC}"
    echo -e "Please run ${GREEN}./setup-project.sh${NC} first."
    exit 1
fi

# Check if node_modules exists
if [ ! -d "node_modules" ] || [ ! -d "client/node_modules" ]; then
    echo -e "${RED}Error: Dependencies not installed.${NC}"
    echo -e "Please run ${GREEN}./setup-project.sh${NC} first."
    exit 1
fi

echo -e "${GREEN}Starting Development Server...${NC}"
echo -e "Server: http://localhost:8000"
echo -e "Client: http://localhost:3000"
echo -e "Press ${RED}Ctrl+C${NC} to stop."

npm run dev
