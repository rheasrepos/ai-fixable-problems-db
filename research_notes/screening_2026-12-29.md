# Screening review, 2026-12-29 (drafted by Claude, for Rhea to check)

`screening_2026-12-29.csv` lists every row in `interventions.csv` ("Who's working on it", 119), `tools.csv` (60) and
`datasets.csv` (87) against Rhea's three screening criteria. It does not change any data file.

## Criteria (Rhea's)
- **c1, not a wrapper:** the effort does not just wrap Claude, GPT or another frontier model; if it uses AI, it uses it
  on purpose, for a problem suited to AI (e.g. making sense of large amounts of data). `n/a` when the effort uses no AI.
- **c2, impact and mission:** proof of impact (independent evaluation, peer-reviewed results, audited outcomes) and a clear
  mission, ideally with an AI disclosure statement.
- **c3, research-backed, not VC-driven:** academic, nonprofit, public, cooperative or open-source, with published methods;
  not mainly driven by venture investors.

## Values
- A finding, with its source in `src`.
- **undisclosed:** checked, and the organization does not publish it.
- **unchecked:** nobody has looked yet.
- Verdicts: pass / concern / fail / unchecked / n/a.

## Basis (column `basis`, following this folder's labels)
- **snippet only (web search results, 2026-12-29):** 10 rows, read from search-result snippets, not fetched pages.
  Confirm against each source before relying on them.
- **database fields only:** 256 rows. Verdicts come from what the database already records (`org_type`, `evidence`,
  `use_status`, `verification`, `license`). `org_type` and `uses_ai` were partly drafted by Claude (see SCHEMA), so a
  "pass (per database)" is only as good as those fields.

## What the checked rows show
- **Fail on c3 (venture-backed):** Troomi, Ollama, Goodfire (already marked "listed for contrast"), Afresh; Winnow is
  venture-backed but purpose-built (overall: concern).
- **Pass:** Decode Research (SAELens/Neuronpedia), FLORES+ / Open Language Data Initiative, PUDL (Catalyst Cooperative).
- **Pass with caveat:** ReThink (impact rests on the founder's own studies).
- **Unchecked:** Agapi.kids (AI method not found).
- Data fixes made 2026-12-29: PUDL note now says it is grant-funded, not venture-backed; FLORES+ `uses_ai` set to "no"; Ollama's energy claim marked as not measured.

## Not yet screened
111 "who's working on it" rows, 59 tools and all 87 datasets are still `unchecked` on at least one criterion. Next
in line: Google entries (Flood Hub, Open Buildings, Gemma Scope 2) and the other company-run tools (Shelf Engine/Crisp).
