#import "lib/data.typ"
#import "lib/components.typ"
#set page(paper: "us-letter", margin: (top: 0.5in, bottom: 0.5in, left: 0.5in, right: 0.5in))
#set text(font: "Comic Neue")
#set line(stroke: (cap: "round"))

#show heading: header => {
  if header.level == 1 {
    upper(header)
    v(0.25em, weak: true)
    line(
      length: 100%,
      stroke: (
        paint: color.black,
        thickness: 2pt,
      ),
    )
  } else if header.level == 2 {
    text(size: 1em, weight: "bold", header.body)
  } else if header.level == 3 {
    header.body + ": "
  } else {
    header
  }
}

#let about-me-data = (
  components.icon-text(
    "envelope",
    link(
      "mailto:" + data.about-me.email,
    ),
  ),
  components.icon-text(
    "phone",
    link("tel:" + data.about-me.phone),
  ),
  components.icon-text(
    "linkedin",
    link(
      "https://linkedin.com/in/" + data.about-me.linktree,
      "linkedin.com/in/" + data.about-me.linkedin,
    ),
  ),
  components.icon-text(
    "linktree",
    link(
      "https://linktr.ee/" + data.about-me.linktree,
      "linktr.ee/" + data.about-me.linkedin,
    ),
  ),
)

#text(size: 24pt, weight: "bold", font: "Comic Relief", data.about-me.name)\
#v(0.25em)
// Render the about-me section
#about-me-data.join({
  h(0.25em)
  sym.dot
  h(0.25em)
})

= Education

#let fmt-gpa(value) = {
  let parts = str(calc.round(value, digits: 2)).split(".")
  if parts.len() == 1 { parts.push("") }
  let missing = calc.max(2 - parts.at(1).len(), 0)
  parts.at(0) + "." + parts.at(1) + "0" * missing
}

#block(
  data
    .educations
    .map(education => {
      let body = if "courses" in education and education.courses.len() > 0 [
        === Relavant Coursework
        #education.courses.map(course => course.title).join(", ")
      ] else []

      components.cv-event(
        education.pursuing,
        subtitle: [GPA: #fmt-gpa(education.gpa.value)/#fmt-gpa(education.gpa.of)],
        date: education.date,
        location: education.location,
        body,
      )
    })
    .join(line(length: 100%, stroke: (
      dash: "loosely-dashed",
      paint: luma(67%),
    ))),
)

= Professional Experiences
#(
  data
    .professional-experiences
    .map(experience => {
      components.cv-event(
        experience.title,
        subtitle: experience.company,
        date: experience.date,
        location: experience.location,
        experience.description,
      )
    })
    .join(line(length: 100%, stroke: (
      dash: "loosely-dashed",
      paint: luma(67%),
    )))
)

= Projects
#(
  data
    .projects
    .map(project => {
      components.cv-event(
        project.title,
        subtitle: project.subtitle,
        date: project.date,
        location: project.location,
        project.description,
      )
    })
    .join(line(length: 100%, stroke: (
      dash: "loosely-dashed",
      paint: luma(67%),
    )))
)

= Skills

#let list-skills(tag) = {
  data.skills.filter(skill => tag in skill.tags).map(skill => skill.title).join(", ")
}

=== Languages
#list-skills("language")

=== Tools
#list-skills("tool")

=== Frameworks
#list-skills("framework")
