alias Play.Repo
alias Play.Accounts.User
alias Play.Accounts.UserProfile

Faker.start()

Repo.delete_all(User)
Repo.delete_all(UserProfile)

for _ <- 1..50 do
  user = Repo.insert!(%User{
    name: Faker.Person.name(),
    email: Faker.Internet.email(),
  })

  Repo.insert!(%UserProfile{
    bio: Faker.Lorem.sentence(),
    age: Enum.random(18..50),
    height: Enum.random(150..190),
    weight: Enum.random(50..90),
    user_id: user.id
  })
end
