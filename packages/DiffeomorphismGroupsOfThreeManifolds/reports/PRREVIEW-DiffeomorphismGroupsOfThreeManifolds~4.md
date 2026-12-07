# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 4931d34)

**Verdict:** needs changes

**Summary.** Changes are needed: five findings. The analytic theory of singular Ricci flows that Layers 6–8 consume still has no owner (the one earlier finding this head does not repair). Four statements are wrong as written: the definition of primitive spheres in §3.2 is satisfied by every sphere, the Nil theorem of §8.2 lacks "non-Haken", the first least-area input of §5.2 fails for a torus bounding a twisted I-bundle, and the higher-dimensional Check of §7.2 says the opposite of Hitchin's theorem. There are four small corrections and one format note; nothing is left for a human to decide.

## R01 (P1) — The singular Ricci flow theory that Layers 6–8 consume still has no owner

Without it nobody can complete §§7.2–7.4, §8.2, `Diff(RP³ # RP³)` in §8.1, or the three Layer 7 statements of `Suggested.lean`. The contract "From singular Ricci flows" (README lines 1156–1163) still ends "No such roadmap exists yet; these statements are the boundary", and §6.1 (lines 791–794) and the scope (lines 1064–1065) still assign the statements to "a singular Ricci flow roadmap".

I searched main and the 385 open roadmap pull requests again for singular Ricci flows, Kleiner–Lott, Bamler–Kleiner, Ricci flow spacetimes and Ricci flow through singularities. Only this pull request mentions them. Poincare3D stops at Ricci flow with surgery (its Layers 2–7), and RicciFlow has nothing on flows through singularities.

The smallest repair is unchanged. Either make the statements of §6.1 targets of this roadmap (Layer 6 already carries their locators), or have a roadmap placed after Poincare3D own them and cite it by section. Either way the sentence "No such roadmap exists yet" goes.

## R02 (P2) — The primitive spheres of §3.2 are not Hatcher's: as defined, every sphere is one, so the reduction to §3.3 says nothing

An implementer who follows §3.2 can satisfy it without doing any work, and §3.3 then has to prove the whole theorem. The normalization (lines 492–495) asks only for one horizontal plane `P_i` per ball `B_i`, transverse to `M_t`. The surgery bullet (lines 503–505) then defines the result as spheres "each meeting every relevant plane in no circles and so lying in a slab between consecutive planes (Hatcher's **primitive spheres**)". Take every `P_i` below all the `M_t`: the planes are transverse, there are no circles, nothing is surgered, and the original family is "primitive".

Hatcher's Proposition 1.1 (Hatcher1983 lines 93–104) gives each ball finitely many planes `P_i1 < … < P_in`, after a deformation of `ℝ³`, with `M_t` between the extreme ones and the part of `M_t` between adjacent planes an *elementary surface*: boundary circles horizontal, every vertical line meeting it in a connected set, and the upward- and downward-facing parts with disjoint closures of their projections (lines 81–92). A primitive sphere is an elementary surface capped by horizontal discs (lines 206–214), and §3.3's projection to a horizontal plane needs exactly that. The sentence about singularities "of the types occurring generically in `k`-parameter families" is not in Hatcher's §1 and does not give it. Nor is the surgered object "a family, over `Sᵏ`" (line 503): after truncation the number of spheres jumps with `t`, and the factors vary by isotopy only over the strata of a stratification of `Sᵏ × [0, 1]` (lines 172–205).

Repair: in the normalization, state the conclusion of Proposition 1.1 (several planes per ball, elementary pieces between adjacent planes) and Proposition 1.2 (the circles made round); define elementary surfaces and primitive spheres by the three conditions, in the roadmap's words; and say that the primitive spheres form families over the strata, which is what the reassembly bullet (Hatcher's Proposition 4.1) then has to handle.

## R03 (P2) — §8.2 states the Nil theorem without "non-Haken", and it is false for the Heisenberg nilmanifold

Lines 978–980 claim the homotopy equivalence `Isom(M, g₀) → Diff(M)` for every closed connected `M` with Nil geometry. Take `M = H(ℝ)/H(ℤ)`, a torus bundle over the circle with monodromy `[[1, 1], [0, 1]]`, hence Haken. By Waldhausen (GeometricTopologyPartII §8.3) `π₀ Diff(M) ≅ Out(H(ℤ))`, which surjects onto `GL₂(ℤ)` and is infinite, while `Isom(M, g₀)` is a compact Lie group with finitely many components. So the inclusion is not surjective on `π₀`.

The source's Theorem 1.1 is printed without the hypothesis (BK2023 line 23), but its abstract says "non-Haken" (line 8) and so do Lemmas 2.4, 2.5, 2.7 and 3.1, which the route of §8.2 uses (lines 128, 167, 273, 467). §8.3 already applies §8.2 to non-Haken manifolds only. Repair: "for a closed connected non-Haken three-manifold `M` with `TauCeti.HasGeometricStructure M .nil` …".

## R04 (P2) — The first least-area statement of §5.2 is false for a torus that bounds a twisted I-bundle over a Klein bottle

Lines 719–720 make it a target that "an embedded incompressible torus in a closed orientable irreducible Riemannian three-manifold is homotopic to an embedded torus of least area among the tori homotopic to it". Let `M̃ = T² × ℝ/4ℤ` and `τ(x, y, s) = (x + 1/2, −y, −s)`, a free orientation-preserving involution, and `M = M̃/τ`, with the metric `f(s)²(dx² + dy²) + ds²`, `f(s) = 2 − cos(πs/2)`. `M` is closed, orientable and irreducible, and the image `T` of `T² × {1}` is an incompressible torus. A torus homotopic to `T` lifts to `M̃` with degree one onto the `T²` factor, and the projection does not increase area since `f ≥ 1`. So its area is at least `1`, with equality only if it lies over `s = 0`, that is inside the Klein bottle `T² × {0}/τ`, which contains no embedded torus. The tori `T² × {s}` have area `f(s)² → 1`. The infimum is not attained by an embedded torus.

The theorem of Freedman, Hass and Scott has this second alternative: the least-area map is an embedding or double covers a one-sided Klein bottle. Repair: state the alternative, or add the hypothesis that the torus bounds no twisted I-bundle over a Klein bottle, and note in the route that the vertical tori over simple closed geodesics in `X` satisfy it (each side is a circle bundle over an orientable surface with boundary). I did not read Freedman–Hass–Scott (paywalled); the counterexample is computed.

## R05 (P2) — The higher-dimensional Check of §7.2 is false, and PositiveScalarCurvature §6.2 says the opposite

Lines 882–884: "Hitchin's exotic spheres carry metrics of positive scalar curvature in different path components of `Met_PSC` (PositiveScalarCurvature §6.2)". Hitchin's exotic spheres carry no metric of positive scalar curvature at all. PositiveScalarCurvature §6.2 states exactly that (`exists_smooth_sphere_isEmpty_positiveScalarMetrics`: `PositiveScalarMetrics` is empty). An empty `Met_PSC` agrees with "empty or contractible", so the Check does not show that the theorem is three-dimensional.

The intended fact is about the standard sphere: `Met_PSC(Sⁿ)` is not path connected for `n ≡ 0, 1 (mod 8)`, `n ≥ 8` (Hitchin, *Harmonic spinors*, Adv. Math. 14 (1974); the round metric and its pullback by a diffeomorphism with nonzero α-invariant lie in different components). I did not open Hitchin's paper; Bamler–Kleiner 2019 (BK2019 lines 63–65) cites it for the same point. PositiveScalarCurvature does not state this, so the Check would cite Hitchin directly.

## C01 — The route for `Met_CC` in §7.2 stops one step short

Line 877 says "For `Met_CC`, take `L = Sᵏ`". Theorem 9.1 then gives a family ending in conformally flat metrics, not in `Met_CC`. The source finishes with its Lemma 9.2 (BK2019 lines 4596–4599 and 4697–4702): a conformally flat metric on a quotient of the round sphere or cylinder has a unique normalized conformal factor making it a metric in `Met_CC`, continuous in the metric and trivial on `Met_CC`. Add that step with its locator.

## C02 — The connected-sum statement of §8.1 needs both summands different from the sphere

Lines 962–963 take `M = P₁ # P₂` "with `P_i` irreducible". `S³` is irreducible, and for `P₁ = S³`, `M = S³` the statement fails: `Diff(S³) ≃ O(4)`, while the stabilizer of the equatorial sphere is homotopy equivalent to `O(1) × O(3)`. Read "irreducible and not diffeomorphic to `S³`".

## C03 — §1.2 states the relative restriction fibration only for `N` disjoint from `A`, but §§3.1 and 4.2 use it with `∂N ⊆ A`

Line 195 assumes "closed `A ⊆ M` disjoint from `N`". §4.2 (line 624) cites §1.2 for `Diff(M, ∂M) → E(S, M, ∂S)` with `∂S ⊆ ∂M`, and §3.1 (lines 467–470) for half-balls and half-discs fixed on part of their boundary. Add the case of a properly embedded `N` with the embedding fixed near `∂N` to §1.2, or say in §§3.1 and 4.2 that this form is proved there.

## C04 — The module docstring gives a wrong reason for not stating `Diff(RP³ # RP³)`

`Suggested.lean` lines 47–48 say Tau Ceti has "no smooth `RP³`". It has one: `Projectivization.instChartedSpace` and `Projectivization.instIsManifold` in `TauCeti/Geometry/Manifold/Instances/Projectivization.lean` make `ℙ ℝ (Fin 4 → ℝ)` a smooth manifold. What blocks the statement is the model: that structure is modelled on `Fin 3 → ℝ`, and `TauCeti.ConnectedSum` needs an inner product space as model. Say that instead.

## N01 — Three sentences to tidy

§1.3, lines 245–246: "so if `O(n) → Diff(Sⁿ⁻¹)` and `Diff(Dⁿ, ∂) ≃ ∗` then" lacks "is a homotopy equivalence" after the first map. §1.2, line 212: `Emb(Dⁿ, M)` is homotopy equivalent to the frame bundle through the stated map; it does not deformation retract onto a space it does not contain. The word "yet" in the singular Ricci flow contract (line 1162) goes with R01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 CW type, `cwType_diff`, `cwType_discDiff` | `n = 1, 2` | `n = 2`: mean of `id` and π-rotation has `D = 0` at centre, set not convex; degree 1 inside, 0 outside | true | none |
| 1.2 restriction, collars, linearization | `x + x²`; `N` with `∂N ⊆ A` | `t⁻¹f(tx) = x + tx²`; 1-jets at `∂M` form a convex set; stated case excludes `∂S ⊆ ∂M` | true; scope short | C03 |
| 1.3 `Diff(Sⁿ) ≃ O(n+1) × Diff(Dⁿ, ∂)` and the iff | `n = 1, 2, 3, 6` | Hatcher1983 line 1791 states it for all `n`; `n = 3` both sides true; `n = 6`: `π₀ = ℤ/28` | true | N01 |
| 2.1 action, isometry groups | flat `T³` | point group of order `2³·3! = 48`; `π₀ Diff(T³) = GL₃(ℤ)` infinite | true | none |
| 2.2 uniqueness of `Met_κ` | `S¹`, `T³`, genus 2, lens covers | de Rham §8 (deRham1950 lines 614–638) and Milnor 12.7 (line 1667) support odd `n`; PartII Layer 10 step 5 at `b = 1` gives `{±r′_j} = {±r_j}` | true for `dim ≥ 2` | none |
| 2.3 local sections | round `S³`; lens space | `ρ₀` trivial, `φ_g = D_g`; centralizer a torus, `c(g)` unique up to it | true | none |
| 2.4 metric form | `S²`, `S³` | BK2017 Lemma 2.2 (lines 272–296): same four conditions in dimension 3; `Met_1(S²) ≅ Diff(S²)/O(3)` | true | none |
| 3.1 equivalent forms | route against the Appendix | forms (1), (4), (5), (6), (7) at Hatcher1983 lines 1793–1854; fibrations and disjunction step match | true | none |
| 3.2 cutting | all planes below every `M_t` | no circles, no surgery, family unchanged yet "primitive"; Hatcher needs elementary pieces (lines 81–104) | definition vacuous | R02 |
| 3.3 filling primitives | definition of 3.2 | with 3.2's definition the statement is the Theorem itself; with Hatcher's it is §§5–13 | depends on R02 | R02 |
| 3.4 Smale conjecture, `contractibleSpace_discDiff_three` | `π₁`, `π₃`; `D⁴` | `π₁ O(4) = ℤ/2`, `π₃ = ℤ²`; `Diff(D⁴) → Diff(S³)` onto by Cerf plus a reflection | true | none |
| 4.1 spaces of surfaces | `T² × S¹`; pseudo-Anosov fibre; torus fibre of finite order | Hatcher1999 lines 38–63: circle; `π₁E = π₁Diff(Σ₂) = 0`; central extension of `ℤ` by `ℤ²` is `ℤ³` | true | none |
| 4.3 Hatcher–Ivanov, both Lean statements | `D³`, solid torus, Sol, flat `ℤ/2` manifold, disconnected `M` | `π_i = 0`; Sol: case (iii) gives 0; flat: `π₁ = ℤ` from the `z`-action; predicate includes connectedness | true | none |
| 5.1 fibre-preserving | HKMR 3.9.1, 3.9.2 | HKMR lines 2154, 2176: both as stated | true | none |
| 5.2 least-area inputs | torus semi-bundle `M̃/τ`, `f = 2 − cos(πs/2)` | infimum of area `1`, attained only by the double cover of the Klein bottle; tori `T² × {s}` have `f(s)² > 1` | first input false | R04 |
| 5.2 bounded deviation | product metric on `ℍ² × S¹` | McCulloughSoma lines 244–248 match; projection to `α × S¹` is area non-increasing | true | none |
| 5.3 McCullough–Soma, two Lean statements | `Σ(2, 3, 7)` | `1/2 + 1/3 + 1/7 = 41/42 < 1`; Main Theorem, 9.3, 9.2 at lines 32, 107, 122 | true | none |
| 6.1 interface | orientable versus not | BK2019 Thm 3.16 (line 536), BK2017 Thm 2.14 (line 444): orientable, as README now says | true; unowned | R01 |
| 6.2 continuous families | round `λ² g_{S³}` | `λ² − 4t`, extinct at `λ²/4`; Defs 4.4, 4.16, 4.19, Thms 4.1–4.3, L 4.20, C 4.24, D 4.30, L 4.33–4.35 present | true | none |
| 7.2 Theorem 9.1, `Met_PSC`, `Met_CC` | `T³`; Hitchin spheres; `L = Sᵏ` | BK2019 lines 4517–4529 match (a)–(d); Hitchin spheres: `Met_PSC = ∅`; `Met_CC` needs Lemma 9.2 | true; Check false | R05, C01 |
| 7.3 hyperbolic metrics | nonorientable `M` | BK2017 lines 1050–1070: orientation cover, free involution, as README now says | true | none |
| 7.4 `generalizedSmaleConjecture` | `S³`, `RP³`, `L(m, 1)` | `κ > 0` forces orientable (free elements of `O(4)` have `det 1`); HKMR Table 2 lines 276–288 match the Check | true | none |
| 8.1 `S² × S¹`, sums | `P₁ = S³`; `π₀` | Hatcher2003 lines 9–30 match; `π₀ = (ℤ/2)³`; `S³`: `O(4)` versus `O(1) × O(3)` | true except `S³` summand | C02 |
| 8.2 Nil | `H(ℝ)/H(ℤ)` | `π₀ Diff = Out(H(ℤ))` infinite, `π₀ Isom` finite | false without non-Haken | R03 |
| 8.3 assembly | eight geometries, JSJ | spherical, hyperbolic → 1; `S² × S¹` → 2; Nil, `ℍ² × ℝ`, `SL₂~` → 3, 4 or 5; flat, Sol, nontrivial JSJ → 5 | exhaustive | none |

- Source locators checked against the text: about 105, in Hatcher 1983, 1999, 2003, McCullough–Soma, Hong–Kalliongis–McCullough–Rubinstein, Bamler–Kleiner 2017, 2019, 2022, 2023, Kleiner–Lott, de Rham 1950 and Milnor 1966.
- Library declarations resolved at the pins: all 31 of the Tau Ceti contract and the Mathlib ones used; opened: the two Haken predicates and `IsHakenSurfaceEmbedding`, `HasGeometricStructure`, `ModelGeometry`, `IsConstantCurvatureTensor`, `DiscDiff`, `SmaleConjecture`, `chartCInftyTopology`, `Projectivization.instIsManifold`, `ConnectedSum.chartedSpace`.
- Cross-roadmap citations resolved: 36 (GeometricTopology on main; GeometricTopologyPartII and CerfTheory at their open heads; PositiveScalarCurvature, AlgebraicTopology §8.11a, RiemannianGeometry and MinimalSurfaces MS5, MS7, DifferentialGeometry, DeRhamCohomologyAndDuality Layer 5, Poincare3D, FourManifolds). PositiveScalarCurvature §6.2 fails (R05).
- Elaboration: `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else; the fifteen elaborated types match their README statements and no binder is lost.
- One-tactic probe: `infer_instance`, `rfl` and `simp` close none of the twelve sorried statements; the three proved corollaries are marked as checks.
- Dependency check: `depcheck: 49 roadmaps, 215 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Title and description agree with the head.
- Earlier findings (review at f7ae7fb): R01 not repaired ("No such roadmap exists yet"); R02 repaired in part (least-area inputs are now targets of §5.2; see R04); R03–R07 and R09 repaired; R08 repaired as to wording and titles, but the new §3.2 lost the definition (R02 here); C01–C05 and N02 repaired; N01 repaired except "yet".

Downstream use: Smale conjecture (README §3.4; `contractibleSpace_discDiff_three`, `smaleConjecture`), 5 clauses: `O(4)` → Mathlib `Matrix.orthogonalGroup`; `Diff(S³)` with its topology → `TauCeti.Diff`, `Diffeomorph.weakWhitneyTopology`; the inclusion → `TauCeti.continuousOrthogonalToDiffSphere`; homotopy equivalence of that map → `TauCeti.SmaleConjecture`; `Diff(D³, ∂)` → `TauCeti.DiscDiff 3`. Route: §§3.1–3.3, with §3.2's definition open (R02).

Downstream use: generalized Smale conjecture (README §7.4; `generalizedSmaleConjecture`), 7 clauses: closed connected 3-manifold → Mathlib instances; `g` → `Bundle.ContMDiffRiemannianMetric`; curvature `κ` → `IsConstantCurvatureTensor`; `κ ≠ 0` → hypothesis; `Isom(M, g)` → `TauCeti.Isom` with the bundle of `g`; the inclusion → `RiemannianIsometry.toDiff`; homotopy equivalence → `ContinuousMap.HomotopyEquiv`. Route: singular Ricci flows → no owner (R01).

Downstream use: classification for prime manifolds (README §8.3, final target), 6 clauses: geometrization → `TauCeti.GeometrizationConjecture`; constant curvature case → §7.4; `S² × S¹` → §8.1; non-Haken Nil → §8.2 (hypothesis missing there, R03); non-Haken `ℍ² × ℝ`, `SL₂~` → §5.3; Haken → §4.3 with GeometricTopologyPartII §8.3.

Overlap check: read CerfTheory, GeometricTopologyPartII, GeometricTopology (main), Poincare3D, TeichmullerGeometry; Cerf's `π₀ Diff⁺(S³) = 0` is CerfTheory's, the statement of the Smale conjecture GeometricTopology §3.4's and its proof this roadmap's (GeometricTopologyPartII's scope table names Layer 3 here), Waldhausen, developing maps and lens spaces GeometricTopologyPartII's, Ricci flow with surgery Poincare3D's; nothing has two owners. Ownership against the open pull requests was checked by search across their heads.

Source independence: 12 passages compared with 9 sources, none shared; largest share Bamler–Kleiner 2019, about 45 of about 140 locators; contents compared with Bamler–Kleiner 2019: independent (§§6.1, 6.2, 7.1, 7.2 follow its §§3, 4, 5–8, 9 in an order the *Needs:* lines force, 7.1 bundling four sections), and with Hatcher 1983: independent (its section titles are gone; Layer 3 opens with the Appendix).

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023. Rests on the README's overview and on the introductions of Bamler–Kleiner 2019 and 2023, which I read.

## Not verifiable

- Freedman–Hass–Scott 1983 (§5.2): paywalled; not read. R04 rests on a computed example.
- Soma 2006, Lemma 2.1 (§5.2): paywalled; not read.
- Hitchin 1974 (R05): not opened; the README does not cite it.
- Dugundji 1951, Hanner 1951, Hirsch (§1.1): not readable from a legal place; AlgebraicTopology §8.11a cites the same Dugundji theorem.
- Weil 1964, Raghunathan, Grove–Karcher 1973 (§2.3): paywalled; not read.
- Hatcher 1976, Laudenbach–Zambrano 1979, Ivanov 1979 (§§3.1, 4.3): not read; Hatcher 1983 and 1999 state what they are cited for.

Automatic checks set aside as false positives: the rule against `letI` in a theorem's signature flagged the generalized Smale conjecture, where the `letI` installs `g` as the Riemannian structure that the pinned `Isom` reads; an instance binder would need an extra hypothesis tying it to `g`.

## Source issues

- **Error** in BK2023 at Theorem 1.1, p. 1 (arXiv v2): the source says the inclusion of the isometry group is a homotopy equivalence for every compact connected manifold modelled on Nil; it should be for non-Haken ones, as the abstract and Lemmas 2.4 and 2.5 assume; affects a stated result.

## For the human reviewers

- none
