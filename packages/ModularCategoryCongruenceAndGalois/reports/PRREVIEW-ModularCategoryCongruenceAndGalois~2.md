# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at 54ee0cb)

**Verdict:** needs changes

**Summary.** Needs changes: three findings, none about the truth of a stated result. The stated mathematics (the lift formulas, the level theorem `N | n | 12N`, rationality, the signed-permutation law and the formula for `G_σ`) agrees with Dong–Lin–Ng and Ng–Schauenburg at the cited places and with two computed examples. What blocks is that the folder has no `Suggested.lean` although two of its theorems are statable today, that Layer 2 plans again the class of a projective representation and its lifting criterion, which RepresentationTheory/InductionRestriction §7.2 and the pinned Tau Ceti already have, and that the general-field S-matrix, Verlinde and Gauss-sum identities that Layers 0–4 rest on are promised in one sentence with no statement and no owner. There are five small corrections and two format notes; one licence question is left for a human.

## R01 (P2) — The folder has no `Suggested.lean`, and at least two of its theorems are statable against the pinned Mathlib

A roadmap's Lean file is its acceptance test: it states the headline theorems that are statable at the pins and names, in its docstring, those that are not and what each lacks. This folder holds only `README.md` and `metadata.toml`, so nothing is stated and nothing is declared not statable; the README's closing line "this roadmap has no Lean implementation or native verification claim" does not replace that.

Two targets of Layer 2 need no categorical carrier at all. The level/order comparison for a normal congruence subgroup ([DLN] Lemma A.1) and the lifting theorem `L | m | 12L` ([DLN] Theorem 2.3) are statements about `SL(2, ℤ)`, Mathlib's `CongruenceSubgroup.Gamma` and `ModularGroup.T`, and a homomorphism to `GL (Fin r) k`. This scratch file elaborates at the pins with `sorry` as its only warning:

```lean
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.FieldTheory.IsAlgClosed.Basic
open CongruenceSubgroup
open scoped MatrixGroups
theorem level_eq_orderOf (H : Subgroup SL(2, ℤ)) [H.Normal] (m : ℕ) (hm : 0 < m)
    (hH : Gamma m ≤ H) (hmin : ∀ l, 0 < l → Gamma l ≤ H → m ≤ l) :
    orderOf (QuotientGroup.mk (s := H) ModularGroup.T) = m := sorry
theorem lift_level {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {r : ℕ} [NeZero r]
    (ρ : SL(2, ℤ) →* GL (Fin r) k) (L : ℕ) (hL : 0 < L)
    (h : ∀ M, 0 < M → ((∀ γ ∈ Gamma M, ∃ c : kˣ,
      (ρ γ : Matrix (Fin r) (Fin r) k) = (c : k) • 1) ↔ L ∣ M)) :
    ∃ m, L ∣ m ∧ m ∣ 12 * L ∧ ∀ M, 0 < M → (Gamma M ≤ ρ.ker ↔ m ∣ M) := sorry
```

The smallest change: add `Suggested.lean` with these two statements (in the author's own form; Mathlib's `Matrix.ProjGenLinGroup` is available if the projective form is preferred), and a module docstring that says, for the categorical theorem (exact level `n`, rationality, the Galois law), either that it is stated or which carrier it lacks at the pins.

## R02 (P2) — Layer 2 plans again the cohomology class of a projective representation and its lifting criterion, which RepresentationTheory/InductionRestriction §7.2 and the pinned Tau Ceti already have

Layer 2 says "Prove the finite-quotient projective cocycle, its inflation under reduction, and the lifting lemmas", and the table of Layer 5 gives CohomologyOfGroups as the only owner of the cohomology used, with "the finite-quotient multiplier and obstruction calculations of Layer 2 … owned here". An implementer would build factor sets and the obstruction class a second time.

RepresentationTheory/InductionRestriction §7.2 on main states, for any group and field: the factor set of a projective representation, its class in `H²(G, kˣ)`, the well-defined class of a homomorphism to `PGL`, and that the class vanishes exactly when the action is a homomorphism rescaled by scalars. It records the pinned declarations `TauCeti.IsProjectiveRep`, `TauCeti.IsProjectiveRep.cohomologyClass`, `TauCeti.IsProjectiveRep.cohomologyClass_eq_zero_iff`, `TauCeti.IsProjectiveRep.exists_monoidHom_of_cohomologyClass_eq_zero` and `MonoidHom.exists_isProjectiveRep_toPGL_eq`. That is the content of [DLN] Lemma 2.2(i) apart from the bookkeeping of levels.

The smallest change: in Layer 2 and in the table row "Group cohomology and inflation", cite RepresentationTheory/InductionRestriction §7.2 for the class and the lifting criterion, and keep as this roadmap's own only what is special to it: the class of the composite with a reduction map is the inflation of the class, the multiplier of `SL₂(ℤ/L)` with the vanishing of inflation from level `L` to `2L`, and the level bookkeeping.

## R03 (P2) — The general-field S-matrix, Verlinde and Gauss-sum identities that every later layer uses are promised in one sentence, with no statement and no owner

Section 0.1 says: "For general algebraically closed characteristic-zero k, prove here the corresponding finite trace, fusion/Verlinde, nonvanishing and modular-matrix comparisons on the actual categorical data." Layer 4 then uses "0.1's general-k Verlinde eigenvalue/character comparison". No such statement is written: which identities, on which carriers, with which hypotheses. BraidedFusionAndModularData states them (its §§1.1, 2.1–2.2, 3.1–3.2) over `ℂ` only, as its summary says ("Trace/matrix Layers 1.1 and 2–3 work over `ℂ`"), so for `k ≠ ℂ` the three displayed identities of 0.1, the character identities and the Verlinde formula have no provider, here or in a supplier.

These are statements about any modular category over `k`, not special to congruence or Galois questions, so they belong with BraidedFusionAndModularData. The smallest change: add them to that roadmap in this pull request as a new section at the end of its Layer 3 (symmetry and the unit row of `S`, the characters `S_ij/d_j`, `S² = dim(C)·E`, the Verlinde formula with its eigenvector orientation, `τ⁺τ⁻ = dim(C) ≠ 0` and `(ST)³ = τ⁻S²`, for a braided spherical fusion category with invertible `S` over an algebraically closed field of characteristic zero, with no square root of the dimension), and cite that section from 0.1 and Layer 4. If the author holds that they belong here, each is written in 0.1 as a target with its hypotheses and its locator instead.

## C01 — [NS07] Theorem 7.7 is a theorem over `ℂ`; the general-field form of `FSexp = ord(θ)` is in [NS10]

Section 0.1 cites "[NS07] Theorem 7.7" for the identification of the twist's order with the Frobenius–Schur exponent over general `k`. In the arXiv text of [NS07] (v3) the fusion categories are over `ℂ` throughout its Sections 2–7, and Theorem 7.7 is stated for a modular tensor category in that setting. The extension to an algebraically closed field of characteristic zero is the paragraph of [NS10] §5 between Corollary 5.6 and Proposition 5.7, which says the same proof applies. Cite that passage beside Theorem 7.7 and say that the source theorem is over `ℂ`.

## C02 — "Beyl" is named as a proof dependency but has no reference, and the multiplier theorem's only cited source proves it by citing him

The source note at the end names "Beyl", and Layer 2 gives [DLN] Theorem 2.1 for the Schur multiplier of `SL₂(ℤ/L)`. In [DLN] the first assertion of Theorem 2.1 is taken from Beyl's Theorem 3.9, the vanishing of inflation at 2-power level from his Corollary 3.10, and `Γ(12) ≤ SL₂(ℤ)′` from his Lemma 1.13; [DLN] proves only the reduction to 2-power level. Since Layer 2 says the multiplier computation is proved here, add the reference (F. R. Beyl, *The Schur multiplicator of SL(2, ℤ/mℤ) and the congruence subgroup property*, Math. Z. 191 (1986), with those three locators, which are as [DLN] gives them; I did not open Beyl's paper) and say which part is [DLN]'s own argument.

## C03 — The Frobenius–Schur exponent and the generalized indicators are used without a definition, a locator or the existing declaration

"Let N be the Frobenius–Schur exponent" (Scope and conventions) and "Construct the generalized Frobenius–Schur indicators and the modular-group action used in [NS10]" (Layer 1) give a reader nothing to build. The pinned Tau Ceti already has the higher indicators as `TauCeti.frobeniusSchurIndicator` (recorded in PivotalSpherical's conventions and its §7.1). Define `N` as the least `n ≥ 1` with `ν_n(V) = d(V)` for every object ([NS10] §5, after Corollary 5.6), naming that declaration, and give Layer 1 its locators: the generalized indicators of [NS10] §2, their `SL₂(ℤ)`-equivariance ([NS10] Theorem 5.4) and the summary [DLN] Theorem 5.1 that Layer 4's lemma uses.

## C04 — The projective modular representation that is lifted is never written down, and it is not the one BraidedFusionAndModularData §3.2 constructs

"A modular representation is any ordinary lift ρ of the actual projective modular representation of A" leaves the representation to the reader, and the table sends the reader to BraidedFusionAndModularData §3.2, where `s ↦ S/√dim`, `t ↦ T` with `T = Θ⁻¹` and `S` without the dual on the first index. The formulas of 0.2 lift `s ↦ [S_D]`, `t ↦ [Θ]` ([DLN] (1-6)). Since `S_D = C·S` and `S⁻¹` is a scalar multiple of `C·S`, the two differ by the automorphism `s ↦ s⁻¹`, `t ↦ t⁻¹` of `SL₂(ℤ)` (conjugation by `diag(1, −1)`). It preserves each `Γ(L)` and fixes the diagonal element `t^a s t^b s t^a s⁻¹` modulo `n`, so every stated result holds for both; nothing is false. State the definition in the conventions and this relation in 0.1, so that the comparison 0.1 asks for ("prove Θ = T⁻¹ and the first-index dual permutation") has a stated conclusion. QuantumGroupModularData §4.1 makes the same comparison through the reversed braiding.

## C05 — Two pointers lead nowhere: the "separately treated" canonical lift, and certificates over `ℂ` cited for representations over `k`

Section 0.2 says "The anomaly-free canonical lift is treated separately with p+ as the chosen square root", and no layer treats it. Either state it there (when `p⁺ = p⁻`, the lift `ζ = 1` is `s ↦ S_D/p⁺`, `t ↦ Θ`, [DLN] (1-8)) or drop the sentence.

The table row "Modular-group presentation and reduction maps" cites ModularRepresentationCertificates §§1.1–1.2 and 4.1–4.2, whose conventions fix "V finite dimensional over ℂ". For `k ≠ ℂ` the extension of a generator pair to a representation and the factorisation through `SL₂(ℤ/L)` come from the pinned presentation of `SL₂(ℤ)` (Tau Ceti, `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`) and Mathlib's `CongruenceSubgroup.Gamma`; say so, as the first row already does with "under their field hypotheses".

## N01 — Supplier citations without sections, and no needs lines

PivotalSpherical and CohomologyOfGroups are cited by name only (0.1 and the table of Layer 5), so the hypotheses consumed cannot be matched; name the sections (for instance PivotalSpherical §2.1 and §6.9 for traces and nonvanishing, CohomologyOfGroups §6.4 for inflation). The layers carry a single dependency paragraph in Layer 5 instead of a needs line per target.

## N02 — Process wording in the README

The text speaks of its own submission and review ("in this submission", "have not been independently qualified", "Acceptance requires …", "must be on main before this roadmap merges", "All implementation targets remain unproved", the review credit in the last paragraph). A reader a year on needs the mathematics only; the opening also lacks the usual `**Summary.**` overview.

## Questions for the author

- Is the categorical theorem itself (exact level `n = ord(ρ(t))` with `N | n | 12N` for every lift) statable now? BraidedFusionAndModularData's Lean file defines the S-matrix, the dual matrix and the twist matrix over `ℂ` in about twenty lines from six pinned Tau Ceti modules, which suggests the same definitions over `k` would make it statable. I did not elaborate such a statement.
- The published page numbers (pp. 2128–2129, 2131–2134) and the hyphenated equation numbers (1-2), (1-7), (1-8): I could read only the arXiv version (v7), where the same displays are (1.2), (1.7), (1.8) and the theorem numbers agree. Were the pages read from the journal's copy?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 `(S_D Θ)³ = p⁺ S_D²`, `S_D² = p⁺p⁻C`, `p⁺p⁻ = dim` (sample) | semion `S=[[1,1],[1,−1]]`, `θ=(1,i)` | `p⁺=1+i`, `p⁻=1−i`, product 2 = dim; `(SΘ)³ = (2+2i)·I = p⁺·2I`; DLN line 305–310 | holds; matches [DLN] (1.3)–(1.4) | R03 (general-k owner) |
| 0.1 `Θ = T⁻¹`, `S_D` vs supplier `S` | semion; BFMD check `T=diag(1,−i)`, `(ST)³=τ⁻S²` | `τ⁻ = 1−i` with `T=Θ⁻¹` ↔ `p⁺ = 1+i` with `Θ`; `S_D = C·S` | consistent; automorphism `s,t ↦ s⁻¹,t⁻¹` | C04 |
| 0.2 lifts `ρ_ζ`, `ρ_ζ,x` (sample) | semion `ζ⁶=i`; Fibonacci `ζ⁶ = e^{7πi/5}` | `ρ(s)² = C = I`, `(ρ(s)ρ(t))³ = I` numerically in both; algebra: `ζ⁶/p⁺²·p⁺p⁻ = 1` | holds; [DLN] (1.2), (1.7) lines 278, 327 | none |
| 0.2 every lift is `ρ_ζ,x`; `ρ(s)² = x⁶C` | abelianisation `ℤ/12`; `a⁴=1`, `(ab)³=a²` | `b¹²=1`, `a=b⁻³`; `x⁻⁶ = x⁶`; 6 roots × 12 twists give 12 lifts | holds; DLN lines 281–287, 331–332 | none |
| Layer 1 projective kernel of exact level `N` | semion `N=4`; rank 1 (`N=1`) | [NS10] Thm 6.8 line 1435, over `k` (line 283); rank 1: kernel `SL₂(ℤ)`, level 1 | holds | C03 |
| Layer 2 `L ∣ m ∣ 12L`; multiplier | `r=1`, `L=1`: characters; semion; Fibonacci | characters have level `m ∣ 12`; semion `n=24`, `4∣24∣48`; Fibonacci `n=20`, `5∣20∣60`; DLN Thm 2.1/2.3 lines 399, 480 | holds; `L=1` handled in README | R01, R02, C02 |
| Layer 2 level = `ord(t)` for normal congruence subgroups | `H=Γ(m)`; `H=SL₂(ℤ)` | `ord(t mod Γ(m)) = m`; trivial quotient: level 1 = order 1; DLN Lemma A.1 line 1683 | holds; scratch statement elaborates | R01 |
| Layer 3 entries in `ℚ(ζ_n)` | semion, `n=24` | `s = [[1,1],[1,−1]]/√2`, `√2 = ζ₈+ζ₈⁻¹ ∈ ℚ(ζ₂₄)`; `t = diag(ζ₂₄⁻¹, ζ₂₄⁵)` | holds; [NS10] Thm 7.1 line 1593, [DLN] II(ii) | none |
| Layer 4 `G_σ` signed permutation, `σ²(ρ) = GρG⁻¹`, formula (iv) | semion `a=5,7,11,13`; Fibonacci (`n=20`) `a=7,11,13` | semion: formula gives `−I, I, −I, −I` = `σ_a(√2)/√2`; Fibonacci: `[[0,−1],[1,0]]`, `−I`; `t^{a²} = G t G⁻¹` in all | holds | none |
| Layer 4 unnormalised twist law fails in general | semion (anomaly `i`); Fibonacci | semion `i⁴=1`: law holds; Fibonacci anomaly `e^{7πi/5}`, not a 4th root: [DLN] Ex. 4.6 line 1146, Prop. 4.7 line 1218 | README sentence true | none |
| `FSexp = ord(Θ)` over general `k` | — | [NS07] Thm 7.7 line 1039 over `ℂ`; [NS10] lines 1205–1214 extend to `k` | locator too narrow | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, Layer 5 table | BraidedFusionAndModularData §1.1 | yes | yes, over `ℂ` | general `k` has no provider (R03) |
| 0.1, Layer 5 table | BraidedFusionAndModularData §2.3 | yes | yes, spherical case over `ℂ` | modular centre |
| 0.1, Layer 5 table | BraidedFusionAndModularData §§3.1–3.2 | yes | yes, over `ℂ`, inverse-twist convention | different projective representation (C04) |
| 0.1, Layer 5 table | PivotalSpherical (no section) | roadmap yes | not matchable | N01 |
| Layer 5 table | CohomologyOfGroups (no section) | roadmap yes | inflation yes (§6.4); class of a projective representation is in RepresentationTheory/InductionRestriction §7.2 | R02, N01 |
| Layer 5 table | ModularRepresentationCertificates §§1.1–1.2 | yes | over `ℂ` only | C05 |
| Layer 5 table | ModularRepresentationCertificates §§4.1–4.2 | yes | over `ℂ` only | C05 |
| Layer 5 | ModularDataClassificationCertificates §2.1 | yes | yes: twelve lifts; level and Galois clauses are hypotheses there | downstream |
| Layer 5 | QuasiHopfAlgebrasAndTwists, QuantumGroupModularData (downstream, no section) | yes | cite [DLN] directly today | not suppliers |

- Source locators checked against the text: 19 (DLN arXiv v7: Theorem II(i)–(iv), (1.2), (1.3), (1.4), (1.7), (1.8), Theorem 2.1, Lemma 2.2, Theorem 2.3, Lemma A.1, Lemma 4.2, Example 4.6, Proposition 4.7; NS10 arXiv v3: Theorems 6.7, 6.8, 7.1; NS07 arXiv v3: Theorem 7.7).
- Library declarations opened: Mathlib `CongruenceSubgroup.Gamma` (`Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean`), `ModularGroup.S`, `ModularGroup.T` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `Nat.forall_exists_prime_gt_and_eq_mod` (`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`); Tau Ceti `TauCeti.IsProjectiveRep` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/Basic.lean`), `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`, the `frobeniusSchurIndicator` file `TauCeti/CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Basic.lean`.
- Cross-roadmap citations resolved: 9 rows above, all on main.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (the folder lacks its Lean file); it is real and is R01. No targeted build exists to run; the scratch statement of R01 elaborates with `sorry` as its only warning. No `#check` comparison was possible: there are no declarations.
- Changes outside the folder: none.
- Downstream use: [DLN] Theorem II(i) (README opening and Layer 2), 6 clauses: `k` algebraically closed of characteristic zero → Mathlib; modular category `A` with its S-matrix identities over `k` → no provider for `k ≠ ℂ` (R03); exponent `N` → undefined, `TauCeti.frobeniusSchurIndicator` (C03); modular representation as a lift → 0.2, projective representation implicit (C04); kernel of exact level `n = ord(ρ(t))` → Layer 2 with Mathlib `CongruenceSubgroup.Gamma`; `N ∣ n ∣ 12N` → Layers 1–2.
- Downstream use: [DLN] Theorem II(iii)–(iv) (Layer 4; consumed as hypotheses by ModularDataClassificationCertificates §2.1), 5 clauses: `K_n` and `Gal(K_n/ℚ)` → Mathlib cyclotomic fields; entries in `K_n` → Layer 3; signed permutation `G_σ` → Layer 4 with the Verlinde characters over `k` → no provider (R03); `σ²(ρ(γ)) = G_σρ(γ)G_σ⁻¹` → Layer 4, [DLN] Lemma 4.2; formula for `G_{σ_a}` → Layer 4, [DLN] Lemma 4.1.

Overlap check: read QuantumGroupModularData, BraidedFusionAndModularData, QuasiHopfAlgebrasAndTwists, ModularDataClassificationCertificates and ModularRepresentationCertificates on main (the checkouts of the open heads of the first four and of HopfBraidingAndDoubles were not among the files given, so they were searched through the roadmaps search only: no other statement of the theorem). The congruence and Galois theorem for a genuine modular category: this roadmap (BraidedFusionAndModularData disclaims congruence results; the other three take or cite it). The class of a projective representation and its lifting criterion: RepresentationTheory/InductionRestriction §7.2 (R02). The S-matrix, Verlinde and Gauss-sum identities: BraidedFusionAndModularData (R03).

Source independence: 19 passages compared with 3 sources, none shared beyond formulas and standard names; largest share DLN, 20 of 25 locators; contents compared with DLN (§1 preliminaries, §2 congruence, §3 vertex operator algebras, §4 Galois symmetry, §5 quantum doubles, §6 anomaly, appendix): independent. Layers 0, 2 and 4 follow §§1, 2 and 4–5 in the order the dependencies force (0.2 and 1 before 2; 0–3 before 4), Layer 2 merges §2 with the appendix, Layers 1 and 3 come from NS10, and §§3 and 6 are not used. The published copy of DLN could not be read; the comparison is with arXiv v7.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), resting on Ng–Schauenburg (2007, 2010); on main, QuantumGroupModularData §4.1 and QuasiHopfAlgebrasAndTwists apply it, and ModularDataClassificationCertificates §2.1 takes its conclusions as hypotheses for low-rank classification after Ng–Rowell–Wen. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages 2128–2129 and 2131–2134 of [DLN] and its hyphenated equation numbers: the publisher's copy linked in the README is on a host the sources service does not classify; only arXiv v7 was read.
- Beyl's Theorem 3.9, Corollary 3.10 and Lemma 1.13: not cited by the README with a reference and not opened; known only through [DLN]'s citations.
- The signed-permutation input that [DLN] §4.1 takes from earlier literature: not opened; Layer 4 plans its own proof through the Verlinde characters.

## Source issues

- none

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] (msp.org, `README.md` line 202); the sources service could not classify that host, so locators were checked against arXiv:1201.6644v7 instead.
- **Not tested.** The published version of [DLN], the source with 20 of 25 locators: wording and contents were compared with the arXiv version only.
