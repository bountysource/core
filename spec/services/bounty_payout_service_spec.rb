require 'rails_helper'

describe BountyPayoutService do
  let(:issue) { create(:issue) }
  let!(:bounty) { create(:bounty, issue: issue, amount: 100, currency: 'USD') }
  let(:service) { described_class.new(issue) }

  it 'pays out all bounties to the issue owner' do
    expect { service.call }.to change { issue.owner.balance }.by(100)
    expect(bounty.reload.paid?).to be true
  end

  it 'does not payout if issue is not closed' do
    issue.update(state: 'open')
    expect { service.call }.not_to change { issue.owner.balance }
  end
end
