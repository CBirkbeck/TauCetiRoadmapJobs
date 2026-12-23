# Review of SchemeAndStackFoundations (pull request #8268 at 8aaf129)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 260 changed lines since `64174d6`. These are six new sections at the ends of Layers 0, 2, 3 and 4, and nothing is removed or renumbered. I recomputed every statement and every Check in them (§0.32, §2.26, §2.27, §3.9, §3.10, §4.26), and each holds as stated. §4.26 also holds when the characteristic divides the rank, a case that Lieblich's published form excludes. There is no finding. Accepted with five small corrections and one format note, none of them blocking: five of the new ids are also taken by other open pull requests; §4.26's *Needs:* line does not name the determinant; a remark in §2.26 implies more generality than there is; §3.10 points to the wrong §3.2 target; and §3.10 could be stated over a separably closed field. Nothing is left for a human to decide.

## C01 — Five of the new ids are also added, with other subjects, by other open pull requests

Other open pull requests that extend this roadmap use the same ids. §0.32 is also taken by #7685, #7690 and #7710. §2.26 is also taken by #7673, #7685, #7710, #8015 and #8224. §2.27 is also taken by #7685, §3.9 by #8224, and §4.26 by #7690 and #7915. Whichever of each pair merges second renumbers its addition and its citations.

## C02 — §4.26's statement uses the determinant of a vector bundle, but its *Needs:* line does not name the determinant

The statement (README lines 9330–9341) turns on `det E` and `det E′` for vector bundles on `Z` and `Z′`. The *Needs:* line (line 9359) lists only §2.2, §4.1, `Matrix.det` and `Matrix.trace`. `Matrix.det` gives local determinants, not the determinant line bundle. So anyone scheduling from that line would miss the carrier. At the pin, the carrier is Tau Ceti's `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.det`, in `TauCeti/AlgebraicGeometry/VectorBundle/Determinant/LocallyConstantRank.lean`, the convention §3.3 takes through AlgebraicVectorBundles Layer 3. Adding that name to the *Needs:* line is enough.

## C03 — §2.26's "with no separatedness hypothesis" suggests a reach beyond separated schemes that the statement cannot have

Every scheme with an ample invertible sheaf is separated (Stacks, Lemma 28.27.8, tag 09MP), and *exists_unitLocus_cover* assumes one. So "with no separatedness hypothesis" (line 6747) and "no separatedness is used" (line 6781) are true only of the argument. A reader could take them to mean that the Čech computation reaches non-separated `Z`. One possible wording: "`Z` is separated (Stacks, Lemma 28.27.8 (09MP)), but the argument does not use it". The two clauses could also simply be dropped.

## C04 — §3.10's route cites the wrong §3.2 target for the vanishing of `H¹` above degree `2g − 2`

Line 7429 justifies the vanishing of every `H¹(L_i ⊗ A)` by "(§3.2, `lineBundle_degree_bounds`)". In §3.2, `lineBundle_degree_bounds` is a different statement: global generation for degree at least `2g`, and very ampleness for degree at least `2g + 1`. The vanishing for degree above `2g − 2` is what §3.2 records as Tau Ceti's `InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`, which §3.10's own *Needs:* line already names. Citing that declaration in place of `lineBundle_degree_bounds` fixes the pointer.

## C05 — §3.10 holds over a separably closed field, the generality of the Tau Ceti result it is compared with

The section assumes `k` algebraically closed, yet it compares itself with Tau Ceti's `exists_groundField_twist_step`, which assumes only `IsSepClosed k` (`TauCeti/AlgebraicGeometry/Curves/NonspecialTwist.lean`). The route works over any separably closed `k`. On a smooth curve over such a field the `k`-points are dense and infinite. So a starting line bundle `O(eP₀)` exists, and the point `P` outside the finitely many base loci can be chosen `k`-rational, which keeps `deg A(−P) = e − 1`. Stating the section for separably closed `k` would match its comparison; this is optional, since the consumer needs only the algebraically closed case.

## N01 — The title and the name *exists_unitLocus_cover* say "unit locus", while the statement says "non-vanishing locus" for `Z_(s_i)`; one term would do.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.32 factorisation, existence and uniqueness | `Y = Spec k[τ]/(τ^j)`, `Z` the point, `j ≤ p^a` | `F_a(Σ c_m τ^m) = c₀^(p^a)` since `τ^(p^a) = 0`; `ρ = Spec(c ↦ c^(p^a))`; `ρ ∘ i = F_a^Z` | holds; first Check true | none |
| 0.32, exponent | `j = p^a + 1`; `a = 0` | `τ ↦ τ^(p^a) ≠ 0`, no factorisation; `a = 0` forces `I = 0`, `ρ = i⁻¹` | Checks 2 and 3 true | none |
| 0.32, `ρ` universal homeomorphism | `i ∘ ρ = F_a^Y`, `ρ ∘ i = F_a^Z` | route via 0.23: integral and universally injective (from `i ∘ ρ`, `i` separated), surjective (`i` injective); also Tau Ceti `isUniversalHomeomorphism_of_comp_eq_iterateFrobenius` | holds | none |
| 0.32 vs Tau Ceti | `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` | affine, `I² = 0`, `n > 0` ⇒ `s^(p^n) = 0` | "affine case" claim true; general case absent at pin | none |
| 2.26 general position | `𝔽₂`, `ℙ¹`, `O → O(1)`, points `(0:1)`, `(1:0)`, `(1:1)` | `H⁰ = {0, x, y, x+y}`; `x`, `y`, `x+y` vanish at those points | no bijective map: Check true, infinite `k` needed | none |
| 2.26 general position, route | `k` infinite, `r = 0`, `μ = 0` | `P_i ≠ 0` since some `κ(z_i)`-combination is invertible; `k`-basis split gives `Q_i ∈ k[c]`; `∏ Q_i` has a non-root (`MvPolynomial.funext`); `r = 0` trivial | holds | none |
| 2.26 unit-locus cover | `ℙ²`, `A = O(1)`, `δ = 2` | `x₀, x₁, x₂` cover; `(f, g)` of height `≤ 2 < 3` in `k[x₀,x₁,x₂]` ⇒ common zero | needs `δ + 1 = 3`; Check true | none |
| 2.26 unit-locus cover, route | dimension count; intersections | components of `W_(m+1)` are proper closed subsets of components of `W_m` ⇒ `dim W_m ≤ δ − m`; `Z_(s_i) ∩ Z_(s_j) = D(s_j/s_i)` in affine `Z_(s_i)` | holds; ample ⇒ separated (Stacks 09MP) | C03 |
| 2.27 filtration | `0 → O → O(P) → κ(P) → 0` on an elliptic curve | `h¹(O) = 1`; `h⁰(O(P)) = 1`, section vanishes at `P` | hypothesis fails, conclusion fails: Check true | none |
| 2.27 restriction | `V(t²) ⊂ 𝔸¹ × ℙ¹`, `O(1)` | layer injectivity: `t^i a = t^(i+1) b + t^j c`, `i < j`, cancel `t^i`; `h⁰ = 2·2 = 4` | holds; Check true | none |
| 3.9 negative twists | `ℙ¹`, `E = O ⊕ O(5)` | `h⁰(E(−6)) = 0 + 0`; `h⁰(E(−5)) = 0 + 1`; route `c = −ma − 1` from `E ↪ (H^m)^⊕s` | best `c = −6`; holds | none |
| 3.9 `syz_exact` | snake lemma on the evaluations | `0 → syz M′ → syz M → syz M″ → coker ev′`; stalkwise `coker ev′ = 0` gives onto, `ker = coker = 0` gives bijective | holds | none |
| 3.9 `syz_vectorBundle` | `ℙ¹`, `A = O(1)` | `ker(O² → O(1)) = O(−1)`: rank `1 = 2 − 1`, `det = (det A)⁻¹`, dual degree `1` | holds | none |
| 3.9 `syz_skyscraper` | `r = 1, 2` at a `k`-point with invertible ideal | `r = 1`: `ker(O → κ(z)) = O(−z)`; `u·[1] − [u]` has coefficient `u`; `r = 2`: extension of `O(−z)` by `O(−z)`, degree `−2` | holds; Check true | none |
| 3.10 nonspecial twist | `g = 1`, `L₁ = O`, `δ = 0` | `A = O(P − Q)`: `h⁰ = 0`, `χ = 0` ⇒ `h¹ = 0`; `A = O`: `h¹ = 1` | Check true | none |
| 3.10 sharpness; `g = 0` | `deg L + δ = g − 2`; `ℙ¹`, `δ ≥ −1` | `χ = −1` ⇒ `h¹ ≥ 1`; `H¹(O(d)) = 0` for `d ≥ −1` | holds | none |
| 3.10 route step | `e > δ` | `deg(L_i ⊗ A) ≥ g` ⇒ `h⁰ ≥ 1`, finite base locus; `H⁰ → κ(P)` onto ⇒ `H¹(L_i ⊗ A(−P)) = 0` | holds; also over separably closed `k` | C04, C05 |
| 4.26 determinant of `1 + τa` | `a = (3 5; 7 −3)`, `(3 5; 7 4)` over `k[τ]/(τ²)` | `(1+3τ)(1−3τ) − 35τ² = 1`; `(1+3τ)(1+4τ) − 35τ² = 1 + 7τ` | Check true (in characteristic 7, both traceless and both `1`) | none |
| 4.26 degenerate ranks | `r = 1`; `r = 0`; `p ∣ r` | `End⁰ = 0`, `E′ = Λ′`; `r = 0`: a nontrivial lift `Λ′` of `O_Z` is not `det 0`; trace still onto via `x·e₁₁` | `r ≥ 1` needed; holds when `p ∣ r` | none |
| 4.26 vs Lieblich 2007, Prop. 2.2.4.9 | equideterminantal obstruction | Lieblich: in traceless `Ext²`, rank invertible; §4.26: Čech `Ȟ²` of kernel of trace, any `r ≥ 1` | consistent; §4.26 more general and its route is self-contained | none |
| 4.26 *Needs:* | `det E` in the statement | Tau Ceti `FiniteLocallyFreeSheaf.det` exists at the pin; not on the *Needs:* line | dependency owned, not cited | C02 |

Supplier citations of the changed sections (none cites another roadmap; internal and library citations):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.32 | §0.23 | yes | yes: integral, universally injective and surjective iff universal homeomorphism | |
| 0.32 | §0.29 and Tau Ceti `iterateFrobenius`, `iterateFrobenius_naturality`, `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom` | yes (`Frobenius/Iterate.lean`, `UniversalHomeomorphism.lean`, `Basic.lean`) | yes | |
| 2.26 | §2.2; Tau Ceti `homologyCechComplexIsoCohomology` | yes (`Cohomology/Cech/Basic.lean`) | yes: asks only that nonempty finite intersections be affine | |
| 2.26 | Tau Ceti `LineBundleClass.IsAmple`; Mathlib `isAffine_of_isAffineOpen_basicOpen`, `MvPolynomial.funext`, `Ideal.subset_union_prime`, `SheafOfModules.GeneratingSections` | yes | yes (Stacks definition; span-top affineness criterion; infinite domain) | graded prime avoidance is a route step |
| 2.27 | §2.6; Tau Ceti `Scheme.Modules.Cohomology` | yes | yes: long exact sequence, closed-immersion invariance | |
| 3.9 | §2.6 (`ample_serre_vanishing`), §3.1 (proper curves projective), §3.3 (degrees, `_tensor`, `_det`, `_dual`) | yes | yes | |
| 3.10 | §3.2, §3.3; Tau Ceti `eulerDegree`, `subsingleton_cohomology_one_…_eulerDegree` | yes | yes, but the named §3.2 target is not the vanishing | C04 |
| 4.26 | §2.2, §4.1; Mathlib `Matrix.det`, `Matrix.trace` | yes | yes for Čech and thickenings; the determinant line bundle is not cited | C02 |

- Earlier findings: the previous review (of another pull request's head, #8221) raised no finding, and its small corrections concern §1.4 and §1.8, which this pull request does not touch.
- Record: the README at `64174d6` against the head has 260 added lines, none removed. No layer, section, Check or heading is removed, retitled or renumbered. The six sections stand at the ends of their layers (after §0.31, §2.25, §3.8 and §4.25) and carry no record line.
- Library declarations opened at the pins: Tau Ceti `Frobenius/Iterate.lean`, `Frobenius/Thickening.lean`, `Frobenius/Basic.lean`, `Frobenius/UniversalHomeomorphism.lean`, `LineBundle/Ample.lean` (`IsAmple`), `Cohomology/Cech/Basic.lean`, `Cohomology/Basic.lean`, `VectorBundle/Degree.lean`, `VectorBundle/Determinant/LocallyConstantRank.lean`, `Curves/HighDegree.lean`, `Curves/NonspecialTwist.lean`; Mathlib `Algebra/MvPolynomial/Funext.lean`, `RingTheory/Ideal/Operations.lean`, `AlgebraicGeometry/Morphisms/Affine.lean`, `Algebra/Category/ModuleCat/Sheaf/Generators.lean`, `Morphisms/ClosedImmersion.lean`. All cited names exist with the stated content.
- Automatic checks: all passed. Dependency check: `depcheck: 96 roadmaps, 433 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap is introduced. Nothing changed outside the folder except the pull request's own TwistedBundlesAndHermitianPencilsPartV folder. No fingerprint change.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 diagnostics, all `declaration uses sorry`. The change adds no Lean declaration, and the new sections use italic proposed names only.
- Downstream use: TwistedBundlesAndHermitianPencilsPartV §9.1 step (5), with 5 clauses: square-zero step `X_ν ⊂ X_(ν+1)` (`(t^(2ν)) ⊆ (t^(ν+1))`, `ν ≥ 1`) → §4.26 hypothesis; bundle of rank `3r ≥ 1` → §4.26; prescribed determinant → §4.26 `Λ′`, `λ` (carrier: Tau Ceti `FiniteLocallyFreeSheaf.det`); affine cover with affine intersections → §2.26 unit-locus cover on a projective `X`; traceless Čech `Ȟ²` vanishing → PartV §9.1 step (4). Also PartV §1.1(ii) → §0.32 with `Y = X_j`, `j ≤ p^a`; PartV §8.3 → §2.27 (`t` a nonzerodivisor, restriction acyclic and generated) and §2.26 (infinite `k`); PartV's kernel-bundle and tracking statement → §3.9 `syz_exact` with `M′ = A(−ry)` (evaluation bijective where its one section is a unit) and §3.10. Every clause is provided.
- Seeded sample: §3.10 and §4.26 fall in the change and cite no source locator; they are checked in the table. The other thirteen sampled targets lie in untouched, unaffected text. The changed text flags no locator as unverified.
- Pull request text: the description says the change makes six named sections new at the ends of their layers and changes nothing else in this folder. The head agrees: 260 insertions, 0 deletions, one file. Filed text: none found.

Overlap check: read the scope of StackPointsAndResidualGerbes, PurityForFlatCohomology and FunctorOfPoints (main), EtaleCohomologyFoundations (open head), and the sections that #7685, #7690, #7710, #7915, #8015 and #8224 add to this roadmap. Nothing is shared. #7685's §0.34 (Frobenius on line bundles, thickenings and fibres) states no factorisation through a thickening. #8224's §2.26 states the layer isomorphism `x^j M/x^(j+1) M ≅ M|_D ⊗ O(−jD)`, which §2.27's route proves inline as a step and does not state as a target. No roadmap, Mathlib or Tau Ceti states the six statements; Tau Ceti has only the affine square-zero case of §0.32, finite affine non-vanishing covers with no bound on their number, and the one-bundle, separably closed case of the step of §3.10.

Source independence: changed passages only. The six added sections carry no source locator. 1 passage (§4.26's statement and route) was compared with 1 source (Lieblich 2007, §2.2.4, read on arXiv), and nothing is shared: the source argues in the derived category, the section by Čech cocycles. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the additions are general inputs to TwistedBundlesAndHermitianPencilsPartV's jet, stabiliser and kernel-bundle steps. §4.26 is the fixed-determinant deformation theory of Lieblich 2007 (Duke Math. J. 138), §2.2.4. The roadmap's own headlines include de Jong's alterations, as its Summary gives them. This line rests on the README and on Lieblich, which I read.

Scope: mainstream mathematics — six general facts on schemes, curves and deformations, each derived in its route from cited sections and declarations; §4.26 is the trace-kernel Čech form of Lieblich, Duke Math. J. 138 (2007), Prop. 2.2.4.9 (read on arXiv; venue from its journal reference); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- #4629 also adds sections to this roadmap. Its head is not among the checkouts I could read, so whether it takes §0.32 was not checked.
- No refereed source was opened for §0.32, §2.26, §2.27, §3.9 or §3.10. Each is derived in its route from the sections and declarations it cites, and each derivation was checked step by step.

## Source issues

- none

## For the human reviewers

- none
