#!/bin/bash

dnf update -y
dnf install -y httpd
systemctl start httpd
systemctl enable httpd

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>AWS EC2 Server</title>
</head>
<body>
    <h1>Hello from Amazon EC2!</h1>
    <p>second AWS Cloud Practitioner project.</p>
</body>
</html>
EOF
