export function addBountyLabel(issue, amount) {
  if (!issue.labels.includes('bounty')) {
    issue.labels.push('bounty');
  }
  const amountTag = `[${'$'}${amount}]`;
  if (!issue.title.includes(amountTag)) {
    issue.title = `${issue.title} ${amountTag}`;
  }
}
