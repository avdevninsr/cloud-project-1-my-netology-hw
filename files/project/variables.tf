variable "iam_token" {
  type        = string
  sensitive   = true
  description = "Введите IAM-токен для аутентификации в Yandex Cloud"
}

variable "cloud_id" {
  type        = string
  description = "Введите ID облака (cloud_id)"
}

variable "folder_id" {
  type        = string
  description = "Введите ID каталога (folder_id)"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "Зона доступности по умолчанию"
}

# ===== Сетевые параметры =====
variable "vpc_name" {
  type    = string
  default = "vpc-nat"
}

variable "public_subnet_name" {
  type    = string
  default = "public"
}

variable "public_subnet_cidr" {
  type    = list(string)
  default = ["192.168.10.0/24"]
}

variable "private_subnet_name" {
  type    = string
  default = "private"
}

variable "private_subnet_cidr" {
  type    = list(string)
  default = ["192.168.20.0/24"]
}

variable "all_internal_cidrs" {
  type        = list(string)
  default     = ["192.168.10.0/24", "192.168.20.0/24"]
  description = "Внутренние подсети для правил группы безопасности"
}

# ===== Параметры ВМ и доступа =====
variable "nat_instance_ip" {
  type        = string
  default     = "192.168.10.254"
  description = "Статический внутренний IP для NAT-инстанса"
}

variable "nat_image_id" {
  type        = string
  default     = "fd80mrhj8fl2oe87o4e1"
  description = "ID образа NAT-инстанса"
}

variable "ubuntu_image_id" {
  type        = string
  default     = "fd82uu29gi6lqjrrial8"
  description = "ID образа Ubuntu для публичной и приватной ВМ"
}

variable "vm_user" {
  type        = string
  default     = "tankist"
  description = "Имя пользователя на всех ВМ"
}

variable "ssh_public_key" {
  type        = string
  description = "Вставьте содержимое вашего публичного SSH-ключа (ssh-rsa ... или ssh-ed25519 ...)"
}
