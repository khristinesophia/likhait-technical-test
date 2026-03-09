require 'rails_helper'

RSpec.describe Category, type: :model do
  describe "validations" do
    it "requires a name" do
      category = Category.new(name: nil)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("can't be blank")
    end

    it "enforces uniqueness of name (case insensitive)" do
      Category.create!(name: "Food")
      duplicate = Category.new(name: "food")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end

    it "limits the name length to 100 characters" do
      long_name = "a" * 101
      category = Category.new(name: long_name)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("is too long (maximum is 100 characters)")
    end
  end
end
