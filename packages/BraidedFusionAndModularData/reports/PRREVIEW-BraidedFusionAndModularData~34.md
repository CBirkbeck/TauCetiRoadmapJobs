# Review of BraidedFusionAndModularData (pull request #6418 at 8f5d515)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in the folder since `bbe3114`; this round reads the pull request's title and description against the head. The previous small correction is repaired: the description now orders this pull request before all three that conflict with it in this folder. No finding; two small corrections to the description (its list of this folder's additions is incomplete, and it calls the [GN] numbers "published" where the README cites the arXiv text), none blocking. Nothing for a human beyond the facts listed at the end.

## C01 — The description's list of this folder's additions omits §0.3, §§4.1–4.3 and three declarations

A reader who takes the first paragraph as the account of this folder's change will think Layer 4 begins at §4.4. The sentence is "Its additions are §§4.4–4.7 and `cyclotomic_character_values`, consuming BasedRingsAndFusionGradings and the FuchsianOrbifolds Layer 2 comparison." Against main the folder adds a new layer, Layer 4 (§§4.1–4.7), and §0.3, and `Suggested.lean` gains `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` and `cyclotomic_character_values`; it also rewrites §3.2 (same subject, same id). A later paragraph does mention "the finite-order, centralizer and normalized-trace extensions" in words, without section numbers. BasedRingsAndFusionGradings is the one new supplier; FuchsianOrbifolds Layer 2 is already a supplier on main.

The sentence would be right as: "Against main it adds §0.3 and a new Layer 4 (§§4.1–4.7), rewrites §3.2 under its id, and adds `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` and `cyclotomic_character_values`; the new supplier is BasedRingsAndFusionGradings (§§1.2, 3.1–3.2, 3.4, 4.1–4.2)."

## C02 — "published [GN] theorem numbers" describes numbers the README takes from the arXiv text

The description says the folder "now gives published [GN] theorem numbers for §§4.4–4.6". At this head the README's reference entry for [GN] is "arXiv:math/0610726v2, §§4, 6.1–6.2", with no journal, and §§4.4–4.6 cite its lemmas and theorems in that numbering. Either say "arXiv v2 theorem numbers" in the description, or give the README entry the journal reference with a note that the numbering follows arXiv v2, as the entry for the same paper in BasedRingsAndFusionGradings does at this head.

## Previous findings

The previous report had no finding; its small correction is accounted for here.

- C01 — repaired: the description now reads "This PR should merge before #6762, #6773 and #6845; those three branches should then rebase their BraidedFusionAndModularData changes on this one."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `projectivelyCentralize_or_sMatrix_eq_zero` (§4.2; the description's "coprime integral dimensions give projective centralization or a zero S-entry") | `Z(Rep S₃)`, dims 1,1,2,2,2,2,3,3; symmetric `Rep(S₃)`; toric code | `Z(Rep S₃)`: pairs (2,3) have `S = 0` (zero branch); pairs (1,2), (1,3) have `S = ±2, ±3`, double braiding scalar `±1`. `Rep(S₃)`: `S = d_i d_j`, scalar 1. Toric code: `S = ±1`, scalar `±1` | holds; both branches occur, as the description and docstring say | none |
| `cyclotomic_character_values` (§4.7; cited by the description) | Fibonacci; `Rep(S₃)` | Fibonacci: values `φ, 1−φ ∈ ℤ[ζ₅]`; `Rep(S₃)`: values in `ℤ`, `ξ = 1` | holds; Lean gives `0 < n`, `ξⁿ = 1`, traces in `ℤ[ξ]` | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `bbe3114`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | BasedRingsAndFusionGradings §§4.1–4.2 | yes, at this head | yes | supplier's change since `bbe3114` touches its summary and references only |
| §§0.2, 4.2 | FiniteTensorAndExactModuleCategories §§0.4, 0.5 | yes, at this head | yes | supplier's change since `bbe3114` is names and a locator, no statement |

- Folder diff since `bbe3114`: empty; no statement, heading or Lean line changed.
- Files changed outside the folder since `bbe3114`: READMEs of BasedRingsAndFusionGradings, FiniteTensorAndExactModuleCategories, FusionArithmeticAndLifting, each with its own review; read where this roadmap cites them (2 rows above).
- Pull request text: every sentence about this folder read against the head and the change against main (9 headings added, one of them a new layer, 0 removed; 4 declarations added, 0 removed); two small corrections above; the integration order names all three conflicting pull requests.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings, nothing else.
- No file changes outside the ten folders of the pull request.
- Source locators: none in changed text; the seeded sample falls in no changed passage.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BasedRingsAndFusionGradings, ModularCategoryCongruenceAndGalois; the existence form of S-matrix cyclotomicity (some `ξ`, no level) is owned here in §4.7, the level form by ModularCategoryCongruenceAndGalois Layer 3, and §4.7 says so.

Source independence: changed passages only: 0 passages changed, none to compare; largest share EGNO, about 29 of 48 locators; the diff adds no layer, so the arrangement was not compared again.

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer results of Drinfeld–Gelaki–Nikshych–Ostrik (2010), the nilpotent modular results of Gelaki–Nikshych, and the cyclotomicity of characters of fusion Grothendieck rings (EGNO Theorem 9.3.11), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), venue read from the book's title pages; Drinfeld–Gelaki–Nikshych–Ostrik and Gelaki–Nikshych read as arXiv texts, their journals not verified; no cited work is by the pull request's author.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read.
- The original articles EGNO's notes credit for Theorems 8.14.7 and 9.3.11 were not read.
- The description's validation claims (counts of controls, 35 edges, finite-field cases) concern runs that were not repeated here.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** About 29 of the README's 48 source locators are to one textbook (EGNO 2015), read from an author's page; §§4.4–4.6 rest on Gelaki–Nikshych, cited as arXiv:math/0610726v2 by its theorem numbers; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean or Lake was run locally.
