output "vm_external_ip" {
  description = "Зовнішня IP-адреса віртуальної машини"
  value       = google_compute_instance.vm.network_interface[0].access_config[0].nat_ip
}

output "vm_name" {
  description = "Ім'я віртуальної машини"
  value       = google_compute_instance.vm.name
}

output "image_name" {
  description = "Ім'я використаного образу"
  value       = "ubuntu-2204-lts"
}

output "service_url" {
  description = "Повна адреса для перевірки сервісу"
  value       = "http://${google_compute_instance.vm.network_interface[0].access_config[0].nat_ip}:8008"
}