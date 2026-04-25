#!/bin/bash
set -eux

dnf update -y
dnf install -y httpd

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
  <title>AWS SRE Terraform Observability Lab</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #0f172a;
      color: #e2e8f0;
      padding: 40px;
    }
    .card {
      background: #111827;
      border: 1px solid #334155;
      border-radius: 16px;
      padding: 32px;
      max-width: 760px;
      box-shadow: 0 12px 30px rgba(0,0,0,0.35);
    }
    h1 {
      color: #38bdf8;
    }
    code {
      color: #facc15;
    }
  </style>
</head>
<body>
  <div class="card">
    <h1>AWS SRE Terraform Observability Lab</h1>
    <p>This EC2 instance was deployed with Terraform behind an Application Load Balancer.</p>
    <p>Instance ID: <code>INSTANCE_ID_PLACEHOLDER</code></p>
    <p>Availability Zone: <code>AZ_PLACEHOLDER</code></p>
    <p>SRE concepts demonstrated: Infrastructure as Code, high availability, auto scaling, health checks, monitoring, and alerting.</p>
  </div>
</body>
</html>
HTML

INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id || echo "unknown")
AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone || echo "unknown")

sed -i "s/INSTANCE_ID_PLACEHOLDER/$INSTANCE_ID/g" /var/www/html/index.html
sed -i "s/AZ_PLACEHOLDER/$AZ/g" /var/www/html/index.html

systemctl enable httpd
systemctl start httpd
