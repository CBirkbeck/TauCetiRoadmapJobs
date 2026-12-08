<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27376#issuecomment-7504727337 -->
Review (claude) of 68377bb

Verdict: accepted

**Source independence:** 15 passages compared with 6 sources (amr1999, wlodarczyk2009, abramovich-temkin2019, bonavero2002, rohrer2011, matsuki2000), none shared beyond formulas and lists of generators; largest share amr1999, 29 of about 109 locators; contents compared with amr1999 (§§2–8) and wlodarczyk2009 (§§3–4): independent. The five sections of Layer 4 run parallel to wlodarczyk2009 §§4.1–4.6, an order the dependency lines force (4.2 needs 4.1, 4.3 needs 4.2, 4.4 needs 4.3, 4.5 needs 4.1–4.4).

**Research link:** the headline targets are the toric weak factorization theorem of Włodarczyk (1997) and Morelli (1996) as proved by Abramovich–Matsuki–Rashid (1999), and the combinatorial core of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) on factorization of birational maps; rests on the README's sources, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route sentence that I recomputed is false, `Suggested.lean` elaborates with `sorry` as its only warning, and all six stated headline theorems survive the one-tactic probe. Every sampled source locator was found at its place in the cached texts, and every supplier section cited (ConeComplexesAndSubdivisions at its open head, ScatteringDiagrams and WeilConjectures on main) exists and says what it is cited for. There are three small corrections and two format notes, none blocking.

## C01 — The equivalence of 3.7 is true, but by 6.2 (i) each of its two sides holds for every pair of regular fans with the same support, so as an acceptance test it only asks for the existence of the cobordism

An implementer can prove the direction "cobordism ⇒ chain" of `reflTransGen_isElementaryStep_iff_exists_cobordism` from `exists_chain_of_support_eq` without ever looking at the cobordism, so the part of 3.7 that the roadmap is actually built on (the chain is *read off* the cobordism by collapsing its circuits in an order compatible with the circuit graph, 3.2) is not tested by the Lean statement. I checked this on the statement itself: its hypotheses are `Δ.IsRegular`, `Δ'.IsRegular` and equal supports, which are exactly the hypotheses of 6.2 (i), whose conclusion is the left-hand side. The source's equivalence (Abramovich–Matsuki–Rashid, Proposition 6.1) has content because it comes before their Theorem 6.2; here both are headlines of one file.

Nothing is false and the statement can stay. The smallest change is a sentence in 3.7 (and in the docstring) saying that, given 6.2, the content of the equivalence is the existence of a simplicial, collapsible, π-nonsingular cobordism between any two regular fans with the same support, and that the reading of a chain from a given cobordism is the target of 3.2. If the author would rather test the reading itself, the statement that does it is the one of 3.2: for a π-nonsingular simplicial cobordism and a circuit with no incoming edge, `Δ₋ * π(δ₋) = Δ₋° * π(δ₊)`.

## C02 — The first Check of 0.1 says the non-regular fan with rays `e₁`, `(1,2)`, `e₂` "is joined to nothing by a chain", while the relation defined two paragraphs above is a reflexive closure

A reader who takes the definition literally (the reflexive transitive closure of the step relation, Mathlib `Relation.ReflTransGen`, which is how `Suggested.lean` writes chains) finds that this fan is joined to itself by the chain of length zero, although no elementary step starts or ends at it: `IsElementaryStep` requires `IsRegularStarSubdivision`, hence regularity of both fans, and `⟨e₁, (1,2)⟩` has determinant 2. The prose definition restricts "joined by a chain" to regular fans, so the mathematics intended is right; the sentence just overstates it. Say "no elementary step starts or ends at it, so it is joined to no other fan" (0.1, first Check).

## C03 — In 2.3 the statement that `π(∂₋η)` and `π(∂₊η)` are fans is cited to Włodarczyk 2009, Lemma 3.4.5, which is a statement about the toric variety of η; the fan statement is his Corollary 3.4.4

A reader who opens Lemma 3.4.5 finds that the affine toric variety of a dependent cone is a birational cobordism with given `B₋`, `B₊` (wlodarczyk2009 line 1063), not a statement on fans; the sentence that the two boundaries of a dependent cone are fans is Corollary 3.4.4 (wlodarczyk2009 line 1061), which follows Lemma 3.4.3. The mathematics of the third bullet of 2.3 is correct (I checked it on the Check's cone, below). Add "Corollary 3.4.4" to the locator of 2.3 and to the manifest entry, keeping Lemma 3.4.5 for the variety form if wanted.

## N01 — Layer 2's Dependencies line lists "Layers 0–1 for the fans involved", but no `*Needs:*` line of 2.1–2.5 cites a target of Layer 0 or 1; an implementer could start Layer 2 directly on Tau Ceti's fans. Drop the clause or name the target used.

## N02 — "WeakFactorizationOfBirationalMaps" and "ToroidalEmbeddings" (Downstream consumers, Scope) are names of roadmaps found neither on main, nor among the open roadmap pull requests, nor among the board's packages; the text does say "planned" and "under its proposed name". A clause saying what such a roadmap would still need that nobody owns today (the dictionary between regular star subdivisions and blowings up of orbit closures) would complete it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ToricWeakFactorization/Suggested.lean` from the content repository: six warnings, each "declaration uses `sorry`" (lines 96, 109, 225, 249, 270, 284), no error, no other warning. No `set_option`, no sorried data (all 17 definitions and the structure have real bodies), `theorem` only, imports `Mathlib` and the one Tau Ceti module `TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision`, which exists at the pin. No machine path in the README, the Lean file or the manifest.

**Signatures.** I compared the 24 elaborated types with the README statements: every declaration carries its binders in its own signature (there is no `variable` block), and none lost a hypothesis. Generality agrees: fans for an arbitrary `i : N →+ V`, with the lattice hypothesis carried by `TauCeti.Toric.Fan.lattice`.

**One-tactic probe, all six sorried theorems.** On a copy of the file, each `sorry` replaced in turn by `simp`, `rfl`, `infer_instance`, `trivial`: six errors each time, so none closes. None restates a definition, mirrors a Check or treats a boundary case. No padding.

**Headline theorems** (README Summary): relative factorization → `exists_chain_of_isProjectiveSubdivision`; weak factorization with the projectivity index and absolute projectivity → `exists_chain_of_support_eq`; chains and cobordisms → `reflTransGen_isElementaryStep_iff_exists_cobordism` and `exists_piNonsingular_starSubdivisions`; cone complexes (7.2–7.4) → named in the module docstring as not statable, the carriers (generalized cone complexes, their subdivisions, functions and face maps) being absent from Mathlib and Tau Ceti at the pins (I searched the pinned Tau Ceti toric directory: no cone complex, no cobordism, no projective fan) and owned by a roadmap that is still a pull request, which a Lean file may not import. The docstring's reason holds. The two Layer 1 theorems stated in addition are deep (Bonavero, Théorèmes 3.4 and 3.5).

**Library declarations opened at the pins** (Tau Ceti, file under `TauCeti/Geometry/Toric/Algebraic/`): `IsIntegralLattice`, `IsIntegralLattice.prod` (for `i.prodMap i'`, which is the form of `liftLattice`), `IsIntegralLattice.extend` (`Lattice.lean`); `IsToricCone` (`Cone/Basic.lean`: lattice rational and salient); `IsRegularCone`, `Fan.IsRegular` (`Regular.lean`); `coneSublattice` (`Cone/Sublattice.lean`); `primitiveGenerator` (`Ray/Primitive.lean`); `Fan`, `Fan.support`, `Fan.IsComplete`, `Fan.subfan` (`Fan/Basic.lean`; a fan is a finite set of toric cones closed under faces, possibly empty, with no nonemptiness clause, as the Conventions say); `Fan.IsSubdivision` with `refl`, `trans` (`Fan/Subdivision.lean`: every cone in a cone, equal supports); `Fan.starSubdivisionAlong`, `isRegular_starSubdivisionAlong`, `starSubdivisionAlong_isSubdivision` and `support_starSubdivisionAlong` (both under `σ ≠ ⊥`, as the supplier contract says), `starSubdivisionAlongRay` (`Fan/StarSubdivision.lean`); `Fan.algebraicRealization` (`Fan/Scheme.lean`). The Mathlib names (`PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`, `PointedCone.map`, `PointedCone.hull`, `Relation.ReflTransGen`, `Relation.TransGen`, `Set.BijOn`, `ConvexOn`, `Module.Dual`, `LinearMap.fst`, `AddMonoidHom.prodMap`, `Int.castAddHom`) all resolve in the elaboration.

**Supplier citations resolved.** ConeComplexesAndSubdivisions, at the head of its open pull request: §0.2, §1.1 (star and closed star), §1.3, §1.4 (complex of a fan), §2.1 (third statement: subdivisions of the complex of Ψ ↔ fans subdividing Ψ), §3.1, §3.3 (star subdivision at a lattice point; identity at a point on a ray of a simplicial complex; comparison with `starSubdivisionAlong`), §4.1 (additive form of strict convexity), §4.2, §4.3 (identity, composition with `ψ + εψ′`, star subdivisions projective, transfer of absolute projectivity), §4.4 (relative Chow lemma), §5.1, §5.2 (one zero cell, regular ⇒ complex of a regular fan), §6.1 (morphisms are maps of supports factoring conewise, which is what makes the arrow to the final object of 7.4 (a) unique), §6.2 (composition for generalized complexes), §6.3, §8.1, §8.2, §8.3: each exists and states what is cited. Its scope hands cobordisms of fans, π-desingularization and the Abramovich–Temkin lemmas 3.3.1, 3.4.2, 3.5.1 to this roadmap, so there is one owner. ScatteringDiagrams §1.1 (main): *commonRefinement* (for equal supports the common subdivision), *toFan*, *ofFan* with the subdivision statement. WeilConjectures (main) §6.2, §6.3 (a regular projective subdivision of every complete fan, as a target), §6.4 (the complete regular nonprojective fan in `ℤ³`). ShimuraCompactifications §0.16 (main) exists. TopologicalMirrorSymmetryForHitchinSystems cites the gap `equivariant-grothendieck` of MotivesAndAlgebraicCycles, as the consumers section says.

**Dependency check.** Output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`. No UPWARD or CYCLE line. ConeComplexesAndSubdivisions is the roadmap immediately before this one in the merge order; ScatteringDiagrams and WeilConjectures are on main. No declared gaps.

**Sources: the seeded sample and the further locators opened.** All found at their locators, with the hypotheses as the README reports them:

- 0.2, 0.3, 0.4: own arguments on supplier sections (resolved above); the remark of 0.3 on Abramovich–Temkin's proof checked at abramovich-temkin2019 line 742 ff. (the projectivity of the intermediate subdivision over `B(B(∆))` is asserted there without argument).
- 1.1: Rohrer, Theorem (5.3) and Corollary (5.4) (rohrer2011 lines 665, 672), for fans rational over a subfield, simplicial case included; Sumihiro's theorem is what the proof of Abramovich–Matsuki–Rashid, Theorem 2.3, invokes (amr1999 line 400 ff.).
- 1.2: no source, as the README says; the route recomputed (table).
- 1.3, 1.4: Bonavero, Théorèmes 3.4 and 3.5 (bonavero2002 lines 625, 630), for complete regular fans and centres of codimension two, 3.4 without proof; Abramovich–Matsuki–Rashid, Theorem 4.5 (amr1999 line 598).
- 2.1–2.4: Abramovich–Matsuki–Rashid, (2.2.1)–(2.2.3), Definitions 2.1, 2.2, 3.1, Theorem 3.2 with (3.2.1)–(3.2.3) and the proof of (3.2.1); Włodarczyk 2009, Definitions 3.1.1, 3.1.2, 3.3.1, 3.4.1, 3.6.1, Lemmas 3.1.3, 3.4.2, 3.6.2, Corollary 3.6.3 (wlodarczyk2009 lines 999–1125). The two contrasts the README draws are right: Definition 3.1.1 admits a vertical ray and (2.2.1) does not; Definition 3.3.1 tests one relative-interior point and Definition 2.2 every point.
- 3.5, 3.7 and Layer 3: Definition 4.2, Theorem 4.3, Proposition 4.4 with its proof (the inequality `h_σ(0,1) < h_σ′(0,1)` along an edge), Proposition-Definition 4.6 and the remark after its proof, Proposition 4.7 with its proof, Lemma 4.8, Proposition 6.1, Theorem 6.2 (amr1999 lines 564–700, 1497–1540); Matsuki, items 1–3 (matsuki2000 lines 22–86).
- 4.1–4.5: Włodarczyk 2009, Lemma 3.7.1, Lemma 4.1.1, Definitions 4.1.2, 4.2.1, 4.4.1, Lemmas 4.3.1, 4.3.2, Corollaries 4.3.3, 4.3.4, 4.4.2, Lemmas 4.5.1–4.5.3, §4.6 Steps 1–6 with Step 6b (wlodarczyk2009 lines 1127–1350); Abramovich–Matsuki–Rashid, Theorem 5.1; Bonavero, Théorème 3.2; Włodarczyk 2003, Lemma 10.4.3 (wlodarczyk2003 line 2754; it states no projectivity, as 6.1 says).
- 7.1, 7.2, 7.4: Abramovich–Temkin, §3.2 (1), (6), §3.3, Lemmas 3.3.1, 3.4.1, 3.4.2 with its proof, 3.5.1 (abramovich-temkin2019 lines 588–783); Abramovich–Karu–Matsuki–Włodarczyk, §5.6 and Theorems 1.6.1, 2.7.1 (akmw2002 lines 462, 803, 1330).
- The manifest records all fifteen works of the References, one key each, with the version read; I added nothing to it.

**Adversarial table** (sampled targets, headline theorems, every Check I recomputed).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 step relation, Check 1 | fan with rays `e₁,(1,2),e₂` | `det(e₁,(1,2)) = 2`, so no `IsRegularStarSubdivision` in either direction; reflexive closure still relates it to itself | true up to wording | C02 |
| 0.2 projective subdivision, Check | quadrant, star at `(1,1)`, `ψ = −min(a,b) = max(−a,−b)`; `ψ = 0` | `ψ(e₁+e₂) = −1 ≠ 0 = ψ(e₁)+ψ(e₂)`; for `ψ = 0` additive on `e₁,e₂`, no common cone | true; the zero function is excluded by the additivity clause | none |
| `IsProjectiveSubdivision` (common cone not required inside σ) | x, y in σ of Φ, common cone E of Φ′ | `E ∩ σ = E ∩ (σ ∩ σ′)` is a face of E containing x, y | equivalent to the supplier's cellwise form | none |
| `IsAbsolutelyProjective` | rank 0; `ℝ` with `|x|`; `−|x|` | rank 0: `ψ = 0`, one cone; `|1 + (−1)| = 0 ≠ 2`; `−|x|` not convex | determines the object | none |
| 0.3 cancellation | `Z ⊑ Ψ ⊑ Φ`; x, y in C of Ψ additive | common cone E of Z by the clause in the cone of Φ; `E ∩ C` a face of E | route sound | none |
| 0.4, Check | quadrant at `(1,1)` and at `(1,2)` | W rays `e₁,(1,1),(1,2),e₂`; dets 1, 1, 1 | true | none |
| 1.2 route | cut cone `⟨a,b⟩`, `ℓ(a) = m`, `ℓ(b) = −q` | `ℓ(a+b) = m − q ∈ [0,m)`; new cones `⟨a,a+b⟩` not cut, `⟨b,a+b⟩` cut iff `q < m`, `⟨c,a+b⟩` cut only if `ℓ(c) < 0`; cut cones through a drop by one, none added through a | `(m, |R|)` decreases; terminates | none |
| 1.2 negative control | orthant of `ℤ³`, `ℓ = (2,−1,−2)` | values 2, −1, −2; step along `⟨e₁,e₂⟩` adds `(1,1,0)`, `ℓ = 1`; cut cones through `e₃`: 1 → 2 | as stated | none |
| 1.2 Checks | fan of `ℙ²`, `ℓ = e₂*`; `⟨(1,2),(0,−1)⟩` | values 0, 1, −1, new ray `(−1,0)` at 0: one step; det −1, values 2, −1 → `(1,1)` at 1 → `(1,0)` at 0: two steps | true | none |
| 1.3 `exists_regularStarSubdivisions_forall_le` | Φ empty; rank 0; rank 1; `ℙ² → ℙ¹×ℙ¹` | `l = 0` in the first three; two steps, new rays `(−1,0)`, `(0,−1)`, five maximal cones each in a quadrant; no single step works | true | none |
| 1.3 route, cone in a cone of Ψ̄ | y, z in relint C, z outside σ′ | `ℓ_F(w) = 0` at the exit point, `ℓ_F(z) < 0`, `ℓ_F(y) > 0`: C straddles `H_F` | sound | none |
| 1.4 Moishezon, route | `Φ_k ⊑ Φ′ ⊑ Φ` | projective over Φ (0.2) ⇒ over Φ′ (0.3) ⇒ absolutely projective (transfer) | sound | none |
| 2.1 Check | `v₀` ray; `⟨(1,0),(1,1)⟩`; `⟨(1,0),(−1,1)⟩` | `x = y = v₀` have `π = 0`, nonzero; projections 1, 1 positive, span contains `v₀`; projections 1 and −1 | true | none |
| 2.2 Check 2 | rays `(1,0)`, `(1,2)` in `ℤ²` | both rays lowest in their own cone; two cones over `ℝ_{≥0}` | not a cobordism | none |
| 2.2 every-point test against relative-interior test | `⟨(1,0,0),(0,1,1)⟩` with a 3-cone below its ray `(0,1,1)` | relint lowest, face ray not; then (2.2.3) fails | the two tests differ only off cobordisms | none |
| 2.3 Check | `⟨(e₁,0),(e₂,0),((1,2),1)⟩` | `((1,2),1) − e₁ − 2e₂ = v₀`, `r = (−1,−2,1)`; lower → quadrant; upper dets −1 and 2 | true | C03 (locator) |
| 2.4 Check 2 | `ℤ³` circuit | sum `= 2v₀`, `r = (−½,−½,½,½)`; facet dets ±1; lattice index `det = 2`; `v₁+v₂ = v₃+v₄` | true | none |
| 2.4 identity, sign | quadrant cone with `((1,1),1)` | positive ray `((1,1),1)`; `quadrant * quadrant = ` star subdivision `= ∂₊ *` ray | one subdivision when one positive ray | none |
| 3.1 Check, under `CircuitEdge` as written | six cones over `ℙ²` | charts `{0≤t≤a}`, `{a≤t≤a+b}`; `τ = ⟨(v₁,1),(v₂,0)⟩` in `∂₊St(δ₁)` (every point tested, including `(v₁,1)` and `(v₂,0)`) and in `∂₋St(δ₂)`; cycle 1→2→3→1 | π-nonsingular, not collapsible; agrees with Matsuki item 3 | none |
| 3.7 `reflTransGen…iff…` | `Δ = Δ′` (`Θ = Δ × {0}`: all six fields hold, no circuit); empty fans; quadrant and its star subdivision | one-cone Θ: lower cones 4, upper cones 6, one circuit, no self-edge since `p + εv₀ ∉ |St(δ)|` on `∂₊St(δ)` | true; left side always true by 6.2 | C01 |
| 4.1 Check | `w = (e₁,e₂,(1,2))` | minors −1, 2, 1 against `|r| = (1,2,1)` | true | none |
| 4.5 `exists_piNonsingular_starSubdivisions`, Check | star at `(2,2,1)` | `(2,2,1) = (e₁,0) + ((1,2),1)`; second cone relation `a = −1, b = −2, c = 2`; upper boundary rays `e₁,(1,1),(1,2),e₂`, dets 1 | true; boundary cone of multiplicity 2 is subdivided, as allowed | none |
| `starCones` | x on a ray; x outside the support | same set of cones; same set | harmless identity steps | none |
| 5.1 Check | `Δ₀ × {0}`, `h = |s|` | `|s+s′| = |s|+|s′|` iff same sign iff common cone | true | none |
| 5.2 Check | `ψ = −min(a,b)` | `R = ⟨(1,0,0),(0,1,0),(1,1,1)⟩`; h is `−s`, 0, `s−a`, `s−b`; `h(±v₀) = 1` | true | none |
| 5.3 Checks | `λ = ∓½`; two quadrants with `εk` | `−s/2, s/2`: least at 0; `−3s/2, −s/2, s/2 − 1`: least at 1, `g = ψ/2`; `k = s` on R, `k = a` above, pieces `−s, εs, s−(1−ε)a`; `c(δ₁) = ε`, `c(δ₂) = 0` | true | none |
| 6.1 `exists_chain_of_isProjectiveSubdivision` | `Δ₁ = Δ₀`; empty; quadrant with two extra rays | `l = 0`; `l = 0`; length ≥ 2 by the ray count, 2 attained | true | none |
| 6.2 `exists_chain_of_support_eq` | quadrant pair; `ℙ²` and `ℙ¹×ℙ¹` | `k = l = 1`; `Z` with five rays, `k = 2`, `l = 3`, parity of ray count forces odd length and length 1 is excluded | true | none |
| 7.1 Check | orthant, `e₁+e₂` then `e₂+e₃`, and the reverse | the two triples of maximal cones differ as listed | true | none |
| 7.2 route | `Z ⊑ D_f ⊑ D`, `W ⊑ Z ⊑ D` | each use of 0.3 has the composite projective over D; each 6.1 between regular fans | sound | none |
| 7.2 Check | `f = |2a−b| + |a−2b|` | `det((1,2),(2,1)) = −3` | excluded by the hypothesis | none |
| 7.4 Check 2 | `(a,b) ↦ (2a,b)` | preimage of the diagonal is the ray `(1,2)`; `det(e₁,(1,2)) = 2` | true | none |

**Downstream use.** The statements taken: 6.2 and 6.1 (README Summary and the first consumer), and 7.4 (c) (the third consumer).

- Downstream use: weak factorization with projectivity index (6.2), 7 clauses: regular fans → Tau Ceti `Fan.IsRegular`; equal supports → `Fan.support`; chain → 0.1 `IsElementaryStep`; projective subdivision of Δ, of Δ′ → Conventions and 0.2, `IsProjectiveSubdivision`; index → the binder `k`; absolute projectivity → Conventions, `IsAbsolutelyProjective`; common regular projective refinement → 0.4 on ScatteringDiagrams §1.1 and ConeComplexesAndSubdivisions §§4.4, 8.3. Stated in Lean; it elaborates with no hypothesis beyond the README's.
- Downstream use: relative factorization (6.1), 5 clauses: regular base and regular projective subdivision → as above; cobordism over the base → 5.2; π-desingularization over the base → 5.4 on 4.5; level fans and distinct critical values → 5.3 (b)–(d); collapse of one circuit → 3.2. Stated in Lean.
- Downstream use: equivariant factorization of a regular generalized cone complex (7.4 (c)), 6 clauses: generalized cone complex, face maps, functions, projective subdivisions → ConeComplexesAndSubdivisions §§6.1–6.2; regular → §0.2; simultaneous regular star subdivision and pullback → 7.1; factorization → 7.2; final object and functoriality → 7.4 (a), (b); group acting by automorphisms preserving f → 7.4 (c). Not statable at the pins, as the docstring says.

**Duplication audit.** Pinned Tau Ceti and Mathlib searched by object (projective or polytopal fan, cone complex, cobordism of fans, circuit, completion of a fan, common refinement): none of the roadmap's targets is there; what is there (fans, subdivisions, the regular star subdivision with its regularity and support) is cited, not restated. On main, "weak factorization", Morelli and De Concini–Procesi occur only as citations in MixedHodgeModulesAndIrregularHodgeTheory, TensorProductCombinatorics and TopologicalMirrorSymmetryForHitchinSystems, none of which states a target of this roadmap; ShimuraCompactifications §0.15 (smooth projective refinements of cone decompositions at neat level, Lan's sign) is another object. The four definitions that read a ConeComplexesAndSubdivisions notion in one fan carry this roadmap's namespace, so no fully qualified name is declared twice (that roadmap's `starCones` is `TauCetiRoadmap.ConeComplexesAndSubdivisions.starCones`), and the Scope section says why they are there.

Overlap check: read ConeComplexesAndSubdivisions (open; scope and Layers 1–6, 8), AnalyticToricGeometry (completed; its fans are the Tau Ceti carriers), ScatteringDiagrams §1.1, ShimuraCompactifications §§0.15–0.16, WeilConjectures §§6.2–6.4; shared objects and owners: cone complexes, star subdivisions at lattice points, projective subdivisions and the relative Chow lemma → ConeComplexesAndSubdivisions; common refinement of two fans → ScatteringDiagrams; regular absolutely projective subdivision of a complete fan → WeilConjectures; cobordisms of fans, π-desingularization, chains and the factorization theorems → this roadmap. LogCalabiYauPairs (open) was searched, not read in full: its one hit is a star subdivision used inside an example.

**Organisation.** The layers are the roadmap's own: Layers 0, 1, 5 and 6 have no counterpart in the source cited most; Layer 2 merges that source's §§2–3 and Layer 3 takes in its Proposition 6.1.

Source independence: 15 passages compared with 6 sources (amr1999, wlodarczyk2009, abramovich-temkin2019, bonavero2002, rohrer2011, matsuki2000), none shared beyond formulas and lists of generators; largest share amr1999, 29 of about 109 locators; contents compared with amr1999 (§§2–8) and wlodarczyk2009 (§§3–4): independent. The five sections of Layer 4 run parallel to wlodarczyk2009 §§4.1–4.6, an order the dependency lines force (4.2 needs 4.1, 4.3 needs 4.2, 4.4 needs 4.3, 4.5 needs 4.1–4.4).

Research link: the headline targets are the toric weak factorization theorem of Włodarczyk (1997) and Morelli (1996) as proved by Abramovich–Matsuki–Rashid (1999), and the combinatorial core of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) on factorization of birational maps; rests on the README's sources, read here.

## Not verifiable

- Morelli 1996, Włodarczyk 1997, Sumihiro 1974 and De Concini–Procesi 1985 are recorded as uncertified or waived and cited for attribution; no text was opened, and no target rests on them alone.
- Not in the sample and read only as far as the heading at the locator: Abramovich–Karu–Matsuki–Włodarczyk, Theorem 2.3.1, Definition 2.4.2, Propositions 2.4.3, 2.4.4, 2.5.2, Lemma 2.5.1 and the position of the base in the proof of Theorem 2.7.1; Włodarczyk 2009, §1 (Proposition 1.3.2, Lemmas 1.6.1, 1.7.2, 1.9.2, 1.10.1, 1.10.2, Proposition 1.10.3) and Theorem 4.7.1; Włodarczyk 2003, Lemmas 10.4.5, 10.4.6. The headings exist with those numbers. Hu, Da Silva–Karu and Adiprasito–Pak were not opened.
- The published numbering of Rohrer, Hu, Włodarczyk 2003 and 2009 and Abramovich–Karu–Matsuki–Włodarczyk was not compared with the arXiv versions read; the README and the manifest say which version each numbering is.
- The headline theorems themselves are deep; the review checked their statements, degenerate cases and routes, not their proofs.

## Source issues

- **Gap** in amr1999 at the proof of Proposition 4.7 (the star assembling case): the source closes the construction with two cones over τ only; it should add the cones joining them with the link of τ when τ lies in a larger cone; affects the proof.
- **Error** in amr1999 at Example 4.1: the source says the eight-cone cobordism between the two square fans is π-nonsingular; it should say π-singular, with another example for non-collapsibility; affects nothing; corrected in print at matsuki2000, item 3.
- **Error** in amr1999 at Proposition 7.8 and §7: the source says its procedure keeps the pointing-up condition and yields strong factorization; it should not claim this, the condition can be lost; affects a stated result; corrected in print at matsuki2000, item 1.
- **Misprint** in wlodarczyk2009 at Lemma 3.4.2: the source says upper boundary in both alternatives; it should say lower boundary in the second, for an omitted ray of positive coefficient; affects nothing.
- **Misprint** in wlodarczyk2009 at Definition 4.2.1, types (2) and (5): the source says "k ≥ 2 and k = 1" and gives sign + in the symmetric case of (5); it should say l = 1 and sign −; affects nothing.

## For the human reviewers

- Scope: the planned consumers WeakFactorizationOfBirationalMaps and ToroidalEmbeddings exist neither on main, nor as open pull requests, nor as board packages (README, Downstream consumers); the roadmap's use rests on them.
- Arrangement: Layer 4 (sections 4.1–4.5) parallels wlodarczyk2009 §§4.1–4.6 in order; I judged the order forced by the dependency lines.
- Licence: none to settle; four works are cited without text (wlodarczyk1997, morelli1996, sumihiro1974 uncertified; deconcini-procesi1985 waived), for attribution only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68377bbe5ae0383d4d904d001ef2686c3a266934", "job": "REV-PKG-ToricWeakFactorization", "model": "fable", "worker": "chris-x26"} -->
