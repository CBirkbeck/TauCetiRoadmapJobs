# Review of ToricWeakFactorization (pull request #4746 at 4016394)

**Verdict:** accepted

**Summary.** The roadmap is ready for human approval: it has no findings. The statements, Checks and worked examples recompute to the stated values, the proof routes that depart from the printed proofs (1.2, 0.3, 3.3, 3.4, 3.6) hold up when followed step by step, every sampled locator says what the README attributes to it, and the six theorems of `Suggested.lean` match their README statements and elaborate with `sorry` as the only warning. There are three small corrections (the description's dependency sentence, the form in which WeilConjectures §6.3 is consumed, and the wording of the barycentric steps in 7.1) and two format notes, none blocking. Two reused examples are left for the human reviewers.

## C01 — The description announces a list of dependencies and gives none

The description has the sentence "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." and then no list. A reader of the description learns of ConeComplexesAndSubdivisions from the merge-order block, but not that the README also relies on two roadmaps on main: ScatteringDiagrams §1.1 (0.4) and WeilConjectures §§6.3–6.4 (1.4 and the Checks of 1.4 and 5.1); see the README's Exact supplier contracts. Text that would be right: "Dependencies: ConeComplexesAndSubdivisions (open; cone complexes, subdivisions, star subdivisions, projective subdivisions and their permanence, the relative Chow lemma, barycentric and regular projective subdivisions); on main, ScatteringDiagrams §1.1 (common refinement of two fans) and WeilConjectures §6.3 (a regular absolutely projective subdivision of a complete fan) and §6.4 (a complete regular fan that is not absolutely projective)."

## C02 — WeilConjectures §6.3 does not say in which form its regular subdivision is projective

The supplier contract (README, "From TauCetiRoadmap.WeilConjectures", and 1.4) says that §6.3 gives, for every complete fan, a regular subdivision that is absolutely projective "in the function form of Conventions". WeilConjectures §6.3 on main names the object only inside a proof route ("constructs a regular projective subdivision of every complete fan, using a projective subdivision and regular refinement", then "Include these refinement and projective-cell comparisons as targets") and uses it for a map "from a smooth projective toric variety"; it defines no projectivity of a fan. An implementer of 1.4 therefore cannot tell from the supplier whether the function convex on all of V is delivered, and 1.4 itself declines the passage from a projective toric variety back to such a function.

The reading is the natural one (WeilConjectures §6.4 argues non-projectivity through the strict inequalities of a support function, and any proof that the toric variety is projective passes through the function), so this is a sentence to adjust and not a gap in the plan. Smallest change: in the contract, say that §6.3 states the subdivision as a target of its cycle-comparison route without fixing the form, and that the function form is what this roadmap assumes of it. If independence from that reading is wanted, 1.4 could add the two-line route within the suppliers already cited: for a complete fan the sum of `|ℓ_W|` over integral forms cutting out all wall hyperplanes is convex on all of V and strictly convex for the fan it defines, which refines Φ; then ConeComplexesAndSubdivisions §8.3 keeps absolute projectivity under the regular refinement.

## C03 — In 7.1 the barycentric steps do not satisfy the hypothesis on S as it is worded

7.1 defines the simultaneous star subdivision of D along a family S of cones of D "such that no cone of D has two distinct faces that are images of cones of S", and its second API bullet then reaches `B(D)` "by the simultaneous star subdivisions along all cones of each dimension in decreasing order". Read literally, with S all cones of D of one dimension, the hypothesis fails: the orthant of `ℤ³` has three two-dimensional faces, and the Check of 7.1 shows that two of them cannot be subdivided simultaneously.

What is true, and what the bullet means: at the step for dimension d the complex being subdivided is the one reached after the steps for the dimensions above d, and S is the set of its cells that are cones of D of dimension d. A cone of that intermediate complex is spanned by a face γ of dimension at most d of some cone of D together with barycentres of a chain of larger cones, so it has at most one face that is a d-dimensional cone of D (γ itself), and the hypothesis holds. Smallest change: "by simultaneous star subdivisions, in decreasing order of dimension d, of the complex reached so far along its cells that are the d-dimensional cones of D".

## N01 — The condition of Abramovich–Matsuki–Rashid (2.2.1) is called π-strongly convex there

2.1 and the docstring of `IsPiStrictlyConvex` credit the term π-strictly convex to (2.2.1); the source's (2.2.1) says "π-strongly convex" and uses "π-strictly convex" from Definition 3.1 on. Citing "(2.2.1), there called π-strongly convex; Definition 3.1" would let a reader find the word.

## N02 — The ℤ³ circuit of the second Check of 2.4 is Abramovich–Matsuki–Rashid, Example 1.3, and carries no locator

The vectors `v₁, …, v₄`, the two pairs of maximal cones and the lifted cone with heights 0, 0, 1, 1 are those of the source's Example 1.3 and the cobordism that follows it (§1); the determinants and the index-two remark are the README's own. A locator "(Abramovich–Matsuki–Rashid, Example 1.3)" would credit it, as the Check of 3.1 credits Matsuki.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, sign and orientation | quadrant, star at (1,1); η = ⟨(e₁,0),(e₂,0),((1,1),1)⟩ | ψ = max(−a,−b); ψ(e₁+e₂) = −1 ≠ 0; relation gives v₀, positive ray ((1,1),1), lower → quadrant; AMR Prop. 4.4 same sign | holds | none |
| 0.1 `IsElementaryStep` | quadrant; rays e₁,(1,2),e₂; empty fan | det(e₁,(1,2)) = 2, no step; empty fan has no cone, so no step from or to it | holds | none |
| 0.2 `IsProjectiveSubdivision` | Φ over Φ with ψ = 0, elaborated in a probe file; quadrant with ψ = 0 | reflexivity proof compiles; ψ = 0 additive on e₁, e₂ in no common cone of the star | holds | none |
| 0.3 cancellation | route, cones C, C′ of D′, E of D″ | E ⊂ C′, C∩C′ face of C′, so E∩C face of E containing x, y | holds | none |
| 0.4 common refinement (sampled) | quadrant at (1,1) and at (1,2) | W rays e₁,(1,1),(1,2),e₂, dets 1,1,1; W₂ ⊑ W₁ ⊑ Δ′ gives W₂ over W₁ by 0.3 | holds | none |
| 1.2 separation route | ℙ², ℓ = e₂*; ⟨(1,2),(0,−1)⟩; orthant, ℓ = (2,−1,−2) | new ray ℓ = m−q ∈ [0,m); cut cones through a drop by 1; orthant: cut cones through e₃ 1 → 2 | holds | none |
| 1.3 `exists_regularStarSubdivisions_forall_le` | ℙ² vs ℙ¹×ℙ¹; Φ empty; Φ = {0} | new rays (−1,0),(0,−1); five cones each in a quadrant; empty: l = 0 vacuous | holds | none |
| 1.4 toric Moishezon (sampled), `…_isAbsolutelyProjective` | rank 0; ℙ²; Bonavero Thm 3.5 | rank 0: ψ = 0, l = 0; route Φ_k ⊑ Φ′ ⊑ Φ, 0.3 then transfer | holds | C02 |
| 2.1 cones one dimension higher (sampled) | ℝ≥0v₀; ⟨(1,0),(1,1)⟩; ⟨(1,0),(−1,1)⟩ | x = y = v₀ violates; (1,1)−(1,0) = v₀ with independent faces; opposite projections | holds | N01 |
| 2.2 `IsCobordism` | stacked rays (1,0),(1,2); empty; Δ empty, Δ′ = {0} | two lower rays over ℝ≥0, not injective; ⊥ always in lower boundary, so no cobordism from ∅ to {0}; clauses force equal supports | holds | none |
| 2.3 circuit structure (sampled) | ⟨(e₁,0),(e₂,0),((1,2),1)⟩ | r = (−1,−2,1); upper cones det(e₂,(1,2)) = −1, det(e₁,(1,2)) = 2; W. Lemma 3.4.2 omits r_i < 0 for ∂₊ | holds | none |
| 2.4 circuit operations (sampled) | ℤ³ circuit; ⟨(1,0),(1,1)⟩ | sum = 2v₀, r = (−½,−½,½,½); facet dets ±1; 4×4 det = 2; v₁+v₂ = v₃+v₄ = (1,1,0) | holds | N02 |
| 3.1 `CircuitEdge`, `IsCollapsible` | Matsuki's six cones over ℙ² | over ⟨v₁,v₂⟩: t ≤ a and a ≤ t ≤ a+b; p = (v₁+v₂,1) gives 1→2; cycle 1→2→3→1; no self-loop possible | holds | none |
| 3.2 collapsing a source (sampled) | one-circuit cobordism; two quadrants | Σ° = ∂₊Σ; St(δ₁) meets Σ° only over Q₁, so Q₂×{0} must be added | holds | none |
| 3.3 star subdivision keeps collapsibility | route, single circuit | segment over x lies in one cone (exit would make a negative-ray coordinate negative); slopes c₁ < c₂ at an edge | holds | none |
| 3.4 cobordism of moves | orthant, assembling at τ = ⟨e₁,e₂⟩ | AMR's two closing cones leave tops over ⟨e₁,ρ,e₃⟩, ⟨ρ,e₂,e₃⟩ unmerged; link cone ⟨e₃⟩ needed | holds | none |
| 3.6 existence | orthant of ℤ³, ω = ⟨(1,1,1,0),(1,1,−1,0)⟩ | ω meets levels and vertical cones in 0; (1,1,0,0) in region, (1,1,−1,0) outside; (2,2,0,0) has ℓ = 0 | holds | none |
| 3.7 `reflTransGen_…_iff_exists_cobordism` | both empty; Δ = ∅, Δ′ = {0}; ℤ³ circuit | empty Θ satisfies all clauses; ∅ vs {0}: both sides false; one circuit, chain length 2 | holds | none |
| 4.1 types (sampled) | 2.3 circuit; ⟨(e₁,1),(e₂,0),(e₃,0),((2,1,−2),0)⟩ | minors 1,2,1: type (3), sign −; sum = 2v₀, minors 2,1,2,1: type (1), sign + | holds | none |
| 4.2, 4.4 (sampled) | W. Cor. 4.3.4, Lemmas 4.5.1–4.5.3, Step 6b | types (1),(3) lower count or invariant, (2),(5) keep count; (4) → (5), (5) → none; det drops by α_i < 1 | holds | none |
| 4.5 `exists_piNonsingular_starSubdivisions` | 2.3 circuit at (2,2,1); x outside support | (2,2,1) = (e₁,0)+((1,2),1); relations 2u−2u₁−2u₂ and 2u_C−2u_x−2u_B; upper rays e₁,(1,1),(1,2),e₂; starCones = S off support | holds | none |
| 5.1 projectivity over a base (sampled) | Δ₀×{0}, h = \|s\| | linear on σ×ℝ≥0, σ×ℝ≤0; additive iff same sign of s | holds | none |
| 5.2 cobordism of a projective subdivision (sampled) | quadrant, ψ = −min(a,b) | R = ⟨(1,0,0),(0,1,0),(1,1,1)⟩; h ∈ {−s, 0, s−a, s−b}; h(±v₀) = 1 | holds | none |
| 5.3 level fans (sampled) | λ = ±½ over (1,1); two quadrants with εk | −s/2, s/2: least at 0; −3s/2, −s/2, s/2−1: least at 1; g = ψ/2; pieces −s, εs, s−(1−ε)a, s−(1−ε)b; c = ε, 0 | holds | none |
| 6.1 `exists_chain_of_isProjectiveSubdivision` (sampled) | quadrant, stars at (1,1), (1,2); Δ₁ = Δ₀ | dets 1,1,1; two extra rays, length 2; no circuit, l = 0, interval (−h(−v₀), h(v₀)) nonempty | holds | none |
| 6.2 `exists_chain_of_support_eq` (sampled) | ℙ² vs ℙ¹×ℙ¹ | Z with 5 rays: 2 steps and 1 step, i₀ = 2; ray count parity forces odd length; no single step gives ±e₁, ±e₂ | holds | none |
| 7.1 simultaneous star subdivision (sampled) | orthant, e₁+e₂ and e₂+e₃ in both orders; barycentric step in dimension 2 | the two orders give different cone sets; after the star at (1,1,1) each cone has one 2-face of the orthant | holds | C03 |
| 7.2, 7.4 | quadrant with swap; f = \|2a−b\|+\|a−2b\|; (a,b) ↦ (2a,b) | det((1,2),(2,1)) = −3; pullback of the (1,1) ray is the ray (1,2), det 2; AT Lemma 3.3.1 final object as stated | holds | none |

- Downstream use: 6.2 weak factorization with the projectivity index (Summary; target of the roadmap), 9 clauses: regular fans → Tau Ceti `Fan.IsRegular`; equal supports → `Fan.support`; chain → Mathlib `Fin`; step → 0.1 (`Fan.starSubdivisionAlong`); projective subdivision → 0.2 (ConeComplexesAndSubdivisions §4.2); index → 0.4; absolute projectivity → Conventions, §4.3 transfer; common regular refinement → 0.4 (ScatteringDiagrams §1.1, §§4.4, 8.3); each half → 6.1.
- Downstream use: 6.1 relative factorization (Summary), 7 clauses: regular Δ₀, Δ₁ → Tau Ceti; projective subdivision → 0.2; chain, steps → 0.1; cobordism over the base → 5.2; desingularization over the base → 5.4 (4.5); level fans, distinct critical values → 5.3; collapse → 3.2.
- Downstream use: 7.4 (c) equivariant factorization (Downstream consumers; TopologicalMirrorSymmetryForHitchinSystems through gap equivariant-grothendieck), 8 clauses: generalized cone complex → ConeComplexesAndSubdivisions §6.1; regular → §0.2; f and D_f → §§6.2, 4.2; step → 7.1; projective over D → §6.2; surjective face map → §6.1 and Layer 7; pullback → 7.1; finite group → §6.1. Not statable at the pins, as the module docstring says: neither library has cone complexes and the supplier is an open pull request.
- Earlier review at the same head: no findings; its small correction and format note stand as C01 and N01 here (the head has not changed).
- Source locators read against the text: about 70 in 9 sources (amr1999 Defs 2.1, 2.2, 3.1, 4.2, Thms 2.3, 3.2, 4.3, 4.5, 5.1, Props 4.4, 4.6, 4.7, 6.1, Lemma 4.8, Example 1.3, Example 4.1; wlodarczyk2009 §§3.1–3.7, 4.1–4.6 item by item, §1 by statement number; akmw2002 Thms 2.3.1, 2.7.1, Def 2.4.2, Props 2.4.3, 2.4.4, 2.5.2, Lemma 2.5.1, §0.5; abramovich-temkin2019 §§3.2–3.5; bonavero2002 Thms 3.1–3.5; matsuki2000 items 1–3; rohrer2011 (5.3), (5.4); adiprasito-pak2024 Thm 1.1, Cor 1.2, Question 7.1, v2 header; statement numbers only in hu2002, wlodarczyk2003, dasilva-karu2011). All 15 sampled targets covered.
- Library declarations opened at the pin: Tau Ceti `TauCeti.Toric.Fan` (carries `IsIntegralLattice`), `Fan.support`, `Fan.IsComplete` (the empty fan is not complete), `Fan.subfan`, `Fan.IsSubdivision`, `Fan.IsRegular`, `Fan.starSubdivisionAlong`, `isRegular_starSubdivisionAlong`, `support_starSubdivisionAlong`, `IsIntegralLattice` (Geometry/Toric/Algebraic); Mathlib `PointedCone.IsSimplicial`, `PointedCone.IsFaceOf`. No projective fan, cone complex or cobordism of fans in Tau Ceti's toric directory.
- Cross-roadmap citations resolved: ConeComplexesAndSubdivisions at its open head (Conventions, §§1.1, 1.4, 2.1, 3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3, Scope); on main ScatteringDiagrams §1.1 (*commonRefinement*, *toFan*, *ofFan*), WeilConjectures §§6.2–6.4, ShimuraCompactifications §0.16, TopologicalMirrorSymmetryForHitchinSystems (gap equivariant-grothendieck). All found; §6.3 as in C02.
- Automatic checks: all passed. Dependency check output: `depcheck: 46 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else. The file has no `variable` block, so every binder is in its own signature; the elaborated types match the README statements. `first | rfl | simp | infer_instance | trivial | decide` closes none of the six theorems.
- Ownership: searched main and the open heads for weak factorization of fans, cobordisms of fans, π-desingularization, toric Moishezon, completion of fans and domination; only ConeComplexesAndSubdivisions mentions them, and its Scope hands them to this roadmap. `starCones` exists in both `Suggested.lean` files under different namespaces, credited in Scope.
- Overlap check: read ConeComplexesAndSubdivisions, LogCalabiYauPairs, AnalyticToricGeometry, ScatteringDiagrams. Closed stars, star subdivisions at points and projective subdivisions: owner ConeComplexesAndSubdivisions (§§1.1, 3.3, 4.2), read here in one fan for statability. Common refinement of two fans: owner ScatteringDiagrams §1.1. Nothing else shared; LogCalabiYauPairs places weak factorisation outside its scope.

Source independence: 22 passages compared with 7 sources (the 15 sampled targets, Conventions, 0.3, 3.1, 3.4, and the docstrings of `IsCobordism`, `CircuitEdge` and `exists_chain_of_support_eq`), none shared beyond formulas and standard terms; largest share amr1999, 32 of about 105 citations; contents compared with amr1999 (§§1–8): independent. Layers 2, 3, 4, 6 come in the order of its §§2–6 because 3.x needs 2.x, 4.5 needs 3.3 and 6.1 needs 3.2 and Layer 5; Layer 2 merges its §§2–3, Layer 4 follows Włodarczyk 2009 §4, and Layers 0, 1, 5, 7 have no counterpart there.

Research link: Layers 5–6 are the fan form of the projective toroidal weak factorization of Abramovich–Karu–Matsuki–Włodarczyk 2002 (Theorem 2.7.1), the combinatorial step of weak factorization of birational maps; Layer 7 is Abramovich–Temkin 2019, Lemmas 3.3.1–3.5.1, for qe schemes. Rests on the sources read (akmw2002 §2.7, abramovich-temkin2019 §3) and the README's Downstream consumers.

## Not verifiable

- morelli1996, wlodarczyk1997, sumihiro1974 (uncertified) and deconcini-procesi1985 (waived): the attributions in 1.1, 1.3, 4.5 and 6.2 that rest on them alone were not read.
- hu2002, wlodarczyk2003, dasilva-karu2011: the cited statement numbers exist in the texts; their content was not compared line by line (none is a sampled target's only support).

## Source issues

- **Gap** in amr1999 at the proof of Theorem 2.3, arXiv p. 11: the source keeps the cones of an arbitrary completion that lie in the region between the two lifted fans; when the common support is not the whole space these need not cover the region; it should complete the two fans first, or separate the region by further subdivision; affects the proof.
- **Gap** in amr1999 at the proof of Proposition 4.7, arXiv p. 18: for a star assembling at a cone τ the source adds only the cone over τ and the cone over τ and the new ray; when τ lies in a larger cone, the corresponding cones over the link of τ are needed too; affects the proof.
- **Error** in amr1999 at Example 4.1, arXiv p. 15: the eight-cone cobordism is said to be π-nonsingular; it is π-singular; affects nothing; corrected in print at matsuki2000, item 3.
- **Misprint** in wlodarczyk2009 at Lemma 3.4.2, p. 12: the alternative in parentheses repeats the upper boundary; it should name the lower boundary, paired with a positive coefficient; affects nothing.
- **Misprint** in wlodarczyk2009 at §4.2, the list after Definition 4.2.1, pp. 14–15: the symmetric case of type (2) reads k ≥ 2 and k = 1, and that of type (5) carries sign +; they should read k ≥ 2, l = 1, and sign −; affects nothing.
- **Misprint** in wlodarczyk2009 at the proof of Corollary 4.4.2, p. 16: cones of type (3) are said to have one positive and one negative ray; that describes type (4); affects nothing.

## For the human reviewers

- The Check of 3.1 (README lines 514–520) restates, with credit and with its own coordinates, the six-cone example of matsuki2000, item 3 (a π-nonsingular, non-collapsible cobordism over the fan of ℙ²).
- The second Check of 2.4 (README lines 465–470) uses the vectors and the lifted cone of amr1999, Example 1.3, without a locator (N02); the determinant and index computations are the README's own.
