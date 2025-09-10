alias Play.Repo
alias Play.Accounts.User

Faker.start()

Repo.delete_all(User)

for _ <- 1..50 do
  Repo.insert!(%User{
    name: Faker.Person.name(),
    email: Faker.Internet.email(),
    age: Enum.random(18..50)
  })
end
