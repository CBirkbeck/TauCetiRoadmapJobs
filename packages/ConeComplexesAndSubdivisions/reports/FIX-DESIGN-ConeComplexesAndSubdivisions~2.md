# FIX-DESIGN-ConeComplexesAndSubdivisions~2

Repair round on the design of ConeComplexesAndSubdivisions against the review
REV-DESIGN-ConeComplexesAndSubdivisions (head 8c350c5). Files edited:
`packages/ConeComplexesAndSubdivisions/design/README.md`, `design/plan.json`, `sources.toml`.
A design has no `Suggested.lean`, so there was no elaboration and no `#check` step.

## F01 (P1) — applied

I checked the claim against acp2015 at its source text. The definition of "reduced" in
Abramovich–Caporaso–Payne §2.6 (acp2015 lines 571–573) has three clauses. The construction just
before it (lines 562–567) composes arrows with their inverses. The reviewer's instances (A) and (B)
satisfy all three clauses. In (A), the relative interiors of `r` and `r'` both map onto the open
ray `e₁` of `|D| = Q`. In (B), `(t,0) ∼ (0,t)` in Q, and by linearity this also identifies `(2,1)`
with `(1,2)`. So Proposition 2.6.2 (2) and the third bullet of 6.1 are false under that
definition.

Change: in 6.1, "reduced (three clauses)" → "reduced: three clauses + two arrows with the same image have the same source and `ν' = ν ∘ h`, h a self-arrow (equivalently `ν'⁻¹ ∘ ν` is an arrow when `ν(σ_j) ⊆ ν'(σ_{j'})`); ACP's construction has it, their definition omits it". (A) and (B) are added as Checks. plan.json 6.1 gets the new statement, a locator and two tests. The acp2015 and abramovich-temkin2019 `version_note`s record the correction.

Proof of the equivalence. Assume clauses (i)–(iii) and the new clause (iv). Take the face
`ν'⁻¹(ν(σ_j))`; by (i) it is the image of an arrow μ. By (iii), `ν'∘μ` is an arrow. Since `ν'∘μ`
and ν have the same image, (iv) gives `ν'⁻¹ν = μ∘h'`. The self-arrows `H_j` form a finite monoid
of bijections, hence a group, so the inverses needed exist. For the converse, equal images make
`ν'⁻¹ν` an isomorphism arrow, so (ii) gives `j = j'`.

With (iv) the normal form `(j, ν⁻¹(y)) mod H_j` is invariant under `x ∼ μ(x)`, which proves the
decomposition `|D| = ⊔ σ_j°/H_j`. With at most one arrow between two cones, (iv) is exactly the
axiom of 1.1. ACP's D″ satisfies (iv), because `ν'⁻¹ν` is a composite with an inverse, so the
first bullet still holds. The existing 6.1 Checks (swap, glued rays) still hold: for the swap,
`H_Q = {id, swap}`, and the arrows onto `e₁` and onto `e₂` have different images. 6.3 is
unaffected.

## F02 (P2) — applied

I checked the claim by computing. `P = {u₂ ≥ ½}` has no vertices. Its faces are P and the line
`u₂ = ½`, with `σ_P = {0}` and `σ_line = ℝ_{≥0}(0,1)`. Then `h_P(0,1) = ½ ∉ ℤ` on the lattice
`ℤ(0,1)` of that cone.

Change: in 7.2, "integral when the vertices of P are lattice points" → "integral when every minimal face contains a lattice point (for a polyhedron with vertices: when its vertices are lattice points)". The instance is added as a Check, and plan.json 7.2 gets the new statement and the test `minSupport_no_vertices`.

Proof. Every nonempty face F contains a minimal face. On `σ_F`, `h_P = ⟨u,·⟩` for any u in F,
in particular for a lattice point u, and such a u is integral on `N`.

Pattern search: 7.3, 8.3 and the consumer lines concern lattice polytopes, which are bounded with
lattice vertices, and are correct. The dual-monoid instance of 7.2, whose minimal faces contain
`m_i`, is covered by the new condition.

## F03 (P2) — applied differently

The claim is right. Tau Ceti's `TauCeti.Toric.Fan i` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`,
line 97) asks each cone to satisfy `IsToricCone i`, and `IsLatticeRational i σ` is "hull of
finitely many `i n`" (`TauCeti/Geometry/Toric/Algebraic/Cone/Basic.lean`, line 72). So a fan depends on the lattice, and the
transport has to be stated.

I did not put the reviewer's single 2.4 bullet in Layer 2 as written. It would cite star
subdivisions (3.3), `L(Σ)` and projectivity (4.1–4.2) from Layer 2, which is an upward reference
in the layer order. I split it instead:

- **2.4, new bullet.** Subdivisions of Σ and of an altered complex correspond with the same cones,
  because a positive multiple of every point of `N_a` lies in `N'_a` and the real extensions are
  the same. The correspondence preserves refinement and simplicial subdivisions, not primitive
  generators or regularity.
- **2.4, new Check.** On the quadrant with `ℓ = a + b`, `N^(2) = {a + b even}`: the primitive
  generators `(2,0)`, `(0,2)` span a subgroup of index 2 that misses `(1,1)`, so the quadrant is
  not regular for `N^(2)`. The reviewer's `ℓ = a + 2b` example only changes the generators; it is
  kept in the same Check.
- **4.3, new bullet.** Projectivity over Σ and over the altered complex agree, since `L(Σ)`, its
  rational elements and convexity do not depend on the lattice. Integral functions for `N` are
  integral for `N'`, not conversely. Star subdivisions at x and at its multiples in `N'` agree.
  *Needs* adds 2.4.
- **9.3, new bullet "Dilating subdivisions".** cS of cX has primitive generators c times those of
  S, and a k-simplex of index i gets index `c^k·i`. Check: the triangle `(0,0),(1,0),(1,2)` with
  `c = 2` gives determinant 16 and multiplicity 8. *Needs* adds 2.4, 4.3 and 9.2.
- **11.1 route.** Now cites 2.4 and 4.3; *Needs* adds 2.4.
- **11.2 route.** Now says that the triangulation of `c_1 X` is a subdivision of Σ (2.4),
  projective over Σ (4.3); *Needs* adds 4.3.
- **10.1.** The projectivity clause cites 9.3.

plan.json mirrors all of this: the 2.4 and 4.3 statements, api entries and tests; the 9.3
statement, prerequisites and test; and the prerequisites of 11.1 and 11.2.

## Small corrections and format notes

All applied, none disputed:

- **C01.** 2.3 now names the cones `φ_ca(σ_c ∩ f_c⁻¹(C))` for `c ≤ a`, and adds the
  quadrant → half-line Check (plan test `induced_needs_faces`).
- **C02.** The 5.2 citation now says Lemma 8.7 is for simplicial complexes and that the same map
  works in general (plan locator and amr1999 `version_note`). I checked amr1999 line 1660.
- **C03.** I confirmed that ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction
  and a Part II of UnimodularTriangulationsAndKnudsenMumfordWaterman are nowhere: not on main, not
  in the open pull requests (`roadmaps grep`), not on the board. The scope bullet now says these
  subjects are outside this roadmap and stated by no roadmap. For flag triangulations and the
  effective bound it says that UnimodularTriangulationsAndKnudsenMumfordWaterman lists them as not
  treated (its Scope section, at the head of its open pull request).
- **C04.** The LogCalabiYauPairs bullet now cites §3.1 and §3.3 and says the comparison is not
  stated here and belongs with that roadmap.
- **C05.** 9.1 now reads "closed under faces, any two meet in a common face of each (possibly
  empty)", and the reviewer's `[0,2]`, `[1,3]`, `[1,2]` example is a Check and a plan test. I
  checked Remark 0.7 of abramovich-rojas1998 (line 136); its `version_note` records the
  correction.
- **N01.** The *Needs* of 9.1 now include 2.1 and 5.1, and those of 8.3 include 2.1 and 7.1. I
  repaired the same pattern elsewhere with a script comparing every *Needs* line with the plan
  prerequisites and every Dependencies line with the layers its *Needs* use:
  - 0.2 *Needs* adds 0.1 (the plan already had it);
  - Dependencies of Layer 4 add 0, of Layer 5 add 0 and 1, of Layer 6 add 0, of Layer 8 add 2,
    of Layer 9 add 5, of Layer 11 add 4.

  Plan prerequisites of 9.1 add 2.1, and of 8.3 add 7.1. A DFS on the `target:` edges finds no
  forward edge and no cycle.
- **N02.** 7.1 now says to give `Module.Dual ℝ V` any norm, since all norms are equivalent and
  nothing depends on the choice. I checked that ScatteringDiagrams §1.1 works in a
  finite-dimensional real normed space.

Reviewer's question (10.1): I answered it with one clause. The function is the interval weights
of the proof of Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (3) (hpps2021 lines 3071–3090),
written as functions of the coordinates and summed at once. By the last API bullet of 4.1, the
domains of linearity are those of Lemma 4.10. The plan locator says the same. Recomputed on the
tetrahedron with `c = 2`: for the order 0123 the planes `x₀+x₁=1` and `x₁+x₂=1` meet in the
diagonal from `v₀+v₂` to `v₁+v₃`; for the order 0213 the diagonal is from `v₀+v₁` to `v₂+v₃`. Both
agree with the 10.1 Check.

## Checks run

- **Dependency check.** Output:
  `candidate: ConeComplexesAndSubdivisions is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)`
  and `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`. No UPWARD or CYCLE line. No new supplier
  and no gaps.
- **`roadmaps resolve`.** No cross-roadmap citation and no Lean name is found nowhere.
  `PointedCone.fg_iff_dualFG` now resolves to ScatteringDiagrams' `Suggested.lean`.
- **Format.** plan.json parses. sources.toml parses as TOML. There are no machine paths, no
  `line N` and no LaTeX in the package files.
- **Elaboration.** Not applicable: a design has no Lean file.

## Adversarial pass on new and changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 6.1 reduced (iv) | (A); (B); swap; glued rays; zero diagram | (A): `r°`, `r'°` both ↦ `e₁°`; (B): `(t,0)∼(0,t)`, `(2,1)` and `(1,2)` distinct in `|D|` but equal under any linear map equal on `e₁`, `e₂`; swap: `H_Q = {id, swap}`, arrows onto `e₁` and `e₂` have different images; glued: `|D| = Q° ⊔ r° ⊔ {0}` | (A) and (B) are excluded; the existing Checks still hold |
| 6.1 (iv) ⇔ (iv′) | proof above | `H_j` is a finite monoid of bijections, hence a group | holds given (i)–(iii) |
| 7.2 integrality | `{u₂ ≥ ½}`; `{u₂ ≥ 0}`; whole space; `[0,1]`; `(x²,y)` | `½` (not integral); 0; 0; `min(0,x)`; `h(1,2) = 2` | the new condition separates the first from the rest |
| 2.4 transport | quadrant `a+b`, c = 2; quadrant `a+2b`, c = 2 | `[N^(2) : 2ℤ×2ℤ] = 4/2 = 2`, box points `0`, `(1,1)`; generators `(2,0)`, `(0,1)` regular | regularity not transported; the cones are the same |
| 4.3 alteration | `m = a/2` on `2ℤ×ℤ`; ray `x` vs `kx` | integral for `N'`, value `½` on `e₁ ∈ ℤ²`; `γ+ℝ_{≥0}x = γ+ℝ_{≥0}kx` | integrality one way only; star subdivisions agree |
| 9.3 dilation | `[0,1]`, c = 2; triangle `(0,0),(1,0),(1,2)`, c = 2; vertex (k = 0) | index 2 = `2¹·1`; det 16 / 2 = 8 = `2²·2`; `c⁰·1 = 1` | agrees with 10.1's Check (4 cells × 2) |
| 11.1 route heights | cell with n vertices, `n ∣ c_0`, `b(τ) = g·p`, `ℓ(p) = h = n/g` | `N^(c_0)` generator `(c_0/h)·p`, height `lcm(c_0,h) = c_0` | holds |
| 11.2 route | `c_1 X = (Σ, (N^(c_0))^(c_1)) = (Σ, N^(c))` | projective over `c_1 X` ⇒ over Σ (4.3) | holds |
| 2.3 induced fan | quadrant → half-line by `a+b` | cell a alone gives {Q, {0}}; ray cells give `e₁`, `e₂` | the faces come from `c < a` |
| 9.1 C05 | `[0,2]`, `[1,3]`, `[1,2]`, points | `[0,2] ∩ [1,3] = [1,2]`, a face of neither | excluded by "common face" |
| 10.1 function | tetrahedron, c = 2, orders 0123 / 0213 | diagonals `v₀+v₂–v₁+v₃` / `v₀+v₁–v₂+v₃` | agrees |

## For the maintainer

- No name that another roadmap cites changed, and no section was renumbered.
- 2.4, 4.3 and 9.3 each gained one bullet; 9.1, 8.3, 0.2, 4.3, 9.3, 11.1 and 11.2 gained *Needs*
  entries.
- The scope line no longer assigns ownership to roadmaps that do not exist (C03).
- Ownership against open pull requests was checked with `roadmaps grep`, `roadmaps show` and
  `roadmaps overlaps`: UnimodularTriangulationsAndKnudsenMumfordWaterman and LogCalabiYauPairs
  were read at their heads. No new construction was introduced that another roadmap owns.
- No source was fetched and none is requested; there is no `needs-references.toml`.
- No suspicious instructions were found in the review text.
