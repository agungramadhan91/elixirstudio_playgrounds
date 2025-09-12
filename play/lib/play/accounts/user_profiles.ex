defmodule Play.Accounts.UserProfile do
	use Ecto.Schema
	import Ecto.Changeset

	schema "user_profiles" do
		field :full_name, :string
		field :bio, :string
		field :age, :integer
		field :address, :string
		field :height, :integer
		field :weight, :integer

		belongs_to :user, Play.Accounts.User

		timestamps()
	end

	def changeset(profile, attrs) do
		profile
		|> cast(attrs, [:full_name, :bio, :age, :address, :height, :weight, :user_id])
		|> validate_required([:full_name, :user_id])
	end
end
