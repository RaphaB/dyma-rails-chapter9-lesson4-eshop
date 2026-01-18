def create_categories
  print "Creating categories..."
  categories = []
  time = DateTime.current

  10.times do
    name = Faker::Commerce.department
    categories << {
      name: name,
      slug: name.gsub(/[^A-z]+/, "_").downcase,
      description: Faker::Lorem.paragraph,
      created_at: time,
      updated_at: time
    }
  end

  Category.insert_all categories
  puts "OK"
end

def create_products
  print "Creating products..."
  products = []
  time = DateTime.current

  Category.all.each do |category|
    rand(5..10).times do
      products << {
        name: Faker::Commerce.product_name,
        price: rand(1..2000),
        description: Faker::Lorem.paragraph,
        stock_quantity: rand(1..10),
        caracteristics: Faker::Lorem.sentences(number: rand(0..5)),
        category_id: category.id,
        created_at: time,
        updated_at: time
      }
    end
  end

  Product.insert_all products
  puts "OK"
end

def create_users
  print "Creating users..."

  10.times do
    User.create!(
      email: Faker::Internet.email,
      first_name: Faker::Name.first_name,
      last_name: Faker::Name.last_name,
      password: "password",
      phone: Faker::PhoneNumber.cell_phone,
      street: Faker::Address.street_address,
      city: Faker::Address.city,
      zipcode: Faker::Address.zip_code,
      country: Faker::Address.country
    )
  end

  puts "OK"
end

def create_reviews
  print "Creating reviews..."
  reviews = []
  all_users = User.all
  time = DateTime.current

  Product.all.each do |product|
    nb_review = rand(5..10)
    users = all_users.sample(nb_review)
    users.each do |user|
      reviews << {
        rating: rand(1..5),
        comment: Faker::Lorem.paragraph,
        user_id: user.id,
        product_id: product.id,
        created_at: time,
        updated_at: time
      }
    end
  end

  Review.insert_all reviews
  puts "OK"
end

create_categories unless Category.any?
create_products unless Product.any?
create_users unless User.any?
create_reviews unless Review.any?
