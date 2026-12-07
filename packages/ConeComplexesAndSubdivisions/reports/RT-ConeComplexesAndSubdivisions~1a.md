<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26783#issuecomment-7488688373 -->
Red team round 1 pass a (claude) of 98e2968

Verdict: needs_changes

**Source independence:** 11 passages compared with 9 sources, none shared (longest run in common five words, a forced phrase); largest share hpps2021, 17 of about 129 locators; contents compared with hpps2021: independent (10.1–10.3 and 11.1 follow its §§4.2–4.4 only in the order the Needs lines of 10.2, 10.3 and 11.1 force; the other layers have no counterpart there).

**Research link:** Layer 11 is the Knudsen–Mumford–Waterman step of semistable reduction (Kempf–Knudsen–Mumford–Saint-Donat 1973; Abramovich–Karu 2000; Karu 2000; Adiprasito–Liu–Temkin 2019, Step 1 of Theorem 3.3); Layers 1 and 6 are the cone complexes of Abramovich–Caporaso–Payne 2015 and Cavalieri–Chan–Ulirsch–Wise 2020. Rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 10.3 derives "the whole tetrahedron is the carrier" from primality of the index, which does not follow and is not what Lemma 4.21 says

   A reader takes from the second Check of 10.3 (README line 1304–1306) that a simplex of prime index
   has all its nonzero box points in its interior, and an implementer who uses that in 10.3 proves
   something false. The sentence reads: the tetrahedron `(0,0,0), (1,0,0), (0,1,0), (1,1,3)` "has
   index 3, a prime, so every nonzero box point has the whole tetrahedron as carrier
   (Haase–Paffenholz–Piechnik–Santos, Lemma 4.21)". Lemma 4.21 (hpps2021 line 3412–3415) says only
   that a simplex of volume V has a unique minimal face `F₀` of volume V and that, for V prime, every
   nonzero box point of `F₀` is non-degenerate; `F₀` may be a proper face. The README's own Check of
   10.2 is the counterexample to the inference: the triangle `(0,0), (1,0), (1,2)` has index 2, a
   prime, and its box point has the edge from `(1,0)` to `(1,2)` as carrier, not the triangle. The
   conclusion for this tetrahedron is true, for a reason the sentence omits: all its proper faces are
   unimodular (edges: each edge vector is primitive, e.g. `gcd(1,1,3) = 1`; facets: the 2×2 minors of
   `((1,0,0),(1,1,3))` are `1, 3, 0`, of `((0,1,0),(1,1,3))` are `−1, 0, 3`, of
   `((−1,1,0),(0,1,3))` are `−1, −3, 3`, each with gcd 1), so `F₀` is the whole tetrahedron. Smallest
   repair, tested on the triangle above: "has index 3, a prime, and all its proper faces are
   unimodular, so its minimal face of index 3 is the whole tetrahedron and every nonzero box point
   has it as carrier (Lemma 4.21)".

One finding (P2, a one-clause repair), three small corrections and two format notes. No stated
result, no Lean statement and no supplier citation was found false.

## C01 — The supplier contract describes ScatteringDiagrams §1.1's "rational polyhedra" as having rational normals only, and the Lean name `rationalPolyhedron` follows it; at the supplier that name asks for rational offsets as well

A reader who matches 7.1 against the supplier finds two different classes under one name. In
ScatteringDiagrams §1.1 a presentation by rational functionals and real offsets is a
*RationalAffinePolyhedron*, called rational-normal, and *IsRationalPolyhedron* "also asks rational
`c_i`". The README (7.1, line 871–872; the contract at line 1538; the summary, line 26) calls the
real-offset class "rational polyhedra", and `rationalPolyhedron` in `Suggested.lean` takes
`b : κ → ℝ`. Nothing stated is false (7.1 says "real offsets" and 7.2 uses that `h_P` need not be
rational), but the contract misdescribes the supplier. Say in 7.1 and in the contract that P is a
rational-normal polyhedron in the supplier's sense (rational normals, real offsets); the Lean name
could stay with that sentence beside it, or become `rationalNormalPolyhedron`.

## C02 — "Slicing function" is attributed to Abramovich–Rojas §0.2 for an integral function, while the source's slicing function is real-valued

In the Conventions (line 87–89) and in 1.3 (line 264–266) the term is given with that locator and
defined as a family of additive maps `N_a → ℤ`. Abramovich–Rojas (abramovich-rojas1998 line
141–143) define it as a nonnegative continuous function, linear on every cone, vanishing only at
the origin, with no integrality. The roadmap's notion is the one it needs (it is used to form
`N^(c)`); add "integral" to the attribution, e.g. "an integral slicing function in the sense of
Abramovich–Rojas §0.2".

## C03 — The second Check of 4.1 is true of every conewise linear function in the relative sense the section defines

"On the two rays of `ℝ`, `|x|` is convex and strictly convex for the fan" (line 594–595): with
4.1's definitions (convex over Σ means convex on each cell; strict convexity compares distinct
full-dimensional cones inside one cell) every function linear on `ℝ_{≤0}` and on `ℝ_{≥0}` passes,
`−|x|` included, since each cell is one ray. The Check is meant in the absolute sense of the
Conventions (convex on all of `ℝ`, Danilov §6.9), where `|x|` passes and `−|x|` fails; say
"absolutely" there, as 4.3 and 8.2 do.

## N01 — Downstream consumers are named as roadmaps that exist nowhere yet

ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, WeightedBlowUps,
NormalizedLinksAndModelFunctions, WeakFactorizationOfBirationalMaps and LocalUniformization (line
1396–1403) are neither on main nor open roadmaps. The scope section already says "no roadmap
states them"; the consumer list could say "planned" once, so that a reader does not search for
them.

## N02 — Danilov §5.8 is cited for the normal fan although the source prints the cones on the other side of the duality

In 7.1 (line 880) the locator supports the construction only after dualising (see Source issues);
the README's own definition by minimizing cones is correct. A word such as "after dualising" at the
locator would spare a reader the mismatch.

## The pass: values computed

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| `stdLattice`, `isIntegralLattice_stdLattice`, `stdExtend` | r = 0, 1 | `ℤ⁰ → ℝ⁰` is the zero lattice; basis `e_j ↦ e_j` | sound; proved in file, used by `stdExtend` (no padding) |
| `IsFaceMorphism` / 0.1 | `2ℤ → ℤ` on the ray; zero map from the zero cone | range `2ℤ ≠ ℤ` = `coneSublattice` of the ray, rejected; zero map: range `0` = lattice of `{0}`, accepted | determines the object |
| `ConeComplex` / 1.1 | two quadrants on both rays; one ray with two maps to Q; Q with one ray cell; empty ι | accepted; rejected (poset has one arrow); rejected (`existsUnique_face` fails for `ℝ_{≥0}e₂`); accepted | agrees with CCUW Def. 2.1 (i)–(iii) |
| `SlicingFunction` / 1.3 | `a+2b`, `a` on the quadrant | `ℓ(e₂) = 2 > 0`; `ℓ(e₂) = 0` rejected | sound |
| 2.4 index formula | ray, `ℓ = 3t`, c = 2, 3; zero cell | `2 = 2/gcd(2,3)`, `1 = 3/gcd(3,3)`; d = 0 gives `c/gcd(c,0) = 1` | sound |
| `Subdivision`, `IsRegular` / 2.1 | orthant ∪ `⟨e₁,e₂,−e₃⟩`, star of orthant only | fans on the common face differ, `compatible` fails | sound |
| 2.3 Check | `(a,b,c) ↦ (a,b+c)`, star at (1,1) | `{a ≥ b+c} = ⟨e₁,e₁+e₂,e₁+e₃⟩`; other cone has 4 rays | sound |
| 3.1, 3.2 | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(−1,4)⟩`; x = (0,2), (2,2) | mult 2, 4; box points `(1,1)`; `(0,1),(0,2),(0,3)`; index `|0·4−2·(−1)| = 2 = ½·4` but mult of `⟨(0,1),(−1,4)⟩` is 1; `|2·2−2·1| = 2 = 1·2` | sound; "at most, equality for primitive x" is needed and stated |
| `starCones`, `IsStarSubdivisionAt` / 3.3 | fan of `ℝ` at 1; unit-square cone at `(0,0,1)` | three cones unchanged (`ℝ_{≤0}` lies in no cone containing 1); two simplicial cones | sound |
| `IsProjective` / 4.1–4.2 | ψ = 0 and ψ = −min on the star of the quadrant at (1,1); identity subdivision | ψ = 0: additive on `e₁,e₂`, no common cone, rejected; `ψ(e₁+e₂) = −1 ≠ 0`; identity: ψ = 0 accepted | additive form equivalent to strictness (argument checked) |
| 4.3 star function | quadrant at (1,1); composite with star at (1,2), ε = ½, 1, 2 | `min(a,b)`; pieces `−b, (ε−1)a−εb, −(1+ε)a`; ε = 1 merges two pieces; ε = 2 at (2,1): `−1 < 0`, not convex | sound |
| 5.1, 5.2 | orthant, wrong order; `⟨(1,0),(1,2)⟩`; two zero cells | `(1,1,1) = −e₁+(e₁+e₂)+(e₁+e₃)` not in `⟨e₁,e₁+e₂,e₁+e₃⟩`; `(1,1) ↦ ½e_σ`; both zero cells ↦ 0 | sound |
| 6.1, 6.3 | `r, r' → Q` onto one ray; quadrant with swap; quadrant with rays glued | Proposition 2.6.2 (2) fails for the first without the fourth clause; B gives one cone; B gives two quadrants on both rays | sound |
| `rationalPolyhedron`, `minimizingCone`, `minPairing`, `exists_normalFan` / 7.1–7.2 | `[0,1]`; triangle; `[0,1]×{0}`; `{u₂ ≥ 0}`; κ empty; V = 0; `(x²,y)` | cones `ℝ_{≥0}, ℝ_{≤0}, {0}`; rays `(1,0),(0,1),(−1,−1)`; excluded by `affineSpan = ⊤`; cones `{0}, ℝ_{≥0}(0,1)`, support = dual of recession cone; P = whole dual, fan `{0}`; `h(1,2) = min(2,2) = 2`; iff tested both ways through a common minimiser | true as typed; `PointedCone.dual LinearMap.id` unfolds to `{x : ∀ u′ ∈ P, 0 ≤ (u′−u)(x)}` |
| 7.3, 7.4 | `P²`, ψ = (0,0,−1); ψ = 0; triangle plus ray (1,1) | triangle `u₁,u₂ ≥ 0, u₁+u₂ ≤ 1`; `P_ψ = {0}`; `h_P(1,1) = 0`, redundant | sound |
| `exists_regular_projective_subdivision` / 8.1–8.2 | `⟨(1,0),(1,3)⟩`; empty complex; zero cell; regular cell | `⟨(1,1),(1,3)⟩` has det 2, then split at (1,2); k = 0 works for the last three | true as typed |
| 9.1–9.3 | `[0,2],[1,3],[1,2]`; `[0,1]`, c = 2; triangle `(0,0),(1,0),(1,2)`, c = 2 | path of three edges; slice `{(t,2)}`; det 16, `16/2 = 8 = 2²·2` | sound |
| `IsHeightBasisCone` | zero cone; ray with `ℓ(v) = 1`; quadrant, `a+2b`, c = 1, 2 | k = 0, both sides `{0}`; `v = c·prim`, both sides `cℤ·prim`; c = 1 fails (`ℓ(e₂) = 2`), c = 2: `(2,0),(0,1)` generate `2ℤ×ℤ` | sound |
| `exists_projective_unimodular_dilation` / 11.1 | Reeve, c = 1; several zero cells; barycentre heights | fails for c = 1 as claimed; lcm of constants; primitive generator on the ray of `b(τ)` for `N^(c₀)` has height `c₀` since `h ∣ n ∣ c₀` | consistent with 9.3 (`N^(c) ∩ span = ker ℓ ⊕ ℤv₀`) |
| `exists_projective_semistable_subdivision` / 11.2 | quadrant `a+2b`; two rays with ℓ = 1, 2; no rays | c = 2, Σ′ = Σ; every even c; empty lcm = 1 | true as typed; equivalent to Karu Def. 1.4 for a one-dimensional base |

## Verified sound

- Declarations read: 20 of 20 (16 definitions and structures, one proved theorem, three `sorry`
  headline theorems plus `exists_normalFan`); each elaborated type in the worker's signature
  listing was compared with its README statement, none lost a binder, none differs in generality.
  I did not elaborate the file myself. Every Lean name occurs in the README; no `lemma`, no
  `set_option`, no sorry'd data, no padding (every definition is used by a headline; the one proved
  theorem is needed by `stdExtend`). The four headline theorems of the summary are all stated.
- Targets read: all of Layers 0–11 (38 numbered sections), every Check recomputed where it has
  numbers (about 70 Checks; the table gives the values).
- Library names: 36 Tau Ceti and 14 Mathlib declarations opened at the pins, all present with the
  described content (`IsFaceOf`, `IsSimplicial`, `Fan`, `Fan.IsSubdivision`, `IsRegularCone`,
  `coneSublattice`, `IsPrimitiveGenerator`, `IsConvexPolyhedron`, `starSubdivisionAlong` quoted).
  `PointedCone.fg_iff_dualFG` is ScatteringDiagrams' declaration, cited under that roadmap. The
  pins contain no cone complexes, normal fans, multiplicities of cones or projective subdivisions.
- Sibling citations checked at main or the open head: ScatteringDiagrams §1.1;
  ConvexAnalysisAndDuality Conventions and §2.1 (sign of `normalCone` recomputed);
  TopologicalCombinatorics §1.1; UnimodularTriangulationsAndKnudsenMumfordWaterman Conventions,
  §§3.1, 3.2, 4.1–4.4 and its "not treated" list (open pull request adding a new roadmap; the
  transport of box points in 9.3 recomputed against `IsNondegenerateBoxPoint`: coefficients
  `m₀+1−h, m₁, …`, sum 1, none integral); HeightsRationalPointsAndObstructions §3.15;
  ShimuraCompactifications §§0.13–0.15 (values 1, 1, 3); WeilConjectures §§6.3–6.4;
  MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy gaps;
  LogCalabiYauPairs §§3.1, 3.3. 16 citations, all resolve. Ownership by object searched on main
  and at the open heads ("cone complex", "normal fan", "star subdivision", "lattice polytopal
  complex"): no second owner.
- Dependency check: `depcheck: 46 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Locators verified in the texts: 61 (CCUW §2.1, Def. 2.1, Rem. 2.2, Def. 2.5; ACP Rem. 2.2.1,
  Prop. 2.2.2, §§2.5–2.6, Prop. 2.6.2; Abramovich–Rojas §0.2, Rem. 0.7–0.9, Thm 0.6 and its
  reduction, Thm 0.10, Cor. 0.11, Lemma 2.1, Cor. 2.2; Abramovich–Karu §1.3, Lemma 4.3, Prop. 4.4,
  Defs 8.1–8.3, Conj. 8.4; Karu §1.1, Def. 1.4, Conj. 1.5, §2.1 with printed pages 112–115;
  Abramovich–Temkin §3.2 (1), (2), (6), §3.3, Lemmas 3.3.1, 3.4.1, 3.4.2, 3.5.1; AMR Def. 2.1,
  Lemma 8.7; ALT §3, Thm 2.7, Thm 3.3 Step 1, Rem. 3.4, Thm 3.5; HPPS §2.1.1, Lemma 2.1, Thm 4.1,
  4.5, 4.8, Def. 4.9, Lemma 4.10, Thm 4.11, Cor. 4.12, Lemmas 4.15, 4.16, Cor. 4.18, Thm 4.19,
  Lemmas 4.21, 4.24, 4.25, §1.5.3; Danilov §§5.8, 6.3, 6.4, 6.7, 6.9, 6.9.2, 8.1–8.3 with printed
  pages 115–124; Abramovich–Quek §2.1.1; Liu Thm 1.2). The package is only its folder.

Source independence: 11 passages compared with 9 sources, none shared (longest run in common five words, a forced phrase); largest share hpps2021, 17 of about 129 locators; contents compared with hpps2021: independent (10.1–10.3 and 11.1 follow its §§4.2–4.4 only in the order the Needs lines of 10.2, 10.3 and 11.1 force; the other layers have no counterpart there).

Research link: Layer 11 is the Knudsen–Mumford–Waterman step of semistable reduction (Kempf–Knudsen–Mumford–Saint-Donat 1973; Abramovich–Karu 2000; Karu 2000; Adiprasito–Liu–Temkin 2019, Step 1 of Theorem 3.3); Layers 1 and 6 are the cone complexes of Abramovich–Caporaso–Payne 2015 and Cavalieri–Chan–Ulirsch–Wise 2020. Rests on the README and the sources read.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, Fulton §3.4 and Cox–Little–Schenck §11.1 are cited by
  locator only (uncertified); the page numbers of the first were checked only as other sources
  quote them (Abramovich–Rojas, Abramovich–Karu), and the sentence of 11.1 that its Theorem 4.1
  assumes two cells meet in one face was not checked.
- Layers 10 and 11.1 state the index reduction of Haase–Paffenholz–Piechnik–Santos for complexes
  with cellwise lattices; the open sources prove it for one polytope. I checked the one place
  where the extension needs an argument (two carriers in a common simplex, 10.3: with the
  intersection property both lie in one polytope cell, where the source's proof applies) and found
  it sound, but the full proof is the roadmap's work, not a citation.
- The published numbering of Abramovich–Temkin was not compared; the manifest records that it was.

## Questions for the author

- none

## Source issues

- **Gap** in acp2015 at §2.6, definition of a reduced diagram before Proposition 2.6.2, printed p. 775: the source says a diagram is reduced when faces are present, isomorphisms are self-maps and composites are included; it should also require two arrows with one image face to have one source and differ by a self-map; affects a stated result.
- **Gap** in abramovich-temkin2019 at §3.3: the source says cone complexes are the generalized cone complexes in which a face map between two cones is unique; it should say this for reduced diagrams only; affects nothing.
- **Error** in abramovich-rojas1998 at Remark 0.7: the source says a finite family of integral polyhedra closed under faces and intersections is a polyhedral complex; it should require any two members to meet in a common face of each (`[0,2]`, `[1,3]`, `[1,2]` fail); affects nothing.
- **Error** in danilov1978 at §5.8, printed p. 115: the source says the cones generated by `Δ − m` in the space of the polyhedron form the complete fan of Δ; it should take their dual cones in the dual space; affects nothing.
- **Gap** in danilov1978 at §8.2, printed p. 124: the source says the cone obtained by replacing a generator by a box point x has multiplicity `a_i · mult(σ)`; it should say the index of the subgroup is that, the multiplicity being smaller when x is not primitive; affects nothing.

## For the human reviewers

- **Licence.** UnimodularTriangulationsAndKnudsenMumfordWaterman (its scope section) reports a Lean proof of the theorem for cone complexes in "the Resolution Lean project" (`Desingularization/SemistableReduction/…/KnudsenMumfordWaterman.lean`). I could not read it, so `Suggested.lean` was not compared with it.
- **Scope.** Two sources are unpublished preprints as the README lists them: Abramovich–Rojas (1998) and Adiprasito–Liu–Temkin (2019); neither carries a headline alone (the headlines also rest on Kempf–Knudsen–Mumford–Saint-Donat, Karu and Haase–Paffenholz–Piechnik–Santos).
- **Not tested.** Kempf–Knudsen–Mumford–Saint-Donat (11 locators) was not read; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98e29689f1504ff184a9a23be2c35cf2f8b9e34d", "job": "RT-ConeComplexesAndSubdivisions~1a", "model": "fable", "worker": "chris-x29"} -->
