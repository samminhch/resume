#import "@preview/valkyrie:0.2.2"
#import "@preview/fontawesome:0.6.2": *

#import "schemas.typ"

/// - icon-name (str): a fontawesome icon name
/// -> content
#let icon(icon-name) = fa-icon(icon-name, solid: true)

/// - icon-name (str): a fontawesome icon name
/// - body (content): render an icon and body next to one another
/// -> content
#let icon-text(icon-name, body) = [#icon(icon-name) #body]

/// - title (str): The title of the resume event
/// - subtitle (str, content, none): The subtitle of the resume event
/// - date (dictionary): The start and optional end date of the resume event, with keys `start` (datetime) and `end` (datetime, none by default)
/// location (str, none): The location of the resume event
/// - body (content): Descriptor of the event
/// -> content
#let cv-event(
  title,
  subtitle: none,
  date: none,
  location: none,
  body,
) = {
  // Validate all data first
  title = valkyrie.parse(title, valkyrie.string())
  subtitle = valkyrie.parse(subtitle, valkyrie.content(optional: true))
  date = valkyrie.parse(date, schemas.date-range-schema)
  location = valkyrie.parse(location, valkyrie.string(optional: true))
  body = valkyrie.parse(body, valkyrie.content())

  let has-subtitle = (
    subtitle != none
      and (
        if type(subtitle) == str { subtitle.len() > 0 } else { true }
      )
  )
  let result = heading(level: 2, title)

  if title.len() > 0 and has-subtitle {
    result += {
      h(0.25em)
      sym.bar.v
      h(0.25em)
    }
  }
  if has-subtitle {
    result += text(size: 1.1em, style: "italic", subtitle)
  }

  // Add the date + location
  let date = (
    date.start.display("[month repr:short] [year]")
      + sym.hyph
      + if "end" in date and type(date.end) == datetime {
        date.end.display("[month repr:short] [year]")
      } else {
        "Present"
      }
  )

  result += {
    set text(size: 0.85em)
    show table: set block(above: 0.5em, below: 0pt)
    table(
      columns: (1fr, 1fr),
      stroke: none,
      inset: 0pt,
      icon-text("calendar-days", date),
      if location != none { align(right, icon-text("location-dot", location)) },
    )
  }
  // Only render the body when it contains visible text

  if body.fields().children.len() > 0 {
    result += linebreak() + block(above: 0pt, body)
  }
  // Render the cv event + a new line
  block(result, breakable: false)
}
