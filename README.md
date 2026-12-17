# Vemetric (unofficial) – Server-side GTM Tag Template

An **unofficial** server-side Google Tag Manager tag template for [Vemetric](https://vemetric.com/) web and
product analytics. It sends data to the Vemetric hub, the same API the Vemetric SDKs use:

- **Track events** – pageviews and events from a client (e.g. GA4) with IP address and user agent of the
  visitor, user data and GA4 ecommerce conversion included
- **Users** – identify an anonymous visitor, update display name, avatar and user data

Use it as tracker on its own or as companion to the Vemetric web SDK or the
[Vemetric (unofficial) web template](https://github.com/mbaersch/vemetric-tag): enrich users or send events
from the server, e.g. confirmed orders, while regular tracking runs in the browser.

This template is not affiliated with or supported by Vemetric.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/vemetric-tag-server) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/vemetric-tag-server) ![License](https://img.shields.io/github/license/mbaersch/vemetric-tag-server)


## Setup

1. Import `template.tpl` in your server container under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create a tag, enter the public token of your project (project settings), choose an action and add a
   trigger.

## Same visitor and session as in the browser

Without cookies (Vemetric's default), the Vemetric hub derives the user from project, IP address and user
agent, with a salt that changes daily. With *Forward IP address, user agent and referrer of visitor* (default
on) the tag sends them as `x-client-ip` and `user-agent` headers, taken from `ip_override` / `user_agent` of the
event or from the request, and `page_referrer` as `v-referrer`. Server events then land in the same user and
session as the browser events of the visitor. Vemetric also uses them for geo location and device detection.

If the website allows cookies for Vemetric, the browser keeps its user ID in a cookie of the Vemetric hub
domain. The server container cannot send this cookie, so anonymous server events count as a separate
visitor then. Identified users are not affected.

Without forwarding, Vemetric sees the IP address of your server container, and anonymous events of all
visitors end up in one user.

## Server-side only

Since Vemetric works without cookies by default, events from a GA4 client give Vemetric the same information
as the browser SDK. Mapping of incoming event data:

| Event data | Vemetric |
|---|---|
| `event_name` | event name (`page_view` → pageview `$$pageView`) |
| `page_location` | `url` (pageviews require it) |
| `page_referrer` | `v-referrer` header |
| `ip_override`, else remote address of request | `x-client-ip` header |
| `user_agent`, else `user-agent` header of request | `user-agent` header |
| `user_id` (if *User identifier* is empty) | identifier of identified user / identify / update |

Not covered: page leave events (time on page) and outbound link clicks, which only the browser SDK sends.

## Actions

| Action | Hub endpoint | Description |
|---|---|---|
| Track event | `/e` | Pageview or event with custom data and optional user data |
| Identify | `/i` | The anonymous visitor of IP address and user agent becomes the user with this identifier, incl. earlier events |
| Update user | `/u` | Display name, avatar URL and user data of the user with this identifier |

*User identifier* defaults to `user_id` of the event.

### Track event

| Field | Vemetric |
|---|---|
| *Event name*, else `event_name` of event | `name` |
| *User*: visitor of IP address and user agent (default) or identified user | anonymous or `userIdentifier` |
| *Event parameters as custom data*: none, all (except GA4 internals such as `client_id`, `ga_session_id`, `x-ga-*`) or selected | `customData` |
| *Additional custom data* | `customData` (overwrite event parameters with same key) |
| *User data*: set, set once, unset | `userData` |

With *Identified user*, the event belongs to the user with this identifier, and Vemetric creates the user if
it does not exist yet. Vemetric stores no geo data for such backend events.

### GA4 ecommerce

With *Convert GA4 ecommerce events* (default on), GA4 ecommerce events such as `add_to_cart` or `purchase`
keep their name and get flat custom data instead of the `items` array:

| Custom data | Content |
|---|---|
| `value`, `currency` | from event |
| `transaction_id`, `tax`, `shipping`, `coupon`, `affiliation` | `purchase` and `refund` only |
| `item_ids`, `item_names` | comma separated |
| `item_count` | sum of `quantity` (1 per item without quantity) |
| `item_id`, `item_name`, `item_brand`, `item_category`, `item_variant`, `price`, `quantity` | single item only |

## Debugging

The tag fails if required data is missing (e.g. pageview without `page_location`, identify without
identifier) or if Vemetric responds with a status other than 2xx. The reason is written to the console in
preview mode, prefixed with `[Vemetric tag]`.

## Permissions

| Permission | Scope |
|---|---|
| Reads event data | any |
| Sends HTTP requests | `https://hub.vemetric.com/*` |
| Reads request | Headers `user-agent`, `forwarded`, `x-forwarded-for` and the remote address, only if the event has no `user_agent` / `ip_override` |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
