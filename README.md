# EMS notification review

A single page that shows today's EMS emails and Slack messages next to the proposed versions, so management can review them and send feedback.

The page is built in the attendance repo (`docs/email-platform/templates-src/`) and published here with GitLab Pages.

## Update the page

```bash
./update.sh                     # rebuilds and copies to public/index.html
git add public/index.html
git commit -m "Update review page"
git push                        # the pages job publishes it
```

`update.sh` expects the attendance repo next to this folder. Set `ATTENDANCE_DIR` if it is somewhere else.

## Who can see it

Settings > General > Visibility > Pages:
- **Only project members**: reviewers need a GitLab account and must be added to this project (Reporter role is enough).
- **Everyone with access**: anyone who can see the project.

The page has no real names or phone numbers, but it shows internal email designs, so do not make it public.

## Feedback

Reviewers type their name, mark each card, and click **Copy feedback** or **Download**, then send the text to the platform team. Feedback is kept in their browser until they send it. Each card in the text carries its event key (for example `[CAMPAIGN_ASSIGNED]`), so replies map back to the proposals page.
