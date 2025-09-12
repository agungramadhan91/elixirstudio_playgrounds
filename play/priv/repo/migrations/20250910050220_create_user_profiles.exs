defmodule Play.Repo.Migrations.CreateUserProfiles do
  use Ecto.Migration

  def change do
    create table(:user_profiles) do
    	add :full_name, :string
		add :bio, :text
		add :age, :integer
		add :address, :string
		add :height, :integer
		add :weight, :integer
		add :user_id, references(
				:users, 
				on_delete: :delete_all
			), null: false

		timestamps()
	end

	create unique_index(:user_profiles, [:user_id])
  end
end
