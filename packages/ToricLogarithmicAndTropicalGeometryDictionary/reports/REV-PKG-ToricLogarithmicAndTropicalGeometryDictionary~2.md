<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8065475335 -->
Review (claude) of 7483572

Verdict: needs_changes

**Source independence:** 19 passages compared with 12 sources, none shared beyond the hypothesis lists of N02; largest share mihatsch-delta-forms-lubin-tate, 40 of about 250 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

**Research link:** The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

**Scope:** mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest, not from publishers' pages; no source's author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The cells of an integral polyhedral complex must have a vertex, and 3.2 does not say so

   The first paragraph of 3.2 (line 485) takes the cells to be "integral convex polyhedra, possibly
   unbounded", and line 490 identifies the complex with a *PolyhedralGluing* of ScatteringDiagrams
   §1.5, which says "Allow unbounded cells and lineality". So a cell such as the line ℝ is admitted.
   The fourth Check of 3.2 (lines 540–542) then asserts "a cell τ has a vertex v", the head of Layer 4
   (lines 766–769) defines `V(τ)` by choosing "a vertex `v ∈ τ`", and 4.2 (line 830) says the charts
   `V(v)` cover `X₀`. On `P = {ℝ}`, `B = ℝ`, which is an integral tropical manifold in the first form
   of 3.2 (the fan structure along the cell is `ℝ → ℝ⁰`, with complete fan `{0}`), the cell has no
   vertex: the Check's sentence is false, `V(τ)` is undefined and no chart covers `X₀`. The claim of
   that Check and of the "With boundary" bullet, that the two forms agree for `∂B = ∅`, fails as well.
   Take `B = ℝ³` with the cells `ℝ × K`, K a cone of the fan of `ℙ¹ × ℙ¹`. Along the line `ℝ × 0` the
   map `(t, x, y) ↦ (x, y)` and its composite with the piecewise linear map that is the identity on
   `x ≥ 0` and `(x, y) ↦ (x, y − x)` on `x ≤ 0` are two fan structures, with fans those of `ℙ¹ × ℙ¹`
   and of the Hirzebruch surface `F₁` (rays `e₁, e₂, −e₁ + e₂, −e₂`: one pair of opposite rays against
   two), so they are not equivalent; both induce the fan of `ℙ¹` along the four half-planes. The form
   with data at the vertices sees no data at all and cannot tell them apart.

   The source has the hypothesis: GS-F, §1.1, requires every polyhedron to have at least one vertex and
   says that half-spaces are excluded (`gross-siebert-real-affine-complex` lines 289–291). The smallest
   change is in the first sentence of 3.2: "integral convex polyhedra, possibly unbounded, each with at
   least one vertex". Both instances are then excluded, every cell has a vertex, and the Check, the
   head of Layer 4 and 4.2 read as true. The filed text (board issue 41468, "Integral tropical
   manifold") says "cells integral polytopes, possibly unbounded"; the repair's row for that section
   reads `corrected: R01`.

2. **F02** (P2) An integral polyhedral complex need not be a PolyhedralGluing of ScatteringDiagrams §1.5

   3.2 says of every integral polyhedral complex "It is a *PolyhedralGluing* of ScatteringDiagrams §1.5
   whose cells are integral" (lines 490–491), and after the bullets that `(P, Δ)` "is an
   *IntegralAffinePolyhedralBase*" of that section, whose tangent lattice local system and holonomy it
   takes over (lines 520–523). ScatteringDiagrams §1.5 requires of a *PolyhedralGluing* that the closed
   cells have "pairwise intersections empty or a single common face". The condition of 3.2, from GS-F,
   is weaker: at most one morphism between two objects. The roadmap's own example separates them: the
   Check of 4.2 (lines 842–843) takes B a circle of `k ≥ 2` unit segments, and for `k = 2` the two
   segments meet in two vertices, so there is one morphism from each vertex to each edge (the complex
   is admitted, as the Check says) while the two edges meet in two faces (it is not a
   *PolyhedralGluing*). An implementer who builds 3.2–3.3 on the supplier's carrier, as the sentence
   invites, loses the cycle of two rational curves, and for that complex the local system Λ cited in
   3.3 has no owner.

   The smallest change is to make the identification conditional: "When any two cells meet in the
   empty set or in a single common face, it is a *PolyhedralGluing* of ScatteringDiagrams §1.5 whose
   cells are integral; the condition above is weaker, as the circle of two segments shows (4.2,
   Checks)", and "for such P" in the sentence on the *IntegralAffinePolyhedralBase*. On `k = 2` the
   repaired text claims nothing, and for `k ≥ 3` two edges meet in at most one vertex, as the supplier
   asks. If the local system is wanted for every complex of 3.2, it would have to be stated here on the
   charts of 3.2; that is the author's choice.

3. **F03** (P2) The first Check of 5.2 is false over a field that is not algebraically closed

   5.2 defines the Artin fan of an fs log scheme X log smooth "over a field k", any field, and its
   first Check (lines 1011–1013) says that `𝒜_ℕ` is the Artin fan "of `(X, D)` for X connected and D a
   nonempty connected smooth divisor, since in each case the two log strata (D and `X ∖ D`) are
   connected". Take `k = ℝ`, `X = 𝔸¹_ℝ` and `D = V(x² + 1) = Spec ℂ`: X and D are connected and D is a
   smooth divisor. The formation of `π₀(X/Log)` commutes with base change (Abramovich–Wise,
   Proposition 2.1.4, `abramovich-wise-birational-invariance` lines 276–283), so `𝒜_X ⊗ ℂ` is the Artin
   fan of `𝔸¹_ℂ` with the two points `±i`, which has two closed points, while `𝒜_ℕ ⊗ ℂ` has one. So
   `𝒜_X ≠ 𝒜_ℕ`. Equivalently, the fibre of `X → 𝒜_ℕ` over the geometric closed point is `𝔾_m` over
   `D ⊗ ℂ`, two components, against the connected fibres of the second bullet. The third Check of the
   same section already says "geometrically connected", and Abramovich–Wise work over an algebraically
   closed field of characteristic zero (their §1.7), where the Check is right.

   The smallest change: "of `(X, D)` for X geometrically connected and D a nonempty geometrically
   connected smooth divisor, since the two log strata are then geometrically connected". The instance
   above is excluded, and `(𝔸¹, 0)` and `(𝔸², xy = 0)` pass, their strata being geometrically
   connected.

**Summary.** The repairs of round 1 hold: both findings and the five small corrections are settled,
the Lean file elaborates with `sorry` as its only warning, and the dependency and section checks are
clean. Reviewing in full the sections that round 1 passed without computed rows, I found three
sentences that are false as written, all small to repair: 3.2 omits the requirement that every cell
has a vertex, which its own Check and all of Layer 4 use; 3.2 identifies its polyhedral complexes
with a supplier's carrier that excludes the two-segment circle of 4.2; and the first Check of 5.2
fails over a field that is not algebraically closed. There are no small corrections and three
format notes.

## N01 — One line of the module docstring runs past the margin

Line 30 of `Suggested.lean` ("has the simplicial toric scheme … Tau Ceti has diagonalizable") is 112
characters long after the repair of the Layer 1 entry; the file is otherwise wrapped at 100.

## N02 — Two definitions keep their source's order of clauses

The definition of a pre-stable marked log curve in 5.3 (lines 1030–1033) and of a fan structure in
3.2 (lines 494–497) follow GS13, Definition 1.3, and GS-F, Definition 1.1, clause by clause, with
runs of seven to nine shared words (`gross-siebert-log-gw` lines 230–234,
`gross-siebert-real-affine-complex` lines 337–348). They are lists of hypotheses, so I do not raise
them as copying; a reordering would remove the doubt.

## N03 — The letter k is the field of Layer 4 and a number of segments in 4.2

The second Check of 4.2 (line 842) writes "`k ≥ 2` unit segments … a cycle of k rational curves" in
a layer whose head fixes k as the field, three lines after "a scheme over k". Another letter would
do.

## Questions for the author

- 5.2 takes the definition of the Artin fan of X over any field k, while Abramovich–Wise assume k
  algebraically closed of characteristic zero. For `X = Spec ℂ` over ℝ with the trivial log
  structure, `π₀(X/Log)` is `Spec ℂ`. Is that an Artin fan in the sense of the first definition (a
  strict, representable, étale cover by Artin cones `[A_P/T_P]`, which are defined over ℤ or k)? I
  could not settle it from the text: it depends on whether an Artin cone may be taken over a finite
  separable extension. If not, 5.2 wants "k algebraically closed" or a word on this.

## Repairs of round 1

| Remark | State | Repaired passage |
|---|---|---|
| F01 | repaired | 1.1: "If Σ is nonempty, `T_N` is a dense open substack of `X_(Σ,β)`", with a route and the Check "The empty fan on `L = N = ℤ` … The dense torus needs Σ nonempty"; Summary: "a stacky fan with Σ nonempty"; docstring: "of a strict stacky fan with nonempty fan" |
| F02 | repaired, differently | 3.4: "When the cones are moreover rational polyhedral, each generated by the images of finitely many lattice points … a maximal cone σ spans the span of the support, and the additive map agreeing with the function on σ is unique on the lattice points whose images lie in that span", with a route and a Check with two instances. The repair is right that "closed" alone would not do (its instance `ℤ → ℝ²`, `1 ↦ e₁`, recomputed below) |
| C01 | repaired | 8.1: "Mihatsch mentions, without formal proof, an injective map … (Mihatsch, §1.3 and §4.2)"; 7.4 now derives the statement from Gubler–Künnemann, Proposition 2.18, and Mihatsch, Proposition 2.32, both read |
| C02 | repaired | contract: "The unit also states … 1.3 does not use it" |
| C03 | disputed, rightly | `TauCeti.Toric.integralAffineGroupoid` is declared in `TauCeti/Geometry/Manifold/IntegralAffine/Basic.lean`, with its maximal atlas used in `…/IntegralAffine/TangentLattice.lean`; the docstring was accurate and now names it |
| C04 | repaired | head of Layer 4: "K the cone of `Σ_v` of a cell containing τ", as in GS-F, Construction 1.17 |
| C05 | repaired | 8.3: "taken in the set of birational points of `X^an` (… Mustaţă–Nicaise (2.1.2)) with the topology induced from `X^an`" |
| N01 | repaired | the opening of 8.3 shares no run of more than five words with (4.2.1)–(4.2.3) |
| N02 | disputed, rightly | the id form of a section that only the package adds does not resolve before the unit stands in the supplier; the layer form stays on the *Needs* lines |
| N03 | repaired | the line of 2.1 is wrapped (but see N01 above) |

The repaired patterns were looked for elsewhere. Empty fan: 1.1 (subfans), 1.2, 2.1 (`B = 0`,
`X = ∅`, every module B-torsion, consistent), 3.1 (zero ring), 4.4 and the Lean statements (vacuous:
the hypothesis on `q` fails in the algebra `k`) are right. Non-closed cones and arbitrary lattice
maps: the statements of 3.1 and 4.4 at that generality were proved again by hand (rows below).

## Sources: the seeded sample

No locator is flagged by the author as unverified. Read at the locators, in the cached texts:

| Section | Read at | Result |
|---|---|---|
| 2.1 | Cox §1, diagram (1), Proposition 1.1, the definition of B (lines 59–66, 103–112, 152–158), Theorem 2.1; Berkesch–Erman–Smith Proposition 1.2 and the proof of Theorem 2.9 (lines 55, 486); Hanlon–Hicks–Lazarev Corollary C (lines 132–133) | agrees; "B-saturated" is `H⁰_B(M) = 0` in the proof of 2.9 |
| 3.1 | GS-F, the paragraph before Construction 1.17 (lines 741–750); Chan–Leung–Ma §2.3 (lines 640–653) | agrees |
| 3.2 | GS-F §1.1, Definitions 1.1 and 1.2, the discriminant (lines 282–298, 307–329, 337–404); Chan–Leung–Ma Definition 2.2; GS I Examples 1.18 and 1.53 | agrees, except the vertex requirement (R01) |
| 3.4 | GS I Definitions 1.43–1.48; Chan–Leung–Ma Definitions 2.5–2.7 (lines 457–478); GS I Example 1.53 (lines 1407–1418) | agrees |
| 4.1 | GS-F Construction 1.17, (1.4), Definitions 1.18 and 1.20, (1.6) (lines 755–837); Chan–Leung–Ma §2.3, Definitions 2.13 and 2.15, (2.6), Condition 2.16 (lines 656–735) | agrees; `D` is a quotient in both (the extraction prints the fraction flat) |
| 4.4 | GS-F line 749; Chan–Leung–Ma lines 816–825 | agrees |
| 5.3 | GS13 Theorem 1.1, Remark 1.2, Definitions 1.3 and 1.5, Remark 1.4 (lines 161–258) | agrees; `σ(ρ_q) = zw = t` in model (iii) |
| 5.5 | ACGS Definitions 2.22 and 2.24, (2.12)–(2.13), simplicity (lines 900–924, 977) | agrees |
| 6.3 | ACGS Definition 2.18 and the remark after it (lines 715–729) | agrees |
| 6.5 | GS13 Conventions, Definition 1.6, Proposition 1.24 (lines 134–143, 289–300, 947) | agrees; the hypotheses quoted are those of the Conventions |
| 8.2 | Mihatsch Corollary 4.9, Definition 4.10 (lines 3087–3120) | agrees |
| 6.1 | ACGS Definition 2.1, Definition 2.11, Examples 2.12, Definition 2.13 (lines 408–424, 589–622, 670) | agrees |
| 6.2 | ACGS Definitions 2.14 and 2.15 (lines 674–692) | agrees |
| 6.6 | ACGS §3, opening (lines 2271–2285), Definition 3.8, (3.3), Theorem 3.10 (lines 2539–2584) | agrees |
| 8.1 | Mihatsch (3.3)–(3.5), Definitions 3.4 and 3.8, Theorem 3.5, (3.8), Example 3.10, Corollary 3.11 (lines 2025–2136); §4.1, Theorem 4.5, §4.2 (lines 2690–2760, 2858–2863, 3030–3046) | agrees |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 dense torus (Summary 1), repaired | empty fan; zero cone; `R = ℤ/4`, chart `R[x]` | empty: `X = ∅`, excluded; zero cone: `X = T_N`; `x·f = 0 ⇒ f = 0` on the monomial basis, so x lies in no minimal prime and `D(x)` is dense | true | none |
| `exists_fanRing_projections` (Summary 2) | relation `z^p z^q = z^(p+q)`, p, q in τ, `p + q ∈ σ`; empty family; `R = 0` | `p + q ∈ σ ⊓ τ`, a face of τ, so `p, q ∈ σ` by `mem_of_smul_add_mem`; empty: ring 0, statement trivial; coefficients `a_p` vanish for p in each maximal cone, and every p of the support lies in one | true | none |
| Associativity of the fan ring at the Lean generality | p, q in σ, `p + q`, r in σ′; p, q in σ, `p + q`, r in no common cone | first: `p, q, r ∈ σ′`, both sides `z^(p+q+r)`; second: if q, r ∈ τ and p, `q + r` ∈ τ′ then `q, r ∈ τ′`, so `p + q, r ∈ τ′`, contradiction, both sides 0 | true | none |
| `exists_localModel_centralFibre` (Summary 2) | sum of two lattice points above the graph; `h > φ(m)`; empty family; `i` not injective, `i(p) = 0` | `φ(m + m′) = l_σ(m) + l_σ(m′) ≤ φ(m) + φ(m′)` for σ maximal containing `m + m′`, equality only if both lie in σ; `(m, h) = (m, h − 1) + (0, 1)`; empty: algebra k, no q; `z^p z^(−p) = 1`, basis unchanged | true | none |
| 3.4, uniqueness, repaired | `ℤ → ℝ²`, `1 ↦ e₁`, cones `⟨e₁+e₂, −e₁+e₂⟩`, `⟨e₁, e₁+e₂⟩`, `⟨−e₁, −e₁+e₂⟩`; fan of `ℙ¹`, `m = −3` | intersections the rays `e₁ ± e₂` and 0, faces; `(m, 0)` in the first cone iff `m = 0`, excluded as not generated by lattice images; `−3 = (−3 + 4·1) − 4·1`, both in `ℝ_(≥0)` | true | none |
| 2.1, torsion criterion | `ℙ¹ × ℙ¹`; `𝔾_m`; empty `Σ̂` | `(x_i y_j)` kills `S/(x₀, x₁)`, `y₀` injective on `k[y₀, y₁]`; `B = (1)` from the empty product; `B = 0`, `X = ∅`, all modules torsion | true | none |
| 2.1, smooth fan not spanning by a basis of N | `N = ℤ²`, rays `e₁`, `e₁ + 2e₂`, no 2-cone | `coker β^* = ℤ²/⟨(1,1), (0,2)⟩ = ℤ/2`, `μ₂` acts by `(−1, −1)` on `𝔸² ∖ 0`, freely; chart invariants `R[x/y, y^(±2)]`, smooth | true | none |
| 2.2 | Koszul complex on `ℙⁿ`; `S/B^k` | `H₀ = S/B` torsion; `x₀^j · x₀^k ≠ 0`, so `B^k` is not torsion | true | none |
| 3.2, two forms | `P = {ℝ}`; `ℝ ×` fan of `ℙ¹ × ℙ¹` | no vertex; fans `ℙ¹ × ℙ¹` and `F₁` along the line, same induced fans | false without vertices | R01 |
| 3.2, reflexive Check | triangle `conv(e₁, e₂, −e₁−e₂)`, `v = e₁` | images `ē₂`, `−ē₂`: fan of `ℙ¹`; `⟨n_σ, v⟩ = 1` gives `M = ker n_σ ⊕ ℤv`, integral | true | none |
| 3.2, supplier carrier | circle of 2 segments | one morphism from each vertex to each edge; the edges meet in 2 vertices | not a *PolyhedralGluing* | R02 |
| 3.3 and 3.5 | focus-focus; reversed loop; `v₊ ↔ v₋` | `(u, v) + κu(0, −1) = (u, v − u)` gives `κ = 1`; `T⁻¹` with `−ď_ρ` gives κ; `T⁻¹` with `−d_ω` gives κ | true | none |
| 3.7 | segment with `κ = 1, 2`; `dim τ = 0, n` | lattice length κ: elementary iff `κ = 1`; no edges of τ, resp. no codimension-one cell containing τ, so `p = 0` | true | none |
| 4.1 | unit squares, `μ = 2^a`, `m = (0, −1), (1, −1)`; exchange of σ, σ′ | quotients `1/1`, `2/2`; products 1, 4; `μ_σ′(−m′)/μ_σ(−m) = μ_σ(m)/μ_σ′(m′)` | true | none |
| 4.2 | simplex `conv(e_i, −Σe_i)` at `e₁`; circle, `k = 2` | images `e₂, …, e_n, −Σ_(i≥2) e_i`: fan of `ℙ^(n−1)`, `x₁ ⋯ x_n = 0`; two `ℙ¹` meeting in two points | true | N03 |
| 4.4, torus over `q ≠ 0` | `φ = max(0, m)` | `(0, 1)` interior; `k[x, y, q]/(xy − q)` at `q = c` is `k[x^(±1)]` | true | none |
| 5.2, Artin fan Check | `(𝔸¹_ℝ, V(x² + 1))`; node over the standard log point | two closed points after `⊗ ℂ` against one; kernel of `(s, t) ↦ st` with weights `(1, −1)` on `V(xy)` | first false | R03 |
| 5.3 | `ℙ¹` marked at 0; node, `Q = 0` | a section of `M_C` with image 1 at 0 would be a function with one simple zero; `ρ_q ≠ 0` impossible in 0 | true | none |
| 6.1 | `Q = 0`; `Q = ℕ`, `(1, −1)` | unit with `α = 0` impossible; base part maps to `0 ∈ k` | true | none |
| 7.1 and 7.2 | `F(x) = 2x` | `4φ(2x) d′x ∧ d″x`, integral `2∫φ`; image weight `2 μ_std` from `∫_([f(σ), f(μ)]) η = ∫ f^*η` | true | none |
| 7.3 (Summary 3) | α of degree a; half-line | `∫ α ∧ d′η = (−1)^(a+1) ∫ d′α ∧ η`, product of signs `+1`; `−∫₀^∞ g′ = g(0)` | true | none |
| 7.4, δ-preforms, repaired | Gubler–Künnemann 2.18, Mihatsch 2.32 | `d′β = d′_P β` polyhedral; (2) ⇒ (1) balanced | true | none |
| 8.1, tripod | `f = x(x − 1)` at `ζ_(0,r)`, `ζ_(1,r)`, `r < 1`; `ζ_(0,r)`, `r > 1` | `|f| = r`, r, `r²`: values `−log r`, `−log r`, `−2 log r` | true | none |
| 8.3 (Summary 4) | normalisation; `t^a ω` | order in `L^m(m(𝒳_red − 𝒳_k))` is `μ^MN − m N_E`, so `wt = wt^MN − m`; `μ_E + a N_E` | true | none |
| 8.4, Tate curve | `I_n`, Ω a generator | `wt_Ω = 0` on the cycle, 1 in the other normalisation | true | none |

## Duplication audit

Searched by object on main and at the heads of the open pull requests: stacky fans, toric stacks,
Artin fans, virtual resolutions, integral tropical manifolds, superforms and supercurrents, δ-forms,
fantastacks, toric Deligne–Mumford stacks, open gluing data, basic monoids and stable log maps have
no match; "slab function" matches only ScatteringDiagrams §§4.4 and 6.3, which 4.3 cites; the
Kontsevich–Soibelman skeleton is named by NormalizedLinksAndModelFunctions and by ToroidalEmbeddings
only as left to other roadmaps; the "matroid-fan ring" of MatroidHodgeTheory is a Chow ring, another
object. The five names of `Suggested.lean` occur nowhere else. At the pins: no declaration of a
superform, an algebraic stack, a coarse moduli space or a stacky fan; Tau Ceti's log structures are
prelog structures on rings (`TauCeti/RingTheory/DeltaRing/Log/`). No open pull request changes this
roadmap, drops an id it cites or adds a 2.5 to ConeComplexesAndSubdivisions; 2.5 is free there
(Layer 2 ends with 2.4, and the supplier writes "§2.5" only for a section of
Abramovich–Caporaso–Payne).

Overlap check: read ToroidalEmbeddings, ToroidalSemistableReduction, ConeComplexesAndSubdivisions (on main), NormalizedLinksAndModelFunctions and ToricWeakFactorization (open); nothing shared: cone complexes, lattice alterations and (with the unit) stacky fans are ConeComplexesAndSubdivisions', cone complexes of toroidal schemes ToroidalEmbeddings', models and their skeleta NormalizedLinksAndModelFunctions'; ToroidalEmbeddings leaves Artin fans, and NormalizedLinksAndModelFunctions weight functions and the Kontsevich–Soibelman skeleton, to other roadmaps, and this roadmap states them and cites each supplier.

## Supplier-order audit

Dependency check: `depcheck: 129 roadmaps, 626 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
Section check: MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions read at the heads
of the open pull requests that add them; `0 finding(s)`. No gap token and no "must provide" line in
the README or the unit. The unit `additions/stacky-fans.md` is unchanged since round 1, where its
facts and Checks were recomputed; its four Tau Ceti names were opened again
(`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`, `…/Fan/Power.lean`, `…/Lattice/Basic.lean`).

Citations of the sections the repair changed, and of 3.2 and 5.2:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit, for the end of that layer | yes | pairs `(Φ, β)`, strictness, morphisms |
| 1.1 | WeilConjectures §6.2 | main | yes | includes the empty fan, with empty scheme |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | main | yes | |
| 1.1 | SchemeAndStackFoundations §1.21 | main | yes | |
| 1.2 | AnalyticToricGeometryPartII §1.3 | main | yes | toric power morphisms `φ_q`, `q ≥ 1` |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit, for the end of that layer | yes | multiplication by ℓ as a morphism of stacky fans |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit, for the end of that layer | yes | non-strict stacky fans |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | main | yes | lattice alterations |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | main | yes | root stacks; coarse moduli spaces |
| 1.3 | WeightedBlowUps §0.3 | main | yes | quotients of affine schemes by diagonalizable groups, finite case |
| 1.3 | GroupSchemesOverABase §1.4 | main | yes | exactness of `D` |
| 1.3 | WeilConjectures §6.2 | main | yes | the scheme of a finite rational fan |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | main | yes | gradings and actions of `D(M)`; the quotient |
| 2.1 | SchemeAndStackFoundations §1.22 | main | yes | quasi-coherent modules on stacks |
| 2.1 | GroebnerGeometry §4.10 | main | yes | a comparison: graded sheafification on projective space |
| 2.1 | MinimalModelProgramDictionary §5.1 | open head | yes | a comparison, as in round 1 |
| 3.1 | ScatteringDiagrams §1.1 | main | yes | finite complexes of rational polyhedra |
| 3.1 | ToroidalEmbeddings §1.1 | main | yes | the monoid ring of a toric monoid |
| 3.2 | ScatteringDiagrams §§1.1, 1.5 and 1.6 | main | no for §1.5 | R01, R02: lineality allowed there, two faces in common excluded there |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | main | yes | |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | main | yes, under R02 | integral-affine bases; the focus-focus example `T(u, v) = (u, v − u)` |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | main | yes | absolute convexity against convexity over the complex |
| 3.4 | ScatteringDiagrams §1.5 | main | yes, under R02 | |
| 3.7 | ScatteringDiagrams §1.5 | main | yes, under R02 | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | log structures and charts |
| 4.3 | ScatteringDiagrams §4.4 | main | yes | weight-zero function walls and face algebras |
| 4.4 | ToroidalEmbeddings §1.1 | main | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1, §CR.5:log-algebra.4 | main | yes | charts; divisorial log structures |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1, §CR.5:log-algebra.2 | main | yes | log structures; morphisms, strictness |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | main | yes | stacks in groupoids; algebraic stacks |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | main | yes | |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | main | yes | |
| 5.3 | CrystallineCohomology §CR.5:log-algebra.1, §CR.5:log-algebra.2, §CR.5:log-algebra.3 | main | yes | log smoothness in §CR.5:log-algebra.3 |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | main | yes | generalized cone complexes |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | main | yes | the cone complex of a toroidal scheme; of a log regular pair |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | main | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | main | yes | metric graphs with loops and vertex genus |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | main | yes | Kato fans |
| 6.6 | SchemeAndStackFoundations §1.18 | main | yes | 2-fibre products of stacks |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | main | yes | weights and balancing |
| 7.2 | ScatteringDiagrams §1.1 | main | yes | rational polyhedra |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | main | yes | weights and balancing |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | main | yes | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | main | yes | torus tropicalization |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | open head | yes | |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | main | yes | |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | open head | yes | as in round 1 |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | open head | yes | |

The rows of 1.1, 3.2, 3.4, 5.2, 7.4, 8.1 and 8.3 were read in full this round. The other sections are
unchanged since round 1, which read what each cited section states; this round confirmed that every
cited heading still stands where the row says, and the section check resolved every id again.

## Headline theorems, padding and the Lean form

Headlines of the Summary: (1) the dense torus of a toric stack; (2) the embedding of the fan ring
and the central fibre of the local model; (3) `d′[α] = [d′α]`; (4) the weight function under `t^a`
and tensor powers. (2) is stated; (1), (3) and (4) are named in the module docstring as not
statable, and the reasons hold at the pins.

Elaboration with `lake env lean` from the content checkout: two warnings, `declaration uses
'sorry'`, nothing else. No `set_option`, no sorry'd data, four Mathlib imports, all present at the
pin. One-tactic probe on a copy of the file, each theorem tried with `simp`, `rfl`, `infer_instance` and
`exact?` in turn: none closes either, so nothing is padding. `#check @name` on the five
declarations: every binder is in the signature (the file has no `variable`), and the types agree
with 3.1, 3.4 and 4.4. Library names opened at the pins: `PointedCone.IsFaceOf`
(`Mathlib/Geometry/Convex/Cone/Face/Basic.lean`), `Distribution`, `TestFunction`
(`Mathlib/Analysis/Distribution/`), `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`
(`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`), `TauCeti.Toric.Fan`,
`TauCeti.Toric.Fan.bot_mem`, `TauCeti.Toric.FanHom`, `TauCeti.Toric.Fan.nsmulHom` and its two laws,
`TauCeti.Toric.IsNonface`, `TauCeti.Toric.stanleyReisnerIdeal`,
`TauCeti.Toric.integralAffineGroupoid`, `TauCeti.AlgebraicGeometry.PointedPrestableFamily`,
`TauCeti.AlgebraicGeometry.PrestableMap`.

## Copyright, licences and scope

Wording: nineteen passages were set beside twelve sources (the sampled sections, the repaired
passages of 7.4, 8.1 and 8.3, and 3.7, 4.3, 5.2 and 7.2); the only runs longer than six words are
the hypothesis lists of N02. Arrangement: Mihatsch has the largest share of the locators (40 of
about 250); as in round 1, Layer 7 merges his 2.2 with 2.5 and 2.3 with 2.6, omits 2.4 and 5, and
its order is forced by 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2. Reuse: none.

Source independence: 19 passages compared with 12 sources, none shared beyond the hypothesis lists of N02; largest share mihatsch-delta-forms-lubin-tate, 40 of about 250 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

Research link: The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

Scope: mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest, not from publishers' pages; no source's author is the pull request's author.

## Verified sound

- Elaboration, probe and signatures as above: 5 declarations, 2 theorems, 0 padding.
- 15 sampled sections read at their locators in 9 cached texts; one hypothesis of the source
  missing (R01).
- 25 rows of computed instances; three failures (R01, R02, R03). Both Lean statements were proved
  again by hand at the generality written (arbitrary additive `i`, cones not closed).
- 14 rows of supplier citations resolved for the changed sections and for 3.2 and 5.2; 17 library
  names opened at the pins.
- Downstream use: "every finitely generated Pic(X)-graded B-saturated module over the Cox ring of a smooth projective toric variety has a virtual resolution of length at most dim X" (Hanlon–Hicks–Lazarev, Corollary C, from "Downstream consumers"), 6 clauses: toric variety → WeilConjectures §6.2; Cox ring and grading → 2.1; irrelevant ideal → 2.1; B-saturated → 2.1; virtual resolution and length → 2.2; dimension → WeilConjectures §6.2.
- Downstream use: "the central fibre of the local model of a toric degeneration is the fan ring" (Chan–Leung–Ma §2.4, in Lean), 5 clauses: family of cones with convex support → Mathlib `PointedCone`, `Convex`; strictly convex integral φ → `IsStrictlyConvexOnFan`; `k[P_φ]` → `localModelAlgebra`; q → the hypothesis on `q`; fan ring → `fanRing`. The statement is in the file and elaborates with no further instance argument.
- Downstream use: "the stack of basic stable punctured maps to `X → B` of type β" (Abramovich–Chen–Gross–Siebert, Definition 3.8), 7 clauses: fs log schemes → CrystallineCohomology §CR.5:log-algebra.1; punctured curve → 6.1 on 5.3; punctured map, pre-stable, stable → 6.2 with `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`; global contact orders → 6.3; type → 5.5; basic → 6.4; fibred in groupoids → SchemeAndStackFoundations §1.18.
- The roadmap names no end goal beyond its consumers, and the filed "Why it matters" gives none.
- `metadata.toml`: `topic = "math.AG"`, `core = true`. `sources.toml`: 26 entries, no path; the three
  locators the repair added (Mihatsch §1.3 and §4.2, Gubler–Künnemann Proposition 2.18,
  Mustaţă–Nicaise (2.1.2)) were read.
- Filed text: 27 sections compared (in round 1; the five the repair touched and "Integral tropical manifold" and "Artin fan" compared again); departures: none. The row `corrected: F01` for "Toric stack" was read against the filed clause and the finding; R01 adds a correction to "Integral tropical manifold".

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition
  5.17, §5), recorded as uncertified: not read; 5.1 cites it through Gross–Siebert and
  Abramovich–Wise, which were read.
- Whether the Artin fan of 5.2 over a field that is not algebraically closed is an Artin fan in the
  sense of its first definition (the question above).

## Source issues

- none

## For the human reviewers

- Licence: `olsson-log-geometry-stacks` is paywalled and cited by locator only (`sources.toml`, status uncertified); its locators in 5.1 were not checked against the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7483572d642c5d835a6e9abc0df0d7eb96958eac", "job": "REV-PKG-ToricLogarithmicAndTropicalGeometryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
