require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Misc") }

  it "is valid with valid attributes" do
    expense = Expense.new(description: "Test", amount: 10.0, date: Date.today, category: category)
    expect(expense).to be_valid
  end

  it "is invalid without a date" do
    expense = Expense.new(description: "Test", amount: 10.0, date: nil, category: category)
    expect(expense).not_to be_valid
    expect(expense.errors[:date]).to include("can't be blank")
  end

  it "is invalid with a future date" do
    expense = Expense.new(description: "Future", amount: 5.0, date: Date.today + 1, category: category)
    expect(expense).not_to be_valid
    expect(expense.errors[:date]).to include("can't be in the future")
  end
end
