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

Hearth is a supper club. Members see this week's tables, browse a public menu, and open edit profile, the club desk, a problem report, a full table's waitlist, feedback on a past seating, and a short survey.

The menu reads TheMealDB (`https://www.themealdb.com/api/json/v1/1/`): categories, areas, and ingredients, then dishes for one category, one area, or several ingredients.
