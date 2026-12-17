# Repair report: FIX-DESIGN-LatticeSystemsWithRealScalingAndPlaces~2

The review REV-DESIGN-LatticeSystemsWithRealScalingAndPlaces has two findings (F01, F02), five small corrections (C01–C05) and five format notes (N01–N05). All of them are applied (C04, C05 and N01 differently), and the evidence for each is below. C04 and C05 rest partly on a stale copy of the board. Their repairs were applied, but differently where the facts differ. N01 is applied except for one "merge order" in Scope. Changed files: `packages/LatticeSystemsWithRealScalingAndPlaces/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

6.1(b) route: "would need qE = E on (−v(q), 0] and qE = 0 on (−∞, −v(q)]" → "would need qE = E on (−∞, −v(q)] and qE = 0 on (−v(q), 0]". The conclusion E = 0 and statement (b) are unchanged. All other interval descriptions of shifted or scaled subspaces were checked and are correct (see Evidence).

## F02 (P2) — applied

13.5: "abs(h(S, n)) ≤ max(card ι·rel(n, o), rel(o, n))" → "It is bounded: abs(h(S, n)) ≤ card ι·max(rel(n, o), rel(o, n)) for S pure in ι coordinates by 13.2(a), (d), and here S = r(y_β) has one coordinate." A new 13.5 Check, *The bound on the integrand*, uses the reviewer's instance. Plan test `integrand_bound` added.

## C01 (small correction) — applied

Locators: 2.1 now cites "OfApply.lean for grid joins and the stepwise bound…, AddBound2.lean for the telescoping mean-value lemma". 2.2 and 2.3 cite IntegralIdentityIdentity.lean. 2.4 reads "(No source: the source treats abstract shift lattices only…)". Same pattern in 1.5: "AddBound2.lean and SubmoduleEqTop.lean for (a)" → "SubmoduleEqTop.lean for (a)". Plan locators were updated to match.

## C02 (small correction) — applied

1.5 Checks: the swap Check is retitled *The shifts must be preserved*. A new Check, *The base must be preserved*, uses f(a, b) = (a + 1, b − 1), which keeps ⊓, val and the shifts but sends the L² point (0, 0) to (1, −1), not an L² point. Plan tests `swap_map` (restated) and `base_translate` (new).

## C03 (small correction) — applied

13.3 *Equality in (a)* → *Three lines*: the reviewer's computation, left side 0 or −1/2, right side 0. 13.3 *(c) for a permutation* → *(c) for the diagonal*: t = (1, 1)ᵀ gives h(t·o, shift_c o) = c, against 2c for o². 12.4 *The identity* → *Λ-equivariance alone is not enough* (σ = g = shift_c). Plan tests updated.

## C04 (small correction) — applied differently

Downstream consumers now opens "The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them", and its bullets say "would build/use/cite". The same change was made in the 6.1 Check and in Scope "Not here". RealisationOfMatrixRankFunctionals and ContinuousRankLatticesAndFiltrationsPartII keep the present tense: both have accepted designs (see Evidence).

## C05 (small correction) — applied differently

The 12.1 locator and Scope "Owned here" now give the review's reason. CATZeroSpaces leaves the boundary at infinity out of its scope, Tau Ceti has only the isometric-ray Busemann function, and 12.1 is the form 12.3 needs. The merge-order argument is gone. The review's premise was stale: ContinuousRankLatticesAndFiltrationsPartII 3.1 does state these limits. Scope now says so (see Evidence).

## N01 (format note) — applied differently

"Numbering of the filed statement" → "Numbering used by the planned consumers" (column "Consumers' numbering"). Also "The filed case" → "Vector spaces", "The filed constant" → "The constant of the source", and the 6.1(a), 7.1 and 12.4 mentions reworded. Two "merge order" mentions are gone; one remains in Scope (see Evidence).

## N02 (format note) — applied

Summary: "(a lattice with a modular, strictly monotone rank val)" → "(… rank val, under which every monotone sequence with bounded val has a bound at which val is the limit)". These are conditions (iii) and (iv) of ContinuousRankLatticesAndFiltrations 1.1, which completeness in 2.2 uses.

## N03 (format note) — applied

2.2 Check *Shift lines*: "So it is a geodesic line when rank > 0" → "So it has speed rank^(1/2): when rank > 0, s ↦ shift_(s·rank^(−1/2))(F) is a geodesic line, an isometry from ℝ to the L² points". The plan test `shift_lines` was restated to match.

## N04 (format note) — applied

4.2: the rate is now "rel(S, scale_1(S)), a formula that defines the rate of every closed S". New 5.2(d), with route through 4.4(a)–(c): rate(scale_t S) = rate(S), so the bound rate ≤ card ι and (c) hold for closed subspaces of scale_(−t)(o^ι). The 5.4(a) route cites 5.2(c), (d) instead of "defined by scaling". Plan API item added.

## N05 (format note) — applied

`sources.toml`: 2.4, 4.5, 6.1, 6.2 and 12.5 were removed from AAC26's `cited_for`. The `version_note` now says these sections "have no source, are not cited for, and their plan locators name only the nearest file". A script check shows that `cited_for` now equals exactly the set of README sections whose locator cites AAC26.

## Evidence for F01 and F02, and the patterns swept

- F01. In 6.1, scale_t[V] = [V_(·+t)] and o = [E on (−∞, 0]]. So scale_v(o) is E exactly where ω + v ≤ 0, that is on (−∞, −v], and 0 on (−v, ∞). q·o is qE on (−∞, 0]. Equality forces qE = E on (−∞, −v] and qE = 0 on (−v, 0]. Both intervals are nonempty for v > 0, so E = 0. Sweep: every other interval description of a shifted or scaled subspace was recomputed and is correct. These are the Conventions witness, 4.4 Checks (both), 5.1 Check, 5.2 rank–nullity Check, 5.4 Images Check, 6.1(c) route (three statements), 9.1 Check, 12.2 Check, 12.5 route and 13.1 Check.
- F02. 13.2(d) with n′ = o gives h(S, n) ≤ card ι·rel(n, o), since h(S, o) = 0. With the roles exchanged it gives −h(S, n) ≤ card ι·rel(o, n). Take S = o², n = scale_c(o) and c > 0. Then h = 2·(−c) = −2c, rel(n, o) = 0 and rel(o, n) = c. The old right side is c < 2c, and the new one is 2c, with equality. Sweep: the other bounds with card ι, in the 13.1(a) route and the 13.2(d) route, are correct. In 13.1(a), rel(A ∩ P, S) = rel(A ∩ P, o^ι) because (A ∩ P) ∩ o^ι ⊆ S by purity. plan.json does not contain the bound.

## Evidence for C01

All of these were read in the worker's cache of AAC26 at commit 91ea0fd.

- CG/IntegralIdentityIdentity.lean has 59 lines and exactly these results:
  - the complete CAT(0) instance (AAC26 line 21);
  - the identification of the geodesic point with the least upper bound of the shifted meets (line 27);
  - affinity of val (line 37);
  - closed convex level sets with nonemptiness assumed (line 51).
- The telescoping mean-value lemma, which uses `exists_hasDerivAt_eq_slope`, is in CG/AddBound2.lean (lines 58–87).
- The stepwise grid bound is in CG/OfApply.lean (line 106).
- CG/IsClosedConvexNonempty.lean has definitions only (44 lines).
- Among the 161 AAC26 files in the cache, the only shift-lattice instance is the one on the lattices of a lattice system (LatticeSystem.lean line 134). So 2.4 has no source.
- Pattern: the join inequality of 1.5(a) is SubmoduleEqTop.lean line 62. AddBound2.lean has no statement of 1.5.

## Evidence for C04 and C05 (board state)

The review read the job branch, where ContinuousRankLatticesAndFiltrationsPartII and RealisationOfMatrixRankFunctionals are folders with a target only. On board `origin/main`, both have accepted designs: "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~4 (accepted)" and "REV-DESIGN-RealisationOfMatrixRankFunctionals~2 (accepted)". Both are also in the merge order, at lines 497 and 7 of board main's ORDER.txt. Three facts follow from the board-main texts:

- RealisationOfMatrixRankFunctionals (Scope) lists lattice and closed systems as this roadmap's. It does not cite this roadmap. So "it neither uses nor is used by this roadmap" is true.
- ContinuousRankLatticesAndFiltrationsPartII §3.1 "Squared Busemann limits" states (a), (b) and the scaling for rays in a pseudometric space, and concavity and inequality (c) on CAT(0) spaces. So "which states it" is checkable and true.
- Its Scope also owns the cone theorem, whose first clause is that 𝔉(L) is a Hadamard space.

With these facts, the Scope sentence "None of these is a second owner" was false. It now reads "Apart from the two statements named in the first item, none of these is a second owner." The ContinuousRankLatticesAndFiltrationsPartII bullet names the two statements: the Hadamard property, which is 2.2 for the shift lattice of 2.4, and 12.1, which is that roadmap's 3.1 restricted to CAT(0) spaces. The bullet keeps "not earlier in the merge order" as the reason nothing here depends on it. That wording is the repository's ownership vocabulary: 18 READMEs on main use "merge order". This is the one place N01 is not applied.

RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII exist nowhere: not on main, not on the board, not in an open pull request. C04 is right about them.

## Adversarial pass on the changed and added statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.1(b) route, v-scalar condition | E = K, v(q) = 1 | scale_1(o) = K on (−∞, −1], 0 on (−1, 0]; q·o = qK on (−∞, 0]; equality needs qK = K and qK = 0 | E = 0, statement holds | intervals swapped (F01) |
| 13.5 integrand bound | S = o², n = scale_c o; S = o, same n; S = r(ℓ), n = ev(1_(ℓ′)) | abs h = 2c vs 2·max(0, c) = 2c; abs h = c vs c; abs h = 1/4 vs max(1/4, 1/4) | holds, sharp | card ι on both terms (F02) |
| 1.5 Check, base witness | f(a, b) = (a + 1, b − 1) on the flow in one direction | f(min) = min(f), a + b kept, shift_s∘f = f∘shift_s, f(0, 0) = (1, −1) with second coordinate ≠ 0 | 1.5(b) fails without the base | new Check (C02) |
| 13.3(a) Check | r(ℓ₁), r(ℓ₂), o, n = ev(1_(ℓ′)) with ℓ′ = ℓ₁; ℓ′ = ℓ₂; ℓ′ a third line | left 1/4 − 1/4 = 0, −1/4 + 1/4 = 0, −1/2; right ind n = (−1/4) + 1/4 = 0; with the opposite sign, left = 1/2 | holds; the opposite sign fails | new Check (C03) |
| 13.3(c) Check | t = (1, 1)ᵀ, s = (1, 0), n = shift_c o | lr(t·o) = rel(o, scale_1 o) = 1; B_φ = φ − max(φ − c, 0) → c; h(o², n) = 2c | holds | new Check (C03) |
| 12.4 Check | σ = g = shift_c, c ≠ 0 | (shift_c y)° = y°, so ev(σ y) = ev(y) with ind 0, and g(ev y) has ind c; (ξ·shift_c y)_a = y_(a/ξ − c) ≠ y_((a − c)/ξ) | hypotheses needed | new Check (C03) |
| 5.2(d) rate under scaling | S = ℓ on (−∞, −1] in K²; o² + scale_(−1)(ℓ on (−∞, 0]) | rate 1 = rate of ℓ on (−∞, 0]; on (−1, 0] K² vs ℓ gives 1, on (0, 1] ℓ vs 0 gives 1, total 2 = card ι | holds | new part (N04) |
| 2.2 Check, shift lines | rank 4, s = 1, t = 0 | d = 2·1 = 2 at speed 2; reparametrised by s/2, d = 1 = abs(s − t) | holds | wording (N03) |
| Summary gloss | ℚ ∩ [0, 1] (CRL 1.1 Checks) | approximations of 1/√2 have no bound with val 1/√2 | excluded by the gloss as intended | wording (N02) |
| 2.3 locator | source vs README | source: level set {val = c} assumed nonempty; README adds sublevel sets and nonemptiness for rank > 0 via shift_(c/rank)(o) | consistent | locator (C01) |

## Checks run

- Dependency check (command of the brief, job-branch ORDER.txt):

      candidate: LatticeSystemsWithRealScalingAndPlaces is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
      depcheck: 39 roadmaps, 144 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The unedited README gives the same 39 roadmaps and 144 edges, so the difference from the review's 38/143 comes from changes elsewhere in the corpus. A run on a scratch copy of board-main ORDER.txt gives the same placement and 0 problems.
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere.
- `design.validate_plan`: `[]`. Summary: 13 layers, 47 targets, 115 tests (113 + 2 new), 0 gaps. plan.json round-trips as `json.dumps(indent=1)` with no trailing newline, as before.
- `sources.toml`: `cited_for` matches the README's AAC26 locators exactly. The `version_note` has 918 characters.
- This is a design-stage package, so there is no `Suggested.lean`. No elaboration or `#check` step applies.
- Ownership against open pull requests: the worker's overlap report found none. The roadmaps that overlap are the board designs named above, not open pull requests.

## For the maintainer

- ContinuousRankLatticesAndFiltrationsPartII (accepted design, ORDER line 497) states two results that this roadmap also states. One is its 3.1, the squared Busemann limits, which are 12.1 here on CAT(0) spaces. The other is the Hadamard property of 𝔉(L) in its cone theorem, which is 2.2 with 2.4 here. This roadmap's suppliers place it right after ContinuousRankLatticesAndFiltrations, so it comes earlier. Under the ownership rule, Part II should cite 2.2, 2.4 and 12.1 at its next revision. For pseudometric spaces it can keep its wider form of 3.1(a), (b) as a variant. Nothing in this package can change that roadmap.
- No section id changed. Consumers cite the numbering table, which is kept under the new heading "Numbering used by the planned consumers".
- The review's "Questions for the author" are not findings, and no text was changed for them. Three short answers follow.
  - Question 1 (a model of the scalar condition at a prime): Scope "Not here" already gives local systems at primes to later roadmaps of the family. AAC26 states the condition (LSD/ClosedSubmoduleSystem.lean line 59), but no instance was located among the cached files.
  - Question 2 (13.5 for every L² filtration): extending it needs the right side to be continuous in y. 13.2(e) gives that only for comparable values.
  - Question 3: 10.1 says nothing about scalar conditions in T. That is left to its consumers.
