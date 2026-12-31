# API access

Everything the web interface does goes through the same API, under `/v1`.

Give a program an API key: in the user menu at the bottom of the sidebar,
choose **API keys**, then **New key**. The key is shown once, so copy it then.
The program sends it as a bearer token and acts as you:

```sh
curl -H "Authorization: Bearer $PERSEID_KEY" https://<host address>:8647/v1/hosts
```

Revoke a key on the same page when the program no longer needs it. A key also
stops working when it expires, or when its user can no longer sign in.

Every route is listed in the [API reference](../api/index.html). The controller
also serves the same OpenAPI document at `/v1/openapi.json`.
