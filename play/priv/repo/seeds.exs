alias Play.Repo
alias Play.Accounts.User
alias Play.Accounts.UserProfile

Faker.start()

Repo.delete_all(User)
Repo.delete_all(UserProfile)

for _ <- 1..50 do
  user = Repo.insert!(%User{
    username: Faker.Person.first_name(),
    email: Faker.Internet.email(),
    password_hash: "secret"
  })

  Repo.insert!(%UserProfile{
    full_name: Faker.Person.name(),
    bio: Faker.Person.title(),
    age: Enum.random(18..50),
    address: Faker.Address.street_address(true),
    height: Enum.random(150..190),
    weight: Enum.random(50..90),
    user_id: user.id
  })
end
