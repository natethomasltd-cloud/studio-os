# Planning Center capability matrix (Directive 001, WS5)

Status as of 2026-12-07. **Verified** means read in Planning Center's official developer documentation. **Secondary** means reported by third-party client libraries generated from the API or by integrators, not yet confirmed by us. **To verify** means MF-019 must confirm it with a real request against a fictional development organization. Nothing here was tested against a live organization, and no real church data was touched.

## Authentication and platform

| Capability | Status | What we know | Design consequence |
|---|---|---|---|
| OAuth 2 authorization code flow | Verified | Authorize at `/oauth/authorize`, exchange at `/oauth/token`; response has access token, refresh token, `expires_in` 7200, scope. | Server-side flow only. |
| PKCE (S256) | Verified | Recommended for confidential apps, required for public apps. | Use it anyway. |
| Token lifetime | Verified | Access token 2 hours. Refresh honored up to 90 days after the access token was issued; then the user must re-authorize. | Store `refresh_valid_until`; warn the church admin before it lapses; `needs_reauth` state. |
| Scopes | Verified | `api, calendar, check_ins, giving, groups, home, people, publishing, registrations, services`; `openid` for OIDC. Webhook endpoints need no scope. | Request `people services` for the pilot. Add `groups` later. Never `giving`. |
| One app for many churches | Verified | Integrators create one OAuth application; churches don't. Personal access tokens are not allowed when integrating with multiple churches. | MissionForm owns one OAuth app. Founder decision F-05. |
| Who can create the OAuth app | Verified | Since March 2023 only Organization Administrators create OAuth apps; all org admins of the owning org manage it. | The app lives in a MissionForm-owned Planning Center org, not Storyside's. |
| OpenID Connect sign-in | Verified | Request `openid` for identity-only authentication. | Optional "Sign in with Planning Center" later; not needed for the pilot. |
| Rate limit | Secondary | 100 requests per 20 seconds per authenticated user; lower past deep offsets; 429 with `Retry-After`; `X-PCO-API-Request-Rate-*` headers. | Throttle from headers, never hard-coded; back off on 429; page with `per_page=100`. |
| Webhooks | Verified | Owned by a user; deliveries include only data that user can see; POST; signed with `X-PCO-Webhooks-Authenticity`. | Verify signature, dedupe by event id, treat as a hint and re-read the record. Phase P2 (MF-031). |

## Products (read paths first)

| Product / resource | Read | Write | Status | Use in MissionForm |
|---|---|---|---|---|
| People: person, emails, campus | Yes | Yes | To verify | Identity and contact. Planning Center is authoritative. |
| People: field data / custom fields | Yes | Yes | To verify | Optional mapping only. |
| People: background checks | Likely read | Unknown | To verify | Show status for safeguarding readiness. Never store report contents. |
| People: lists | Yes | No | To verify | Optional import filter. |
| People: workflows and cards | Yes | Card create exists (`POST /people/v2/workflows/{id}/cards`) | Secondary | Write is P3 (MF-050), separately authorized. |
| People: forms and submissions | Yes | Unknown | To verify | Later (MF-052). |
| Services: service types, teams, team positions | Yes | — | To verify | Map to ministries, teams and serving roles. |
| Services: schedules, plan people, needed positions, blockouts | Yes | — | To verify | Scheduled-serving readiness comparison (MF-032). |
| Groups | Yes | — | To verify | Later (MF-052). |
| Giving, Check-Ins incident data, notes | — | — | Out of scope | Not requested; not needed. |

## Rules carried into the build

1. Planning Center is authoritative for identities, contact information, teams and schedules. MissionForm is authoritative for knowledge, pathways, feedback, training history and readiness.
2. Match on organization-scoped Planning Center IDs (`external_ids`), never on email alone.
3. Read-only first. Any write needs its own founder authorization, an audit row, idempotency keys and a reversal plan.
4. Don't build a screen on a capability marked "To verify" until MF-019 marks it verified.

## Sources

- Planning Center API docs, authentication: https://api.planningcenteronline.com/docs/overview/authentication
- Planning Center developer docs: https://developer.planning.center/docs
- Rate limit (secondary): community client libraries and integrator write-ups; confirm from response headers in MF-019.
