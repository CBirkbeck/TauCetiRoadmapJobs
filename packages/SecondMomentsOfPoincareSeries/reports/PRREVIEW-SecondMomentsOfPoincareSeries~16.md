# Review of SecondMomentsOfPoincareSeries (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 166 changed lines since `c5393aa`. Checked: the new proof routes of 4.3 (b) and 5.4 (a), recomputed step by step against HolomorphicDiscreteSeriesOfUnitaryGroups §2.3, HermitianFormsAndLattices §6.4 (b) and OneSidedPrimeSumBoundsAndAdmissibleData §3.3; the new claims in 2.1, 2.2, 3.1, 3.3 and 4.2 against the sections they cite; the new Mathlib and Tau Ceti names at the pins; the record against the merge base; the supplier order; and the pull request's text. No finding: every changed statement and derivation holds. There are two small corrections: the standard reading of 4.3 calls `𝖴` a restriction of scalars, and two facts in 2.2 have no locator. There is also one format note, on untouched text and carried over from the previous review. The scope question about `[ShortProof]` stays with the human reviewers.

## C01 — The standard reading of 4.3 (b) calls `𝖴` a restriction of scalars from `E`, which it is not

A reader who goes looking for the `E`-group whose restriction is `𝖴` (In standard terms of 4.3, line 1027: "read as a group over `E⁺` by restriction of scalars from `E`") will find none. `𝖴` is already a unipotent group over `E⁺`: a closed subgroup of the unitary group, which itself lies in `Res_{E/E⁺} GL_r`. By HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 (a), (c), `𝖴` has dimension `Σ_{a<ϱ}(2(2ϱ − 2a − 1 + k) + 1) = ϱ(2ϱ + 2k + 1)` over `E⁺`. This agrees with the exponent `2d + ϱ` of `ν` in 4.2. It is odd whenever `ϱ` is odd, and on the data `ϱ = m/2 − 1` with `m = 2^e` is odd. A restriction of scalars from `E` always has even dimension over `E⁺`. AdelicAlgebraicGroups §4.2 applies to `𝖴` as it stands, with `F = E⁺`. A wording that would be right: "for `𝖴` as a unipotent group over `E⁺`, whose points over `E⁺` and over the finite adeles of `E⁺` are the elements of `𝖴` with entries in `E` and in `𝔸_f`".

## C02 — Two facts about the data in the standard reading of 2.2 carry no locator

The new sentence of 2.2 (lines 339–340) says that on the data `r` is odd and `E/E⁺` is unramified at every finite place, but cites nothing for either fact. The first is OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b). The second is proved only in the proof route of 5.4, which a reader of Layer 2 would not look for. Adding "(OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b); 5.4, proof route)" would close the gap. The paragraph creates no dependency, so the forward pointer is harmless.

## N01 — Untouched text: the origin of 6.4 (line 1846) cites Petersson (1930) without a section or page

This note is carried over from the previous review and is not repaired. A locator for the unfolding of Poincaré series would let a reader find it. The origins of 4.9 (line 1170), 4.10 (line 1203) and 5.1 (line 1395) cite the paper the same way.

## Previous findings

- The previous review, of an earlier head of this folder, had no finding and no small correction. Its format note N01 (Petersson (1930) without a locator in the origin of 6.4) is not repaired. That text is untouched and unaffected by the change, so it is kept above as an untouched-text note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: positive type ⇔ `(Θ(a⁻¹b))` positive semidefinite, Gram matrix of `(u_a)` | `Γ = C₂`; Mathlib `gram 𝕜 v i j = ⟪v i, v j⟫` | `Θ(a⁻¹b) = ⟨u_a, u_b⟩` is entry `(a, b)` of `gram`; both are conjugate-linear in the first slot; `posSemidef_gram` gives ⇒, and a square root gives ⇐ | holds | none |
| 2.1: `T_{w,i}` is the operator on invariants of AutomorphicFormsOnReductiveGroups §0.6 for `GL_r(𝒪_w)` | `w` split off the level; `i = 0` | `g ↦ (g, ᵗḡ⁻¹)` is integral iff `g ∈ GL_r(𝒪_w)`; §0.6 gives `Σρ(b_i)` over `D = ⊔b_iΓ`; `i = 0` gives the identity | holds | none |
| 2.2: on the data, `r` odd, `E/E⁺` unramified, gap `100r⁴` fails | OneSided §3.3 (b); ThetaLiftChains §2.4; BaseChange §13.8a | `k`, `m` even, so `r = k + m − 1` is odd; `ς` has the entries `k/2 − 1, …, 1 − k/2`, consecutive ones 1 apart, and `1 < 100r⁴` | holds (no locator: C02) | C02 |
| 3.1: large gap `500r³ + A` = HolomorphicDiscreteSeries §4.1 (c) with `n = r` | §4.1 (c) at the head and on main | gap `500n³ + A` with `n = r` gives `500r³ + A` | holds | none |
| 3.1: the shape is a framed relevant Hermitian pair of GanGrossPrasad §1.1 | `ϱ = 0`; general `ϱ` | `h′(e_a, e*_a) = 1` gives Gram `[[0,1],[1,0]]`; `h′(z, z) = −1 ∈ ℝ^×`; `k + 2ϱ + 1 = r`; for `ϱ = 0`, `X₀^⊥ = ⟨z⟩` | holds | none |
| 3.3: no nonzero `y ↦ 𝔟(Π(y)𝔴)` has compact support modulo `R` | `ϱ = 0` (`R = U(k)` compact); `ϱ ≥ 1` | `R\G₁` is noncompact in both cases; K-type parts are analytic (Z(𝔤)-finite, K-finite) and vanish off `RCK`, so are `≡ 0`; `W♭ ≠ 0` since `‖W♭ − W‖₂² ≤ b^{−2r³f}#I < #I` | holds | none |
| 3.3 (sample 4.4): amplitudes of `W♭` vanish at terms that are not near | 4.2 definitions | the integrand needs `β_c(y)W♭(y) ≠ 0` (so `y` is reduced and in the cut, i.e. boxed), and likewise for `γ_∞⁻¹y` | holds | none |
| 4.2: `β⁰_c` is a cutoff of AdelicUnitary §1.1; "stable" ⇔ bi-invariant | `H = 𝖴⁰_c(M)` with counting measure | `∫_H β(h·x)dν = Σ_u β⁰_c(u_∞y) = 1`; `ν` is inversion-invariant and `μ` left-invariant; `u′ = 1` or `u = 1` gives one-sided invariance | holds | none |
| 4.3 (b), first clause: route through HolomorphicDiscreteSeries §2.3 | `τ = 1/2`; `ϱ = 0`; `ϱ = 1` | `τ + τ̄ = 1`; `det J_T = ±N`, a unit in `𝔸_f`; `τβ − conj(τβ) = (τ+τ̄)β = β`; `𝖴 = ∏𝒩_a`, `𝒩_a = {ν_a(v, β)}` | holds | none |
| 4.3 (b), second clause | `x ∈ 𝖴(𝔸_f)`, `y ∈ G(𝔸_f)` | `U = 𝖴(𝔸_f) ∩ yK(M)y⁻¹` is open; a rational `u ∈ xU` gives `x⁻¹u ∈ U`, i.e. `y⁻¹x⁻¹uy ∈ K(M)` | holds | none |
| 4.3: standard reading, "restriction of scalars from `E`" | `ϱ = 1`; data `ϱ = 2^{e−1} − 1` | `dim_{E⁺}𝖴 = ϱ(2ϱ+2k+1)`: `2k+3` for `ϱ = 1`, odd for odd `ϱ`; any `Res_{E/E⁺}` has even dimension | wording wrong | C01 |
| 5.4 route: `E/E⁺` unramified at finite places | `5040 = 2⁴·3²·5·7` | prime-to-`p` parts 315, 560, 1008, 720, 5040, all `> 2`, so `−1` is not in inertia; base change from `ℚ(ζ)/ℚ(ζ)⁺` | holds | none |
| 5.4 route: `∏_v|v(ϖ)| = rd_E^f`, `|d_{E⁺}| = rd_E^f` | DivisibilityOfThetaDerivatives §1.1 (c) | `|N(ϖ)| = |disc E| = rd_E^{2f}`; unramified gives `|disc E| = |d_{E⁺}|²` | holds | none |
| 5.4 route: ratio, then telescoping identity | HermitianFormsAndLattices §6.4 (b), `n = l`, `u = 1` | `|d_F|^{(2l−1)/2} = rd_E^{f(l−1/2)}`, which equals `1/∏_v sph_l(v)`; telescoping gives `(∏fr_v)mass_r = N^{kf}mass_k∏L(l, η^l)` | holds | none |
| 5.4 route: `|log L(s, η^s)| ≤ 2f/2^s` for `s ≥ 3` | `s = 3, 4` | `ζ(3) − 1 = 0.202 ≤ 0.25`; `ζ(4) − 1 = 0.082 ≤ 0.125`; `2^{−s} + 2^{1−s}/(s−1) ≤ 2^{1−s}` | holds | none |
| 5.4 (a) final bound | `x = 2^{600}` (smallest allowed) | `log₂(12f·b⁹) ≤ 3.6 + 7200 + 831`, far below `k ≥ e^{−2}2^{3000}`; `e^y ≤ 1 + 2y` on `[0, 1]`; `6f/2^k ≤ 1` | holds | none |
| Origin and method paragraph: Layers 1–5 have Proof route only in 4.3, 5.4 | search of the README | `*Proof route:*` appears at lines 998, 1513 and in Layer 6 only | holds | none |
| Headlines 4.15, 5.6, 5.7 | `Suggested.lean` unchanged | docstring names all three as not statable (no unitary group scheme over a number field, no adelic points, no automorphic forms at the pins) | unchanged | none |

- Source locators checked against the text: none. The changed passages add no published locator, and `[ShortProof]` could not be read (below). The sampled targets 1.1, 1.3, 2.3, 2.4, 3.12, 4.6, 4.8, 4.12 and 5.6 lie in untouched, unaffected text. Of the rest, 2.2, 3.3 and 4.2 are changed and 4.1, 4.4 and 4.10 are affected; all were checked above against the roadmaps they cite.
- Library declarations opened at the pins: Mathlib `Matrix.gram` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean:40`), `Matrix.posSemidef_gram` (same file, line 83) and `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean:62`); Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean:476`), with hypotheses a Dedekind domain and its fraction field.
- Cross-roadmap citations resolved: 15 sections. On main: HermitianFormsAndLattices §5.5, §6.4 (b) and Conventions (L-values); AdelicAlgebraicGroups §4.2 (strong approximation for unipotent groups); GanGrossPrasadUnitaryGroups §1.1; AutomorphicFormsOnReductiveGroups §0.6; BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a. At this head: DivisibilityOfThetaDerivatives §1.1 (a), (b), (c); HolomorphicDiscreteSeriesOfUnitaryGroups §2.1, §2.3, §4.1 (c); AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; ThetaLiftChainsAndTheSeesawIdentity §2.4 and Conventions (chosen level); OneSidedPrimeSumBoundsAndAdmissibleData §3.3. The family sections say the same on main.
- The roadmap as a record: the merge base and the head both have Layers 1–6 with the same headings, and no heading was removed or retitled. The lettered statements of 4.3 (a)–(d) and 5.4 (a), (b) are kept, and no completed item was reduced to a name.
- Supplier order: `depcheck: 50 roadmaps, 241 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. Elaborating `Suggested.lean` exits 0 with no messages. The file declares nothing, so the one-tactic probe and the `#check @name` comparison had nothing to act on. No file outside `TauCetiRoadmap/ShortGRH/` is changed.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, HolomorphicDiscreteSeriesOfUnitaryGroups, PairsOfFramesAtOnePlace (on main) and BesselPoincareSeriesAndGramBounds (open). Each object the change touches has its owner cited: cutoffs (AdelicUnitaryGroupsAndAlgebraicModularForms §1.1), the Heisenberg factorisation of `𝖴` (HolomorphicDiscreteSeriesOfUnitaryGroups §2.3), ratios of masses (HermitianFormsAndLattices §6.4, cited here and by BesselPoincareSeriesAndGramBounds) and unipotent strong approximation (AdelicAlgebraicGroups §4.2, named only). Nothing else is shared. RowTowerAndRallisIdentities and ThetaLiftsForDefiniteUnitaryGroups were not read.
- Pull request text: the title, the opening paragraphs, "What changes", "What does not change" and the dependency paragraph were compared with this folder's change. The folder appears in no table, and rightly so: it gains no proof-layer citation of a general roadmap it did not cite before (HermitianFormsAndLattices §6.4 (b) was already in the needs of 5.4), and it gains no dependency on a comparison layer. Its `Suggested.lean` is unchanged, and no section or lettered statement is removed. Nothing is contradicted and nothing needs adding. The downstream-use check was not run (a review of the change).

Source independence: changed passages only; 11 changed passages compared (the overview sentence, Conventions, 2.1, 2.2, 3.1 twice, 3.3, 4.2, 4.3 method and proof route, 5.4 proof route). They cite no published source text, only roadmap sections and library declarations, and none follows a source's wording. Largest share of locators: `[ShortProof]`, nearly all of them, as before. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layer 6 places the route in the standard theory: Hecke algebras, Bessel models (Gan–Gross–Prasad), cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999) and Poincaré series (Petersson 1930; Godement 1958). The change adds the mass formula for hermitian lattices and unipotent strong approximation. The route itself is that of `[ShortProof]`. This rests on the README's Summary, origin lines and References.

## Not verifiable

- `[ShortProof]` (`lsernau/grh-lean` on GitHub): the sources service has no licence class for that host, so the changed method line of 4.3 (how `[ShortProof]` proves the density of `𝖴(E)`) was not checked against the code.
- Petersson (1930), Math. Ann. 103 (origins of 4.9, 4.10, 5.1, 6.4; untouched): no legal copy was read; the text is behind the publisher's paywall.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, run by hand for this folder alone, flags the 34 changed files of the 24 sibling ShortGRH folders and the family index. Those folders and the index are this pull request's own roadmaps, so nothing is changed outside the pull request's scope; the same check, run with the list of its folders, passes.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is `[ShortProof]`, the formal-proof repository `lsernau/grh-lean` (README References). It is not a refereed publication. The README's Summary (line 3) says the argument proves the Riemann hypothesis for Dirichlet L-functions. Its licence was not checked, and the change adds no new published source.
- Not tested: `[ShortProof]`, the source with the largest share of the locators, was not read this round. Its file list was not compared with the roadmap's arrangement.
