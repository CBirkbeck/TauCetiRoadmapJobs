<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27778#issuecomment-7522352899 -->
Red team round 2 pass a (claude) of c898abd

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources (abramovich-temkin2017 §5.1.2 and Lemma 5.1.3 beside 0.2 and 1.3; abramovich-karu2000 Proposition 3.1 and Lemma 5.2 beside 7.1 and 7.3; thuillier2007 §3 beside 9.2; illusie-temkin2014-viii Lemma 3.4.3 beside 5.1 and the Tor contract; brown-mazzon2019 (1.10.5) beside 9.2; adk2013 §2.5.2 and niziol2006 Corollary 5.7 beside 8.3; denef2013 Proposition 3.3 beside 9.3; atw2020 Proposition 2.1.1 beside 6.5), none shared beyond a formula the definition forces; largest share niziol2006, 36 of about 163 locators; contents compared with niziol2006: independent (its §§2.1, 2.2, 3, 4, 5.1, 5.2, 5.3 fall in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, out of order, and Layers 0, 1, 4, 7, 9 have no counterpart).

**Research link:** Layers 3–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used by Abramovich–Karu (2000) for weak semistable reduction, Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2017, 2019) for factorization; rests on the README's Summary and Downstream consumers and on abramovich-karu2000 and abramovich-temkin2017 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 9.2 is false over an imperfect field: a strict normal crossings divisor on a smooth k-variety need not be a toroidal embedding over k

   A reader of the second Check of 9.2 (line 1386), "A simple normal crossings divisor on a smooth
   k-variety is a simple toroidal embedding over k", takes k arbitrary, since the Check just before it
   is about imperfect fields and the Examples of Layer 9 (line 1458) list "snc pairs over imperfect
   fields"; and the only normal crossings notion the roadmap has is the absolute one of
   SchemeAndStackFoundations §4.17 used in 2.3 (a) and 6.1 (regular components), "simple normal
   crossings" being defined nowhere. With that reading the sentence is false. Let k be imperfect of
   characteristic p, `a ∈ k ∖ k^p`, `X = A¹_k` and `D = V(x^p − a)`. Then X is smooth over k and D is
   one reduced closed point with residue field `L = k(a^{1/p})`, a regular Cartier divisor: a strict
   normal crossings divisor, and `(X, X ∖ D)` is a toroidal scheme by 2.3 (a). It is not a toroidal
   embedding over k: an étale V → X with an étale chart γ : V → Z to a toric variety such that
   `V ∖ D_V = γ⁻¹(T)` would make `D_V = γ⁻¹(Z ∖ T)` étale over the boundary of the toric curve Z,
   which is étale over k, while `D_V` is étale over `D = Spec L` and nonempty for some V, so that a
   separable extension of L would be separable over k, against L/k purely inseparable of degree p.
   The same instance through the first statement of 9.2: the pair is not log smooth over k, since for
   every unit u, `d(u·(x^p − a)) = (x^p − a)·du` vanishes on D, so no chart `1 ↦ u(x^p − a)` is étale
   over `A¹_k`. Values on each side: stated, "simple toroidal embedding"; computed, toroidal scheme,
   not log smooth over k, no étale chart. Thuillier says so himself at the opening of his §4
   (thuillier2007 lines 2346–2347): the toroidal formulation of normal crossings divisors needs k
   perfect. The first Check of 9.2 is the case of empty boundary of the same phenomenon.

   Smallest repair, in that Check: "A divisor on a smooth k-variety whose components are smooth over
   k and cross transversally (for k perfect: a strict normal crossings divisor,
   SchemeAndStackFoundations §4.17) is a simple toroidal embedding over k; over an imperfect k
   regular components are not enough: `V(x^p − a) ⊆ A¹_k`, `a ∉ k^p`, is a strict normal crossings
   divisor, `(A¹_k, A¹_k ∖ D)` is a toroidal scheme (2.3 (a)), and it is no toroidal embedding over
   k." Tested on the instance: components smooth over k excludes D (L/k is not separable); for
   `xy = 0` in `A²_k` the identity chart works over every k. In the Examples of Layer 9, "snc pairs
   over imperfect fields" would then read "snc pairs over imperfect fields, toroidal schemes that
   need not be toroidal embeddings over k".

One finding (P2), one small correction, two format notes. The finding is a one-sentence repair in a
Check of 9.2; no stated theorem, no Lean declaration and no supplier citation is affected. All ten
remarks of round 1 are repaired at this head and no repair introduced an error.

## Round 1 remarks at this head

| Round 1 remark | Repaired passage at this head | Status |
|---|---|---|
| Pass a, F01 (P2): line and conic Checks of 3.1 and 3.4 false when `L ∩ C` is one point of degree 2 | 3.1, third Check (lines 531–535): "a smooth conic C meeting in two k-rational points (for instance k algebraically closed and C transverse to L)", with the real pair as control, "four strata"; 3.4, second Check (lines 622–626): same hypothesis, and for the real pair "a single quadrant with its two rays and its zero cell" | repaired. Recomputed: over ℝ, `z = 0`, `x² + y² = z²` meet in one closed point with residue field ℂ; strata 1 + 2 + 1 = 4; cells 1 + 2 + 1 = 4 |
| Pass a, C01: the identity for every k attributed to Abramovich–Temkin 2017, Lemma 5.1.3 | 1.3 (lines 289–290, 324–326): "Lemma 5.1.3 for the consequence of the third statement for blow-ups … the identity for every k is proved by the route here"; docstring of `exists_pow_monomialIdeal_saturatedMultiple`: "after … Lemma 5.1.3, which states the consequence for blow-ups" | repaired; agrees with abramovich-temkin2017 lines 1898–1913 |
| Pass a, N01: numbering of Abramovich–Temkin 2019 | References (line 1680): "numbering of arXiv:1606.08414v1" | repaired |
| Pass b, C01: normality of `ℤ[Q]` owned by GroebnerGeometry §2.3 | 1.3 (lines 303–308): "this is GroebnerGeometry §2.3 over the integrally closed domain ℤ", log-regular route kept as a second one; §2.3 in the `*Needs:*` of 1.3, the Layer 1 Dependencies, the contracts and Scope | repaired. GroebnerGeometry §2.3 on main says: over an integrally closed domain R, `R[S]` is integrally closed exactly when S (finitely generated) is saturated; the Q of the route is finitely generated |
| Pass b, C02: "carry X₀ to the torus" in 9.2 | 9.2 (lines 1348–1350): "under which the preimage of X₀ in V is the preimage of the torus" | repaired; agrees with thuillier2007 lines 1454–1462. `A² ∖ V(xy(x − y))` with the identity chart: preimage of `G_m²` is `A² ∖ V(xy)`, excluded |
| Pass b, C03: Zariski property of an snc pair attributed to 2.2 | 2.3 (a) (lines 450–455): local equations give a chart `ℕ^r → O_X(V)` on a Zariski neighbourhood, "and a log structure with charts on a Zariski cover is Zariski (2.1)" | repaired; no loop (2.1 needs nothing of Layer 3) |
| Pass b, C04: "not log regular" cited to a section that says "not snc" | 2.2, fourth Check (lines 431–435): `M̄ = ℕ³`, `O_x/I_x = k^s`, "`2 = 0 + 3`"; §0.8 kept for the snc remark only | repaired |
| Pass b, C05: Tor-vanishing cited to Illusie–Temkin, Lemma 3.4.6 | contract of `gap:log-regular-tor-independence` (lines 1599–1600): "proof of Lemma 3.4.3 and §3.4.5" | repaired; the vanishing is at illusie-temkin2014-viii line 1271 and lines 1279–1280 |
| Pass b, N01: "the corrected route of 1.3" | 5.3 (lines 934–935): "with the route of 1.3" | repaired |
| Pass b, N02: threshold of 1.3 against that of Abramovich–Temkin | 1.3 (lines 326–328): "the least n₀ for the identity is at least the saturation threshold of Abramovich–Temkin 2017, §5.1.4 … 5.3 and 5.4 need only the existence of an n₀" | repaired; §5.1.4 (abramovich-temkin2017 lines 1914–1916) defines the threshold as the least n(P, I) for which the lemma holds, and the identity at all n ≥ n₀ gives the equality of blow-ups at all n ≥ n₀ |

## C01 — The map `s ↦ s^p` is called toroidal "in the sense of Abramovich–Karu, Definition 1.2", a definition made in characteristic 0 only

The second Check of 7.1 (line 1166) and the first Check of 9.3 (lines 1446–1448) attribute to
Abramovich–Karu a notion in characteristic p; their paper works throughout over an algebraically
closed field of characteristic 0 (abramovich-karu2000 line 10), so Definition 1.2 says nothing
about `s ↦ s^p`. What the Checks mean, and what is true, is that the map satisfies the wording of
that definition read in characteristic p (it is a toric morphism of local models). Saying "satisfies
the condition of Abramovich–Karu, Definition 1.2, read verbatim in characteristic p" in both places
would settle it; the mathematics of the two Checks is unchanged (`dlog s ↦ p·dlog s = 0`).

## N01 — In the lifting criterion of 1.2 "factors through" means "as a morphism of log schemes"

For the log point of the second Check, `(a, b) ↦ a + 2b`, the underlying point (the origin) lifts as
a scheme morphism to every point of the exceptional line in either chart, so "exactly when" and
"unique" (lines 246–248) hold only for log factorizations, as the route shows. Add "as a morphism
of log schemes" after "factors through `Spec ℤ[P_τ] → A_P`". In 4.2 nothing is needed: there the
lift of schemes is unique because V is dense in the reduced Y.

## N02 — The last Check of 7.1 uses 6.1, which its `*Needs:*` line does not list

"The snc support `X ∖ U_X`" for a regular toroidal X (line 1172) is the third statement of 6.1.
6.1 needs 3.1, 3.3 and 4.1 only, so listing it creates no cycle; add "6.1 (for the last Check)".

## The adversarial pass: record

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `saturatedMultiple` (Lean; 0.2, 1.3) | n = 0; G = ∅, n ≥ 1; G = {(2,0),(0,2)}, n = 1, p = (1,1) | n = 0: card s = 0, s = ∅, `c·p ∈ P`: all of P. G = ∅: no multiset of card cn ≥ 1: ∅. (1,1): c = 2, s = {(2,0),(0,2)}, `2p − (2,2) = 0 ∈ P`: member | equals `(nJ)^sat` of the README | none |
| `monomialIdeal` (Lean) | S = ∅; S = P | ⊥; contains `x⁰ = 1`: ⊤ | as README | none |
| `isIntegral_reesAlgebra_monomialIdeal_iff` | G = ∅; f = xy·t for G = {(2,0),(0,2)}; f of degree 0; σ = 0 (P = M a lattice) | G = ∅: `reesAlgebra ⊥` = constants; f integral over the domain `ℤ[P]` iff constant; right side `f₀ ∈ ⊤`, `f_n ∈ ⊥`: constant. xy·t: `(xy t)² = x²y² t²`, `x²y² ∈ I²`; (1,1) ∈ `J^sat`. Degree 0: `(0J)^sat = P`: always. σ = 0: `ℤ[M]` Laurent, every nonempty J is M, both sides "all f" | true as typed | none |
| `exists_pow_monomialIdeal_saturatedMultiple` | k = 0; n = 0; G = ∅ with n₀ = 1; G = {(2,0),(0,2)}; the ℕ³ ideal | k = 0: ⊤ = ideal of `sat(0) = P` = ⊤. n = 0: `⊤^k = ⊤`. G = ∅: `⊥^k = ⊥` for k ≥ 1 and `sat(kn) = ∅`. ℕ²: `k·{a + b ≥ 2n} = {a + b ≥ 2kn}`, n₀ = 0 serves. ℕ³: fails at n = 1, k = 2 (next row), so the quantifier ∃ n₀ is needed | true | none |
| 1.3 Check, `21a + 14b + 6c ≥ 42` in ℕ³ | (1,2,6) | weight 21 + 28 + 36 = 85 ≥ 84: in `(2J)^sat`. Not in 2J: a summand below it needs weight 42 or 43; a = 0: `14b + 6c` with b ≤ 2, c ≤ 6 takes 42 only at (0,7), 43 never; a = 1: `14b + 6c ∈ {21, 22}` has no solution. The displayed sum: (6+1, 12+2, 35+4+3) = (7,14,42), 14 points, weights 42, 42, 42, 45, 46 | as stated | none |
| 1.3 Checks, `(x², y²)`, `(x², y)` | charts; `ord_J` | `y² = s x²`; `ord = 2 min(a,b)`; `min(2a, b)` breaks on the ray (1,2); det⟨(1,0),(1,2)⟩ = 2 | as stated | none |
| Conventions, A₁ witness | basis f₁ = (1,1), f₂ = (1,−1) | (2,0) = f₁ + f₂, (0,2) = f₁ − f₂, (1,1) = f₁: `P = {x ≥ |y|}`; `σ_P = {p ≥ |q|}`, det of (1,1), (1,−1) = −2; (1,−1) kills f₁ + f₂ | as stated | none |
| 0.2 bijection `J ↦ ord_J` | ψ = min((1,0),(0,1)); `(−1,0) + ℕ²`; `min(a, √2 b)` | `J_ψ = {m₁ ≥ 0, m₂ ≥ 0, m₁ + m₂ ≥ 1}`, the maximal ideal, `ord = min(a,b)`; `ord = −a` < 0 off the ideal case; value √2 at (0,1), not integral | consistent | none |
| 1.2 lifting criterion | log point, `(a,b) ↦ a + 2b` and `a + b` | ray (1,2) ∈ ⟨(1,1),(0,1)⟩ only; `y/x ↦ 1`, `x/y ↦ −1 ∉ ℕ`; scheme lifts exist in both charts (the whole exceptional line) | true for log factorizations | N01 |
| 3.1 and 3.4 Checks, line and conic | k = ℂ, `z = 0`, `xz = y²`; k = ℝ, `z = 0`, `x² + y² = z²` | 2 + 2 + 1 = 5 strata, two quadrants on the same two rays; 1 + 2 + 1 = 4 strata, one quadrant | as stated at this head | none |
| 3.3, `M̄_x` = Cartier boundary divisors on the star | a component D meeting the star in a stratum T | D is a union of strata and closed, the closure of T contains S: D ⊇ S ∋ x, so restriction to `O_{X,x}` is injective; `M̄^gp` is constant on the irreducible S | holds | none |
| 4.4 route, steps 3–5 | boundary point of an image cone; two relative interiors meeting | the cone map is injective on `σ_{x′}`; a boundary point of the image is the image of a proper face (pull back a supporting hyperplane); the meet of two relative interiors is open in a rational subspace, so it has a rational point | route sound given the declared gap | none |
| 4.5 Check, blow-up of a point of an axis | complexes | `Σ_{X′}`: quadrants ⟨L₁, E⟩ and ⟨L₁, L₂⟩ on the common ray L₁; `Σ_π` maps ⟨L₁, E⟩ to the ray of `x = 0` by `(a, b) ↦ a + b`, not injective, so no common Z | as stated | none |
| 5.1 Check, A₁ vertex ideal | u = a(1,1) + b(1,−1); u = (2,0) | `min(p+q, p, p−q) = p − |q| = 2 min(a,b)`; at (2,0): 2, ray coordinates (1,1), minimum 1 | as stated | none |
| 5.2 universal property | g factoring through `X_J`; Y with `J·O_Y` invertible | the pull-back of an invertible monomial ideal is generated by a monomial, nonzero on the dense V: invertible; conversely one monomial generates, the quotients lie in `M_Y`, so `ord_J ∘ Σ_g` is one linear piece | both "exactly when" agree | none |
| 5.3 second statement | the normalized Rees algebra as Veronese | X normal, `I ≠ 0` on each component: closure in `O_X[t]` is the normalization; `((nJ)^sat O_X)^k = (knJ)^sat O_X` for n ≥ n₀ | holds given the Tor gap | none |
| 6.2 Check, non-commuting star subdivisions | `e₁ + e₂` then `e₂ + e₃`; the reverse | ⟨e₁,e₁₂,e₃⟩, ⟨e₂,e₁₂,e₂₃⟩, ⟨e₁₂,e₃,e₂₃⟩; ⟨e₁,e₂₃,e₃⟩, ⟨e₁,e₁₂,e₂₃⟩, ⟨e₁₂,e₂,e₂₃⟩ | differ, as stated | none |
| 6.3, "the complex of a regular fan" | line and conic (two quadrants on two rays) | B has four regular cones ⟨rᵢ, b(Qⱼ)⟩, cells determined by their rays; the supplier's §5.2 asks one zero cell and Σ regular: X connected and regular | holds | none |
| 6.5 Check, `(x², y)` | rays (1,0), (1,1), (1,2), (0,1) | `min(2a, b)` = 0, 1, 2, 0 | as stated | none |
| 7.1 Checks | `x^p y` in characteristic p; `s ↦ s^p` | `ℤ²/ℤ(p,1) ≅ ℤ`; on `x = 0, y ≠ 0` the map is `1 ↦ p`; `dlog s ↦ 0`, and a finite flat log smooth map would be log étale with `Ω = 0` | as stated | C01 (attribution) |
| 7.2, "`c′ ≥ c` for all pairs iff every image of a cone is a cell" | `Bl₀A² → A²`; cone over a square onto the span of two opposite rays; general argument | ⟨e₁,(1,1)⟩ ↦ itself, c′ = 1 < 2 on the ray (1,1); c′ = 2 < c = 3; in general a boundary point of the image inside the relative interior of the target face is the image of a face mapped injectively, of smaller dimension | equivalence holds | none |
| 7.3 criterion | xy; `x²y`; projection `(x, y) ↦ x`; Kummer quotient | onto on all cells, reduced; quadrant onto ℕ, ray e₁ ↦ 2ℕ, `x²y = 0` not reduced; quadrant onto, e₁ onto, e₂ ↦ 0, reduced; index 2, length 3 over the vertex | criterion on every cell agrees on all four | none |
| 8.1 and 8.2 Checks, nodal cubic | tangents rational; and `y² = −x²(x + 1)` over ℝ | quadrant with rays glued, B = two quadrants on two rays; with non-rational tangents the monodromy swaps the rays, Σ(X) = quadrant modulo the swap, and the blow-up has one crossing point of degree 2: one quadrant = B of the folded quadrant | consistent (README states the rational case, `char k ≠ 2`) | none |
| 9.2, first Check | `(Spec L, ∅)`, L/k purely inseparable | regular, not smooth over k | as stated | none |
| 9.2, second Check | `(A¹_k, V(x^p − a))`, `a ∉ k^p` | snc in the sense of the roadmap, toroidal scheme; D not étale over k, no étale chart; not log smooth | false as stated | S01 |
| 9.2, first statement, converse direction | a closed point with `t_i(x) ∈ k`, k = 𝔽₂ | the coordinates `t_i` must be units for the preimage of the torus to be X₀: replace `t_i` by `t_i + c`, `c ∈ k`, `c ≠ −t_i(x)`; one of c = 0, 1 serves | holds over every field | none |
| 9.3 log Jacobian criterion | `(A¹, 0) → (A¹, ∅)`, identity; `s ↦ s²`; `A¹ → A²`, `x ↦ (x, 0)` | cokernel `O/(s)·dlog s`, torsion, and the map is not log smooth (`X → B ×_{A_0} A_ℕ` is a closed immersion); cokernel 0 of rank 0 = 1 − 1, log étale; rank 0 ≠ −1 | criterion agrees | none |
| gap `log-regular-tor-independence` | `ℕ → k[x]`, `1 ↦ x`, `I = ℕ_{≥1}` | `Tor₁^{ℤ[t]}(k[x], ℤ[t]/(t)) = ker(x) = 0`, higher Tor zero by the two-term resolution | precise; not provided by CR.5:log-algebra.4 today | none |

## Dependency check

The direction check of this README against the merge order printed
`depcheck: 47 roadmaps, 181 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.

## Verified sound

- **Declarations read: 4 of 4** (2 definitions with real bodies, 2 theorems), and the module
  docstring. One `import Mathlib`, two `TauCeti.*` modules present at the pin, `theorem` throughout,
  no `set_option`, no sorry'd data, no `variable` line (every binder is in each signature, so none
  can be lost). No Lean was run in this pass; the elaborated types provided to it were compared
  with 1.3: `hi`, `σ`, `hσ : IsToricCone i σ`, `G`, `f` are all present, and the generality is that
  of the README. At the pin `TauCeti.Toric.IsIntegralLattice` asks N free and finite over ℤ with
  `V = ℝ ⊗ N`, `IsToricCone` asks lattice rational (finitely generated by lattice vectors) and
  salient, and `dualSemigroup` is an `AddSubmonoid (N →+ ℤ)`; so `σ^∨ ∩ M` is finitely generated,
  saturated, with group M, as the README's "fine saturated with torsion-free group" requires.
- **Headlines and padding.** The four headlines of the Summary need log structures or cone
  complexes, absent at the pins; the docstring names each with what it lacks. The two theorems
  stated are the affine model of the second headline; neither follows from one library lemma
  (the pin has the integrality of `R[sat S]` over `R[S]` and the monomial criterion in
  `TauCeti/Algebra/MonoidAlgebra/Saturation.lean`, and Mathlib's `mem_reesAlgebra_iff`, not the
  normality nor the threshold). No padding. No library declaration matches either theorem.
- **Bold targets read: all 36 sections (0.1–9.3)** with every route; **Checks read: 99**, of which
  98 are true as stated and 1 is false (S01).
- **Pinned declarations opened this round: 9** (`IsIntegralLattice`, `IsLatticeRational`,
  `IsToricCone`, `dualSemigroup`, `reesAlgebra` with `mem_reesAlgebra_iff`,
  `AddMonoidAlgebra.isIntegralElem_single_one_iff`,
  `AddMonoidAlgebra.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`,
  `AddSubmonoid.nsmulSaturation_inf_closure_eq`), with the cited content.
- **Sibling citations checked this round: 36 sections in 11 roadmaps**, each at main or at the open
  head. Read in full: ConeComplexesAndSubdivisions Conventions, §§0.2, 1.1, 1.3, 2.1, 3.3, 4.2,
  4.3, 4.4, 5.1, 5.2, 6.3, 7.2 (ideals of the dual monoid and the `(x², y)` Check), 8.2 and the
  opening of 6.1; AdicCoefficientsAndComparisonsPartII §§4.1, 4.2, 4.3, 4.7;
  GroebnerGeometry §2.3; StableReduction §2.5 (Veronese invariance of the relative Proj);
  LefschetzPencilsAndVanishingCycles §0.10 (the resolution theorem asks quasi-excellence, as 6.4
  and 8.3 say); CrystallineCohomology CR.5:log-algebra.3 (log étale is unique lifting) and .4 (Log
  regular schemes, Log smoothness over log regular schemes), with the twelve item names of .1–.4
  that the `*Needs:*` lines use; IntegralClosureOfIdealsAndReductionsPartII §6.5; WeilConjectures
  §6.2. By heading only: SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17;
  PurityForFlatCohomology §7.4; AlgebraicModuliForArithmeticGeometry §6.1;
  AdicCoefficientsAndComparisonsPartII §0.8; IntegralClosureOfIdealsAndReductionsPartII
  Conventions, §§5.1, 6.4. Every supplier is on main or earlier in the merge order
  (IntegralClosureOfIdealsAndReductionsPartII at 430, ConeComplexesAndSubdivisions at 459, this
  roadmap at 460).
- **Declared gaps: 4 of 4** carry the same slug in the plan and under the supplier's subsection,
  name CrystallineCohomology with a section, and ask for one statement each; CR.5:log-algebra.3
  and .4 contain none of the four today.
- **Ownership.** Searched main and the open heads for toroidal schemes, Kato fans and toroidal
  modifications: no other owner (the one hit on main, HodgeTateAndCanonicalSubgroups, uses the
  words for a Siegel compactification). The names `saturatedMultiple`, `monomialIdeal` and
  `isIntegral_reesAlgebra_monomialIdeal_iff` occur in no other roadmap on main or at an open
  head. The board's packages ToroidalSemistableReduction and ReesValuationsAndNormalizedBlowUps
  are at the target stage and name this roadmap as their supplier.
- **Locators read against the claim this round: 17** — Abramovich–Temkin 2017 §5.1.2, Lemma
  5.1.3, §5.1.4; Abramovich–Karu, the standing hypothesis, Proposition 3.1 and Lemma 5.2 with its
  proof; Thuillier §3 (both definitions) and the opening of §4; Illusie–Temkin, proof of Lemma
  3.4.3, §§3.4.4, 3.4.5; Nizioł, Corollary 5.7 and Theorem 5.8; Brown–Mazzon (1.10.5);
  Abramovich–Denef–Karu §2.5.2; Denef, Proposition 3.3; Abramovich–Temkin–Włodarczyk,
  Proposition 2.1.1. Located by number only: 22 more in Abramovich–Karu, Brown–Mazzon, Illusie
  (Exposé VI), Denef, Ulirsch, Abramovich–Caporaso–Payne, Burgos–Philippon–Sombra, Włodarczyk
  2022 and Abramovich–Denef–Karu.
- **Policy.** The pull request changes only the package folder. No pull-request number, process
  word, machine path or extraction line number in the README or the Lean file.

Source independence: 12 passages compared with 9 sources (abramovich-temkin2017 §5.1.2 and Lemma 5.1.3 beside 0.2 and 1.3; abramovich-karu2000 Proposition 3.1 and Lemma 5.2 beside 7.1 and 7.3; thuillier2007 §3 beside 9.2; illusie-temkin2014-viii Lemma 3.4.3 beside 5.1 and the Tor contract; brown-mazzon2019 (1.10.5) beside 9.2; adk2013 §2.5.2 and niziol2006 Corollary 5.7 beside 8.3; denef2013 Proposition 3.3 beside 9.3; atw2020 Proposition 2.1.1 beside 6.5), none shared beyond a formula the definition forces; largest share niziol2006, 36 of about 163 locators; contents compared with niziol2006: independent (its §§2.1, 2.2, 3, 4, 5.1, 5.2, 5.3 fall in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, out of order, and Layers 0, 1, 4, 7, 9 have no counterpart).

Research link: Layers 3–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used by Abramovich–Karu (2000) for weak semistable reduction, Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2017, 2019) for factorization; rests on the README's Summary and Downstream consumers and on abramovich-karu2000 and abramovich-temkin2017 as read.

## Not verifiable

- The 15 locators into Kato, *Toric singularities*, and the 8 into
  Kempf–Knudsen–Mumford–Saint-Donat: both are recorded as uncertified and were not read.
- The locators into Abramovich–Chen–Marcus–Ulirsch–Wise, Abramovich–Karu–Matsuki–Włodarczyk,
  Abramovich–Matsuki–Rashid and Abramovich–Temkin 2019 were not re-read this round (their numbers
  could not be searched in the extractions); round 1 read them.
- The sufficiency half of 7.3 for a singular base cone (lattice points onto on every face implies
  the monoid ideal radical) was tested on the four instances of the table and on the cone over a
  square, not proved in general here; the printed proof of Abramovich–Karu, Lemma 5.2, does not
  cover it (Source issues).
- Elaboration of `Suggested.lean`: not run in this pass.

## Source issues

- **Error** in abramovich-karu2000 at Lemma 5.2, proof (arXiv v1, §5): the source says the fibre of the toric local model is reduced exactly when the lattice points of the one cone σ map onto those of τ; it should ask this of every face of σ (for `x²y` the quadrant maps onto ℕ and the fibre is not reduced); affects the proof.

## For the human reviewers

- Licence: Denef, *Some remarks on toroidal morphisms*, is an arXiv preprint only (README References; manifest key `denef2013`); 9.2 and 9.3 rest on its Propositions 2.1 and 3.3.
- Not tested: `kato1994` and `kkms1973` are uncertified; 23 locators into them were not read against the text.
- Scope: the comparison of Σ_X with the coend complex of LogCalabiYauPairs §3.1 is declared outside this roadmap and owned by no roadmap (README, Scope and ownership).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c898abd72859be4eea1ea8b0bc87d6b9b8abc351", "job": "RT-ToroidalEmbeddings~2a", "model": "fable", "worker": "chris-x26"} -->
