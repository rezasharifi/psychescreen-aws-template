#!/bin/bash

# PsycheScreen AWS Amplify Build Script
# This script handles the build process and environment variable injection

set -e  # Exit on any error

echo "🚀 Starting PsycheScreen deployment build..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if required environment variables are set
check_env_vars() {
    print_status "Checking required environment variables..."
    
    required_vars=(
        "API_BASE_URL"
        "TWILIO_ACCOUNT_SID"
        "TWILIO_VERIFY_SERVICE_SID"
        "TWILIO_VERIFICATION_API_URL"
    )
    
    missing_vars=()
    
    for var in "${required_vars[@]}"; do
        if [ -z "${!var}" ]; then
            missing_vars+=("$var")
        fi
    done
    
    if [ ${#missing_vars[@]} -gt 0 ]; then
        print_error "Missing required environment variables:"
        for var in "${missing_vars[@]}"; do
            echo "  - $var"
        done
        exit 1
    fi
    
    print_success "All required environment variables are set"
}

# Generate config.yaml with environment variables
generate_config() {
    print_status "Generating config.yaml with environment variables..."
    
    cat > config.yaml << EOF
# Application Configuration
api:
  base_url: "$API_BASE_URL"
  timeout: ${API_TIMEOUT:-30000}
  retry_attempts: ${API_RETRY_ATTEMPTS:-3}

# Twilio Configuration
twilio:
  account_sid: "$TWILIO_ACCOUNT_SID"
  verify_service_sid: "$TWILIO_VERIFY_SERVICE_SID"
  verification_api_url: "$TWILIO_VERIFICATION_API_URL"

# Dashboard Configuration
dashboard:
  refresh_interval: ${DASHBOARD_REFRESH_INTERVAL:-30000}
  chart_animation_duration: ${DASHBOARD_CHART_ANIMATION_DURATION:-1000}
  default_time_range: "${DASHBOARD_DEFAULT_TIME_RANGE:-3m}"

# Patient Data Configuration
patient:
  default_patient_id: "${PATIENT_DEFAULT_ID:-sarah_chen}"
  data_update_frequency: ${PATIENT_DATA_UPDATE_FREQUENCY:-60000}

# UI Configuration
ui:
  theme: "${UI_THEME:-light}"
  language: "${UI_LANGUAGE:-en}"
  timezone: "${UI_TIMEZONE:-UTC}"
EOF

    print_success "config.yaml generated successfully"
    
    # Display config (without sensitive data)
    print_status "Generated configuration:"
    sed 's/account_sid: .*/account_sid: [HIDDEN]/' config.yaml | \
    sed 's/verify_service_sid: .*/verify_service_sid: [HIDDEN]/' | \
    sed 's/base_url: .*/base_url: [HIDDEN]/'
}

# Validate the generated config
validate_config() {
    print_status "Validating generated configuration..."
    
    if [ ! -f "config.yaml" ]; then
        print_error "config.yaml not found"
        exit 1
    fi
    
    # Check if config contains placeholder values
    if grep -q "YOUR_" config.yaml; then
        print_warning "Configuration contains placeholder values"
        print_warning "Make sure to set all environment variables in AWS Amplify Console"
    fi
    
    print_success "Configuration validation completed"
}

# Main build process
main() {
    echo "=========================================="
    echo "   PsycheScreen AWS Amplify Build"
    echo "=========================================="
    echo ""
    
    print_status "Build environment: $AWS_BRANCH"
    print_status "Commit ID: $AWS_COMMIT_ID"
    print_status "App ID: $AWS_APP_ID"
    echo ""
    
    # Run build steps
    check_env_vars
    generate_config
    validate_config
    
    echo ""
    print_success "Build completed successfully!"
    print_status "Website is ready for deployment"
    
    # List final files
    echo ""
    print_status "Final build artifacts:"
    ls -la
}

# Run main function
main "$@"
