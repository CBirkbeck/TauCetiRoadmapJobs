# Review of CerfTheory (pull request #3782 at 51b3a74)

**Verdict:** needs changes

**Summary.** Changes are needed. The four findings of the previous review are repaired, but this full pass found four others. Cerf's isotopy lemma in §2.7 is false as stated: the diffeotopy cannot be the identity near V₀ ∪ V₁ ∪ U. The definition of a generic path of Morse data in §3.3 demands a condition that is not generic, so its density theorem fails. Two further sentences are false (the "Equivalently" clause of §5.1 and a Check of §1.2). There are three small corrections and no format notes. For the human reviewers: Milnor, Gompf–Stipsicz and Cerf's Lecture Notes volume are behind paywalls and were not read.

## R01 (P1) — Cerf's isotopy lemma in §2.7 is false as stated: the diffeotopy cannot be the identity on a neighbourhood of V₀ ∪ V₁ ∪ U

§2.7 (line 468) asks for a diffeotopy Φ, "the identity on a neighbourhood of `V₀ ∪ V₁ ∪ U`", and diffeomorphisms `h_t` of `[0, 1]` with `f_t = h_t ∘ f₀ ∘ Φ_t⁻¹`. An implementer cannot prove this, and §3.4's "No event" step is built on it.

Absolute case. Take `W = [0, 1] × S¹`, `V₀ = {0} × S¹`, `V₁ = {1} × S¹`, `U = ∅`, `f₀ = r` and `f_t = r + (t/4)·r(1 − r)·cos θ`. Then `∂_r f_t ≥ 3/4`, `f_t = 0` exactly at `r = 0`, and `1 − f_t = (1 − r)(1 − (t/4) r cos θ)` vanishes exactly at `r = 1`. So every `f_t` is a triad function without critical points, hence excellent. If Φ₁ were the identity on a neighbourhood N of V₀, then `f₁ = h₁(r)` on N; but `f₁` depends on θ for every small `r > 0`.

Relative case. On a cornered triad, U is a collar of the vertical face and `f₀(U) = [0, 1]`. If Φ_t is the identity on U, then `f₀ = h_t ∘ f₀` on U, which forces `h_t = id`. An excellent path that moves one critical value by a bump supported away from U then has no such pair `(Φ, h)`.

What Cerf proves is the version in which Φ_t only preserves V₀ and V₁: the stratum of f is locally the orbit of `Diff(W; V₀, V₁) × Diff([0, 1]; 0, 1)`, and the orbit map is a locally trivial fibration (*La stratification naturelle*, Chapter I, §3.1, property 3°, p. 24). §2.7 has no locator at present, and this is the one it needs.

The smallest change: ask for Φ_t with `Φ_t(V_i) = V_i`, and state separately that Φ_t can be taken to be the identity on U when `h_t` is the identity on `f₀(U)` (for instance, when the critical values do not depend on t; the route's last step then uses a field that vanishes on U). §3.4's "No event" and the isotopy of decompositions in Conventions 10 ("fixing a neighbourhood of V₀") then need one sentence saying how the collar of V₀ is restored.

## R02 (P1) — §3.3's generic paths of Morse data are not dense: tangencies between an attaching sphere and a belt sphere of the next lower index occur at isolated times and cannot be removed

§3.3 (line 594) defines a generic path as one that is "Morse–Smale except at finitely many times", where the only failure allowed is between two critical points "of the same index", and then asks to prove density. The route (line 621) says the spheres meet "at all times transversally when `ind q = ind p + 1`". That sentence is false, and so is the density theorem.

For `ind q = ind p + 1` the two spheres have complementary dimensions in the level. In a one-parameter family, tangencies between them are a codimension-one event: a finger move of one sphere across the other. Concretely, take `m = 3` and `W = S² × [0, 1]`, with an excellent f whose only critical points are a cancelling pair: p of index 1 below q of index 2. The middle level is a torus in which the belt circle `S⁺(p)` and the attaching circle `S⁻(q)` meet once. Change ξ in a band below q so that `S⁻(q)` makes a finger move across `S⁺(p)`. Both ends are Morse–Smale, with 1 and 3 transverse intersection points. Every nearby path still has exactly two critical points, and the number of transverse intersection points is locally constant in t, so each nearby path has a time at which the pair `(p, q)`, of indices 1 and 2, is not transverse. None is generic in §3.3's sense.

The source cited there asks for less. Laudenbach, *Reidemeister–Singer*, §1.5, requires no connecting orbit between critical points when the index condition forbids one, and connecting orbits between points of equal index only at finitely many times, each crossed transversally. It imposes nothing on pairs of different index that are allowed to be joined.

The smallest change: replace "Morse–Smale except at finitely many times" by the condition that, outside the finitely many slide times, no trajectory runs from p to q whenever `f(p) < f(q)` and `ind q ≤ ind p`. In the route, say that for `ind q > ind p` tangencies occur at isolated times and move the attaching map by an isotopy; §3.4's "No event" already covers this. The Summary has the same claim (lines 27–28: the spheres fail to be transverse "only at isolated times, each of which is a single handle slide"); restrict it to pairs of handles of the same index.

## R03 (P2) — The "Equivalently" sentence of §5.1 is false for functions that are flat at the boundary levels

§5.1 (lines 749–751) says a function ℓ of the lemma is the height composed with a diffeomorphism isotopic to the identity "relative to the complement of `S² × [δ, 1 − δ]` for some `δ > 0`". The lemma only assumes that ℓ is the height outside `S² × [0, 1]`.

Take `ℓ = z + ε·b(z)·h(x)`, with h the height of S², `b(z) = exp(−1/z − 1/(1 − z))` on `(0, 1)` and `b = 0` elsewhere, and ε small. Then `∂_z ℓ > 0`, so ℓ has no critical point, and ℓ is the height outside `S² × [0, 1]`. But ℓ differs from the height at points with z arbitrarily close to 0. A diffeomorphism φ that is the identity off `S² × [δ, 1 − δ]` gives `height ∘ φ = height` on `S² × [0, δ)`, so `ℓ ≠ height ∘ φ`.

The smallest change: write "relative to the complement of `S² × [0, 1]`", which is what §2.6's field gives (it vanishes where `∂_t` of the path does).

## R04 (P2) — The first Check of §1.2 calls the triad space an affine subspace; it is a convex open subset of one

The Check (lines 225–227) says "the triad space is an affine subspace of `C^∞(S² × [0, 1])`". Let b be a bump with maximum 1, supported off U. Then `height + λb` lies in the space for small λ. For `λ = 2` it takes a value above 1, so it is not in the space, yet it is an affine combination of two members. The conditions on the range and on `f⁻¹(0)` and `f⁻¹(1)` are not affine.

The smallest change: "a convex open subset of the affine subspace of functions equal to the height on U", which agrees with the convexity bullet above it.

## C01 — In the first Check of §3.2a the belt sphere of the saddle's 1-handle on a surface is two points, not a circle

Line 585 has "the belt circle of the saddle's 1-handle meeting the attaching circle of that 2-handle once". For `m = 2` and index 1, Conventions 9 gives a belt sphere of dimension `m − λ − 1 = 0`. The attaching circle of the 2-handle contains exactly one of its two points. The conclusion (a cancelling pair) stands; write "belt sphere (two points)".

## C02 — The second Check of §3.5 says the hypothesis `V₀ ≠ ∅` "is needed", but without it the indefinite form is empty, not false

If `V₀ = ∅` and W is nonempty, every decomposition has a handle of index 0, as the Check says. The premise "no handles of index `0` or `m`" then never holds and the statement is vacuously true. Say that the hypothesis is what makes the statement non-empty.

## C03 — §5.2's last step needs the map to be the identity near the cap, not only on it

"From the ball to the sphere" (lines 827–831) makes `A ∘ f` the identity on a closed cap B and then calls its restriction to the complementary ball "the identity near the boundary". Being the identity on B gives this only on the boundary sphere itself. Cut along a smaller concentric cap `B′` inside the interior of B; the stronger statement of the fourth bullet then applies.

## Questions for the author

- §3.2a cites Milnor, Theorem 7.6 and its construction, for the statement that after a slide the attaching sphere of q is the band sum of the old one with a parallel copy of the attaching sphere of p. As I remember it, Theorem 7.6 is homological (the left-hand discs realise a given basis of `H_λ(W, V)`) and assumes `2 ≤ λ ≤ n − 2` and all critical points on one level. Is there a locator for the geometric band-sum statement in all indices (Gompf–Stipsicz, §5.1, perhaps)? I could not read Milnor or Gompf–Stipsicz.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 triad functions, Checks | x, (eˣ−1)/(e−1), x² on [0,1]; annulus with both circles in V₁ | derivatives >0 at ends; x²′(0)=0; f=1 on ∂, f>0, so interior minimum | true |
| 1.2 `isOpen_and_dense_excellent_rel` | [0,1], f=x, g=x+ε; U=W; closed W | g not triad so clause vacuous; f=f₀ on U gives df=df₀ on cl U; interior values in (0,1) | true |
| 1.2 Check "affine subspace" | height+λb, λ=2 | value z+2>1 at max of b; λ small is in the space | false (R04) |
| 1.3 stacking Check | f=f′=x | x/2 on [0,1] and (1+(x−1))/2=x/2 on [1,2] | true |
| 2.1 `IsBirthDeathPoint` | x³; x³−y²; x⁴; x³+y³ | D³=6; Hessian diag(0,−2); D³=0; kernel of dimension 2 | true |
| 2.2 normal form, local picture (sampled) | x³+σx, σ=−3 | critical x=±1, values ∓2; gap (4/(3√3))(−σ)^(3/2)=4 | true |
| 2.3 strata, Cerf p. 24 (sampled) | cerf1970 lines 743–751; two copies of [−1,1] | 1° codimension-one submanifold; 2° C⁰ density; coincidence a+(b−a)=b at t=½, speeds 2(b−a), 0 | true |
| 2.4 graphic Check | f_t=½+(x³−sx)/(2(1−s)) | f(1)=1, f(−1)=0; f′(±1)=(3−s)/(2(1−s))>0; locus t=½+3x² | true |
| 2.5 `exists_isGenericPath_mem_nhds` (sampled) | constant path at excellent f; U=∅; F=F(0,·) on U | constant path meets every field of `IsGenericPath`; no critical point on cl U at any t | true |
| 2.6 lifting | X_t; x+tb on [0,1] | d/dt f_t(Φ_t x)=∂_t f−∂_t f=0; Φ_t=(x+tb)⁻¹ | true |
| 2.7 isotopy lemma (sampled) | annulus, f_t=r+(t/4)r(1−r)cos θ; cornered collar | ∂_r f_t≥¾; f₁ depends on θ near r=0; f₀(U)=[0,1] forces h_t=id | false (R01) |
| 3.1 gradient-like fields (sampled) | ∓y², metric 2Σdy²; (−2u,2v); (u,−v) | gradient ∓y; eigenvalues ±2≠±1; df(ξ)=−2u²−2v²<0 | true |
| 3.2 Morse–Smale, dimension count (sampled) | ind q ≤ ind p; upright torus | sum m−2−(ind p−ind q) ≤ m−2 < m−1; level = 2 circles, the two S⁰ coincide | true |
| 3.2a single moves (sampled) | reordering hypothesis vs Milnor's K_p∩K_q; S² Check, m=2 | K_p∩K_q = asc(p)∩desc(q); belt sphere dimension 2−1−1=0 | true; Check wording (C01) |
| 3.3 generic Morse data (sampled) | m=3, cancelling pair, finger move | dim S⁺(p)+dim S⁻(q)=2=dim level; counts 1 and 3, locally constant | density false (R02) |
| 3.4 events (sampled) | §2.4 path on [−1,1] | max at −√(s/3) (index 1) above min at +√(s/3) (index 0): cancelling pair | true; "No event" rests on R01 |
| 3.5 handle-move theorem, indefinite form | S²: (1,0,1) vs (1,1,2) handles; V₀=∅ | χ=2 both; V₀=∅ forces an index-0 handle, premise never holds | true; Check (C02) |
| 4.1 level-preserving maps (sampled) | Σ=S¹, rotation by 2πρ(z) | ρ=0 on z≤⅓, 1 on z≥⅔: identity near both ends | true |
| 4.2 twists (sampled) | ρ_s = convex combination of r, M(r), 1 with M a smoothing of max(r,¼) | ρ_s≥r, ρ_s(1)=1, constant near 0 once ρ_s(0)≥¼; γ=id below ½ | true (previous R04 repaired) |
| 5.1 `exists_path_height` (sampled) | ℓ=z+εb(z)h(x), b flat at 0 and 1 | ∂_zℓ>0; ℓ≠z for z near 0 | lemma true; "Equivalently" false (R03) |
| 5.1 Moser step, Checks | dℓ=±c·dz | (1−s)+sc>0; zero at s=1/(1+c) for −c | true |
| 5.2 reductions, `pathConnectedSpace_discDiff_three` (sampled) | reflection of S³; cap B | degree −1, A∘f=id; identity on B gives identity on ∂(complement) only | true; route (C03) |
| 5.3 `cerfTheorem` | −I; S⁶ | det(−I₄)=1; π₀Diff⁺(S⁶)=ℤ/28 | true |
| 6.1 four-handles (sampled) | reflection; D⁷∪D⁷ | reflection extends linearly over D⁴; Γ₇=ℤ/28 gives an exotic S⁷ | true |
| 6.2 Laudenbach, Laudenbach–Poénaru | k=0 reflection; k=1 mirror (θ,r(x)); reversal (θ̄,r(x)) | mirror reverses orientation, trivial on π₁; reversal preserves orientation | true (previous R03 repaired) |

- Earlier findings, all repaired: R01 ("openness taken inside that space", `isOpen_and_dense_excellent_rel`); R02 (§3.2a "owned here", no citation of the excluded roadmap left); R03 ("An orientation-preserving diffeomorphism of `M_k`", mirror `(θ, x) ↦ (θ, r(x))`); R04 ("a smoothing of `max(r, s)`"). C01–C09 and N01–N03 are applied.
- Source locators checked against the text: 44. Cerf 1970: Ch. I §3.1 1°, 2°, 3°, p. 24 (cerf1970 lines 743–762), its reference to [3], pp. 29–35, §4.1 pp. 27–28, Ch. II §§1–3. Laudenbach 2014: §1.2, §1.5, §2. Laudenbach 2023: 30, as in the previous round. Gay–Kirby: Definitions 2.11, 2.12, Theorem 4.5. Laudenbach–Poénaru: Theorems A, A′, §2 pp. 338–342.
- Library declarations opened at the pin: `TauCeti.CerfTheorem` and `TauCeti.SmaleConjecture.cerfTheorem` (`Geometry/Diffeomorphism/Cerf.lean`), `TauCeti.DiscDiff` (`Geometry/Diffeomorphism/Disc.lean`), `TauCeti.Diffeotopy.toPath`, and the 14 further names of the supplier contract, each found in its file. `Geometry/Manifold/Corners/Face.lean` has local faces only, so the docstring's reason for not stating §1.3 holds.
- Cross-roadmap citations resolved on main (30 sections): MorseTheory §§1.1–1.3, 2.2, 2.3; GeometricTopology §§1.1, 1.3, 1.3.1, 1.4, 3.1–3.4, 8.1, 8.2; HeegaardFloer §1.0a, §1.5; GaugeQuiltFieldTheory §3.1 (read in full); DifferentialGeometry Layer 3, 5.5b, 10.2; AutomorphismsOfFreeGroups §§1.2, 1.4; FourManifolds §1.4; CombinatorialHeegaardFloer §5.5; DiagrammaticCoherence §1.5. GeometricTopologyPartII §8.3 at its open head (a consumer).
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. Nothing changes outside the folder; no machine paths in the files.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else. `#check @` of the declarations agrees with the README statements; `IsTriadFunction` drops `[IsManifold (𝓡∂ m) ∞ W]`, which its body does not use.
- Padding probe: none of the five theorems closes with `infer_instance`, `rfl` or `simp`; `cerfTheorem` follows in the library only from the unproved `SmaleConjecture`.
- Pull request text: the title and description agree with the head (a new roadmap, suppliers on main, the 11 declarations listed).

Downstream use: Cerf's theorem `TauCeti.CerfTheorem` (GeometricTopology §3.4; GeometricTopologyPartII §8.3), 5 clauses: Diff(S³) with weak Whitney topology → `TauCeti.Diff`; O(4) → Mathlib `Matrix.orthogonalGroup`; reference map → `TauCeti.orthogonalToDiffSphere`; `Joined` → Mathlib; proof → §5.2 (§§5.1, 2.6, 4.2; GeometricTopology §§1.1, 3.1, 3.3, 3.4).

Downstream use: handle-move theorem (§3.5), 5 clauses: compact triad → GeometricTopology §1.3.1; abstract decomposition → Conventions 10, GeometricTopology §1.3; isotopy → Conventions 10; the four moves → §3.2a; generic path of Morse data → §3.3, whose definition is not generic (R02), and §3.4 through §2.7 (R01).

Downstream use: relative one-parameter theorem (§2.5; KnottedSurfaceMovies), 8 clauses: triad → Mathlib manifold, `CompactSpace`, `T2Space`, `hV`, `hV₀₁`; triad function → `IsTriadFunction`; path → `ContMDiffMap` on ℝ × W with flat ends; excellent ends → `IsExcellent`; frozen region → `hU`, `hFU`, `hUcrit`; neighbourhood → Tau Ceti weak Whitney; generic → `IsGenericPath`; cornered triads → not stated, docstring says why.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, SurfacesInFourManifolds, GeometricTopology (open revisions and main), MorseTheory, FourManifolds, GaugeQuiltFieldTheory. Absolute one-parameter theory: GaugeQuiltFieldTheory §3.1 (cited). Closed-manifold theory and birth–death normal form: HeegaardFloer M.5 (cited). Proof of `TauCeti.CerfTheorem`, π₀ Diff(D³, ∂) = 0, handle calculus of cobordisms: this roadmap (the others cite it; GeometricTopology disclaims handle calculus). Contractibility of Diff(D³, ∂): DiffeomorphismGroupsOfThreeManifolds. Nested-eye families: FourManifolds.

Source independence: 10 passages compared with 5 sources (Cerf 1970 p. 24 and §4.1; Laudenbach 2014 §1.5; Laudenbach 2023 §1.2, (1.1), Lemma 2.3, §5.4; Gay–Kirby Theorem 4.5; Laudenbach–Poénaru Theorem A′ and p. 342), none shared beyond technical terms. Largest share Laudenbach 2023, about 33 of 75 locators; contents compared with Laudenbach 2023 (§§1–5): layers independent, only the route bullets of §5.1 follow its sections, in the order of the proof's dependencies. Milnor, Gompf–Stipsicz and Cerf 1968 could not be read.

Research link: Layer 5 proves Cerf's Γ₄ = 0 theorem (Cerf 1968) by Laudenbach's route (Laudenbach 2023); Layers 2–3 are Cerf's one-parameter theory (Cerf 1970; Laudenbach 2014) as used for handle calculus and, by Gay–Kirby (2015), for Morse 2-functions; Layer 6 is Laudenbach–Poénaru (1972). Rests on the README's references and the texts read.

## Not verifiable

- Milnor, *Lectures on the h-cobordism theorem* (§§3–5, Theorems 3.13, 4.1, 5.4, 7.6 with their pages): paywalled; the sources service found no legal copy.
- Cerf, *Γ₄ = 0*, Lecture Notes in Math. 53 (main theorem, pp. 29–35, Appendice): paywalled. Cerf 1970 does cite its pp. 29–35 for properties 1° and 2°.
- Gompf–Stipsicz, *4-Manifolds and Kirby Calculus* (Theorem 4.2.12): paywalled.
- Laudenbach, Ann. of Math. 97 (1973), and Astérisque 12 (1974); Hirsch, Chapters 2–3; Gluck 1962; Smale 1959; Hatcher 1983; Hatcher–Wagoner: not read this round (no legal copy found in the previous round).

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *h-cobordism* (about 14 locators, all of §3.2a's single moves), Gompf–Stipsicz Theorem 4.2.12 (the handle-move theorem) and Cerf's Lecture Notes 53 (Cerf's theorem) are paywalled; wording and locators were not checked against them.
- The route bullets of §5.1 (README lines 757–792) follow §§1–5 of Laudenbach, arXiv:2306.12837v1, in order, with its definition and lemma numbers; the wording is the roadmap's own.
