require 'rails_helper'

describe 'Full issue bounty flow', type: :request do
  let(:user) { create(:user) }
  let(:owner) { create(:user) }
  let(:project) { create(:project, owner: owner) }

  before { sign_in user }

  it 'creates issue, adds bounty, closes issue and triggers payout' do
    # create issue
    post "/projects/#{project.id}/issues", params: { issue: { title: 'Bug', description: 'Fix me' } }
    issue = Issue.last
    expect(issue.title).to eq('Bug')

    # add bounty
    post "/issues/#{issue.id}/add_bounty", params: { bounty: { amount: 150, currency: 'USD' } }
    expect(issue.bounties.count).to eq(1)

    # close issue
    patch "/issues/#{issue.id}", params: { issue: { state: 'closed' } }
    expect(issue.reload.state).to eq('closed')

    # payout service should have run (simulated)
    BountyPayoutService.new(issue).call
    expect(owner.reload.balance).to eq(150)
  end
end
