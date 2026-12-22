# Review of LamplighterGroups (pull request #6807 at d5f6969)
**Verdict:** accepted

**Summary.** Accepted: the six changed lines (two sentences of the downstream consumers and the `core` key of `metadata.toml`) are correct and touch no stated result. There is one small correction, to the pull request's description, which still says that AsymptoticDimension is not on `main`; no format note. For a human: the book that carries most of the locators still could not be read legally, and the branch predates two of its suppliers on `main`.

## C01 — The description says AsymptoticDimension is not on `main` yet, and it is

A reader of the description expects three open suppliers, and there are two. The sentence is "This roadmap cites sections of the new roadmaps GrowthOfGroups (branch `growth-of-groups`), HyperbolicGroups (branch `hyperbolic-groups`), AsymptoticDimension (branch `asymptotic-dimension`), which … are not on `main` yet." `TauCetiRoadmap/AsymptoticDimension/README.md` is on `main`, with the cited §4.2 ("Free abelian groups, free groups and infinite dimension", whose third item is the criterion §4.2 of this roadmap uses). The text that would be right: name GrowthOfGroups and HyperbolicGroups as the open suppliers, and move AsymptoticDimension to the next sentence, beside AmenableGroups and CoarseGeometryOfGroupsDictionary. The branch itself predates the arrival of AsymptoticDimension and CoarseGeometryOfGroupsDictionary on `main`; merging `main` into it (it merges cleanly) lets the repository's own check of the `*Needs:*` lines find both.

## Previous findings

- The previous report (of `abb7281`) had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Consumer line for ThompsonGroupF: the wreath product of `ℤ` by `ℤ` (§1.1) has exponential growth by §4.2 | §4.2 as stated; the words `t a^{ε₁} ⋯ t a^{εₙ}` with `a` a generator of the base | §4.2 lists "has exponential growth"; `2ⁿ` distinct elements (lamp `i` holds `εᵢ`) of length ≤ `2n`, rate ≥ `√2 ≈ 1.414` | true; ThompsonGroupF §4.5 on `main` needs LamplighterGroups §4.2 and takes `asdim = ⊤` from AsymptoticDimension §4.2 itself, as the new sentence now says |
| Consumer line for GrowthOfGroups: golden-ratio growth rate, with the pointer to parry92 | against the bound of §4.1 | `(1 + √5)/2 ≈ 1.618 ≥ √2 ≈ 1.414`; parry92 is Trans. Amer. Math. Soc. 331 (1992), 751–759, by Crossref's record | consistent with §4.1; the reference is as the list gives it |
| `core = true` in `metadata.toml` | topic `math.GR`; what the roadmap builds | wreath products, a presentation, word length: group theory, one of the core fields | the key is right and well placed (after the topic) |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `abb7281`.

- Source locators checked against the text: none in the changed passages; the bibliographic data of parry92 (title, journal, volume, pages) checked against Crossref.
- Library declarations opened at the pin: none new; `Group.Generators.wordLength_le_iff` and `Group.isSolvable_of_ker_le_range` are Mathlib's, as in the previous review.
- Cross-roadmap citations resolved: AsymptoticDimension §4.2, CoarseGeometryOfGroupsDictionary §1.4 (finite closed balls, in its Checks), AmenableGroups §§3.5 and 9.5 on `main`; GrowthOfGroups §§1.1, 1.3 and HyperbolicGroups §5.3 at their open heads; ThompsonGroupF §§4.3, 4.5 on `main` cite §§1.1 and 4.2 of this roadmap. The changed passages are in the downstream consumers and carry no `*Needs:*` citation, so there is no citation table.
- Dependency check: `depcheck: 84 roadmaps, 331 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Section check: two lines at this head, `UNRESOLVED: … README.md:220: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name` and `UNRESOLVED: … README.md:263: AsymptoticDimension §4.2: no roadmap has that name`, against the merge base `b6636c4`; both gone on a scratch merge of `main` (`d6212b7`) into the head, which merges cleanly.
- Elaboration: `Suggested.lean` (unchanged) elaborates; "declaration uses `sorry`" on the ten theorems is the only warning.
- The change adds no section, no target and no source (parry92 was in the references), so the scope check is not repeated.
- Filed text: none found.

Overlap check: read ThompsonGroupF, RightAngledArtinGroups, GrowthOfGroups, DehnFunctions, AsymptoticDimension, QuasiIsometries, EndsOfGroups, CoarseGeometryOfGroupsDictionary; nothing shared (ThompsonGroupF on `main` leaves restricted wreath products to this roadmap and cites its §§1.1 and 4.2).

Source independence: changed passages only: 2 passages compared with 1 source's bibliographic record (parry92), none shared; largest share clayMargalit17, 7 of 12 locators; its text and table of contents could not be read; no layer was added, removed or reordered.

Research link: §3.1 and §3.2 are Proposition 3.2 and Theorem 4.3 of Cleary–Taback (2005), which shows that dead-end depth is unbounded in the lamplighter groups; §2.2 is the case `ℤ/2 ≀ ℤ` of Baumslag (1961), Theorem 1. Both from the texts read. The README names Parry (1992) for the growth series.

Scope: mainstream mathematics — geometric group theory. Baumslag, Math. Z. 75 (1961), venue read on the GDZ scan; Cleary–Taback, read as arXiv math/0309344v1 (Q. J. Math. 56 (2005) as the README gives it); Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17 (Office Hour 15): no legal copy; its section, theorem and exercise numbers remain unchecked as locators.
- parry92: the article's text was not read (only its bibliographic record); the README cites it for no stated result.

Automatic checks set aside as false positives: the section check — its two unresolved citations (CoarseGeometryOfGroupsDictionary §1.4 and AsymptoticDimension §4.2) are of roadmaps that reached `main` after this branch was cut; both sections exist on `main` and state what is used, and the two lines disappear when `main` is merged into the head; two names in code font that the README cites as Mathlib declarations (the word length criterion and the solvability-by-extension lemma) were read as claims that this roadmap's Lean file declares them, and both exist in the pinned Mathlib.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 7 of the README's 12 source locators and could not be read legally; wording and arrangement were compared only with clearyTaback05 and baumslag61.
- The pull request is one of ten from the same book by the same author; it now waits for two of them (GrowthOfGroups, HyperbolicGroups); AsymptoticDimension is on `main`.
- The branch predates AsymptoticDimension and CoarseGeometryOfGroupsDictionary on `main`, so the repository's check of the `*Needs:*` lines reports those two citations until `main` is merged into it.
