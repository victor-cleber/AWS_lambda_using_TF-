# Buscar AMI do Windows Server 2022
data "aws_ami" "windows_2022" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["Windows_Server-2022-English-Full-Base-*"]
  }
}

# Criar Security Group (Firewall)
resource "aws_security_group" "allow_rdp" {
  name        = "allow_rdp"
  description = "Allow RDP traffic"

  ingress {
    description = "RDP from anywhere"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Use your IP
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Criar a Instância EC2
resource "aws_instance" "windows_instance" {
  ami           = data.aws_ami.windows_2022.id
  instance_type = "t3.medium" # Mínimo recomendado para Windows
  #key_name      = "sua-chave" # Mude para o nome da sua chave (.pem)
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
   key_name                    = aws_key_pair.ec2_key.key_name
  associate_public_ip_address = true

  vpc_security_group_ids = [aws_security_group.allow_rdp.id]

  tags = {
    Name = "WindowsServerSP"
  }
}
