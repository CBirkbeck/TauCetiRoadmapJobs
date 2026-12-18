# Review of BraidedFusionAndModularData (pull request #6418 at 831061e)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in the folder since `8f5d515`; this round reads the pull request's title and description against the head. The new closing section of the description is accurate for this folder: PivotalSpherical §6.8 now states the braided spherical cover with its ribbon twist, which §4.1 here consumes. No finding; the two small corrections of the previous review to the description's first paragraph are not repaired and are written again, none blocking. Nothing for a human beyond the facts listed at the end.

## C01 — The description's list of this folder's additions omits §0.3, §§4.1–4.3 and three declarations

A reader who takes the first paragraph as the account of this folder's change will think Layer 4 begins at §4.4. The sentence still reads "Its additions are §§4.4–4.7 and `cyclotomic_character_values`, consuming BasedRingsAndFusionGradings and the FuchsianOrbifolds Layer 2 comparison." Against main the folder adds a new layer, Layer 4 (§§4.1–4.7), and §0.3, and `Suggested.lean` gains `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` and `cyclotomic_character_values`; it also rewrites §3.2 under its id. BasedRingsAndFusionGradings is the one new supplier; FuchsianOrbifolds Layer 2 is already a supplier on main.

The sentence would be right as: "Against main it adds §0.3 and a new Layer 4 (§§4.1–4.7), rewrites §3.2 under its id, and adds `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` and `cyclotomic_character_values`; the new supplier is BasedRingsAndFusionGradings (§§1.2, 3.1–3.2, 3.4, 4.1–4.2)."

## C02 — "published [GN] theorem numbers" describes numbers the README takes from the arXiv text

The description says the folder "now gives published [GN] theorem numbers for §§4.4–4.6". At this head the README's reference entry for [GN] is still "arXiv:math/0610726v2, §§4, 6.1–6.2", with no journal, and §§4.4–4.6 cite its lemmas and theorems in that numbering. Either say "arXiv v2 theorem numbers" in the description, or give the README entry the journal reference with a note that the numbering follows arXiv v2, as the entry for the same paper in BasedRingsAndFusionGradings does.

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — not repaired: "Its additions are §§4.4–4.7 and `cyclotomic_character_values`, consuming BasedRingsAndFusionGradings and the FuchsianOrbifolds Layer 2 comparison." Written again as C01.
- C02 — not repaired: the description still says "published [GN] theorem numbers"; the README entry is "arXiv:math/0610726v2, §§4, 6.1–6.2". Written again as C02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `twist_pow_eq_one` (§4.1; the description's "§4.1 consumes that cover") | trivial category; Fibonacci; Ising; symmetric `sVec` (S singular) | trivial: `N = 1`. Fibonacci: `θ_τ⁸ = θ_τ³`, so `θ_τ⁵ = 1`. Ising: `θ_σ = e^(2πi/16)`, `θ_ψ = −1`, `N = 16`. `sVec`: `θ = 1, −1`, `N = 2`, `det S = 0` | holds; Lean asks `0 < N`, one `N` for all simple classes, no modularity hypothesis | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `8f5d515`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | PivotalSpherical §§2.1, 6.8 | yes, at this head | yes | §6.8 now states the braiding on the pivotalization, the faithful braided forgetful functor, the ribbon twist through its §10.1 and the comparison of double braidings; these are what §4.1 lifts and descends through |
| §3.3 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, at this head | yes | §10.1 heading and subject unchanged |

- Folder diff since `8f5d515`: empty; no statement, heading or Lean line changed.
- Files changed outside the folder since `8f5d515`: the READMEs of FusionArithmeticAndLifting and PivotalSpherical, each with its own review; read where they touch this roadmap. FusionArithmeticAndLifting now cites §§2.1–2.3 and 3.3 here for S-matrix orthogonality and the Gauss-sum product; §3.3 states `τ+ τ- = D ≠ 0` and §2.1 the square identity, so the citation resolves.
- Pull request text: title and every sentence about this folder read against the head and against the change from main (9 headings added, one a new layer, 0 removed; 4 declarations added, 0 removed). The closing section ("Only these two README files changed in this follow-up"; "BraidedFusionAndModularData §4.1 consumes that cover") agrees with the head; the integration order still names all three conflicting pull requests; two small corrections above.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings, nothing else.
- No file changes outside the ten folders of the pull request.
- Source locators: none in changed text; the seeded sample falls in no changed passage.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BasedRingsAndFusionGradings, ModularCategoryCongruenceAndGalois; the existence form of S-matrix cyclotomicity (some `ξ`, no level) is owned here in §4.7, the level form by ModularCategoryCongruenceAndGalois Layer 3, and §4.7 says so; the braided spherical cover is owned by PivotalSpherical §6.8 and cited from §4.1.

Source independence: changed passages only: 0 passages changed, none to compare; largest share EGNO, about 29 of 48 locators; the diff adds no layer, so the arrangement was not compared again.

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer results of Drinfeld–Gelaki–Nikshych–Ostrik (2010), the nilpotent modular results of Gelaki–Nikshych, and the cyclotomicity of characters of fusion Grothendieck rings (EGNO Theorem 9.3.11), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), venue read from the book's title pages; Drinfeld–Gelaki–Nikshych–Ostrik and Gelaki–Nikshych read as arXiv texts, their journals not verified; no cited work is by the pull request's author.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read.
- The original articles EGNO's notes credit for Theorems 8.14.7 and 9.3.11 were not read.
- The description's validation claims (counts of controls, edge counts, finite-field cases, "zero new section findings") concern runs that were not repeated here.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** About 29 of the README's 48 source locators are to one textbook (EGNO 2015), read from an author's page; §§4.4–4.6 rest on Gelaki–Nikshych, cited as arXiv:math/0610726v2 by its theorem numbers; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean or Lake was run locally.
