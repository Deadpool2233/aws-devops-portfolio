



# 3. Create a Public Subnet
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.portfolio_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"
  tags                    = { Name = "portfolio-public-subnet" }
}






# 7. Provision the t2.micro EC2 Instance with Automated Nginx Setup
resource "aws_instance" "web_server" {
  ami           = "ami-0522ab6e1ddcc7055" # Amazon Linux 2023 AMI ID for ap-south-1
  instance_type = "t3.micro"             # Strictly Free Tier
  subnet_id     = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.portfolio_sg.id]

  # Inline Bootstrapping (Simulating our configuration management)
  # Fixed & verified cloud-init bootstrapping script
  user_data = <<-EOF
              #!/bin/bash
              sudo dnf update -y
              sudo dnf install -y nginx
              sudo systemctl enable nginx
              sudo systemctl start nginx
              sudo chmod 777 /usr/share/nginx/html
              sudo echo "<h1>Anil Kumar Nalamolu - Automated AWS DevOps Portfolio</h1>" > /usr/share/nginx/html/index.html
              EOF

  tags = { Name = "Anil-DevOps-Web-Server" }
}

# 1. Call the Network Module
module "vpc" {
  source = "./modules/vpc"
}

# 2. Call the Security Module (Pass the VPC ID from the first module)
module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

# 2. Call the Security Module (Pass the VPC ID from the first module)
module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

# 4. Output the Final Public IP to your Terminal
output "portfolio_public_ip" {
  value       = module.webserver.instance_public_ip
  description = "The live public IP of your DevOps portfolio web server"
}