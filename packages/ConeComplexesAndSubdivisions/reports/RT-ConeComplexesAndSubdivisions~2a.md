<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26783#issuecomment-7492266760 -->
Red team round 2 pass a (claude) of c1f9789

Verdict: accepted

**Source independence:** 12 passages compared with 6 sources, none shared (longest common run six words, "induces the canonical triangulation on the", a forced technical phrase in 10.2); largest share hpps2021, 21 of about 150 source mentions; contents compared with hpps2021: independent (10.1–10.3 and 11.1 follow its §§4.2–4.4 only in the order that the `*Needs:*` lines of 10.2, 10.3 and 11.1 force; Layers 0–9 have no counterpart in its contents). `kkms1973`, `fulton1993` and `cls2011` could not be read.

**Research link:** Layer 11 is the Knudsen–Mumford–Waterman step of semistable reduction (Kempf–Knudsen–Mumford–Saint-Donat 1973; Karu 2000, after Conjecture 1.5; Adiprasito–Liu–Temkin 2019, Step 1 of Theorem 3.3); Layers 1 and 6 are the cone complexes of Cavalieri–Chan–Ulirsch–Wise 2020 and Abramovich–Caporaso–Payne 2015. Rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; two format notes, none blocking. Every round-1 finding is repaired at this head, no repair
introduced an error, and the second full pass (all 1626 lines of `README.md`, all 284 lines of
`Suggested.lean`) found no false statement, no unowned prerequisite and no Lean statement that
differs from its README statement.

Source independence: 12 passages compared with 6 sources, none shared (longest common run six words, "induces the canonical triangulation on the", a forced technical phrase in 10.2); largest share hpps2021, 21 of about 150 source mentions; contents compared with hpps2021: independent (10.1–10.3 and 11.1 follow its §§4.2–4.4 only in the order that the `*Needs:*` lines of 10.2, 10.3 and 11.1 force; Layers 0–9 have no counterpart in its contents). `kkms1973`, `fulton1993` and `cls2011` could not be read.

Research link: Layer 11 is the Knudsen–Mumford–Waterman step of semistable reduction (Kempf–Knudsen–Mumford–Saint-Donat 1973; Karu 2000, after Conjecture 1.5; Adiprasito–Liu–Temkin 2019, Step 1 of Theorem 3.3); Layers 1 and 6 are the cone complexes of Cavalieri–Chan–Ulirsch–Wise 2020 and Abramovich–Caporaso–Payne 2015. Rests on the README and the sources read.

## Round 1: each earlier finding at this head

| Round-1 remark | State | The repaired passage (README line) and what I recomputed |
|---|---|---|
| Pass a F01 and pass b C01 (P2): the Check of 10.3 inferred the carrier from primality | repaired | Lines 1322–1332: "a prime, and all its proper faces are unimodular … So its minimal face of index 3 is the whole tetrahedron". Recomputed: det 3; facet minors `(1,0,0)`, `(1,3,0)`, `(−1,0,3)`, `(−1,−3,3)` (columns 12, 13, 23), each of gcd 1; box points `⅓(3,3,3,6) = (1,1,1,2)` and `⅓(3,3,6,6) = (1,1,2,2)`; two nonzero box points plus 0 is the multiplicity 3. The negative control (triangle of 10.2, index 2, box point on an edge) is correct. |
| Pass b F01 (P2): 5.1 false with several zero cells | repaired | Lines 726–731: "two of its cones lying over the same zero cell meet in the cone of the common subchain … cones over different zero cells are disjoint; when Σ has exactly one zero cell, its cells form the order complex". Tested on two disjoint rays (two zero cells, one empty chain), the quadrant (6 cells, 6 chains) and the two glued quadrants (`⟨r₁,b(Q₁)⟩ ∩ ⟨r₂,b(Q₁)⟩` is the ray of `b(Q₁)`, `⟨r₁,b(Q₁)⟩ ∩ ⟨r₁,b(Q₂)⟩ = r₁`, `⟨r₁,b(Q₁)⟩ ∩ ⟨r₂,b(Q₂)⟩ = 0`). The new Check (lines 743–748) agrees. 5.2, 9.1 and the route of 11.1 already asked for one zero cell. |
| Pass a C01: `rationalPolyhedron` against the supplier's vocabulary | repaired | `rationalNormalPolyhedron` in `Suggested.lean`; lines 26–27, 886–891, 1563–1564 say "rational-normal … real offsets". ScatteringDiagrams §1.1 on main: *RationalAffinePolyhedron* is rational-normal, *IsRationalPolyhedron* also asks rational offsets. The heading of 7.1 still says "rational polyhedron" (N01 below). |
| Pass a C02 and pass b N01: "slicing function" attributed for an integral function | repaired | Lines 88–90 and 269–270: "an integral slicing function in the sense of Abramovich–Rojas §0.2, where slicing functions are real-valued". |
| Pass a C03: second Check of 4.1 vacuous in the relative sense | repaired | Lines 599–603: `|x|` "absolutely convex", `−|x|` "not absolutely convex", both convex over the complex. `−|0| = 0 > −1 = ½(−|−1| − |1|)`. |
| Pass a N01 and pass b C02: consumers that exist nowhere | repaired | Line 1420: "under proposed names (no roadmap states these subjects)". None of the seven names is on main or in an open roadmap. |
| Pass a N02: Danilov §5.8 on the other side of the duality | repaired | Line 898: "after dualising the cones it attaches to the faces". |
| Pass b C03: an axiom listed as a consequence in 1.1 | repaired | Lines 213–217. The argument is right: an arrow that is an isomorphism onto `σ_b` has the image of `id_b`, so axiom (ii) of Cavalieri–Chan–Ulirsch–Wise, Definition 2.1 (ccuw2020 line 657) makes it `id_b`; with (iii), arrows `a → b → a` compose to `id_a` and `id_b`, so antisymmetry holds. |
| Pass b C04: flag against quadratic triangulations | repaired | Lines 1462–1463: "Flag and quadratic triangulations (… Theorem 4.11 (4), Corollary 4.12)"; hpps2021 line 3058 is the flag statement. The sibling's not-treated list says "flag and quadratic triangulations". |
| Pass b N02: a suggested Check for `starCones` | settled as disputed; I agree | The proposed instance gives four cones under both readings. The clause is pinned by the first Check of 3.3 (the quadrant at `(1,1)` would keep Q). |
| Pass b N03: `PointedCone.fg_iff_dualFG` is the supplier's name | repaired | Lines 1565–1566: "stated in that roadmap's `Suggested.lean` as `PointedCone.fg_iff_dualFG`"; ScatteringDiagrams README line 634 on main says the same; the name is in neither pinned library. |

No repair changed a `*Needs:*` line, a supplier or a Lean signature other than the rename.

## N01 — The heading of 7.1 still says "rational polyhedron" for the class the text now calls rational-normal

"### 7.1 The normal fan of a rational polyhedron" (line 882) is followed by a paragraph that
distinguishes the two classes and takes the rational-normal one. A reader who goes by headings
meets the supplier's narrower word. "… of a rational-normal polyhedron" would match the text, the
summary and `rationalNormalPolyhedron`. The id 7.1 does not change.

## N02 — In 9.2, "a common multiple" should be "a positive common multiple"

Line 1132–1133 takes `c_0` "a common multiple of the values of ℓ on the primitive ray generators"
and forms `N^(c_0)`, which 2.4 defines for `c ≥ 1` only (0 is a common multiple, and `N^(0)` is the
kernel of ℓ, of infinite index). 11.2 says "least common multiple" and the route of 11.1 means a
positive one.

## The pass: values computed

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| `stdLattice`, `isIntegralLattice_stdLattice`, `stdExtend` (0.1) | r = 0, 1 | zero lattice in `ℝ⁰`; `e_j ↦ e_j` | sound; the proved theorem is used by `stdExtend` and `Fan.ofCone`, not padding |
| `IsFaceMorphism` (0.1) | `2ℤ → ℤ` on the ray; zero cone into a ray | range `2ℤ ≠ ℤ = coneSublattice`; range 0 = lattice of `{0}` | rejects the wrong model; `coneSublattice` at the pin is the comap of the real span, so saturated |
| `ConeComplex` (1.1) | empty ι; one rank-0 cell; two quadrants on both rays; a ray with two maps to Q; Q with one ray cell | accepted; accepted (`span ⊥ = ⊤` in `ℝ⁰`); accepted; excluded (one arrow per `a ≤ b`); `existsUnique_face` fails for `ℝ_{≥0}e₂` | agrees with Definition 2.1 (i)–(iii) of Cavalieri–Chan–Ulirsch–Wise |
| 1.3, slicing function as a morphism to the half-line | quadrant, `ℓ = a`; `ℓ = a + 2b` | `ℓ = a`: the ray `e₂` must go to the zero cell (into no proper face), so not "exactly the zero cells"; `a + 2b`: every ray has `ℓ > 0` | the "exactly the zero cells" clause is what gives positivity; true |
| `SlicingFunction` (1.3) | as above | `ℓ(e₂) = 0` rejected at the lattice point `e₂` | sound |
| 2.1 characterization, converse | two cells of Σ″ mapping into one `σ_b` | the images meet in a convex union of faces, and a convex union of faces of a cone is one face (take the face whose relative interior meets it) | a fan in each cell; true |
| `Subdivision`, `IsRegular` (2.1) | orthant and `⟨e₁,e₂,−e₃⟩`, star of the orthant only | fans on the common face differ, `compatible` fails | sound |
| 2.3 Checks | `(a,b,c) ↦ (a, b+c)` with the star at `(1,1)`; `(a,b) ↦ a+b` | `{a ≥ b+c} = ⟨e₁, e₁+e₂, e₁+e₃⟩`, the other cone has four rays; quadrant cell gives Q and `{0}` only | true |
| 2.4 | ray with `ℓ = 3t`, c = 2, 3; zero cell; `(N^(c))^(c′)`; compatibility of the induced alteration | index `2 = 2/gcd(2,3)`, `1 = 3/gcd(3,3)`; `d = 0`: `c/gcd(c,0) = 1`, `lcm(c,0) = 0`; `{c ∣ ℓ, c′ ∣ ℓ/c} = {cc′ ∣ ℓ}`; `φ_ab⁻¹(N_b ∩ f_b⁻¹N′) = N_a ∩ f_a⁻¹N′` from the commuting square | true |
| 3.1, 3.2 | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(−1,4)⟩`; x = `(0,2)`, `(2,2)` | mult 2, 4; box points `(1,1)`; `(0,k)`, k = 1, 2, 3; index `|0·4 − 2·(−1)| = 2 = ½·4` with multiplicity 1; `|2·2 − 2·1| = 2` | true; "at most, equality for primitive x" is needed and stated |
| `starCones`, `IsStarSubdivisionAt`, `IsIteratedStarSubdivision` (3.3) | fan of `ℝ` at 1; unit-square cone at `(0,0,1)`; x on a ray; n in a rank-0 cell; k = 0 | three cones unchanged; two simplicial cones; `{0} + ℝ_{≥0}x` is the ray again; `n ≠ 0` impossible; `T 0 = S` is the identity subdivision | sound. A lattice point of the support has one normal form `(τ, n)` in a cell of K, so asking n in the relative interior of a cell of K loses no star subdivision of a later stage |
| `IsProjective` (4.1–4.2) | `ψ = 0` and `−min` on the star of the quadrant at `(1,1)`; identity subdivision; faces of the epigraph | `ψ = 0` additive on `e₁, e₂` with no common cone, rejected; `ψ(e₁+e₂) = −1 ≠ 0`; identity accepted with `ψ = 0`; the sets `{ψ = m}`, `m ≤ ψ`, are the lower faces of the epigraph cone, closed under faces | additive form equivalent to strictness |
| 4.3 star function and ε | quadrant at `(1,1)`; composite with the star at `(1,2)`; a general facet | `min(a,b)`; pieces `−b`, `(ε−1)a − εb`, `−(1+ε)a`; at ε = 2 and `(2,1)`: `−1 < 0 = a − 2b`, not a maximum; on `H + ℝ_{≥0}x` the binding facet is H, distinct facets give distinct pieces | true |
| 4.4 extension by coning, sign | quadrant, boundary values α, β on `e₁`, `e₂`, value `−M` at `(1,1)` | pieces `α(a−b) − Mb` and `β(b−a) − Ma`; difference `(a−b)(α+β+M) ≥ 0` for `a ≥ b` iff `M ≥ −(α+β)` | "large negative value" is the right sign in this convention |
| 5.1, 5.2 | orthant in the wrong order; `⟨(1,0),(1,2)⟩` | `(1,1,1) = −e₁ + (e₁+e₂) + (e₁+e₃)`, outside the cone; `(1,1) ↦ ½e_σ` | true |
| 6.1, 6.3 | `r, r′ → Q` onto one ray; five-cone diagram; quadrant with swap; quadrant with rays glued; orthant modulo `ℤ/3` | decomposition fails without the fourth clause; `(t,0) ∼ (0,t)` through `r, Q′, r′`; one cone `⟨e₁,(1,1)⟩`; two quadrants on both rays; 6 chain cones in 2 free orbits, an automorphism fixing a full flag fixes every ray | `B(D)` is a cone complex: subchains of one chain differ in their dimensions, which face morphisms preserve |
| `rationalNormalPolyhedron`, `minimizingCone`, `minPairing`, `exists_normalFan` (7.1–7.2) | `[0,1]`; triangle; `[0,1]×{0}`; `{u₂ ≥ 0}`; κ empty; `V = 0`; `(x², y)`; `[√2, ∞)` | cones `ℝ_{≥0}`, `ℝ_{≤0}`, `{0}`; rays `(1,0)`, `(0,1)`, `(−1,−1)`; excluded by `affineSpan = ⊤`; cones `{0}`, `ℝ_{≥0}(0,1)` = dual of the recession cone; fan `{0}` with `sInf {0} = 0`; `h(1,2) = min(2,2) = 2`, edge normal `(1,2)`; cones `ℝ_{≥0}`, `{0}` with irrational `h` | true as typed. `PointedCone.dual LinearMap.id ((· − u) '' P)` is `{x : ∀ p ∈ P, u x ≤ p x}`; the cone at u is generated by the active `i(n_j)` (Farkas), so lattice rational; the iff holds both ways through a common minimiser |
| 7.3, 7.4 | `P²` with ψ = (0,0,−1); ψ = 0 in rank 0 and positive rank; triangle with the ray `(1,1)`; whole dual space | triangle `u₁,u₂ ≥ 0`, `u₁+u₂ ≤ 1`; rank 0: `P_ψ = {0}` is full-dimensional, positive rank: not; `h_P(1,1) = 0`, redundant; no ray, empty intersection | true; the Check says "of positive rank" |
| `exists_regular_projective_subdivision` (8.1–8.2) | `⟨(1,0),(1,3)⟩`; empty complex; a regular cell; unit-square cone | det 3, then `⟨(1,1),(1,3)⟩` of det 2, split at `(1,2)`; k = 0; stars at ray generators fix simplicial cones and `mult(τ) ∣ mult(σ)` keeps regular cells out of later stars; two cones after the first ray | true as typed |
| 9.1–9.3 | `[0,2], [1,3], [1,2]`; `[0,1]` with c = 2; triangle `(0,0),(1,0),(1,2)` with c = 2; Reeve | path of three edges `0–2–1–3`; slice `{(t,2)}`; det 16, `16/2 = 8 = 2²·2`; det `−q` | true |
| `IsHeightBasisCone` (9.3) | zero cone; quadrant with `a + 2b`, c = 1, 2; a unimodular simplex at height c | k = 0, both sides `{0}`; c = 1 fails at `e₂`, c = 2: `(2,0), (0,1)` generate `2ℤ × ℤ`; `n − t v₀` has height 0, so the `v_j` generate `{c ∣ ℓ} ∩ span` | equals "unimodular for the affine lattice at height c" |
| 10.1 | tetrahedron, c = 2, two orders | planes `x₀+x₁ = 1`, `x₁+x₂ = 1` meet the octahedron in the segment from `v₀+v₂` to `v₁+v₃`; for `v₀ < v₂ < v₁ < v₃` from `v₀+v₁` to `v₂+v₃` | true |
| 10.2, 10.3 | hypotheses against Lemma 4.16, Corollary 4.18, Theorem 4.19; non-pure T | `c ∈ (k+1)ℕ`; `c ∈ (d+1)!ℕ`, "no simplex has two of them as faces" is `conv(F_i ∪ F_j) ∉ T`; `c^M`; a non-maximal simplex of index ν lies in a maximal one of index ν by 3.1 | hypotheses agree with the source; "maximal" replaces "full-dimensional" correctly |
| `exists_projective_unimodular_dilation` (11.1) | barycentre heights; Reeve at c = 1; `⟨(1,0),(1,2)⟩` with `ℓ = x`; several zero cells | ray of `b(τ)` with n vertices: primitive point for `N^(c₀)` is `(c₀g/n)·b/g`, height `c₀` since `n ∣ c₀`; only the trivial triangulation, index q; c = 1 after the star at `(1,1)`; lcm of the constants, multiples allowed | true as typed |
| `exists_projective_semistable_subdivision` (11.2) | quadrant `a + 2b`; two rays with ℓ = 1, 2; only zero cells; ray generator of height h | c = 2, Σ′ = Σ; even c; c = 1; `(c₀/h)v` is primitive in `N^(c₀)` at height `c₀` | true as typed; the condition is Karu's Definition 1.4 for a base of dimension one |

## Verified sound

- Declarations read: 20 of 20 (15 definitions and structures, one proved theorem, four `sorry`
  theorems). Each elaborated type in the signature listing was compared with its README
  statement; none lost a binder, none differs in generality (`[Finite ι]` and `[Finite κ]` are in
  the signatures). I did not elaborate the file. One `import Mathlib` and three `TauCeti.*`
  modules that exist at the pin; no `lemma`, no `set_option`, no sorry'd data, no `#eval`.
- Headline theorems: the four of the summary (regular subdivisions, the theorem for complexes,
  the semistable form, normal fans) are all stated; none goes through a stand-in. One-tactic
  probe: no declaration restates a definition or follows from one library lemma; the 15
  definitions are each used by a headline statement.
- Targets read: Layers 0–11, 38 numbered sections, about 70 Checks, each recomputed where it has
  numbers (table above).
- Library declarations opened at the pins: 27 of Tau Ceti and 9 of Mathlib, all present with the
  described content. Quoted: `Fan` (finite set of toric cones, closed under faces,
  `inf_isFaceOf_left`; it does not ask nonemptiness), `Fan.IsSubdivision` (each cone in a cone,
  same support), `Fan.IsRegular`, `IsRegularCone` (extends `IsToricCone`), `coneSublattice`,
  `IsPrimitiveGenerator` (`i v ∈ ρ ∧ IsPrimitive v`), `PointedCone.IsFaceOf` (`F ≤ C` and the
  extreme condition, so a cone is a face of itself), `TauCeti.IsConvexPolyhedron`,
  `PointedCone.FG.finite_face` (in Tau Ceti, as the README says). The pins contain no cone
  complexes, normal fans, multiplicities or projective subdivisions.
- Sibling citations checked, 17, all resolve: on main ScatteringDiagrams §1.1,
  ConvexAnalysisAndDuality Conventions and §2.1, TopologicalCombinatorics §1.1, WeilConjectures
  §§6.3–6.4, HeightsRationalPointsAndObstructions §3.15, ShimuraCompactifications §§0.13–0.15
  (values 1, 1, 3), the gaps toric-normal-fan and toric-polytope-projective-embedding of
  MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy,
  AnalyticToricGeometryPartII; at their open heads
  UnimodularTriangulationsAndKnudsenMumfordWaterman (Conventions, §§3.1, 4.2, 4.4, scope; all six
  cited names are declared there; its not-treated list hands the version for conical complexes to
  no one) and LogCalabiYauPairs §§3.1, 3.3.
- Ownership by object, on main and at the open heads ("normal fan", "cone complex", "star
  subdivision", "polytopal complex", "lattice alteration", "projective subdivision"): no second
  owner. The two gaps above ask AnalyticToricGeometryPartII for the normal fan of a lattice
  polytope; that roadmap on main does not state it, and this README says which half it supplies.
  No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I
  could read.
- Dependency check:

  ```
  depcheck: 49 roadmaps, 211 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. No supplier gap is declared and none is needed.
- Locators verified in the texts this round: 25 (ccuw2020 §2.1 and Definition 2.1; karu2000 §1.1
  axiom 2, Definition 1.4, the operation 2, Conjecture 1.5 and the paragraph after it, §2.1, with
  printed pages 112–115 read from the running heads; hpps2021 Lemma 2.1, Theorems 4.1, 4.8, 4.11,
  Lemmas 4.15, 4.16, Corollary 4.18, Theorem 4.19, Lemmas 4.24, 4.25; alt2019 Step 1 of the
  proof of Theorem 3.3; acp2015 §§2.5, 2.6 and Remark 2.6.1; danilov1978 §6.9, §8.2 with printed
  p. 124, Remark 8.3).
- Policy: the pull request changes only the package folder; no pull-request number, process
  word, machine path or extraction line number in the README, the Lean file or the manifest.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, Fulton §3.4 and Cox–Little–Schenck §11.1 are cited by
  locator only. The sentence of 11.1 that Chapter III, Theorem 4.1 concerns complexes in which
  two cells meet in one face was not checked against the text.
- 10.2, 10.3 and 11.1 state the index reduction of Haase–Paffenholz–Piechnik–Santos for complexes
  with cellwise lattices; the source proves it in one ambient lattice. The hypotheses agree and
  the one step that needs the intersection property is named, but the proof for complexes is the
  roadmap's work, not a citation.
- Abramovich–Temkin: my search of the extraction did not find Lemma 3.4.1 (the text is poorly
  extracted there), so its locators rest on the round-1 verification.

## Questions for the author

- none

## Source issues

- **Gap** in danilov1978 at §8.2, printed p. 124: the source says replacing a generator by a box point x gives a cone of multiplicity `a_j · mult(σ)`; it should say the index of the subgroup is that, the multiplicity being smaller when x is not primitive; affects nothing.

## For the human reviewers

- **Licence.** UnimodularTriangulationsAndKnudsenMumfordWaterman (scope section, at its open head) reports a Lean proof of the theorem for cone complexes in "the Resolution Lean project". I could not read it; `Suggested.lean` was not compared with it.
- **Scope.** Two sources are preprints as the README lists them: Abramovich–Rojas (1998) and Adiprasito–Liu–Temkin (2019). No headline rests on either alone.
- **Not tested.** `kkms1973` (14 mentions in the README, cited for the headline of 11.1) was not read; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c1f97898e528a5ec00915f9085721b1b0fb0a86b", "job": "RT-ConeComplexesAndSubdivisions~2a", "model": "fable", "worker": "chris-x29"} -->
