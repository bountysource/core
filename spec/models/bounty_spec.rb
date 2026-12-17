require 'rails_helper'

describe Bounty, type: :model do
  it 'is valid with required attributes' do
    bounty = Bounty.new(amount: 100, currency: 'USD')
    expect(bounty).to be_valid
  end

  it 'is invalid without amount' do
    bounty = Bounty.new(currency: 'USD')
    expect(bounty).not_to be_valid
    expect(bounty.errors[:amount]).to include("can't be blank")
  end

  it 'rejects negative amounts' do
    bounty = Bounty.new(amount: -10, currency: 'USD')
    expect(bounty).not_to be_valid
    expect(bounty.errors[:amount]).to include('must be greater than 0')
  end

  it 'calculates payout correctly' do
    bounty = Bounty.create!(amount: 200, currency: 'USD')
    expect(bounty.payout).to eq(200)
  end
end
