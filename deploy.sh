#!/bin/bash

# Deployment script for Scaleway Load Balancer configuration

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to display header
header() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE} Scaleway Load Balancer Deployment${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo
}

# Function to display status messages
status() {
    echo -e "${GREEN}✓${NC} $1"
}

# Function to display warning messages
warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# Function to display error messages
error() {
    echo -e "${RED}✗${NC} $1"
}

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Main deployment function
main() {
    header

    # Check prerequisites
    echo "Checking prerequisites..."

    if ! command_exists terraform; then
        error "Terraform is not installed. Please install Terraform and try again."
        exit 1
    fi

    if ! command_exists scaleway; then
        warning "Scaleway CLI is not installed. You can still proceed, but it's recommended for easier management."
    fi

    # Check if terraform.tfvars exists, if not create from example
    if [ ! -f "terraform.tfvars" ]; then
        if [ -f "terraform.tfvars.example" ]; then
            cp terraform.tfvars.example terraform.tfvars
            warning "Created terraform.tfvars from example file. Please edit it with your specific values before proceeding."
            echo "Please edit the terraform.tfvars file with your specific configuration, then run this script again."
            exit 0
        else
            error "No terraform.tfvars file found and no example file to copy from."
            exit 1
        fi
    fi

    # Initialize Terraform
    echo
    echo "Initializing Terraform..."
    if terraform init; then
        status "Terraform initialized successfully"
    else
        error "Terraform initialization failed"
        exit 1
    fi

    # Validate configuration
    echo
    echo "Validating configuration..."
    if terraform validate; then
        status "Configuration is valid"
    else
        error "Configuration validation failed"
        exit 1
    fi

    # Show execution plan
    echo
    echo "Showing execution plan..."
    echo -e "${YELLOW}Review the plan below to ensure it matches your expectations.${NC}"
    echo

    if terraform plan; then
        status "Execution plan generated"
    else
        error "Failed to generate execution plan"
        exit 1
    fi

    # Ask for confirmation
    echo
    read -p "Do you want to apply this configuration? (yes/no): " confirm
    if [[ $confirm =~ ^[Yy][Ee][Ss]$ ]]; then
        echo
        echo "Applying configuration..."
        if terraform apply -auto-approve; then
            status "Configuration applied successfully"
            echo
            echo -e "${GREEN}Deployment completed successfully!${NC}"
            echo
            echo "You can find the output values with: terraform output"
            echo "The load balancer is now configured with restricted access."
        else
            error "Configuration application failed"
            exit 1
        fi
    else
        echo "Deployment cancelled. You can apply the configuration later with:"
        echo "terraform apply"
        exit 0
    fi
}

# Run main function
main
