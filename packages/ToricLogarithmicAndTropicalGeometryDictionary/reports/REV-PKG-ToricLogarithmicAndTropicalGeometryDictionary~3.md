<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8068453603 -->
Review (claude) of d45e9b4

Verdict: accepted

**Source independence:** 18 passages compared with 9 sources, none shared beyond runs of six words in lists of hypotheses (N01); largest share mihatsch-delta-forms-lubin-tate, 37 of about 190 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

**Research link:** The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

**Scope:** mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest and the README's references, not from publishers' pages; no source's author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the three findings of round 2 are repaired, and the passages the repair
changed or added (the vertex requirement and the local system of 3.2, the conditional comparison
with ScatteringDiagrams §1.5, the Artin fans of 5.2 over a field that is not algebraically closed,
the log curves of 5.3) hold on every instance I computed. The Lean file elaborates with `sorry` as
its only warning, neither theorem is padding, and the dependency and section checks are clean. There
are no findings, one small correction (5.2 still writes some Artin cones without the base change to
k that its repaired definition needs) and two format notes, none blocking.

## C01 — After the repair, 5.2 still writes the Artin fan of a k-scheme as a cone over ℤ in three places

A reader who takes the notation of the section at its word gets an object over the wrong base. The
first paragraph of 5.2 fixes `𝒜_P = [A_P/T_P]` with `A_P = Spec ℤ[P]`, a stack over ℤ, and the
repaired text is careful that an Artin fan over k is covered by the cones `𝒜_P ⊗ k` and that the
Artin fan of `(𝔸¹, 0)` is `𝒜_ℕ ⊗ k` (first Check). Three passages were not brought along. The second
Check (line 1040) says that `(𝔸², xy = 0)` "has Artin fan `𝒜_(ℕ²)`", where `π₀(X/Log_k)` is a
k-stack, namely `𝒜_(ℕ²) ⊗ k`. The paragraph on relative Artin fans (lines 1016–1025) asks that
`𝒜_X` be "representable over `Log`" and says that the log point `B = Spec(Q → k)` "maps to the
closed point of `𝒜_Q`": over ℤ, `𝒜_ℕ = [𝔸¹_ℤ/𝔾_m]` has one closed point for each prime (the
`B𝔾_m` over `𝔽_p`), so there is no "the closed point"; `𝒜_Q ⊗ k` has exactly one. The node Check
(lines 1049–1054) writes the square over `𝒜_(ℕ²) → 𝒜_ℕ` in the same way.

Nothing stated becomes false once the cones are read over k: the fibre product
`B ×_(𝒜_ℕ) 𝒜_(ℕ²)` is the same with or without `⊗ k` because B is a k-scheme, and I recomputed it
as `[V(xy)/𝔾_m]` with weights `(1, −1)`. The smallest change is one sentence after the definition of
an Artin fan over k, "from here on `𝒜_P` stands for `𝒜_P ⊗ k` when the base field is k", or the
three passages written with `⊗ k` and `Log_k`.

## N01 — The sentence defining `D(μ, ρ, v)` in 4.1 keeps its source's order of clauses

Lines 804–805 ("`m ∈ Λ_σ` maps to the generator of `Λ_σ/Λ_ρ ≅ ℤ` pointing to σ′, and `m′` is its
parallel transport through v") follow Chan–Leung–Ma, Definition 2.15, clause by clause, with a run
of about six shared words (`chan-leung-ma-fukaya-conjecture` lines 724–726). It is a list of
hypotheses that can hardly be said otherwise, so I do not raise it as copying; a reordering (the
transport first, then the generator) would remove the doubt, as was done for 3.2 and 5.3.

## N02 — Two roadmaps cited for comparisons have no entry in the supplier contracts

"Scope and ownership" names LogCalabiYauPairs §2.2 (the discrepancies compared in 8.3) and
AnabelianGeometryAndNonabelianChabauty §3.2 (the special log curves compared in 5.3), and both
sections exist on main and say what is attributed to them, but "Exact supplier contracts" has no
`### From` entry for either. They are comparisons and no *Needs* line uses them; a line for each
under the contracts, marked as a comparison, would make the list complete.

## Repairs of round 2

| Remark | State | Repaired passage |
|---|---|---|
| F01 (cells need a vertex) | repaired | 3.2, first sentence: "integral convex polyhedra, possibly unbounded, each with at least one vertex: a line or a half-plane is not a cell", with "(… GS-F below), §1.1, where the vertex is required" and a new Check with the line ℝ and with `ℝ × (fan of ℙ¹ × ℙ¹)`. Read again in the source: `gross-siebert-real-affine-complex` lines 289–291 |
| F02 (not every complex is a *PolyhedralGluing*) | repaired | 3.2: "When B is Hausdorff and the cells embed in B as a locally finite family any two of which meet in the empty set or in a single common face, P is a *PolyhedralGluing* of ScatteringDiagrams §1.5 whose cells are integral. The condition of at most one morphism is weaker: in the circle made of two segments (4.2, Checks) the two edges meet in both vertices"; the local system Λ is now stated on the charts for every complex, and "When P is a *PolyhedralGluing* as above, `(P, Δ)` with these charts is an *IntegralAffinePolyhedralBase*". 3.3, the Scope paragraph and the ScatteringDiagrams contract say the same; 4.2, Check 2, reads "along the toric strata of their common faces" |
| F03 (first Check of 5.2 over a field not algebraically closed) | repaired | 5.2, first Check: "for X smooth and geometrically connected and D a nonempty geometrically connected smooth divisor … Connectedness alone does not do: over ℝ, `D = V(x² + 1)` …"; the definition now uses `Log_k`, restricts "it is an Artin fan over k" to k algebraically closed of characteristic zero (Abramovich–Wise §1.7, Lemma 2.3.1, Remark 2.3.4) and has the Check `Spec ℂ` over ℝ; 5.3, first Check: "geometrically connected", with `ℙ¹_ℂ` over ℝ |
| N01 (a long line) | repaired | no line of `Suggested.lean` is longer than 100 characters |
| N02 (clause order of two definitions) | repaired | the fan structure of 3.2 and the pre-stable log curve of 5.3 are reordered; hypotheses compared again with GS-F, Definition 1.1, and GS13, Definition 1.3: none lost |
| N03 (the letter k) | repaired | 4.2, Check 2: "`l ≥ 2` unit segments … a cycle of l rational curves" |
| Question on 5.2 | settled in the text | the Check on `Spec ℂ` over ℝ answers it: recomputed below |

The repaired patterns were looked for in the rest of the package. Cells without a vertex: every
other complex of the roadmap has bounded cells or strongly convex cones (the cubes, the reflexive
boundary, the hexagon prisms of 3.6, the complete fan of the first Check of 3.4, the intervals of
4.4). Fields that are not algebraically closed: 5.2 keeps three passages in the notation over ℤ
(C01); 5.4–6.6 state their cited facts with the hypotheses of their sources (6.4, 6.5, 6.6), and 8.3–8.4
state `char k = 0` where the source needs it. Supplier carriers used beyond their hypotheses: the
ScatteringDiagrams contract is now conditional in the README's four places.

## Sources: the seeded sample

No locator is flagged by the author as unverified. Read at the locators, in the cached texts:

| Section | Read at | Result |
|---|---|---|
| 3.1 | GS-F, the paragraph before Construction 1.17 (lines 741–750); Chan–Leung–Ma §2.3 (lines 636–653, 669–672) | agrees; GS-F asks for convex support, and 3.1 proves associativity itself for any fan |
| 3.5 | GS-F (1.1) and Definition 1.4 (lines 444–457); GS I Definition 1.54 (lines 1489–1495); Chan–Leung–Ma Definition 2.8 (line 496) | agrees: ω bounded, `ρ ⊄ ∂B`; the independence of orientation is GS I's remark |
| 4.1 | GS-F Definitions 1.18, 1.20, (1.5), (1.6) (lines 794, 827–837); Chan–Leung–Ma §2.3, Definitions 2.13, 2.15, (2.6), Condition 2.16 (lines 685–735) | agrees; (1.6) and (2.6) are the same identity with v, v′ exchanged |
| 4.2 | Chan–Leung–Ma lines 706–718 (twisted functor, the colimit, Remark 2.14); GS-F Construction 1.17 (line 755) | agrees |
| 4.3 | Chan–Leung–Ma §2.4, (2.7)–(2.13), Theorem 2.20 (lines 762–852) | agrees: compact, simple, positive, lifting condition; normalised section; (2.10) in `Q_v^* ⊗ Γ(V_τ(v) ∖ Z, O^×)` |
| 4.4 | Chan–Leung–Ma lines 816–825 and (2.16)–(2.17) (lines 876–887); GS-F line 749 | agrees: `ψ_(x,i) = 0` for `i > r`, `ϱ = (0, 1, 0, …, 0)` |
| 5.2 | Abramovich–Wise §1.7, Propositions 2.1.4, 2.1.5, 2.2.1, Definition 2.2.3, §2.2.1, Proposition 2.2.6, Lemma 2.3.1, Definition 2.3.2, Remark 2.3.4 (lines 214–216, 276–291, 301–318, 338–346, 363–381) | agrees; the proof of 2.2.6 uses the algebraically closed field, as the README says |
| 5.4 | ACGS §2.2.1, (2.5) (lines 778–808); Appendix C, Definition C.2 (lines 5443–5460, 5571–5580) | agrees |
| 6.5 | GS13 Conventions, Definition 1.6 and the sentence after it, Definition 1.20, Proposition 1.24 (lines 134–143, 289–302, 839, 947–949) | agrees |
| 7.1 | Gubler 2.3–2.4 with (1) (lines 163–194); Lagerberg Definition 1.6 (lines 257–270); Mihatsch Definitions 2.25, 2.27, Proposition 2.28 (lines 1271–1327) | agrees: the two normalisations differ by `(−1)^(r(r−1)/2)` |
| 7.2 | Mihatsch Definitions 2.7–2.11, 2.13, 2.30, (2.33), 2.34 (lines 676–700, 741, 764, 812–822, 1366–1381, 1563–1567) | agrees |
| 7.4 | Mihatsch Proposition 2.32 and the paragraph after it, Definition 2.41 (1)–(4), Example 2.45 (lines 1399–1418, 1810–1827, 1914) | agrees; the source itself says that the balanced polyhedral currents on an open subset of `ℝ^r` are the δ-forms of Gubler–Künnemann |
| 8.1 | Mihatsch Example 3.10, Corollary 3.11, Definition 4.2, Theorem 4.5, Proposition 4.7 (lines 2118, 2134, 2784, 2858, 3015) | agrees (headings and statements; the body of §3.1 was read in round 2) |
| 8.2 | Mihatsch Definition 2.13 (3), Corollary 4.9, Definition 4.10 and (2) after it (lines 826–837, 3087–3125) | agrees |
| 8.3 | Mustaţă–Nicaise (4.2.1)–(4.2.3), Proposition 4.2.4, Proposition 4.4.3, (4.4.4), Proposition 4.4.5, (4.5.1), Proposition 4.5.2, Theorem 4.5.5, Example 4.5.6, (4.5.7) (lines 849–868, 1125–1150, 1223–1234, 1273–1297) | agrees; `μ − m` is the multiplicity in `div_𝒳(ω)` |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 dense torus (Summary 1) | `R = 0`; empty fan; zero cone | all schemes empty, trivially true; `X = ∅ ≠ T_N`, excluded by "Σ nonempty"; `X = T_N` | true | none |
| 1.1 non-strict case | `β : ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)` | cone `(a, c) ↦ (a, a + 2c)`, dual `(x, y) ↦ (x + y, 2y)`, cokernel `ℤ²/⟨(1,0), (1,2)⟩ = ℤ/2`, `e₁ ↦ 0` | `G_β = μ₂` acting trivially | none |
| 1.3 Checks | `ℙ(1, 2)`; `N = ℤ ⊕ ℤ/2`, `b = (2,1), (−3,0)` | `coker` by `(a, b) ↦ a + 2b`, weights `(1, 2)`; dual `(x, y) ↦ (2x + y, −3x, 2y)`, minors 3, 4, −6, cokernel ℤ, functional `(6, 4, −3)` | weights `(6, 4)`, `μ₂` generic | none |
| `exists_fanRing_projections` (Summary 2) | `C = ∅`; `R = 0`; p, q in σ with `p + q` and r in σ′; p, q in no common cone with q, r in τ and p, `q + r` in τ′ | zero ring; trivial; `p + q ∈ σ ⊓ σ′` forces `p, q ∈ σ′` by `mem_of_smul_add_mem`; `q, r ∈ τ′`, contradiction, both sides 0 | true at the Lean generality | none |
| `exists_localModel_centralFibre` (Summary 2) | `C = ∅`; `C = {V}`; `i = 0`, `C = {⊥}`; two generators of the algebra | algebra is `k·1`, no q, vacuous; φ additive, `f` an isomorphism mod q; same; `φ(m + m′) = l_σ(m) + l_σ(m′) ≤ φ(m) + φ(m′)`, so the monoid above the graph is closed and equality holds only in a common cone | true | none |
| 3.2 cells with a vertex | `{ℝ}`; a half-plane; the ray; cones of a complete fan | none; none; vertex 0; vertex 0 | first two excluded, the others cells | none |
| 3.2 *PolyhedralGluing*, conditional | circle of 2, 3 segments | 2: one morphism each from v, w to each edge, `e₁ ∩ e₂ = {v, w}`, two faces; 3: each pair one vertex | claim made only for the second | none |
| 3.2 *IntegralAffinePolyhedralBase* against ScatteringDiagrams §1.5 | its clauses one by one | purity ✓, one or two maximal cells per facet ✓ (manifold with boundary), Δ a cell union of the barycentric subdivision of dimension `n − 2` ✓, one-sided charts onto `p + C` with `C = |Σ_v|` convex of nonempty interior ✓, cell-compatible since `S_v` maps `Λ_σ` onto the lattice for σ maximal ✓ | holds under the stated condition | none |
| 3.2 fan structure | `S(x) = x`, `S(x) = 2x` on ℝ at 0 | linear part onto ℤ; onto `2ℤ ≠ ℤ` | second excluded | none |
| 3.3 focus-focus | `T(u, v) = (u, v − u)`, `d_ω = (0, −1)`, `ď_ρ = du` | `m + κ u (0, −1) = (u, v − κu)` | `κ = 1` | none |
| 3.6 hexagon Check | `a = 0, (1,0), (0,−1), 0, (−1,0), (0,1)` | differences `(1,0), (−1,−1), (0,1), (−1,0), (1,1), (0,−1)` against edge directions `(1,0), (1,1), (0,1), (−1,0), (−1,−1), (0,−1)`: `κ = (1, −1, 1, 1, −1, 1)`; `−a_i` in the corner cone at `v₁, v₂, v₄, v₅`; union of the two cones convex since `k = λ(c − s a) + (1 − λ)c′` lies in the corner cone; `(1, 1)` interior to the cone on `(1,0), (0,1)` | not positive, diamond, no refinement | none |
| 4.2 Check 2 | circle of 2 segments | `X_(e₁) ∩ X_(e₂)` two points, the strata of v and w | plural form true | none |
| 4.4 toric monoid | `(m, h)`, `(−m, −h)` both in `C_v` | `0 ≥ φ(m) + φ(−m) > 0` unless `m = 0`, then `h = 0` | no line | none |
| 5.2 first Check | `(𝔸¹_ℝ, V(x² + 1))`; `(𝔸¹, 0)`; X smooth geometrically connected, D geometrically connected | two closed points after `⊗ ℂ` against one; fibres over the open point and over `B𝔾_m` are `X ∖ D` and a `𝔾_m`-torsor over D, geometrically connected | first excluded, others `𝒜_ℕ ⊗ k` | none |
| 5.2 `Spec ℂ` over ℝ | strict maps from `𝒜_P ⊗ ℝ` | `P/P^× = 0`, so `𝒜_P ⊗ ℝ = Spec ℝ`, `Hom_ℝ(Spec ℝ, Spec ℂ) = ∅` | not an Artin fan over ℝ | none |
| 5.2 Artin cone as a toric stack | `β : L_P → 0` | `coker β^* = L_P^*`, `G_β = T_(L_P)`, `X(Σ) = Spec R[σ^∨ ∩ L^*] = Spec R[P]` | `[A_P/T_P]` | none |
| 5.2 node Check | `B ×_(𝒜_ℕ) 𝒜_(ℕ²)` | preimage of `B𝔾_m` is `[V(xy)/𝔾_m²]`, then kernel of `(s, t) ↦ st` | `[V(xy)/𝔾_m]`, weights `(1, −1)`; closed point only over k | C01 |
| 5.3 first Check | `ℙ¹_ℂ` over ℝ; `ℙ¹` marked at 0 | geometric fibre two lines; a section with image 1 in ℕ at 0 is a function with one simple zero | first excluded; the condition is on characteristic sheaves | none |
| 5.4, 5.5 nodal cubic | arrows of `Σ(X)` | ray → quadrant twice, no isomorphism arrow on the quadrant (its stratum is a point) | cone over a circle; two framed types | none |
| 6.4 Check 2 | one node, trivial target | `P_η = 0`, cone `ℝ_(≥0)` of `ℓ_q` | `Q_τ = ℕ`; `ℕ²` not basic | none |
| 7.1, Conventions | `r = 2` | `d′x₁ ∧ d′x₂ ∧ d″x₁ ∧ d″x₂ = −d′x₁ ∧ d″x₁ ∧ d′x₂ ∧ d″x₂` | `−∫f` here, `+∫f` in Lagerberg | none |
| 7.3 (Summary 3) | α of degree a; half-line | `∫ α ∧ d′η = (−1)^(a+1) ∫ d′α ∧ η`, total sign `+1`; `(d′[ℝ_(≥0)])(g d″x) = −∫₀^∞ g′ = g(0)` | true | none |
| 7.4 half-line Check | balancing at `τ = {0}`, `φ = x` | `∂_n φ · 1 ≠ 0`; a polyhedral current at a point has bidegree at least `(1, 1)`, the derivative has `(1, 0)` | not a δ-form | none |
| 7.5 Checks | `(1,0)`, `(1,2)`; pairs among `−e₁, −e₂, e₁ + e₂` | `|det| = 2`; `|det| = 1` for each pair | weights 2 and 1 | none |
| 8.1 tripod | `f = x(x − 1)` at `ζ_(0,r)`, `ζ_(1,r)`, `r < 1`; `ζ_(0,r)`, `r > 1` | `−log r`, `−log r`, `−2 log r` | two to one over `(0, ∞)` | none |
| 8.2 last Check | `H + (0, ε)` against L, `ε > 0` and `ε < 0`; `1 + x + y`, `1 + x⁻¹ + y⁻¹` with `−log` | meets the ray `e₁ + e₂`, resp. `−e₂`, `|det| = 1`; rays `e₁, e₂, −e₁ − e₂`, resp. `−e₁, −e₂, e₁ + e₂` | weight 1 at the vertex | none |
| 8.3 (Summary 4) | normalisation; `t^a ω`; `ω^⊗r` | `μ_E = μ′ + m(1 − N_E) = μ^MN − m N_E`, so `wt = wt^MN − m`; `μ′ + a N_E`; `(rμ′ + rm(1 − N_E))/N_E = r · wt` | true in both normalisations | none |
| 8.4 Tate curve | `I_n`, `n ≥ 2`, Ω a generator | divisor 0, `N_E = 1`: weight 0 here, 1 in Mustaţă–Nicaise's; `n = 2` gives two vertices and two edges | a circle | none |

## Duplication audit

Searched by object on main and with the search over the open pull requests: stacky fans, toric
stacks, Artin fans, virtual resolutions, integral tropical manifolds, superforms, toric
Deligne–Mumford stacks, punctured log maps and the essential skeleton are stated by no roadmap on
main (the only hits are a reference title in ToroidalEmbeddings, a reference in LocalUniformization,
and "punctured" in the sense of holomorphic curves or mapping classes in SymplecticFieldTheory,
GroupActionsOnRiemannSurfaces and RelativisticQuantumFieldTheory), and the search of the open heads
returns no match for the first five. The five names of `Suggested.lean` occur in no other roadmap.
No open pull request changes this roadmap, drops an id it cites, or adds a 2.5 to
ConeComplexesAndSubdivisions: Layer 2 there ends with 2.4, and "§2.5" occurs in that README only
after the name Abramovich–Caporaso–Payne.

Overlap check: read ToroidalEmbeddings, ToroidalSemistableReduction, ConeComplexesAndSubdivisions (on main), NormalizedLinksAndModelFunctions and ToricWeakFactorization (open); nothing shared: cone complexes, lattice alterations and, with the unit, stacky fans are ConeComplexesAndSubdivisions'; cone complexes of toroidal schemes ToroidalEmbeddings'; models and their skeleta NormalizedLinksAndModelFunctions'; this roadmap cites each and owns none of them.

## Supplier-order audit

Dependency check: `depcheck: 131 roadmaps, 630 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved
line. Section check: `sections: 0 finding(s)`, with MinimalModelProgramDictionary and
NormalizedLinksAndModelFunctions read at the heads of the open pull requests that add them. No gap
token and no "must provide" line in the README or the unit. The unit of the addition is unchanged
since round 1; its place (the end of Layer 2 of ConeComplexesAndSubdivisions, after 2.4), its id
and its needs (1.4 and 2.4 there, both present) were checked again, and its four Tau Ceti names
resolve at the pin.

Citations of the sections the repair changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | the unit this package adds, for the end of that layer | yes | the added unit 2.5: pairs `(Φ, β)`, strictness, morphisms, the category and its functor to fans, finiteness of `coker β` against injectivity of `β^*` |
| 1.1 | WeilConjectures §6.2 | main | yes | `X(Σ, R)` over any ring, gluing, base change, the torus action by the character grading; the empty fan gives the empty scheme |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | main | yes | `D_S(M)` for finitely generated M; the kernel of `D(φ)` is `D(M/φ.range)`, and `D(φ)` is faithfully flat for injective φ |
| 1.1 | SchemeAndStackFoundations §1.21 | main | yes | quotient stacks `[X/G]` |
| 1.2 | AnalyticToricGeometryPartII §1.3 | main | yes | toric power morphisms `φ_q`, `q ≥ 1`, with `φ_1 = id` and `φ_q ∘ φ_r = φ_(qr)` |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | the unit this package adds, for the end of that layer | yes | multiplication by ℓ as an endomorphism of `(Φ, β)`, carrying each cone onto itself for `ℓ ≥ 1` |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | the unit this package adds, for the end of that layer | yes | non-strict stacky fans |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | main | yes | lattice alterations |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | main | yes | the Deligne–Mumford criterion by unramified stabilizers, root stacks; coarse moduli spaces |
| 1.3 | WeightedBlowUps §0.3 | main | yes | `[Spec A/D(M)] → Spec A₀` is a coarse moduli space when M is finite |
| 1.3 | GroupSchemesOverABase §1.4 | main | yes | exactness of `D` |
| 1.3 | WeilConjectures §6.2 | main | yes | the scheme of a finite rational fan |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | main | yes | gradings and actions of `D(M)`; quasi-coherent sheaves on `[Spec A/D(M)]` as M-graded modules |
| 2.1 | SchemeAndStackFoundations §1.22 | main | yes | quasi-coherent modules on stacks |
| 2.1 | GroebnerGeometry §4.10 | main | yes | a comparison: graded sheafification on projective space over any ring |
| 2.1 | MinimalModelProgramDictionary §5.1 | open head | yes | a comparison: Cox sheaves and Cox rings |
| 3.1 | ScatteringDiagrams §1.1 | main | yes | finite complexes of rational polyhedra |
| 3.1 | ToroidalEmbeddings §1.1 | main | yes | the monoid ring and toric log scheme of a toric monoid |
| 3.2 | ScatteringDiagrams §1.1 | main | yes | rational polyhedra, complexes with lineality, *IsConical* |
| 3.2 | ScatteringDiagrams §1.5 | main | yes | *PolyhedralGluing* (Hausdorff, locally finite, pairwise empty or one common face) and *IntegralAffinePolyhedralBase*; the README now quotes all three conditions |
| 3.2 | ScatteringDiagrams §1.6 | main | yes | facet maps `T_F : Λ_σ ≃ Λ_σ′` across interior facets, by component of `relint(τ) ∖ Δ` |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | main | yes | normal fans; lattice polytopal complexes |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | main | yes | tangent lattice local system; `T(u,v)=(u,v−u)` above the origin |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | main | yes | conewise linear functions and convexity; the polytope of a strictly convex function |
| 3.4 | ScatteringDiagrams §1.5 | main | yes | integral-affine bases with the tangent lattice local system, for the complexes of 3.2 |
| 3.7 | ScatteringDiagrams §1.5 | main | yes | the same bases and their holonomy |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | log structures and charts |
| 4.3 | ScatteringDiagrams §4.4 | main | yes | the *SlabAlgebra* with `q_b = z^(κ_b) f_b` |
| 4.4 | ToroidalEmbeddings §1.1 | main | yes | `Spec R[P]` with its log structure |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | charts |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | main | yes | divisorial log structures and log regularity |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | étale log structures and charts |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | main | yes | morphisms of log schemes, strictness |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | main | yes | stacks in groupoids; algebraic and Deligne–Mumford stacks |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | main | yes | the toric log scheme of a toric monoid; the cone complex `Σ_X` |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | main | yes | log smoothness |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | main | yes | log structures and charts; morphisms; log smoothness |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | main | yes | generalized cone complexes |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | main | yes | the cone complex of a toroidal scheme; the generalized cone complex of a log regular pair |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | main | yes | cone complexes; generalized cone complexes |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | main | yes | metric graphs with loops and vertex genus |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | log structures and characteristic monoids |
| 6.3 | ToroidalEmbeddings §3.2 | main | yes | Kato fans and characteristic monoids |
| 6.6 | SchemeAndStackFoundations §1.18 | main | yes | stacks in groupoids and their 2-fibre products |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | main | yes | weighted tropical cycles and balancing in `N/N_τ` |
| 7.2 | ScatteringDiagrams §1.1 | main | yes | rational polyhedra |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | main | yes | weights and balancing |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | main | yes | Berkovich analytification; torus tropicalization; weights and balancing |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | main | yes | torus tropicalization |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | open head | yes | models over a complete discrete valuation ring, divisorial points, dual complexes, sncd-models with their skeleta |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | main | yes | Berkovich analytification |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | open head | yes | dlt pairs; dlt modifications |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | open head | yes | dual complexes; skeleta and retractions |

Every row was resolved this round: each cited heading was opened on main, or at the open head
of the roadmap that defines it, and read for the statement the citing section uses. The rows of
3.2, 3.3, 5.2 and 5.3 are the sections the repairs changed.

## Headline theorems, padding and the Lean form

Headlines of the Summary: (1) the dense torus of a toric stack; (2) the embedding of the fan ring
and the central fibre of the local model; (3) `d′[α] = [d′α]`; (4) the weight function under `t^a`
and tensor powers. (2) is stated as `exists_fanRing_projections` and
`exists_localModel_centralFibre`; (1), (3) and (4) are named in the module docstring as not
statable, and the reasons hold at the pins (no stacks with open substacks, no superforms, no
analytification of varieties or models with divisorial points).

Elaboration with `lake env lean` from the content checkout: two warnings, `declaration uses
'sorry'`, nothing else. No `set_option`, no sorry'd data, 137 lines, none over 100 characters. The
one-tactic probe on copies of the file, each theorem with `simp`, `rfl`, `infer_instance`, `exact?`
and `aesop` in turn: none closes either theorem, so nothing is padding. The elaborated types of the
five declarations carry every binder (the file has no `variable`) and agree with 3.1, 3.4 and 4.4.
Library names opened at the pins: `PointedCone.IsFaceOf`
(`Mathlib/Geometry/Convex/Cone/Face/Basic.lean`; it is the two-point condition the contract
describes), `TestFunction`, `Distribution` (`Mathlib/Analysis/Distribution/`),
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`,
`AlgebraicGeometry.Scheme.GlueData`, `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`,
`TauCeti.Toric.Fan.bot_mem`, `TauCeti.Toric.Fan.nsmulHom` with its two laws,
`TauCeti.Toric.IsNonface`, `TauCeti.Toric.stanleyReisnerIdeal`,
`TauCeti.Toric.integralAffineGroupoid`
(`TauCeti/Geometry/Manifold/IntegralAffine/Basic.lean`), `TauCeti.Toric.tangentLatticeChange`
(`TauCeti/Geometry/Manifold/IntegralAffine/TangentLattice.lean`: the lattice equivalence of the
chart change at a point of an overlap, as 3.2 uses it),
`TauCeti.AlgebraicGeometry.PointedPrestableFamily`, `TauCeti.AlgebraicGeometry.PrestableMap` with
`IsStableMap` and `pullbackFunctor`. No backticked name of the README is presented as this
roadmap's own beyond the five declared ones, and the text has no pull-request number, date, machine
path or HTML anchor.

## Copyright, licences and scope

Wording: eighteen passages were set beside nine sources at the locators of the table above (5.2
with Abramovich–Wise, 5.4 with ACGS, 3.3 and 3.5 with GS-F, 4.1–4.4 with Chan–Leung–Ma, 6.5 with
GS13, 7.2–7.4 and 8.2 with Mihatsch, 7.1 with Gubler and Lagerberg, 8.3 with Mustaţă–Nicaise, 3.1
with GS-F). The longest shared runs are six words, in sentences that list the data of a definition
(N01 is the one worth a line). Arrangement: Mihatsch has the largest share of the locators (37 of
about 190 citations by author). Against its contents (2.1 piecewise linear spaces, 2.2 piecewise
smooth forms, 2.3 weights and integrals, 2.4 flatness, 2.5 smooth forms, 2.6 tropical spaces, 3
skeletons, 4 δ-forms on analytic spaces, 5 intersection theory): 7.1 merges its 2.1, 2.2 and 2.5
with Lagerberg and Gubler, 7.2 takes weights from 2.3 and balancing from 2.5, 8.1 merges 3 with 4.1,
and 2.4, 3.2, 3.3 and 5 are not used; the order 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2 is the one
the *Needs* lines force. Reuse: none.

Source independence: 18 passages compared with 9 sources, none shared beyond runs of six words in lists of hypotheses (N01); largest share mihatsch-delta-forms-lubin-tate, 37 of about 190 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

Research link: The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

Scope: mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest and the README's references, not from publishers' pages; no source's author is the pull request's author.

## Verified sound

- Elaboration, probe and signatures as above: 5 declarations, 2 theorems, 0 padding.
- 15 sampled sections read at their locators in 9 cached texts; all agree.
- 27 rows of computed instances, no failure; one notational slip (C01).
- 8 rows of supplier citations for the changed sections, every other cited heading confirmed on
  main; 17 library names opened at the pins.
- Downstream use: "every finitely generated Pic(X)-graded B-saturated module over the Cox ring of a smooth projective toric variety has a virtual resolution of length at most dim X" (Hanlon–Hicks–Lazarev, Corollary C, from "Downstream consumers"), 6 clauses: toric variety → WeilConjectures §6.2; Cox ring and grading → 2.1; irrelevant ideal → 2.1; B-saturated → 2.1; virtual resolution and length → 2.2; dimension → WeilConjectures §6.2.
- Downstream use: "the central fibre of the local model of a toric degeneration is the fan ring" (Chan–Leung–Ma §2.4, in Lean), 5 clauses: family of cones with convex support → Mathlib `PointedCone`, `Convex`; strictly convex integral φ → `IsStrictlyConvexOnFan`; `k[P_φ]` → `localModelAlgebra`; q → the hypothesis on `q`; fan ring → `fanRing`. The statement is in the file and elaborates with no further instance argument.
- Downstream use: "the stack of basic stable punctured maps to `X → B` of type β" (Abramovich–Chen–Gross–Siebert, Definition 3.8), 7 clauses: fs log schemes → CrystallineCohomology §CR.5:log-algebra.1; punctured curve → 6.1 on 5.3; punctured map, pre-stable, stable → 6.2 with `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`; global contact orders → 6.3; type → 5.5; basic → 6.4; fibred in groupoids → SchemeAndStackFoundations §1.18.
- The roadmap names no end goal beyond its consumers, and the filed "Why it matters" gives none.
- `metadata.toml`: `topic = "math.AG"`, `core = true`. `sources.toml`: 26 entries, no path, every
  cited work recorded.
- Filed text: 27 sections compared (the scope paragraph and the 26 definitions of board issue 41468); departures: none. The rows `corrected: F01` ("Integral tropical manifold") and `corrected: F02` ("Maximally degenerate Calabi–Yau space", Check 2) of the last repair were read against the filed clauses and the findings; the earlier corrected rows (toric stack, basic punctured map, tropical map, essential skeleton) are carried as corrected.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition
  5.17, §5), recorded as uncertified: not read; 5.1 cites it through Gross–Siebert and
  Abramovich–Wise, which were read.
- Whether the published numbering of Geraschenko–Satriano (Trans. AMS), which the unit of the
  addition names, agrees with the arXiv version read: only the arXiv text is in the cache.

## Source issues

- none

## For the human reviewers

- Licence: `olsson-log-geometry-stacks` is paywalled and cited by locator only (`sources.toml`, status uncertified); its locators in 5.1 were not checked against the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d45e9b400c9d49a19c8794de933edcdc0b99cacf", "job": "REV-PKG-ToricLogarithmicAndTropicalGeometryDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
