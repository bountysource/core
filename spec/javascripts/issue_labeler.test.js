import { addBountyLabel } from '../../app/assets/javascripts/issue_labeler';

describe('addBountyLabel', () => {
  test('adds bounty label to issue object', () => {
    const issue = { labels: [] };
    addBountyLabel(issue, 500);
    expect(issue.labels).toContain('bounty');
    expect(issue.title).toMatch(/\[\$500\]/);
  });

  test('does not duplicate label', () => {
    const issue = { labels: ['bounty'], title: 'Fix bug' };
    addBountyLabel(issue, 200);
    expect(issue.labels.filter(l => l === 'bounty').length).toBe(1);
  });
});
