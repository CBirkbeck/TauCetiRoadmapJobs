# Review of DehnSurgeryIntersectionGraphs (pull request #7224 at f9f2f93)
**Verdict:** needs changes

**Summary.** There are five findings, all P2. First, the README never fixes the preferred framing. Its Conventions take slope values in the framing of an arbitrary solid-torus neighbourhood, and in that framing several targets and Checks that read homology off slope values are false. Second, two combinatorial statements are false as written: the orthant form of Parry's theorem in 2.1, and the parallel-family criterion for Scharlemann cycles in 3.1. Third, 6.1 cites GeometricTopology §11.2 for the tameness of locally flat tori, which that section does not state. Fourth, the lens-space-summand theorem of 6.3 can be stated at the pins, but `Suggested.lean` neither states it nor says why not. There are also five small corrections and no format notes. One point is left for the human reviewers: the Culler–Gordon–Luecke–Shalen paper could not be read.

## R01 (P2) — The README never fixes a preferred framing, so its homology statements about slope values are false in the framing its own Conventions use

An implementer who reads §1.1 and the Checks against Tau Ceti's framed boundary torus gets statements that are false. The Conventions (lines 61–66) give a slope its value in any framed torus, and the Lean headlines read values in `h.framedBoundaryTorus`, the framing determined by Φ. The docstring of Tau Ceti's `TauCeti/LowDimTopology/DehnSurgery/Framing.lean` says that this longitude is generally not the preferred (Seifert) one.

§1.1 (lines 115–119) then asks for a proof that a filling "has `H₁` of order `|p|` where `p/q` is the value of the slope". Take the unknot with a neighbourhood whose longitude is λ_pref + μ. The slope of Φ-value 0 is the class μ + λ_pref, of preferred value +1. Its filling is `S³`, with `H₁ = 0`, not ℤ.

The same reading falsifies four more statements and some examples:
- the Check of 6.2 that "every filling of slope value ±1 is a homology sphere" (line 830). With longitude λ_pref + 2μ, Φ-value 1 is preferred value 3, so `H₁ = ℤ/3`;
- the Check of 6.5 (line 941) that a `0`-filling has `H₁ ≅ ℤ`;
- the same claim in the Property R paragraph of Scope (line 985);
- the exception "other than the slope `0`" in §1.2 (lines 160–161);
- the coefficient-labelled examples: 1/2 and 5/2 in §1.1, 6 in §§4.1, 6.3 and 6.4, and +1 in 6.2.

The smallest repair is to add the preferred framing to the Conventions and say that surgery coefficients and the homology statements read values in it. Tau Ceti has it as `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus` (`TauCeti/LowDimTopology/DehnSurgery/SeifertFraming.lean`), and it is the convention of GeometricTopology §5.2 for `S³_{p/q}(K)`. The distance and integrality statements, and the Lean headlines, do not depend on the framing as long as the meridian is fixed. They stay as they are.

## R02 (P2) — The lens-space-summand theorem of 6.3, a headline of the Summary, can be stated at the pins but is missing from `Suggested.lean`, and its docstring does not mention it

The acceptance test omits one of the two reducible-surgery headlines (Summary, lines 21–24). The module docstring (lines 19–25) neither states it nor names it as not statable. Tau Ceti has `TauCeti.IsConnectedSumOf` (`TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`). It also has the smooth lens spaces `TauCeti.LensSpace m ℓ` with charted-space and manifold instances (`TauCeti/Geometry/Manifold/Instances/LensSpace.lean`). The README already lists both in its supplier contracts.

With the hypotheses of `exists_int_slopeEquiv_of_not_isSphereBoundsBall` and the two imports above, the following statement elaborates at the pins with only the `sorry` warning:

```lean
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y)
    (hY : ¬ TauCeti.IsSphereBoundsBall Y) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 3)) M)
      (N : Type) (_ : TopologicalSpace N) (_ : T1Space N)
      (_ : ChartedSpace (EuclideanSpace ℝ (Fin 3)) N) (m : ℕ) (_ : NeZero m)
      (ℓ : Fin 2 → (ZMod m)ˣ),
      2 ≤ m ∧ IsManifold (𝓡 3) ∞ M ∧ IsManifold (𝓡 3) ∞ N ∧ Nonempty (Y ≃ₜ M) ∧
        TauCeti.IsConnectedSumOf (𝓡 3) (⊤ : ℕ∞) M (TauCeti.LensSpace m ℓ) N
```

The repair is to state the theorem, in this form or in the author's own. If the author holds that it cannot be stated, the docstring should say why.

## R03 (P2) — 6.1 cites GeometricTopology §11.2 for the tameness of locally flat tori, but §11.2 does not state it

The reduction from an arbitrary solid-torus neighbourhood to a smooth tube rests on an input that no supplier provides, and all four Lean headlines depend on that reduction. 6.1 says the two boundary tori are "locally flat, hence tame (GeometricTopology §11.2)" (lines 773–774). The Summary (line 49) and the supplier contracts (line 1059) repeat this.

At this head, GeometricTopology §11.2 states Moise's triangulation theorem, the Hauptvermutung, PL structures and the smoothing of 3-manifolds. §11.2.1 treats surfaces as abstract 2-manifolds. §2.1 gives only Brown's bicollaring of locally flat hypersurfaces. No section of GeometricTopology states that a locally flat surface in a 3-manifold is tame.

The Lean form of 6.4 needs the same input. Its hypothesis `¬ TauCeti.IsSphereBoundsBall Y` supplies a locally flat continuous embedding of `S²` (by the definition in `TauCeti/Geometry/Manifold/Irreducible.lean`). The route has to replace that sphere by a smooth essential sphere transverse to `K_α`.

Any one of the following would repair it:
- add the taming theorem as a new section at the end of GeometricTopology Layer 2 or Layer 11.2, and cite it;
- state the theorem in 6.1 with its source;
- re-route 6.1 through GeometricTopology §2.1 (bicollars make the region W a compact 3-manifold) and §11.2 (a PL structure on W), together with an intrinsic characterisation of `T² × I`, and handle the sphere of 6.4 the same way.

## R04 (P2) — The orthant form of Parry's theorem in 2.1 is not equivalent to representing all types

The proof route for Parry's theorem starts from a false equivalence, and the README's own Check four lines below refutes it. Lines 278–279 say: "Parry's form replaces `A` by `A ∪ −A` and asks that every closed orthant of `ℝⁿ` meet `A`; prove the equivalence".

Take n = 1 and A = {(1)}. Then A ∪ −A = {1, −1} meets both closed orthants. But (1) represents no type, since Σ|aᵢ| = 1, and ℤ/⟨1⟩ = 0 has no torsion. The Check at line 297 makes the same point with (1, 0, 0).

The repair is to restrict the orthant form to vectors with Σ|aᵢ| ≥ 2, that is, to discard 0 and ±eᵢ before forming A ∪ −A. The equivalence is then true.

## R05 (P2) — The parallel-family criterion of 3.1 needs the family to join parallel vertices

As stated, the criterion is false, so an implementer cannot prove it. Line 372 says: "A parallel family of more than `n/2` edges, `n` the number of vertices of the other graph, contains a Scharlemann cycle". By 3.1's own definition, a Scharlemann cycle runs through parallel vertices, so a family whose ends are antiparallel contains none.

Counterexample: take p = q = 2 and Δ = 1. Let G_P be two antiparallel vertices joined by a bigon, and G_Q two positive vertices joined by a bigon. The parity rule holds: each edge of G_P joins darts of character + and −. G_P's family has 2 > n/2 = 1 edges and no Scharlemann cycle.

With the hypothesis "joining parallel vertices" added, the criterion holds:
- such a family of k edges pairs label x + i at one end with label y − i at the other;
- the parity rule excludes y − x ≡ 2i for i < k;
- so k > n/2 forces y − x ≡ 2i + 1 for some i ≤ k − 2, which gives a Scharlemann bigon.

The repair is to add the hypothesis. It is also worth checking the statement against Culler–Gordon–Luecke–Shalen's Corollary 2.6.7, which I could not read.

## C01 — The slope-distance block of `Suggested.lean` makes no headline statable

`det₂`, `slopeDistanceStd`, `slopeDistance` and four lemmas (lines 39–78) are used by no headline: 6.4 is stated through `slopeEquiv`. None of them closes in one tactic, so they ask for real work. But the file's rule is to keep only the definitions a headline needs. Two options:
- state 6.4's conclusion as `slopeDistance h.framedBoundaryTorus h.framedBoundaryTorus.meridian s = 1`, which matches README 6.4's "Δ(α, μ_K) = 1"; `slopeDistance_meridian_eq_one_iff` then links it to integrality;
- leave the block to the README.

## C02 — The module docstring leaves the Layer 4 headline out of its list of results not statable at the pins

The Summary lists the theorems of Culler–Gordon–Luecke–Shalen on compressing surfaces as a headline. The docstring (lines 19–25) names only Layers 1, 3 and 5. It also says thin presentations are absent because they need the combinatorial maps of 1.3, which Layer 5 does not use. A sentence on Layer 4 would fix the first point: cable spaces, essential tori and fillings of a general M are not declarations of the pins. For Layer 5, the docstring should say what is actually missing.

## C03 — 4.3 restates GraphManifolds' cable spaces, and §1.1's fillings of a general M are GraphManifolds §1.4's

4.3 defines a cable space inline (line 617). GraphManifolds §3.2, on main, defines the same object: C(p, q) with q ≥ 2, the exterior in D² × S¹ of a curve of class pμ + qλ on a concentric torus. §1.1 (lines 111–114) forms M(α) for a general M by viewing M as a knot exterior. GraphManifolds §1.4 states M(s) for a general M and its agreement with `TauCeti.DehnFilling`. The repair is to cite GraphManifolds §3.2 and §1.4, which are earlier in the order, and to list GraphManifolds in the supplier contracts.

## C04 — The annulus lemma of 6.4 has no locator

The route is complete. I checked its three cases:
- two solid tori give a torus knot with fibre slope mn;
- one solid torus gives ⟨x, y | x^{w₁} = y^Δ⟩, which maps onto ℤ/w₁ * ℤ/Δ when Δ ≥ 2;
- the case with no solid torus is contradictory.

But the statement cites no source. Either cite one, or say that the lemma is proved here from the cited sections.

## C05 — The middle slab is defined on p. 375 of Gordon–Luecke, not on pp. 373–374

5.1 (line 650) cites "§1, pp. 373–374" of *Knots are determined by their complements* for thin presentations and middle slabs. Thin presentations are on pp. 373–374, but the middle slab is defined on p. 375, after the Cerf condition.

## Questions for the author

- 5.4 says CerfTheory's triad hypotheses fail for `h|F(λ)`. However, CerfTheory §1.2's relative triads allow a frozen collar U on which f = f₀. Is the obstacle that h varies with λ on the collars of Gordon–Luecke's family? If not, CerfTheory §2.5 might apply directly. I did not work out whether the collars can be kept fixed in h.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 distance, Checks | (1,0),(0,1); (2,1),(1,1); (1,2),(5,2); ∞ vs p/q | dets 1, 1, −8 → 8; det((1,0),(p,q)) = q, so Δ = abs(q) | holds | none |
| 1.1 H₁ of fillings | unknot, longitude λ_pref + μ, Φ-value 0 | claim: infinite H₁ (p = 0); actual: preferred +1, S³, H₁ = 0 | false | R01 |
| 1.3 graph pairs | p = q = 1; two isolated vertices; c components | both darts label 1, equal character; 2−0+1 = 3 = 1+c vs 4; 2c−(c−1) = c+1 | holds | none |
| 1.4 Glass | directed n-cycle; one loop | I(v) = 0, I(f) = 1 twice, total 2 = χ(S²) in both | holds | none |
| 2.1 Checks | Gordon's 3 vectors; minimal 4-set | det = −3 → ℤ/3; reduce to e₁, e₂, e₃ → ℤ³/⟨A⟩ = 0 | holds (Gordon p. 6) | none |
| 2.1 orthant form | n = 1, A = {1} | A∪−A meets both orthants; represents no type; ℤ/⟨1⟩ = 0 | false | R04 |
| 2.2 switch labels, derivatives | q = 6; q = 16, two parity patterns | C = {2,4}, A = {1,3}; dτ = (+,−,+,+,−); C(dτ) = {5,14}; d²τ = (−,+) or (+,−) | matches Gordon pp. 14–17 | none |
| 3.1 parallel family | parallel ends; antiparallel bigon p = q = 2 | parallel: y−x ≡ 2i+1, i ≤ k−2 exists; antiparallel: 2 > 1 edges, no Scharlemann cycle | false without hypothesis | R05 |
| 3.2 Δ ≥ 2 | spheres | Gordon Thm 6.4 = CGLS 2.5.6 for discs; Δ = 1 counterexamples noted after 6.4 | locator holds (Gordon) | none |
| 3.3 Prop 2.0.1 | GL89 pp. 387, 399–405 | 2.0.1, 2.5.1 (needs abs(L) ≥ 2, implied by nontrivial τ), 2.8.1, 2.8.2 as stated | holds | none |
| 3.4 webs | sphere vs torus P̂; (p−2)-web | 1 − 2/p < 1; torus needs Δ > 1; p labels, ≤ p−2 free ends → ≥ 2 full labels | holds | none |
| 3.5 x-webs | Δ = 2, Δ = 1 | E ≥ (V−1)Δ+1: 2V−1 vs V | holds | none |
| 4.1, 4.2 | Thm 4.1, Lemma 4.2, Thm 4.3, (Sa)–(Td) | Gordon pp. 8–11 match route, including Parry and Mayer–Vietoris | holds | none |
| 4.3 Checks | cable space C(a,b); unknot | slopes at distance ≤ 1 from outer fibre slope: infinitely many, inner torus compresses; dim H₁ = 1 | holds | none |
| 5.1 complexity | round unknot; 2-bridge | 2; 2+4+2 = 8; first min→max adjacent pair gives a middle slab | holds | none |
| 5.3 Check 2 | two boundary components in middle slab | arcs below/above have one critical point each → unknot | holds | none |
| 5.4 Cerf, Prop 1 | GL89 pp. 372–385 | (i)–(iv) as on pp. 374–375; Lemmas 1.2–1.11 present | holds | none |
| 6.1 reduction | tameness input | GeometricTopology §11.2 states Moise/Hauptvermutung only; §2.1 bicollars only | unsupported | R03 |
| 6.2 Gordon–Luecke | Δ ≥ 2 and Δ = 1 branches | matches GL89 pp. 373, 411–412; p. 408 Parry remark present | holds | none |
| 6.3 lens summand | Lean probe | statement elaborates, 1 sorry warning | statable, absent | R02 |
| 6.4 annulus lemma | torus knot; cable knot; composite | slope mn integral; cable slope pq, Δ = 1; composite meridional, excluded | holds | C04 |
| Lean 6.2 headline | s = meridian; unknot | excluded by hs, hK; matches GeometricTopology `gordon_luecke_theorem` via `singleton_iff` | holds | none |
| Lean 6.4 headline | s = meridian | Y ≅ S³ irreducible → vacuous; abs(q) = 1 ⇔ integer value, framing-free | holds | none |
| Lean Parry, basis lemma | n = 0; A = {(2)}; A = {(1)} | sum 0 < 2 vacuous; ℤ/2 torsion; (1) represents nothing | holds | none |
| Lean `slopeDistance_meridian_eq_one_iff` | (p,q) coprime | det₂((1,0),(p,q)) = q; abs(q) = 1 ⇔ p/q ∈ ℤ | holds | none |
| 6.2/6.5 Checks | longitude λ_pref + 2μ, Φ-value 1 | claim: homology sphere; actual: preferred 3, H₁ = ℤ/3 | false | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §5.2 | yes | yes | uniqueness, smooth structure, H₁ in preferred framing |
| 1.1, 4.3 | GeometricTopology §1.7.2 | yes | partly | Mod(T²) ≅ GL₂(ℤ), twists; intersection count is §1.1's own target |
| 1.2, 5.4 | GeometricTopology §3.3 | yes | yes | isotopy extension |
| 1.2, 4.1, 4.2, 4.3, 5.2, 6.2, 6.4 | GeometricTopology §8.1 | yes | yes | Alexander, Dehn's lemma, loop theorem, knot group ℤ |
| 1.2, 4.1, 4.2, 6.3, 6.4 | GeometricTopology §8.2 | yes | yes | prime decomposition |
| 1.2, 4.3 | GeometricTopology §8.3 | yes | yes | incompressible surfaces, Haken |
| 5.1, 6.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 5.1, 6.2 | GeometricTopology §5.1 | yes | yes | exteriors |
| 6.1 | GeometricTopology §11.2 | yes | no | tameness of locally flat surfaces not stated (R03) |
| 6.4 | GeometricTopology §4.11 | yes | yes | torus knots |
| 6.4 | GeometricTopology §5.4 | yes | yes | Seifert fibred knot exterior is a torus-knot exterior |
| 6.4 | GeometricTopology §8.4 | yes | yes | uniqueness of Seifert fibrations (Hatcher's exceptions exclude torus-knot exteriors) |
| 6.5 | GeometricTopology §5.2 | yes | yes | closed smooth 3-manifold |
| 6.5 | Poincare3D §15.1 | yes | yes | `nonempty_homeomorph_sphere_three`, compact T2 charted |
| 5.1 | MorseTheory §§1.1–1.3 | yes | yes | persistence of nondegenerate critical points |
| 5.1 | CerfTheory §1.2 | yes | yes | bump perturbations separating critical values |
| 5.4 | CerfTheory §§2.1, 2.3, 2.4 | yes | yes | local models, strata, graphic |
| 5.4 | CerfTheory §2.5 | yes | yes, adapted | relative generic approximation; 5.4 proves its collar variant |

- Downstream use: Gordon–Luecke filling theorem (6.2, `isEmpty_homeomorph_sphere_of_dehnFilling`), 6 clauses: knot → `TauCeti.SmoothCircleEmbedding`; nontrivial → `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.unknot`; neighbourhood → `TauCeti.IsSolidTorusNeighborhood`; slope ≠ meridian → `TauCeti.Slope`, `framedBoundaryTorus.meridian`; filling → `TauCeti.DehnFilling`; not S³ → Mathlib `Homeomorph`. Route: tube reduction → 6.1, whose tameness input has no provider (R03); planar surfaces → 5.4; dichotomies → 3.2, 3.3; topology → 4.1, 4.2, 2.1; Alexander → GeometricTopology §8.1.
- Downstream use: Property P (6.5, pinned `TauCeti.KronheimerMrowkaPropertyPTheorem`), 3 clauses beyond 6.2: simply connected → Mathlib `SimplyConnectedSpace`; closed smooth manifold → GeometricTopology §5.2 via 6.1; Poincaré → Poincare3D §15.1. The derived proof elaborates.
- Downstream use: reducible fillings (6.3, 6.4), 4 clauses: reducible → `TauCeti.IsSphereBoundsBall`; integral → `slopeEquiv` value in ℤ; lens summand → `TauCeti.IsConnectedSumOf`, `TauCeti.LensSpace` (statable, absent: R02); smooth sphere from a locally flat one → no provider (R03).
- Source locators checked against the text: Gordon, *Combinatorial methods* (arXiv) §§2–6, about 27 locators; Gordon–Luecke, *Knots are determined by their complements* (publisher's open archive), about 22 locators; Kronheimer–Mrowka p. 296.
- Library declarations opened at the pins: Tau Ceti Slope.lean, Framing.lean, SeifertFraming.lean, Filling.lean, NontrivialKnot.lean, Irreducible.lean, ConnectedSum/Prime.lean, Instances/LensSpace.lean; all 17 Tau Ceti and 11 Mathlib files of the supplier contracts present.
- Cross-roadmap citations resolved: 18 rows above. GeometricTopology's `property_P` and `gordon_luecke_theorem` signatures match the Lean restatements. GeometricTopologyPartII's head cites 4.3, 6.2 and 6.5 consistently.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 9 `sorry` warnings, no errors. The one-tactic probe (rfl, simp, unfolding simp, decide, omega, aesop) closes none of the 9 sorried theorems. The file has no section variables; elaborated signatures were compared with the README statements and no binder is lost.
- Overlap check: read GeometricTopologyPartII (open), GeometricTopology (main and this head), GraphManifolds and SurfacesInFourManifolds. The proofs of the Gordon–Luecke theorem and Property P are owned here: GeometricTopology and GeometricTopologyPartII cite 6.2, 6.5 and 4.3. Cable spaces and fillings of a general M are owned by GraphManifolds §§3.2 and 1.4 (C03).

Source independence: 13 passages compared with 3 sources (Gordon97, GL89, KM04), none shared beyond forced definitions. Largest share: Gordon97, about 26 of about 85 source citations; CGLS has about 22. Contents compared with Gordon97: independent (Layer 3 precedes Layer 4, the reverse of Gordon §§4–5; Layer 5 has no counterpart in Gordon).

Research link: Layers 3–6 carry out the intersection-graph method of Culler–Gordon–Luecke–Shalen (1987) and Gordon–Luecke (1987, 1989), which proves the knot complement theorem. Kronheimer–Mrowka (2004, p. 296) record that Property P follows from it together with the Poincaré conjecture. This rests on the README's summary, Gordon97 §6 and KM04 p. 296.

Scope: mainstream mathematics — Gordon–Luecke, J. Amer. Math. Soc. 2 (1989) 371–415, and Kronheimer–Mrowka, Geom. Topol. 8 (2004), both read from the publishers' headers. CGLS (Ann. of Math. 125, 1987), Gordon–Luecke (Math. Proc. Cambridge 102, 1987) and Parry (Proc. AMS 110, 1990) were verified through Gordon's bibliography and DOI resolution. The author kim-em is not an author of any source.

## Not verifiable

- Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): no open copy (only JSTOR). The locators in 1.3, 3.1, 3.2 and 4.3 are unverified, except Proposition 2.5.6 and Lemma 2.6.2 as cited by Gordon–Luecke 1989 (pp. 373, 388) and Gordon §6.
- Gordon–Luecke, Math. Proc. Cambridge 102 (1987): behind the Cambridge paywall. Theorem 1 and Lemmas 2.1 and 2.2 (cited in 3.2, 5.3 and 6.4) are unverified.
- Gordon–Luecke, Topology 35 (1996): Elsevier, not fetched. The locators in 1.2, 3.1, 3.5 and 4.1 are unverified; Lemma 4.4 is corroborated by Gordon §3.
- Parry, Proc. AMS 110 (1990): the publisher's host refused automated access, and the DOI resolves to JSTOR. The statement is corroborated by Gordon Thm 3.1 and Gordon–Luecke 1989 p. 408.
- Gabai, J. Differential Geom. 26 (1987) §4(A): the Project Euclid page offered no PDF.
- Glass (1973), Waldhausen (1968) and Gordon–Luecke, Comm. Anal. Geom. (1995): paywalled publishers, not fetched. Farb–Margalit: not fetched.

## Source issues

- **Misprint** in Gordon97 at §4, item (Sa), printed p. 8: the source spells "that" as "tht"; it should be "that"; affects nothing.
- **Misprint** in Gordon97 at §5, before the switch-label count, printed p. 15: the source spells "trivial" as "trival" in "non-trival"; it should be "non-trivial"; affects nothing.

## For the human reviewers

- Not tested: Culler–Gordon–Luecke–Shalen (Ann. of Math. 1987) carries about 22 of about 85 source citations, close to the largest share. No legal copy was found, so neither the wording nor the arrangement was compared with it.
