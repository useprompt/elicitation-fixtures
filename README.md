# elicitation-fixtures

Sample iOS host apps used to exercise Prompt elicitation.

## Layout

```
onboarding/
  cosmos-catalog-all-mixed/
  cosmos-catalog-varied/
forms/
  hearth-best-practices/
```

Onboarding starts by discovering how the host app is built (localization stores, SwiftUI copy patterns, UI tokens/forms, service layer shape, and related facets).

## cosmos-catalog-all-mixed

SwiftUI catalog of charted worlds: browse planetary parameters, field notes, and an observing queue.

Discovery profile: dual signals per facet so host discovery can observe `mixed` across the board.

## cosmos-catalog-varied

Same catalog product surface as `cosmos-catalog-all-mixed`, with a different host-discovery profile: one clear non-mixed observation per facet, varied across facets.

## hearth-best-practices

Hearth is a supper club. Members see this week's tables and a menu button. Edit profile, contact the club, report a problem, the short survey, the waitlist, feedback, and the public menu are buttons with no destination.

The menu button is the place for a later form. There is no meal API client in the app.
