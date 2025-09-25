# PsycheScreen AWS Amplify Deployment Guide

This guide walks you through deploying the PsycheScreen website to AWS Amplify with secure environment variable management.

## 📋 Prerequisites

- AWS Account with Amplify access
- GitHub repository with PsycheScreen website code
- Twilio account with API credentials
- Domain name (optional)

## 🚀 Step-by-Step Deployment

### Step 1: Prepare Your Main Repository

1. **Clone your main PsycheScreen repository:**
   ```bash
   git clone https://github.com/rezasharifi/psychescreen-website.git
   cd psychescreen-website
   ```

2. **Verify the website works locally:**
   ```bash
   python3 -m http.server 8000
   # Visit http://localhost:8000 to test
   ```

### Step 2: Set Up AWS Amplify

1. **Go to AWS Amplify Console:**
   - Visit [AWS Amplify Console](https://console.aws.amazon.com/amplify/)
   - Click "New app" → "Host web app"

2. **Connect GitHub Repository:**
   - Choose "GitHub" as source
   - Authorize AWS to access your GitHub account
   - Select your `psychescreen-website` repository
   - Choose the branch (usually `main`)

### Step 3: Configure Build Settings

1. **Use the provided amplify.yml:**
   - In the build settings, choose "Use a buildspec YAML file"
   - Copy the contents of `amplify.yml` from this template
   - Or upload the file directly

2. **Alternative: Manual build settings:**
   ```yaml
   version: 1
   frontend:
     phases:
       preBuild:
         commands:
           - chmod +x build-script.sh
           - ./build-script.sh
       build:
         commands:
           - echo "Build completed"
     artifacts:
       baseDirectory: .
       files:
         - '**/*'
   ```

### Step 4: Set Environment Variables

1. **Go to Environment Variables section:**
   - In your Amplify app, go to "Environment variables"
   - Click "Manage variables"

2. **Add all required variables:**
   ```
   API_BASE_URL=https://your-api-gateway.amazonaws.com/Prod/register
   API_TIMEOUT=30000
   API_RETRY_ATTEMPTS=3
   TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   TWILIO_VERIFY_SERVICE_SID=VAxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   TWILIO_VERIFICATION_API_URL=https://your-verification-api.amazonaws.com/Prod/send-verification
   DASHBOARD_REFRESH_INTERVAL=30000
   DASHBOARD_CHART_ANIMATION_DURATION=1000
   DASHBOARD_DEFAULT_TIME_RANGE=3m
   PATIENT_DEFAULT_ID=sarah_chen
   PATIENT_DATA_UPDATE_FREQUENCY=60000
   UI_THEME=light
   UI_LANGUAGE=en
   UI_TIMEZONE=UTC
   ```

3. **Save the variables:**
   - Click "Save" after adding all variables

### Step 5: Configure Security Headers

1. **Go to "Rewrites and redirects" section:**
   - Add the headers from `security-headers.conf`
   - Add the redirects from `redirects.conf`

2. **Example headers to add:**
   ```
   Strict-Transport-Security: max-age=31536000; includeSubDomains
   X-Content-Type-Options: nosniff
   X-Frame-Options: DENY
   X-XSS-Protection: 1; mode=block
   ```

### Step 6: Deploy

1. **Start the build:**
   - Click "Save and deploy"
   - Monitor the build progress in the console

2. **Check build logs:**
   - Go to the build details to see logs
   - Verify that environment variables are being injected correctly

3. **Test the deployment:**
   - Once deployed, visit your Amplify app URL
   - Test all functionality including forms and API calls

### Step 7: Custom Domain (Optional)

1. **Add custom domain:**
   - Go to "Domain management" in your Amplify app
   - Click "Add domain"
   - Enter your domain name

2. **Configure DNS:**
   - Follow AWS instructions to update your DNS records
   - Wait for SSL certificate provisioning

## 🔧 Configuration Files

### amplify.yml
Main build configuration file that:
- Injects environment variables into config.yaml
- Handles the build process
- Manages artifacts and caching

### environment-template.yml
Template showing all required environment variables with:
- API configuration
- Twilio credentials
- Dashboard settings
- UI preferences

### security-headers.conf
Security headers for:
- HTTPS enforcement
- XSS protection
- Content security policy
- CORS configuration

### redirects.conf
URL routing rules for:
- SPA routing
- API redirects
- HTTPS redirects
- Error page handling

## 🔍 Troubleshooting

### Common Issues

1. **Environment Variables Not Loading:**
   ```
   Check: Variable names match exactly in Amplify Console
   Verify: No typos in variable names
   Ensure: Variables are saved in the correct environment
   ```

2. **Build Failures:**
   ```
   Check: amplify.yml syntax is correct
   Verify: All required files are present
   Review: Build logs for specific error messages
   ```

3. **API Calls Failing:**
   ```
   Check: API endpoints are correct in environment variables
   Verify: CORS is configured on your API Gateway
   Ensure: Environment variables are properly injected
   ```

4. **Website Not Loading:**
   ```
   Check: All static files are in the build artifacts
   Verify: config.yaml is generated correctly
   Review: Browser console for JavaScript errors
   ```

### Debug Commands

Add these to your build commands for debugging:
```bash
# List all files in build directory
ls -la

# Check if config.yaml exists and show contents
test -f config.yaml && cat config.yaml || echo "config.yaml missing"

# Show environment variables (be careful with secrets)
env | grep -E "(API_|TWILIO_|DASHBOARD_|PATIENT_|UI_)"
```

## 📊 Monitoring

### Build Monitoring
- Check build logs in AWS Amplify Console
- Monitor build duration and success rates
- Set up build notifications

### Application Monitoring
- Use AWS CloudWatch for logs and metrics
- Set up error tracking (optional)
- Monitor API response times

### Security Monitoring
- Review security headers are applied
- Monitor for unauthorized access attempts
- Check SSL certificate status

## 🔄 Updates and Maintenance

### Updating the Website
1. Push changes to your main repository
2. Amplify automatically triggers a new build
3. Monitor the build process
4. Test the updated website

### Updating Environment Variables
1. Go to Amplify Console → Environment variables
2. Update the required variables
3. Trigger a new build
4. Verify changes are applied

### Updating Configuration
1. Modify `amplify.yml` if needed
2. Commit changes to this template repository
3. Update your Amplify build settings
4. Deploy the changes

## 📝 Best Practices

1. **Security:**
   - Never commit secrets to git repositories
   - Use environment variables for all sensitive data
   - Regularly rotate API keys and credentials

2. **Performance:**
   - Enable caching for static assets
   - Optimize images and CSS/JS files
   - Use CDN for global distribution

3. **Monitoring:**
   - Set up alerts for build failures
   - Monitor website performance
   - Track error rates and user experience

4. **Backup:**
   - Keep backups of your configuration
   - Document all environment variables
   - Version control all configuration changes

---

**Need Help?** Check the AWS Amplify documentation or create an issue in this repository.
