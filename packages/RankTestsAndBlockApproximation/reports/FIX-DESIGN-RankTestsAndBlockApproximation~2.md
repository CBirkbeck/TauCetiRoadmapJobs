# Repair of the design review of RankTestsAndBlockApproximation (round 2)

Files changed: `packages/RankTestsAndBlockApproximation/design/README.md`, `design/plan.json`, `sources.toml`. The design stage has no `Suggested.lean`, so there was nothing to elaborate and no `#check` pass to run.

## F01 (P2) — applied

3.1 now takes E_c from Tau Ceti `TauCeti.QuiverRep.arrowExtension`, with `arrowExtensionComplex_shortExact` and the classification `exists_arrowExtension_iso_fixing_ends`. Old (c) is replaced by the tuple reading. (a) and (b) stay, with computed routes. Needs: Mathlib `LinearMap.exists_rightInverse_of_surjective` → 1.1 plus the Tau Ceti names. The Scope bullet now names only the scaling isomorphism and the punctured line. Contracts and plan are updated.

## Evidence for F01

- At the pin (Tau Ceti f98bd9c), `TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Basic.lean` defines `arrowExtension M N c` for any quiver over a field. It has spaces `N_i × M_i` and arrows `(n, m) ↦ (N(a)n + c(a)m, M(a)m)`, so the quotient comes first, as the README now says. The same file has `arrowExtensionComplex_shortExact` and `arrowExtensionSection : M ⟶ arrowExtension M N 0`. `Classification.lean` has `exists_arrowExtension_iso_fixing_ends`.
- Neither file has the scaling isomorphism. A grep for `smul` finds it only in the Ext-class linearity of `HomDifferentialExt.lean`.
- QuiverRepresentations on main has no degenerations; a grep for degenerat, orbit closure and representation variety finds nothing. Its §4.1 cites the pinned arrow extension, so 3.1 stays this roadmap's for the scaling isomorphism, which the line closure of 3.2 uses.
- `LinearMap.exists_rightInverse_of_surjective` had no other user in the README, so it is removed from the Mathlib contracts.
- The `J_2` Check is kept. It now says that E_c is J_2 in the basis (0, 1), (1, 0): E_c sends (0, 1) to (1, 0) and (1, 0) to 0.

## F02 (P2) — applied

In the 1.2 Check, the definition (m ≥ 2) and the nearness are unchanged. Non-invariance now reads "For m ≥ 3, J_m does not preserve the span…". A new sentence notes that for m = 2 the span is the line through e_2, which J_2 kills, so it is invariant. The plan test changes to match.

## Small corrections and format notes

Each is applied; none is disputed.

- **C01.** I took the review's second option: 1.5 stays here, and its ownership sentence and the Scope bullet now say why. AsymptoticSpectra (active on main) proves only the two-matrix cases, as "own lemma" steps inside the route of its §3.2. No roadmap and neither library states the forms for finite families that 2.3 and 6.3 use.
  - `roadmaps grep` finds only AsymptoticSpectra §3.2 and CocliquesColouringsAndTheta §6.2, an inequality given as an API remark.
  - Neither pin has a rank lemma for `Matrix.kronecker`, `Matrix.kroneckerPi` or `Matrix.blockDiagonal`.
  - Why not the addition: this job may not write `additions/`, and a planned supplier id cited from a design README is a blocking UNRESOLVED at the design stage.
- **C02.** The R1–R11 map is dropped (the map is given below for the maintainer). RankTestsAndBlockApproximationPartII is now described as a Part II on the extraction from codes, outside this roadmap, that would use 1.1–1.3.
  - DivisorClassesOnSurfacesOverFiniteFields: the sentence now says only what it can cite, namely 7.3 and 8.7. Its Coding.Theorem is the conclusion of 8.7(b). In prime characteristic both results hold given the recipe exclusion.
  - The Scope line now reads "the subject of a Part II, which would use 1.1–1.3". Plan `consumers` changes to match.
- **C03.** The 4.2 locator now reads "the library's Layout (lean/OAI/NumberTheory/Transcendence/Tensor/Layout.lean)". The file exists at commit 25d68c0, with `namespace OAI.NumberTheory.Transcendence.Tensor` and `structure Layout (S X : Type)`; I read it on the github blob page at that commit. Market.lean imports `OAI.NumberTheory.Transcendence.Tensor.Dual.Symmetric` (OAI26lib Market.lean extraction line 8). The plan locator and the `sources.toml` OAI26lib locator are updated.
- **C04.** The Summary's detector headline now follows 8.7(b): "…every gap δ > 0, every exponent K₀ bounding the vault and the lightness of the letters, and every n₀, there is n ≥ n₀ at which no detector works."
- **C05.** Added to the Needs lines, the layer Dependencies and the plan prerequisites:
  - 4.1 to 5.2;
  - 5.1 to 6.1;
  - 4.1 and 5.3 to 6.2.

  Two more sections had the same omission: 6.3, whose step 4 uses 1_S ⊗ sh of 5.3, and 8.7, whose (c) uses Euc of 4.1. I added 5.3 to 6.3 and 4.1 to 8.7 as well. All the new edges point to earlier sections. The plan validator returns `[]`, and the gate finds no CYCLE line.
- **N01.** 8.1 now reads "a commutative k-algebra C, finite-dimensional over k". 8.2 follows it ("finite-dimensional over k as in 8.1"), and 8.5(v) now reads "J is a finite-dimensional subspace". The library has `[FiniteDimensional k C]` in the class Theorem (OAI26lib Theorem.lean line 132) and `[FiniteDimensional k U]` in `cuts.low` (Cut.lean extraction line 104). Its `Test.rank` is a bare `finrank` (Test.lean extraction line 78), which is junk 0 in infinite dimension.
- **N02.** 6.2(c) now reads "for instance K = k(X) when that field satisfies Euc".

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1(a) scaling | one loop, U = V = k with operator 0, c = 1, x = 2; x = 0; k = 𝔽₂ | E_c(u, v) = (v, 0); φ(E_c(u, v)) = (2v, 0) = E_(2c)(2u, v); at x = 0, rank E_c = 1 but rank E_0 = 0, so no isomorphism; over 𝔽₂ only x = 1 | holds for x ≠ 0 only, as stated | none |
| 3.1(b) | c = 0; U = 0 | arrows (U_α u, V_α v), the product; with U = 0, E_c = V for every c | holds | names the pinned section |
| 3.1(c) tuples | k → J_2 → k; empty alphabet; t = 0 | c(1) = 1, d(w, z) = (z, 0), op + x·d = x·[[0, 1], [0, 0]] ≅ J_2 for x ≠ 0, = 0 at x = 0; for Λ = ∅, t × v ≅ u by dimension; for t = 0, d = 0 and v ≅ u | holds | restated with Tau Ceti inputs |
| 1.2 Check | m = 2, 3, 4 | m = 2: span ⟨e_2⟩, J_2 e_2 = 0, invariant; 2 ≤ 1 + 2·½. m = 3: J_3 e_1 = e_2 ∉ ⟨e_1, e_3⟩; 3 ≤ 2 + 1. m = 4: J_4 e_2 = e_3 ∉ ⟨e_1, e_2, e_4⟩ | fixed at m = 2 | F02 |
| Summary detectors | n₀ = 0; K₀ = 0; δ > #Row·(dim C)^(q+1) | ∃ n ≥ 0, as in 8.7(b); #I ≤ 1 and repertoire size ≤ 1; such a gap is never attained (8.2 Check), so no n has a working detector | agrees with 8.7(b) | C04 |
| 8.1 with C finite-dimensional | C = 0; C = k[X] | dim C = 0 gives the full-test score 0^(q+1) = 0; k[X] has an infinite-dimensional output, and the bare finrank gives junk 0, now excluded | holds | N01 |
| 8.5(v) | J = 0; J infinite-dimensional | J = 0: Δ(t(x)) ∈ φ(0) = 0, so Ω = 0 ≤ 0. Infinite J with surjective φ: rank Ω can be positive while finrank J = 0, so the hypothesis is needed | holds with the hypothesis | N01 |
| 1.5 ownership sentence | AsymptoticSpectra §3.2 on main; both pins | §3.2 route: two-matrix "own lemma" steps only; no `rank`·`kronecker`/`blockDiagonal` lemma at either pin | true | C01 |
| DivisorClasses consumer sentence | 7.3; 8.7(a), (b) | 7.3 needs the exclusion over k; 8.7(b) needs it over k̄; 8.7(a) needs k algebraically closed with the exclusion over k | true | C02 |
| New Needs edges | DFS over plan `target:` prerequisites (validator) | 5.2→4.1, 6.1→5.1, 6.2→4.1, 6.2→5.3, 6.3→5.3, 8.7→4.1, 3.1→1.1: each points to an earlier section | no cycle | C05 |

## Checks

Dependency check (`gate --candidate … --only RankTestsAndBlockApproximation`):

```
candidate: RankTestsAndBlockApproximation is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line, and the edge count is the same as before the repair.

Section check (`gate --sections … --name RankTestsAndBlockApproximation`): it reports `sections: 14 finding(s) against 1871f3adfe78`, all UNRESOLVED and the same 14 lines as before the repair:

- 13 for `SpectralPointsOfPlacedTensors` §§1.3, 1.4, 3.1, 4.1, 4.3, 4.4, 4.5 and 5.1 (README lines 362, 377, 401, 417);
- 1 for `ArithmeticTensorPricesPartII §9.3` (line 581).

Each says "no roadmap has that name". Both suppliers are open pull requests that add new folders (listed in `open-pull-requests.md`) and are earlier in the merge order. The section check reads a clone of main only, so these lines cannot be cleared by editing citations. I opened both heads: §§1.3, 1.4, 3.1, 4.1, 4.3, 4.4, 4.5 and 5.1 of SpectralPointsOfPlacedTensors and §9.3(b) of ArithmeticTensorPricesPartII exist, and §9.3(b) states a price system on ℝ² with Euclidean wires over every field of characteristic 0. The check reports no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Other checks:

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Tau Ceti names are outside its reach, and I checked the six new ones at the pin by hand.
- Plan validator (`design.validate_plan`): `[]`. The design summary is "8 layers, 36 targets, 84 tests, 0 gaps".
- `plan.json` round-trips as `indent=1` with no trailing newline.
- Ownership against open pull requests: I searched the open heads and main for the scaling isomorphism and degenerations of representations, and for ranks of Kronecker products and block-diagonal matrices of families. No other owner was found.

## For the maintainer

- **Filed → design map, dropped from the README by C02.** The filing of RankTestsAndBlockApproximationPartII refers to this roadmap by R1–R11; its design should cite section ids.

  | filed | design |
  |---|---|
  | R1(a)–(c) | 1.1–1.3 |
  | R1(d) | 1.7 |
  | R1(e) | 1.6, with the base change of 1.7 |
  | R2(a)–(c) | 2.1–2.3 |
  | R3(a)–(d) | 3.2–3.5 |
  | R4(a), (b), (c), (d) | 4.1, 4.2, 4.4, 4.3 |
  | R5(a)–(d) | 5.1–5.4 |
  | R6(a), (b) | 6.1, 6.2 |
  | R7 | 6.3 |
  | R8 | 7.1 |
  | R9(a)–(b) | 7.2 |
  | R9(c) | 7.3 |
  | R10(a) | 8.1 |
  | R10(b)–(d) | 8.2 |
  | R10(e) | 8.3 |
  | R11(a)–(b) | 8.4–8.7 |

- **C01, the other option.** If a maintainer prefers the review's first option, the package stage can move 1.5 to AsymptoticSpectra as a new last section of its Layer 3, after §3.3, and cite it from 2.3 and 6.3. That needs a plan `gaps` record. It was not done here: this job may not write `additions/`, and the design-stage section check blocks a planned supplier id.
- **Review question (grouping of SpectralPointsOfPlacedTensors §1.1 at the Tau Ceti pin).** It is still absent. `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` and `BorderRank.lean` define coordinate tensors with sums, products, restriction, decompositions and border rank, and no regrouping of parties. The Conventions sentence stands.
- **Names other roadmaps cite.** None changed. 3.1 keeps its id. Label (c) of 3.1 now names the tuple reading, which only 3.2 uses inside this roadmap.
- **Suspicious text.** None found in the review or the sources read.
