# Review of SchemeAndStackFoundations (pull request #8268 at 8aa181b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 260 changed lines since `64174d6`. The folder is the same as at the head the previous review read: six new sections at the ends of Layers 0, 2, 3 and 4 (§0.32, §2.26, §2.27, §3.9, §3.10, §4.26), nothing removed or renumbered. I recomputed every statement, route step and Check of the six sections and opened every cited section and library declaration at the pins; each statement holds as written, and there is no finding. Accepted with five small corrections and one format note, none blocking; the five corrections of the previous review are not yet applied and are repeated below. Nothing is left for a human to decide.

## C01 — Five of the new ids are also added, with other subjects, by other open pull requests

Other open pull requests that extend this roadmap take the same ids: §0.32 is also taken by #7685, #7690 and #7710 (and, by the overlap data, #4629); §2.26 by #7673, #7685, #7710, #8015, #8224 and #8864; §2.27 by #7685 and #8864; §3.9 by #8224 and #8864; §4.26 by #7690, #7915 and #8589. The second to merge renumbers its addition and its citations.

## C02 — §4.26's statement uses the determinant of a vector bundle, but its *Needs:* line does not name it

The statement (README lines 9332–9341) turns on `det E` and `det E′` as line bundles on `Z` and `Z′`, while the *Needs:* line (line 9364) lists §2.2, §4.1, `Matrix.det` and `Matrix.trace`. `Matrix.det` gives the local determinants of the route, not the determinant line bundle, so a reader scheduling from that line misses the carrier. At the pin it is Tau Ceti's `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.det` (`TauCeti/AlgebraicGeometry/VectorBundle/Determinant/LocallyConstantRank.lean`), the convention §3.3 uses for `_det`. Adding that name to the *Needs:* line is enough.

## C03 — §2.26's "with no separatedness hypothesis" suggests a reach beyond separated schemes that the statement cannot have

*exists_unitLocus_cover* assumes an ample line bundle, and a scheme with one is separated (Stacks, tag 09MP). So "with no separatedness hypothesis" (line 6747) and "no separatedness is used" (line 6781) are true of the argument only; a reader could take them to say that the Čech comparison reaches non-separated `Z`. One possible wording: "`Z` is separated (Stacks, tag 09MP), but the argument does not use it"; or the two clauses could be dropped.

## C04 — §3.10's route cites the wrong §3.2 target for the vanishing of `H¹` above degree `2g − 2`

Line 7429 justifies the vanishing of every `H¹(L_i ⊗ A)` by "(§3.2, `lineBundle_degree_bounds`)". In §3.2 that name is global generation for `deg L ≥ 2g` and very ampleness for `deg L ≥ 2g + 1` (lines 6940–6943); the vanishing for `deg L > 2g − 2` is what §3.2 records as Tau Ceti's `InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`, which §3.10's own *Needs:* line already names. Citing that declaration in place of `lineBundle_degree_bounds` fixes the pointer.

## C05 — §3.10 holds over a separably closed field, the generality of the Tau Ceti step it is compared with

The section assumes `k` algebraically closed but compares itself with `exists_groundField_twist_step`, which the route itself describes for a separably closed `k`. The route works there unchanged: on a smooth curve over a separably closed field the `k`-points are infinite and dense, so the point `P` outside the finitely many base loci can be taken `k`-rational, which keeps `deg A(−P) = e − 1` and `κ(P) = k`, and a starting bundle `O(eP₀)` exists. Stating the section for separably closed `k` would match the comparison; this is an offer, since the consumer uses the algebraically closed case only.

## N01 — The title of §2.26 and the name *exists_unitLocus_cover* say "unit locus", while the statement says "non-vanishing locus" for `Z_(s_i)`; one term would do.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.32 factorisation and uniqueness | `Y = Spec k[τ]/(τ^j)`, `Z` the point, `j ≤ p^a` | `F_a(Σ c_m τ^m) = c₀^(p^a)`; `ρ = Spec(c ↦ c^(p^a))`; `ρ ∘ i` = Frobenius of the point | holds; Check 1 true | none |
| 0.32 exponent; `a = 0` | `j = p^a + 1`; `a = 0` | `τ ↦ τ^(p^a) ≠ 0`: no factorisation; `s¹ = 0` forces `I = 0`, `ρ = i⁻¹` | Checks 2, 3 true | none |
| 0.32 generators remark | `s = Σ b_l s_l`, `s_l^(p^a) = 0` | `s^(p^a) = Σ b_l^(p^a) s_l^(p^a) = 0` | holds | none |
| 0.32 `ρ` universal homeomorphism | cancellation along separated injective `i` | `i∘ρ` affine, integral, universally injective ⇒ `ρ` is; `i∘ρ` onto, `i` injective ⇒ `ρ` onto | holds via §0.23 criterion | none |
| 0.32 vs Tau Ceti | `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` | hypotheses `I ^ 2 = ⊥`, `0 < n`, affine `Spec B` | "affine case" sentence true | none |
| 2.26 general position | `𝔽₂`, `ℙ¹`, `O → O(1)`, three rational points | `H⁰ = {0, x, y, x+y}`; `x(0:1) = 0`, `y(1:0) = 0`, `(x+y)(1:1) = 0` | no map bijective at all three: Check true | none |
| 2.26 general position, route | `k` infinite; `r = 0`; `μ = 0` | `P_i = Σ e_j Q_ij`, `e_j` `k`-independent ⇒ `P_i(c) ≠ 0` if some `Q_ij(c) ≠ 0`; `r = 0`, `μ = 0` trivial | holds | none |
| 2.26 unit-locus cover | `ℙ²`, `A = O(1)`, `δ = 2`; `W_m = ∅` early | `x₀,x₁,x₂` cover; two forms: height ≤ 2 < 3 ⇒ common zero; empty `W_m`: `f = 0`, `Z_0 = ∅` | `δ + 1` needed; Check true | none |
| 2.26 unit-locus route | `f^N = Σ b_l t_l^(deg f)` | `1 = Σ (b_l/f^(N−deg t_l))·(t_l^(deg f)/f^(deg t_l))`; `Z_f ∩ Z_t = D(f^(deg t)/t^(deg f))` in affine `Z_t`; `dim W_m ≤ δ − m` | holds | C03, N01 |
| 2.27 filtration | `0 → O → O(P) → κ(P) → 0`, elliptic curve | `h¹(O) = 1`; `h⁰(O(P)) = 1`, section vanishes at `P` | hypothesis fails and conclusion fails: Check true | none |
| 2.27 restriction | `V(t²) ⊂ 𝔸¹ × ℙ¹`, `O(1)` | `t^i a = t^(i+1) b + t^j c` ⇒ `a = tb + t^(j−i)c ∈ (t)`; `h⁰ = rank 2 over k[t]/(t²) = 4` | holds; Check true | none |
| 3.9 negative twists | `ℙ¹`, `E = O ⊕ O(5)`; `E = 0` | `h⁰(E(−6)) = 0`, `h⁰(E(−5)) = 1`; route: `deg(H^m ⊗ N) ≤ ma + c = −1` | best `c = −6`; holds | none |
| 3.9 `syz_exact` | snake lemma on evaluations | `0 → syz M′ → syz M → syz M″ → coker ev′`; `coker ev′_x = 0` ⇒ onto; also `ker ev′_x = 0` ⇒ bijective | holds | none |
| 3.9 `syz_vectorBundle` | `ℙ¹`, `A = O(1)` | `ker(O² → O(1)) = O(−1)`: rank `2 − 1`, `det = O(−1)`, dual degree `1` | holds; Check true | none |
| 3.9 `syz_skyscraper` | `r = 1, 2` | `syz κ(z) = I_z = O(−z)`; `r = 2`: `syz_exact` on `A(−z)/A(−2z) ⊂ A/A(−2z)` gives `O(−z)` by `O(−z)`, degree `−2` | holds; Check true | none |
| 3.10 nonspecial twist | `g = 1`, `L₁ = O`, `δ = 0`; `ν = 0`; `g = 0` | `A = O(P−Q)`: `h⁰ = 0`, `χ = 0` ⇒ `h¹ = 0`; `A = O`: `h¹ = 1`; `e ≥ δ+1` ⇒ `deg ≥ g`, `h⁰ ≥ 1` | holds; Check true | C04, C05 |
| 3.10 sharpness | `deg L_i + δ = g − 2` | `χ = (g−2) + 1 − g = −1` ⇒ `h¹ ≥ 1` | Check true | none |
| 4.26 `det(1 + τa)` | `a = (3 5; 7 −3)`, `(3 5; 7 4)` over `k[τ]/(τ²)` | `1 − 9τ² − 35τ² = 1`; `1 + 7τ + 12τ² − 35τ² = 1 + 7τ` | Check true | none |
| 4.26 ranks and trace kernel | `r = 1`; `r = 0`; `p ∣ r` | `End⁰ = 0`, `E′ = Λ′`; `r = 0`: `Λ′` nontrivial lift of `O_Z` is no `det 0`; `tr(x·e₁₁) = x` onto for all `r ≥ 1`, so `End⁰ ⊗ I = ker(tr ⊗ I)` | `r ≥ 1` needed; holds when `p ∣ r` | none |
| 4.26 gluing | discrepancy `1 + b`, `b ∈ I(U∩V)` | choose `a` with `tr a = −b`; triple composite `1 + d`, `1 + tr d = 1`; `g(1 − e)` keeps determinants as `tr e = 0` | route sound | C02 |

Supplier citations of the changed sections (none cites another roadmap; internal and library citations):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.32 | §0.23 | yes | yes: integral, universally injective, surjective iff universal homeomorphism | |
| 0.32 | §0.29; Tau Ceti `iterateFrobenius`, `iterateFrobenius_naturality`, `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom` | yes | yes | |
| 2.26 | §2.2, §2.6; Tau Ceti `homologyCechComplexIsoCohomology`, `LineBundleClass.IsAmple` | yes | yes: the comparison asks only affine nonempty finite intersections; `IsAmple` is the Stacks definition | |
| 2.26 | Mathlib `GeneratingSections`, `MvPolynomial.funext`, `Ideal.subset_union_prime`, `isAffine_of_isAffineOpen_basicOpen` | yes | yes | graded prime avoidance is a route step |
| 2.27 | §2.6; Tau Ceti `Scheme.Modules.Cohomology` | yes | yes | |
| 3.9 | §2.6 (`ample_serre_vanishing`), §3.1 (proper curves are projective), §3.3 (degree, `_det`, `_dual`) | yes | yes | |
| 3.10 | §3.2, §3.3; Tau Ceti `eulerDegree`, `subsingleton_cohomology_one_…_eulerDegree` | yes | yes; the §3.2 name written in the route is another statement | C04 |
| 4.26 | §2.2, §4.1; Mathlib `Matrix.det`, `Matrix.trace` | yes | yes for Čech and thickenings; the determinant line bundle is not cited | C02 |

- Previous review: it raised no finding; its five small corrections and format note are unrepaired at this head (the folder has not changed since) and are C01–C05 and N01 above.
- Record: README at `64174d6` against the head: 260 lines added, none removed; no layer, section, Check or heading removed, retitled or renumbered; the six sections end their layers (after §0.31, §2.25, §3.8, §4.25) and carry no record line and no source locator. No list line and no Lean declaration is added.
- Library declarations opened at the pins: Tau Ceti `Frobenius/Thickening.lean`, `Frobenius/Iterate.lean`, `Frobenius/Basic.lean`, `Frobenius/UniversalHomeomorphism.lean`, `Cohomology/Cech/Basic.lean`, `LineBundle/Ample.lean`, `LineBundle/Degree.lean`, `VectorBundle/Degree.lean`, `VectorBundle/Determinant/LocallyConstantRank.lean`, `Curves/HighDegree.lean`, `Curves/NonspecialTwist.lean`; Mathlib `Algebra/MvPolynomial/Funext.lean`, `RingTheory/Ideal/Operations.lean`, `AlgebraicGeometry/Morphisms/Affine.lean`, `Algebra/Category/ModuleCat/Sheaf/Generators.lean`. Every cited name exists with the stated content.
- Automatic checks: all passed. `depcheck: 140 roadmaps, 716 edges, 0 problem(s)`. `sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD block)`. `signs: 0 problem(s)`. No gap introduced; nothing changed outside the folder but the pull request's own TwistedBundlesAndHermitianPencilsPartV; no fingerprint change.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`: 66 diagnostics, all `declaration uses sorry`, no error.
- Downstream use: TwistedBundlesAndHermitianPencilsPartV §1.1(ii), 3 clauses: `X ⊂ X_j` with `(g·t)^(p^a) = 0` for `j ≤ p^a` → §0.32 hypothesis; `ρ` affine → §0.32; `ρ∘i_j = F_a^X` → §0.32. Its jet-generation route, 3 clauses: `t` a nonzerodivisor in every local ring → §2.27; restriction globally generated and acyclic → §2.27; infinite `k`, equal ranks → §2.26. Its §9.1, 4 clauses: three unit loci on a surface (`δ = 2`) → §2.26; square-zero step `(t^ν)² ⊆ (t^(ν+1))`, `ν ≥ 1` → §4.26; rank `3r ≥ 1`, prescribed determinant → §4.26; Čech `Ȟ²` of traceless endomorphisms → its own step (4). Its §10.1: `M′ = A(−ry)` acyclic with bijective evaluation at the marks → §3.9 `syz_exact`, `syz_skyscraper`; `deg L_i + δ ≥ g − 1` → §3.10. Every clause has a provider.
- Seeded sample and pull-request text: the fifteen sampled targets lie in untouched text the change does not alter; of them §3.1 is cited by §3.9 and states what is used (a proper curve is projective). The description says six named sections are new at the ends of their layers and nothing else in this folder changes; the head agrees. Filed text: none found.

Overlap check: read the scope of PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations (main and open heads), and every section the open pull requests #2450, #6898, #7673, #7685, #7690, #7710, #7915, #8015, #8113, #8224, #8589 and #8864 add to this roadmap; nothing shared. #7685's §0.34 (Frobenius on line bundles, thickenings and fibres) states no factorisation through a thickening; #8224's §2.26 states the layer isomorphism along a multiple divisor, which §2.27's route proves inline for a global function and does not state as a target. Tau Ceti has only the affine square-zero case of §0.32 and the one-bundle step of §3.10.

Source independence: changed passages only. The six added sections carry no source locator, so 0 passages were compared with 0 sources at locators; §4.26's statement and route were compared in the previous review with Lieblich 2007, §2.2.4 (derived-category argument there, Čech cocycles here), and the text is unchanged. The arrangement was not compared: no layer is added, removed or reordered.

Research link: the additions are general inputs to TwistedBundlesAndHermitianPencilsPartV's jet, cover and kernel-bundle steps; §4.26 is the fixed-determinant deformation theory of Lieblich 2007 (Duke Math. J. 138), §2.2.4. The roadmap's own headlines include de Jong's alterations, as its Summary gives them. The line rests on the README and on the consumer's README.

Scope: mainstream mathematics — six general facts on schemes, curves and deformations, each derived in its route from cited sections and declarations; §4.26 is the trace-kernel Čech form of Lieblich, Duke Math. J. 138 (2007), Prop. 2.2.4.9 (read on arXiv; venue from its journal reference); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- #4629 also changes this roadmap and is listed as taking §0.32; its head is not among the checkouts I could read, so what it puts there was not compared.
- No refereed source was opened for §0.32, §2.26, §2.27, §3.9 or §3.10: they cite none, and each is derived in its route from the sections and declarations it cites; each derivation was checked step by step.

## Source issues

- none

## For the human reviewers

- none
