# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 53837f0)

**Verdict:** needs changes

**Summary.** The verdict is needs changes, for one finding: §9.5 and the Summary say the right derivative of Lewark–Lobb's `ℷ_N` at `0` is a slice-torus invariant, but under the definition Layer 9 itself fixes (`ν(T(p, q)) = (p − 1)(q − 1)`) it is off by a factor of `−2`; on the trefoil at `N = 2` it is `−1`, not `2`. The supply cycle with EquivariantGlNLinkHomology found by the previous review is repaired, and so are its four small corrections and its format note. There are three small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The right derivative of `ℷ_N` at `0` is not a slice-torus invariant in the normalization Layer 9 fixes; `−2` times it is

A reader who takes §9.5 at its word, or an implementer who feeds `ℷ_N′(0)` to the slice-torus deduction of §9.3, gets a statement that is false by a factor of two and a sign. The opening of Layer 9 (lines 1062–1068) defines a slice-torus invariant by `ν(K) ≤ 2g_s(K)` and `ν(T(p, q)) = (p − 1)(q − 1)`, notes that Lewark–Lobb normalize differently, and says "every invariant below is stated in this roadmap's convention". The `ℷ_N` bullet of §9.5 (lines 1166–1170) then says "its right derivative at `0` is a slice-torus invariant (their Theorem 1.5)", and the Summary (lines 59–60) that `ℷ_N(K)` "has a slice-torus derivative at `0`".

Lewark–Lobb's Theorem 1.5 is stated "in the sense of Definition 1.1" of that paper (ll-ups lines 115–120, 183–184): `|ν(K)| ≤ g_s(K)` and `ν(T(p, q)) = −(p − 1)(q − 1)/2`, with `−s/2` as the model example. The same bullet quotes `ℷ_2(K)(t) = −s(K)t/2`, so `ℷ_2(K)′(0) = −s(K)/2`: on the right-handed trefoil this is `−1`, while the definition of Layer 9 requires `(2 − 1)(3 − 1) = 2`. EquivariantGlNLinkHomology §7.2, which defines `ℷ_N`, records a rescaling for `s̃_{P,α}` (its invariant is `−1/2` times Lewark–Lobb's) but none for `ℷ_N`, so nothing makes the sentence true as written. If the foam complex computes the mirror, the sign may change but the factor of two remains.

The smallest change: in §9.5 write "`−2` times its right derivative at `0` is a slice-torus invariant in the sense of this layer (their Theorem 1.5, stated for their Definition 1.1: `|ν| ≤ g_s` and `ν(T(p, q)) = −(p − 1)(q − 1)/2`)", change the Summary clause to match, state the bounds of their Theorem 1.7 and Proposition 1.8 in the same normalization (`g_s(K) ≥ |ℷ_N(K)(t)|/t`), and add the trefoil value at `N = 2` as a Check, with the sign that this roadmap's (non-mirror) convention gives.

## C01 — The Lean slice-torus bounds are over unoriented cobordisms, so they include invariance under reversal, which §9.3 neither states nor lists as an input

`IsSliceTorusBound.abs_sub_le` uses `TauCeti.cobordismDistance`, and Tau Ceti's `TauCeti.KnotCobordism` (KnotTheory/Cobordism.lean) records an orientable surface and the images of the two knots, with no orientation matching; the pin has `TauCeti.cobordismDistance_reverse_right`. Hence `IsSliceTorusBound ν` implies `ν K.reverse = ν K` (three lines at the pin: apply `abs_sub_le K.reverse K 0`). The README's Conventions make cobordisms oriented with `∂Σ = −L₀ ⊔ L₁`, and §9.3 (lines 1113–1115) says only "cobound a connected genus-`g` surface". For `s_N` the two readings agree, because the filtered homology is unchanged by reversal (EquivariantGlNLinkHomology §4.1, Wu's Corollary 1.5), but that section is not in the *Needs* of §9.2 or §9.3. The docstring of `IsSliceTorusBound` also claims the bounds for every `s̃_{P,α}`, whose reversal invariance no section states.

Say in §9.3 that the surface is not required to match the orientations of the knots, so that the bounds include `ν(−K) = ν(K)`; add EquivariantGlNLinkHomology §4.1 to the *Needs* of §§9.2–9.3; and either add reversal invariance of the reduced invariants to §9.5 or drop `s̃_{P,α}` from the docstring.

## C02 — The Downstream consumers list omits one consumer and one consumed section

KhovanovArcAlgebras cites §§7.1–7.2 here at its head (its §§7.3 and 7.5, and its supplier table), and is absent from the list (lines 1240–1257), although the Scope paragraph names it. SkeinLasagnaModules also cites §9.1 here (the behaviour of the Lee generators under cobordisms, in its §1.4), which its bullet does not mention. Add a bullet for KhovanovArcAlgebras and §9.1 to the SkeinLasagnaModules bullet.

## C03 — The description's list of what GeometricTopology supplies predates Layer 9

The description says the suppliers include "GeometricTopology (collars, isotopy extension, braid closures, the Wirtinger presentation)". Layer 9 at this head also takes Seifert's algorithm (§4.3), the braid presentation of torus knots (§4.11) and the concordance group and slice genus (Layer 6.1) from it, and names CombinatorialHeegaardFloer §§3.7, 3.10 as the other route to the Milnor conjecture. Text that would be right: "GeometricTopology (collars, isotopy extension, braid closures, the Wirtinger presentation, Seifert surfaces, torus knots, the concordance group and slice genus)".

## N01 — §4.4 makes the integrality of `z₁`, `z₂` a target but names no route

Lines 526–527 say "Prove `z₁, z₂ ∈ ℤ` for every move; this step is part of the target", after explaining that the source's argument does not give it. One sentence naming a route would help an implementer, for instance: evaluate the explicit integral equivalences of EquivariantGlNLinkHomology §3.1 on the simple resolution and compare with the foams of Lemmas 3.18–3.19 move by move.

## Verified sound

Previous findings at this head: R01 (supply cycle) repaired: the Summary now reads "The EquivariantGlNLinkHomology roadmap supplies the universal ring and its specializations, the complexes over the foam disk categories …", that roadmap's head names this one only as a downstream consumer, and the dependency check reports no cycle. C01 repaired ("Here `N ≥ 2` (Conventions)", with the `N = 1` values in the Check). C02 repaired for the two roadmaps it named (see C02 above for two further omissions). C03 repaired ("Prove that every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a smooth diffeotopy (`exists_diffeotopy_final_eq`)"). C04 repaired ("The two sides of MM11 are isotopic foams, so it holds without computation"). N01 repaired (Layer 8 in the *Needs* of §7.4; "needs only §§2.2 and 7.1"). The question on Lemma 3.22 was answered by making the step a target (N01 above).

| Statement | Instances tried | Values computed (README / source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 split specialization | `N = 2`, `Σ = (1, −1)`; `N = 3`, `Σ = (0, 1, −1)` | `e₁ ↦ 0`, `e₂ ↦ −1`, `Δ = 2`; `Δ = (−1)(1)(2) = −2`, `P = x³ − x`; ℚ suffices: etw line 817 | holds | none |
| 0.2 torus, sphere | `N = 1, 2` | torus `Σ ε(bᵢbᵢ^∨) = N`; sphere `ε(1) = 0` for `N ≥ 2`, `1` at `N = 1` | holds | none |
| 0.3 local relations | `N = 2`, `k = 0..3` | `ε(xᵏ) = 0, 1, e₁, e₁² − e₂`; neck cut at `a = x`: `ε(x² − e₁x) = 0`, gives `x`; wrong dual gives `e₁ + x`; Lemma 2.18 sign etw 661–678 | holds | none |
| 1.2 DG canopolis | `k = 2`, degree-one `δ₁, δ₂` | `(δ₁⊗1)(1⊗δ₂) = +δ₁⊗δ₂`, `(1⊗δ₂)(δ₁⊗1) = −δ₁⊗δ₂`; cross terms cancel; Convention 3.1 etw 998–1005 | holds | none |
| 1.4 homology functors | `sp_Σ` (ungraded), graded `φ` | EquivariantGlNLinkHomology §1.5 has both cases (bigraded when graded, cohomology in degree `i` otherwise) | holds | none |
| 2.2 crossing complexes | `N = 2`: (1,1), (2,1), (2,2); `N = 3`: (2,2) | thick label `max(a, b) + k`: (2,1) `k = 1` gives 3 > 2; (2,2) at `N = 3` keeps `k = 1`; Def 3.3 etw 1026–1066 | holds | none |
| 4.1 idempotent colorings | `ℤ[X]/(X² − 1)` | `(a + bX)² = a² + b² + 2abX`, so `b(2a − 1) = 0`, `b = 0`; Lemmas 2.28, 3.10, Def 3.11 etw 810, 1127, 1139 | holds | none |
| 4.2 splitting | `a ≥ b` | shift `t^k`, `k = |B∖A| = b − |A∩B|`; Lemma 3.13 etw 1172–1203; diagonal entries Lemma 3.15 etw 1284 | holds | none |
| 4.4 normalization | `N = 2` idempotents | `p₁ = (1 + x)/2`: `ε = 1/2 = 1/(λ₁ − λ₂)`; `p₂`: `−1/2`; Lemma 3.22 proof assumes `z₁, z₂ ∈ ℤ` (etw 1636–1638) | holds, gap made a target | N01 |
| 5.3 rank one | unknot and MM12 at `N = 2` | `End⁰(∅{1} ⊕ ∅{−1}) = ℤ ⊕ ℤ ⊕ ℤe₁`, rank 3; `Hom` of degree `−1` from `∅`: `(Λ₂)₀ = ℤ`; Lemma 4.6 etw 1875; Bar-Natan 8.6–8.9 bn 1534–1607 | holds | none |
| 5.4 scalars | MM6–MM15 | Lemmas 4.12–4.20 cover MM6–10, 12–15 (etw 1927–2541); MM11 skipped (etw 2434); `(a − b)·sp(u) = 0`, `sp(u) ≠ 0` gives `a = b`; Jacobsson 5.2, Blanchet 5.1 | holds | none |
| 6.1 movie presentation | colors forgotten | Prop 4.3 etw 1693–1700; KnottedSurfaceMovies §4.5 "Tangles in a ball" bullet at its head | holds | none |
| 6.3 closed surfaces | sphere, torus, degree ≠ 0 | `0`; `ε(mΔ(1)) = ε(N xᴺ⁻¹) = N`; nonzero-degree element of a degree-0 ring is `0` | holds | none |
| 7.3 sign fix | cited theories | CMW Thms 1.1–1.2 (cmw 108–117), Caprau Thm 3 (cap 2167), Vogel Thms A, B (vog 49–61) say what §7.3 says | holds | none |
| 7.4 `T`-family | `g = 1, 2, 3` | `h(1) = 2x − e₁`, square `e₁² − 4e₂ ↦ 4T`; values `2`, `0`, `8T`; `(ε ⊗ id)Δ(1) = 1` for the 2-labelled circle with `ε(1) = −1` | holds | none |
| 7.6 twisted mirror | zip, unzip, 2-labelled birth, death, saddle | exponents `1 − 0`, `1 − 1`, `1 − 0`, `1 − 0`, `1 − 2`; composite `1 + 1 − 1 = 1` | holds | none |
| 7.7 view from behind | (1,2) ladder | ETW define `b > a` by reflecting the `a ≥ b` complex (etw 1059–1061), as §7.7 says | holds | none |
| 8.1 `exists_diffeotopy_final_eq` | reflection; Tau Ceti's nearest theorem | `det = −1` excluded; `TauCeti.SmoothEmbedding.exists_diffeotopy_eqOn_of_isOrientationPreservingAt` gives agreement on compact sets only; `simp` makes no progress | true, not at pin | none |
| 8.2 sweep-around | v3 numbering | Thm 1.1 (mww 77), Remark 2.4 (300), Lemma 3.1, Prop 3.2, Thm 3.3, Cor 3.4, Def 3.5, 3.9–3.16, Soergel calculus in §3.4 (478) | holds | none |
| 9.1 Lee generators | split, merge, death | `Δ(e_λ) = c e_λ ⊗ e_λ`, `c ε(e_λ) = 1`, `ε(e_λ) = ∏(λ − μ)⁻¹`; `N = 2`: `1/2`, `−1/2`; LL Prop 4.9 (ll-ups 603) | holds | none |
| 9.2 genus bound | unknot | `j_r(U) = 2r − N − 1`; `(N − 1)χ = −2(N − 1)g`; LL Thm 1.1 (ll-nqo 99–110) | holds | none |
| 9.3 `s_N` | trefoil, `T(2,5)`, `T(3,4)`, `12n₃₄₀` | `n − O + 1 = 2, 4, 6`; Lobb `g = −s_n/(2(n−1))`, Lewark `s_N = s′/(1 − N) ∈ (2/(N−1))ℤ` (lobb-note 69–89, 109; lew 71–75, 221–224, 756) | holds | none |
| 9.4 `s_2 = s` | trefoil | degrees `1, 3 = s ∓ 1`, `s = 2`; LL Thm 1.2 states `2s ± 1` in its normalization (ll-nqo 115–116) | holds | none |
| 9.5 reduced, colored | trefoil; Wu | `s̃ = −2·(−1) = 2`; Thms 2.8, 2.18, 2.22, Prop 2.15 (ll-nqo 413, 817, 857, 706); Wu 1.15–1.18 (wu 290–317) | holds | none |
| 9.5 `ℷ_N′(0)` | `N = 2`, trefoil | README definition needs `2`; `ℷ_2′(0) = −s/2 = −1`; LL Def 1.1 has `−(p−1)(q−1)/2` (ll-ups 115–120, 183, 212) | false as stated | R01 |
| 9.5 equivariant summand | Prop 5.2, Def 5.3, Thm 5.5 | one summand of Euler characteristic 1; map of degree `ng` in their grading (ll-ups 938–945, 973, 999–1003) | holds | none |
| `IsSliceTorusBound` | zero function; `K.reverse` | `ν = 0` fails at `T(2,3)` (proved); `ν K.reverse = ν K` follows (proved at the pin) | sound; reversal implicit | C01 |
| `sliceGenus_torusKnot_of_isSliceTorusBound` | `(p, q) = (2, 3)`; parity | `(p−1)(q−1)` even for coprime `p, q`; `simp`, `rfl`, `simp_all` fail; consumed by EquivariantKhovanovHomology §7.5 | not padding | none |
| Headline: bidegree | `a`-labelled cup, saddle | Def 2.12: `(a², −a) ↦ a² − Na = −a(N − a)`; saddle `a(N − a)` (etw 505–516) | holds | none |

- Downstream use: functoriality in `ℝ³` (third headline; ETW Thm 4.5), 7 clauses: colored links → EquivariantGlNLinkHomology §§2.1, 3.2; cobordisms rel boundary → KnottedSurfaceMovies §§1.2, 4.5, KhovanovHomology §7.1; `φ` → EquivariantGlNLinkHomology §1.1; `KhR_N` → its §2.3 with §§1.2, 1.4, 2.2; movie maps → §§4.4, 5.2; independence → §5.4, KnottedSurfaceMovies §4.2; bidegree → §5.2, KhovanovHomology §7.6.
- Downstream use: functoriality in abstract `S³` (fourth headline; MWW Thm 4.9), 6 clauses: abstract spheres → DifferentialGeometry Layer 2; charts connected → `exists_diffeotopy_final_eq`; traces → KnottedSurfaceMovies §1.2; diffeomorphism invariance → §8.1; sweep-around → §8.2; meridians → GeometricTopology §4.4.3.
- Downstream use: Milnor conjecture from `s_N` (§9.3; consumed by EquivariantKhovanovHomology §7.5), 5 clauses: knots → `Knot`; genus bound → §9.2 with `TauCeti.cobordismDistance` (reversal: C01); torus value → §9.3 with GeometricTopology §4.11; `g_s` versus distance to the unknot → GeometricTopology Layer 6.1; upper bound → GeometricTopology §4.3. The unconditional statement elaborates at the pins; it is EquivariantKhovanovHomology's `sliceGenus_torusKnot`.
- Source locators checked against the text: about 92 (ETW 30, MWW 12, Lewark–Lobb 17 over two papers, Lobb 8 over two papers, Lewark 7, Wu 6, Bar-Natan 4, Clark–Morrison–Walker 2, Vogel 2, Jacobsson 2, Caprau 1, Blanchet 1).
- Library declarations opened at the pin: `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean), `TauCeti.SmoothEmbedding.exists_diffeotopy_eqOn_of_isOrientationPreservingAt` (Geometry/Manifold/SmoothIsotopy/Orientation.lean), `TauCeti.KnotCobordism`, `TauCeti.cobordismDistance`, `TauCeti.cobordismDistance_reverse_right` (KnotTheory/Cobordism.lean), `TauCeti.sliceGenus` (KnotTheory/Slice/Genus.lean), `TauCeti.torusKnot` (KnotTheory/TorusKnot.lean), `TauCeti.unknot` (KnotTheory/SmoothCircle.lean): 9.
- Cross-roadmap citations resolved: about 60, on main (Foams, KhovanovHomology, DiagrammaticCoherence, GeometricTopology, DGAInfinity, DifferentialGeometry, CombinatorialHeegaardFloer) and at the open heads of EquivariantGlNLinkHomology (Conventions 2–8, §§1.1–1.5, 2.1–2.3, 3.1–3.2, 4.1–4.2, 5.1–5.4, 6.1–6.3, 7.1–7.2) and KnottedSurfaceMovies (§§1.2, 3.1, 4.1, 4.2, 4.4, 4.5); all found.
- Dependency check on this head: `depcheck: 49 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No process words, pull-request numbers or machine paths in the two files; no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. `#check @name` for the three declarations with binders matches the README; no binder lost.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules, KhovanovArcAlgebras (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main). EquivariantGlNLinkHomology owns specializations, totalized complexes, Gaussian elimination, tangle complexes, Reidemeister equivalences up to homotopy, colorings and the filtration invariants; this roadmap owns their DG refinement, normalization, the functors and the concordance properties. EquivariantKhovanovHomology owns `s^F` and the unconditional `sliceGenus_torusKnot`; this roadmap owns the deduction from slice-torus bounds. CombinatorialHeegaardFloer owns the route through `τ`. No object has two owners.

Source independence: 40 passages compared with 13 sources (the locators above and the proof plans of §§5.3, 8.1, 9.3 and the Lean docstrings), none shared beyond forced statements; largest share etw, about 67 of about 120 locators; contents compared with etw: Layers 4 and 5 run parallel to its §§3.2–4.3, an order the *Needs* lines of §§4.4, 5.2, 5.3 and 5.4 force; Layers 0–3 and 6–9 have no counterpart there: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- Bondal–Kapranov and Keller (vocabulary of §1.2), Rasmussen §3 and Mackaay–Turner–Vaz (§9.4), Beliakova–Hogancamp–Putyra–Wehrli and Robert–Wagner (§§7.1–7.2, 7.6): outside this round's sample and not reopened; the last two were checked by the previous review.
- Lobb, *A slice genus lower bound*, §5.4 and the content of §3: only the section headings and Theorem 1.1 were read.

## Source issues

- **Gap** in etw at the proof of Lemma 3.22, p. 27: the source says integrality of the rescaled foams on simple resolutions makes the integral equivalences integer multiples of the rescaled ones; it should justify that the comparison scalar, a priori a unit of the split coefficient ring, is an integer; affects the proof.
- **Misprint** in etw at Remark 2.16, first bullet, pp. 12–13: the source says the degree-zero endomorphisms of any vertex-free web are one-dimensional; it should exclude webs with closed components, a circle at `N = 2` giving dimension three; affects nothing.

## For the human reviewers

- none
