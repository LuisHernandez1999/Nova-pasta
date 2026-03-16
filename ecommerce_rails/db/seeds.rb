# Admin user
admin = User.find_or_create_by!(email: "admin@loja.com") do |u|
  u.name = "Administrador"
  u.password = "admin123"
  u.password_confirmation = "admin123"
  u.role = :admin
end
puts "Admin criado: admin@loja.com / admin123"

# Customer
customer = User.find_or_create_by!(email: "cliente@loja.com") do |u|
  u.name = "Cliente Teste"
  u.password = "cliente123"
  u.password_confirmation = "cliente123"
  u.role = :customer
end
puts "Cliente criado: cliente@loja.com / cliente123"

# Categories
categories = {}
[
  { name: "Eletronicos", description: "Smartphones, notebooks, tablets e acessorios" },
  { name: "Roupas", description: "Camisetas, calcas, vestidos e mais" },
  { name: "Livros", description: "Ficcao, tecnico, autoajuda e outros generos" },
  { name: "Casa e Decoracao", description: "Moveis, utensilios e decoracao" },
  { name: "Esportes", description: "Equipamentos e roupas esportivas" }
].each do |cat_data|
  categories[cat_data[:name]] = Category.find_or_create_by!(name: cat_data[:name]) do |c|
    c.description = cat_data[:description]
  end
end
puts "#{categories.size} categorias criadas"

# Products
products_data = [
  { name: "Smartphone X Pro", description: "Smartphone com tela de 6.5 polegadas, 128GB de armazenamento e camera de 48MP.", price: 2499.90, stock: 50, category: "Eletronicos", image_url: "https://placehold.co/400x300/2563eb/white?text=Smartphone" },
  { name: "Notebook Ultra", description: "Notebook leve com processador i7, 16GB RAM e SSD 512GB.", price: 4999.90, stock: 20, category: "Eletronicos", image_url: "https://placehold.co/400x300/2563eb/white?text=Notebook" },
  { name: "Fone Bluetooth", description: "Fone de ouvido sem fio com cancelamento de ruido.", price: 299.90, stock: 100, category: "Eletronicos", image_url: "https://placehold.co/400x300/2563eb/white?text=Fone" },
  { name: "Tablet 10 polegadas", description: "Tablet com tela de alta resolucao, ideal para entretenimento.", price: 1899.90, stock: 30, category: "Eletronicos", image_url: "https://placehold.co/400x300/2563eb/white?text=Tablet" },
  { name: "Camiseta Basica", description: "Camiseta de algodao 100%, disponivel em varias cores.", price: 49.90, stock: 200, category: "Roupas", image_url: "https://placehold.co/400x300/16a34a/white?text=Camiseta" },
  { name: "Calca Jeans", description: "Calca jeans slim fit de alta qualidade.", price: 149.90, stock: 80, category: "Roupas", image_url: "https://placehold.co/400x300/16a34a/white?text=Calca+Jeans" },
  { name: "Jaqueta Corta-Vento", description: "Jaqueta leve e impermeavel para dias chuvosos.", price: 199.90, stock: 60, category: "Roupas", image_url: "https://placehold.co/400x300/16a34a/white?text=Jaqueta" },
  { name: "Clean Code", description: "Livro sobre boas praticas de programacao por Robert C. Martin.", price: 79.90, stock: 150, category: "Livros", image_url: "https://placehold.co/400x300/7c3aed/white?text=Clean+Code" },
  { name: "O Programador Pragmatico", description: "Classico da literatura de engenharia de software.", price: 89.90, stock: 120, category: "Livros", image_url: "https://placehold.co/400x300/7c3aed/white?text=Pragmatico" },
  { name: "Luminaria de Mesa", description: "Luminaria LED ajustavel com carregador USB integrado.", price: 129.90, stock: 70, category: "Casa e Decoracao", image_url: "https://placehold.co/400x300/f59e0b/white?text=Luminaria" },
  { name: "Almofada Decorativa", description: "Almofada macia com estampa moderna.", price: 39.90, stock: 150, category: "Casa e Decoracao", image_url: "https://placehold.co/400x300/f59e0b/white?text=Almofada" },
  { name: "Bola de Futebol", description: "Bola oficial para treinos e partidas.", price: 89.90, stock: 90, category: "Esportes", image_url: "https://placehold.co/400x300/dc2626/white?text=Bola" },
  { name: "Tenis de Corrida", description: "Tenis leve com amortecimento para corridas de longa distancia.", price: 349.90, stock: 40, category: "Esportes", image_url: "https://placehold.co/400x300/dc2626/white?text=Tenis" },
  { name: "Garrafa Termica", description: "Garrafa de aco inox que mantem a temperatura por 24 horas.", price: 69.90, stock: 100, category: "Esportes", image_url: "https://placehold.co/400x300/dc2626/white?text=Garrafa" }
]

products_data.each do |p_data|
  Product.find_or_create_by!(name: p_data[:name]) do |p|
    p.description = p_data[:description]
    p.price = p_data[:price]
    p.stock = p_data[:stock]
    p.category = categories[p_data[:category]]
    p.image_url = p_data[:image_url]
  end
end
puts "#{products_data.size} produtos criados"

puts "\nSeed finalizado com sucesso!"
