# EMS notification review

A single page that shows today's EMS emails and Slack messages next to the proposed versions, so management can review them and send feedback.

The page is built in the attendance repo (`docs/email-platform/templates-src/`) and published with GitHub Pages by `.github/workflows/pages.yml` (`.gitlab-ci.yml` is kept for GitLab Pages, which argusgit does not serve yet).

## Update the page

```bash
./update.sh                     # rebuilds and copies to public/index.html
git add public/index.html
git commit -m "Update review page"
git push                        # the workflow publishes it
```

`update.sh` expects the attendance repo next to this folder. Set `ATTENDANCE_DIR` if it is somewhere else.

## Who can see it

GitHub Pages on a personal account needs a public repository, so the page and this repo are visible to anyone with the link. The page has no real names, emails or phone numbers (sample data only) and tells search engines not to index it.

## Feedback

Reviewers type their name, mark each card, and click **Copy feedback** or **Download**, then send the text to the platform team. Feedback is kept in their browser until they send it. Each card in the text carries its event key (for example `[CAMPAIGN_ASSIGNED]`), so replies map back to the proposals page.
