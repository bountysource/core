require 'rails_helper'

describe IssuesController, type: :controller do
  let(:user) { create(:user) }
  let(:project) { create(:project) }
  let(:issue) { create(:issue, project: project) }

  before { sign_in user }

  describe 'POST #create' do
    it 'creates a new issue' do
      expect {
        post :create, params: { project_id: project.id, issue: { title: 'Test', description: 'Desc' } }
      }.to change(Issue, :count).by(1)
      expect(response).to redirect_to(project_issue_path(project, Issue.last))
    end
  end

  describe 'POST #add_bounty' do
    it 'adds a bounty to an issue' do
      post :add_bounty, params: { id: issue.id, bounty: { amount: 50, currency: 'USD' } }
      expect(issue.reload.bounties.count).to eq(1)
      expect(issue.bounties.first.amount).to eq(50)
    end
  end
end
