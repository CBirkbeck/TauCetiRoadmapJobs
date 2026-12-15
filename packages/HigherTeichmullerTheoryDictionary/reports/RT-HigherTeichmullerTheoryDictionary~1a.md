<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7721744345 -->
Red team round 1 pass a (claude) of 3bae067

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources, none shared (formulas and standard names apart); largest share GGKW17, 27 of about 140 locators; contents compared with GGKW17: independent (its §2.1.3, §2.2, §2.3, §2.5 feed 3.3, 3.1, 3.2 and Layer 4 in another order, and Layers 1–2 and 5–9 have no counterpart there).

**Research link:** Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), Tso26 and LWW26 state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the README's consumers list and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The conjugation invariance of the Anosov locus in 4.4 is asserted for every `G` of the Conventions, but 4.1 supplies it only for the class of GGKW17

   A reader of 4.4 is told that `Anosov_Θ(Γ, G)` is invariant under conjugation by `G` "(4.1)", with
   `G` "as in Conventions" (first API item of 4.4, line 828; the setting is line 820). The
   Conventions admit every Lie group with a `CartanInvolution` datum and `IwasawaData` with
   `G = M·G⁰`, including nonlinear groups such as the metaplectic group (RealSemisimpleLieGroups,
   Conventions, "Groups considered"). But the conjugation item of 4.1 (lines 673–675) gives the
   invariance of the Cartan-projection form only "for `G` in the class of GGKW17 (3.2)", by
   GGKW17, Fact 2.18, and 3.2 (lines 542–544) records the inequality
   `‖μ(g₁g₂) − μ(g₁)‖ ≤ ‖μ(g₂)‖` as cited for that class only: a finite union of components of the
   real points of an algebraic group with `Ad(G) ⊆ Aut(𝔤)⁰` (GGKW17, §2.2, p. 14; GGKW17 line
   640–643). No target, supplier section or pinned declaration gives the inequality for the wider
   class, so the item is unsupported at its stated generality (the automorphism half is fine: 4.1
   proves it for all three notions).

   Smallest repair: in the first API item of 4.4 write "invariant under precomposition with
   automorphisms of `Γ`, and, for `G` in the class of GGKW17 (3.2), under conjugation by `G`
   (4.1)". Alternatively make the inequality of 3.2 a target for `G` as in Conventions (it follows
   from the triangle inequality for the vector-valued distance of RealSemisimpleLieGroups §5.5,
   which that section does not state) and cite it in 4.1 and 4.4.

2. **F02** (P2) The closed-hemisphere Check of 1.2 is false in dimension one, which the section allows

   The fourth Check of 1.2 (lines 258–259) says that the closed hemisphere `{[v]₊ : f(v) ≥ 0}` is
   convex in `S(V)` but not properly convex, "because it contains `[v]₊` and `[−v]₊` for
   `v ∈ ker f ∖ {0}`". Section 1.1 fixes `dim V = n ≥ 1` (line 152), and for `n = 1` there is no
   such `v`: `ker f = 0`, the closed hemisphere is the single ray on which `f > 0`, its closure
   contains no antipodal pair, and it is properly convex by the definition of line 218–219. The
   neighbouring Check on affine charts (line 252) carries the restriction "for `dim V ≥ 2`"; this
   one lost it. Repair: begin the Check "For `dim V ≥ 2`, the closed hemisphere …" (the last
   sentence, that its image under `π` is all of `ℙ(V)`, holds in every dimension).

Two findings (both P2), two small corrections, one format note. The Lean file, the supplier
addition, the supplier citations and the source locators I opened are otherwise sound.

## C01 — The page given for LWW26 in the consumers list is a position in the file, not the printed page

In "Downstream consumers" (line 1519) the locator is "LWW26, §1, p. 9". The passage on Borel
Anosov subgroups (LWW26 line 229) stands on the page whose running head prints the number 5
(LWW26 line 178); 9 is the count of pages of the PDF, which has unnumbered front pages. A reader
holding the arXiv version finds nothing on its page 9. Write "LWW26, §1, p. 5" (or the section
alone). The other page locators I compared against running heads (DGK24, GGKW17, GW12, BPS19,
KLP17, GGM09, BCGGO24, BV25, Kha26, Tso26, SS26, GWZ20, S16, Lan14, Yu23) are printed numbers.

## C02 — "Layer 4 with `Θ = Π`" is said of three consumer papers, and only one of them is about Borel Anosov groups

The same bullet (lines 1519–1521) says that LWW26, KLM24 and LR24 "use Layer 4 with `Θ = Π`".
LWW26 does speak of Borel Anosov subgroups (LWW26 lines 146, 229). LR24 only records that its
groups admit Anosov representations, with a reference (LR24 line 111), and KLM24 proves an
Anosov property for a flag manifold `F` attached to its data (KLM24 lines 80–82), not for the
full flag manifold in general. Keep "with `Θ = Π`" for LWW26 and say "use Layer 4" for the other
two.

## N01 — Two instances are cited by generated names

`Matrix.ProjGenLinGroup.instIsTopologicalGroup_tauCeti` and
`Matrix.ProjGenLinGroup.instT3SpaceOfT2Space_tauCeti` (1.1, lines 181–182, repeated in the
*Needs* line and in the supplier contracts) are the names Lean generates for two anonymous
instances of Tau Ceti's `Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`; a
search of the library for either string finds nothing, and a generated name changes when the
instance's statement does. Would read more safely as "the `IsTopologicalGroup` and `T3Space`
instances on `Matrix.ProjGenLinGroup` of that file".

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | CoarseGeometryOfGroupsDictionary §§3.2, 4.1, 4.3 and its Conventions | yes, in the sibling board package (not on main, no open pull request) | yes | hyperbolic group = finite `S` with Gromov hyperbolic `d_S`; `∂_S G`; bordification; word length as a function |
| Conventions | RealSemisimpleLieGroups Conventions, §3.3, §4.4 | yes | yes | `𝔮_∅` minimal, `Q_Π = G`, so `P_Θ = Q_{Π∖Θ}`; `P_s = dynamicalParabolic (−s)`; `G = M·G⁰` is §3.3's hypothesis |
| Conventions | SchemeAndStackFoundations §§1.1a, 1.15, 1.16, Layer 3, §3.3 | yes | yes | §1.15 torsors carry a left action; the README's right-action translation gives §1.16's diagonal quotient |
| Conventions | AutomorphicBundles §0.4 | yes | yes | `(t, v) ∼ (tg, ρ(g)⁻¹v)` is the README's `(e·p, m) ∼ (e, p·m)` |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`, finite-dimensional inner product space; the README supplies the inner product |
| 2.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes (board package) | yes | cocompact `= G·K = X`, distinct from quotient-cocompact |
| 3.1 | RealSemisimpleLieGroups §§3.3, 4.2–4.4 | yes | yes | big cell open dense; `Q_{Π'}`; `L = Q ∩ Θ(Q)`; `G/Q` compact |
| 3.1 | LieGroups Layer 9 (the roadmap `RepresentationTheory/LieGroups`) | yes | yes | `CartanInvolution` (§9.2), `IwasawaData` (§9.4) |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | quotients and homogeneous spaces |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, `G`-invariance, `d_𝔞(y, x) = −w₀ d_𝔞(x, y)`, norm `= d`; no triangle inequality (see R01) |
| 3.2 | LieGroups §9.5 (the roadmap `RepresentationTheory/LieGroups`) | yes | yes | `kakDecomposition`; `GL_n(ℝ)` Check is the singular value decomposition |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 | yes (board package) | yes | |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes (board package) | yes | `wordLength_le_iSup_mul_wordLength`, `P` finite |
| 4.2 | CoarseGeometryOfGroupsDictionary §§3.2, 4.3 | yes (board package) | yes | |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` for any topological group |
| 5.1 | CoarseGeometryOfGroupsDictionary §§2.1, 3.1, 3.2 | yes (board package) | yes | isometries act on `X̄` by homeomorphisms; extended product keeps `δ` |
| 5.2 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3 | yes (board package) | yes | §3.1 Check gives `log(1 + √2)`; §3.3 needs geodesic and `δ ≥ 0` |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | §6.3's cone is of complex matrices with `‖log(A^{−1/2}BA^{−1/2})‖_F`; real determinant-one matrices sit inside it |
| 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes (board package) | yes | quotient-cocompact |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | `𝐆` connected, `G^ℝ` open; `K = G^ℝ ∩ O(N)`, `G^ℝ = K exp(𝔭)` |
| 6.1 | LieGroups §§7.6–7.7 (the roadmap `RepresentationTheory/LieGroups`) | yes | yes | Zariski closure of a faithful unitary image realises `K_ℂ` |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes | yes | the `ℂˣ` negative control is among its Checks |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | stated for connected groups; used for `H⁰` |
| 7.1 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, Layer 3 | yes | yes | `IsTorsor`, `qcoh_fpqc_descent`, `pushforwardTorsor`, `picEquiv` |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.4 | yes | yes | `G` flat affine, fpqc torsor, `V` finite locally free |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.11 | the package's addition | yes | reviewed below |
| 7.2 | SchemeAndStackFoundations §3.3 | yes | yes | `vectorBundleDegree` |
| 9.1, 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes | coarse `=` categorical and bijective on geometric points; `IsUniform` |
| 0.11 (addition) | AutomorphicBundles §0.4; SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes | `contractedProduct_trivial` and `pushforwardTorsor` are in §1.16 |

The addition `additions/associated-coefficient-change-of-group.md`: the unit belongs to
AutomorphicBundles Layer 0, whose last unit is `### 0.10`, and `0.11` is free there (the two
`§0.11` in that README follow the name ShimuraCompactifications). It is stated for flat affine
`G`, `G′` over `S₀`, not for this roadmap's case. I checked its formulas: the inverse
`[[t, g′], v] ↦ [t, ρ′(g′)v]` respects both relations (`(t, g′) ∼ (tg, f(g)⁻¹g′)` gives
`ρ′(f(g))ρ′(f(g))⁻¹ρ′(g′)v`), `ι(tg) = ι(t)·f(g)` holds, the non-example computes
`[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]` correctly, and exactness descends because a short exact sequence
of finite locally free modules is locally split. Nothing in AutomorphicBundles, the other
roadmaps or the pinned libraries states it. It has a needs line, no record line, no source line
(its statement follows from the cited sections), and the supplier's `Suggested.lean` has no
signatures for §0.4, so none is due. No remark.

Dependency check, as run:

    depcheck: 27 roadmaps, 118 edges, 0 problem(s)

## The pass, statement by statement

`Suggested.lean` (20 declarations; all binders are explicit in each signature, no section
variables; I compared each elaborated type with its README statement and found no difference).

| declaration | section | instances tried and values | result |
| --- | --- | --- | --- |
| `IsProjConvex`, `IsProperlyConvex`, `coneProjectivization` | 1.2 | punctured disc: closure convex, set not, so not properly convex; `V = 0`: no `f ≠ 0`, `∅` not convex | as README |
| `isProperlyConvex_iff_exists_convexCone` | 1.2 | `Ω = ∅`: `C = ∅`, both sides true given `Nontrivial V`; `dim V = 1`: `Ω` = the point, `C` = open half-line; `C = {0}`: `ℙ(C) = ∅`; half-plane cone of `ℝ³`: closure contains `±e₂`, both sides false; `V = 0` excluded by `Nontrivial` (it would make the right side true and the left false) | true |
| `IsSupportingHyperplane`, `face`, `IsExtremalPoint`, `IsStrictlyConvex` | 2.2–2.3 | `Δ` at a vertex: forms `ax₁ + bx₂`, `a, b ≥ 0`, face the vertex; open edge point: only `x₂`, face the closed edge; stadium junction `(1, 1)`: one line `y = 1`, face the top side | as README |
| `isLeast_normalizedRep_image_face` | 2.3 | without `hint`: a segment in `ℙ(ℝ³)` has `frontier = closure`, every `φ` through `ξ` supports, face `= {ξ}`, but the least exposed face through an interior point of a segment is the segment: the hypothesis is needed and present; the whole image is exposed by `l = 0` and contains the face; a non-constant exposing `l` gives the supporting form `l − l(ξ̃)f` | true |
| `isExtremalPoint_iff_mem_exposedPoints` | 2.3 | stadium junction: face a segment, not an exposed point; ball: both hold | true |
| `isStrictlyConvex_iff_eq_of_segment_subset` | 2.3 | `dim V = 1`: frontier empty, both sides vacuously true; `Δ`: edge segment refutes both sides | true |
| `singularValueGap` | 3.2 | `k = 0`: `log(σ₁/σ₁) = 0`; `k = d`: `log(σ_d/0) = log 0 = 0`; `k > d`: `0/0`; `diag(3, 1/3)`, `k = 1`: `log 9` (`singularValues : ℕ →₀ ℝ`, index from `0`) | as README |
| `IsCartanExponents`, `exponentGap` | 3.2 | `diag(ϖ, ϖ⁻¹)`: `a = (−1, 1)`, `ν₁ = 2`; statement shape equals `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` | as README |
| `IsKAnosov`, `IsIntegralKAnosov` | 4.1 | `ℤ`, `diag(2, 1/2)`: `2|n| log 2`; `u_n`: `2 log|n| + o(1)`; `k` out of range: gap `0`, Anosov iff `Γ` finite | as README |
| `isKAnosov_iff_of_generators`, `isIntegralKAnosov_iff_of_generators` | 4.1 | `k` out of range: both sides say `Γ` finite; infinite family (all of `ℤ`): word length `≤ 1`, the statement would fail, and `Finite ι`, `Finite κ` are present | true |
| `isKAnosov_conj_iff` | 4.1 | gap moves by at most `2 log(‖h‖‖h⁻¹‖)`, absorbed in `C`, any family | true |
| `isIntegralKAnosov_conj_iff` | 4.1 | `ϖ = 1` instead of a uniformiser: exponents exist only for `ρ(γ) ∈ GL_d(R)`, a set conjugation changes, so `hϖ₀`, `hϖ` are needed and present | true |

README (all 24 targets read; the instances that are not already in the table above).

| statement | instances and values | result |
| --- | --- | --- |
| 1.2 chart independence, two lifts, hemispheres | both forms vanish at one point of the line; closed hemisphere at `n = 1` is one ray | R02 |
| 2.4 `Aut(K)` versus `Aut(π(K))` | `n` odd: `−g̃` has positive determinant but maps `K` to `−K`; injective by uniqueness up to positive scalar | sound |
| 2.4 discrete implies properly discontinuous | `c ∈ [0, 1]` since `‖g_n⁻¹‖ ≥ 1`; `g(p ± εw) = ±εg(w) ∈ C̄` salient | sound |
| 2.4 `Γ_λ` | translations `log λ·(2n₁ + n₂, n₁ + 2n₂)`, determinant `3` | sound |
| 3.1 indexing | `SL₃`: `P_{α₁} = Q_{α₂}` = stabiliser of `ℝe₁`; `ϑ(P)` = stabiliser of `span(e₂, e₃)`; agrees with RealSemisimpleLieGroups §4.4 Checks and GGKW17 (2.5) | sound |
| 3.2 Checks | `σ₁² + σ₂² = 2 + n²`, `σ₁σ₂ = 1`; `μ(diag(e², 1, e⁻²)) = diag(2, 0, −2)` as in the supplier's Check; realification doubles each value | sound |
| 3.3 flow space of `ℤ` | orbit space two points; `γ_n = n`, `t_n = n` on the `+` sheet tends to `+∞` | sound |
| 4.1 change of generators, conjugation, automorphisms | `(c/max(m, 1))|γ|_{S′} − C`; Cauchy–Binet gives superadditivity of least minor valuations | sound |
| 4.2, 4.3 contraction sign | `[1 : y] ↦ [1 : y/4]`; `‖e‖_{(s,+)} = 4^s|e|`, `4^{s+1}·¼ = 4^s`; on the `−` sheet `4^{−s}`, backward flow `(s + t, −)`; matches GW12, Definition 2.10 and GGKW17, Definition 2.30 | sound |
| 4.4 | `|tr| > 2`; conjugation clause | R01 |
| 5.1, 5.2 Checks | `(2ⁿi | 2ᵐi)_i = min(n, m) log 2`; `(2ⁿi | 2^{−m}i)_i = 0`; `g·i ↦ ggᵀ` verified entrywise; `(i, eˢi) ↦ (1, diag(eˢ, e^{−s}))`, distance `√2·s` | sound |
| 5.3, 5.4 | `diag(2ⁿ, 2ⁿ, 2^{−2n})[p : q : 1] → [p : q : 0]`; orbit of `[1 : 1 : 1]` has ratios `2^k ≠ 3`; dividing gives `Λ^orb = ∂Ω` (DGK24 after Corollary 4.10) | sound |
| 6.1 | `g·diag(1, −1)·g⁻¹ = [[1, −2], [0, −1]]`; `𝐆` connected in the supplier, so the compact Check holds | sound |
| 6.2, Conventions cocharacter sign | `λ(z)hλ(z)⁻¹ = [[a, z²b], [z⁻²c, d]]`; `e^{ts} = λ(e^{−t/c})` | sound |
| 7.2 | `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)` from reflection invariance; `GL_n`: `χ_λ = det` on the span, the other `λ` gives `−deg(W/F)`; `O(2)`: `λ(z)rλ(z)⁻¹ = λ(z²)r` | sound |
| 8.1 | vortices: `n·deg M ≤ nα` for `n > 0` only when `φ ≠ 0`; Abel summation; rescaled form `a·tr + b·tr` gives the same inequalities; real versus integral cocharacters: a linear function `≤ 0` on a relatively open set and `0` at one of its points vanishes on the span | sound |
| 8.1 dictionary | `deg(σ, λ) = −c·deg(E)(σ, χ_s)`, `⟨α, λ⟩ = −c⟨α, s⟩`, so `≤` here is GGM09's `≥`; `Z_V` is GGM09's `ker(ρ|𝔷_ℝ)` | sound |
| 9.1, 9.2 | non-split extension degenerates to `O ⊕ O`; `GL₁`: `Z_V` everything, constant `φ` | sound |

Headline theorems of the README and their place in `Suggested.lean`: the cone description
(stated), the three face statements (stated), independence of the generating set and conjugation
invariance over `ℝ`, `ℂ` and a discretely valued field (stated, four theorems), the comparison
with the Cartan-projection condition for `GL_d(ℝ)` (not statable, named in the module docstring
with the missing carrier), the agreement of integral and real tests and the `GL_n` slope
criterion (not statable, named with the missing carriers). No statable headline is absent, and
no declaration follows from the library in one step, restates a definition or mirrors a Check.

## Verified sound

- Declarations read: 20 of 20 (12 definitions with real bodies, 8 theorems), each against its
  README statement and the elaborated type; no `set_option`, no `lemma`, no sorry'd data, own
  namespace, no name shared with a sibling.
- Targets read: 24 of 24 (every line of the README), the Conventions, scope and contracts.
- Locators verified in the texts: about 105, in BV25 (11), DGK24 (16), GGKW17 (22), GW12 (12),
  BPS19 (9), KLP17 (2), Tso26 (3), Kha26 (2), Lab06 (1), GGM09 (12), BCGGO24 (9), Lan14 (2), and
  one each for SS26, GWZ20, S16, Yu23, LWW26, LR24, KLM24, GLW26; one wrong page (C01).
- Checks and worked examples recomputed: about 60 (every Check bullet with a computed value,
  and the witnesses of the Conventions); one false in a boundary case (R02).
- Supplier citations checked: 29 rows above, all found and stating what is used.
- Pinned declarations opened: every Tau Ceti name of the supplier contracts (file and
  namespace), and the Mathlib names whose content a statement relies on
  (`LinearMap.singularValues`, `Group.Generators`, `Group.Generators.wordLength`,
  `Group.Generators.normedGroup`, `Matrix.ProjGenLinGroup`, `UpperHalfPlane.cosh_dist`, the
  `ProperSpace` instance of `UpperHalfPlane`); the two names of N01 are generated (the instances
  exist in the cited file). The standard Mathlib convexity names were not opened one by one.
- Ownership: searched main, the open pull requests and the sibling board package by object
  (properly convex sets, Anosov representations, Cartan projection, convex cocompactness, twisted
  pairs, α-stability, S-equivalence, isotropy representation); no second owner. The README's
  eight "Comparisons, not suppliers" entries were opened and describe their sections correctly.
- Policy: only the package folder and the one addition change; no process words, pull-request
  numbers, machine paths or extraction line numbers in the README, the Lean file or the addition.

## Not verifiable

- CoarseGeometryOfGroupsDictionary is neither on main nor an open pull request of the roadmap
  repository; it is a board package, earlier in the merge order. I read its ten cited sections
  at the package's latest board commit (f4c24d3), whose review was not yet closed: the ids and
  statements may still move before either roadmap is ported.
- The two generated instance names of N01: no Lean run is allowed in this pass.
- KLP17's use for representations with kernel (4.1, 4.3) rests on results of a companion paper
  of the same authors that is not among the texts; I checked only that Theorem 1.1 and Remark
  1.2 say what the README attributes to them.
- Yu23 §3, S16 §6 and GWZ20 §7.1 were checked for the cited section and page, not for the claim
  that they "use §§7.1, 8.1 and 9.2".

## Source issues

- **Misprint** in BCGGO24 at Definition 6.1, p. 39: the source says a pair is stable when the strict degree inequality holds for every element of the subspace it names, zero included; it should be every nonzero element, since at zero both sides vanish; affects a stated result.
- **Gap** in Kha26 at §2.1, p. 7: the source says a quotient is convex cocompact when the closed unit neighbourhood of its convex core is compact; it should also require the hull of the limit set to be nonempty, or a parabolic cyclic group qualifies; affects nothing.

## For the human reviewers

- Scope: mainstream; the definitions are those of refereed papers (GW12, GGKW17, BPS19, BV25, BCGGO24). GGM09, the source of the stability definitions of Layers 7–8, is cited as an arXiv preprint only (README References).
- Licence: all 20 sources are recorded as open-repository (arXiv) copies in `packages/HigherTeichmullerTheoryDictionary/sources.toml`; nothing unsettled.
- Not tested: nothing; GGKW17, the source with the largest share of locators, was read with its table of contents.
- Ordering: ten sections of CoarseGeometryOfGroupsDictionary are cited, and that roadmap exists only as a board package still under review.

Source independence: 24 passages compared with 12 sources, none shared (formulas and standard names apart); largest share GGKW17, 27 of about 140 locators; contents compared with GGKW17: independent (its §2.1.3, §2.2, §2.3, §2.5 feed 3.3, 3.1, 3.2 and Layer 4 in another order, and Layers 1–2 and 5–9 have no counterpart there).

Research link: Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), Tso26 and LWW26 state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the README's consumers list and the sources read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3bae067806825ef29475280add7339352aeb27aa", "job": "RT-HigherTeichmullerTheoryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
