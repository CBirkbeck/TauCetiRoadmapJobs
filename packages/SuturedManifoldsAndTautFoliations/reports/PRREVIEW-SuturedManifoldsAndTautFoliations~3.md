# Review of SuturedManifoldsAndTautFoliations (pull request #7152 at 380ae0a)
**Verdict:** needs changes

**Summary.** Changes are needed. All eight findings and four small corrections of the previous review are repaired, and the repair of the one-sided boundary case agrees with Gabai's own exception. A full reading finds two further statements of Layer 6 that fail on the solid torus `D² × S¹` foliated by meridian discs, which is a foliation §5.2 itself produces: the sutured Euler class inequality of §6.3 (with its closed analogue on `S² × S¹`), and the realization theorem of §6.4. Each has a one-clause repair. There is one small correction and no format note. One question on §2.3 is carried over; nothing new is left for a human to decide.

## R01 (P2) — The Euler class inequalities of §6.3 fail for the product foliations of `D² × S¹` by discs and of `S² × S¹` by spheres

An implementer cannot prove §6.3 as stated, and §6.4, §7.1 and §9.1 use it. §6.3 (lines 571–576) asserts "`|⟨e(F), [S]⟩| ≤ χ_s₋(S)` for every admissible surface in a taut foliation of a sutured manifold with toral boundary, so that `x_s*(e(F)) ≤ 1`", and Thurston's `x*(e(TF)) ≤ 1` for every Reebless foliation. The Summary (lines 19–20) repeats the first.

Take `M = D² × S¹` with `γ = T(γ) = ∂M` and the foliation by the discs `D² × {θ}`. It is a taut foliation of this sutured manifold in the sense of §4.1: it induces on the boundary torus the suspension of the identity, and `{p} × S¹` is a closed transversal through every leaf. It is the foliation §5.2 gives for the taut meridian disc `D`. `D` is admissible, a leaf, with `χ_s(D) = 1` and `χ_s₋(D) = 0`. The canonical boundary section along `∂D` is the outward normal of `D`, so `⟨e(F), [D]⟩ = χ(D) = 1`. Hence `1 ≤ 0` is claimed, and since `x_s([D]) = 0` the dual norm of `e(F)` is infinite. On the closed side, the product foliation of `S² × S¹` is Reebless with `⟨e, [S²]⟩ = 2` and `x([S²]) = 0`. Yazdi's inequality, in his §3.4, has `|χ_s(S)|` on the right, which holds here (`1 ≤ 1`); the passage to `χ_s₋` and to the dual norm is what fails.

Smallest change: in §6.3 and in the Summary sentence, assume that no leaf is a sphere or a disc. For boundary transverse to the foliation, §4.2's Reeb stability shows that this excludes exactly these two product foliations. The second bullet of the route of §7.1 ("so `⟨e(F), z⟩ = −x(z)`", line 621) needs the same clause: for `z = [D]` the value is `+1` and `x(z) = 0`; the inequality `x ≤ x_sg` is trivial there.

## R02 (P2) — The realization theorem of §6.4 and of the Summary fails for the solid torus

§6.4 (lines 584–586) and the Summary (lines 21–23) state it for every compact orientable irreducible `M` with empty or toral boundary and `H₂(M, ∂M; ℝ) ≠ 0`. `M = D² × S¹` meets these hypotheses: `H₂(M, ∂M; ℝ) = ℝ·[D]`. Since `x([D]) = 0`, the dual unit ball of the Conventions' `x*` is the single point `0`, a vertex. The route of §6.4 takes the taut surface `D` and the foliation of §5.2 by meridian discs, whose class pairs to `1` with `[D]` (R01), not `0`. No foliation transverse to `∂M` does better: by §6.1, `⟨e(F), [D]⟩` is the signed count of the tangencies of `D` with `F`, the unsigned index sum is `χ(D) = 1` by Poincaré–Hopf with the outward boundary section, so the pairing is odd. This is Yazdi's relative parity condition (his §1.1).

For irreducible `M` with toral boundary other than the solid torus, `∂M` is incompressible, a taut surface has no disc or sphere component, and the route gives `⟨e(F), [S]⟩ = χ(S) = −x([S])` as intended.

Smallest change: add "`M` not a solid torus" (equivalently, `∂M` incompressible) in §6.4 and in the Summary. A Check beside the one on `S³` would record the instance.

## Deferred findings

- D01 — stands

## C01 — In §3.2 the Alexander polynomial statement does not follow from the minimality of the Seifert-algorithm surface

Lines 355–357 say the surface of Seifert's algorithm on a reduced alternating diagram "is of minimal genus, so that the genus of an alternating knot is half the degree span of its Alexander polynomial". For a Seifert surface `F` with Seifert matrix `V`, `Δ(t) = det(V − tVᵀ)` has span `2g(F)` exactly when `det V ≠ 0`. Minimal genus does not give this: the Kinoshita–Terasaka knot has genus `2` and `Δ = 1`. The statement is the Crowell–Murasugi theorem, whose extra input is that `det V ≠ 0` for the surface of a reduced alternating diagram; no section of this roadmap or of GeometricTopology §4.3 supplies it. Either name that input as part of the target (Crowell 1959; Murasugi 1958), or drop the clause after "so that" and keep the Check on the trefoil and the figure-eight as an illustration.

## Questions for the author

- The first direction of §2.3 (lines 259–261) excludes only spheres and discs with boundary in `R(γ)`. Gabai's hierarchy theorem (§3.1) restricts each surface to meet every component of `R(γ)` in parallel coherently oriented nonseparating curves or arcs; does Gabai I, Lemma 3.5, carry the same restriction for this direction? I tried three decompositions along conditioned surfaces (a meridian disc and an annulus with boundary in the sutures of a solid torus; a disc crossing the sutures of a ball) and found no counterexample, and I could not read Gabai I or Scharlemann.

## Earlier findings

- R01 — repaired: "a foliation of `(M, γ)` is called taut in the interior when every leaf meeting `int M` meets one" (§4.1), used in §§4.4, 5.1 and 5.2. Gabai's existence theorem, as Calegari states it (*Foliations and the Geometry of 3-Manifolds*, Theorem 5.27 (3)), has this exception when `∂M` equals `R₊(γ)` or `R₋(γ)`. The README's one-sided case is wider (toral sutures allowed) and is right: on `P × S¹` with `R₊` one boundary torus and the other two toral sutures, the leaf `R₊` meets no transversal.
- R02 — repaired: the clause on the irreducibility of `M(α)` is gone from §7.4 and from the Summary.
- R03 — repaired: "it is of minimal genus when its Euler characteristic is the largest among such surfaces" and "a Seifert surface of a non-split link" (§3.2), with the unlink Check.
- R04 — repaired: "for a compact oriented surface `F`, closed components allowed" and "a connected `F` other than the sphere" (§2.1).
- R05 — repaired: "and `H₂(M, ∂M; ℝ) ≠ 0`" in §6.4 and the Summary, with the `S³` Check. The solid torus remains: R02 of this report.
- R06 — repaired: "a properly embedded incompressible surface" (Summary).
- R07 — repaired: "GeometricTopology §§5.4.1 and 4.3" (Layer 3) and "GeometricTopology Layer 10 and GeometricTopology §5.4.1" (Layer 4); the other Dependencies paragraphs are in the same form.
- R08 — repaired: "`Guts(B_f) = M\\N(F)` is the product sutured manifold `F × [0, 1]`, not empty" (§8.4).
- D01 — not repaired: deferred (D01).
- C01–C04 — repaired: depth zero when `R(γ) = ∅` (§4.4); irreducibility asked only for the tautness of preimages (§7.2, and `thurstonNorm_transfer` has no `IsSphereBoundsBall`); product terminals with the passage to balls (§3.1); "with `γ ≠ ∅` and trivial fundamental group" (§2.1).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 classes (sample) | `K ⊊ ∂M`; AlgebraicTopology §6.4 | triad duality `H^k(K, ∂₁K) ≅ H_{m−k}(K, ∂₀K)` is stated there | route supplied | none |
| 1.3 Checks | `F × I`, `K = ∂F × I`; `K = ∂M` | degree-one projection gives `χ₋ ≥ χ₋(F)`; `H₂(M, ∂M) ≅ H¹(F)`, annuli and discs, `x = 0` | true | none |
| 1.4 taut surfaces (sample) | `∂`-compression of pants; `n` copies | pieces have `χ ≤ 0`, `χ₋` drops by 1; a nonnegative relation contains a 0/1 one (top level set of the potential) | true; matches Agol Def. 3.3 | none |
| 2.1 products, balls | `F = D²`, `T²`, `S²`; `π₁ = 1` | taut ball; taut; reducible; pushed-in boundary sphere bounds a ball on the far side, discs force one suture | true | none |
| 2.2 sutured norm (sample) | `A(γ) = ∅`; Yazdi §1.1 solid torus; doubling | admissible allows boundary in `R(γ)`, `χ_s = χ`; `1 − 6/2 = −2`; `χ(DS) = 2χ(S) − k` | matches Yazdi Defs. 2.11–2.14 | none |
| 2.5 fibres (sample) | taut `S'` in the fibre class | components lift to `F × ℝ`, each `±F` or `∂`-parallel annulus; `χ₋ = x` forces one | true; Kitayama Ex. 2.4 needs "connected" | source issue |
| 3.1 hierarchy (sample) | Juhász Def. 8.1, Thm. 8.2; `F` closed | product terminal, `Sᵢ` connected, parallel nonseparating curves or arcs; annulus then product discs | matches | none |
| 3.2 Murasugi, alternating (sample) | unlink discs; unlink annulus; Kinoshita–Terasaka | `S² × I` reducible; `χ = 0 < 2`; genus 2, span 0 | first two consistent; span clause not implied | C01 |
| 4.1, 5.1, 5.2 one-sided | `T² × I`, `R₊ = ∂M`; `T² × I`, `R₊ = T² × 0`, `T(γ) = T² × 1`; `P × S¹` | annuli spiralling: interior fibres over `S¹`, boundary leaf meets no transversal | true; agrees with Calegari Thm. 5.27 (3) | none |
| 4.2 stability (sample) | Yazdi Thms. 2.4–2.6 | transverse boundary in 2.5 and 2.6; none in 2.4 | matches | none |
| 5.2 Gabai's theorem (headline) | solid torus, `S = D`; `T² × I`, vertical annulus | disc foliation, suspension of the identity on `∂M`; annulus fibration | true | none |
| 5.3 closed form (headline, Lean) | compression at genus `g ≥ 2`; null union; `c = 0` | `χ₋`: `2g − 2 → 2g − 4` both ways; rest has smaller `χ₋`; excluded by `hc` | true | none |
| 6.1 Euler classes (sample) | Yazdi Defs. 3.2, 3.9, 3.10, Prop. 3.12 | outward section on transverse tori; index sum; `w₂` parity | matches | none |
| 6.3 inequalities | `D² × S¹` by discs; `S² × S¹` by spheres | `⟨e, [D]⟩ = 1`, `χ_s₋(D) = 0`; `⟨e, [S²]⟩ = 2`, `x = 0` | false | R01 |
| 6.4 realization (sample, headline) | `D² × S¹`; `Σ_g × S¹`; `T² × I`; Anosov torus bundle | ball `{0}`, pairing odd; `±(2g − 2)` realized; `{0}` realized by the fibration (twice) | false for the solid torus | R02 |
| 7.1 norms (sample, headline, Lean) | `Σ_g × S¹`; `T³`; `S³`, empty family | `‖[Σ_g]‖₁ = 4g − 4 = 2(2g − 2)`; `0 = 0`; `0 ≤ 0` | true; Kitayama Thm. 2.22, Yazdi Thm. 2.18 | route clause in R01 |
| 7.2 covers (sample, headline, Lean) | `d = 1`; `ℓ¹` argument; Yazdi Thm. 2.19, Prop. 2.20 | transfer is the inverse; `d‖z‖₁ ≤ ‖p^! z‖₁`; no irreducibility in sources | true | none |
| 7.3 Dehn's lemma (sample) | Kitayama Cors. 2.23, 2.24 | connected boundary, `f⁻¹(f(∂S)) = ∂S`; cites Gabai I 6.23, 6.22 | matches | none |
| 7.5 zero-surgery (headline, Lean) | unknot; trefoil | `0 = 0`; `x = 0`, genus `1` from `π₂ = 0` | consistent with the pinned statement | none |
| 7.6 connectivity | Yazdi Thm. 5.3 | closed orientable `M`, possibly disconnected surfaces | matches | none |
| 8.1 normal surfaces (sample) | Agol §4 | 4 + 3 disc types, `7t` coordinates, `mF = G + H` | matches | none |
| 8.4 guts (headline) | Agol Lemmas 4.1, 4.3, Cor. 4.2; fibred `f` | hypotheses agree; `Guts = F × I` | matches | none |
| 9.2 fully marked | Gabai–Yazdi Thm. 1.1, Cors. 1.2, 2.7 | `S'` homologous; `S' = S` under uniqueness; tori compressible | matches | none |
| 9.4 Penner maps (sample) | primitive integral matrix of size ≥ 2; discreteness of `Σ n_b μ(b)` | `λ > 1`; minimum attained; `λ^r i = i` forces `i = 0` | route consistent | none |
| 9.5 monodromy (sample) | Yazdi's `W`, `g = 3` | `det W = 1`, `det(W − I) = −4 = −(g + 1)`; word and order of twists as in Yazdi | matches | none |
| 9.6 Yazdi (headline, Lean) | `a = (0, 2 − 2g)`; `u[S] + v[F]`; Seifert bases | `(2g − 2)·u ≤ (2g − 2)·u + 2·v` in absolute values, equality on `S`; `b₁ ≤ 1` over `S²(≤3)`, `P²(≤1)` | consistent with `EulerClassNormOne` | none |

- Source locators checked against the text: Yazdi 27 (§1.1; Thms. 1.2, 2.2, 2.4–2.6, 2.18, 2.19, 3.1, 5.3; Lemmas 2.3, 4.1; Props. 2.20, 3.12; Cor. 6.8; Defs. 2.8–2.14, 3.2, 3.9, 3.10; Rems. 4.2, 6.9; §§3.1, 3.3, 3.4; §4 Steps I–III); Agol 9; Kitayama 9; Gabai–Yazdi 4; Juhász 2.
- Library declarations opened at the pin: `TauCeti.GabaiZeroSurgeryGenusTheorem` (`LowDimTopology/DehnSurgery/ZeroSurgeryGenus.lean`); `TauCeti.EulerClassBounded`, `TauCeti.EulerClassNormOne`, `TauCeti.YazdiEulerClassOneTheorem` (`Geometry/Manifold/Foliation/EulerClass.lean`); `TauCeti.Foliation.Taut` (`Geometry/Manifold/Foliation/Taut.lean`); `TauCeti.FibersOverCircle` (`Topology/MappingTorus/Basic.lean`). No predicate for a fibred knot and no Thurston norm at the pin.
- Cross-roadmap citations resolved: GeometricTopology on main (§§5.3, 5.4.1, 7.3, 10.2, 10.3 read; the other cited sections found with their subjects); AlgebraicTopology §§6.3–6.4 and CharacteristicClasses §§2.1–2.3 on main; GeometricTopologyPartII §§11.1–11.3 and SeifertFiberedSpaces §§2.2, 3.2 at their open heads.
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`. The worker's automatic checks all passed; nothing outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the six theorems. `#check @` shows every section binder present, `TauCeti.Orientable (𝓡 3) M` included. The docstring's reason for not stating the irreducibility of the zero-surgery was tested: the statement with a `TauCeti.DehnFilling` along the preferred longitude runs out of the default heartbeats, with and without the library's local instance.
- Downstream use: `exists_taut_foliation_of_norm_minimizing`, 7 clauses: closed orientable smooth `M` → Mathlib, `TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`; `c ≠ 0` → `TauCeti.secondHomology`; smooth embedded representative → `EmbeddedRepresentative`, `Manifold.IsSmoothEmbedding`; norm-minimal → `thurstonNorm` (§7.1 for wild representatives); `χ < 0` → `TauCeti.eulerChar`; taut foliation with leaves → `TauCeti.Foliation`, §§4.1, 5.2.
- Downstream use: `TauCeti.GabaiZeroSurgeryGenusTheorem`, 6 clauses: `K` → `SmoothCircleEmbedding`; every `Φ` → §7.5's collar route; `Y` → `TauCeti.DehnFilling`; generator → `Submodule.span`; `minimalGenus` → §§7.1, 7.5; `seifertGenus` → GeometricTopology §4.3.
- Downstream use: `TauCeti.YazdiEulerClassOneTheorem`, 5 clauses: closed orientable `M` → §9.6; `IsHyperbolic` → GeometricTopology §8.6 with SeifertFiberedSpaces §§2.2, 3.2; `Even e` → `a = 2b`; `EulerClassNormOne` → §7.1 and Lemma 5.1; no smooth taut `F` → §§4.1, 6.1, 9.2, 9.3 (the foliation there is on a hyperbolic `M`, outside R01's two instances).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§1.1, 1.5, 5.4.1, 11.2 | yes, main | yes | |
| 1.1 | AlgebraicTopology §§6.3, 6.4 | yes, main | yes: fundamental classes; the triad form of Poincaré–Lefschetz duality | |
| 1.2, 1.4 | GeometricTopology §§8.1, 8.3 | yes | yes | |
| 1.3, 2.2, 6.4, 8.2, 8.4 | GeometricTopologyPartII §11.1 | yes, open head | yes: norm, dual norm, integral dual vertices | |
| 2.1, 2.3, 3.1, 4.1 | GeometricTopology §5.4.1 | yes | yes: sutured manifolds, conditioned surfaces, tautness, hierarchy with product terminals | |
| 2.1 | GeometricTopology §8.1 | yes | yes | |
| 3.2, 7.3, 7.5 | GeometricTopology §§4.3, 4.3.2 | yes | yes; no Crowell–Murasugi determinant statement there | C01 |
| 4.1, 4.2 | GeometricTopology §§10.1, 10.2 | yes | yes: closed case of Reeb stability and Novikov–Rosenberg | |
| 6.1, 9.2 | GeometricTopologyPartII §11.2 | yes | yes | |
| 6.1 | CharacteristicClasses §§2.1, 2.2, 2.3 | yes | yes | |
| 6.2, 6.3, 7.1 | GeometricTopologyPartII §11.3 | yes | yes: closed irreducible case | |
| 7.1 | GeometricTopology §§7.2, 8.2 | yes | yes: `SSet.homologyL1Seminorm`; prime decomposition | |
| 7.4, 7.5 | GeometricTopology §§1.5, 5.1, 5.2, 5.3, 8.1, 11.2 | yes | yes; §5.3 states `property_R` and leaves its proof elsewhere | D01 |
| 8.1, 8.3 | GeometricTopology §§8.1, 8.3, 11.2 | yes | yes: normalization, triangulations | |
| 9.2 | GeometricTopology §7.3 | yes | yes: finite-volume hyperbolic manifolds are irreducible and atoroidal | |
| 9.4, 9.5 | GeometricTopology §§1.7.2, 9.3 | yes | yes: Dehn twists and sign; bigon criterion | |
| 9.6 | GeometricTopology §§5.2, 8.4, 8.6, 10.3, 11.2 | yes | yes: §8.6 is the pinned geometrization statement; §10.3 states `yazdi_infinite_family` | D01 |
| 9.6 | SeifertFiberedSpaces §§2.2, 3.2 | yes, open head | yes: fibre exact sequence; vertical tori outside `S²(≤3)`, `P²(≤1)` | |

Overlap check: read VirtualFibering and GeometricTopologyPartII (open) and GeometricTopology (main), and searched the open roadmaps and main for sutured manifolds, the Thurston norm, Murasugi sums, guts, lw-taut surfaces and fully marked surfaces. Sutured manifolds and the combinatorial hierarchy belong to GeometricTopology §5.4.1; the norm on `H₂(M, ∂M)`, smooth Euler classes and Thurston's inequality to GeometricTopologyPartII Layer 11, whose scope table assigns the realization theorem, the singular norm and Yazdi's family away from it; all are cited here. VirtualFibering, TamenessAndTheCoveringTheorem and GeometrizationAndItsConsequences cite this roadmap's sections and restate none. The guts of ScalarCurvatureAndHyperbolicVolume §7.3 are those of the characteristic submanifold, another object. Nothing has two owners.

Source independence: 34 passages compared with 6 sources (Yazdi, Gabai–Yazdi, Agol, Kitayama, Juhász, Calegari), none shared beyond forced phrases; largest share Yazdi, 47 of about 125 locators; contents compared with Yazdi (arXiv v4, §§1–7): independent (Layers 1–8 have no counterpart there; Layer 9 takes its §6 before its §§4, 5 and 7, as §9.6 needs §9.3).

Research link: Layers 2–5 are Gabai's construction of taut foliations from sutured hierarchies (Gabai, 1983), which Agol (2008) combines with Layer 8's guts in his criterion for virtual fibering; Layer 9 is Yazdi's and Gabai–Yazdi's 2020 refutation of Thurston's Euler class one conjecture. This rests on the README and on Agol §§3–5, Yazdi §1 and Gabai–Yazdi §1, which I read.

Scope: mainstream mathematics — Gabai, J. Differential Geom. 18 (1983) and 26 (1987); Agol, J. Topol. 1 (2008); Yazdi and Gabai–Yazdi, Acta Math. 225 (2020). Venues verified in Kitayama's bibliography (Gabai, Agol) and through Crossref (the two Acta papers); the arXiv texts were read. The author's name matches no cited source.

## Not verifiable

- Gabai I (J. Differential Geom. 18, 1983): no readable copy. Theorems 4.2, 5.1 and 5.5 and Corollaries 6.13, 6.18, 6.22 and 6.23 were checked through Juhász, Kitayama, Yazdi and Calegari's book; Lemmas 3.5 and 3.12 and both directions of §2.3 were not.
- Gabai II, Corollary 2.4 (§7.4), and Gabai III (§7.5): no readable copy; Gabai III was checked through Kitayama, Theorem 2.18 and Corollaries 2.19 and 2.21.
- Gabai's two Murasugi sum papers and *Genera of the alternating links* (§3.2, in the sample): paywalled; the Murasugi sum statement was seen only as Juhász quotes it.
- Penner, Penner–Harer and Farb–Margalit (§9.4, in the sample): no legal copy read; the route was checked by computation, the locators were not.
- Scharlemann, Cantwell–Conlon, Tollefson–Wang, Tollefson, Floyd–Oertel, Oertel, Roussarie, Haefliger and Thurston's memoir: not read; checked only where Agol, Yazdi or Kitayama restate them.

Automatic checks set aside as false positives: the listing of elaborated signatures reads the word "that" in the module docstring, after a line ending in "theorem", as a declaration; and it reports the binder `[Orientable (𝓡 3) M]` as dropped from four theorems, where it is present in each elaborated type, printed as `TauCeti.Orientable`.

## Source issues

- **Error** in Yazdi, *On Thurston's Euler class one conjecture*, at Theorem 1.2 (introduction): the source says every vertex of the dual ball of a compact irreducible manifold, possibly with toral boundary, is realized; it should assume nonzero second homology and exclude the solid torus; affects a stated result.
- **Error** in Yazdi, *On Thurston's Euler class one conjecture*, at Theorem 3.1 (§3): the source says the dual norm of the Euler class of any Reebless foliation is at most one; it should exclude the product foliations of the sphere bundle and the disc bundle over the circle; affects a stated result.
- **Misprint** in Yazdi, *On Thurston's Euler class one conjecture*, at Remark 6.9: the source says Example 3.13 shows Corollary 6.8 fails beyond four sutures; it should be Example 3.14, the solid torus with six sutures; affects nothing.
- **Error** in Kitayama, *A survey of the Thurston norm*, at Example 2.4: the source says every incompressible surface in the class of a fibre is isotopic to it; it should say every connected one, since three parallel copies with one reversed are incompressible; affects a stated result.

## For the human reviewers

- none
