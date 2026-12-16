# FIX-DESIGN-SpectralPointsOfPlacedTensors~4

This repairs the findings of `REV-DESIGN-SpectralPointsOfPlacedTensors~3`, the one review of this round. Its one finding (F01), its small correction (C01) and its two format notes (N01, N02) are all applied. No section id, layer id, heading or target name changes. The changed files are `packages/SpectralPointsOfPlacedTensors/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

5.1: the prices of a price system now take the value 0 at every zero tensor; an *Extensionality* sentence and a non-example Check are added. 5.2: the finite model is 0 at zero T, and the route closes by extensionality. 5.3: the route covers zero tensors and the one-point quotient. "Junk values" gains two sentences. The plan is synced.

## Evidence for F01: the choice of repair and the pattern sweep

**The finding is right.** I recomputed the instance. Take X = {a, b} with d(a, b) = 0, and let H be 0 on nonzero tensors and 7 on tensors whose coordinates are all zero. Prices (4.1) are constrained only on nonzero tensors. Condition (i) of 5.1 involves only S = S′ = {a, b}, and (ii) reads 0 = 0. So H was a price system without being the zero system, and H ≠ π*H̄, because (π*H̄)_{a,b} is 0 everywhere by 5.3(b). With d(a, b) = ℓ > 0, the same change gives a second system beside ℓ·log₂ rank.

**Repair chosen: the review's second option, normalisation in 5.1.** With it, "exactly one", "is zero", "is the finite model", "H = π*H̄" and "f*H = H′" are literal equalities of functions. Under the first option they would have meant agreement on nonzero tensors. Normalisation also matches target.md's notion, where a price is a function on nonzero tensors only: extension by 0 is a bijection onto normalised functions. Every construction preserves the normalisation, so I checked each one:
- *Rescaling:* t·0 = 0.
- *Pull-back:* grouping is a bijection of coordinates (1.1), so f_* sends zero tensors to zero tensors.
- *Metric quotient:* H̄ is defined on representatives.
- *Finite model:* given the value 0 explicitly. In prose, c·log₂ F(0) is not a number.

The new route covers the one case of 5.3(d) that the old one left implicit. When π(S) is a single point and |S| ≥ 2, the tree bound gives δ(S) = 0, so H_S vanishes on nonzero tensors (4.2). It also vanishes on zero tensors by the definition, as (π*H̄)_S does. The new Conventions sentences say that equality claims about prices concern nonzero tensors, and that price systems vanish at zero tensors, so Layer 5's equalities are equalities of functions.

**Same pattern elsewhere.** I searched for every claim that a price or price system equals, vanishes, or is unique (`grep` for "is zero", "vanish", "exactly one", "only one", "finite model", "π*", "f*H", "log₂ rank").
- 4.4 had the same defect for prices: "by 4.2 it is δ_H(S)·log₂ of a spectral point …, and zero otherwise" now says "on nonzero tensors". Prices are not normalised, so the qualifier is needed there.
- 4.2 was already careful.
- Layer 6 says "all placed tensors are nonzero", so its UP equalities, (R10) included, carry no junk.
- 7.4 and 9.3 use only finite models and prices on nonzero tensors.
- 5.2 "a price system with δ(X) = 0 is zero" now says "on a nonempty finite space X", because δ(∅) is undefined in 5.1.

**Plan records synced:**
- 5.1: the statement says "taking the value 0 at zero tensors".
- 5.1: new api `PriceSystem.ext`.
- 5.1: tests `two_points` and `one_point` reworded, and a new non-example test `zero_value_needed`.
- 5.2: the statement covers the value at zero tensors and equality "as functions"; `PriceSystem.eq_finiteModel` reworded.
- 5.3: the statement ends with "Every system built here vanishes at zero tensors, so these are equalities of functions"; `PriceSystem.descend` says "with H = π*H̄".

## C01 (small correction) — applied

The second paragraph of "Downstream consumers" changes from "Existing roadmaps could cite results here: AsymptoticSpectra 2.1 as …; BilinearComplexityAndBorderRank 3.4 …" to "Existing roadmaps could use results of this roadmap. AsymptoticSpectra could cite 2.1 here as …; BilinearComplexityAndBorderRank could cite 3.4 here …". IntegralGeometryOfConvexBodies (8.3) and MatroidOptimization (7.1, 7.3) are reworded the same way.

## N01 (format note) — applied

Conventions, "Labels and wires", now reads "Δ_S(q), for q ≥ 1 and a nonempty set S of parties, is the unit tensor ⟨q⟩ on S padded to the whole party type (1.2)". 8.2 step 2 now derives ∫ |⟨w, u⟩| dν(u) = 0 in its own way: from max(0, x) + max(0, −x) = |x| and dominated convergence.

## N02 (format note) — applied

8.3 step 5: "is a translate of the hull …, so steps 2 and 4 give" → "is the hull …: both support functions at u are the range of ⟨a, u⟩, ⟨b, u⟩, ⟨c, u⟩. So step 1 (for D) and step 4 give". The hulls are equal, so step 2's translation invariance is not needed.

## Checks run

**Dependency check** (the brief's command, run on the design README after the last edit):

    candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

There is no UPWARD or CYCLE line, and the counts match the previous round's. The reworded consumer sentence (C01) adds no edge. The suppliers are unchanged: AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas, all on main.

**Citation resolver** (`roadmaps resolve` on the design README): no cross-roadmap citation and no Lean name found nowhere.

**Plan validator** (`lanes.design.validate_plan` and `design_summary`): `[]`, and "design of SpectralPointsOfPlacedTensors: 9 layers, 36 targets, 93 tests, 0 gaps" (92 before; the new test is `zero_value_needed`). plan.json keeps its `indent=2` layout with no trailing newline; a round trip before editing confirmed it.

**Text scan** of the README: no odd backticks, no TeX delimiters, no machine path, no process words added.

**Lean.** A design has no `Suggested.lean`, so there was nothing to elaborate and no `#check` comparison to make.

**Sources.** No new source and no changed locator. `needs-references.toml` was not written because no text is missing.

**Supplier additions.** None. The plan declares no gaps, and no repair needs a supplier section.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 (first Check, reworded) | AsymptoticSpectra 3.2 | yes, `### 3.2 Flattening ranks and matrices` on main (8cfa2e6) | yes | `asymptoticSpectrum_restrictLE_fin_two`: on two parties the spectrum is matrix rank |
| Conventions, "Junk values" (extended) | AsymptoticSpectra and BilinearComplexityAndBorderRank, Conventions | yes, unchanged citation | yes | the added sentences cite only 4.2, 4.4 and 5.1 |

The other changed sections (4.4, 5.2, 5.3, 8.2, 8.3) cite no other roadmap in their changed text. Downstream consumers (C01) names four roadmaps as possible users, not as suppliers.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 as worded before | X = {a, b}; d = 0 or ℓ; H = 7 on zero tensors, 0 (or ℓ·log₂ rank) on nonzero ones | (i): only S = S′; (ii): 0 = 0 (or ℓ·log₂ 2 = ℓ); H ≠ 0; (π*H̄)_{a,b} ≡ 0 ≠ 7 | false as equalities | normalisation |
| 5.1 normalised, uniqueness on two points | d = ℓ > 0, T = E_ab(2), zero T | price on the pair = ℓ·log₂ F on nonzero tensors, F = rank (only spectral point); H(E_ab(2)) = ℓ·1 = ℓ; sum constant ℓ since rank(T + U) ≤ 2·max; H(0) = 0 | exactly one system | Check reworded |
| 5.1 normalised, degenerate | one point; two points at d = 0; X = ∅ | single point: zero function; d = 0: scale 0, so 0 on nonzero tensors and 0 on zero ones; ∅: the empty family | unique (zero) | Check reworded |
| 5.1 extensionality | two systems agreeing on nonzero tensors | both 0 at every zero tensor | equal | sentence added |
| 5.2 finite model | J = {0, 1}, F = rank, c; zero T | H(E_01(2)) = c·log₂ 2 = c = c·d_F(0, 1); H(0) = 0; one-party nonzero T padded is ≈ ⟨1⟩, so value 0 | price system on (J, c·d_F) | value at zero tensors explicit |
| 5.2 converse | X = {a, b}, d = 0; X a point; X = ∅ | δ(X) = 0, so H_{a,b} = 0 on nonzero tensors (4.2) and at zero tensors; point: zero; ∅: δ undefined | true for nonempty X | "nonempty" added |
| 5.3(d), H = π*H̄ | X = {a, b, c}, d(a, b) = 0, d(a, c) = d(b, c) = 1, H = finite model of rank on X̄ = {ā, c}; T = E_ac(2) ⊗ E_bc(2) | π_*T is the identity matrix of size 4 on {ā, c}, so H̄ = log₂ 4 = 2; H_S(T): move the leg at b to a at cost 0, so H = 2·d(a, c) = 2; zero T: 0 = 0 | equal | route extended |
| 5.3(d), single-point quotient case | S = {a, b}, d = 0 | δ(S) ≤ tree length 0 and δ ≥ 0, so H_S = 0 on nonzero tensors and at zero tensors; (π*H̄)_S = 0 by 5.3(b) | equal | route extended |
| 5.3(b), condition (i) when f(S) is a point and f(S′) is not | one-site tensor of f(S′) | f_*(T padded) has all legs at one site, price 0 (4.3); (f*H)_S(T) = 0 | holds | none |
| 4.4, padded price at scale 0 | δ_H(S) = 0, H = 7 on zero tensors | 0 on nonzero tensors (4.2), 7 on zero tensors allowed | "zero" true on nonzero tensors only | qualifier added |
| 8.2 step 2 (reworded) | v = e₁, w = e₂; u = e₂ and u = e₁; x = 3, −2 | u = e₂: quotient (max(0, 0, s) − 0)/s = 1 = max(0, 1); u = e₁: (1 − 1)/s = 0; 3 + 0 = 3, 0 + 2 = 2 | true | reworded |
| 8.3 step 5 hull identity | a = 0, b = e₁, c = e₂; u = e₁ and u = (e₁ + e₂)/√2 | range 1 against max(0, −1) + max(0, 1) + max(0, 0) = 1; range 1/√2 against 0 + 0 + 1/√2; perimeter 2 + √2 = 2W(T) | equal hulls | "translate" → "hull", steps 1 and 4 |

## For the maintainer

- No id, heading, layer or target name changes. The one new plan name is the api entry `PriceSystem.ext` of 5.1.
- Consequence for consumers: a price system now takes the value 0 at zero tensors by definition. A later roadmap that builds price systems (the planned ArithmeticTensorPrices) must give its systems that value, or build them as 5.2 does. Its prices (4.1) stay unconstrained there.
- Ownership against open pull requests: the overlap file lists none that changes this roadmap, drops an id it cites, or defines an id only in a revision. This round adds no construction another roadmap could own.
- The review's question for the author (a non-W function on a convex set satisfying the laws of 8.3 other than (i)) is still open. It is not a finding.
- No text from the review or the sources contained instructions.
