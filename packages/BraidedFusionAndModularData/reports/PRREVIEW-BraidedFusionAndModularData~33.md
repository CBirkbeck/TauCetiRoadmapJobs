# Review of BraidedFusionAndModularData (pull request #6418 at bbe3114)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `3d87a8c`, all in §4.7 of the README. Both remarks of the previous review are repaired: §4.7 now says that EGNO Theorem 8.14.7 is stated over `ℂ` and that the proof over `k` is a target, and its *Needs:* line lists only the general-field sections the route uses. No finding; one small correction, about the description's merge order against a third pull request, not blocking. Nothing for a human beyond the facts listed at the end.

## C01 — The description gives no order against the pull request that appends to the same place of `Suggested.lean`

A maintainer merging the two cannot tell from the description which is rebased on which. The description says "this PR should merge before #6762 and #6845" and, of the third, only "#6773 remains a consumer of the Vafa and spherical-cover targets". At its head that pull request appends a namespace `TauCetiRoadmap.BraidedFusionAndModularData.Vafa` with a theorem `pow_natAbs_det_eq_one`, whose docstring cites README §4.1, after the last line of `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` as it is on main; this pull request appends `GeneralField.modular_relation_ST` after the same line, so the two heads conflict there. Since §4.1 exists only in this pull request, the order is forced; the sentence would be right as "this PR should merge before #6762, #6773 and #6845; those three branches should then rebase their BraidedFusionAndModularData changes on this one."

## Previous findings

The previous report had no finding; its small correction and its format note are accounted for here.

- C01 — repaired: §4.7 now reads "*Needs:* §§1.2, 2.3 (first paragraph), 3.3; BasedRingsAndFusionGradings §§4.1–4.2; PivotalSpherical §§6.8, 11.1–11.5; `TauCeti.ClassFieldTheory.kroneckerWeber`."
- N01 — repaired: "[EGNO] Theorem 8.14.7 states this over ℂ; carrying out the same proof over k is a target here."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.7, sentence "EGNO Theorem 8.14.7 states this over ℂ" | the text before the theorem (EGNO line 11358) | the source introduces the S-matrix discussion for a modular category over `k = ℂ`; the theorem writes `ξ∈k` under that convention | sentence true | none |
| §4.7 S-matrix input over `k`, route through §§1.2, 2.3 (first paragraph), 3.3 | `Z(Vec(C₂))`; `Z(Fib) = Fib ⊠ Fib^rev` | toric code: `S` is `4×4` with entries `±1`, `det = 16 ≠ 0`, `ξ = 1`; Fibonacci centre: entries `1, φ, φ², −1, −φ`, `φ = −ζ₅² − ζ₅³`, in `ℚ(ζ₅)` | every step is stated over `k` in the three sections | none |
| §4.7 *Needs:* line against the route | each input the text of §4.7 names | factorizable centre: §2.3 first paragraph; trivial transparent centre: §1.2 first paragraph; `det S ≠ 0` criterion, exhaustive characters, `D ≠ 0`: §3.3; the S-data and traces come through §3.3's own needs | nothing used is unlisted; nothing over `ℂ` only is listed | none |
| `cyclotomic_character_values` (statement the changed text cites) | Fibonacci; `Rep(S₃)`; `Vec` | Fibonacci: characters `[τ] ↦ φ, 1−φ`, both in `ℤ[ζ₅]`; `Rep(S₃)`: values `1,1,2; 1,−1,0; 1,1,−1` in `ℤ`, `ξ = 1`; `Vec`: `1` | holds; Lean statement gives `ξⁿ = 1`, `n > 0`, traces in `ℤ[ξ]` as the README says | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3d87a8c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | BasedRingsAndFusionGradings §§4.1–4.2 | yes, at this head | yes | positive trace and semisimplicity; formal codegrees |
| §4.7 | PivotalSpherical §§6.8, 11.1–11.5 | yes, at this head | yes | pivotalization; induction, averaging, semisimplicity, dimension of the centre, ribbon centre |
| §4.7 | ModularCategoryCongruenceAndGalois Layer 3 | yes, on main | named as not a supplier | no edge |

- Source locators read at the text: EGNO Theorem 8.14.7 and the paragraph before it (EGNO lines 11357–11364). Of the seeded targets none but §4.7's own source lies in the changed text.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.kroneckerWeber` (`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.lean`), takes a number field abelian over `ℚ`.
- Cross-roadmap citations resolved: 3 rows above; the two supplier folders are unchanged since `3d87a8c`.
- Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings, nothing else. The diff changes no Lean line and no statement.
- Record: the diff removes no heading, layer or item. No file changes outside the ten folders of the pull request; since `3d87a8c` two files of its other folders changed, each with a review of its own.
- Overlaps: no cited id is dropped or defined only by an open revision; three pull requests conflict with this one in this folder, two with a stated order, the third is C01.
- Pull request text: the paragraph on §4.7 agrees with this head; the narrowing of the *Needs:* line drops no supplier.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BasedRingsAndFusionGradings, ModularCategoryCongruenceAndGalois; the existence form of S-matrix cyclotomicity (some `ξ`, no level) is owned here in §4.7, the level form by ModularCategoryCongruenceAndGalois Layer 3, and §4.7 says so.

Source independence: changed passages only: 1 passage compared with 1 source (EGNO), none shared; largest share EGNO, about 29 of 48 locators; the diff adds no layer, so the arrangement was not compared again.

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer results of Drinfeld–Gelaki–Nikshych–Ostrik (2010), the nilpotent modular results of Gelaki–Nikshych, and the cyclotomicity of characters of fusion Grothendieck rings (EGNO Theorem 9.3.11), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), venue read from the book's title pages; Drinfeld–Gelaki–Nikshych–Ostrik and Gelaki–Nikshych read as arXiv texts, their journals not verified; no cited work is by the pull request's author.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read.
- The original articles EGNO's notes credit for Theorems 8.14.7 and 9.3.11 were not read; §4.7 was checked against EGNO only.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** About 29 of the README's 48 source locators are to one textbook (EGNO 2015), read from an author's page; §§4.4–4.6 rest on Gelaki–Nikshych, cited as arXiv:math/0610726v2 by its theorem numbers; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean or Lake was run locally.
