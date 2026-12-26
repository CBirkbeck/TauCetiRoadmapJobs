# Review of QuadraticFormInvariants (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The one changed line is the *Needs:* line of §7B's cyclic computation, which now reads "milestone 2 (its inflation theorem), and milestone 3 for the converse; Layer 7A" in place of "milestone 2.8", a citation that was read as a section §2.8 that does not exist. It was checked against the text of §7B, the pinned Tau Ceti declarations it rests on, the order of the milestones (no cycle), the `editorial` classification of 7B and the description. Both small corrections of the previous review are repaired, and there is no finding. Two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide beyond the usual note on Lam.

## N01 — Untouched text: §9E (line 2668) cites only Lam, which cannot be read here, but EKM states the same result

Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, gives the same exact triangle under the same hypotheses (`char ≠ 2`, `s` nonzero with `s(1) = 0`). Adding that locator would let a reader check the statement.

## N02 — Untouched text: §9E's exact sequence can be stated at the pins, and `Suggested.lean` does not state it

It is the one target the README still asks to be proved. The README does not count it among its headline theorems, so whether to state it is the author's choice.

## Verified sound

Earlier remarks at this head. C01 of the previous review (the description gave one item's needs as those of all of §7B): repaired; the description now reads "in §7B, the cyclic computation cites milestone 2 (its inflation theorem) in place of "milestone 2.8", … and milestone 3 for the converse", which is what the diff does. C02 (the "Hence … if and only if" also uses injectivity of inflation): repaired; line 2106 reads "*Needs:* milestone 2 (its inflation theorem), and milestone 3 for the converse; Layer 7A." N01 and N02 lie in untouched text and are carried over above.

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| S1 | 7B cyclic computation: the class of `b` inflates to `h2MuToUnits((a) ∪ (b))`; `(a) ∪ (b) = 0 ↔ b ∈ N(Lˣ)` | `K = ℝ`, `a = −1`, `b = −1, 1, 2` | `N(ℂˣ) = ℝ_{>0}`: `−1` not a norm, `(−1)∪(−1) ≠ 0` (ℍ division); `1 = 1²+0²`, `2 = 1²+1²` norms, cup `= 0` | both directions consistent |
| S2 | same, dyadic | `ℚ₂`: `(a,b) = (2,5)`, `(5,5)` | `(2,5)₂ = (−1)^{(25−1)/8} = −1`, so `5 ∉ N(ℚ₂(√2)ˣ)`; `5 = 5² − 5·2²`, so `(5)∪(5) = 0` | matches 7C |
| S3 | "if" direction needs only milestone 2 and Layer 7A | route | `b` norm ⇒ `cohomologyClass_quadratic = 0` ⇒ inflated class `0` (item 2.8) ⇒ `h2MuToUnits((a)∪(b)) = 0` ⇒ cup `0` by `h2MuToUnits_injective` | the first half of the line is sufficient for it |
| S4 | "only if" needs milestone 3, as the new line says | `μ₂` coefficients, `ℚ(√2)/ℚ`; route | inflation is not injective formally: generator of `H²(ℤ/2, μ₂)` ↦ `(2)∪(2) = (2)∪(−1) = 0`, as `−1 = 1² − 2·1²`. With `Lˣ`: `brauerCohomologyEquiv_crossedProductClass` + `cohomologous_of_crossedProductClass_eq` + `cohomologyClass_quadratic_eq_zero_iff` give `b` a norm | milestone 3 is the right and needed citation |
| S5 | Order of the milestones after the change | needs lines of 7B | milestone 3 → 2, ClassFieldTheory Layer 5; cyclic computation → 2, 3, 7A; milestone 6 → 3, 4, cyclic computation; milestone 4 → 3 | acyclic; section check 0 findings |
| S6 | Fingerprint of 7B, recorded `editorial` | 7B at the merge base and at the head | only the *Needs:* line differs; statement, hypotheses (`a` a nonsquare, `L = K(√a)`) and conclusion unchanged; id unchanged; milestone 3 is 7B's own | `editorial` correct |
| S7 | 7B item 3, `Br(K) ≅ H²(G_K, Kˢˣ)` (EKM Example 99.1(3), p. 394), cited by milestone 3 | locator | Example 99.1(3): `H²(F, F_sep^×) ≅ Br(F)`; (4): `H²(F, μ_m) ≅ Br_m(F)` when `char F ∤ m`; printed p. 394 | locators hold |
| S8 | 7B item 6, `ι[(a,b)] = (a) ∪ (b)` (EKM Example 99.5, p. 395), the statement the cyclic computation proves | locator; `ℚ₂`, `(2,5)` | Example 99.5 states `(a)∪(b) = (a,b)` in `Br₂(F)` for `char F ≠ 2`, printed p. 395; `(2)∪(5) ≠ 0 ↔ (2,5)₂ = −1` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7B | SemisimpleAlgebras Layers 4 to 6 (cited as TauCetiRoadmap.RepresentationTheory.SemisimpleAlgebras) | yes, on main: Layer 4 (central simple algebras and their tensor products), Layer 5 (Skolem–Noether and the centralizer theorem), Layer 6 (the Brauer group and splitting fields, with §6.2 on base change and splitting fields) | yes | cited by items 1 and 2 of 7B, which the change does not touch; the changed needs line of the cyclic computation cites no other roadmap (milestone 2, milestone 3 and Layer 7A are this roadmap's own) |
| 7B | ProfiniteCohomology Layers 0, 2, 3 and 4 | yes, on main: Layer 0 (discrete modules and continuous sections), Layer 2 (the explicit low-degree complex), Layer 3 (the comparison isomorphisms), Layer 4 (the finite-quotient colimit description) | yes | cited by item 2 of 7B for the explicit complex and the finite-quotient description; untouched by the change |
| 7B | ClassFieldTheory Layer 5 | yes, on main: Layer 5 (local coefficients, the Brauer group, the local invariant, and duality), which defines `Br F = H²(G_F, (Fˢ)ˣ)` | yes | cited by item 3 of 7B for the carrier `Br K` of the transport; untouched by the change |

- Downstream use: the cup-norm theorem (headline, served through milestone 6 by the cyclic computation), 5 clauses: field `K` with `Invertible 2` → Conventions; `a b : Kˣ` → Mathlib; Kummer classes → Layer 7A `TauCeti.kummerClass`; cup in `H²(G_K, μ₂)` → Layer 7A; `↔ ∃ x y, b = x² − a y²` → `TauCeti.cup_kummerClass_eq_zero_iff`, by milestone 6 and Layer 2.
- Source locators checked against the text: 3 (ekm2008 Example 99.1(3) and (4), lines 20800–20821; Example 99.5, lines 20851–20877; Corollary 34.12, line 7657).
- Library declarations opened at the pin (Tau Ceti f98bd9c3): `TwoCocycle.inflateClass_quadratic_eq_h2MuToUnits_cup` (`Algebra/CrossedProduct/CupProduct.lean`), `cohomologyClass_quadratic_eq_zero_iff`, `quadraticNormQuotientEquiv_mk` (`Quadratic.lean`), `brauerCohomologyEquiv_crossedProductClass` (`Comparison.lean`), `BrauerGroup.cohomologous_of_crossedProductClass_eq` (`Injectivity.lean`), `h2MuToUnits_injective` (`FieldTheory/GaloisCohomology/MuTwo/BrauerTorsion.lean`), `cyclicNormQuotientEquiv` (`Cyclic.lean`), `cup_kummerClass_eq_zero_iff` (`MuTwo/CupNorm.lean`).
- Cross-roadmap citations resolved: none on the changed line; the 3 citations of the unchanged needs lines of 7B (RepresentationTheory.SemisimpleAlgebras Layers 4 to 6, ProfiniteCohomology Layers 0, 2, 3 and 4, ClassFieldTheory Layer 5) were resolved on main, each layer heading opened, and the change does not touch them.
- Automatic checks: all passed. Section check: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`. Dependency check: `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`. No file changes outside the pull request's own seven folders and its record.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0); the file is unchanged since the merge base, so no signature was compared again.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared. The change adds no object; the two other open pull requests that change this folder merge cleanly with this head.
- Filed text: none found.

Source independence: changed passages only. The one changed passage is a *Needs:* line and carries no source prose; 3 locators of the affected §7B compared with ekm2008, only forced formulas shared. Largest share: Lam, about 31 of the README's locators, which cannot be read. Contents not compared: no layer is added, removed or reordered.

Research link: Layer 7 is the cup-norm theorem and `Br(K)[2] ≅ H²(G_K, μ₂)` sending `[(a,b)]` to `(a) ∪ (b)` (EKM 2008, Examples 99.1 and 99.5; Serre, *Local Fields* XIV §2). These feed Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2) and Serre's `w₂` of trace forms (Serre 1984, Théorème 1′). Rests on the README and on those texts as read.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources are Kahn, Invent. Math. 78 (1984) and Serre, Comment. Math. Helv. 59 (1984), both venues read from the cached title pages; EKM, AMS Colloquium Publications 56 (2008), venue as the README gives it, since the author's copy prints no series; Lam, AMS GSM 67 (2005). None of the cited authors matches the pull request's author.

## Not verifiable

- Lam (2005), Serre's *Local Fields* (1979) and Gille–Szamuely (2017) are settled as uncertified. The changed line cites none of them.
- The seeded sample: Layer 5, 6C's symbol and classical construction, 6E's milestones and 9C lie in text the change neither alters nor affects, and were not re-read; of 6E's cup compatibility only the EKM locator shared with §7B was checked (S8).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Lam (2005), the source with the largest share of the README's locators (about 31), is settled as uncertified, so wording and arrangement were never compared with it. The change adds no source prose.
