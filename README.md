# PsycheScreen AWS Deployment Template

This repository contains the AWS Amplify configuration and deployment setup for the PsycheScreen mental health monitoring website.

## 🚀 Quick Start

1. **Clone this repository**
2. **Set up environment variables** in AWS Amplify Console
3. **Connect your main website repository**
4. **Deploy automatically**

## 📋 Prerequisites

- AWS Account with Amplify access
- GitHub repository with your PsycheScreen website code
- Domain name (optional)

## 🔧 Setup Instructions

### 1. Environment Variables

Configure these environment variables in your AWS Amplify app:

#### API Configuration
```
API_BASE_URL=https://your-api-gateway.amazonaws.com/Prod/register
API_TIMEOUT=30000
API_RETRY_ATTEMPTS=3
```

#### Twilio Configuration
```
TWILIO_ACCOUNT_SID=your_actual_twilio_account_sid
TWILIO_VERIFY_SERVICE_SID=your_actual_twilio_verify_service_sid
TWILIO_VERIFICATION_API_URL=https://your-verification-api.amazonaws.com/Prod/send-verification
```

#### Dashboard Configuration
```
DASHBOARD_REFRESH_INTERVAL=30000
DASHBOARD_CHART_ANIMATION_DURATION=1000
DASHBOARD_DEFAULT_TIME_RANGE=3m
```

#### Patient Data Configuration
```
PATIENT_DEFAULT_ID=sarah_chen
PATIENT_DATA_UPDATE_FREQUENCY=60000
```

#### UI Configuration
```
UI_THEME=light
UI_LANGUAGE=en
UI_TIMEZONE=UTC
```

### 2. AWS Amplify Setup

1. Go to [AWS Amplify Console](https://console.aws.amazon.com/amplify/)
2. Click "New app" → "Host web app"
3. Connect your GitHub repository
4. Select the branch to deploy (usually `main`)
5. Configure build settings using the provided `amplify.yml`

### 3. Build Configuration

The `amplify.yml` file is pre-configured for:
- ✅ Static site hosting
- ✅ Environment variable injection
- ✅ Custom headers for security
- ✅ Redirect rules for SPA routing

## 🔐 Security Features

- **Environment Variables**: All sensitive data stored securely in AWS
- **HTTPS**: Automatic SSL certificate via AWS Certificate Manager
- **Security Headers**: CSP, HSTS, and other security headers configured
- **No Secrets in Code**: All API keys and credentials managed externally

## 📁 Repository Structure

```
psychescreen-aws-template/
├── amplify.yml              # Amplify build configuration
├── environment-template.yml # Environment variables template
├── security-headers.conf    # Security headers configuration
├── redirects.conf          # URL redirect rules
├── build-script.sh         # Custom build script
└── README.md              # This file
```

## 🛠️ Customization

### Environment Variables
Edit `environment-template.yml` to add or modify environment variables.

### Build Process
Modify `amplify.yml` to customize the build process.

### Security Headers
Update `security-headers.conf` to adjust security policies.

## 🚀 Deployment Process

1. **Automatic**: Push to your main repository triggers deployment
2. **Manual**: Use AWS Amplify Console to trigger builds
3. **CI/CD**: Integrates with GitHub Actions (optional)

## 📊 Monitoring

- **Build Logs**: Available in AWS Amplify Console
- **Performance**: CloudWatch metrics and logs
- **Errors**: Real-time error tracking
- **Analytics**: Optional integration with Google Analytics

## 🔧 Troubleshooting

### Common Issues

1. **Environment Variables Not Loading**
   - Check variable names match exactly
   - Ensure variables are set in Amplify Console
   - Verify no typos in variable names

2. **Build Failures**
   - Check `amplify.yml` syntax
   - Verify all required files exist
   - Review build logs for specific errors

3. **API Calls Failing**
   - Verify API endpoints are correct
   - Check CORS configuration on API Gateway
   - Ensure environment variables are properly set

### Support

For issues related to:
- **AWS Amplify**: Check AWS documentation
- **Website Code**: Refer to main repository
- **Configuration**: Review this template

## 📝 Notes

- This template is designed to work with the main PsycheScreen website repository
- Environment variables are injected at build time
- All sensitive information is kept out of the source code
- The deployment is fully automated once configured

## 🔄 Updates

To update this template:
1. Make changes to configuration files
2. Commit and push to this repository
3. Update your Amplify app settings if needed

---

**Security Notice**: Never commit actual API keys or sensitive information to any repository. Always use environment variables for sensitive data.
