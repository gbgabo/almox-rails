# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

User.find_or_create_by!(email: "admin@almox.com") do |user|
  user.password = "senha123"
  user.role = "admin"
end

puts "Usuário admin@almox.com / senha123 criado (ou já existente)."

materials = [
  "Parafuso Phillips 3x20mm",
  "Parafuso Sextavado 1/4",
  "Porca Sextavada M8",
  "Arruela Lisa 10mm",
  "Fita Isolante Preta",
  "Fita Métrica 5m",
  "Luva de Proteção Nitrílica",
  "Óculos de Proteção",
  "Capacete de Segurança",
  "Cabo Elétrico Flexível 2,5mm",
  "Disjuntor Bipolar 40A",
  "Lâmpada LED 12W",
  "Tinta Esmalte Sintético Branca",
  "Pincel Trincha 2 polegadas",
  "Lixa d'água Grão 220",
  "Martelo de Unha 27mm",
  "Chave de Fenda 6mm",
  "Chave Philips Nº 2",
  "Alicate Universal 8 polegadas",
  "Trena a Laser 40m",
]

materials.each do |name|
  Material.find_or_create_by!(name: name)
end

puts "#{materials.size} materiais criados (ou já existentes)."
