defmodule Play.Repo.Migrations.CreateUserProfiles do
  use Ecto.Migration

  def change do
    create table(:user_profiles) do
			add :bio, :string
			add :age, :integer
			add :height, :integer
			add :weight, :integer
			add :user_id, references(:users, on_delete: :delete_all)

			timestamps()
		end

		create unique_index(:user_profiles, [:user_id])
  end
end
