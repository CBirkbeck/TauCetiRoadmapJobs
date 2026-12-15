# FIX-DESIGN-MinimalModelProgramDictionary~3

The review REV-DESIGN-MinimalModelProgramDictionary~2 raised two findings (F01 and F02, both P2), six small corrections and two format notes. Every item holds on the mathematics and every item is applied. For C03 and C04 I took the first option the reviewer offered. For F02 the repair follows the reviewer's in substance, with one change of detail, explained below: δ is constant per connected component, not "pure dimension".
This is a design, so there is no `Suggested.lean` and no Lean file was elaborated.
The files changed are `packages/MinimalModelProgramDictionary/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

Old → new: 2.4 asserted, citing only KM98 Chapter 6, that a D-flop is again a flopping contraction. 2.4 now proves this when K_Y is ℚ-Cartier: K_X and f^*K_Y agree off Exc(f), of codimension ≥ 2, and likewise for X⁺. A new last Check, the reviewer's genus-2 cones, shows that the claim fails otherwise. *Needs* gains 0.2.

## F02 (P2) — applied

Old → new: 9.1 took X locally of finite type over a field. Now X is reduced, Noetherian, excellent, with 2 invertible and a dualizing complex whose δ is constant on generic points of each connected component; finite type over k is the main case. 9.3 (a) adds excellence, 2 invertible and ω• relative to O_C; (b) tests excellent DVRs.

## C01 (small correction) — applied

Old → new: 6.2 (iv) had z = z₁z₄ and w = z₂z₃. It now reads z = z₂z₃ and w = z₁z₄, with [z₁ : z₂] = [x : z], the ruling of (i). (v) now reads [z₃ : z₄] = [x : w] and says that it gives X⁺. The plan's fourth api entry of 6.2 matches.

## C02 (small correction) — applied

Old → new: the first Check of 8.1 called V(xy − z² − t) a ℚ-Gorenstein smoothing of the A₁ point unconditionally. It now begins "For char k ≠ 2" and says why characteristic 2 fails: the partials are (y, x, 0), so fibres are singular at x = y = 0, z² = c. The plan test matches.

## C03 (small correction) — applied

Old → new: the two Mori-fibre-space-for-(X, Δ) predicates have left 2.5:
- (a), from BMP23;
- (b), from Birkar.

They are now 3.1 (e) and (f), beside the model conventions. 2.5 keeps the structure Y → V and a pointer to 3.1. The *Needs* of 3.1, its Dependencies and its plan prerequisites gain 2.5. Layer 2 has no forward use.

## C04 (small correction) — applied

Old → new: 5.2 (a) said "f_i^* identifies N¹(X_i) with N¹(X)". Now f_i^*Nef(X_i) is the cone of classes of strict transforms of nef ℝ-Cartier divisors. 5.3 defines g^*Nef(X′/S) the same way and (iii) gains a movability route. A remark says the descent to N¹ rests on the negativity lemma. Scope "Not stated" now lists 5.3 among its users.

## C05 (small correction) — applied

Old → new: 3.1 now says that (i) and (ii) follow by unfolding the definitions and are sanity checks that the conventions are nested. 4.2 (i) says the same of λ₀ ≤ 1 and λ_(i+1) ≤ λ_i, from the nefness of K_X + Δ + A and the third datum. The plan api statements of 3.1 and 4.2 match.

## C06 (small correction) — applied

Old → new: a locally stable pair in 9.2 asked "X proper, pure dimensional and geometrically reduced". It now asks "X of finite type, …", and properness moves to stable pairs. A sentence notes that the KOL23 draft lists properness twice. A new Check shows that V(xy − c) is locally stable but not proper. New plan test: `locally_stable_not_proper`.

## N01 (format note) — applied

Old → new: the node of 9.1 was defined "for some unit a". It is now defined for "a unit a of κ(x)[[y₁, y₂]]", the ring KOL23 11.9 uses. The plan's api `node_split` says the same.

## N02 (format note) — applied

Old → new: the ample model of 3.4 now gives the property of E first: E is effective, lies below every member of the ℝ-linear system of p^*(K_X + Δ) over S, and satisfies p^*(K_X + Δ) ∼_(ℝ,S) q^*H + E. "q is a contraction" comes last. 9.3 (a) reorders the family-of-pairs conditions. The content is unchanged.

## Evidence and pattern sweeps

**F01.**
- The reviewer's instance holds. Recomputed:
  - X₁: the canonical module of the cone over (C₂, L) is free on a generator of degree −2, because K_(C₂) ∼ 2w = 2L. So K_(X₁) = π₁^*(K_(C₁) − 2p), which has degree 2 − 2 = 0 on Z₁.
  - X₂: the strict transform of π₁^*p has sheaf π₂^*L⁻¹, of degree −1, so D⁺ has degree +1 on Z₂.
  - The cone over (C₁, A) has Cl = Pic(C₁)/ℤ·A. Its canonical class is ℚ-Cartier only if n·K_(C₁) ∼ m·p. Degrees force m = 2n, and n(K_(C₁) − 2p) ∼ 0 is excluded.
- The proof under the hypothesis: rK_Y Cartier makes f^*(rK_Y) a Cartier divisor. It agrees with rK_X off Exc(f), which has codimension ≥ 2 because f is small, and X is normal. The same holds for f⁺, which is small and projective over Y by the definition of a D-flip (2.1).
- Pattern sweep. Every other use of the sentence lies inside the hypothesis:
  - 2.4 (iv) (Atiyah flop, K_Z = 0);
  - the Checks of 1.1 and 2.1 (iii);
  - 6.3 (cDV bases, Gorenstein).
- KM98 is now cited only for the definition of the D-flop.
- Plan: 2.4 gains the prerequisite `target:0.2`, the api `flop_is_flopping_of_QCartier` and the test `flop_not_flopping_without_QCartier`.

**F02.**
- KOL23 Definition 11.9 (p. 404) is stated for local algebras over a field with char ≠ 2. Definitions 11.10–11.11 are for demi-normal schemes. The text before Definition 2.2 (p. 68) and Definition 3.1 (p. 123) apply to arbitrary schemes and arbitrary reduced bases. So the old 9.1 was narrower than the definitions it feeds.
- Stacks *Duality for Schemes*:
  - Definition 48.20.5 (Tag 0AUA) gives the dualizing complex normalised relative to a base;
  - Lemma 48.21.2 (Tag 0AWM) gives δ_X(x) − δ_S(f(x)) as the transcendence degree of the residue field extension;
  - Section 48.22 (Tag 0AWH) defines the dualizing module as the lowest cohomology when δ is constant on generic points.
- Why δ and not dimension: over R = k[t]_(t), X = Spec R[x, y]/(xy − t) has dimension 2, but δ = 1 at its generic point (table below). H^(−2)(ω•_X) = 0 there, and the canonical sheaf is H^(−1). "Pure dimension n, ω_X = H^(−n)" would give zero.
- The reviewer's alternatives were "S over a field of characteristic 0, or excellent test rings with residue characteristic ≠ 2". I kept S general and asked 2 invertible on S together with excellent R. For a DVR R over S, 2 is a unit of R exactly when the residue characteristic is not 2. A DVR whose fraction field has characteristic 0 is excellent (SchemeAndStackFoundations §0.21), so only non-excellent equal-characteristic DVRs with p > 2 are dropped. Over a characteristic-0 base the test is KOL23's.
- The reviewer's reason "the closed points of X_R all lie in the closed fibre" needs X_R proper. The new DVR Check instead shows that X is not of finite type over any field, using maximal ideals of heights 2 and 1.
- Sweep. All of the following now read the same as 9.1 and 9.3:
  - the setting bullets of the Summary;
  - the Restrictions in Scope (nodes at points whose local ring contains a field, as in KOL23 11.9);
  - 9.2 ("9.1, main case");
  - the 9.1 and 9.3 *Needs* and Dependencies;
  - the Stacks entry of the References and of `sources.toml`.
- In plan.json, 9.1 and 9.3 gain statements, hypotheses, prerequisites and locators. 9.3 gains the test `xy_equals_t_over_dvr`, and the test `xy_equals_t` now says char ≠ 2.

**C03.** No other section or plan entry cites 2.5 (a) or (b): a grep finds "Mori fibre space for (X, Δ)" only in 3.1. The plan statement of 2.5 is trimmed and its locator is BCHM Definition 3.10.6. The plan statement and locator of 3.1 add (e)/(f) and BIR12 Definition 2.2.

**C04.** 5.3 (iii) has a new route:
- Take A′ Cartier and ample over S, and m with O(mA′) generated over S and m·g^*A′ Cartier.
- X and X′ share an open U whose complements have codimension ≥ 2. So the sections over preimages of opens of S agree (SchemeAndStackFoundations §0.6), and g^*A′ is movable.
- Ample ℝ-Cartier divisors are positive combinations of such A′ (Conventions), nef ones are limits of them, and Mov(X/S) is closed.

The plan's 5.3 gains the prerequisites `target:0.1`, SchemeAndStackFoundations §0.6 and AlgebraicModuliForArithmeticGeometryPartII §1.7, and a third api entry for the route.

**C06.** KOL23 Definition 2.1 (p. 68) has properness in both 2.1.1 and 2.1.4, and the draft adds that a locally stable pair is the same as an slc pair. `sources.toml` (KOL23 version_note) records the double listing, as the review's source issue does.

## Questions for the author

- **KM98 and 2.4.** KM98 still cannot be opened here (uncertified, paywalled). The repaired sentence no longer depends on it: under the stated hypothesis it carries its own proof, and the Check shows that the hypothesis is needed. 3.1 (d) and 2.3 still cite KM98 by chapter, unchanged.
- **7.3 and Tau Ceti's Harder–Narasimhan formalism.** At the pin, `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`) takes a lattice with a strictly monotone modular rank and a supermodular degree. On all subsheaves the rank is not strictly monotone. On the lattice of saturated subsheaves of a torsion-free sheaf it is, and deg_H is supermodular there because saturation does not lower the degree. So slope stability in 7.3 could be an instance of it, but 7.3 does not state that, and I made no edit. The supermodularity step would have to be proved for the instance.
- The review's three questions "For the human reviewers" are left to them.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.4 D-flop under K_Y ℚ-Cartier (F01) | Atiyah flop over Z = V(xy − zw) | K_Z = 0 Cartier; K_X = f^*K_Z = 0 and K_(X⁺) = 0; X⁺ = Bl_(x,w) Z is projective over Z | the hypothesis holds and the flop is flopping | statement and proof |
| 2.4 negative control (F01) | genus-2 C₁, C₂, A = O(p), L = O(w) | deg on Z₁ of K_(C₁) − 2p is 2 − 2 = 0; strict transform of π₁^*p has degree −1 on Z₂, so D⁺ has degree +1; n·K_(C₁) ∼ m·p forces m = 2n, excluded | X₁ flopping, X₂ the D-flop, K_(X₂) not ℚ-Cartier | new Check |
| 9.1 δ and ω_X (F02) | X = Spec R[x, y]/(xy − t), R = k[t]_(t), ω• normalised relative to O_C | δ_C(η) = 0, δ_C(c) = −1; δ_X at the generic point 0 + 1 = 1; at (x, y): −1 + 0 = −1; at the kernel of x ↦ t⁻¹, y ↦ t²: 0 + 0 = 0; d − δ = 2 and 1, the heights | ω_X = H^(−1)(ω•_X), invertible; H^(−2) = 0 although dim X = 2 | δ replaces dimension |
| 9.3 DVR Check (F02) | the same X | it is k[x, y] localised at g(xy) with g(0) ≠ 0; residue fields k at (x, y) and k(t) at the other maximal ideal (image k[t, t⁻¹] with every g(t) inverted) | maximal ideals of heights 2 and 1, so not of finite type over a field | new Check |
| 9.3 (a) δ constant per component | X flat over C with pure-dimensional fibres | each generic point lies over a generic point of C; δ_X there = transcendence degree = generic fibre dimension | constant on each connected component | stated |
| 9.1 node, unit a (N01) | a = 1 + y₁ in κ[[y₁, y₂]] | √a = 1 + y₁/2 − y₁²/8 + … exists when 2 is a unit; y₂′ = √a·y₂ gives y₁² − y₂′² | split node, as (ii) uses | wording |
| 9.2 properness (C06) | V(xy − c) ⊂ 𝔸²_k, char k ≠ 2 | c ≠ 0: smooth, ≅ G_m, not proper; c = 0: xy = ((x + y)/2)² − ((x − y)/2)², a node | locally stable, not stable | new Check |
| 6.2 (iv) invariants (C01) | (s, t, a, b) = (z₁, z₂, z₃, z₄) | x = as = z₁z₃, y = bt = z₂z₄, z = at = z₂z₃, w = bs = z₁z₄; xy = z₁z₂z₃z₄ = zw; [x : z] = [z₁ : z₂], [x : w] = [z₃ : z₄] | (iv) gives the ruling of (i), (v) gives X⁺ | z, w exchanged |
| 8.1 first Check (C02) | char k = 2, xy − z² − c | partials (y, x, −2z) = (y, x, 0); singular at x = y = 0, z² = c; over k(t) the point z = √t is not rational | generic fibre not smooth | char ≠ 2 |
| 5.2 (a) / 5.3 cones (C04) | Atiyah flop X ⇢ X⁺ over Z, N¹(X/Z) = ℝ | Nef(X/Z) = ℝ≥0·[H]; the strict transform of an ample class of X⁺ is anti-ample on X, so g^*Nef(X⁺/Z) = ℝ≥0·[−H]; the union is ℝ | equals Mov(X/Z) (both maps small) | cones of classes |
| 5.3 (iii) route (C04) | the same flop, A′ ample on X⁺ | X and X⁺ agree off curves (codimension 2 in a threefold); sections of O_X(m·g^*A′) are those of O_(X⁺)(mA′) | g^*A′ movable | route added |
| 4.2 (i) sanity check (C05) | Bl_p ℙ², Δ = 0, A of class 4H − E | K + λA = (4λ − 3)H + (1 − λ)E; against E: λ − 1 ≥ 0; against H − E: 3λ − 2 ≥ 0; so λ₀ = 1; on ℙ²: (4λ − 3)H nef iff λ ≥ 3/4, so λ₁ = 3/4 | λ₀ ≤ 1 and λ₁ ≤ λ₀ | wording |
| 3.1 (e)/(f) (C03) | grep for uses of the old 2.5 (a)/(b) | 0 uses outside 2.5 | moved without other edits | moved |
| 3.4 ample model (N02) | clause-by-clause comparison of old and new text | the same five clauses: Z normal and projective over S, H ample over S, E effective and below every member, p^*(K_X + Δ) ∼ q^*H + E, q a contraction | content unchanged | reordered |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1, 9.3 | SchemeAndStackFoundations §0.21 | yes, main | yes: excellent rings and schemes; `excellent_examples` lists Dedekind domains of characteristic zero | new for 9.1 and 9.3 (Conventions already cite it) |
| 9.1, 9.3 | SchemeAndStackFoundations §2.21 | yes, main | yes: `DualizingComplex`, `SchemeDualizing`, `NormalizedDualizing` | 9.1 already cited it; 9.3 now uses it for O_C |
| 9.1, 9.3 | SchemeAndStackFoundations §2.19 | yes, main | yes: the upper shriek of a separated morphism of finite type | identifies the relatively normalised complex with p^!k and f^!O_C |
| 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main; ORDER.txt line 85 | yes: "Catenarity from dualizing complexes" (the dimension function drops by one at an immediate specialization) | new for 9.1; 0.2 already cites it |
| 5.3 | SchemeAndStackFoundations §0.6 | yes, main | yes: reflexive sheaves and `coherent_hartogs` (extension across closed sets of codimension ≥ 2) | new for 5.3 |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main; ORDER.txt line 286 | yes: (iv) f-ample means ample on f⁻¹(V) for every affine open V | new for 5.3; Conventions already cite it |

No Tau Ceti or Mathlib name was added. The plan's new api and test names are local to this roadmap.

## Checks run

- Dependency check, run after the last edit:
  ```
  candidate: MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations (the intake inserts it when its design is accepted)
  depcheck: 30 roadmaps, 126 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line. The counts match the review's. The new supplier sections belong to roadmaps that were already suppliers.
- `roadmaps resolve` on the README, checked against main (f7cc66a) and 319 open roadmap pull requests: "Cross-roadmap citations found nowhere: None." and "Lean names found nowhere: None."
- `plan.json` passes `validate_plan` with no problems: 10 layers, 39 targets, 141 tests (three new: `flop_not_flopping_without_QCartier`, `locally_stable_not_proper`, `xy_equals_t_over_dvr`), 0 gaps. A scratch check finds no prerequisite that points forward or to its own target.
- A scratch comparison of each README *Needs* line with the plan prerequisites finds only the existing Check-only uses of 2.4 (in 0.1, 1.1, 1.3, 2.1, 2.2 and 2.3), which are deliberately kept out of the plan. It also flags a parsing artefact in 7.3 (the supplier range §§5.1–5.3). No mismatch was found in any changed section.
- `sources.toml` parses. The Stacks locator gains Tags 0AUA, 0AWM and 0AWH, and its cited_for names 9.1 and 9.3.
- I grepped the changed files for LaTeX delimiters, `_{`/`^{`, machine paths and `.lean:` line numbers. None are present.

## For the maintainer

- No name that other roadmaps cite changed. 2.5 (`TauCeti.MMP.IsMoriFibreSpace`) now holds only the Mori fibre space structure. The two Mori-fibre-space-for-(X, Δ) predicates are senses (e) and (f) of 3.1 (`TauCeti.MMP.IsLogMinimalModel`).
- 9.1 is more general than before, and the old setting is its main case. No supplier defines ω_X as the lowest cohomology of a dualizing complex on a scheme that is not of finite type over a field. 9.1 therefore defines it from SchemeAndStackFoundations §§0.21, 2.21 and Stacks Section 48.22. This adds a definition, not a theorem.
- 9.3 (b) differs from KOL23 Definition 3.1 only for discrete valuation rings that are not excellent, which occur only in equal characteristic p > 2. This is recorded in 9.3 (b).
- This round adds no supplier and no gap.
- The KOL23 slip in Definition 2.1 (properness listed twice) is recorded in the version note of KOL23 in `sources.toml`.
