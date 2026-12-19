# FIX-PKG-ArakelovDegreesOnArithmeticGaussianGeometries~2

One review (REV-PKG-ArakelovDegreesOnArithmeticGaussianGeometries): one finding (F01, P2), three small corrections and three format notes. I checked all seven against the cited sections at their open heads, the ArithmeticGaussianGeometries package at its board pull request head, and the pins. All seven are correct. F01 is repaired with an existing owner for one of its two facts (below). The other six are applied. Files changed: `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md`, `Suggested.lean` and `sources.toml`. `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — applied differently

Conventions: F(zero) = const_0 on every coordinate alphabet now cites EntropyProfilesAndGaussianModels §§8.5, 10.3 through the clause (chain). The 𝒢-stability of the step family is derived from (equivariance), ContinuousRankLatticesAndFiltrations §§9.3, 9.4, 12.1 and EntropyProfilesAndGaussianModels §4.4. EntropyProfilesAndGaussianModelsPartII §§5.2, 5.3 are kept as the mixed-alphabet case. Updated: Needs/Dependencies of 2.1, 2.2, 3.4, 4.1, 4.2, 6.1, 6.3; three route sentences; Scope; contracts. Reason below.

## C01 (small correction) — applied differently

(ii) now takes "S with gdef(pr, S) < ∞", and (iii) takes "gdef(g, S) < ∞". A sentence notes that both hold for step-generated S (4.3) and for the cut of a direct sum in (v). I did not write "step-generated S": law (v) applies (ii) to the cut of an arbitrary S ⊕ S′, whose projection defect is 0.

## C02 (small correction) — applied

The docstring of `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` now says that only nonemptiness (7.1) uses `h`. Convexity and closedness hold for the predicate on any data. The 7.3 route got the same sentence. The signature is unchanged.

## C03 (small correction) — applied

`hM₁` was dropped from `IsSaturatedRealisation.imageDefect_cocycle`. In the README, the Layer 1 preamble now reads "M a finite-mass system … 1.2 and 1.3 assume mass 1". The Summary headline, the Generality bullet and the Lean docstrings say "finite-mass". 1.1 gained a sentence: the route never uses the mass, and a realisation needs mass ≤ 1 (ArithmeticGaussianGeometries §2.1(e)).

## N01 (format note) — applied

3.1, Checks, two coordinates: "ι = {1, 2} and S = W ⊕ U" → "ι = {1, 2}, S = W ⊕ U and counters c = 0".

## N02 (format note) — applied

The docstrings of `Alphabet.IsGaussianGeometry`, `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` were rewrapped at 100 characters (counted as characters, not bytes). The words are unchanged. No line of the file now exceeds 100 characters.

## N03 (format note) — applied

`sources.toml`: `cited_for` no longer lists 7.3. "No identifier or line of it is reused." → "None of its machine-made identifiers is used." This matches the README. `version_note` is now 968 characters, within the 1000-character limit.

## Why F01 cites an owner for F(zero) = const_0

I confirmed the finding. EntropyProfilesAndGaussianModelsPartII Layer 5 opens with "paths are paths on the mixed alphabet". The reviewer's (scale) derivation is correct. But EntropyProfilesAndGaussianModels §10.3, at its open head and with no alphabet fixed, already states F(zero) = const_0 for every map with the chain law on a predicate that satisfies the closure conditions, and §8.5 there proves the finitely supported filtrations satisfy them. So the fact is cited from its owner, not derived again. No roadmap states the 𝒢-stability on every alphabet (searched with `roadmaps grep`), so that derivation stays in the Conventions, with a sentence saying it belongs with EntropyProfilesAndGaussianModelsPartII Layer 5.

## Checks run

**Elaboration.** From the content checkout: `lake env lean packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean` gave no errors and exactly eight warnings, all `declaration uses sorry`:

```
Suggested.lean:917:8: warning: declaration uses `sorry`
Suggested.lean:1009:8: warning: declaration uses `sorry`
Suggested.lean:1056:8: warning: declaration uses `sorry`
Suggested.lean:1094:8: warning: declaration uses `sorry`
Suggested.lean:1106:8: warning: declaration uses `sorry`
Suggested.lean:1122:8: warning: declaration uses `sorry`
Suggested.lean:1156:8: warning: declaration uses `sorry`
Suggested.lean:1198:8: warning: declaration uses `sorry`
```

The object file of `TauCeti.InformationTheory.LabelEntropy` was present, so nothing was built. There is no `set_option` and no `variable`.

**Signature pass.** A scratch copy of the file ended with `#check @name` for all 11 of the roadmap's own declarations, and I elaborated it once. I compared each type with its README statement.

- `IsSaturatedRealisation.imageDefect_cocycle` now has hypotheses `IsFiniteMassSystem DM relM`, `IsClosedSystem …` and `IsSaturatedRealisation …`, and no mass hypothesis. This matches the new 1.1.
- The other ten types are unchanged.
- No binder was lost.

**Dependency check** (after the last edit):

```
depcheck: 46 roadmaps, 158 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The review's run gave 45 roadmaps and 157 edges. The README as it stood before this round, gated now on a scratch copy, gives the same 46 and 158, so the difference is drift in the repository, not this change. No new supplier was added: EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations were already suppliers.

**Other checks.**

- *Citation resolver.* It reports one lead: ArithmeticGaussianGeometries §2.1, the known false positive (a board package earlier in the merge order). I read §2.1 at the head of its board pull request: (a) the kernel law, with no mass hypothesis; (d) the mass-1 preimage law; (e) mass ≤ 1. No Lean names were reported missing.
- *Sign check.* The worker's `depgraph.sign_problems`, run on the change and on the whole README, returns `[]`, and `sign_notes` returns `[]`.
- *Additions.* `additions.package_problems` returns `[]`.
- *Ownership against open work.* No new construction was added. F(zero) = const_0 now cites its owner, EntropyProfilesAndGaussianModels §10.3. For "a morphism carries a generated family onto the family generated by the image" I searched the open heads and main (`roadmaps grep`) and found no owner.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EntropyProfilesAndGaussianModels §8.5 | yes (open head) | yes | proves that "finitely supported filtration" satisfies the closure conditions |
| Conventions | EntropyProfilesAndGaussianModels §10.3 | yes (open head) | yes | F(zero) = const_0 under the chain law for a predicate with the closure conditions; no alphabet is fixed in Layer 10 |
| Conventions | EntropyProfilesAndGaussianModels §4.4 | yes | yes | elements of 𝒢 preserve finite support |
| Conventions | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | const_c is ⊤ for a ≤ c and ⊥ for a > c |
| Conventions | ContinuousRankLatticesAndFiltrations §§9.3, 9.4, 12.1 | yes | yes | morphisms commute with images and preimages and are bounded-lattice maps; the generated family is the least such family; actions are by rank-preserving automorphisms |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes (open head) | yes, on the mixed alphabet | now cited only as the mixed-alphabet case |
| Conventions | ArithmeticGaussianGeometriesPartII (Conventions) | yes (open head) | yes | reads the clauses of EntropyProfilesAndGaussianModelsPartII 5.1 on every coordinate alphabet |
| 1.1 | ArithmeticGaussianGeometries §2.1 | yes (board package head) | yes | (a) kernel law with no mass hypothesis; (e) mass ≤ 1 |
| 2.1, 6.1 | EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.3, 9.4, 12.1 | yes | yes | via the Conventions (𝒢-stability) |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3 | yes | yes | via the Conventions (W and 0 are steps) |
| 2.1, 3.4, 6.1 (Checks) | the Conventions; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | W is a step subspace |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| F(zero) = const_0, every alphabet | binary alphabet; wrong model const_1 | ‖zero‖ = 0, so p = q = 0 and r = 0 in the chain law: rank((F zero)_a) = P(0 ≥ a) = 1 for a ≤ 0 and 0 for a > 0, so F(zero) = const_0; const_1 has rank 1 at a = 1/2, while the chain law gives P(0 ≥ 1/2) = 0, so const_1 is excluded | holds | citation of EntropyProfilesAndGaussianModels §10.3 |
| W, 0 step subspaces | mass 1 | (F zero)_0 = W of rank 1, (F zero)_1 = 0 of rank 0; h(1) = h(0) = 0, so 2.2(a) gives deg W = deg 0 = 0 | holds | none |
| 𝒢-stability of the step family | g = id; g a renaming on I, x on J disjoint from I; g and g⁻¹ | id: φ = id; disjoint: g·x = x (EntropyProfilesAndGaussianModels §4.4), so φ_g fixes (F x)_a; φ_g(𝒮) ⊆ 𝒮 and φ_(g⁻¹)(𝒮) ⊆ 𝒮 give 𝒮 = φ_g φ_(g⁻¹)(𝒮) ⊆ φ_g(𝒮); rank((F(g·x))_a) = rank((F x)_a) | holds | derivation in Conventions |
| 1.1(b) without mass 1 | mass 0; mass 1 Check t = diag(1, ℓ), s = (1 0) | mass 0: lr(r S) = 0 and r S pure, so r S = 0, and every defect is rel(0, 0) = 0: 0 + 0 = 0 + 0; mass 1: 0 + 1 = 0 + 1 as before | holds | hypothesis dropped |
| Cert law (ii) with gdef(pr, S) < ∞ | (v) on S ⊕ S′; line (q, 1)·W; (A2) | (v): pr·r_ℓ(S ⊕ S′) = r_ℓ(S) = r_ℓ(pr(S ⊕ S′)), so the defect is 0; line: gdef(pr, ·) = log abs(q) < ∞; (A2): X is step-generated, so the defect is finite by 4.3 | every use is covered | hypothesis added |
| Cert law (iii) with gdef(g, S) < ∞ | g = (q), S = W; (A3) | gdef((q), W) = log abs(q) < ∞; (A3): S^(N(q+1)) is step-generated, so the defect is finite by 4.3 | every use is covered | hypothesis added |
| 7.3 without h | data where (D1) fails; two degrees deg₁, deg₂ | the set is empty, hence convex and closed; (D7) at a midpoint: ½(lhs₁ + lhs₂) ≤ ½(deg₁(gS) + deg₂(gS)) because gdef, rank, max and cost do not depend on deg | holds | docstring and route sentence |
| 3.1 Check, counters | c = 0 against c = (1, 0) | c = 0: y = a₁u + a₂ − log 1 − log 2 = a₁u + a₂ − log 2; c = (1, 0): the elimination at 1 subtracts log 2 too, so y = a₁u + a₂ − 2·log 2; so the stated value needs c = 0 | holds as reworded | "counters c = 0" |

## For the maintainer

- The Lean signature of `IsSaturatedRealisation.imageDefect_cocycle` lost its argument `hM₁`. Nothing in this roadmap uses the theorem, and no other roadmap can cite a board package's names.
- No section id, heading, layer or other Lean name changed.
- EntropyProfilesAndGaussianModels §§8.5 and 10.3 are newly cited. That roadmap is already a supplier earlier in the merge order, so the merge order is not affected.
- The every-alphabet stability of the step family is stated in this roadmap's Conventions. It belongs with EntropyProfilesAndGaussianModelsPartII Layer 5, which fixes the mixed alphabet. When that layer is read on every coordinate alphabet (as ArithmeticGaussianGeometriesPartII's Conventions do for 5.1), the derivation can move there.
- Nothing suspicious was found in the review text.
