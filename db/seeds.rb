AdminUser.create!(
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password"
)

# Sample customers

customers = [
  {
    full_name: "Emma Thompson",
    phone_number: "555-1001",
    email: "emma.thompson@example.com",
    notes: "Long-term client, prefers weekend appointments"
  },
  {
    full_name: "Liam Carter",
    phone_number: "555-1002",
    email: "",
    notes: "Recently joined, contact via phone only"
  },
  {
    full_name: "Olivia Patel",
    phone_number: "555-1003",
    email: "olivia.patel@example.com",
    notes: "Follows up frequently, enjoys loyalty discounts"
  },
  {
    full_name: "Noah Wilson",
    phone_number: "555-1004",
    email: "",
    notes: "Requested not to receive promotional emails"
  },
  {
    full_name: "Ava Nguyen",
    phone_number: "555-1005",
    email: "ava.nguyen@example.com",
    notes: "Interested in new service updates and packages"
  }
]

customers.each do |customer_attrs|
  Customer.create!(customer_attrs)
end
