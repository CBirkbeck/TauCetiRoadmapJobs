# Review of QuadraticFormInvariants (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The one changed line is the *Needs:* line of §7B's cyclic computation. It replaces "milestone 2.8", which the content repository's parser reads as a section §2.8 that does not exist, with "milestone 2 (its inflation theorem)". This repairs the unresolved citation, adds no cycle, and the `editorial` classification of 7B is right. There is no finding. Two small corrections, neither blocking: the description gives the needs of that one item as the needs of all of §7B, and the item's "Hence … if and only if" also uses injectivity of inflation, which comes from milestone 3. Two format notes on untouched text are carried over from the last review of this folder. Nothing is left for a human to decide beyond the usual note on Lam.

## C01 — The description gives the needs of one item of §7B as the needs of the whole section

The description's entry reads "`QuadraticFormInvariants/README.md`: §7B needs milestone 2 and Layer 7A." At this head §7B as a whole also needs Layer 5, RepresentationTheory.SemisimpleAlgebras Layers 4 to 6, ProfiniteCohomology Layers 0, 2, 3 and 4, and ClassFieldTheory Layer 5 (items 1 to 3, lines 1916–2044), and "milestone 2" is a part of §7B itself. The change touches only the *Needs:* line of the cyclic computation (line 2106). Text that would be right: "`QuadraticFormInvariants/README.md`: in §7B, the cyclic computation's *Needs:* line cites milestone 2 (its inflation theorem) in place of 'milestone 2.8', which was read as a §2.8 that does not exist; it still needs Layer 7A."

## C02 — The cyclic computation's "Hence … if and only if" also uses injectivity of inflation, which neither milestone 2 nor Layer 7A states

The description says each repaired section now states what its own text uses. Line 2104 concludes "`(a) ∪ (b) = 0` if and only if `b` is a norm from `L`". The "if" direction needs only item 2.8 and the injectivity of `TauCeti.h2MuToUnits` (Layer 7A). The "only if" direction also needs inflation `H²(Gal(L/K), Lˣ) → H²_cont(G_K, Kˢˣ)` to be injective, and that is not formal. With `μ₂` coefficients, inflation from `Gal(ℚ(√2)/ℚ)` kills the generator: `(2) ∪ (2) = (2) ∪ (−1) = 0`, because `−1 = 1² − 2·1²`.

Milestone 2 states no injectivity of inflation, and the pinned Tau Ceti has no such theorem. Inside this roadmap it follows from milestone 3: `TauCeti.brauerCohomologyEquiv_crossedProductClass` (`Algebra/CrossedProduct/Comparison.lean`) together with item 2.7's `TauCeti.BrauerGroup.cohomologous_of_crossedProductClass_eq` and `TauCeti.TwoCocycle.cohomologyClass_quadratic_eq_zero_iff`. Milestone 3 needs only milestone 2 and ClassFieldTheory Layer 5, so citing it makes no cycle, and the section-level needs of §7B do not change. A line that would do: "*Needs:* milestone 2 (its inflation theorem), and milestone 3 for the converse; Layer 7A."

## N01 — Untouched text: §9E (line 2668) cites only Lam, which cannot be read here, but EKM states the same result

Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, gives the same exact triangle under the same hypotheses (`char ≠ 2`, `s` nonzero with `s(1) = 0`). Adding that locator would let a reader check the statement.

## N02 — Untouched text: §9E's exact sequence can be stated at the pins, and `Suggested.lean` does not state it

It is the one target the README still asks to be proved. The README does not count it among its headline theorems, so whether to state it is the author's choice.

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| S1 | 7B cyclic computation: the class of `b` inflates to `h2MuToUnits((a) ∪ (b))` (the statement the changed line serves) | `K = ℝ`, `a = −1`, `L = ℂ`, `b = −1, 1, 2` | `ℝˣ/N(ℂˣ) = {±1}`; `−1` not a norm, `(−1)∪(−1) ≠ 0` (7C Example); `1, 2` norms, `(−1)∪(1) = (−1)∪(2) = 0` (`2` a square) | consistent both ways |
| S2 | same, dyadic | `ℚ₂`: `(a,b) = (2,5)`, `(5,5)` | `(2,5)₂ = (−1)^{(25−1)/8} = −1`, so `5 ∉ N(ℚ₂(√2)ˣ)`, cup `≠ 0`; `5 = 5² − 5·2²`, cup `= 0` | matches 7C Examples |
| S3 | "only if" of the "Hence" (C02) needs injective inflation | `μ₂` coefficients, `ℚ(√2)/ℚ` | generator of `H²(ℤ/2, ℤ/2)` ↦ `(2)∪(2) = (2)∪(−1) = [(2,−1)] = 0` since `−1 = 1 − 2` | injectivity is a real input, from milestone 3 |
| S4 | Changed *Needs:* line resolves, no cycle | parser on main vs head | main: `§2.8` → unresolved, `Layer 7A` → resolved; head: `Layer 7A` → resolved, "milestone 2" not read as an edge | repaired; milestone 3 → 2 only, 6 → 3, 4, cyclic computation: acyclic |
| S5 | Fingerprint of 7B, recorded `editorial` | base vs head text of 7B | only the *Needs:* line differs; no statement, hypothesis or conclusion changes; id unchanged | `editorial` correct |
| S6 | 7B item 3, `Br(K) ≅ H²(G_K, Kˢˣ)` (EKM Ex. 99.1(3), p. 394) | locator | printed p. 394: `H²(F, F_sep^×) ≅ Br(F)`; 99.1(4), p. 394: `H²(F, μ_m) ≅ Br_m(F)` for `char ∤ m` | locators hold |
| S7 | 7B item 6 / 6E cup compatibility, `ι[(a,b)] = (a) ∪ (b)` (EKM Ex. 99.5, p. 395) | locator, `ℚ₂` `(2,5)` | printed p. 395 states `(a)∪(b) = (a,b)` in `Br₂` for `char ≠ 2`; `(2)∪(5) ≠ 0 ↔ (2,5)₂ = −1` | holds |
| S8 | 7B item 7 / 6E milestone 1 (EKM Fact 98.13(1), p. 390; (3)–(4), p. 391) | locator | (1) bimultiplicativity starts on printed p. 390, (2)– on p. 391 | locators hold |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7B item 1 | RepresentationTheory.SemisimpleAlgebras Layer 6 | yes (Layer 6, the Brauer group and splitting fields) | yes | unchanged line |
| 7B item 2 | RepresentationTheory.SemisimpleAlgebras Layers 4 to 6 | yes (central simple algebras, Skolem–Noether, Brauer group) | yes | unchanged line |
| 7B item 2 | ProfiniteCohomology Layers 0, 2, 3, 4 | yes (discrete modules, explicit complex, comparison isomorphisms, finite-quotient colimit) | yes | unchanged line |
| 7B item 3 | ClassFieldTheory Layer 5 | yes (local coefficients, the Brauer group, the local invariant) | yes | unchanged line |
| 7B cyclic computation (changed) | none: milestone 2 and Layer 7A are this roadmap's own | — | yes for the computation; the converse also uses milestone 3 (C02) | — |

- Downstream use: the cup-norm theorem (headline 3, served through milestone 6 by the cyclic computation), 5 clauses: field `K` with `Invertible 2` → Conventions; `a b : Kˣ` → Mathlib; Kummer classes → Layer 7A `TauCeti.kummerClass`; cup in `H²(G_K, 𝔽₂)` → Layer 7A `trivialF2TopPairing … cup 1 1`; `↔ ∃ x y, b = x² − a y²` → `TauCeti.cup_kummerClass_eq_zero_iff` (`FieldTheory/GaloisCohomology/MuTwo/CupNorm.lean`), proved by way of milestone 6 and Layer 2.
- Source locators checked against the text: 5 (ekm2008 Example 99.1(3) and (4), p. 394, lines 20800–20821; Example 99.5, p. 395, lines 20851–20877; Example 99.7, p. 395, line 20901; Fact 98.13, pp. 390–391, lines 20478–20511; Corollary 34.12, p. 141, line 7657).
- Library declarations opened at the pin (Tau Ceti f98bd9c3): `TwoCocycle.inflateClass_quadratic_eq_h2MuToUnits_cup` (`Algebra/CrossedProduct/CupProduct.lean`), `quadraticNormQuotientEquiv_mk`, `TwoCocycle.cohomologyClass_quadratic_eq_zero_iff` (`Quadratic.lean`), `cyclicNormQuotientEquiv` (`FieldTheory/GaloisCohomology/Cyclic.lean`), `brauerCohomologyEquiv_crossedProductClass` (`Comparison.lean`), `BrauerGroup.cohomologous_of_crossedProductClass_eq` (`Injectivity.lean`), `cup_kummerClass_eq_zero_iff` and the proof route in its module docstring (`CupNorm.lean`). No inflation-injectivity theorem exists at the pin (searched).
- Cross-roadmap citations resolved on main: 4 (table above). Other roadmaps cite "QuadraticFormInvariants Layer 7B" as a whole (SchemeAndStackFoundations at several open heads). No 7B statement changes, so none of them is affected.
- Automatic checks: all passed. Section check: `sections: 0 finding(s) against 3f881611a266`. Dependency check: `depcheck: 80 roadmaps, 293 edges, 0 problem(s)`. No file outside the pull request's own seven folders and its record changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0). The file is unchanged since the merge base.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology (on main and open), OrthogonalSpinGroups; nothing shared. The change adds no object. The other open pull request on this folder, the Tau Ceti pin bump, merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only. The one changed passage is a *Needs:* line and carries no source prose. Compared 5 locators in the affected Layer 7B and 6E against ekm2008; only forced formulas are shared. Largest share: Lam, about 31 of the README's locators, which cannot be read. Contents not compared: no layer is added, removed or reordered.

Research link: Layer 7 is the cup-norm theorem and `Br(K)[2] ≅ H²(G_K, μ₂)` sending `[(a,b)]` to `(a) ∪ (b)` (EKM 2008, Examples 99.1 and 99.5; Serre, *Local Fields* XIV §2). These feed Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2) and Serre's `w₂` of trace forms (Serre 1984, Théorème 1′). Rests on the README and on those texts as read.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources are Kahn, Invent. Math. 78 (1984) and Serre, Comment. Math. Helv. 59 (1984), both venues read from the cached title pages; EKM, AMS Colloquium Publications 56 (2008), venue as the README gives it, since the author's copy prints no series; Lam, AMS GSM 67 (2005). None of the cited authors matches the pull request's author.

## Not verifiable

- Lam (2005), Serre's *Local Fields* (1979) and Gille–Szamuely (2017) are settled as uncertified. The changed line cites none of them.
- The seeded sample: Layer 5 (§§5A–5G), 6C's symbol and classical construction, and 9C lie in text the change neither alters nor affects, and were not re-read. Of 6E's milestones and its cup compatibility, only the EKM locators shared with §7B were checked (S7, S8).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Lam (2005), the source with the largest share of the README's locators (about 31), is settled as uncertified, so wording and arrangement were never compared with it. The change adds no source prose.
