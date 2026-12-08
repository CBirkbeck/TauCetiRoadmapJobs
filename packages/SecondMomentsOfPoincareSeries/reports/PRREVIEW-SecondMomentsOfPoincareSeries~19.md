# Review of SecondMomentsOfPoincareSeries (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 509 changed lines since `c5393aa`. Accepted: the change was read in full, and in particular the part new since the previous review, which makes the double-coset ring `𝕋` of the Hecke pair `(J^M, G^M)` the Hecke algebra away from the level from 2.1 on (2.1, 2.1a, 2.2, 2.4, 6.1, 6.2) and takes the integrals over `𝖴\G₁` against the quotient measure (3.1, 4.8); each changed statement was recomputed and each new supplier citation resolved, and no finding results. There is no small correction and one format note, carried over on untouched text; one question for the author concerns the description. For the human reviewers: 6.1 is now an index, by their decision on the Hecke algebra, and the scope question about `[ShortProof]` stays with them.

## N01 — Untouched text: four origin lines cite Petersson (1930) without a section or page

Carried over, in text the change does not touch: the origins of 4.9 (line 1200), 4.10 (line 1233), 5.1 (line 1425) and 6.4 (line 1834).

## Questions for the author

- Does the description say that 6.1 of this roadmap no longer has its statements (a)–(c) and its *Needs* line, and that 2.1, 2.2, 3.1 and 6.2 change suppliers? At this head 6.1 is an index; 2.1 and 2.2 gain AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 on their *Needs* lines, 3.1 gains its §1.1, 6.2 exchanges 6.1 and §8.4 (a) for 2.1a and §1.4 (b), and §7.1 (the universal level algebra), §8.4 and AutomorphicFormsOnReductiveGroups §0.6 are no longer needed by any section. The paragraph of the description on this roadmap names 4.3 (b) and 5.4 (a) only, as far as it could be read; the section "The six further changes of the reviewers' list", to which the description points for the Hecke algebra and quotient integration, lies in the part of the description that was not available to this review. If that section names these changes, nothing is needed.

## Previous findings

- The previous review, of `803f4cc`, had no finding (no R-numbered remark). Its small correction and format note:
- C01 (the description named no change to this roadmap) — repaired, as far as the description could be read: it now has a paragraph "SecondMomentsOfPoincareSeries 4.3 (b) and 5.4 (a) have *Proof routes*", which names HolomorphicDiscreteSeriesOfUnitaryGroups §2.3, the Tau Ceti declaration on the *Needs* line of 4.3 and AdelicAlgebraicGroups §4.2; the paragraph is cut off in the copy read, after the first words on 5.4 (a).
- N01 (Petersson (1930) without a locator) — not repaired: kept above as a format note on untouched text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.1: `𝕋 = ℋ(G^M, J^M; ℂ)` as the subalgebra of `ℋ(G_f, J_M)` vanishing off `G^M·J_ch` | `g = 1`; no chosen place; coset counts | `J^M ↦ J_M`, unit to unit; `J_MgJ_M = J^MgJ^M × J_ch`, so `#(J_MgJ_M/J_M) = #(J^MgJ^M/J^M)·1`; product formula `∑_{zK} h(z)h′(z⁻¹y)` same sums | holds | none |
| 2.1: elements of `ℂ[G^M]` preserving `J_M`-fixed vectors are `𝔄(G^M, J^M)` | both inclusions | ⇒: extend a `G^M`-representation trivially on `G_ch`, `W^{J_M} = W^{J^M}`; ⇐: `a` commutes with `J_ch`, preserves `W^{J^M} ∩ W^{J_ch}` | holds; supplier §1.4 (b) states the equivalence used | none |
| 2.1a (a), (b), (d) on `𝕋` | `𝔱` a polynomial in the `T_{w,i}` | `(𝔱𝔱′)_V = 𝔱_V𝔱′_V` by supplier §1.4 (a); `G^M` commutes with `G_ch`, so with lifts of `Ḡ` | holds | none |
| 2.2 method: `𝔱_V e_c` is the operator of `𝔱 ∗ ε_c` | order of the product; invariance of `𝔱` | §1.4 (a): `π(m ∗ h) = π(m)∘π(h)`, so `π(𝔱 ∗ ε_c) = 𝔱_V∘e_c`; `π(ε_c)v = ∑_{k} coeff(red k)·π(k)v = e_c v`; `𝔱` bi-invariant, so §7.2 applies; §7.13 asks `h ∈ ℋ(G_f, K)` cuspidal at a split place | holds | none |
| 2.4 (a): `p = #(J^MγJ^M/J^M)⁻¹·J^MγJ^M` | `γ ∈ J^M`; the variant without the factor | `γ ∈ J^M`: `p = 1`, both sides `⟨z, y⟩`; in general `⟨z, k_jγy⟩ = ⟨k_j⁻¹z, γy⟩ = ⟨z, γy⟩`, mean over `n` cosets; without the factor: `n⟨z, γy⟩` | holds | none |
| 2.4 method: the mean of the `kγ` has coset function `p` | cosets of `K ∩ γKγ⁻¹` in `K` | the `kγK` are the `n` distinct cosets of `KγK`; coset function `(1/n)·1_{KγK} = p` | holds | none |
| 3.1: `∫_{𝖴\G₁}` against the quotient measure | hypotheses of supplier §1.1, first case | `𝖴` closed, unipotent, so unimodular; `G₁` real reductive, unimodular, second countable; non-example: a Borel subgroup is not unimodular | holds | none |
| 4.8, standard reading: `vol(𝖴_c(M)\𝖴_∞) = ν` | `ℤ ⊂ ℝ`, `β = 1_{[0,1)}`; 4.6 (d) with `a(u) = β⁰_c(u_∞y′)` | toy: `∑_n β(n + x) = 1`, `∫β = 1 = vol`; coset sums of `a` over `𝖴⁰_c(M)u` are `1` (cutoff at `u_∞y′`), so `∑_u β_c(u_∞y′) = 1`; §1.1 (g) (ii) with `F̄ = 1` | holds | none |
| 6.1 (index): `J^MgJ^M` acts as `v ↦ ∫_{J^MgJ^M} π(g′)v dg′` | `vol(J^M) = 1` | `∫ = ∑_j ∫_{b_jJ^M} π(g′)v dg′ = ∑_j π(b_j)v` | holds | none |
| 6.2 (a) and (H) on `𝕋` | the unit; lifts of `Ḡ` | `1_{J^M}` acts as the identity, trace `= dim`; `(𝔱ⁿ)_V = (𝔱_V)ⁿ`; `k` normalises `J_M`, so `1_{kJ_M}` is left invariant, in `ℋ(G_f, J_M)` | holds | none |
| 4.3 (b) route (density of `𝖴(E)` in `𝖴(𝔸_f)`) | `τ = 1/2`, skew `β` | `τβ − conj(τβ) = (τ + τ̄)β = β`; entries polynomial in coordinates, conjugates and `β_a`; `E` dense in `𝔸_f` by the Tau Ceti declaration | holds | none |
| 5.4 (a) route | inertia in `ℚ(ζ_5040)`; `s ≥ 3` | `5040 = 2⁴·3²·5·7`; prime-to-`p` parts `315, 560, 1008, 720`, all `> 2`, so `−1` not in inertia; `ζ(s) − 1 ≤ 2^{−s} + 2^{1−s}/(s − 1) ≤ 2·2^{−s}`; `2f/2^k + 4f/2^k = 6f/2^k`, `exp(t) ≤ 1 + 2t` for `t ≤ 1` | holds | none |
| 2.2, standard reading: `k − 1` consecutive entries | count of `k/2 − 1, …, 1 − k/2` | `(k/2 − 1) − (1 − k/2) + 1 = k − 1` | holds | none |

- Downstream use: 2.2 and 2.3 (equal traces and equal dimensions of eigenparts of good forms, used by DeterminantsOfThetaLiftChains through §2.1a, §2.3, §2.4), 5 clauses: `𝕋` and `𝔱_V` → 2.1 with AdelicUnitaryGroupsAndAlgebraicModularForms §1.4; good forms and `e₀` → ThetaLiftChainsAndTheSeesawIdentity §2.5, §2.7; the gap `Δ` → 2.1; cuspidality of `𝔱 ∗ ε_c` → AdelicUnitaryGroupsAndAlgebraicModularForms §7.2; comparison of traces → its §7.13. `Suggested.lean` states nothing (no carrier at the pins, as its docstring says); it is unchanged.
- Source locators checked against the text: none. The changed passages add no published locator; of the seeded sample, 2.1, 2.3, 3.1, 4.8 and 6.1 lie in changed passages, and their only locators are roadmap sections (resolved) and `[ShortProof]` declaration names (not read).
- Library declarations opened at the pins: 5. Mathlib `HeckeRing` (`Mathlib/NumberTheory/HeckeRing/Defs.lean`), `Matrix.gram` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`), `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`); Tau Ceti `HeckeCosetModule.mul` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean`) with `HeckeCosetModule.instRingHeckeRing` (`TauCeti/NumberTheory/HeckeRing/Associativity.lean`), and `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`).
- Cross-roadmap citations resolved: 12. At this head: AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 (quotient measures, cutoffs, (e), (g)), §1.4 ((a), (b), In standard terms), §7.2, §7.13, §8.4 (an index there too); the family index's list of index sections names §6.1 of this roadmap. On main: AdelicAlgebraicGroups §4.2, HermitianFormsAndLattices §5.5 and §6.4, SmoothRepresentationsOfLocalGroups §SR.1.2 and §SR.1.3, AutomorphicFormsOnReductiveGroups §0.6 and §3.5, GanGrossPrasadUnitaryGroups §1.1, FiniteReductiveGroups §5.2 and §5.7.
- The roadmap as a record: six layers at the merge base and at the head, no heading removed, added or retitled. 2.1 defines `𝕋` in place of the algebra of families of operators, and 6.1 keeps its number and title and no longer has statements (a)–(c): by the human reviewers' decision (below). Their content is at this head in AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (b) (the map `a ↦ a ⋆ 1_K` onto the Hecke algebra and the action through it), in 2.1a (a) (`T_{w,i}` as the double coset of `d_{w,i}`) and in the text of 6.1 (the integral formula). No README of the family and none on main cites 6.1 (a), (b) or (c), and the removed notation appears in no other roadmap of the pull request.
- Supplier order: `depcheck: 45 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares no theorem, so the one-tactic probe and the `#check @name` comparison had nothing to act on. The pull request changes no file outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, HolomorphicDiscreteSeriesOfUnitaryGroups (both on main, revised by this pull request) and BesselPoincareSeriesAndGramBounds (open); nothing shared: the Hecke algebra of a Hecke pair and quotient measures by cutoffs are owned by AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 and §1.1 and cited here, and BesselPoincareSeriesAndGramBounds takes its quotient measures from AnalyticNumberTheoryPartII §5.3k.

Source independence: changed passages only; 6 changed passages compared (2.1, the method of 2.2, 2.4 (a), the measures of 3.1, the standard reading of 4.8, 6.1) with 0 source texts: they cite roadmap sections and library declarations only, and none reproduces a source's wording. Largest share of the locators: `[ShortProof]`, nearly all, not read. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer 6 places the route in standard theory: Hecke algebras of Hecke pairs (Shimura 1971, through the supplier), Bessel models (Gan–Gross–Prasad), cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999), Poincaré series (Petersson 1930; Godement 1958). Rests on the README's Summary, origin lines and References.

## Not verifiable

- `[ShortProof]` (the repository `lsernau/grh-lean` on GitHub, README References): not among the places sources may be read from here; the declaration names of the sampled sections 2.1, 2.3, 3.1, 4.8 and of the other sampled sections were not checked against it.
- Petersson (1930), Math. Ann. 103 (origins of 4.9, 4.10, 5.1, 6.4; untouched text): no legal copy was read.
- The pull request's description after the first words of its paragraph on 5.4 (a) of this roadmap: not available to this review.

## Source issues

- none

## For the human reviewers

- Decision applied (double-coset ring as the Hecke-algebra interface): 2.1 defines `𝕋` as the Hecke algebra of `(J^M, G^M)`; 6.1 keeps its number and title as an index, its former (a)–(c) now AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (b) and 2.1a (a).
- Decision applied (quotient measure from the outset): 3.1 takes `∫_{𝖴\G₁}` against the quotient measure; the cutoff computation of 4.8 (a) is kept and read as a covolume.
- Scope: the route's principal source is `[ShortProof]`, the formal-proof repository `lsernau/grh-lean` (README, References), not a refereed publication; the README's Summary says the argument proves the Riemann hypothesis for Dirichlet L-functions.
- Licence: the licence of `lsernau/grh-lean` was not read.
- Not tested: `[ShortProof]`, the source with the largest share of the locators, was not read; neither its wording nor its file arrangement was compared with the roadmap.
