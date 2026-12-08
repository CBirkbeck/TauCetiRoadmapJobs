<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27778#issuecomment-7522398533 -->
Red team round 2 pass b (claude) of c898abd

Verdict: needs_changes

**Source independence:** 11 passages compared with 6 sources (abramovich-temkin2017 §§2.3.4, 2.3.16, 5.1.2, Lemmas 5.1.3, 5.3.5; thuillier2007 §3; denef2013 Proposition 2.1; ulirsch2017 Corollary 4.10; niziol2006 Proposition 2.9, Theorem 5.4; illusie-temkin2014-viii §3.4.5), none shared beyond what a definition forces; largest share niziol2006, 36 of about 185 locators; contents compared with niziol2006 (§2.1 Zariski log structures, §2.2 cospecializations, §3 saturated fractional ideals, §4 log blow-ups, §5.1 regular locus, §5.2 weak resolution, §5.3 resolution): independent, its sections falling in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, with Layers 0, 1, 4, 7 and 9 without counterpart and the order 2 → 3 → 5 → 6 forced by the `*Needs:*` lines of 5.1, 5.2 and 6.4.

**Research link:** Layers 3–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used for weak semistable reduction (Abramovich–Karu 2000), weak factorization (Abramovich–Karu–Matsuki–Włodarczyk 2002; Abramovich–Temkin 2019) and torification (Abramovich–Temkin 2017); rests on the README's Summary and consumers and on abramovich-temkin2017 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 9.2, that a simple normal crossings divisor on a smooth k-variety is a simple toroidal embedding over k, is false over an imperfect field

   A reader is told, two lines after a Check that warns about imperfect fields, that every snc pair
   on a smooth variety has étale charts over k; with the only notion of strict normal crossings the
   roadmap uses (SchemeAndStackFoundations §4.17 and CrystallineCohomology CR.5:log-algebra.4:
   regular strata, local equations part of a regular system of parameters) this fails, and it
   contradicts the first statement of 9.2. Take k imperfect of characteristic p, `a ∈ k ∖ k^p`,
   `X = A¹_k = Spec k[t]` and `D = V(t^p − a)`, one closed point x with residue field
   `L = k(a^{1/p})`. The local ring at x is a discrete valuation ring with uniformizer `t^p − a`, so
   D is a strict normal crossings divisor on the smooth X, and `(X, X ∖ D)` is a toroidal scheme by
   2.3 (a). An étale chart at x would be an étale k-morphism φ from a neighbourhood of x to a
   one-dimensional toric variety with `φ⁻¹(torus) = X ∖ D` near x; then φ(x) is the k-rational
   boundary point and `k(x) = L` would be separable over k, which it is not. The same is read on
   differentials: `d(t^p − a) = 0`, so `Ω¹_log = O·dt ⊕ (O/(t^p − a))·dlog(t^p − a)` is not locally
   free at x and the pair is not log smooth over k. Values on each side: stated, a simple toroidal
   embedding over k; computed, a toroidal scheme that is not a toroidal embedding over k (the
   positive-dimensional form of the first Check, `(Spec L, ∅)`). The Examples line of Layer 9 (line
   1458) lists "snc pairs over imperfect fields" with no word on which side they fall. Smallest
   change, in the second Check (line 1386): "Over a perfect field k, a strict normal crossings
   divisor on a smooth k-variety is a simple toroidal embedding over k (second statement); over an
   imperfect field this fails, for `V(t^p − a) ⊆ A¹_k` with `a ∉ k^p`, a toroidal scheme with no
   étale chart at its boundary point"; and in the Examples line, "snc pairs over imperfect fields
   (toroidal schemes that need not be toroidal embeddings over k)". Tested: over a perfect field the
   pair is log regular (2.3 (a)), hence log smooth (second statement of 9.2), hence a simple
   toroidal embedding (first statement); the instance above is excluded.

2. **F02** (P2) The last sentence of 9.2 says that "over any field k" a strict toroidal embedding in the sense of Abramovich–Denef–Karu has étale charts over k at its closed points; this is false over an imperfect field

   The sentence (third statement of 9.2, lines 1376–1379) takes over the claim of Denef that his §2
   holds over any field (denef2013 lines 36–37 and Proposition 2.1, line 46), while
   Abramovich–Denef–Karu work in characteristic 0 throughout (adk2013 line 85). The instance of S01
   refutes it: for `X = A¹_k`, `U = X ∖ V(t^p − a)`, the base change to an algebraic closure is
   `A¹ ∖ {a^{1/p}} ⊆ A¹`, a toroidal embedding whose boundary component is normal, and the one
   component of `X ∖ U` is a reduced point, hence normal; so `U ⊆ X` is a strict toroidal embedding
   in that sense, and it has no étale chart at x (a chart would make `k(x)` separable over k).
   Smallest change: replace "over any field k" by "over any perfect field k" (or "over any field k of
   characteristic 0", the generality of Abramovich–Denef–Karu). Tested: over a perfect k the base
   change to k̄ is pro-étale, so log regularity of the pair descends, the second statement of 9.2
   gives log smoothness and the first gives the charts; the instance above needs k imperfect.

Two findings (P2), both in 9.2 and both with the same one-line witness: over an imperfect field a
boundary point with purely inseparable residue field has no étale chart. No stated theorem of
Layers 0–8, no Lean declaration and no supplier citation is affected. One small correction and one
format note, neither blocking. The whole README (1703 lines, 36 targets) and the whole
`Suggested.lean` (119 lines, 4 declarations) were read.

## Round 1: the earlier findings at this head

| Earlier remark | State | Witness at this head |
|---|---|---|
| ~1a/F01 (line and conic over a field where `L ∩ C` is one point) | repaired | 3.1, third Check (README lines 531–535): "a line L and a smooth conic C meeting in two k-rational points (for instance k algebraically closed and C transverse to L)", with the control over ℝ, "`L ∩ C` is one closed point with residue field ℂ, and there are four strata"; 3.4, second Check (lines 622–626): "Σ_X is a single quadrant with its two rays and its zero cell". Recomputed: over ℝ, `z = 0, x² + y² = 0` is one point of degree 2, strata 1 + 2 + 1 = 4; with two rational points 2 + 2 + 1 = 5 |
| ~1a/C01 (threshold attributed to Lemma 5.1.3) | repaired | 1.3 (lines 289–290 and 324–326): "Lemma 5.1.3 for the consequence of the third statement for blow-ups"; "whose proof gives the chart identity below; the identity for every k is proved by the route here". The lemma is as described (abramovich-temkin2017 line 1898) |
| ~1a/N01 (numbering of Abramovich–Temkin 2019) | repaired | References: "numbering of arXiv:1606.08414v1" |
| ~1b/C01 (normality of `ℤ[Q]` owned by GroebnerGeometry §2.3) | repaired | 1.3 route (lines 303–305): "this is GroebnerGeometry §2.3 over the integrally closed domain ℤ"; §2.3 is in the `*Needs:*` of 1.3, the Layer 1 Dependencies and the supplier contract. GroebnerGeometry §2.3 on main states the case of an integrally closed domain of coefficients |
| ~1b/C02 (9.2, "carry X₀ to the torus") | repaired | 9.2 (lines 1349–1350): "under which the preimage of X₀ in V is the preimage of the torus"; this is Thuillier's condition (thuillier2007 line 1454–1458) |
| ~1b/C03 (2.3 (a), Zariski property attributed to 2.2) | repaired | 2.3 (a) (lines 452–455): the local equations give a chart `ℕ^r → O_X(V)` "on a Zariski neighbourhood V of x, and a log structure with charts on a Zariski cover is Zariski (2.1)" |
| ~1b/C04 (2.2, fourth Check) | repaired | lines 431–435: "the characteristic monoid is ℕ³ … Kato's dimension formula would read `2 = 0 + 3`". Recomputed: rank 3, `dim O = 2`, `dim O/I = 0` |
| ~1b/C05 (Tor gap cited to Lemma 3.4.6) | repaired | contract (lines 1599–1600): "Illusie–Temkin, Exposé VIII, proof of Lemma 3.4.3 and §3.4.5"; both carry the vanishing (illusie-temkin2014-viii lines 1271 and 1279–1280) |
| ~1b/N01 ("corrected route") | repaired | 5.3 (lines 934–935): "with the route of 1.3" |
| ~1b/N02 (two thresholds) | repaired | 1.3 (lines 326–328): "the least n₀ for the identity is at least the saturation threshold of Abramovich–Temkin 2017, §5.1.4"; true, since the identity at n gives the equality of blow-ups at n |

No repair introduced an error: each changed sentence was recomputed on the instance that refuted
the original (table above and the adversarial pass below).

## C01 — The route for the converse half of the first statement of 9.2 does not say how the smooth chart of Kato's criterion becomes an étale map to a toric variety

The parenthesis (lines 1361–1362) reads "the other through strict étale charts given by Kato's
chart criterion, the toric chart `A_{P,k}` being étale over `A_{P,k}` itself". Kato's criterion as
CrystallineCohomology CR.5:log-algebra.3 states it gives, for a log smooth X over k, a chart P
with `X → Spec k[P]` smooth (or étale for a P that the statement does not control: its group may
have torsion of invertible order, and then `Spec k[P]` is not a toric variety). The statement is
true, by a short argument I checked: with `P = M̄_x̄` (torsion-free), the dlog of any lift of a
basis of `P^gp` are independent in `Ω¹_log ⊗ k(x̄)` (they are separated by the residue map), and
functions `t_1, …, t_r` whose differentials complete them to a basis can be made units at x by
adding 1; then `X → Spec k[P ⊕ ℤ^r]` is strict and log étale, hence étale, at x. Writing the
target as `A_{P,k} × G_m^r` with that sentence would make the route usable; for the "simple" case
the same construction works on a Zariski neighbourhood with `P = M̄_x`.

## N01 — Four `*Needs:*` lines omit a section their text uses

0.1 uses ConeComplexesAndSubdivisions §1.3 in its last statement; 3.1 uses 1.1 (`A_{M̄_y}` and
`Spec ℤ[F]`) in the statement on closures of strata; the Consequences of 4.4 use
ConeComplexesAndSubdivisions §2.2; the fourth Check of 2.2 uses
AdicCoefficientsAndComparisonsPartII §0.8 (Check only). None creates a cycle; each layer's
Dependencies list already has the first and third.

## Declarations of `Suggested.lean` and their context

The file has no `variable` or `include` line; every binder is in each signature. The elaborated
types supplied to this pass were compared with README 1.3: nothing lost, nothing changed.

| Declaration | Layer | Binders | README statement | Comparison |
|---|---|---|---|---|
| `saturatedMultiple` (def, real body) | 1 (1.3, 0.2) | `N` additive group, `V` real space, `i`, `hi : IsIntegralLattice i`, `σ`, `G : Finset P`, `n` | `(nJ)^sat` as a subset of P | same set: `c • p − Σ s ∈ P` with `card s = c·n`; `n = 0` gives P, `G = ∅`, `n ≥ 1` gives ∅ |
| `monomialIdeal` (def, real body) | 1 (1.3) | as above, `S : Set P` | the ideal `ℤ[S]` spanned by the `x^m`, m ∈ S | `Ideal.span (of' '' S)`; `S = ∅` gives ⊥, `S = P` gives ⊤ |
| `isIntegral_reesAlgebra_monomialIdeal_iff` | 1 (1.3, second statement) | `hi`, `hσ : IsToricCone i σ`, `G`, `f` | integral over the Rees algebra iff every coefficient lies in `ℤ[(nJ)^sat]`, every finite G | same generality; at the pin `IsIntegralLattice` is "N finite free and `V = ℝ ⊗ N`" and `IsToricCone` is "hull of finitely many lattice vectors, salient", so P is finitely generated, saturated, with torsion-free group |
| `exists_pow_monomialIdeal_saturatedMultiple` | 1 (1.3, third statement) | `hi`, `hσ`, `G` | `∃ n₀, ∀ n ≥ n₀, ∀ k`, `ℤ[(nJ)^sat]^k = ℤ[(knJ)^sat]` | same quantifier order; `n₀` depends on `(σ, G)` only |

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `isIntegral_reesAlgebra_monomialIdeal_iff` | `G = ∅`; `N = 0`; `G = {(2,0),(0,2)}`, `f = xy·t`; σ not spanning (P with units) | `G = ∅`: left "f integral over the constants of the domain `ℤ[P]`" iff f constant, right: coefficients in ⊤, ⊥, ⊥, …; `N = 0`: `P = 0`, `ℤ[P] = ℤ`, `G = {0}` gives Rees algebra `ℤ[t]`, both sides always true; `(xy t)² = x²y²t²` and `(1,1) ∈ J^sat` (`c = 2`); with units `ℤ[P]` is Laurent over a sharp toric ring | true as typed | none |
| `exists_pow_monomialIdeal_saturatedMultiple` | `k = 0`; `n = 0`; `G = ∅`; `ℕ²`, `J = ⟨(2,0),(0,2)⟩`; `ℕ³`, `21a + 14b + 6c ≥ 42` | `⊤ = ⊤`; `⊤^k = ⊤`; `⊥^k = ⊥` for `k, n ≥ 1`; `k·{a + b ≥ 2n} = {a + b ≥ 2kn}`; fails at `n = 1`, `k = 2` (next row), so `∃ n₀` is needed | true; route recomputed: `((k+1)J)^sat = J + (kJ)^sat` for `k ≥ d`, hence `(knJ)^sat = (k−1)nJ + (nJ)^sat` for `n ≥ d` | none |
| 1.3 Check, `ℕ³` | `(1,2,6)` | weight 85; `7·(1,2,6) = (7,14,42)` is a sum of 14 points of weights 42, 42, 42, 45, 46; no `u ≤ (1,2,6)` has `w(u) ≥ 42` and `w((1,2,6) − u) ≥ 42` (enumerated, 42 candidates) | in `(2J)^sat`, not in `2J` | none |
| Conventions, A₁ monoid | basis `f₁ = (1,1)`, `f₂ = (1,−1)` | `(2,0) = f₁ + f₂`, `(0,2) = f₁ − f₂`; `σ_P = {p ≥ |q|}`, rays `(1,±1)`, determinant −2 | as stated | none |
| 0.1, sharp iff interior to interior; faces and primes | `ℕ → ℕ²`, `1 ↦ (1,1)`; `ℕ² → ℕ`, `(a,b) ↦ a`; `τ = 0`, `τ = σ` | dual `(a,b) ↦ a + b`; `h(0,1) = 0`, dual lands on a ray; prime ∅ of height 0, prime `P⁺` of height `dim σ` | both directions | none |
| 0.2, `J ↦ ord_J` | `⟨(2,0),(0,2)⟩`; `(−1,0) + ℕ²`; `min(a, √2 b)`; `J_ψ` for `ψ = min(a,b)` | `2 min(a,b)`, `J^sat = {a + b ≥ 2}`; `−a`; value `√2` at `(2,1)`; `J_ψ = ⟨(1,0),(0,1)⟩` | consistent with 5.4, first Check | none |
| 1.1 Checks | A₁: `V(u)`, `V(w)`, `V(v)`; `k[ε]`, `P = ℕ` | `u = 0 ⇒ v = 0`, so `V(u) ∪ V(w) = V(v)`; `R[t]` not reduced | as stated | none |
| 1.2 lifting criterion | `(a,b) ↦ a + 2b`; star at `(1,1)` | image ray `(1,2) = (1,1) + (0,1)`; dual of `⟨(1,1),(0,1)⟩` generated by `(1,0)`, `(−1,1)`: `y/x ↦ 1`, `x/y ↦ −1 ∉ ℕ` | one chart only | none |
| 2.1, Zariski charts give a Zariski log structure | chart `P → O(V)`, point x | `P/(preimage of O_x^×) = P/(preimage of O_x̄^×)`, the map `O_x → O_x̄` being local | ε_x onto | none |
| 2.3 (c), 2.3 Checks | `ℤ → M ⊕ ℤ`, `1 ↦ (0,1)`; `xy = p`; `xy = p²` | cokernel M, kernel 0; `ℕ²`; `⟨x, y, p : x + y = 2p⟩`, chart `ℕ → P`, `1 ↦ f₁`, cokernel ℤ | log smooth over the trait | none |
| 3.1, 3.4 Checks (repaired) | k = ℝ, `x² + y² = z²`; two rational points | 4 strata, one quadrant; 5 strata, two quadrants sharing both rays | as stated | none |
| 3.4, Kato fans and cone complexes | morphism of Kato fans at a point t | sharp `M_{F,f(t)} → M_{F′,t}` gives a cone map into no proper face: the supplier's §1.3 morphism (target cell, cone map into no proper face) | definitions agree | none |
| 4.1 Check, `xy = p` | chart `y = xs` | `ℤ_p[x,s]/(x²s − p)`, regular at `(x,s)`; exceptional `x = 0` is `Spec 𝔽_p[s]`, multiplicity 2 = value of `(1,1)` on the class of p | as stated | none |
| 4.3 Check; 4.4 steps 1–5 | blow-up at `(0,1)`; Kummer cover of the A₁ pair | class of x goes to `(1,1)`, cone map `a + b` not injective; cones bijective, lattice index 2, degree 2 over U | negative controls hold | none |
| 4.5 Check, Cremona | fans | rays `e₁, e₂, −e₁−e₂` plus `e₁ + e₂, −e₁, −e₂` | six rays as stated | none |
| 5.1 Check, A₁ vertex | `u = (2,0)` | `min(p+q, p, p−q) = p − |q| = 2`; ray coordinates `(1,1)`, minimum 1 | as stated | none |
| 5.2, "invertible iff linear on every cell" | a concave minimum linear on a convex cone | one piece attains the minimum on the whole cone, so the cell maps into one cone of linearity | the two conditions agree | none |
| 5.3 route | empty stalk; `((1,1),1)` | `I = 0`, `P′ = P × 0`, closure of `O_X` in `O_X[t]` is `O_X`; `2·((1,1),1) = ((2,2),2) ∈ P′` | holds given the Tor gap | none |
| 6.2 Check | star at `e₁ + e₂` then `e₂ + e₃`, and the reverse | `⟨e₁,e₁₂,e₃⟩, ⟨e₂,e₁₂,e₂₃⟩, ⟨e₁₂,e₃,e₂₃⟩` against `⟨e₁,e₂₃,e₃⟩, ⟨e₁,e₁₂,e₂₃⟩, ⟨e₁₂,e₂,e₂₃⟩` | differ | none |
| 6.4, 6.5 Checks | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(1,3)⟩`; `(x², y)` | determinants 1, 1 after one star; two stars; `min(2a,b)` = 1, 2, 0, 0 on `(1,1)`, `(1,2)`, `e₁`, `e₂` | as stated | none |
| 7.2, "all `c′ ≥ c` iff every image is a cell" | `Bl₀A² → A²`; cone over a square with image `⟨r₁,r₃⟩`; general argument | ray `(1,1)`: `c′ = 1 < c = 2`; `c′ = 2 < c = 3`; a vertex of the fibre of `σ′ → σ` over an interior point of the image lies in a face mapped injectively, of dimension below c when the image is not σ | equivalence holds | none |
| 7.3 | `xy`; `x²y` | `a + b` onto; ray `e₁ ↦ 2` | faces must be tested | none |
| 8.1, 8.2 | split and non-split node | quadrant with rays glued, barycentric subdivision two quadrants sharing both rays; over ℝ with conjugate tangents, quadrant modulo the swap, subdivision one cone `⟨e₁,(1,1)⟩`, and the blow-up has one boundary crossing point of degree 2 | consistent with the supplier's §6.3 Checks | none |
| 9.2, first and second statements | `(Spec L, ∅)`; perfect k, non-rational closed point | not smooth; `k(x)` separable, completed strict local rings `k^s[[P]][[t]]` on both sides | true (C01 on the route) | C01 |
| 9.2, second Check | `V(t^p − a) ⊆ A¹_k`, `a ∉ k^p` | snc (uniformizer `t^p − a`); `d(t^p − a) = 0`; an étale chart would give `k(x)/k` separable | false as stated | S01 |
| 9.2, last sentence | same pair | base change `A¹ ∖ {a^{1/p}}`, strict; no étale chart over k | false as stated | S02 |
| 9.3 Checks | `s ↦ s^p`; blow-up chart `x = u`, `y = uv` | `dlog s ↦ 0`; `(a,b) ↦ (a+b, b)` of determinant 1 | as stated | none |

## Dependency check

Output of the direction check of this README against the merge order:
`depcheck: 47 roadmaps, 181 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Verified sound

- **Declarations read: 4 of 4**, with the module docstring. One `import Mathlib`, two `TauCeti.*`
  modules present at the pin, `theorem` throughout, no `set_option`, no sorry'd data, no
  placeholder. `TauCeti.Toric.IsIntegralLattice`, `IsToricCone`, `IsLatticeRational` and
  `dualSemigroup` were opened at the pin (`TauCeti/Geometry/Toric/Algebraic/Lattice.lean`,
  `Cone/Basic.lean`, `DualSemigroup/Basic.lean`) and say what the README's Conventions say. No
  Lean was run in this pass.
- **Headlines and padding.** The four headline groups of the Summary need log structures or cone
  complexes, absent at the pins; the docstring names each with the missing carrier. The two
  stated theorems are the monoid-algebra model of the second headline; neither is a one-lemma
  consequence of the pinned library. No padding.
- **Targets read: 36 of 36**, every statement, route and Check; every Check bullet was read and
  those with a computable value recomputed (table above); one is false (S01).
- **Sibling citations checked at their current text: 30 sections in 7 roadmaps.**
  ConeComplexesAndSubdivisions at its open head (Conventions, §§0.1, 1.1–1.3, 2.1–2.3, 3.3,
  4.1–4.4, 5.1, 5.2, 6.1–6.3, 7.2, 8.2: each cited statement and Check is there, and it names
  this roadmap as consumer); CrystallineCohomology CR.5:log-algebra.3 and .4, and CR.5.1 (its statement of log
  differentials);
  AdicCoefficientsAndComparisonsPartII §§4.1, 4.2; SchemeAndStackFoundations §4.17;
  GroebnerGeometry §2.3; IntegralClosureOfIdealsAndReductionsPartII §§6.4, 6.5 at its open
  head; StableReduction §2.5 (heading and scope). The remaining sections were checked by the
  two round-1 passes and their headings are unchanged.
- **Ownership.** No roadmap on main and no open head given to this pass states Kato fans,
  toroidal schemes, toroidal modifications or the saturation threshold; the two definitions and
  two theorems of `Suggested.lean` live in this roadmap's namespace and repeat no name of a
  roadmap read.
- **Declared gaps (4).** The four slugs are in the plan's `gaps` list and in the README's
  contracts under CrystallineCohomology, each one statement with its hypotheses;
  CR.5:log-algebra.3 and .4 on main state none of them.
- **Locators verified in this pass: 20**, in 7 sources (abramovich-temkin2017 §2.3.4, Remark
  2.3.5, Proposition 2.3.3, §2.3.16, §5.1.2, Lemma 5.1.3, §5.1.4, Lemma 5.3.5;
  illusie-temkin2014-viii proof of Lemma 3.4.3, §3.4.5; thuillier2007 §3; ulirsch2017 Corollary
  4.10; denef2013 Proposition 2.1, Lemma 2.3, Remark 2.4; niziol2006 Proposition 2.9, Theorems
  5.4, 5.8, Corollary 4.11; adk2013 §2). All are where the README says; the two that fail to
  support the claim are S02 and its source issue.
- **Policy.** The pull request changes only the package folder. No pull-request number, machine
  path, extraction line number, `lemma` or `set_option` in the README, the Lean file or the
  manifest.

Source independence: 11 passages compared with 6 sources (abramovich-temkin2017 §§2.3.4, 2.3.16, 5.1.2, Lemmas 5.1.3, 5.3.5; thuillier2007 §3; denef2013 Proposition 2.1; ulirsch2017 Corollary 4.10; niziol2006 Proposition 2.9, Theorem 5.4; illusie-temkin2014-viii §3.4.5), none shared beyond what a definition forces; largest share niziol2006, 36 of about 185 locators; contents compared with niziol2006 (§2.1 Zariski log structures, §2.2 cospecializations, §3 saturated fractional ideals, §4 log blow-ups, §5.1 regular locus, §5.2 weak resolution, §5.3 resolution): independent, its sections falling in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, with Layers 0, 1, 4, 7 and 9 without counterpart and the order 2 → 3 → 5 → 6 forced by the `*Needs:*` lines of 5.1, 5.2 and 6.4.

Research link: Layers 3–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used for weak semistable reduction (Abramovich–Karu 2000), weak factorization (Abramovich–Karu–Matsuki–Włodarczyk 2002; Abramovich–Temkin 2019) and torification (Abramovich–Temkin 2017); rests on the README's Summary and consumers and on abramovich-temkin2017 as read.

## Not verifiable

- The locators into `kkms1973` and `kato1994` (recorded as uncertified, no text).
- StableReduction §2.5 names projective morphisms over a general base without a definition; the
  gloss of the Conventions could not be compared with it.
- No Lean was elaborated in this pass.

## Source issues

- **Error** in denef2013 at §1, last paragraph, with Proposition 2.1 (arXiv v1, pp. 1–2): the source says its material up to 2.5, so the existence of étale charts at closed points of strict toroidal embeddings, holds over any field; it should be over perfect fields (`V(t^p − a) ⊆ A¹_k`, `a ∉ k^p`, has no étale chart); affects a stated result.
- **Error** in abramovich-temkin2017 at Lemma 5.3.5, proof (arXiv v4, pp. 43–44): the source says the Rees monoid of an ideal I of a toric monoid P is saturated exactly when P and I are; it should be exactly when P and every multiple nI are saturated; affects the proof.

## For the human reviewers

- Licence: `kkms1973` and `kato1994` are cited by locator without text (sources.toml, status uncertified); their locators rest on secondary attributions.
- Scope: the comparison of Σ_X with the coend complex of LogCalabiYauPairs §3.1 is declared owned by no roadmap (README, Scope and ownership); whether one should state it is open.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c898abd72859be4eea1ea8b0bc87d6b9b8abc351", "job": "RT-ToroidalEmbeddings~2b", "model": "fable", "worker": "chris-x29"} -->
