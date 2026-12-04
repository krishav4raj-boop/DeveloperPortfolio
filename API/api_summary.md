# API Interaction Summary — Q3 / CO3

## What is a REST API?

A REST API is a way for one application to request or exchange data with another application over HTTP. It commonly uses URLs to identify resources and methods such as GET to retrieve data, with responses often formatted as JSON.

## HTTP status codes

- **200 OK:** the request succeeded and the server returned the requested representation.
- **404 Not Found:** the server could not find the requested resource at the supplied URL.

## jq filter used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `{ ... }` constructs a new JSON object.
- `name: .name` copies the profile's display name.
- `repos: .public_repos` copies the number of public repositories.
- `followers: .followers` copies the follower count.
- `joined: .created_at` copies the account creation timestamp.

For JSONPlaceholder, `jq 'length'` returns the number of elements in the posts array.

## Reproduce the live API requests

Run `chmod +x API/fetch_api.sh && ./API/fetch_api.sh`. This creates `github_profile.json` and `sample_posts.json` from the live endpoints and prints the requested fields/count. The JSON responses are intentionally generated at runtime so they reflect the actual API data at the time of evaluation, not invented or stale values.
