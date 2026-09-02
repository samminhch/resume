#import "@preview/valkyrie:0.2.2"
#import "schemas.typ" as schema
/// Personal contact information and social media handles.
///
/// A dictionary with the following keys:
/// - `name`: Full name.
/// - `email`: Primary email address.
/// - `phone`: Phone number, compatible with the TEL URL standard
///   (RFC 3966), e.g. `+1-555-000-0000`.
/// - `codeberg`: Codeberg username.
/// - `github`: GitHub username.
/// - `linkedin`: LinkedIn username.
/// - `linktree`: Linktree username.
#let about-me = (
  name: "Minh Duc Nguyen",
  email: "mini.d.nguyen@gmail.com",
  phone: "+1-469-558-1794",
  codeberg: "samminhch",
  github: "samminhch",
  linkedin: "samminhch",
  linktree: "samminhch",
)

/// List of technical skills with category tags.
///
/// Each element is a dictionary with:
/// - `title`: The skill name.
/// - `tags`: An array of category tags used for filtering
///   (e.g., `("IT", "Frontend")`, `("CE", "DevOps")`).
///   Known tags: `IT` (Information Technology), `CE` (Computer Engineering),
///   `EE` (Electrical Engineering), `Frontend`, `Backend`, `DevOps`, `Docs`,
///   `Web`.
#let skills = (
  (title: "AngularJS", tags: ("framework", "IT")),
  (title: "ServiceNow", tags: ("tool", "IT")),
  (title: "Blazor", tags: ("framework", "IT")),
  (title: "HTML/CSS", tags: ("language", "IT")),
  (title: "TypeScript", tags: ("language", "IT")),
  (title: "Playwright", tags: ("tool", "IT")),
  (title: "Teamcenter Active Workspace", tags: ("framework", "IT")),
  (title: "Excel", tags: ("tool", "IT", "CE")),
  (title: "LaTeX", tags: ("language",)),
  (title: "Typst", tags: ("language",)),
  (title: "C/C++", tags: ("language",)),
  (title: "Java", tags: ("language",)),
  (title: "Python", tags: ("language",)),
  (title: "Arduino", tags: ("framework",)),
  (title: "PlatformIO", tags: ("framework",)),
  (title: "NixOS", tags: ("tool",)),
  (title: "Azure DevOps", tags: ("tool",)),
  (title: "GitHub", tags: ("tool",)),
)

/// Educational history, ordered from most recent to earliest.
///
/// Each element is a dictionary with:
/// - `location`: Institution name.
/// - `pursuing`: Degree or program being pursued.
/// - `gpa`: A dictionary with `value` (earned GPA) and `of` (maximum GPA).
/// - `date`: A dictionary with `start` and `end` datetimes.
/// - `courses` _(optional)_: An array of relevant coursework, where each
///   element has a `title` and `tags` array for categorization.
#let educations = (
  (
    location: "University of Texas at Dallas",
    pursuing: "M.S. Computer Engineering",
    gpa: (value: 3.72, of: 4.0),
    date: (
      start: datetime(day: 5, month: 1, year: 2026),
      end: datetime(day: 9, month: 5, year: 2028),
    ),
    courses: (
      (title: "VLSI Design", tags: ("CE", "EE")),
      (title: "Computer Architecture", tags: ("CE", "EE", "IT")),
      (title: "Embedded Systems", tags: ("CE", "EE", "IT")),
    ),
  ),
  (
    location: "University of Texas at Dallas",
    pursuing: "B.S. Computer Engineering",
    gpa: (value: 3.72, of: 4.0),
    date: (
      start: datetime(day: 19, month: 8, year: 2023),
      end: datetime(day: 9, month: 5, year: 2027),
    ),
    courses: (
      (title: "Datastructures and Algorithms", tags: ("CE", "Web", "IT")),
      (title: "Software Engineering", tags: ("CE", "Web", "IT")),
      (title: "Electrical Network Analysis", tags: ("CE", "EE")),
      (title: "Computer Architecture", tags: ("CE", "EE", "IT")),
      (title: "Embedded Systems", tags: ("CE", "EE", "IT")),
      (title: "Digital Signal Processing", tags: ("CE", "EE")),
    ),
  ),
  // (
  //   location: "University of Texas at Arlington",
  //   pursuing: "Dual Credit",
  //   gpa: (value: 4.0, of: 4.0),
  //   date: (
  //     start: datetime(day: 20, month: 8, year: 2021),
  //     end: datetime(day: 20, month: 5, year: 2023),
  //   ),
  // ),
)

/// Professional work experience, ordered from most recent to earliest.
///
/// Each element is a dictionary with:
/// - `tags`: Category tags for filtering (see @skills).
/// - `title`: Job title.
/// - `company`: Employer name.
/// - `location`: Work location.
/// - `date`: A dictionary with `start` and `end` datetimes.
/// - `description`: Typst content (typically a bullet list of
///   accomplishments and responsibilities).
#let professional-experiences = (
  (
    tags: ("CE", "IT"),
    title: "IT PLM Intern",
    company: "E-Z-GO",
    location: "Augusta, Georgia",
    date: (
      start: datetime(day: 1, month: 6, year: 2026),
      end: datetime(day: 7, month: 8, year: 2026),
    ),
    description: [
      - Built end-to-end test automation framework for *Teamcenter Active
        Workspace* using *Playwright (TypeScript)*, cutting migration and
        customization regression testing from multiple days of manual work to
        under 10 minutes running automated in the background.
      - Integrated automated runs into *Azure DevOps* during pre-merge, main-
        branch regressions, and post-deployment smoke tests, to catch breaking
        changes before merge and flagging deployment failures automatically.
      - Replaced fragmented Excel-based test tracking with *Azure Test Plans*
        linked to CI, creating a queryable source of truth for run history and
        application stability analysis.
      - Authored wiki to enable teammates to extend test coverage and
        maintenance after handoff with minimal ramp-off
      - Created and successfully deployed a custom *Teamcenter Active Workspace*
        button through the team's *ServiceNow* change-request workflow,
        delivering a frontend customization while adhering to establish
        change-management processes.
    ],
  ),
  (
    tags: ("CE", "IT"),
    title: "IT PLM Intern",
    company: "Bell Textron, Inc.",
    location: "Fort Worth, Texas",
    date: (
      start: datetime(day: 2, month: 6, year: 2025),
      end: datetime(day: 8, month: 8, year: 2025),
    ),
    description: [
      - Revamped the company's buggy *C\# WinForms* PLM installer application,
        fixing broken disk-space and install validation checks, as well as
        rebuilding a more user-friendly UI, to allow engineers to easily and
        reliably verify, install, and modify PLM software.
      - Gathered requirements across stakeholder meetings to build a
        *ServiceNow* dashboard consolidating their tickets, eliminating
        reported manual data requests to management and giving self-serve
        visibility to ticket trends.
      - Wrote a *PowerShell* script to automate Dassault Systèmes license
        management to automatically check usage and emails idle users to
        release their unused sessions, freeing them for other Bell employees
        and removing manual monitoring.
    ],
  ),
  (
    tags: ("CE", "IT"),
    title: "Software Developer Intern",
    company: "Bell Textron Inc.",
    location: "Fort Worth, Texas",
    date: (
      start: datetime(day: 3, month: 6, year: 2024),
      end: datetime(day: 9, month: 8, year: 2024),
    ),
    description: [
      - Fixed UI and backend bugs alongside intern teammate for an in-house AI
        chat application released to employees in an MVP state.
      - Developed *Blazor* front-end features that are used daily by employees,
        such as adding a *Markdown* rendering pipeline to improve the usability
        of the live application.
      - Built conversational history support end-to-end with intern teammate, a
        *Blazor* front-end with a *C\# ASP.NET Core* backend interfacing with
        *CosmosDB*, enabling users to persist and revisit past conversations.
    ],
  ),
  (
    tags: ("CE", "IT"),
    title: "Software Developer Intern",
    company: "Bell Textron Inc.",
    location: "Fort Worth, Texas",
    date: (
      start: datetime(day: 1, month: 9, year: 2022),
      end: datetime(day: 1, month: 5, year: 2023),
    ),
    description: [
      - Contributed to the full-stack modernization of a legacy PHP web
        application, migrating the frontend to *AngularJS* and the backend to
        *ASP.NET Core Web API* with a *SQL* server database.
      - Assisted in rewriting the frontend using *AngularJS*, *HTML*, *CSS*,
        and *TypeScript*, which involved fetching and displaying backend data,
        and implemented form submission and validation logic.
      - Overhauled backend by creating *ASP.NET Core Web API* endpoints and
        designed SQL server database tables to facilitate new application
        functionalities.
    ],
  ),
)

/// Personal projects, ordered from most recent to earliest.
///
/// Each element is a dictionary with:
/// - `tags`: Category tags for filtering (see @skills).
/// - `title`: Project name.
/// - `subtitle`: Brief project category or description.
/// - `location`: Where the project was done.
/// - `date`: A dictionary with `start` and optionally `end` datetimes.
/// - `description`: Typst content describing the project.
#let projects = (
  (
    tags: ("CE", "IT"),
    title: "NixOS Configuration",
    subtitle: "System Design",
    location: "Home",
    date: (start: datetime(day: 1, month: 8, year: 2025)),
    description: [
      Designing and maintaining a *flake-based* NixOS configuration with
      modular *NixOS* and *Home Manager* modules, custom overlays, and
      secrets management, enabling fully reproducible system
      builds across hardware.
    ],
  ),
)


#let about-me = valkyrie.parse(about-me, schema.about-me-schema)
#let skills = valkyrie.parse(skills, schema.skills-schema)
#let educations = valkyrie.parse(educations, schema.educations-schema)
#let professional-experiences = valkyrie.parse(
  professional-experiences,
  schema.professional-experiences-schema,
)
#let projects = valkyrie.parse(projects, schema.projects-schema)

