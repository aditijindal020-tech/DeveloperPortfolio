# API Summary

## What is a REST API?

A REST API is a way for applications to communicate with each other over the internet using HTTP requests. It allows clients to access resources using standard methods such as GET, POST, PUT, and DELETE.

## HTTP Status Codes

- **200:** The request was successful and the server returned the requested response.
- **404:** The requested resource could not be found on the server.

## jq Filter Used

The following jq filter was used to extract selected GitHub profile information:

```text
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}

Then check it:

```bash
cat API/api_summary.md
- `.name` extracts the user's name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.

## API Responses

- `github_profile.json` contains the GitHub profile data.
- `sample_posts.json` contains 100 sample posts from JSONPlaceholder.
