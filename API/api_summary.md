
# API Interaction Summary

## What is a REST API?

A REST API is a way for different software applications
to communicate over the internet using HTTP requests.
It allows applications to retrieve, create, update and
delete data from remote servers.

## HTTP Status Codes

- 200 OK: The request was successful and the server
  returned the requested information.
- 404 Not Found: The requested resource could not
  be found on the server.

## jq Filter

Filter used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- name: Extracts the GitHub user's name.
- repos: Extracts the number of public repositories.
- followers: Extracts the follower count.
- joined: Extracts the account creation date.

## JSONPlaceholder API

The JSONPlaceholder API provides sample JSON data
for testing and practising API requests.

The posts endpoint returned 100 posts.
