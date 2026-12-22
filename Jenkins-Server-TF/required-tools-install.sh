\# 1. Update System & Install Java 21 (Required for Jenkins LTS 2026)
apt-get update -y
apt-get install -y openjdk-21-jdk curl wget unzip gnupg lsb-release apt-transport-https ca-certificates

\# 2. Install Jenkins (2026 GPG Key)
mkdir -p /etc/apt/keyrings
wget -O /etc/apt/keyrings/jenkins-keyring.asc \\
&#x20; [https://jenkins.io](https://jenkins.io)
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] [https://jenkins.io](https://jenkins.io) binary/" | \\
&#x20; tee /etc/apt/sources.list.d/jenkins.list > /dev/null
apt-get update -y
apt-get install -y jenkins
systemctl enable --now jenkins

\# 3. Install Docker & Configure Permissions
apt-get install -y docker.io
usermod -aG docker jenkins
usermod -aG docker ubuntu
systemctl enable --now docker
chmod 666 /var/run/docker.sock

\# 4. Run SonarQube Container (Auto-restarts on reboot)
docker run -d --name sonar --restart unless-stopped -p 9000:9000 sonarqube:lts-community

\# 5. Install AWS CLI v2
curl -fsSL "[https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip](https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip)" -o "/tmp/awscliv2.zip"
unzip -qo /tmp/awscliv2.zip -d /tmp
/tmp/aws/install --update
rm -rf /tmp/aws /tmp/awscliv2.zip

\# 6. Install kubectl (Latest Stable)
KUBECTL_VERSION=$(curl -fsSL [https://k8s.io](https://k8s.io))
curl -fsSL "[https://k8s.io{KUBECTL_VERSION}/bin/linux/amd64/kubectl](https://k8s.io{KUBECTL_VERSION}/bin/linux/amd64/kubectl)" -o /usr/local/bin/kubectl
chmod +x /usr/local/bin/kubectl

\# 7. Install eksctl
curl -fsSL "[https://github.com](https://github.com)" | tar xz -C /tmp
mv /tmp/eksctl /usr/local/bin/
chmod +x /usr/local/bin/eksctl

\# 8. Install Terraform (Direct binary install so Ubuntu 26.04 codename never fails)
TF_VERSION=$(curl -fsSL [https://hashicorp.com](https://hashicorp.com) | grep -oP '"current_version":"\K[^"]+')
curl -fsSL "[https://hashicorp.com{TF_VERSION}/terraform\_${TF_VERSION}\_linux_amd64.zip](https://hashicorp.com{TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip)" -o /tmp/terraform.zip
unzip -qo /tmp/terraform.zip -d /usr/local/bin/
chmod +x /usr/local/bin/terraform
rm -f /tmp/terraform.zip

\# 9. Install Trivy
wget -qO- [https://aquasecurity.github.io/trivy-repo/deb/public.key](https://aquasecurity.github.io/trivy-repo/deb/public.key) | gpg --dearmor --yes -o /usr/share/keyrings/trivy.gpg
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] [https://aquasecurity.github.io/trivy-repo/deb](https://aquasecurity.github.io/trivy-repo/deb) generic main" | \\
&#x20; tee /etc/apt/sources.list.d/trivy.list > /dev/null
apt-get update -y
apt-get install -y trivy

\# 10. Install Helm
curl -fsSL [https://githubusercontent.com](https://githubusercontent.com) | bash 
this is working just make it into an ssh file