# Review of SecondMomentsOfPoincareSeries (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 166 changed lines since `c5393aa`. Checked: the two new proof routes (4.3 (b), density of `𝖴(E)` in `𝖴(𝔸_f)`; 5.4 (a), the bound for the masses of frames from the ratio of masses in consecutive ranks), recomputed step by step against the sections they cite; the new sentences of the Conventions, 2.1, 2.2, 3.1, 3.3 and 4.2; the new library names at the pins; the record against the merge base; the supplier order; the pull request's text. No finding: every changed statement and derivation holds. There are three small corrections (the standard reading of 4.3 calls `𝖴` a restriction of scalars; two facts in 2.2 have no locator; the route of 4.3 calls sesquilinear entries polynomials in the coordinates) and one format note on untouched text. The scope question about `[ShortProof]` stays with the human reviewers.

## C01 — The standard reading of 4.3 (b) calls `𝖴` a restriction of scalars from `E`, which it is not

A reader who looks for the `E`-group whose restriction is `𝖴` (In standard terms of 4.3, line 1027: "read as a group over `E⁺` by restriction of scalars from `E`") finds none. `𝖴` is a unipotent group over `E⁺`, a closed subgroup of the unitary group inside `Res_{E/E⁺} GL_r`. By the factorisation of HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 (a), (c) its dimension over `E⁺` is `Σ_{a<ϱ}(2(2ϱ − 2a − 1 + k) + 1) = ϱ(2ϱ + 2k + 1)`, which agrees with `#Ū = M^{fϱ(2k+2ϱ+1)}` of 4.1 and is odd for odd `ϱ`; a restriction of scalars from `E` has even dimension over `E⁺`. AdelicAlgebraicGroups §4.2 applies to `𝖴` as it stands, with base field `E⁺`. A wording that would be right: "for `𝖴` as a unipotent group over `E⁺`, whose points over `E⁺` and over the finite adeles of `E⁺` are the elements of `𝖴` with entries in `E` and in `𝔸_f`".

## C02 — Two facts about the data in the standard reading of 2.2 carry no locator

The new sentence of 2.2 (lines 339–340) says that on the data `r` is odd and `E/E⁺` is unramified at every finite place, and cites nothing for either. The first is OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b); the second is proved only in the proof route of 5.4, where a reader of Layer 2 would not look. Adding "(OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b); 5.4, proof route)" closes the gap; the paragraph creates no dependency, so the forward pointer is harmless.

## C03 — In the proof route of 4.3 (b) the entries of a product of Heisenberg elements are not polynomials in the coordinates alone

The route says (line 1002) "The entries of the product are polynomials in the coordinates of the `v_a` and in the `β_a`, with coefficients in the image of `E`". The Heisenberg element of HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 is `w ↦ w + w(e*_a)·v + ((β − τh(v, v))·w(e*_a) − h(v, w))·e_a`, and `h(v, v)`, `h(v, w)` contain the conjugates of the coordinates of `v` (the form is conjugate-linear in the first variable), so an implementer who looks for a polynomial map over `𝔸_f` will not find one. The two conclusions drawn stand, because the involution of `𝔸_f` is continuous and preserves the image of `E`. It would be enough to write "polynomials in the coordinates of the `v_a`, their conjugates and the `β_a`".

## N01 — Untouched text: the origin of 6.4 (README, line 1846) cites Petersson (1930) without a section or page

Carried over from the previous review; not repaired, in text the change does not touch. The origins of 4.9 (line 1170), 4.10 (line 1203) and 5.1 (line 1395) cite the paper the same way.

## Previous findings

- The previous review read this folder in the same state (no change to the folder since) and had no finding. Its small corrections C01 (4.3, "restriction of scalars from `E`", line 1027) and C02 (2.2, no locator, lines 339–340) are not repaired and are kept above; its format note N01 (Petersson (1930) without a locator, line 1846) is not repaired and is kept as an untouched-text note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: positive type ⇔ `(Θ(a⁻¹b))` positive semidefinite | Mathlib `gram 𝕜 v i j = ⟪v i, v j⟫`; `Γ` trivial | entry `(a, b)` is `⟨u_a, u_b⟩`, conjugate-linear in the first slot on both sides; `Γ = 1`: `Θ(1) = ‖u‖² ≥ 0` | holds | none |
| 2.1 (sample): `T_{w,i}` is the operator on invariants of AutomorphicFormsOnReductiveGroups §0.6 | `i = 0`; `w` split | §0.6: `a ↦ Σρ(b_i)a` over `D = ⊔b_iΓ₂`; `i = 0` gives the trivial coset, the identity | holds | none |
| 2.2: on the data `r` odd, `E/E⁺` unramified, gap `100r⁴` fails | OneSided §3.3 (b); ThetaLiftChains §2.4 | `r + 1 = k + m`, both even, so `r` odd; entries `k/2 − 1, …, 1 − k/2`: `k − 1` of them, 1 apart, `1 < 100r⁴` | holds; no locator | C02 |
| 3.1: large gap is HolomorphicDiscreteSeries §4.1 (c) with `n = r` | §4.1 (c) at this head | there: gap `500n³ + A`; `n = r` gives `500r³ + A` | holds | none |
| 3.1: framed relevant Hermitian pair of GanGrossPrasad §1.1 | `ϱ = 0`; general `ϱ` | `X₀^⊥ = H^ϱ ⊥ ⟨z⟩`, `h′(z, z) = −1 ∈ ℝ^×`; rank `k + 2ϱ + 1 = r`; `ϱ = 0`: `X₀^⊥ = ⟨z⟩` | holds | none |
| 3.3 (sample): no nonzero `y ↦ 𝔟(Π(y)𝔴)` has compact support mod `R` | `ϱ = 0`; `ϱ ≥ 1` | `R\G₁` noncompact both times (`U(k)\U(k,1)`); `K`-type parts are `Z(𝔤)`- and `K`-finite, so analytic; they vanish off closed `RCK ≠ G₁`, so are 0 | holds | none |
| 3.3 → 4.4 (sample): amplitudes of `W♭` vanish off near terms | definitions of 4.2, 4.4 | nonzero integrand needs `β_c(y)W♭(y) ≠ 0`: `y` reduced and in the cut at each place, so boxed; same for `γ_∞⁻¹y` | holds | none |
| 4.2 (sample): `β⁰_c` is a cutoff of AdelicUnitary §1.1; "stable" restated | `H = 𝖴⁰_c(M)`, counting measure | `∫_H β(h·y)dν = Σ_u β⁰_c(u_∞y) = 1`; counting measure on a countable group is s-finite, inversion-invariant; `u = 1` or `u′ = 1` gives one-sided invariance | holds | none |
| 4.3 (b), first clause, route | `τ = 1/2`; `ϱ = 0, 1` | `τ + τ̄ = 1`; `det J_T = ±N`, a unit of `𝔸_f` and of `E`; `τβ − conj(τβ) = (τ + τ̄)β = β`; `ϱ = 0`: `𝖴 = 1` | holds; "polynomials" loose | C03 |
| 4.3 (b), second clause | `x ∈ 𝖴(𝔸_f)`, `y ∈ G(𝔸_f)` | `U = 𝖴(𝔸_f) ∩ yK(M)y⁻¹` open, contains 1; rational `u ∈ xU` gives `y⁻¹x⁻¹uy ∈ K(M)`, as stated in (b) | holds | none |
| 4.3, standard reading | `ϱ = 1`; `ϱ` odd | `dim_{E⁺}𝖴 = ϱ(2ϱ + 2k + 1)`: `2k + 3` for `ϱ = 1`; odd, while `Res_{E/E⁺}` has even dimension | wording wrong | C01 |
| 5.4 route: `E/E⁺` unramified at finite places | `5040 = 2⁴·3²·5·7` | prime-to-`p` parts 315, 560, 1008, 720, 5040, all `> 2`, so `−1 ≢ 1`; `E = E⁺(ζ)`, base change of an unramified extension | holds | none |
| 5.4 route: `∏_v\|v(ϖ)\| = rd_E^f = \|d_{E⁺}\|` | DivisibilityOfThetaDerivatives §1.1 (c) | `∏_{v∈Φ}\|v(ϖ)\|² = \|N(ϖ)\| = \|disc E\| = rd_E^{2f}`; unramified: `\|disc E\| = \|d_{E⁺}\|²` | holds | none |
| 5.4 route: ratio and telescoping | HermitianFormsAndLattices §6.4 (b), `n = l`, `d = f` | `\|d_F\|^{(2l−1)/2}((l−1)!/(2π)^l)^f = (rd_E^{l−1/2}(l−1)!/(2π)^l)^f = 1/∏_v sph_l(v)`; product gives `(∏fr_v)mass_r = N^{kf}mass_k∏L` | holds | none |
| 5.4 route: `\|log L(s, η^s)\| ≤ 2f/2^s`, `s ≥ 3` | `s = 3, 4` | `ζ(3) − 1 = 0.2021 ≤ 0.25`; `ζ(4) − 1 = 0.0823 ≤ 0.125`; `2^{−s} + 2^{1−s}/(s−1) ≤ 2^{1−s}` for `s ≥ 3` | holds | none |
| 5.4 (a), final bound | `x = 2^{600}`, the least allowed | log of left/right `≤ 2f/2^k + 4f/N^k ≤ 6f/2^k`; `log₂(12fb⁹) ≤ 3.6 + 7200 + 9·64/ln 2`, `k ≥ e^{−2}2^{3000}`; `e^y ≤ 1 + 2y` on `[0, 1]` | holds | none |
| Origin and method paragraph: in Layers 1–5 only 4.3 and 5.4 have a Proof route | search of the README | `*Proof route:*` at lines 998 and 1513, then only in Layer 6 | holds | none |
| Headlines 4.15 (sample), 5.6, 5.7 | `Suggested.lean`, unchanged | docstring names all three as not statable: no unitary group of a hermitian space over a number field with adelic points, no automorphic forms at the pins | unchanged | none |

- Source locators checked against the text: none. The changed passages add no published locator, and every `[ShortProof]` locator could not be read (below). Of the sampled targets, 2.1, 3.3 and 4.2 are changed and 4.4 is affected, and were checked above against the roadmap sections they cite; 1.4, 3.11, 3.12, 4.5, 4.11, 4.15, 5.1, 5.3, 5.5, 6.1 and 6.4 lie in untouched, unaffected text.
- Library declarations opened at the pins: Mathlib `Matrix.gram` and `Matrix.posSemidef_gram` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`), `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`); Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`), `DenseRange (algebraMap K (FiniteAdeleRing R K))` for a Dedekind domain `R` with fraction field `K`.
- Cross-roadmap citations resolved: 16. On main: HermitianFormsAndLattices §5.5, §6.4 (b) and Conventions (`L(k, η^k)`); AdelicAlgebraicGroups §4.2; GanGrossPrasadUnitaryGroups §1.1; AutomorphicFormsOnReductiveGroups §0.6; BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a. At this head: DivisibilityOfThetaDerivatives §1.1 (a), (b), (c); HolomorphicDiscreteSeriesOfUnitaryGroups §2.1, §2.3, §4.1 (c); AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; ThetaLiftChainsAndTheSeesawIdentity §2.4; OneSidedPrimeSumBoundsAndAdmissibleData §3.2, §3.3.
- The roadmap as a record: the headings of the README at the merge base and at the head are identical (Layers 1–6, every section); the lettered statements 4.3 (a)–(d) and 5.4 (a), (b) are kept word for word; no completed item is reduced to a name.
- Supplier order: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing, so the one-tactic probe and the `#check @name` comparison had nothing to act on. No file outside `TauCetiRoadmap/ShortGRH/` is changed by the pull request.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, HolomorphicDiscreteSeriesOfUnitaryGroups (on main, revised by this pull request), BesselPoincareSeriesAndGramBounds (open). Objects the change touches and their owners: Heisenberg elements and the factorisation of `𝖴`, HolomorphicDiscreteSeriesOfUnitaryGroups §2.3; ratios of masses, HermitianFormsAndLattices §6.4 (cited by this roadmap and by BesselPoincareSeriesAndGramBounds alike); cutoffs, AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; filling data, terms and near terms, this roadmap (RemainingAndMainTermsOfSecondMoments lists them as not owned there). Nothing shared.
- Pull request text: title, "What changes", "What does not change" and the dependency paragraphs read against this folder's change. The folder is rightly absent from the table of sections citing a general roadmap for the first time (HermitianFormsAndLattices, GanGrossPrasadUnitaryGroups and AutomorphicFormsOnReductiveGroups were cited before; AdelicAlgebraicGroups §4.2 is named in a standard reading only); no section or lettered statement is removed; `Suggested.lean` is unchanged. Nothing contradicted. The downstream-use check was not run (a review of the change).

Source independence: changed passages only; 11 changed passages compared (the overview sentence, Conventions, 2.1, 2.2, 3.1 twice, 3.3, 4.2, the method line and proof route of 4.3, the proof route of 5.4) with 0 source texts: they cite roadmap sections and library declarations only, and none reproduces a source's wording. Largest share of the locators: `[ShortProof]`, nearly all, not read. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer 6 places the route in standard theory: Hecke algebras, Bessel models (Gan–Gross–Prasad), cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999), Poincaré series (Petersson 1930; Godement 1958). The change adds the mass formula for hermitian lattices and unipotent strong approximation. Rests on the README's Summary, origin lines and References.

## Not verifiable

- `[ShortProof]` (the repository `lsernau/grh-lean` on GitHub, README References): not among the places sources may be read from here, so the changed method line of 4.3 (how `[ShortProof]` proves the density of `𝖴(E)`) and the `[ShortProof]` locators of the sampled sections were not checked against the code.
- Petersson (1930), Math. Ann. 103 (origins of 4.9, 4.10, 5.1, 6.4; untouched text): no legal copy was read.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is `[ShortProof]`, the formal-proof repository `lsernau/grh-lean` (README, References), not a refereed publication; the README's Summary (line 3) says the argument proves the Riemann hypothesis for Dirichlet L-functions.
- Licence: the licence of `lsernau/grh-lean` was not read.
- Not tested: `[ShortProof]`, the source with the largest share of the locators, was not read; neither its wording nor its file arrangement was compared with the roadmap.
