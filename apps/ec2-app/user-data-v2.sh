
#!/bin/bash

dnf install -y httpd

systemctl enable httpd
systemctl start httpd

# Backend response
echo '{"backend":"ec2-v2","version":"2.0"}' > /var/www/html/index.html

# Health check endpoint
echo "OK" > /var/www/html/health

# Application endpoint
cp /var/www/html/index.html /var/www/html/app

systemctl restart httpd
