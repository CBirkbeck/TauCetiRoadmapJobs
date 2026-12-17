<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7794753882 -->
Red team round 2 pass b (claude) of 0ca2abc

Verdict: accepted

**Source independence:** 13 passages compared with 9 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

**Research link:** The sections define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, and Joyce (2021) vertex algebras; rests on the README's summary and these sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding. One small correction and one format note, neither blocking. The whole of
`packages/DonaldsonThomasTheoryDictionary/README.md` (2567 lines), `Suggested.lean` (77 lines) and the five
units under `packages/DonaldsonThomasTheoryDictionary/additions/` were read again at this head; every Check
that states a value was recomputed (tables below), and the earlier findings were checked one by one.

## Round 1: are the earlier remarks repaired at this head?

- **Pass a, F01 (P2), universal Chern classes on BU × ℤ: repaired.** 4.5, "Chern classes", now reads
  "a map 𝔛^top → BU × ℤ, into the stable Grassmannian carrier of TopologicalKTheory T1.6a with the
  integer components of T1.6d. Then c_i(E) ∈ H^(2i)(𝔛^top; ℤ) is the pullback along this map of the
  universal class", fixed on each BU(r) "by CharacteristicClasses C3.4", with the Milnor sequence of
  AlgebraicTopology §6.0 for the passage to BU. Opened on main: T1.6a is the stable Grassmannian
  carrier, T1.6d begins "On BO×ℤ and BU×ℤ also add the integer components", C3.4 computes
  `H*(BU(r);Z)=Z[c₁,…,c_r]` and ends "Compare stabilization and rank restrictions", and §6.0 applies
  Tau Ceti's Milnor sequence to restriction towers of singular cochains. The `*Needs:*` lines of
  4.5, 9.2 and 11.3 and the supplier list carry T1.6a, T1.6d and C3.4. Recomputed: the restriction
  of c_i from BU(r+1) to BU(r) is c_i(γ_r ⊕ 1) = c_i(γ_r), and lim¹ vanishes because
  H^(2i−1)(BU(r); ℤ) = 0, so the class on BU exists and is unique; on the component {d} it does not
  depend on d, since trivial summands have total Chern class 1. No new error.
- **Pass a, C01 and pass b, C01, the descent step attributed to Orbifolds §4.3: repaired.** The unit
  for EtaleHomotopyTypes 5.4 now states the step itself ("Prove first its topological step, for
  arbitrary topological spaces: if p:E→B is continuous, (W_i) is an open cover of B with continuous
  sections …") and 4.5 cites "the topological descent statement of EtaleHomotopyTypes §5.4 … proved
  by the barycentric argument of Orbifolds §4.3, which uses no manifold structure". I checked the
  argument without separation hypotheses: near b only finitely many φ_i are nonzero, the closed
  supports lie in the W_i, so after shrinking the neighbourhood all the sections that occur are
  defined on it, and the vertices of weight 0 are removed by face maps; the straight-line homotopy
  moves in the simplex on the concatenated string and is fibrewise. The new negative Check
  ([0,1) ⊔ [1,2] → [0,2]) has no section near 1 and a fat realization with two components. The
  partition of unity used in 4.5 is the ψ_i of CharacteristicClasses C1.1b, which that section makes
  locally finite and subordinate to the chart domains. See C01 below for one neighbouring sentence.
- **Pass a, N01, Picard stacks in the Checks of 5.4: repaired.** The line now ends
  "AlgebraicModuliForArithmeticGeometry §7.3 (Picard stacks, for the Checks)".
- **Pass b, C02, the finite-type hypothesis: repaired.** `sSections_map_eq_span_idempotents` has the
  binders `[Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A] (I : Ideal A)`, and 2.1
  says "This holds for every K-algebra A, finitely generated or not". The rewritten route was
  checked step by step: for a prime P ⊇ I the image of df in Ω_(κ(P)/K) is 0, in characteristic 0
  the kernel of d on a field extension of an algebraically closed K is K, each V(I) ∩ V(f − c) is
  closed with quasi-compact complement D(f − c) in V(I), a disjoint cover of a compact space by sets
  open in the constructible topology is finite, and the converse uses (2e − 1)² = 1 + 4(e² − e).
  Instances: A = K[x]/(x²), I = 0 gives K on both sides (dx ≠ 0, x·dx = 0); A = K(t), I = 0 gives
  K on both sides; A = 0 and I = ⊤ give ⊥ = ⊥. No new error.
- **Pass b, C03, the descendent convention: repaired.** The Conventions now say "τ_k(γ) and the
  operator built in the same way from ch_(k+2) of the universal sheaf 𝔽 without the sign differ by
  (−1)^k, since ch_(k+2)(I) = −ch_(k+2)(𝔽)"; (−1)^(k+1)·(−1) = (−1)^k, and 11.3 says the same.
- **Pass b, N01 (order of the items of 10.1): not applied, with a reason.** A format note; the reason
  given (the derived bundle EXTⁱ cannot come before the data that define it) is sound. Settled.
- **Pass b, N02, the header of the Lean file: repaired.** "Of the four headline statements of the
  README's summary, one is statable at the pinned Mathlib and Tau Ceti; this file states it".

## C01 — 4.5 cites the lemma on proper simplicial spaces for a fat realization, while that lemma is about thin realizations

A reader who opens Orbifolds §4.9 for the last step of the quotient-stack atlas finds a statement
about another realization. In the Atlases bullet of 4.5 (line 922), the projection from
(G^n × S)^an × EG^an to (G^n × S)^an is a levelwise weak equivalence "and the fat realisation
preserves it (Orbifolds §4.9, the lemma on proper simplicial spaces)". The lemma there reads
"realization preserves levelwise weak equivalences between simplicial spaces in which each latching
inclusion `L_nX → X_n` is a closed cofibration in compactly generated spaces", for the thin
realization. The bridge is true and the package already has it, in the unit for
EtaleHomotopyTypes 5.4: "The fat realization is the thin realization of the simplicial space with
freely added degeneracies, whose latching inclusions are inclusions of clopen summands." Nothing
is unsupported; the sentence of 4.5 only skips that step. Would add the half-sentence to 4.5, or
cite the unit's paragraph for it. Tested on S = pt, G = 𝔾_m: the freely degenerate replacement of
n ↦ (ℂ^×)^n × EG^an has clopen latching objects, so the lemma applies to it and gives
‖(ℂ^×)^• × EG^an‖ ≃ ‖(ℂ^×)^•‖, as 4.5 needs.

## N01 — Four Checks use a section that the `*Needs:*` line of their target does not list

The Checks of 3.2 and 3.3 use the Milnor-fibre formula and ν_X of 1.1; the second Check of 8.2 uses
P^W_1 of 7.1; the first Check of 10.2 uses PV of 3.2 (and Layer 10's Dependencies do not name
Layer 3). All four point backwards, so no cycle arises. Would add "1.1 (Checks)", "7.1 (Checks)"
and "3.2 (Checks)" to the four lines, as 5.4 now does for the Picard stack.

## Running table: declarations of `Suggested.lean`

There are no `variable` or `include` lines; every binder is in the declaration's own signature. I
ran no Lean; the elaborated types are those recorded for this head.

| declaration | section and context | elaborated type against README 2.1 | values computed | result |
|---|---|---|---|---|
| `sSections` (def, real body) | namespace only; binders `(K) {A} [Field K] [CommRing A] [Algebra K A] (I : Ideal A)` | `Submodule K (A ⧸ I ^ 2)`: the image in A/I² of {f : df ∈ I·Ω[A⁄K]}; equals ker(A/I² → Ω/IΩ) because d(I²) ⊆ I·Ω | A = K[x], I = (x²): a + bx + cx² + ex³ has d-image (b + 2cx)dx mod x², so K ⊕ K·x³; A = K[x]/(x²), I = 0: K; I = ⊤: 0 | the object of 2.1's affine form; no binder lost |
| `sSections_map_eq_span_idempotents` (theorem, `sorry`) | adds `[IsAlgClosed K] [CharZero K]` | image of `sSections K I` under `Ideal.Quotient.factorₐ K (I² ≤ √I)` equals `Submodule.span K {e | IsIdempotentElem e}` in `A ⧸ I.radical` | the three above: K, K, ⊥ on both sides; A = K(t): K and K; A = K^ℕ: finitely-valued sequences on both sides; char p, A = K[x], I = 0: left side contains x^p, right side is K; K = ℝ, A = ℂ, I = 0: ℂ against ℝ | true as typed; both extra hypotheses needed; generality that of 2.1 |

## Running table: the adversarial pass on the README and the units

"ok" means the two sides were computed and agree.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 m_φ, CF^na, CF^stk | [pt/μ₂] → pt; B𝔾_m → pt; pt → Bμ₂ → pt | χ(pt)/χ(μ₂) = 1/2 against CF^na = 1; χ(𝔾_m) = 0, undefined; 2 · 1/2 = 1 for the composite | ok; formula is JOY06 (12) | none |
| 0.2 Eu | smooth point; node; cusp | 1; 1 + 1 = 2 (two reduced points in 𝔸¹ ⊔ 𝔸¹); (t², t³) = (t²), s = 2[pt], Eu = 2 | ok, the multiplicities | none |
| 0.3 Crit, MF | x³ in char ≠ 3 and char 3; x^k | K[x]/(x²) and 𝔸¹; k points | ok | none |
| 1.1 ν | smooth; fat point; node; B𝔾_m; fat × fat | (−1)ⁿ; cone K[x,t]/(x²), 2[0], ν = 2 = −(1 − 3); −[L₁] − [L₂], ν(0) = −2; −1; 4 | ok | none |
| 2.2 no d-critical structure on K[x,y]/(x,y)² | chart of dimension n | ideal needs (n − 2) + 3 = n + 1 generators against n partial derivatives | ok | none |
| 2.4 J_Φ, κ, pullback | stabilisation by z²; B𝔾_m | (ξ∧dz)^⊗2 against 2(ξ∧dz)^⊗2 for the full Hessian; (𝔤^∨)^⊗(−2) = 𝔤^⊗2 = (Λ¹𝔤)^⊗2 | ok | none |
| 2.5 L-charts, sign of ω_L | y = x² in ℂ²; Ψ = (2x, y/2); f = x³/3 − x | ω_L = −dλ = Σdx_i∧dy_i; graph of d(x³/3); Ψ^*(du∧dv) = dx∧dy, (u, u²/8), (2x)³/24 = x³/3; f(±1) = ∓2/3 and f + 2/3 = (x − 1)²(x + 2)/3 | ok; BUS19 Definition 1.15 has ω = Σdx_i∧dy_i = −dα and its Definition 1.14 the opposite sign, as 2.5 says | none |
| 3.1 twist | ℂ^× with z ↦ z² | H^(−1) of the twist is H⁰(ℂ^×, L_Q) = 0 against ℚ | ok | none |
| 3.2 PV, τ | f = 0; Σz_i², n = 1, 2; x³; stalk χ | Rφ₀ = K[1], pφ₀ = K, τ = (−1)^(dim U); M = (−1)ⁿ on H̃^(n−1)(S^(n−1)), τ = 1; rank 2, primitive cube roots; (−1)^(dim U − 1)(χ(MF) − 1) | ok, with the supplier's Rφ = cone(i^*K → Rψ K) | none |
| 3.3, 3.4 DT sheaf | point with chart (pt, ℂ, z²); smooth curve stabilised by z²; B𝔾_m, 𝔾_m → pt | z ↦ −z changes both identifications by −1; τ = (−1)·1 on both charts; 𝔤 ⊗ 𝔤^∨ = O, then K_(𝔾_m), ℚ[1] | ok | none |
| 4.2 stability, dimensions, GL₂ | 1 → 2 with d = (1,1); d = (0,1), e = (1,0); Sym² in char 2 | Ξ(e) ≤ Ξ(d) ⇔ θ(e) ≤ 0; x₂ ≥ x₁; −χ_Q(e,d) = 1; dim 𝔐_(d,e) − dim 𝔐_(d+e) = χ_Q(d,e); β = 1, α = 1, α = β = 0 | ok | none |
| 4.3 nonemptiness, dimension | (m,n,d) = (1,0,1), (0,1,2), (0,n,d ≤ n), d = 0 | empty, formula 0; empty, formula −2; Gr of dimension nd − d²; a point | ok | none |
| 4.4 zero object, gluability | DVR with zero generic fibre; O ⊕ O[1] | End(E) is nonzero torsion, so t has a kernel and Ext^(−1)(E₀,E₀) ≠ 0: nonzero gluable fibres do not deform to 0; Hom(O, O) ⊆ Ext^(−1) | ok ("open and closed") | none |
| 4.5 H^BM, pushforward | BG connected; pt → B𝔾_m; [𝔸¹/𝔾_m] trivial action | H^BM_n = H^(−n−2 dim G); H^BM_k(ℂ^M∖0) ≠ 0 only for k = 2M, 1; pℋ^(2j+1) = ℚ[1] | ok | none |
| 4.5 Atlases | quotient stack; affine point with étale lift | Čech nerve G^n × S × EG of a principal bundle; colim over points and §5.4 twice | ok (C01 for one citation) | none |
| 5.1 Gieseker | O_C ⊕ O_p; O_X^⊕2 on integral X and on ℙ¹ ⊔ pt | degree-0 τ > degree-1 τ; rank-one subsheaves inject into O_X; destabilised by O_pt ⊕ 0 | ok | none |
| 5.2 slopes | ω = αH, B = bH | both sides (ch₂H − b·ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b·ch₀H³)); μ = (μ_H − b)/α | ok; "exactly when" holds since ch₀ ≠ 0 occurs | none |
| 5.3 Mukai | O_S, k(x) | −2, −1, 0 | ok | none |
| 6.1 Π^vi, K(St) | BGL₂; [GL₂]; E-polynomial mod 2; pt against 𝔾_m × B𝔾_m | ½[BT], [BGL₂] − ½[BT]; 𝕃(𝕃−1)²(𝕃+1); image of [GL_d] nonzero mod 2; χ^na 1 against 0 | ok | none |
| 6.2–6.4 | Vect; 1 → 2; ε̄^(2); Jacobi; skyscraper | (1 + 𝕃)δ₂; [𝔸¹/𝔾_m²] against the point with 𝔾_m²; ½(1 − 𝕃)δ₂, simple pole, Π^vi_1 fixes [BGL₂] − ½[BB]; a(b−c) + b(c−a) + c(a−b) = 0; −χ(X) | ok | none |
| 7.1 degrees | one vertex; 1 → 2; W = 0 | 1·1 ∈ H^(−2)(BGL₂) = 0; k = k₁ + k₂ + χ(γ₂,γ₁) − χ(γ₁,γ₂), shift +1; H^(n − χ(γ,γ)) | ok; DM20 (48) has 𝕃^(⟨d″,d′⟩/2), the shift [−⟨d″,d′⟩] | none |
| 7.2 product | L₁ * L₋₁ on BGL₁²; W = x³/3 − x | character t₁t₂⁻¹ = (𝔤/𝔟)^∨, O(−2), ℂ[−1]; zero fibre {0, ±√3} reduced, W(x) + W(y) singular at (1,−1) with value 0 | ok | none |
| 8.1 roots | A₂ form on ℕ²; −2mn on ℕ; zero form | (m,m) ∈ {2, 6, 8, …}, Σ = {e₁, e₂}; difference 2 − 2s + 4Σm_im_j ≥ 2(s−1)²; Σ = {1}, Φ⁺ = ℕ_(≥1) | ok | none |
| 8.2 cl | three-vertex quiver; cl(i,j) = i + 2j | kernel vector pairs to 0 with each e_i; (m,m) = −2(m₁² + m₁m₂ + m₂²); 8 > 4 + 4 fails; dim M_(e₃) = 8 | ok; DHSMB Assumptions 1–5 as paraphrased | none |
| 9.1 covariance | k[x] with D(xⁿ) = x^(n+1) | D(x²) − x·Dx = 0 against Dx·x = x³; degrees a + b on both sides of Y | ok; JOY21 Definition 4.1 has three axioms only | none |
| 9.2 Y, Ext^∨ | pt, BGL₁ × BGL₁ | (L₁ ⊗ L₂^∨)^⊕2, c₁ = 2(h₁ − h₂) against −2(h₁ − h₂); point classes in degree 2n² | ok; formula is JOY21 (4.10)–(4.11) | none |
| 10.1 Tor₂ | k⟨x,y⟩/(x yⁿ x) | x yⁿ x has two letters x, so it is not in 𝔫I + I𝔫 | ok | none |
| 10.2, 10.4 Milnor fibres | x²; xy; (1 − [μ₂])² | [μ₂]; (n−1)(𝕃−1)𝕃^(−n), MF₀ = 1 − 𝕃; 1 for the fibre product against 𝕃 | ok | none |
| 10.4 A^mot | one spherical object; two orthogonal ones; quantum torus of ℤ² | 𝕃^(n²/2)/[GL(n)]; 𝕃/(𝕃−1)² = (𝕃^(1/2)/(𝕃−1))²; ê₁ê₂ = 𝕃ê₂ê₁ | ok | none |
| 11.1–11.3 | O_C(D); O_C^⊕2; τ₀(1), τ₀(D); stable pairs | n + g − 1; Fitt₀ = (f²) = Ann²; 0 and D·β; (−1)^(k+1)·(−1) = (−1)^k | ok | none |
| unit 5.14 (Segre classes) | double point; node; vector bundle | 2[pt]; i = 1 term 2[pt]; c(E ⊕ O)⁻¹ = c(E)⁻¹ | ok | none |
| unit 1.33 (good moduli) | [𝔸¹/𝔾_m]; [ℙ¹/𝔾_m]; B(ℤ/p), Bμ_p | good; relation not transitive; no, yes | ok; ALP13 Theorem 4.16 (iv) states the bijection | none |
| unit 1.6 (analytic complexes) | skyscrapers at 1 − 1/n; Rj_* off {0} ∪ {1/n}; z² | locally finite; H¹ at 0 infinite-dimensional; ℚ with monodromy −1 | ok | none |
| unit 1.7 (flat pullback) | z ↦ z²; 𝔸¹ → pt; j with d = 1 | 2[𝔸¹]; [𝔸¹]; 0 | ok | none |
| unit 5.4 (Betti descent) | node × 𝔸¹; doubled origin as U and as V; [0,1) ⊔ [1,2] | contractible; extra degeneracy; excluded; two components against one | ok | none |

## Headline theorems and padding

The README's summary has four headlines: the Behrend function of the fat point and of the node
(1.1); the splitting of S_X in characteristic 0 (2.1); the twisted monodromy of
z₁² + ⋯ + z_n² (3.2); the agreement of the two tilt slopes (5.2). The second is stated, with the one
definition it needs. For the other three the module docstring names the missing carriers; at the
pins I found no Chern or Segre class on Chow groups, no perverse sheaves or vanishing cycles, no
Néron–Severi group and no Behrend function or Euler obstruction (the only Chern classes in Tau Ceti
are those of topological vector bundles), so the three are not statable and nothing stands in
their place. Nothing is padding: the theorem needs the kernel of d on field extensions in
characteristic 0 and the lifting of idempotents, and is no single library lemma; the definition has
a real body on native carriers.

## Dependencies

```
depcheck: 39 roadmaps, 149 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary are
open pull requests that add new roadmap folders and are earlier in the merge order; every other
supplier is on main. CountingBundlesAndHallAlgebrasOfCurves is named only as a related roadmap that
is not used. The one lead of the citation search, SchemeAndStackFoundations §5.14, is this
package's own addition. Each row below was resolved again at this round; "text read" means the
section's text was opened and compared with the use, "heading and subject confirmed" that the
section exists under that id and its heading names the object used.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed: stacks in groupoids; algebraic and Deligne–Mumford stacks; inertia; quotient stacks |
| 0.1 | EtaleCohomologyFoundations F.2.5 | main | yes | heading and subject confirmed: compact-support cohomology |
| 0.1 | EtaleCohomologyFoundations F.4.2–F.4.3 | main | yes | heading and subject confirmed: classical realization and finite-level limits; comparison |
| 0.1 | EtaleCohomologyFoundations F.4.5 | main | yes | heading and subject confirmed: rational realization and finite-dimensional cohomology |
| 0.2 | NashBlowups §§2.1–2.2 | main | yes | heading and subject confirmed: definition; properness and the modification property |
| 0.2 | SchemeAndStackFoundations §5.2 | main | yes | heading and subject confirmed: proper pushforward, flat pullback |
| 0.2 | SchemeAndStackFoundations §5.4 | main | yes | heading and subject confirmed: projective bundles and Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | addition of this package | yes | unit read in full; its double-point and node Checks recomputed (2[pt], 2[pt]) |
| 0.3 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed: analytic local models and scheme analytification |
| 0.3 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed: holomorphic cotangent and canonical bundles |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 1.1 | SchemeAndStackFoundations §5.5 | main | yes | heading and subject confirmed: normal cones, deformation to the normal cone |
| 1.1 | VirtualFundamentalClass §1.5 | main | yes | heading and subject confirmed: normal cones and deformation |
| 1.1 | VirtualFundamentalClass §5.3 | main | yes | heading and subject confirmed: intrinsic normal cone |
| 2.1 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 2.1 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 2.4 | SchemeAndStackFoundations §1.22 | main | yes | heading and subject confirmed: quasi-coherent modules on stacks |
| 2.4 | SchemeAndStackFoundations §1.15 | main | yes | heading and subject confirmed: torsors, torsor classes and the multiplicative group |
| 2.4 | SchemeAndStackFoundations §2.11 | main | yes | heading and subject confirmed: Hilbert 90, the Kummer sequence |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | heading and subject confirmed: stalks and pullback of powers; the determinant of an extension |
| 2.4 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed |
| 2.5 | ComplexManifolds §§7.1–7.5 | main | yes | heading and subject confirmed: trivializations, gluing, line bundles, normal bundle, cotangent and canonical bundles |
| 2.5 | ComplexKahlerGeometry §1.3 | main | yes | heading and subject confirmed: type calculus |
| 2.5 | ComplexKahlerGeometry §2.5 | main | yes | heading and subject confirmed: holomorphic-form sheaves |
| 2.5 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | text read: D^b_c on X^an for separated complex varieties, six operations, Verdier duality; perverse t-structure |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | addition of this package | yes | unit read in full; Checks recomputed |
| 3.1 | SchemeAndStackFoundations §1.15 | main | yes | heading and subject confirmed |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | main | yes | text read: §1.4 sets pφ_f = Rφ_f[−1] with Rφ the cone of specialization, so pφ_0 = id as the first Check of 3.2 says |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | text read |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | addition of this package | yes | as for 3.1 |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read: f^* for algebraic maps (smooth pullback) |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1 | open head (new roadmap) | yes | heading and subject confirmed: test rings and their comparison functors |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.2 | open head (new roadmap) | yes | heading and subject confirmed: the module-category functor |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.4 | open head (new roadmap) | yes | heading and subject confirmed: perfect, almost perfect and locally free modules |
| 4.1 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | heading and subject confirmed: prestacks and their points |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | main | yes | heading and subject confirmed: animation; animated rings and their modules |
| 4.1 | DGAInfinity §1.2 | main | yes | heading and subject confirmed: dg categories |
| 4.1 | DGAInfinity §1.3 | main | yes | heading and subject confirmed: dg modules and bimodules |
| 4.1 | DGAInfinity §5.5 | main | yes | heading and subject confirmed: triangulated closure, perfect modules |
| 4.1 | DerivedModuleAlgebra Layer 4 | main | yes | heading and subject confirmed: perfect complexes, finite models and effectivity |
| 4.2 | QuiverRepresentations §0.1 | main | yes | heading and subject confirmed: multiplication and generators (path algebra); the roadmap's folder is `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/` |
| 4.2 | QuiverRepresentations §1.1 | main | yes | heading and subject confirmed: vertex spaces and elementary representations |
| 4.2 | SchemeAndStackFoundations §1.17 | main | yes | heading and subject confirmed: categorical and geometric quotients |
| 4.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed: quotient stacks |
| 4.2 | SchemeAndStackFoundations §1.33 | addition of this package | yes | unit read in full; Alper's Theorem 4.16 (iv) opened: it states the bijection the unit uses |
| 4.2 | ZigzagPreprojective §6.1 | main | yes | heading and subject confirmed: Ginzburg algebras and Calabi–Yau completions |
| 4.3 | SchemeAndStackFoundations §1.17 | main | yes | heading and subject confirmed |
| 4.3 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed: Hilbert and Quot schemes |
| 4.4 | SchemeAndStackFoundations §1.19 | main | yes | heading and subject confirmed: algebraic stacks |
| 4.4 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed: derived categories of quasi-coherent complexes |
| 4.4 | SchemeKTheoryOperations §1.3 | main | yes | heading and subject confirmed: perfect objects and derived operations |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | main | yes | heading and subject confirmed: inertia subgroups and rigidification |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | heading and subject confirmed: Picard stack carriers |
| 4.4 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed: algebraicity of the coherent-sheaf stack |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.5 | EtaleHomotopyTypes §5.2 | main | yes | heading and subject confirmed: Betti realization of simplicial varieties |
| 4.5 | EtaleHomotopyTypes §5.4 | addition of this package | yes | unit read in full; it now states the topological step for continuous maps with local sections, which 4.5 uses for S^an × EG^an |
| 4.5 | AlgebraicTopology Layers 2 and 6 | main | yes | heading and subject confirmed: relative singular chains and homology; cohomology, products, duality |
| 4.5 | AlgebraicTopology §6.0 | main | yes | text read: restriction towers of singular cochains and Tau Ceti's Milnor sequence, stated for skeletal towers of CW pairs (applied in 4.5 to the stages BU(r)) |
| 4.5 | Orbifolds §4.3 | main | yes | text read: realization descent for a numerable surjective submersion; cited as the method only |
| 4.5 | Orbifolds §4.9 | main | yes | text read: the lemma is for thin realizations of proper simplicial spaces (C01) |
| 4.5 | CharacteristicClasses C1.1b | main | yes | text read: EG for Hausdorff G, principal charts, the locally finite ψ_i subordinate to V_i |
| 4.5 | CharacteristicClasses C3.2 | main | yes | heading and subject confirmed: Stiefel–Whitney and Chern classes |
| 4.5 | CharacteristicClasses C3.4 | main | yes | text read: H^*(BU(r); ℤ) = ℤ[c₁, …, c_r], 'Compare stabilization and rank restrictions' |
| 4.5 | CharacteristicClasses C5.2 | main | yes | heading and subject confirmed: torus Chern–Weil isomorphism and Borel's theorem (first Check only) |
| 4.5 | TopologicalKTheory T1.6a | main | yes | text read (label line): stable Grassmannian carriers and classification |
| 4.5 | TopologicalKTheory T1.6d | main | yes | text read (first sentence): 'On BO×ℤ and BU×ℤ also add the integer components' |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read: compactly supported cohomology, RΓ_Z, proper direct image |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read: perverse cohomology pH^j |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | addition of this package | yes | unit read in full; Checks recomputed |
| 5.1 | SchemeAndStackFoundations §2.6 | main | yes | heading and subject confirmed: quasi-coherent cohomology |
| 5.1 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 5.1 | MinimalModelProgramDictionary §7.3 | open head (new roadmap) | yes | heading and subject confirmed: slope stability and Gieseker stability |
| 5.2 | BridgelandStability §7.1 | main | yes | heading and subject confirmed: torsion pairs and the Happel–Reiten–Smalø tilt |
| 5.2 | BridgelandStability §7.2 | main | yes | heading and subject confirmed: tilting stability conditions |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | main | yes | heading and subject confirmed: abstract intermediate extension and torsion tilting |
| 5.2 | SchemeAndStackFoundations §5.8 | main | yes | heading and subject confirmed: Grothendieck–Riemann–Roch and Hirzebruch–Riemann–Roch |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 | main | yes | heading and subject confirmed: the relative numerical group; numerical Néron–Severi theorem |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | heading and subject confirmed: ampleness |
| 5.3 | SchemeAndStackFoundations §5.8 | main | yes | heading and subject confirmed |
| 5.3 | SchemeAndStackFoundations §5.10 | main | yes | heading and subject confirmed: Riemann–Roch on surfaces, numerical equivalence |
| 5.3 | K3Surfaces §0.1 | main | yes | heading and subject confirmed: surface and differential objects |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | main | yes | heading and subject confirmed |
| 5.4 | BridgelandStability §2.2 | main | yes | heading and subject confirmed: pre-stability conditions |
| 5.4 | BridgelandStability §3.1 | main | yes | heading and subject confirmed: the support property |
| 5.4 | BridgelandStability §0.1 | main | yes | heading and subject confirmed: filtrations and slicings |
| 5.4 | BridgelandStability §1.2 | main | yes | heading and subject confirmed: the t-structures of a slicing |
| 5.4 | SchemeAndStackFoundations §1.33 | addition of this package | yes | as for 4.2 |
| 5.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | heading and subject confirmed |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | main | yes | heading and subject confirmed: the scissor ring and motivic measure |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 6.1 | ReductiveGroups §7.1 | main | yes | heading and subject confirmed: Borel subgroups and maximal tori |
| 6.1 | GroupSchemesOverABase §3.5 | main | yes | heading and subject confirmed: centralizers and normalizers |
| 6.2 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed |
| 6.2 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 6.4 | GrothendieckEulerForms §5.4 | main | yes | heading and subject confirmed: the Ext-Euler value |
| 6.4 | GrothendieckEulerForms §7.2 | main | yes | heading and subject confirmed: numerical quotients |
| 6.4 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed |
| 7.1 | QuiverRepresentations §4.1 | main | yes | heading and subject confirmed: projective resolutions and native Ext |
| 7.1 | GrothendieckEulerForms §5.8 | main | yes | heading and subject confirmed: quiver comparison |
| 7.1 | AlgebraicTopology Layer 6 | main | yes | heading and subject confirmed |
| 7.1 | SchemeAndStackFoundations §1.33 | addition of this package | yes | as for 4.2 |
| 7.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed |
| 7.2 | SchemeAndStackFoundations §1.22 | main | yes | heading and subject confirmed |
| 7.2 | SchemeAndStackFoundations §1.22a | main | yes | heading and subject confirmed: cohomologically affine morphisms and linearly reductive group schemes |
| 7.2 | SchemeAndStackFoundations §2.6 | main | yes | heading and subject confirmed |
| 7.2 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | open head (new roadmap) | yes | text read: classical quotient stacks [X/G]; parts (b) and (d) compare the heart and its bounded-below derived category for X affine |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | main | yes | heading and subject confirmed: Verdier quotients, compactness and group actions |
| 7.2 | StablePeriodicCurved §2.4 | main | yes | heading and subject confirmed: Iwanaga–Gorenstein rings and the singularity category |
| 7.2 | StablePeriodicCurved Layer 7 | main | yes | heading and subject confirmed: matrix factorizations |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read: external product, proper (finite) direct image |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read: intermediate extension j_!* |
| 8.2 | SchemeAndStackFoundations §1.33 | addition of this package | yes | as for 4.2 |
| 9.1 | AffineLieAlgebras §A6.1 | main | yes | heading and subject confirmed: formal vertex algebras and the Borcherds identity |
| 9.2 | CharacteristicClasses C3.2 | main | yes | heading and subject confirmed |
| 9.2 | CharacteristicClasses C3.4 | main | yes | text read |
| 10.1 | DGAInfinity §2.3 | main | yes | heading and subject confirmed: A∞ categories and functors |
| 10.1 | DGAInfinity §3.4 | main | yes | heading and subject confirmed: Kadeishvili's theorem |
| 10.1 | DGAInfinity §9.2 | main | yes | heading and subject confirmed: dualizing bimodules and Calabi–Yau structures |
| 10.2 | JetSchemesAndArcSpaces §4.1 | main | yes | heading and subject confirmed: the jet scheme |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | main | yes | heading and subject confirmed |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | heading and subject confirmed |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | main | yes | heading and subject confirmed: other adequate quotients |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | main | yes | heading and subject confirmed: realizing pure motives and identifying homological quotients |
| 10.4 | ScatteringDiagrams §0.3 | main | yes | heading and subject confirmed: filtered algebras and their completions |
| 10.4 | ScatteringDiagrams §4.3 | main | yes | heading and subject confirmed: quantum coefficients |
| 10.4 | BridgelandStability §0.1 | main | yes | heading and subject confirmed |
| 10.4 | BridgelandStability §3.1 | main | yes | heading and subject confirmed |
| 11.1 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed |
| 11.1 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | main | yes | heading and subject confirmed: the enhanced derived category; quasicoherent derived sheaves |
| 11.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed: line bundles with a section |
| 11.2 | SchemeAndStackFoundations §3.4 | main | yes | heading and subject confirmed: Picard groups: divisor classes |
| 11.2 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 11.2 | SchemeAndStackFoundations §5.10 | main | yes | heading and subject confirmed |
| 11.3 | TopologicalKTheory T1.6a, T1.6d | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C3.2, C3.4 | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C6.2 | main | yes | heading and subject confirmed: the Chern character |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | addition of this package | yes | as for 4.5 |
| 11.3 | AlgebraicTopology §4.5 | main | yes | text read: mapping cylinders, and the comparison of a pair with the mapping-cone homotopy cofibre |
| 11.3 | AlgebraicTopology Layer 6 | main | yes | heading and subject confirmed |
| 1.6 (unit, MixedHodgeModulesAndIrregularHodgeTheory) | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | main | yes | heading and subject confirmed: enhanced derived sheaf categories … coherent derived functors; tensor, Hom, pullback, pushforward |
| 1.6 (unit) | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 1.7 (unit, MixedHodgeModulesAndIrregularHodgeTheory) | ComplexComparisonPartII §§C-1.1, C-1.2 | main | yes | heading and subject confirmed: analytic local models; complex analytic quotients and completed stalks |
| 5.4 (unit, EtaleHomotopyTypes) | Orbifolds §4.3 | main | yes | text read: as the method; the unit proves the topological step itself |
| 5.4 (unit) | Orbifolds §4.9 | main | yes | text read: the unit supplies the passage from fat to thin (freely added degeneracies, clopen latching) |
| 5.4 (unit) | CharacteristicClasses C1.2b | main | yes | heading and subject confirmed: bundle and coefficient comparisons |
| 5.4 (unit) | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 5.4 (unit) | GeneralizedCohomology §G2.1 | main | yes | heading and subject confirmed: pointed simplicial substrate and the Kan–Quillen model |

The additions are placed after the last unit of their layers as main has them (1.32 and 5.13 in
SchemeAndStackFoundations, 1.5 in MixedHodgeModulesAndIrregularHodgeTheory, 5.3b in
EtaleHomotopyTypes); the units for SchemeAndStackFoundations cite only sections of that roadmap,
which exist. None carries a record line, a gap or a source outside the locators the READMEs give.

## Verified sound

- Declarations read: 2 of 2. README targets read: 39 sections in 12 layers, every line, with the
  Conventions, the scope section and the supplier contracts; the 5 added units read in full.
- Checks: all 189 Check bullets read; every one that states a value recomputed (tables above); none
  false, none found that the evident wrong variant also passes where one is named.
- Sibling citations checked: 155 (table above), all found; 34 compared with the section's text
  (24 on main or at an open head, 10 to the added units), the rest by heading and subject.
- Library names: the Tau Ceti and Mathlib declarations named in the README and the docstring were
  found at the pins under the namespaces written (`AlgebraicGeometry.Scheme.Hom.normalCone`,
  `AlgebraicGeometry.Scheme.constructibleSheaf`, `TauCeti.AlgebraicGeometry.StackInGroupoids`,
  `CategoryTheory.Over.actionQuotient`, `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`,
  `TauCeti.FormalVertexAxioms`, `TauCeti.PathAlgebra.cyclicDerivative`, the two Fitting ideals,
  `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`,
  `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper`,
  `Ideal.Quotient.factorₐ`, `Ideal.pow_le_self`).
- Source locators opened this round: about 30, in 9 sources, all agreeing with the claim made at them.
  JOY21 Assumption 4.4 with (4.3)–(4.6), Definition 4.5 with (4.10)–(4.11), Theorem 4.6 and
  Definition 4.1 (`JOY21` lines 3057–3152); BUS19 Definitions 1.14–1.16 and the charts of §2
  (`BUS19` lines 576–593, 680–700); ALP13 Theorem 4.16 (`ALP13` line 788); DM20 (48)–(49) (`DM20`
  line 1674); JOY06 Definitions 5.1 and 5.5; DHSMB Assumptions 1–5 and 7 (`DHSMB` lines 951–999,
  1284); KS08 §6.2 with Definition 17, Step 5, Theorem 7, Definition 18, Proposition 7 and the
  pages of §§3.1–6.4 from its contents; BMT14 Definition 3.2.3; JOY15 conventions and Theorem 2.1.
  The two questions pass a left open are answered: BUS19 Definition 1.15 does put ω = −dα on the
  cotangent bundle, and DHSMB Assumption 3 does ask for a separated scheme whose connected
  components are of finite type.
- Ownership: the Behrend function, d-critical loci, good moduli spaces, Segre classes of cones and
  analytically constructible complexes have no other owner on main or in the open roadmaps
  searched; the roadmaps closest in vocabulary (BridgelandStability, VirtualFundamentalClass and its
  Part II) are cited for what they own and restated nowhere.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no pull-request number, process narrative or
  machine path in the README, the Lean file or the units; the change touches only the package
  folder.

## Not verifiable

- About 230 source locators were not reopened this round; round 1 pass b matched 116 of them by
  number and printed page. AHLH23, LIE06, TV07, LW15, MR24, NES25, MSY25, HAI24, GS26, GRO19, DAV24,
  FT24, REI05, PAD23, PT24C3, BRI12, JOY07A–C, BEH09, BM14, KS11, DHSM, PT09, DL01, PTK3 and VER76
  were not opened by me.
- The cited existence theorems (BBDJS15 Theorems 5.4 and 6.9, BBBJ15 Theorem 4.8, JS12 Theorems
  2.11 and 5.14, AHLH23 Theorem 7.27) were not re-derived. The extension of DM20 Propositions 2.16
  and 2.17 to every perverse sheaf on a quotient stack (4.5) is the README's reading of a proof; I
  read it for plausibility only.
- No Lean was elaborated in this pass.
- WeakStabilityConditions, an open roadmap close in vocabulary, was not among the 41 checkouts
  given; ownership against open pull requests outside those and the roadmap search was not checked.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), in its extension to K-schemes, printed pp. 8–9: the source says the sheaf splits as constants plus the reduced part over any algebraically closed field of characteristic not 2; it should be characteristic 0, since the p-th power of the coordinate on the affine line is a non-constant section; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, printed p. 68: the source says a graded vertex algebra satisfies the identity, creation and weak commutativity axioms; it should also require translation covariance of the state-field map, which those do not imply; affects nothing.
- **Misprint** in BMT14 at Definition 3.2.3, printed p. 12: the source says the tilt slope of a subobject is compared with the twisted slope of the quotient; it should be the tilt slope of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, §3.3, printed pp. 53–54: the source says the quadratic summand is half the second composition applied to the element twice; it should be half the pairing of the first composition of the element with the element; affects nothing.

## Copyright, licences and scope

Wording: 13 passages were set beside the source at its locator, in 9 sources: the data of 9.2
against JOY21 Assumption 4.4 and Definition 4.5; the Data and Axioms of 9.1 against JOY21
Definition 4.1; the L-charts and the Liouville form of 2.5 against BUS19 Definitions 1.14–1.15 and
§2; the points bullet of the unit on good moduli spaces against ALP13 Theorem 4.16; the twisted
product of 7.1 against DM20 (48); the stack pushforward and the pullback of 0.1 against JOY06
Definitions 5.1 and 5.5; the six assumptions of 8.2 against DHSMB §§4.2–4.3; the potential of 10.1
against KS08 Proposition 7; the tilt slope of 5.2 against BMT14 Definition 3.2.3; the splitting of
2.1 against JOY15 Theorem 2.1. No sentence is reproduced or followed clause by clause. The longest
shared runs are formulas and hypotheses that can be written one way ("proper and representable",
three words, at `DHSMB` line 953; "with the zero section", four words, at `BUS19` line 695).

Arrangement: KS08 has the largest share, 40 of 358 source citations, all but one in Layer 10. Its
contents run: stability data and wall-crossing in graded Lie algebras (§2); ind-constructible
categories, the stack of objects, potentials, the topology on stability structures (§3); motivic
functions, the motivic Milnor fibre, an integral identity, an equivalence relation (§4);
orientation data (§5); the motivic Hall algebra and the quantum torus (§6); the quasi-classical
limit (§7); quivers and cluster transformations (§8). Eleven of the twelve layers have no
counterpart there, and §§2, 7 and 8 are no layer. Inside Layer 10, 10.1 takes §§3.1–3.3 together,
10.2 is built on DL01 and uses §4.3 only for formal germs, 10.3 is §5.2, and 10.4 draws on §§2.2,
3.4, 4.1–4.5, 5.1 and 6.2–6.4 at once; the order is forced by the `*Needs:*` lines (10.2 needs the
potential of 10.1; 10.4 needs 10.1–10.3).

Reuse: no table, figure, list of examples or numerical data is taken over. The two Lean
declarations match no public formalisation that I know.

Source independence: 13 passages compared with 9 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

Research link: The sections define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, and Joyce (2021) vertex algebras; rests on the README's summary and these sources as read.

## For the human reviewers

- **Scope/licence.** 9.2 rests on JOY21, an arXiv manuscript (arXiv:2111.04694v1) for which the reference list gives no journal; BLM24 Theorem 4.3, published, restates the construction and is cited beside it.
- **Scope.** DHSM, DHSMB (Layer 8) and GRO19 (class D in 4.5) appear in the reference list as arXiv preprints only; whether they have since been published was not checked.
- **Not tested.** The journal data given for GS26 and PTK3 (volumes dated 2026) were not checked against the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ca2abcaa5324a7a0d668ffaef22f412073f6389", "job": "RT-DonaldsonThomasTheoryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
