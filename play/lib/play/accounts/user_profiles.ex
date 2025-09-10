defmodule Play.Accounts.UserProfile do
	use Ecto.Schema
	import Ecto.Changeset

	scheme "user_profiles" do
		field :bio, :string
		field :age, :integer
		field :height, :integer
		field :weight, :integer

		belongs_to :user, Play.Accounts.User

		timestamps()
	end

	def changeset(profile, attrs) do
		profile
		|> cast(attrs, [:bio, :age, :height, :weight, :user_id])
		|> validate_required([:bio, :age, :height, :weight, :user_id])
	end
end
