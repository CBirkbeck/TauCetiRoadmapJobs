# Review of HanfNumbers (pull request #10120 at 0ffdcfa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `c076895`. The change replaces one bullet of the README's "Out of scope" list, which left four results to "a separate roadmap", by three bullets naming GlimmEffros, HigherRecursionTheory §§8.1–8.4 and InvariantDescriptiveSetTheory §1.5; each named roadmap is on `main` and each cited section was opened and states the result the bullet assigns to it. No statement, target, `*Needs:*` line, layer or Lean declaration changes. Accepted: no findings, no small corrections, one format note; one licence point stands for the human reviewers as in the earlier review.

## N01 — The Glimm–Effros bullet names no section, unlike its two neighbours

In "Out of scope" (line 1154) the bullet for GlimmEffros cites the roadmap as a whole, while the next two cite `§§8.1–8.4` and `§1.5`, and the pull request's description gives `GlimmEffros §§4.1, 5.1` for the same result. Both sections exist and state the dichotomy (4.1 the embedding form, 5.1 the reducibility form), so the bullet would be uniform with `§§4.1 and 5.1` added; the whole-roadmap pointer is also true.

## Previous findings

The previous review (of an earlier head, under another pull request) had no finding, small correction or format note open; nothing to repair.

## Supplier citations of the changed passage

The changed passage is a list of deferrals, not a `*Needs:*` line; its three citations were resolved all the same, against the cited roadmaps as they are on `main` (their READMEs in this pull request's tree are identical to `main`'s).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Out of scope | GlimmEffros (whole roadmap) | yes; 4.1 `glimm_effros`, 5.1 reducibility form | yes | Borel `E` on Polish `X`: smooth iff no continuous injective embedding of `E₀`; the Harrington–Kechris–Louveau theorem, as the bullet says |
| Out of scope | HigherRecursionTheory §§8.1–8.4 | yes; 8.1 topology and strong Choquet game, 8.2 hyperlow reals, 8.3 Baire property of analytic sets, 8.4 Silver for coanalytic relations | yes | 8.4: coanalytic `E` on Polish `Ω` has countably many classes or a Cantor antichain |
| Out of scope | InvariantDescriptiveSetTheory §1.5 | yes; `burgess`, `burgess_trichotomy` | yes | analytic `E` on Polish: `#(Quotient E) ≤ ℵ₁` or a Cantor antichain |

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
| --- | --- | --- | --- |
| Bullet: GlimmEffros owns the general Glimm–Effros dichotomy (its 4.1) | `E` = equality on Cantor space; `E = E₀` | equality: smooth, and an injective `f` with `x E₀ y ↔ f x = f y` forces `E₀` = equality, false on two sequences differing once; `E₀`: identity embeds, not smooth | Both sides of the cited iff agree; pointer true; none |
| Bullet: HigherRecursionTheory §§8.1–8.4 owns Gandy–Harrington and coanalytic Silver | `E` = equality on `2^ℕ`; `E = ⊤` | equality: `𝔠` classes, identity is a Cantor antichain; `⊤`: one class, countable | 8.4's disjunction holds in each; hypothesis there is coanalytic, as the bullet says; none |
| Bullet: InvariantDescriptiveSetTheory §1.5 owns Burgess for analytic relations | equality; `⊤`; empty space; `E₀` | equality: antichain; `⊤`: 1 ≤ ℵ₁; empty: 0 ≤ ℵ₁; `E₀`: `𝔠` classes with an antichain | Dichotomy holds in each; hypothesis there is analytic graph, as the bullet says; none |
| List opener "The following belong to separate roadmaps" against the three new bullets | each named folder on `main` | GlimmEffros, HigherRecursionTheory, InvariantDescriptiveSetTheory all present on `main`, none a supplier of this roadmap (no `*Needs:*` line names them) | True; none |

- Source locators checked against the text: 0; the diff adds or changes no locator and no target of the seeded sample lies in or depends on the changed bullets.
- Cross-roadmap citations resolved: 3 of 3 (table above), on `main`; no id cited by this README is dropped by an open pull request, and this pull request drops no id.
- Record against the merge base: 6 layers before and after, no heading, item or Lean declaration removed, retitled or added; no unit's fingerprint changes.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c07689552e85 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/HanfNumbers/Suggested.lean` rerun: 24 `declaration uses sorry` warnings and nothing else; no `set_option`; file unchanged by the pull request (47 declarations). Automatic checks at this head: all passed.
- Pull request text: title and description agree with the head for this folder ("Only the scope sections change; no target, dependency or Lean file is touched": the folder's diff is the nine README lines); the other four changed folders are the pull request's own roadmaps, and nothing else changes.
- `metadata.toml`: `topic = "math.LO"`, `core = true`; unchanged.
- Filed text: none found.

Overlap check: read InfinitaryModelExistence, InfinitaryLogic and CountableStructureSpaces (scope sections), and GlimmEffros, HigherRecursionTheory and InvariantDescriptiveSetTheory at the cited sections; nothing shared: the change adds no object, and the four results it mentions are owned by the three roadmaps it now names. Another open pull request also touches this folder and merges cleanly with this one.

Source independence: changed passages only; 3 passages compared (the three new bullets), which cite no source and were set beside the cited roadmaps' sections instead, none shared; largest share MarkerNotes2013, 25 of 28 locators as counted in the earlier review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headlines are Morley's computation of the Hanf number of Lω₁ω as ℶ_ω₁ (Morley 1965; Hanf 1964), stated as Theorem 1.6.2 of Keisler–Knight 2004, with the small-model and complete-sentence results of Marker's lectures (2013 notes, 2016 book), over Ehrenfeucht–Mostowski 1956 and Erdős–Rado 1956; rests on the README's references and the two texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Keisler–Knight, Bulletin of Symbolic Logic 10 (2004), Theorem 1.6.2 (read in the authors' preprint; journal taken from the DOI); Marker, Lecture Notes in Logic 46, Cambridge University Press 2016 (not opened; the 2013 notes read); Hanf, Fundamenta Mathematicae 53 (1964).

## Not verifiable

- Marker's 2016 book, Keisler 1971, Morley 1965, Hanf 1964, Erdős–Rado 1956 and Kanamori: not opened; untouched text cites them without theorem locators, and the 2013 notes' numbering was not compared with the book's.
- The other open pull request that changes this folder was not read beyond the fact that the two heads merge cleanly.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section (untouched by this change) says the Lean is ported from `cameronfreer/infinitary-logic`, Apache-2.0, a repository of the pull request's author; attribution is yours to assess.
