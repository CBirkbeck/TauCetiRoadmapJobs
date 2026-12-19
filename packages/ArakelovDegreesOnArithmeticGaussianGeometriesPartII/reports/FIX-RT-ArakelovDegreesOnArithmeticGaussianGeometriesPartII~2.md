# Repair of RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII, round 2 (passes a and b)

Both passes accepted the roadmap with no finding. Pass a has three small corrections (C01–C03) and one format note (N01). Pass b has two small corrections (C01, C02) and one format note (N01). 2a/C01 and 2b/C01 are the same item, and so are 2a/N01 and 2b/N01; each pair is settled once below. I checked every item against the suppliers at their open heads, CATZeroSpaces on main, the pinned Mathlib and the cached AAC26 files. Every item holds and was applied. Only README.md changed. `Suggested.lean`, `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are untouched.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2a/C01, RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2b/C01 (small correction) — applied

New bullet under `### From Mathlib`. It names `isCompact_setOfPred_finiteMeasure_le_of_compactSpace` and `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen` (Prokhorov.lean; the latter needs a normal space and an inner regular limit, both given by [−c, c]²), `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto` (Portmanteau.lean, valid along every filter), `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto` (FiniteMeasure.lean) and `IsCompact.ultrafilter_le_nhds` (Compact.lean). It ends "used in 1.6".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2a/C02 (small correction) — applied

- 3.2: *Needs:* gains ArakelovDegreesOnArithmeticGaussianGeometries §§1.1 and 1.2; the statement says where ldef_r and jdef_r are defined.
- 8.1 gains 2.7, 3.1, 6.1, 6.3.
- 6.2 gains "ContinuousRankLatticesAndFiltrations §8.2 in a Check" (and a contracts line).
- Same pattern, by script: 7.2 gains "6.3 in a Check", 8.2 gains 2.5.
- Dependencies follow.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2a/C03 (small correction) — applied

7.1(b), *Conjugation*: the citation of EntropyProfilesAndGaussianModels §2.4(b), whose (b) needs an injection of all coordinates, is gone. σ is built directly: richness gives each coordinate of I ∖ J a distinct same-size coordinate outside I ∪ J ∪ S ∪ T, and σ exchanges them. Its renaming still comes from §2.4(a). Nothing else cites §2.4(b).

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2a/N01, RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2b/N01 (format note) — applied

Route of 3.2: "by 13.3(c) there" → "by LatticeSystemsWithRealScalingAndPlaces §13.3(c)", and "the bracket of §13.1 there" → "the bracket of LatticeSystemsWithRealScalingAndPlaces §13.1". The same pattern was in the Layer 3 Dependencies: "and the Conventions there" → "and its Conventions". A grep for "there" finds no other shorthand on a *Needs:* line or in a Dependencies paragraph.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2b/C02 (small correction) — applied

8.2, *The place*: "Λ … restricted to B" → "Λ is the map of LatticeSystemsWithRealScalingAndPlaces §11.4, which takes its values in B". Three named difficult steps:

1. P contains o, closed under shifts, sums, intersections.
2. B closed, convex, nonempty (LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1, 2.2; CATZeroSpaces §2.1).
3. Λ maps into B (ContinuousRankLatticesAndFiltrations §6.4(a)).

*Needs:*, Dependencies, contracts updated.

## Evidence

- **2a/C01, 2b/C01.** All five declarations are at the pin:
  - Prokhorov.lean line 70, `isCompact_setOfPred_finiteMeasure_le_of_compactSpace` `[CompactSpace E] (C : ℝ≥0)`;
  - line 323, `apply_le_of_tendsto_of_isOpen` `[NormalSpace E] … [NeBot f] … [Measure.InnerRegularCompactLTTop μ]`;
  - Portmanteau.lean line 278, `limsup_measure_closed_le_of_tendsto` `{L : Filter ι}`, any filter;
  - FiniteMeasure.lean line 725, `tendsto_iff_forall_integral_tendsto`;
  - Compact.lean line 144, `IsCompact.ultrafilter_le_nhds`, an alias of `isCompact_iff_ultrafilter_le_nhds`.
- **2a/C02.** ArakelovDegreesOnArithmeticGaussianGeometries is read at its open head.
  - The opening of its Layer 1 defines ldef_r(t, S) = rel_T(r(tS), t·r(S)) for matrices over A and M over an A-algebra. §1.2(b) defines jdef_r for mass 1. Both cover 3.2, which has mass 1.
  - Its own supplier contracts already said "1.1, 1.2 … used in 2.4 and 3.2", so no new supplier and no new edge.
  - ContinuousRankLatticesAndFiltrations §8.2 is "Superadditivity of integrated degrees" at its head.
  - The script (scratch) checks each section's in-roadmap ids against its *Needs:* line. On the old README it found 7.2 → 6.3 (a Check), 8.1 → 2.7, 6.3 and 8.2 → 2.5. 3.1 and 6.1 enter 8.1 through D and sci_ℓ, as the review says. After the edit it finds nothing.
  - A second script compares every *Needs:* line with its Dependencies sentence: all 31 sections agree.
- **2a/C03.** EntropyProfilesAndGaussianModels §2.4 at its head: "(b) Let ι : N → N be a size-preserving injection and I finite. Then ι restricted to I extends …". The injection is global, as the review says. The new construction:
  - σ is a product of disjoint transpositions of same-size coordinates, so it is size-preserving.
  - It moves only (I ∖ J) ∪ σ(I ∖ J), a finite set, so §2.4(a) applies.
  - σ(I ∖ J) is disjoint from I ∪ J ∪ S ∪ T, so every later step of the bullet holds (recomputed in the table below).
- **2b/C02.** LatticeSystemsWithRealScalingAndPlaces §12.2 at its head requires B closed, geodesically convex and nonempty, and Λ to map *into* B. §11.4(c) defines Λ on the L² filtrations of 𝔏 with values in X. So "restricted to B" could not be read, and both facts are theorems.
  - The source proves them in AAC26, LDP/WordMatrices/Points.lean (AAC26 file of that name, lines 43–51 for the points, their closure under ⊔, ⊓ and shifts and the closed convex nonempty closure; lines 81–106 for Λ(y) ∈ B). That file is already the README's locator for B.
  - The new inputs exist and state what is used, each read at its current text:
    - LatticeSystemsWithRealScalingAndPlaces §1.5(a): meets and joins of L² points, with integrands bounded;
    - §2.1(a): M_τ is the least upper bound of the P_s, between F ⊓ G and F ⊔ G;
    - §2.2(b): M_τ is the geodesic point;
    - CATZeroSpaces §2.1 on main (Busemann convexity);
    - ContinuousRankLatticesAndFiltrations §6.4(a) (density of finite-step filtrations);
    - EntropyProfilesAndGaussianModelsPartII §6.3(2), (3).

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.2, the defects named | t = 1; t = 0; S ⊆ S′ | ldef_r(1, S) = rel(r(S), r(S)) = 0; ldef_r(0, S) = rel(r(0), 0) = 0; jdef_r(S, S′) = rel(r(S′), r(S) + r(S′)) = rel(r(S′), r(S′)) = 0 | agrees with the Checks of 3.2 and ArakelovDegreesOnArithmeticGaussianGeometries §1.2(b) | sentence added |
| 7.1(b), new σ | I ∖ J = {a}, T ∋ a, choice a′ ∉ I ∪ J ∪ S ∪ T; I ⊆ J; an alphabet with a single coordinate of size 3 in I ∖ J | σ = (a a′): σ(T) = (T ∖ {a}) ∪ {a′}, σ(T) ∩ (I ∖ J) = ∅; s moves {a, a′}, disjoint from J and from S ∖ (I ∖ J); I ⊆ J gives σ = id, s = 1; no a′ exists without richness | true; the hypothesis "rich" is used exactly here | route rewritten |
| 8.2 (1), P ∋ o | φ = 0; φ > 0, E = ⌈exp(φ·s_J)⌉ | sh_0(o) = o since e_J(0) = 1; sh_(−φ)(o) = (1, W, (1/E)) ≤ o with g = (1/E): t′ − t·g = 1/E − 1/E = 0, entry 1/E ≤ 1 ≤ exp(η·s_J) | true | — |
| 8.2 (2), convexity | ℝ¹ shift lattice (LatticeSystemsWithRealScalingAndPlaces §2.1, Checks), F = 0, G = 1, τ = 1/2 | P_s = min(s/2, 1 − s/2), maximal 1/2 at s = 1 = M_(1/2) = (F + G)/2; P_0 = 0 = F ⊓ G; finite joins max over finitely many s reach 1/2 | true | — |
| 8.2 (2), closure step | geodesics γ, σ with ends F_n → F, G_n → G | d(γ_n(τ), γ(τ)) ≤ (1 − τ)·d(F_n, F) + τ·d(G_n, G) → 0 | true (CATZeroSpaces §2.1) | — |
| 8.2 (3), Λ into B | y = const_0; y = const_c | terms scale_(−β)(o) for β ≤ 0, largest at β = 0, LUB o = Λ(const_0) = U(o) ∈ P; for const_c the term at β = c is scale_(−c)(o) = shift_c(o) = U(sh_c(o)) by EntropyProfilesAndGaussianModelsPartII §6.3(3), = Λ(const_c) by LatticeSystemsWithRealScalingAndPlaces §11.4(c) | true | — |
| 8.1, *Needs:* 6.3 | R = δ in the bound of pl | pl ≥ −24·log 24·δ·log 2, which is 6.3 at C = 24·log 24 | true | — |
| 6.2, Check citing ContinuousRankLatticesAndFiltrations §8.2 | e = 0, w = 0, χ supermodular with χ(0) = 0 | §8.2: ID(x) + ID(y) ≤ ID(x ∗ y) for finite-step x, y with values in a sublattice P | the cited section states it | — |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.1 and 1.2 | open head | yes | ldef_r in the opening of its Layer 1 (before 1.1), jdef_r in 1.2(b), mass 1 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§13.1 and 13.3 | open head | yes | the two route citations now written in full; already on the *Needs:* line |
| 6.2 | ContinuousRankLatticesAndFiltrations §8.2 | open head | yes | superadditivity of integrated degrees, in a Check |
| 7.1 | EntropyProfilesAndGaussianModels §2.4 | open head | yes | (a) only: σ moves a finite set |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1 and 2.2 | open head | yes | meets and joins of L² points; M_τ as least upper bound of shifted meets; geodesic points |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §§11.4 and 12.2 | open head | yes | Λ with values in X; a place needs Λ into a closed convex nonempty B |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | open head | yes | (2) U(o) = o, (3) U(sh_ϑ x) = scale_(−ϑ)(U(x)) |
| 8.2 | ContinuousRankLatticesAndFiltrations §6.4 | open head | yes | (a) density of finite-step filtrations |
| 8.2 | CATZeroSpaces §2.1 | main | yes | Busemann convexity |

The other citations of these sections are unchanged and were checked by both passes.

## Checks

- **Elaboration.** `lake env lean` on packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/Suggested.lean, run from the content checkout: exit 0. There are no errors and four `declaration uses 'sorry'` warnings, one for each of the four headline theorems. The one Tau Ceti import, `TauCeti.InformationTheory.LabelEntropy`, already had its object file. The file is unchanged this round, so no binder can have moved. The elaborated types are those in the worker's signatures list (86 declarations, none with a lost section binder), and no `#check` pass was needed.
- **Dependency check** (the brief's command):

      depcheck: 48 roadmaps, 170 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. Every new citation is of a supplier the README already had: CATZeroSpaces on main; LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModelsPartII and ArakelovDegreesOnArithmeticGaussianGeometries earlier in the merge order.
- **Scratch gate** (README, Suggested.lean and metadata.toml in a scratch repository): every counter is 0 and the result is OK, both for the old README and for the new one.
- **Citations.** `roadmaps resolve` gives the same two leads as before:
  - ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2/5.3. Both are board packages, read there by both passes.
  - No Lean name is unresolved.

## For the maintainer

- The questions in pass b need no change:
  - (1.6) The README's source note is accurate. LDP/WordMatrices/SignIdentityWittVectorCondition.lean defines the limit by applying a lemma of the source's ultraproduct structure (AAC26, that file, line 26). That lemma is stated in another AAC26 file, which is not in the cache. 1.6 is proved here from ContinuousRankLatticesAndFiltrations and Mathlib, so its hypotheses do not depend on that lemma.
  - (8.2 (v), (vi)) These steps stay outlined, as the Conventions declare.
- The criterion behind step (2) of *The place* is not made a target here, because the route of Layer 8 is declared outlined. The criterion: a family of points closed under sums, intersections and shifts has a closed convex closure.
- Ownership: this round adds no statement or target, only citations of existing owners, so no ownership question arises.
- No name another roadmap cites changed. No supplier addition changed.
