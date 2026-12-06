# Review of CerfTheory (pull request #3782 at 2a9c340)

**Verdict:** needs changes

**Summary.** Changes are needed. There are four findings. One headline of `Suggested.lean`, the openness of excellent triad functions, is false as written. Layer 3 builds the handle-move theorem on HomotopySpheres §1.2, which the project does not allow as a supplier, and no other roadmap owns handle moves. The statement of Laudenbach's theorem in §6.2 leaves out "orientation-preserving" and fails for k = 0 and k = 1. The isotopy route in §4.2 asks for an auxiliary family that cannot exist. There are nine small corrections and three format notes, none blocking. For the human reviewers: several cited texts are behind paywalls, including the locator for Cerf's theorem itself.

## R01 (P1) — The Lean statement `isOpen_and_dense_excellent` is false: excellent triad functions are not open in the whole function space once ∂W is nonempty

As written, the acceptance test cannot be proved for any triad with boundary. Take W = [0, 1] with Mathlib's `𝓡∂ 1` structure, V₀ = {0}, V₁ = {1} and f(x) = x. This f is a triad function and is excellent, having no critical points. For ε > 0, f + ε has (f + ε)⁻¹(0) = ∅ ≠ V₀, so it is not a triad function. Yet f + ε → f in Tau Ceti's weak Whitney topology: only the order-0 chart tests move, and they move by ε. So every neighbourhood of f leaves the set whose openness the first conjunct asserts (`Suggested.lean`, lines 141–142). By GeometricTopology §1.3.1 (existence), the same happens on every triad with nonempty boundary. The README is right: §1.1 states openness *inside* ℱ(W; V₀, V₁). The absolute statement also belongs to GaugeQuiltFieldTheory §3.1, as the docstring itself says. This roadmap's own target is the relative form of §1.2.

The smallest change is to replace the declaration by the relative statement, with openness taken inside the triad space. The following elaborates at the pins, in the file's `CerfOneParameter` section context:

```lean
theorem isOpen_and_dense_excellent_rel {V₀ V₁ U : Set W}
    (hV : V₀ ∪ V₁ = (𝓡∂ m).boundary W) (hV₀₁ : Disjoint V₀ V₁) (hU : IsOpen U)
    (f₀ : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯) (hf₀ : IsTriadFunction m V₀ V₁ f₀)
    (hUcrit : closure U ∩ TauCeti.criticalPoints (𝓡∂ m) f₀ = ∅) :
    (∀ f : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯, IsTriadFunction m V₀ V₁ f → EqOn f f₀ U →
      IsExcellent (𝓡∂ m) f → ∀ᶠ g in 𝓝 f,
        IsTriadFunction m V₀ V₁ g → EqOn g f₀ U → IsExcellent (𝓡∂ m) g) ∧
    {f | IsTriadFunction m V₀ V₁ f ∧ EqOn f f₀ U} ⊆
      closure {f | IsTriadFunction m V₀ V₁ f ∧ EqOn f f₀ U ∧ IsExcellent (𝓡∂ m) f}
```

Name it in §1.2, and let §1.1 cite GaugeQuiltFieldTheory §3.1 for the absolute case (C01).

## R02 (P1) — Layer 3 takes the ordered handle decomposition and the single handle moves from HomotopySpheres §1.2, which may not be cited as a supplier, and no other roadmap owns them

The handle-move theorem (§3.5) is stated in terms of reorderings, creations and cancellations, and handle slides. §3.4 compares decompositions event by event using the same operations. All of these, and the ordered handle decomposition itself, come from HomotopySpheres §1.2. That roadmap is on the project's list of roadmaps that are never to be cited as suppliers. As a result, the objects the headline theorem is written in have no admissible owner.

The citations are in Conventions 9 and 10 (lines 126–128), the *Needs:* lines of §§3.2, 3.4 and 3.5 (lines 518, 580 and 614), the three event bullets of §3.4 (lines 573–578), the scope section (line 882), the supplier contract (lines 942–946) and the module docstring of `Suggested.lean` (line 38). I looked for another owner and found none:
- GeometricTopology on main says in its scope section that the handle calculus of compact cobordisms, from the ordered handle decomposition of a Morse function through reordering, creation and cancellation of pairs and handle slides, "is not a target of this roadmap".
- MorseTheory has no handle moves.
- FourManifolds §1.4 owns slides only of framed links in S³.

The smallest change is to own them here. Add a target to Layer 3 that defines the ordered handle decomposition of a Morse datum: the handles in order of critical value, with their indices, attaching embeddings and cores, built by GeometricTopology §1.3.1's elementary handle step. The same target should state the three single moves with their hypotheses:
- reordering two handles when the descending disc of the upper point misses the ascending disc of the lower one;
- creating or cancelling a pair whose attaching and belt spheres meet transversally in one point (Milnor, Theorem 5.4, which §3.4 already cites);
- sliding a handle over another of the same index.

Then point Conventions 9–10, §§3.2–3.5, the scope section, the supplier contract and the docstring to this target.

## R03 (P2) — Laudenbach's theorem in §6.2 omits "orientation-preserving" and is false as stated; the Laudenbach–Poénaru route then corrects orientation with a map that preserves it

Two counterexamples show the theorem fails as written:
- **k = 0.** Every diffeomorphism of M₀ = S³ acts trivially on π₁, and a sphere twist in S³ dies by §4.2. The statement would therefore make the reflection of S³ isotopic to the identity, contradicting `TauCeti.joined_orthogonalToDiffSphere_iff` (the two maps have determinants −1 and 1).
- **k = 1.** On S¹ × S², the map (θ, x) ↦ (θ, r(x)), with r a reflection fixing the base point, is the identity on π₁ = ℤ and reverses orientation. A product of sphere twists preserves orientation, so this map is not one.

The route has a related error. At lines 831–832 an orientation-reversing diffeomorphism is "first composed with the extendable reversal". The only reversal defined is (θ, x) ↦ (θ̄, r(x)) at lines 816–817. That map reverses both factors, so it preserves orientation, and composing with it leaves the map orientation-reversing. Laudenbach and Poénaru handle this case differently: they compose with an orientation-reversing diffeomorphism of the handlebody that acts trivially on π₁ (proof of Theorem A, §2, p. 342). Their Lemma 3 also assumes orientation-preserving.

The smallest change has two parts. Add "orientation-preserving" to Laudenbach's theorem. In the route, compose an orientation-reversing diffeomorphism with (θ, x) ↦ (θ, r(x)) in every summand; this extends as (θ, y) ↦ (θ, r(y)) over each S¹ × D³ and acts trivially on π₁. The k = 1 map would serve as a negative-control Check.

## R04 (P2) — The route of "Twists extend and die" (§4.2) asks for an auxiliary family ρ_s that cannot exist

At lines 646–647 the route requires the following of ρ_s:
- ρ₀(r) = r, yet ρ_s is constant near r = 0. These contradict each other at s = 0.
- ρ₁ ≡ 1, yet ρ_s(r) = r near r = 1. These contradict each other at s = 1.

Even reading the conditions only for 0 < s < 1 does not help. The derivative ∂_rρ_s(1) would be 1 for s < 1 but 0 at s = 1, so the family is not continuous in C¹. The argument needs less than this: γ∘ρ_s should be locally constant near r = 0 and equal to the identity near r = 1.

The smallest change: take ρ_s to be a smoothing of max(r, s), nondecreasing, with ρ_s(r) ≥ r and ρ_s(1) = 1, and drop "equal to r near r = 1". Near r = 1 the identity is automatic, because γ is the identity near [1, ∞) and ρ_s(r) ≥ r. For s > 0 the map near the centre is the linear map γ(ρ_s(0)). For small s, γ∘ρ_s is already the identity near 0.

## C01 — §1.1 lists GaugeQuiltFieldTheory §3.1's absolute theorem as a "Prove" item with its own route

The bullet "Excellent functions are open and dense" (lines 160–171) says GaugeQuiltFieldTheory §3.1 owns the statement and then restates it with a route. Cite it there instead. The route is better attached to §1.2's relative statement (R01), which is this roadmap's own target.

## C02 — The locator Cerf 1970, Chapter I, §3.1, 1°–2°, p. 24, gives only the absolute, C⁰, free-end statements that §§2.3 and 2.5 strengthen

At p. 24 Cerf treats a closed manifold or an absolute triad. Property 2° there is density of good paths in the C⁰ topology on paths, with no fixed ends. §2.3 cites this locator for local defining functions on relative triad spaces. §2.5 cites it for approximation with fixed ends, a frozen region and the weak Whitney topology on ℝ × W. Say that the locator covers the absolute case, and that the relative, fixed-end form is this roadmap's strengthening by the stated route.

## C03 — §1.3 uses §2.4 without listing it

The stacking bullet asserts that glued generic paths (§2.4) are generic, but §1.3's *Needs:* line (lines 254–255) does not list §2.4. Add it as a forward reference used by that clause only; it creates no cycle.

## C04 — §5.2 cites GeometricTopology §1.2 for "the complement of the interior of B is a three-ball", which that section does not state

GeometricTopology §1.2 constructs complements of embedded balls with their collars, but it never identifies the complement of a cap in S³ with D³. For a round cap the identification is explicit, by stereographic projection from the centre of the cap. State it as a step of the route rather than citing §1.2 for it.

## C05 — In the Check of §3.2, the regular level between the two saddles of the upright torus is two circles, not "a level circle"

Each of the two zero-dimensional spheres has one point on each circle, and the two spheres coincide. The conclusion (not Morse–Smale) stands.

## C06 — §3.5's indefinite form adds hypotheses that Gay–Kirby, Theorem 4.5, does not need

Gay and Kirby state Theorem 4.5 for a connected cobordism with nonempty ends and m ≥ 2, with no orientation (their §4, data (1)). In their Theorem 4.5, m ≥ 3 is used only for the clause about standardness at given heights. Either drop "oriented" and m ≥ 3, or say why they are kept.

## C07 — Two claims in the docstrings of `Suggested.lean` are imprecise

- The docstring of `exists_isGenericPath_mem_nhds` says "on a relative triad". The hypothesis `hV` forces ∂W = V₀ ∪ V₁, so this is a triad with a frozen region. The relative triads of §1.2 with part of the boundary in U are the omitted case.
- The module docstring blames connected sums for Layer 6 being unstated. §6.1 instead lacks gluing along a boundary component.

## C08 — Two cross-roadmap pointers describe a supply that is not there

- The summary (line 51) says the handle-move theorem "feeds FourManifolds §1.4's Kirby moves". FourManifolds §1.4 needs only GeometricTopology and AlgebraicTopology. Say that the theorem is the general context, not an input.
- The GaugeQuiltFieldTheory contract (line 961) says the second theorem "is cited in §3.5 for the boundary". §3.5 cites it as the refinement that keeps level sets connected.

## C09 — The Laudenbach–Poénaru theorem in §6.2 has no locator within the paper

The paper's Theorem A is the statement about gluing two handlebodies into S⁴. The extension of every diffeomorphism of ∂(♮ₖ S¹ × D³) over the handlebody is established in its proof (§2, Lemmas 1–3 and the final argument, pp. 338–342). Cite that.

## N01 — `Suggested.lean` imports three `Mathlib.*` submodules (lines 3–5) instead of the single `public import Mathlib`.

## N02 — Process words in the module docstring: "against the current Mathlib and Tau Ceti" (line 18) and "not yet in Tau Ceti" (line 38). Use "pinned".

## N03 — `SphereTimesLine` is declared in `Suggested.lean` but not named in the README; §5.1 could name it.

## Questions for the author

- §3.3 cites Cerf 1970, Chapter II, for the density of generic paths of Morse data. Chapter II is the semi-local study of the stratification (elementary paths, sheets, multicrossing paths), and I did not find a statement about one-parameter families of gradient-like fields there. Which statement is meant? I did not read the whole chapter, and could not read Hatcher–Wagoner, Part I.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 triad functions, Checks | x and (eˣ−1)/(e−1) on [0,1]; x²; (1+‖x‖²)/2 on Dᵐ | g′>0, ends 0,1; x²′(0)=0 critical on ∂; critical 0, Hessian I, index 0, f⁻¹(1)=S^(m−1) | true |
| 1.1 `isOpen_and_dense_excellent` (Lean) | W=[0,1], V₀={0}, V₁={1}, f=x | f+ε: preimage of 0 empty ≠ V₀; f+ε→f in every chart test | false (R01) |
| 1.2 uniform interior | path in relative space | critical set closed in [0,1]×W, disjoint from compact [0,1]×(∂W∪cl U): projection compact K | true |
| 1.3 stacking Check | f=f′=x on [0,1] | x/2 on [0,1], (1+(x−1))/2=x/2 on [1,2]; values in (0,½),(½,1) | true; Needs (C03) |
| 2.1 `IsBirthDeathPoint` | x³; x³−y²; x⁴; x³+y³; chart change τ | D³=6, ker e₁; x⁴: D³=0 ✗; ker dim 2 ✗; D³g(v)=D³f(τ′v)+3D²f(τ″vv,τ′v), last term 0 | true |
| Conventions 7 signs | x³+σx, σ=−3 | +a: value a(2σ/3)<0, index k; x=1→−2 (idx 0), x=−1→2 (idx 1) | true |
| 2.2 transversality, local picture | normal form; f=x³−(t−t₀)²x | ∂ₜDf(e₁)=σ′; gap (4/3)a(−σ)=(4/(3√3))(−σ)^(3/2); ∂ₜ=0 at t₀ | true |
| `IsTransverseBirthDeath` ↔ Σ_F smooth | (t,x)↦dₓf | image of D²f = annihilator of ker: surjective iff ∂ₜdₓf(v)≠0 | true |
| 2.3 strata, Cerf p. 24 | Cerf 1°, 2°; two copies of [−1,1] | 1° open ℱ⁰∪ℱ¹, 2° C⁰ density, absolute triads; min a+(b−a)=b at t=½, speeds 2(b−a), 0 | true; locator (C02) |
| 2.4 graphic Check | f_t=½+(x³−sx)/(2(1−s)) | f(±1)=1,0; f′(±1)=(3−s)/(2(1−s))>0; t=½+3x²; ∂ₜdf(e₁)=−½; local max (2s/3)√(s/3)<1−s | true |
| `IsGenericPath` | crossing at degenerate time | `injOn_of_degenerate` forces a crossing pair nondegenerate; speed ∂ₜF(t,x)=d/dt fₜ(x(t)) since dₓfₜ=0 | true |
| 2.5 `exists_isGenericPath_mem_nhds` (Lean) | closed W (V₀=V₁=∅), U=∅; frozen U | closed case = HeegaardFloer M.5; F t=F 0 on U ⇒ no critical points on cl U; near-end times excellent | true |
| 2.6 lifting | X_t formula; x+tb on [0,1], ∣b′∣<1 | d/dt fₜ(Φₜx)=∂ₜf−∂ₜf=0; Φₜ=(x+tb)⁻¹ gives fₜ∘Φₜ=x | true |
| 2.7 isotopy lemma Check | fₜ=f₀∘Rₜ⁻¹ on S²×[0,1] | hₜ=id, Φ=R reproduce fₜ; GeometricTopology §3.3 homogeneity present | true |
| Conventions 8 / 3.1 | ∓y², metric 2Σdy²; (−2u,2v); (u,−v) | grad=∓y; z=√2y gives −ξ=(−wᵢzᵢ) = Tau Ceti model; eigenvalues ±2≠±1; df(ξ)=−2u²−2v²<0 | true |
| 3.2 dimension count, Checks | ind q ≤ ind p; upright torus | m−2−(ind p−ind q) < m−1; level between saddles = 2 circles | true; wording (C05) |
| 3.4 events | §2.4 path | before ½: collar; after: index 0 and index 1 cancelling pair | true; supplier (R02) |
| 3.5 handle-move theorem | S²: (1,0,1) vs (1,1,2) handles; V₀=∅ | χ=2 both, one 1/2 cancellation; V₀=∅ forces an index-0 minimum | true; GK hypotheses (C06) |
| 4.1 Check | Σ=S¹, ψ_z = rotation 2πρ(z) | identity near z=0 and z=1 (rotation by 2π): Dehn twist | true |
| 4.2 twist isotopy | ρ₀=id; ρ₁≡1 | ρ₀ not constant near 0; ρ₁≠r near 1; ∂ᵣρ_s(1): 1 vs 0 | route false (R04) |
| 5.1 `exists_path_height` (Lean) | ℓ equal to height off S²×[0,1] vs near ∂ | ℓˢ=s+(1−2s)ℓ(x,(z−s)/(1−2s)) links the two forms; matches (A′) via §1.1 | true |
| 5.1 Moser step, Checks | dℓ=±c·dz | (1−s)+sc>0 for c>0; critical at s=1/(1+c) if dℓ=−c·dz; ∂_zℓ=1+εb′h>0 | true |
| 5.2 `pathConnectedSpace_discDiff_three` | `DiscDiff 3` = `RelativeDiff` fixing ∂D³ pointwise | Cerf ⇒ π₀=0; ball-to-sphere needs cap complement ≅ D³ | true; locator (C04) |
| 5.3 `cerfTheorem` | −I∈O(4); S⁶ | det(−I₄)=1; π₀Diff⁺(S⁶)=Θ₇=ℤ/28; `SmaleConjecture.cerfTheorem` needs an unproved hypothesis | true, not padding |
| 6.1 Check | D⁷ ∪_φ D⁷ | Γ₇≅Θ₇≅ℤ/28, nonzero class gives exotic S⁷ | true |
| 6.2 Laudenbach theorem | k=0 reflection of S³; k=1 (θ,x)↦(θ,r(x)) | trivial on π₁, orientation-reversing; twist products preserve orientation | false (R03) |
| 6.2 L–P route | reversal (θ̄,r(x)) | reverses S¹ and S²: preserves orientation; L–P §2 uses orientation-reversing F with F_*=id | route false (R03) |
| Padding probe | all 5 theorems | none closes from library: `CerfTheorem` only via `SmaleConjecture`; others deep | no padding |

- Downstream use: Cerf's theorem `TauCeti.CerfTheorem` (GeometricTopology §3.4; GeometricTopologyPartII §8.3 and DiffeomorphismGroupsOfThreeManifolds consume it), 5 clauses: Diff(S³) with weak Whitney topology → Tau Ceti `TauCeti.Diff`, scoped `DiffeomorphWeakWhitney`; O(4) → Mathlib `Matrix.orthogonalGroup`; reference map → `TauCeti.orthogonalToDiffSphere`; `Joined` → Mathlib; proof → §5.2 (§§5.1, 2.6, 4.2; GeometricTopology §§1.1, 3.1, 3.3, 3.4), the cap complement ≅ D³ step mis-cited (C04).
- Downstream use: handle-move theorem (§3.5; summary, Downstream consumers), 5 clauses: compact triad → GeometricTopology §1.3.1; abstract decomposition → Conventions 10 and GeometricTopology §1.3; isotopy → Conventions 10; reorder/cancel/create/slide → HomotopySpheres §1.2, not admissible, no provider (R02); generic Morse data → §3.3.
- Downstream use: relative one-parameter theorem (§2.5; KnottedSurfaceMovies consumes it), 8 clauses: triad → Mathlib manifold, `CompactSpace`, `T2Space`, `hV`, `hV₀₁`; triad function → `IsTriadFunction`; path → `ContMDiffMap` on ℝ × W with flat ends; excellent ends → `IsExcellent`; frozen region → `hU`, `hFU`, `hUcrit`; neighbourhood → Tau Ceti weak Whitney; generic → `IsGenericPath`; cornered triads → not stated, docstring says why (DifferentialGeometry §5.5b).
- Source locators checked against the text: 37. Cerf 1970: Ch. I §3.1, p. 24 (the printed journal page; 2 uses). Laudenbach arXiv v1: 30 (statement (A′); §1.2 and Lemma 1.3; (1.1); §1.5; Lemma 2.3, (2.3), (E1)–(E3); Definitions 3.2, 3.4, 3.7, 3.9, 3.10; Propositions 3.3, 3.6, 3.8, 3.14; Lemmas 3.11, 3.13; (3.3); Definitions 4.1, 4.3, 4.5; Propositions 4.4, 4.6; Definitions 5.2, 5.3; §5.4; Lemmas 5.5, 5.6; Proposition 5.7). Gay–Kirby: Definitions 2.11, 2.12 and Theorem 4.5. Laudenbach–Poénaru: Theorem A and §2.
- Library declarations opened at the pin (27): in Tau Ceti `Geometry/Diffeomorphism/{Cerf,Disc,Group,Topology,Sphere,Sphere/Isotopy}.lean` (`CerfTheorem` at Cerf.lean:77, `SmaleConjecture.cerfTheorem` :84, `DiscDiff` at Disc.lean:63), `Geometry/Manifold/Morse/{Basic,CriticalPoints,Persistence,CriticalPointContinuation,Generic/Relative,PseudoGradient/Basic,Index}.lean`, `Analysis/Calculus/Morse/Parametric.lean`, `Geometry/Manifold/ContMDiffMap/Chart/{Topology,Strong}.lean`, `Geometry/Manifold/SmoothIsotopy/DiscTheorem.lean`, `Geometry/Diffeomorphism/Diffeotopy/{Basic,Path}.lean`, `Geometry/Diffeomorphism/FixingSubgroup/Basic.lean`. Every name the README cites exists.
- Cross-roadmap citations resolved on main (31 sections):
  - GeometricTopology §§1.1, 1.2, 1.3, 1.3.1, 1.4, 3.1–3.4, 8.1, 8.2;
  - MorseTheory §§1.1–1.3, 2.2, 2.3;
  - HeegaardFloer §1.0a (M.0a) and §1.5 (M.5), including the normal form `x₁³/3 ± (t−t₀)x₁ …` and jet transversality through order three;
  - DifferentialGeometry Layer 3, 5.5b, 10.2;
  - AutomorphismsOfFreeGroups §§1.2, 1.4;
  - GaugeQuiltFieldTheory §3.1;
  - FourManifolds §1.4, CombinatorialHeegaardFloer §5.5, DiagrammaticCoherence §1.5;
  - HomotopySpheres §1.2 (exists, but not an admissible supplier);
  - GeometricTopologyPartII §8.3 at its open head (a consumer of this roadmap).
- Automatic checks: the import-form hits are real (N01); the 13 hits for a name on the dropped-names list are real (R02). Dependency check: `depcheck: 49 roadmaps, 241 edges, 0 problem(s)`. Nothing changes outside the folder, and the files contain no machine paths.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else. A probe with `#check @` of all 11 declarations matches the README statements except `isOpen_and_dense_excellent` (R01). `IsTriadFunction` drops the section binder `[IsManifold (𝓡∂ m) ∞ W]`, which its body does not need. The proposed relative statement of R01 elaborates.
- Overlap check: read DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, SurfacesInFourManifolds, GeometricTopology (open revision) and GeometricTopologyPartII (open), and MorseTheory, HeegaardFloer, GeometricTopology and GaugeQuiltFieldTheory (main). Shared objects and their owners:
  - absolute one-parameter Cerf theory: GaugeQuiltFieldTheory §3.1 (restated here, R01 and C01);
  - Cerf theorem on closed manifolds and the birth–death normal form: HeegaardFloer M.5 (cited);
  - existence of excellent triad functions: GeometricTopology §1.3.1 (cited);
  - proof of `TauCeti.CerfTheorem` and π₀ Diff(D³, ∂) = 0: this roadmap (GeometricTopologyPartII and DiffeomorphismGroupsOfThreeManifolds cite it);
  - contractibility of Diff(D³, ∂): DiffeomorphismGroupsOfThreeManifolds;
  - handle calculus: no admissible owner (R02).

Source independence: 10 passages compared with 4 sources (Cerf 1970 p. 24 twice; Laudenbach §§1.2, 1.4, 2, 3 and 5.4; Gay–Kirby Theorem 4.5; Laudenbach–Poénaru Theorem A), and none shares wording beyond technical terms ("lower complexity", "lexicographic order", "the restriction of f to"). The largest share is Laudenbach 2023, about 33 of 61 locators. Contents compared with Laudenbach 2023 (§§1–5): the layers are independent. Only the route bullets of §5.1 follow its §§1–5 in order, which is the order of the proof's dependencies.

Research link: Layer 5 proves Cerf's Γ₄ = 0 theorem (Cerf, 1968) by Laudenbach's route (Laudenbach, 2023). Layers 2–3 are Cerf's one-parameter theory (Cerf, 1970) as used for handle calculus and, by Gay–Kirby (2015), for Morse 2-functions. Layer 6 is the closing theorem of Laudenbach–Poénaru (1972). This rests on the README's references and on the texts I read.

## Not verifiable

- Cerf, *Γ₄ = 0*, LNM 53 (Théorème 1, Corollaire 1, Appendice): Springer, paywalled; the sources service found no legal copy.
- Gompf–Stipsicz, *4-Manifolds and Kirby Calculus* (Theorem 4.2.12, p. 109; §§4.2 and 4.4): AMS, paywalled.
- Milnor, *Lectures on the h-cobordism theorem* (§§3–5, Theorem 5.4): Princeton, paywalled.
- Laudenbach, Ann. of Math. 97 (1973), and Astérisque 12 (1974): the sources service found no legal copy.
- Hatcher–Wagoner, Astérisque 6, Part I: the sources service found no legal copy.
- Hirsch, *Differential Topology*, Chapters 2–3: Springer, paywalled.
- Gluck, Trans. AMS 104 (1962), and Smale, Proc. AMS 10 (1959): the DOIs fetched by the service failed (404 and 403).
- Hatcher 1983: not fetched; it is named only for a statement this roadmap does not prove.

## Source issues

- none

## For the human reviewers

- The locator for the headline Cerf's theorem (Cerf, LNM 53, Théorème 1) and the one for the handle-move theorem (Gompf–Stipsicz, Theorem 4.2.12) are behind paywalls. Neither wording nor arrangement was checked against these two texts.
