# Review of QuadraticFormInvariants (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `428e90c`. I checked the new Layer 9 theorem (the exact sequence of a quadratic extension) and its two Checks by computation and against Elman–Karpenko–Merkurjev, every renamed Tau Ceti and Mathlib declaration at the pins, and the description against this head; there is no finding. Accepted; one small correction (a sentence of the description that is out of date) and two format notes (both carried over), none blocking. One point is left for the human reviewers: the new theorem's only cited source, Lam, has no legal copy here.

## C01 — The description still says that this README conflicts with #1411, which has merged

The description's paragraph on conflicts says "In QuadraticFormInvariants the change also conflicts with #1411, which moves that README's Scope and ownership and supplier contracts after the layers", and asks whichever merges second to carry the exception for Layer 9 and the renamed declarations, and to rename the Check "that #1411 adds to Layer 6, which names `TauCeti.hilbertSign`". #1411 is on `main` (it is this head's merge base, `428e90c`), and this head has merged it: the README has `main`'s order of sections, the exception stands in the moved scope paragraph and in the guide to the build, and no `hilbertSign` name of Tau Ceti remains in the README (the sign is written `x ↦ (-1 : ℤˣ) ^ x` in the Conventions, in 6C item 13, in 6E Milestone 2 and in the old → new list). A reader of the description would look for a conflict that no longer exists.

The sentences on #1411 can go, or be replaced by one in the present tense: "This branch has merged `main` after #1411; QuadraticFormInvariants keeps `main`'s order of sections with the exception for Layer 9's exact sequence and the pinned declaration names in place."

## N01 — The new theorem cites only Lam, which cannot be read here, though a source in the README's References states the same result

Unchanged since the two previous reviews. The citation is "(Lam VII Theorem 3.5, cited by locator only)", in the first lines of "The exact sequence of a quadratic extension" (lines 2585–2586). Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, states the same exact triangle under the same hypotheses (characteristic not 2, `K = F(√a)`, a nonzero functional with `s(1) = 0`); Theorem 34.4, p. 139, and Theorem 34.7, p. 140, are its two harder exactness statements. Adding these locators would let a reader check the statement; "cited by locator only" is bookkeeping and could go.

## N02 — The new theorem is statable at the pins and is the README's one open target, but `Suggested.lean` does not state it

Unchanged since the two previous reviews. The three clauses elaborate against `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer` and `TauCeti.oneFoldPfisterClass` (the kernel of base change is `Ideal.span {oneFoldPfisterClass a}`; the kernel of the transfer is the range of base change; `y` is in the range of the transfer exactly when `oneFoldPfisterClass a * y = 0`), with `sorry` the only warning. The README does not call the theorem a headline, so stating it is the author's choice; if it is one, the module docstring and the guide to the build would count six headline theorems, one of them open.

## Previous findings

The previous review (of `a1addea`) had no findings (R); its small corrections and format notes are accounted for here.

- C01 (previous), the description did not name the conflict with #1411: repaired then ("In QuadraticFormInvariants the change also conflicts with #1411…"), and now out of date, since #1411 has merged and the head has merged `main`: C01 above.
- C02 (previous), three pointers to Tau Ceti names the pin lacks: repaired. The file table's Layer 5 row gives `RegularFormClass/{Hasse/Basic,Clifford/Basic}.lean`; the four `hilbertSign` names are replaced by "the sign `x ↦ (-1 : ℤˣ) ^ x` (Mathlib's `Int.instUnitsPow`)", `TauCeti.finprod_hilbertSymbol_mul_prod_hilbertSymbol_eq_neg_one_uzpow` and `TauCeti.hilbertSymbol_eq_neg_one_uzpow_kummerBrauerClass`; 6A names `TauCeti.unitFiltrationGradedSuccEquivResidueFieldOfUniformizer` (`UnitFiltration/Uniformizer.lean`), "for a chosen uniformizer". Each exists at the pin with the statement the README gives it (rows B3–B7 below).
- N01 (previous) — not repaired: "(Lam VII Theorem 3.5, cited by locator only)"; restated as N01.
- N02 (previous) — not repaired: `Suggested.lean` states no exact-sequence theorem; restated as N02.

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| B1 | New theorem: `ker r = ⟨1,−a⟩W(K)`, `ker s_* = r(W(K))`, `im s_* = ann⟨1,−a⟩` | `K = 𝔽₅`, `a = 2`, `L = 𝔽₂₅` | `W(𝔽₅) = {0,⟨1⟩,⟨2⟩,⟨1,2⟩}`; `⟨1,−2⟩ = ⟨1,2⟩`, ideal `{0,⟨1,2⟩}`; `r(⟨2⟩)=⟨1⟩`, `ker r = {0,⟨1,2⟩}`; `|im r| = 2`, `|W(L)|/2 = 2 = |ann⟨1,2⟩|` | holds |
| B2 | Its three vanishing composites and independence of `s` | `y = x + z√a`, `s = c·s₀` | `s(y²) = 2c·xz`: regular, zero at `y = 1`, hyperbolic; `(c·s)_* q = ⟨c⟩·s_* q`, `⟨c⟩` a unit so kernel and image unchanged | holds |
| B3 | Check `K = ℝ`, `a = −1` | `s(x+iy) = y` | `r : ℤ → ℤ/2` is rank mod 2, `ker r = 2ℤ`, `⟨1,1⟩ = 2`; `s(y²) = 2xy` hyperbolic so `s_* = 0`; `ann(2) = 0` in `ℤ` | true, and tests exactness at two places |
| B4 | Check: `s(1) = 0` cannot be dropped | trace, `K = ℚ`, `a = 2` | `Tr((x+y√2)²) = 2x² + 4y²`, `⟨2,4⟩ ≅ ⟨1,2⟩` positive definite, nonzero in `W(ℚ)`; `Tr_*(r⟨1⟩) ≠ 0` | true negative control |
| B5 | Conventions and 6C item 13: sign `x ↦ (-1 : ℤˣ)^x`, `0 ↦ +1`, `1 ↦ −1` | `Int.instUnitsPow` at `R = ZMod 2` | `u ^ r = (r • ofMul u).toMul`: `(-1)^0 = 1`, `(-1)^1 = −1` | matches |
| B6 | 6E Milestone 2 (sampled): sign equality and the ⚠ remark | declarations at the pin | `hilbertSymbol_eq_cohomological`: `hilbertSymbol a b = (-1)^localSymbol …` for any `tr : H² ≃+ ZMod 2`; `…_kummerBrauerClass` takes injective `f : Br F →+ ZMod 2`; `Br K ≅ ℚ/ℤ` has none, `Br ℝ = ℤ/2`, `Br 𝔽_q = 0` do | matches |
| B7 | Scope list: sign form of the product formula | declarations at the pin | product of finite and real symbols `= (-1)^(Σ finite + Σ infinite invariants)`; `hilbertProductFormula`: that sum `= 0` | matches |
| B8 | 6A: `U(K,i)/U(K,i+1) ≃ 𝓀[K]⁺`, `i ≥ 1`, for a chosen uniformizer | declaration at the pin | `(n) (π) (hπ : Irreducible π) : Additive (UnitFiltrationGraded K (n+1)) ≃+ 𝓀[K]`; depth `n+1 ≥ 1`, additive | matches |
| B9 | "Every layer is implemented in Tau Ceti except Layer 9's exact sequence" | pinned Tau Ceti, `Transfer/Witt/` | declarations: transfer, linearity, base-change square, identity, composition, trace; none on kernel or range | true |
| B10 | C01: #1411 | pull request state; head | merged; merge base `428e90c` is its commit; `hilbertSign` occurs once at head, as the old name in the old → new list | description out of date |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 9, "The exact sequence of a quadratic extension" | no other roadmap (its own Layers 1 and 4 and the Scharlau transfer bullets of Layer 9) | yes | yes | Witt cancellation, `TauCeti.WittRing.baseChange`, `TauCeti.oneFoldPfisterClass`, `TauCeti.WittRing.scharlauTransfer(Linear)` all at the pin |
| 6A | LocalFieldsRamification Layers 0 to 2 | yes (completed roadmap on main: Layer 0 native carriers, Layer 1 units, Layer 2) | yes | its Conventions and supplier table name `TauCeti.unitFiltration`, `TauCeti.unitFiltrationGradedZeroEquivResidueFieldUnits` and `TauCeti.unitFiltrationGradedSuccEquivResidueFieldOfUniformizer`, the name the change puts in 6A; the additive graded piece is stated for a chosen uniformizer, as 6A now says |
| 6C | ClassFieldTheory Layers 5 and 14 | yes (Layer 5: `Br K`, `invMap`, `localSymbol` at `kummerCupPairing`; Layer 14: `hilbertProductFormula`) | yes | item 13 uses the local symbol and its vanishing on norms, which Layer 5 states; item 14 uses the additive product formula, which Layer 14 states; the change only replaces the sign `hilbertSign` by `(-1 : ℤˣ) ^ x` |
| 6E | ClassFieldTheory Layer 5 and its Conventions | yes (Layer 5: `Br K`, `invMap`, the local symbol; Conventions: local fields `K : Type`) | yes | the second milestone reads `invMap` and `localSymbol` as Layer 5 defines them; the universe-`0` restriction 6E states is the one ClassFieldTheory's Conventions give; `TauCeti.ClassFieldTheory.h2MuEquivZMod` is in `Brauer/RootsOfUnity.lean` at the pin |

- Source locators checked against the text: 1 (ekm2008 Corollary 34.12, p. 141, line 7657, for the new theorem; Lam's own locator is not readable). The seeded sample's 13 targets lie in untouched text except "Milestone 2" and item 13 of "The classical construction, before any cohomological normalization", whose only changes are the declaration names of rows B5 and B6; no sampled locator changed.
- Library declarations opened at the pin: 11 (`Int.instUnitsPow`; `hilbertSymbol_eq_cohomological`, `hilbertSymbol_eq_neg_one_uzpow_kummerBrauerClass`, `localSymbol_eq_zero_iff_cup`, `localSymbol_eq_zero_iff_hilbertSymbol_eq_one` in `FieldTheory/GaloisCohomology/MuTwo/LocalSymbol.lean`; `finprod_hilbertSymbol_mul_prod_hilbertSymbol_eq_neg_one_uzpow`; `ClassFieldTheory.hilbertProductFormula`; `unitFiltrationGradedSuccEquivResidueFieldOfUniformizer`; `WittRing.baseChange`; `WittRing.scharlauTransfer`; `oneFoldPfisterClass`); `RegularFormClass/Clifford/Basic.lean` exists.
- Cross-roadmap citations resolved: the consumer's citation (GeometryOfNumbersAndQuadraticArithmeticPartII, "Layer 9's exact sequence of a quadratic extension", with `char F ≠ 2`, a nonsquare `a` and `s(1) = 0`) matches the new unit; the consumer's README gives the locator Lam VII Theorem 3.5 that the new unit cites.
- README at the merge base against the head: one unit added at the end of Layer 9, before its Examples, in the form of the layer's other units; no layer or item removed, renumbered or retitled; no record line on the new unit.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 33 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output; the file is unchanged by the pull request and its 4 declarations keep every binder. Scratch statement of the new theorem: elaborates, `sorry` the only warning.
- Downstream use (the statement the change is for): the exact sequence, 6 clauses: `K`, `Invertible 2` → Conventions; `L = K(√a)`, `a` nonsquare → the unit; `s ≠ 0`, `s(1) = 0` → the unit; `r` → `TauCeti.WittRing.baseChange`; `s_*` → `TauCeti.WittRing.scharlauTransfer`; `m` → `TauCeti.oneFoldPfisterClass`.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared. RealSurfacePeriodIndex §0.6a derives the kernel clause inside a proof route (step 3), not as a target; the owner of the theorem is this roadmap's Layer 9.

Source independence: changed passages only; 3 passages (the new unit's statement, its route of vanishing composites, its Checks) compared with 1 source (ekm2008 §34), none shared; largest share Lam, about 33 of the README's locators, not readable; contents not compared (no layer added, removed or reordered).

Research link: The new sequence is the Witt-ring exact triangle of a quadratic extension (Elman–Karpenko–Merkurjev 2008, Corollary 34.12), used by GeometryOfNumbersAndQuadraticArithmeticPartII; Layer 9's main result is Kahn's relative Stiefel–Whitney formula (Kahn 1984). Rests on ekm2008 §34 and the README's References.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005), VII Theorem 3.5: settled as uncertified, no legal copy; the statement was checked against ekm2008 Corollary 34.12 instead.

## Source issues

- none

## For the human reviewers

- Not tested: the new Layer 9 theorem (README lines 2585–2586) cites only Lam (2005), VII Theorem 3.5, settled as uncertified; its wording was compared only with ekm2008 Corollary 34.12. Lam also has the largest share of the README's locators.
