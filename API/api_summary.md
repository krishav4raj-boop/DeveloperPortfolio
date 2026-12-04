# API Interaction Summary — Q3 / CO3

## What is a REST API?

A REST API lets one application request or exchange data with another application over HTTP. URLs identify resources and methods such as GET retrieve them; responses are often formatted as JSON.

## HTTP status codes

- **200 OK:** the request succeeded and the server returned the requested representation.
- **404 Not Found:** the server could not find the requested resource at the supplied URL.

## jq filter used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `{ ... }` constructs a new JSON object.
- `name: .name` copies the display name.
- `repos: .public_repos` copies the public repository count.
- `followers: .followers` copies the follower count.
- `joined: .created_at` copies the account creation timestamp.

For JSONPlaceholder, `jq 'length'` returns the number of elements in the posts array.

## Generate the live responses

Run `chmod +x API/fetch_api.sh && ./API/fetch_api.sh`. This creates `github_profile.json` and `sample_posts.json` from the live endpoints. The responses are generated at evaluation time rather than filled with invented or stale values.
