# Review of PseudoIsotopy (pull request #7162 at 845d4fd)
**Verdict:** accepted

**Summary.** Accepted: the fixed-collar comparison repairs the previous blocking finding, and no new blocking defect was verified in the changed passages. There is one small correction to the pull request description and no format notes. The limitations on checking Igusa's 1984 construction and Hudson's theorem remain for human reviewers, together with the declared supplier merge order.

## C01 — The description still says the Whitehead supplier citations evade section checking.

The description calls the citations “a form the section check does not read as a section edge”. In `TauCetiRoadmap/PseudoIsotopy/README.md`, lines 291 and 391, the head instead writes `WhiteheadTorsionAndSCobordism §§5.1–5.3`; these resolve against the declared supplier's open head. Replace that sentence with: “Sections 2.4 and 4.2 cite WhiteheadTorsionAndSCobordism §§5.1–5.3; its pull request merges first.” The remaining description agrees with the revision.

## Previous findings

- R01 — repaired: Conventions 3 distinguishes the germ and fixed-collar spaces; §1.2 supplies the weak equivalence and relative π₁ comparison by pushing functions inward and extending by the projection.
- C01 — repaired: §4.3 now locates the Grassmann construction in Igusa2025 §3 and the π₂-component formula in Igusa2021b Theorem 3.1. The unread primary comparison remains a verification limitation below.
- N01 — repaired: §3.3 defines `𝓖_(i,q)` as the ordered Morse functions with q critical points of each of the two indices.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions 3: proper inclusion | M = [0,1], U = ([0,1/4) ∪ (3/4,1]) × I; f = t + εβ(x)t(1−t) | β(1/8)=1, β zero near endpoints: f(1/8,1/2)=1/2+ε/4; projection=1/2; ∂ₜf≥1−ε>0 | f belongs to the germ space, not the fixed-collar space | repaired distinction |
| Conventions 3: closed case | ∂M = ∅ | U = ∅; both boundary restrictions are empty; both spaces have identical defining conditions | equality holds in this case | none |
| §1.2: inward embeddings | ρ_s(r)=r+sβ(r)/2; β(0)=1, β≥0, β=0 near 1, β′≥−c, c<2 | ρ₀(r)=r; ρ₁(0)=1/2; ρ_s(r)≥r; ρ_s′≥1−c/2>0 | required embeddings exist | repair works |
| §1.2: smooth extension and critical points | T_s f on image λ_s×id, projection outside | d(T_s f)=df∘d(λ_s×id)⁻¹ inside; dt≠0 outside; every derivative of f−pr₂ vanishes at the seam | same critical points and indices; no added points | repair works |
| §1.2: preservation of the fixed collar | r<1/2; r in image of ρ_s | ρ_s⁻¹(r)≤r<1/2, hence T_s f=t; at s=1, every r<1/2 lies outside the image | fixed-collar subspace stays invariant | repair works |
| §1.2: homotopy equivalence and relative π₁ | r=T₁; inclusion j; basepoint pr₂ | T₀=id, T₁=jr; T_s on the subspace joins id to rj; T_s(pr₂)=pr₂; π₁𝓕=0 on both sides | pointed homotopy equivalence, hence both claimed bijections | R01 repaired |
| Layer 2 and §2.2: transfer of families | f_a with a critical point p; collar compression independent of a | (a,f_a(p))=(a,T₁f_a(λ₁p)); singular parameter values and critical-value differences unchanged | generic graphics transfer | none |
| §2.3: gradient-like fields | ξ with df(ξ)>0, moved by λ₁×id | d(T₁f)((λ₁×id)₊ξ)=df(ξ)>0; on the added collar dt(∂ₜ)=1 | fields extend with the prescribed collar value | none |
| §2.4: moves on the product triad | cancelling i/(i+1) pair away from U | critical-point count 2→0 before compression and 2→0 after; collar value t→t | fixed-collar formulation preserves the local move | none |
| §3.3: `𝓖_(i,q)` | q=0,1,2; fixed i | counts at indices (i,i+1) are (0,0), (1,1), (2,2); totals 0,2,4, as Cerf V §2.1 | notation now specifies the intended piece | N01 repaired |
| §4.3: Grassmann map followed by reduction | π=1; an element with raw Grassmann value 1 (Igusa2025 Corollary 6.3) | H₀(1;ℤ/2)=ℤ/2; raw value 1 projects to 0 in Wh₁⁺(1;ℤ/2)=0 | raw and reduced maps distinguished | none |
| §4.3: coinvariant target | π=S₃, coefficients ℤ/2 with trivial action | three conjugacy classes give (ℤ/2)³; killing identity gives (ℤ/2)²; [(12)]=[(23)], [1]=0 | target uses conjugation coinvariants | none |
| §4.3: π₂-component on chains | zero representative of k₁; normalized cocycle and A=B=C=[1] | Σ f(aᵢⱼ,bⱼₖ,cₖℓ)[dℓᵢ]=0 when f=0; identity triple gives f(1,1,1)[1]=0 | agrees with Igusa2021b Theorem 3.1 | none |

The rows for untouched statements stand as in the previous review of `86010cb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 3; 1.2 | CerfTheory §1.3 | yes, main | yes | product collar and frozen region U |
| 1.2 | CerfTheory §2.6 | yes, main | yes | lifting after boundary normalization; unchanged input |
| 1.2 | DifferentialGeometry Layer 3 | yes, main | yes | flows; new inward construction is specified here |
| 1.2 | GeometricTopology §1.1 | yes, main | yes | smooth collars of compact manifolds |
| 1.2 Check | WhiteheadTorsionAndSCobordism §5.4 | yes, #7153 at 4ac3b69 | yes | relative s-cobordism, dimension at least six |
| Layer 2 introduction; 2.2 | CerfTheory §1.2 | yes, main | yes | compact interior support; compact-family argument is the same |
| 2.2 | CerfTheory §§2.4–2.5 | yes, main | yes | generic paths and the two-step perturbation route |
| 2.2 | DifferentialGeometry §10.2 | yes, main | yes | Sard for smooth finite-dimensional chart maps |
| 2.3 | CerfTheory §§1.2–1.3 | yes, main | yes | relative and cornered triads |
| 2.3 | CerfTheory §§3.1–3.4 | yes, main | yes | prescribed fields, Morse data, slides and handle effects |
| 2.4 | CerfTheory §§1.3, 3.2a, 3.4 | yes, main | yes | cornered triads and single handle moves |
| 2.4 | WhiteheadTorsionAndSCobordism §§5.1–5.3 | yes, #7153 at 4ac3b69 | yes | chain complex, Whitney moves and trading, including frozen collars |
| 3.3 | AlgebraicKTheory §§1.1–1.3 | yes, main | yes | elementary matrices, stable GL and Whitehead's lemma |
| 4.2 | CerfTheory §3.2a | yes, main | yes | single handle moves |
| 4.2 | WhiteheadTorsionAndSCobordism §§5.1–5.3 | yes, #7153 at 4ac3b69 | yes | group-ring handle calculus |
| 4.3 | GeneralAlgebraicKTheory Layer 3 | yes, main | yes | ring K-theory and stable-matrix comparison; χ is constructed here |

- Source checks: nine locators across six sources: HatcherWagoner1973 I §1, pp. 17–18; Cerf1970 V §2.1, p. 100, and VII §2.1, pp. 139–140; Singh2021 §1, p. 3; Igusa2021 §2, p. 14; Igusa2021b Theorem 3.1, p. 6; Igusa2025 §3, p. 12, Corollary 6.3, p. 23, and Theorem 7.1, p. 23.
- Library checks: four pinned declarations reopened: `TauCeti.RelativeDiff`, Geometry/Diffeomorphism/FixingSubgroup/Basic.lean:199; `TauCeti.Diff`, Geometry/Diffeomorphism/Group.lean:269; `Diffeomorph.weakWhitneyTopology`, Geometry/Diffeomorphism/Topology.lean:91; `TauCeti.instIsManifoldClosedBall`, Geometry/Manifold/Instances/ClosedBall/Basic.lean:267. Searches found no competing owner for the new collar comparison or Grassmann construction.
- Supplier checks: the 16 rows above; KirbyCalculus §3.2 still consumes the general cornered-triad part of §§2.2–2.4, not the product-only Chapter V clause.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Dependency rerun: `depcheck: 61 roadmaps, 220 edges, 0 problem(s)`.
- Section rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: WhiteheadTorsionAndSCobordism (#7153 at 4ac3b69)`; `sections: 0 finding(s) against 525aef3e2396 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` passed; only the two expected `sorry` warnings. A separate copy with `#check @` for all three declarations also passed: compactness, Hausdorffness, smoothness, simple connectivity and dimension bounds remain explicit; no binder lost. Lean is unchanged; earlier one-tactic probes stand.
- Scope of change: 119 README lines, no Lean changes, no removed or reordered layers, no changes outside the folder. The three headline results and their Lean coverage are unchanged. Metadata remains `math.GT`, `core = true`.

Overlap check: read CerfTheory (main and #7149), KirbyCalculus (#7166), WhiteheadTorsionAndSCobordism (#7153), KnottedSurfaceMovies (main, #7143 and #7229), and SurfacesInFourManifolds (main). CerfTheory owns the one-parameter and cornered-triad foundations; WhiteheadTorsionAndSCobordism owns the equivariant handle calculus; PseudoIsotopy owns the comparison of its two function spaces and the two-parameter theory consumed by KirbyCalculus. The surface-movie roadmaps do not own these additions. No competing owner found.

Source independence: changed passages only; eight passages compared with five sources (Cerf1970, HatcherWagoner1973, Igusa2021, Igusa2021b, Igusa2025), no shared expression beyond mathematical terminology and forced formulas. HatcherWagoner1973 retains the largest share, approximately half of the previous review's roughly 85 locators, with two new Igusa locators added. No layer was added, removed or reordered; the previous independent-arrangement check stands.

Research link: Layers 3–4 are Cerf's pseudo-isotopy theorem (Cerf 1970) and the Hatcher–Wagoner obstructions with Igusa's correction (Hatcher–Wagoner 1973; Igusa 1984), which Singh (2021) and Igusa (2021) use to study pseudo-isotopies of 4-manifolds. Rests on Singh2021 §1 and Igusa2021, Introduction.

Scope: mainstream mathematics — Cerf, Publ. Math. IHÉS 39 (1970), and Hatcher–Wagoner, Astérisque 6 (SMF, 1973), carry the theorem and the obstructions (venues read on the numdam scans); Igusa, Lecture Notes in Math. 1046 (Springer, 1984), carries the corrected sequence (venue from Singh's and Igusa's bibliographies; text not read). No cited author is the pull request's author.

## Not verifiable

- Igusa 1984, Lecture Notes in Math. 1046, pp. 104–172: primary text unavailable; the sequence and components were checked through the cited later papers. Igusa2025 Theorem 7.1 explicitly identifies the Grassmann map in the case π₂M=0; its general identification was not independently verified.
- Hudson, *Concordance, isotopy, and diffeotopy*, Ann. of Math. 91 (1970): primary text not read; the previous verification through Munoz2023 Theorem 3.1, p. 12, stands.
- Siebenmann's torsion invariant: primary text not read; the previous verification through Cerf, Remarque 6, and Hatcher–Wagoner, p. 12, stands.

## Source issues

- **Error** in HatcherWagoner1973 at the main theorem, Introduction, p. 11: the source says the direct-sum classification holds for every connected compact manifold in its dimension range; it should require vanishing first k-invariant for that formulation; affects a stated result; corrected in print at Igusa, Lecture Notes in Math. 1046 (1984), as restated in Singh §1 and §8.
- **Misprint** in Igusa2021 at §2, p. 14: the source says the pseudo-isotopy term is π₁P(M); it should be π₀P(M), as in Introduction, sequence (0.2), p. 2; affects nothing.
- **Misprint** in Igusa2025 at Theorem 7.1(a), p. 23: the source says the second homology of the stable elementary group is K₃ of the group ring; it should be K₂ of the group ring; affects nothing.

## For the human reviewers

- The headline exact sequence and its general χ comparison still rest on the unread Igusa 1984 paper. Later restatements were checked; Igusa2025 Theorem 7.1 assumes π₂M=0 when identifying the Grassmann map geometrically.
- README lines 291 and 391 depend on WhiteheadTorsionAndSCobordism, open pull request #7153, which the description names as merging first. Its sections now resolve in the section check.
- Hudson's concordance theorem (§1.1) was checked only through Muñoz-Echániz, arXiv:2311.05541v3, Theorem 3.1; Hudson's paper was not read.
