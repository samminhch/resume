#import "@preview/valkyrie:0.2.2"

#let about-me-schema = valkyrie.dictionary(
  (
    name: valkyrie.string(),
    email: valkyrie.email(),
    phone: valkyrie.string(
      assertions: (
        valkyrie.assert.matches(
          regex("^\\+1[-.\\s]?\\(?([0-9]{3})\\)?[-.\\s]?([0-9]{3})[-.\\s]?([0-9]{4})$"),
          message: (self, it) => "Invalid TEL-compatible U.S. phone number format",
        ),
      ),
    ),
    codeberg: valkyrie.string(),
    github: valkyrie.string(),
    linkedin: valkyrie.string(),
    linktree: valkyrie.string(),
  ),
)

#let tagged-item-schema = valkyrie.dictionary(
  (title: valkyrie.string(), tags: valkyrie.array(valkyrie.string())),
)

#let date-range-schema = valkyrie.dictionary(
  (start: valkyrie.date(), end: valkyrie.date(optional: true)),
)

#let skills-schema = valkyrie.array(tagged-item-schema)

#let educations-schema = valkyrie.array(
  valkyrie.dictionary((
    location: valkyrie.string(),
    pursuing: valkyrie.string(),
    gpa: valkyrie.dictionary((
      value: valkyrie.floating-point(),
      of: valkyrie.floating-point(),
    )),
    date: date-range-schema,
    courses: valkyrie.array(tagged-item-schema, optional: true),
  )),
)

#let professional-experiences-schema = valkyrie.array(
  valkyrie.dictionary((
    tags: valkyrie.array(valkyrie.string()),
    title: valkyrie.string(),
    company: valkyrie.string(),
    location: valkyrie.string(),
    date: date-range-schema,
    description: valkyrie.content(),
  )),
)

#let projects-schema = valkyrie.array(
  valkyrie.dictionary((
    tags: valkyrie.array(valkyrie.string()),
    title: valkyrie.string(),
    subtitle: valkyrie.string(),
    location: valkyrie.string(),
    date: date-range-schema,
    description: valkyrie.content(),
  )),
)
