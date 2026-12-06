# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 5370d54)

**Verdict:** needs changes

**Summary.** The verdict is needs changes, for one finding. This roadmap and EquivariantGlNLinkHomology each cite the other as a supplier. Layers 0 and 2–4 here take that roadmap's specializations, complexes, Reidemeister equivalences and colorings, while it builds those on Layer 1 and §2.1 here and takes its cobordism maps from Layers 5, 6 and 8, so neither can merge first. The mathematics I checked is sound: fifteen sampled sections against Ehrig–Tubbenhauer–Wedrich, Morrison–Walker–Wedrich, Beliakova–Hogancamp–Putyra–Wehrli and Robert–Wagner, every README Check recomputed, the DG sign conventions against Tau Ceti, and the one Lean statement. There are four small corrections, one format note and one question for the author; nothing is left for a human to decide.

## R01 (P1) — This roadmap and EquivariantGlNLinkHomology supply each other, so no merge order exists

Neither pull request can merge before the other. As long as the two citations stand, every section here that rests on the colored complexes (Layers 2–8) has a supplier that is itself waiting on this roadmap. The README states both directions itself: EquivariantGlNLinkHomology "supplies the colored complexes, their invariance and the split specializations, and uses Layer 1 here at every rank and the functors of Layers 5, 6 and 8 as its cobordism maps" (Summary, lines 54–56).

On this side, the following cite EquivariantGlNLinkHomology as a supplier: the Conventions table (lines 99–100, 106), §0.1 (*Needs*, line 143), §2.2 (line 399), §§3.1–3.2 (lines 422, 433), §§4.1–4.2 (lines 450, 464) and the supplier table (lines 1131–1133). In the other direction, EquivariantGlNLinkHomology at the head of pull request #3924 cites this roadmap's Conventions (its Conventions 6, line 99) and §2.1 (its §2.1 *Needs*, line 251). It cites §§1.1–1.4 (its §2.3, line 290), §1.3 (its §3.1, line 350, and §5.2, line 459), §1.1 (its §5.1, line 440) and Layers 5, 6 and 8 (its Layer 4 Dependencies, line 421). Its supplier contract "From GlNLinkHomologyFunctoriality" is at line 815. Running the dependency check on this head gives the cycle between the two roadmaps and no other problem.

At the level of sections the edges interleave without a loop (Layer 1 here → its Layers 2–3 and 5 → Layers 2–4 here → Layers 5, 6 and 8 here → its Layers 4 and 7). So moving ownership in one direction resolves the cycle. From this README, the smallest repair is to state here, in this roadmap's own words, what Layers 0 and 2–4 now take from EquivariantGlNLinkHomology:

- ring maps `Λ_N → R` as monic polynomials, and split separability (its Conventions 4–5 and §1.1);
- the split decomposition of circle algebras (its §1.3);
- the crossing and tangle complexes and `KhR_N` (its §§2.2–2.3);
- the integral Reidemeister equivalences and invariance (its §§3.1–3.2);
- idempotent colorings and the splitting of complexes (its §§5.1–5.2).

Most of these already carry their Ehrig–Tubbenhauer–Wedrich locators here (Definition 3.3, Theorem 3.5, Remark 3.6, Lemmas 2.28, 3.10, 3.13–3.15). This roadmap then supplies EquivariantGlNLinkHomology, which already consumes Layers 1, 2.1, 5, 6, 7 and 8. The opposite direction would need EquivariantGlNLinkHomology to stop citing Layers 5–8 here, which this README cannot arrange.

## C01 — §0.2 gives the sphere value 0 without restricting the rank, and it is 1 at `N = 1`

Section 0.2 (lines 157–159) says the 1-labelled sphere evaluates to `ε(1) = 0`, and its Check (lines 164–165) says the sphere has foam degree `−2(N − 1) < 0`. At `N = 1`, `ε(1) = ε(xᴺ⁻¹) = 1` and the degree is `0`. The Conventions give the rank as `N ≥ 2` from Layer 2 on and Layer 1 at every `N ≥ 1`, but give none for Layer 0. Stating `N ≥ 2` in Layer 0's opening sentence (or in the Conventions row) makes both sentences true.

## C02 — The account of how two consumers use this roadmap does not match their heads

The Scope bullet (lines 1050–1052) says EquivariantKhovanovHomology "cites Layers 5, 6 and 8 here only for the boundary of its projective functor". At its head it cites only §7.1 here: its supplier contract, and the *Needs* of its §5.2 for the Bar-Natan–foam equivalence. It also says nothing there uses the sign fix. The Downstream consumers list does not mention it.

The AnnularKhovanovHomology entry (lines 1066–1071) omits §§0.3, 1.1 and 7.1–7.2, which that roadmap's *Needs* lines also cite. A correct version would be "which consumes §7.1 here for its splitting of complexes", plus a consumer bullet for it and the extra sections for AnnularKhovanovHomology.

## C03 — The target of §8.1 is stated only by its Lean name

Section 8.1 (line 944) says "Prove `exists_diffeotopy_final_eq`" and never says what it is, so a reader of the README (the roadmap itself) has to open `Suggested.lean` to learn the statement. Writing "Prove that every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a smooth diffeotopy (`exists_diffeotopy_final_eq`)" would fix it.

## C04 — The lemmas cited in §5.4 for MM6–MM15 skip MM11

Section 5.4 (lines 573–575) cites Ehrig–Tubbenhauer–Wedrich, Lemmas 4.12–4.20, for equal nonzero maps on simple resolutions for each movie move MM6–MM15. Those lemmas treat MM6–MM10 and MM12–MM15. The source skips MM11 as an isotopy relation (p. 37, just before Lemma 4.17). Either say that MM11 holds because its two sides are isotopic foams (citing that page), or list the moves as MM6–MM10 and MM12–MM15.

## N01 — Two dependency statements leave out a section they use

The last paragraph of §7.4 (lines 714–716) uses Layer 8 for the `S³` clause, but its *Needs* line (line 718) does not list Layer 8. That forward reference creates no cycle. Also, "How to read the build" (lines 89–90) says §7.2 needs only Layer 2, while §7.2's *Needs* line also lists §7.1.

## Questions for the author

- §4.4 (lines 491–493) follows Ehrig–Tubbenhauer–Wedrich's proof of Lemma 3.22: the comparison scalars satisfy `z₁z₂ = 1`, and so the rescaled maps are `±` the integral ones. That conclusion needs `z₁, z₂ ∈ ℤ`. How is that obtained, in particular for writhe-increasing first moves, where the rescaled map acts on simple resolutions by `r(A)F₁` and `r(A)` is not a unit of `ℤ`? What stopped me: the source asserts this step without argument (see Source issues), and I could not supply the argument.

## Verified sound

| Statement | Instances tried | Values computed (README / source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 split specialization | `N = 1, 2, 3`; `Σ = (1, −1)`, `(0, 1, −1)` | `Δ = 1` at `N = 1`; `N = 2`: `e₁ ↦ 0`, `e₂ ↦ −1`, `Δ = 2`; `N = 3`: `Δ = −2`, `P = x³ − x`. ETW p. 15 remark: ℚ suffices | holds | none |
| 0.2 torus and sphere | `N = 1, 2, 3` | `ε(h(1)) = Σ ε(bᵢbᵢ^∨) = N`; sphere `0` for `N ≥ 2`, but `ε(x⁰) = 1` at `N = 1` | holds for `N ≥ 2` | C01 |
| 0.3 local relations | `N = 2`, `a = 1, 2` | `ε(xᵏ) = 0, 1, e₁, e₁² − e₂`; 2-sphere `(−1)^(2 choose 2) = −1` (ETW Lemma 2.18); dual of `(1, x)` is `(x − e₁, 1)` | holds | none |
| 1.2 DG canopolis signs | `k = 2`, degrees 0/1 | Keller sign `(−1)^(|f'||g|)` equals Tau Ceti `dgComp` sign `(−1)^(qp')` via `f∘g = (−1)^(|f||g|) dgComp g f`; twisted `D` matches | holds | none |
| 1.2 Check, `(δ₁⊗1 + 1⊗δ₂)²` | degree-one `δᵢ` | `(δ₁⊗1)(1⊗δ₂) = δ₁⊗δ₂`, `(1⊗δ₂)(δ₁⊗1) = −δ₁⊗δ₂`; cross terms cancel | holds | none |
| 2.2 Check | `N = 2` (2,1), (2,2); `N = 3` (2,2) | middle label `max(a,b) + k`: (2,1), `k = 1` gives 3, vanishes; (2,2) at `N = 3`: `k = 1` gives 3 (kept), `k = 2` gives 4 | holds | none |
| 4.1 idempotent colorings | `ℤ[X]/(X² − 1)` | `(a + bX)² = a² + b² + 2abX` gives `b(2a − 1) = 0`, so `b = 0`; ETW Lemmas 2.28, 3.10, Def 3.11, (3-3), pp. 15, 21–22 | holds | none |
| 4.2 splitting | `a ≥ b` | `|B∖A| = b − |A∩B| = min(a,b) − |A∩B|` = ETW Lemma 3.13 `tᵏ` (p. 22); Lemmas 3.14–3.15 | holds | none |
| 4.3 simple resolutions | `N = 2`, (1,1) | nested colors give `|B∖A| = 0`, degree 0; ETW Def 3.16, Ex 3.17 "no homological degree shifts", Remark 4.11 | holds | none |
| 4.4 Check | `N = 2`, `Σ = (1, −1)` | `p₁ = (1 + x)/2` idempotent since `x² = 1`; `ε(p₁) = 1/2`, `ε(p₂) = −1/2`; ETW Lemma 3.18 signs `(−1)^(min(a,b)(a−b))` | holds | Q1 |
| 5.2 Checks | saddle on unknot, torus, `P = xᴺ` | `Δ(1) = Σ xⁱ ⊗ xᴺ⁻¹⁻ⁱ`, degrees `(N−1−2i) + (N−1−2j) = 0`; `mΔ(1) = N xᴺ⁻¹`, `ε = N` | holds | none |
| 5.3 rank one | crossingless unknot, MM12 at `N = 2` | `End⁰(∅{1} ⊕ ∅{−1}) = ℤ ⊕ ℤ ⊕ ℤe₁`, rank 3; `Hom(∅, ∅{−1})` in degree `−1` is `(Λ₂)₀ = ℤ`; ETW Lemma 4.6, BN Lemma 8.6 (pairing) | holds | none |
| 5.4 scalars | MM6–MM15 | ETW Lemmas 4.12–4.20 cover MM6–10 and MM12–15; MM11 skipped (p. 37); Remark 4.21 uses `ℤ ⊂ ℂ` injectivity | holds | C04 |
| 6.1 movie presentation | colors forgotten | ETW Prop 4.3 (p. 28) proved by forgetting colors (Carter–Saito); KnottedSurfaceMovies §4.5 tangles-in-a-ball bullet at its head | holds | none |
| 6.3 closed surfaces | sphere, torus, nonzero degree | sphere `0`; torus `ε(N xᴺ⁻¹) = N`; nonzero-degree element of a degree-0 ring is `0` | holds | none |
| 7.2 comparison | unknot at `e = 0` | BHPW Thm 4.6 (p. 26): cubes differ only by edge signs, so vertex-sign isomorphism; unknot `ℤ` in `(0, ±1)` on both sides | holds | none |
| 7.4 `T`-family | `g = 1, 2, 3`; `T = 0, 1` | `h(1) = 2x − e₁`, `(2x − e₁)² = e₁² − 4e₂`; genus 3: `2·4T = 8T = 2³T`; BHPW `Δ_b`, `ε_r(1) = −1` match at `h = e₁`, `t = −e₂` | holds | none |
| 7.4 Gram Check | `ε(1) = 0, ε(X) = 1` vs swapped | `[[0,1],[1,0]]`, det `−1`; swapped `[[1,0],[0,T]]`, det `T`, not perfect | holds | none |
| 7.5 rank-two closed surfaces | torus, genus 3, `T = 0` | torus `ε(2X) = 2`; genus 3 `8T`, foam degree `4 = −χ`, `0` at `T = 0` | holds | none |
| 7.6 mirror identity | theta foam with/without dot | RW Def 2.12 (p. 11): `−[(−1)^θ⁺ X₁ + (−1)^θ⁺' X₂]/(X₁ − X₂) = ±1`; mirror `−u`; twisted exponent `1 − 0` gives `u`; undotted `0` | holds | none |
| 7.6 zip/unzip signs | zip, unzip, composite | zip `χ(F₂) − χ(W₂) = 1 − 0`; unzip `1 − 1 = 0`; composite `1 + 1 − 1 = 1` | holds | none |
| 7.7 `θ_X` | positive/negative (1,1) | `θ₁(−zip) = zip θ₀` forces `diag(1, −1)`; negative: `m(unzip) = unzip`, `θ = 1`; `θ_(ρX) m(θ_X) = 1` | holds | none |
| 8.1 / `exists_diffeotopy_final_eq` | reflection; `f ∈ GL⁺(3)` | reflection has `det = −1`, excluded; `f(tx)/t → Df(0)` (Hadamard), `GL⁺(3)` connected; Tau Ceti has only the compact-set disc theorem | true, not at pin | C03 |
| 8.2 sweep-around | equivariant; v3 vs v5 | MWW v3 Thm 1.1, (1.1), (2.3), Lemma 3.1, Prop 3.2, Thm 3.3, Cor 3.4, Def 3.5, 3.9–3.16; Remark 2.4 = v5 Remark 2.2; Cor 3.16 = v5 Cor 3.14 | holds | none |
| 8.3 abstract `S³` | unknot, empty link | MWW Def 4.10, Lemma 4.11, Def 4.13, Lemma 4.14, Thm 4.9, Prop 4.15 (pp. 17–18); GeometricTopology §4.4.3: one meridian per arc | holds | none |
| Headline: ℝ³ bidegree | `a`-labelled cup, saddle | ETW Def 2.12: cup `a² − Na = −a(N−a)`, saddle `a(N−a)`; quantum `a(N−a)χ`; `N = 2`, `a = 1`: `χ` | holds | none |
| Headline: normalized Reidemeister | R1 writhe+, R2± | `r(A) = ∏(λ − μ)`, a unit of `ℤ[1/Δ_Σ]`; `(−1)^(min(a,b)(a−b))` symmetric in `a, b` | holds | Q1 |
| Headline: strict substitution | `ℰ` into slot `i` with Koszul signs | flattened exponent `Σ_(p<q) |h_q||z_p|` = outer + inner exponents, term by term | holds | none |
| Headline: rank two | BHPW Frobenius data | `A_b = k[X]/(X² − hX − t)`, `ε_r(1) = −1`, `Δ_r(1) = −1⊗1`, equal to §7.4 | holds | none |
| R01 supply cycle | both READMEs at their heads | EquivariantGlNLinkHomology cites §§1.1–1.4, 2.1, Layers 5, 6, 8 here; this README cites its Conventions 2–5, §§1.1, 1.3, 2.2–2.3, 3.1–3.2, 5.1–5.2 | cycle | R01 |

- Downstream use: functoriality in `ℝ³` (Summary, third headline; ETW Thm 4.5), 7 clauses: colored links → §2.1, KhovanovHomology §4.6, KnottedSurfaceMovies §4.5; cobordisms up to isotopy rel ∂ → KhovanovHomology §§7.1, 7.3, §6.1; `φ` → EquivariantGlNLinkHomology §1.1 (R01); `⟦D⟧`, `KhR_N` → EquivariantGlNLinkHomology §§2.2–2.3 (R01), §§1.2, 1.4; movie maps → §§5.2, 4.4; independence of the movie → §5.4, KnottedSurfaceMovies §§4.2, 4.5; bidegree → §5.2, KhovanovHomology §7.6.
- Downstream use: functoriality in abstract `S³` (Summary, fourth headline; MWW Thm 4.9), 7 clauses: oriented `S ≅ S³`, `Y ≅ S³ × [0, 1]` → Mathlib manifolds, DifferentialGeometry Layer 2; `M(B)` topology → GeometricTopology §3.1; path-connectedness → `exists_diffeotopy_final_eq`, `TauCeti.Diffeotopy.toPath`; traces → KnottedSurfaceMovies §1.2; diffeomorphism invariance → §8.1 with GeometricTopology §§1.5, 3.3, KhovanovHomology §8.4; sweep-around → §8.2; meridians generate `π₁` → GeometricTopology §§4.4, 4.4.3.
- Downstream use: strict DG canopolis (Summary, first headline; consumed by EquivariantGlNLinkHomology and AnnularKhovanovHomology), 6 clauses: `Can(b)`, planar operations → Foams §§7.1–7.3; DG categories and closures → `TauCeti.DGCategory`, `TauCeti.DGShiftClosure`, `TauCeti.DGAdditiveClosure`; twisted, one-sided → `TauCeti.DGTwistedObject`, `TauCeti.DGTwistedObject.IsOneSided`; multifunctor → `TauCeti.tensorEnrichedCategory`, `TauCeti.dgComp_dgTensorHom`; `H⁰` → `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`; comparison → Mathlib `HomotopyCategory`. None of the three is statable at the pins: Tau Ceti has no foam or web carriers, and the module docstring says so correctly.
- Source locators checked against the text: about 77. ETW about 38 (§§2.3–4.3 incl. Def 2.12, Lemma 2.18, the remark after Lemma 2.28, Def 3.3, Lemmas 3.13–3.22, Prop 4.3, Thm 4.5, Lemma 4.6, Remarks 4.8, 4.11, 4.21); MWW v3 24, and v5 2; BHPW 5 (Thms A, B, 4.6, Prop 2.9, §2.5 algebras); Robert–Wagner 2; Bar-Natan 5; Jacobsson 2; Blanchet 1.
- Library declarations opened at the pins: Tau Ceti `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean), `TauCeti.Diffeotopy.toPath` (…/Path.lean), `TauCeti.Diffeotopy.isOrientationPreservingAt_final` (…/Orientation.lean), `TauCeti.SmoothEmbedding.exists_diffeotopy_eqOn_of_isOrientationPreservingAt` (Geometry/Manifold/SmoothIsotopy/Orientation.lean), `TauCeti.DGTwistedObject` (CategoryTheory/DG/Twisted/Basic.lean), `TauCeti.DGTwistedObject.IsOneSided` (…/Twisted/OneSided.lean), `TauCeti.dgComp_dgTensorHom` (CategoryTheory/DG/TensorProduct.lean). Also `TauCeti.DGCategory`, `TauCeti.DGShiftClosure`, `TauCeti.DGAdditiveClosure`, `TauCeti.DGHomotopyCategory`, `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`, `TauCeti.tensorEnrichedCategory`, `TauCeti.Contraction`, `TauCeti.Contraction.FourTermCancellationData` (no general Gaussian elimination at the pin), `CategoryTheory.Mat_.instMonoidalCategory`, `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, `TauCeti.Khovanov.coalgebra`: 20 in all.
- Cross-roadmap citations resolved: about 50. On main: Foams §§0.1, 0.8, 1.1–1.4, 2.1, 2.3, 2.6–2.8, 2.10–2.11, 4.1–4.3, 5.1, 6.1, 7.1–7.4; KhovanovHomology §§1.6, 1.8, 3.6–3.7, 4.6, 7.1, 7.3, 7.5, 7.6, 7.8, 8.4; DiagrammaticCoherence §§1.1, 1.4; GeometricTopology §§1.5, 3.1, 3.3, 4.2, 4.4, 4.4.3; DGAInfinity §§1.2, 5.2, 5.4; DifferentialGeometry Layer 2. At their heads: KnottedSurfaceMovies §§1.2, 3.1, 4.1, 4.2, 4.4, 4.5, and EquivariantGlNLinkHomology Conventions 2–5, §§1.1, 1.3, 2.2–2.3, 3.1–3.2, 5.1–5.2.
- Dependency check, run on this head: `CYCLE through open pull requests: GlNLinkHomologyFunctoriality (#3771) cites EquivariantGlNLinkHomology; EquivariantGlNLinkHomology (#3924) cites GlNLinkHomologyFunctoriality (no merge order exists while all of these stand)`; `depcheck: 50 roadmaps, 247 edges, 1 problem(s)`. No upward edge.
- Automatic checks: the one failure (the cycle) is real and is R01; nothing set aside. No process words, pull-request numbers or machine paths in the files; no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning. `#check @exists_diffeotopy_final_eq` in a scratch copy matches README §8.1 and the docstring, with no binder lost. The one-tactic probe (`simp`, `rfl`, `infer_instance`, a direct constructor) fails, so it is not padding.
- Overlap check: I read EquivariantGlNLinkHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, EquivariantKhovanovHomology and SkeinLasagnaModules (open), and Foams, KhovanovHomology and DiagrammaticCoherence (main). This roadmap owns the DG canopolis, Gaussian elimination, colored tangle diagrams, the movie functor, the sweep-around move, the view from behind and the `T`-family; the others cite them. EquivariantGlNLinkHomology owns the crossing and tangle complexes, Reidemeister equivalences and colorings (cited here: R01). KnottedSurfaceMovies owns diagram movies and the movie theorem. Foams owns foams, canopolis and circle algebras. KhovanovHomology owns Khovanov complexes and the projective functor. DiagrammaticCoherence owns geometric tangles and the crossing convention. EquivariantKhovanovHomology owns Lee's theorem and Rasmussen's invariant. No object has two owners.

Source independence: 45 passages compared with 8 sources (the verified locators plus the §§1.3, 5.3, 7.2, 8.1, 8.3 proof plans and the Lean docstring); no shared wording beyond forced statements. The largest share is ETW, about 54 of about 100 locators. Contents compared with ETW: Layers 2–5 follow ETW §§3.1–4.3 in order, which the *Needs* lines of §§2.2, 3.1, 4.4 and 5.3–5.4 force. Layers 2–3, 4 and 5 merge ETW sections, and Layers 1, 6, 7 and 8 have no ETW counterpart: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem for colored gl(N) homology (2018), over ℤ. Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of their skein lasagna 4-manifold invariants, which SkeinLasagnaModules consumes. Layer 7 is Beliakova–Hogancamp–Putyra–Wehrli's sign fix of Khovanov functoriality (2023). Rests on the README and the sources read.

## Not verifiable

- Clark–Morrison–Walker, Caprau and Vogel (§7.3, cited for comparison only), and Bondal–Kapranov and Keller (vocabulary in §1.2): outside the sample, not opened.

## Source issues

- **Gap** in ETW at the proof of Lemma 3.22, p. 27: the source says integrality of the rescaled foams on simple resolutions makes the integral equivalences integer multiples of the rescaled ones; it should be justified that this scalar, a priori complex, is an integer, which is unclear for first moves rescaled by `r(A)`; affects the proof.
- **Misprint** in ETW at Remark 2.16, first bullet, pp. 12–13: the source says the degree-zero endomorphisms of any vertex-free web form a one-dimensional space; it should be restricted to vertex-free webs without closed components, since a circle at `N = 2` gives dimension three; affects nothing.

## For the human reviewers

- none
