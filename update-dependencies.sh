#!/bin/bash

# Dependency Update Script
# This script implements the phased update approach from DEPENDENCY_AUDIT.md

set -e  # Exit on error

echo "================================================"
echo "Dependency Update Script for spinnn"
echo "================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    print_error "npm is not installed. Please install Node.js and npm first."
    exit 1
fi

echo "This script will update dependencies in phases."
echo "You can run each phase individually or all at once."
echo ""
echo "Phases:"
echo "  1. Security fixes (nodemon, axios)"
echo "  2. Replace moment.js with date-fns"
echo "  3. Safe major updates (dotenv, bcrypt, prettier, webpack)"
echo "  4. Optimize lodash (switch to lodash-es)"
echo "  all. Run all phases"
echo ""

# Get user input
read -p "Which phase do you want to run? (1/2/3/4/all/cancel): " phase

case $phase in
    1)
        echo ""
        echo "================================================"
        echo "Phase 1: Security Fixes"
        echo "================================================"
        print_status "Updating nodemon to fix security vulnerabilities..."
        npm install --save-dev nodemon@^3.1.11

        print_status "Updating axios to latest stable version..."
        npm install axios@^1.13.2

        print_status "Phase 1 complete! Running audit..."
        npm audit
        ;;

    2)
        echo ""
        echo "================================================"
        echo "Phase 2: Replace moment.js with date-fns"
        echo "================================================"
        print_warning "This phase will remove moment.js and install date-fns."
        print_warning "You will need to update your code to use date-fns."
        print_warning "See MOMENT_TO_DATEFNS_MIGRATION.md for migration guide."
        echo ""
        read -p "Do you want to continue? (y/n): " confirm

        if [ "$confirm" = "y" ]; then
            print_status "Uninstalling moment..."
            npm uninstall moment

            print_status "Installing date-fns..."
            npm install date-fns

            print_status "Phase 2 complete!"
            print_warning "IMPORTANT: Update your code to use date-fns instead of moment."
            print_warning "See MOMENT_TO_DATEFNS_MIGRATION.md for details."
        else
            print_warning "Phase 2 cancelled."
        fi
        ;;

    3)
        echo ""
        echo "================================================"
        echo "Phase 3: Safe Major Updates"
        echo "================================================"
        print_status "Updating dotenv..."
        npm install dotenv@^17.2.3

        print_warning "Checking Node.js version for bcrypt compatibility..."
        NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
        if [ "$NODE_VERSION" -ge 18 ]; then
            print_status "Node.js version compatible. Updating bcrypt..."
            npm install bcrypt@^6.0.0
        else
            print_warning "Node.js version is $NODE_VERSION. bcrypt@6 requires Node.js 18+."
            print_warning "Skipping bcrypt update."
        fi

        print_status "Updating prettier..."
        npm install --save-dev prettier@^3.4.2

        print_status "Updating webpack..."
        npm install --save-dev webpack@^5.97.1

        print_status "Phase 3 complete!"
        ;;

    4)
        echo ""
        echo "================================================"
        echo "Phase 4: Optimize lodash"
        echo "================================================"
        print_warning "This will replace lodash with lodash-es for better tree-shaking."
        print_warning "You may need to update import statements:"
        print_warning "  import _ from 'lodash' → import _ from 'lodash-es'"
        echo ""
        read -p "Do you want to continue? (y/n): " confirm

        if [ "$confirm" = "y" ]; then
            print_status "Uninstalling lodash..."
            npm uninstall lodash

            print_status "Installing lodash-es..."
            npm install lodash-es

            print_status "Phase 4 complete!"
            print_warning "Update your imports to use 'lodash-es' instead of 'lodash'"
        else
            print_warning "Phase 4 cancelled."
        fi
        ;;

    all)
        echo ""
        echo "================================================"
        echo "Running All Phases"
        echo "================================================"
        print_warning "This will run all update phases."
        print_warning "Some phases may require code changes."
        echo ""
        read -p "Do you want to continue? (y/n): " confirm

        if [ "$confirm" != "y" ]; then
            print_warning "Update cancelled."
            exit 0
        fi

        # Phase 1
        echo ""
        print_status "Phase 1: Security Fixes"
        npm install --save-dev nodemon@^3.1.11
        npm install axios@^1.13.2

        # Phase 2
        echo ""
        print_status "Phase 2: Replace moment.js"
        npm uninstall moment
        npm install date-fns

        # Phase 3
        echo ""
        print_status "Phase 3: Safe Major Updates"
        npm install dotenv@^17.2.3

        NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
        if [ "$NODE_VERSION" -ge 18 ]; then
            npm install bcrypt@^6.0.0
        fi

        npm install --save-dev prettier@^3.4.2
        npm install --save-dev webpack@^5.97.1

        # Phase 4
        echo ""
        print_status "Phase 4: Optimize lodash"
        npm uninstall lodash
        npm install lodash-es

        echo ""
        print_status "All phases complete!"
        echo ""
        print_warning "IMPORTANT: You need to update your code:"
        print_warning "  1. Replace moment.js usage with date-fns"
        print_warning "  2. Update lodash imports to lodash-es"
        print_warning "See migration guides for details."
        ;;

    cancel|*)
        print_warning "Update cancelled."
        exit 0
        ;;
esac

echo ""
echo "================================================"
echo "Update Complete!"
echo "================================================"
echo ""
echo "Next steps:"
echo "  1. Review changes: git diff package.json"
echo "  2. Test your application thoroughly"
echo "  3. Run tests: npm test"
echo "  4. Check bundle size if applicable"
echo ""
