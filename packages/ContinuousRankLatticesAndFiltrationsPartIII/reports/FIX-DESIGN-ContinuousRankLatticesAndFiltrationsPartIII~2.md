# Repair report: ContinuousRankLatticesAndFiltrationsPartIII, design round 2

Files changed: `packages/ContinuousRankLatticesAndFiltrationsPartIII/design/README.md`, `packages/ContinuousRankLatticesAndFiltrationsPartIII/design/plan.json`. `sources.toml` unchanged (no new source).

## REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIII/F01 (P2) — applied

Exponent-0 Check: "So p ≥ 1 is needed" → "the exponent 0 must be excluded; every p > 0 gives (a)". Pattern repaired by taking the offered generalisation: Conventions, 1.1, 1.2 and Scope now take real p > 0. Route of 1.1(a) goes through x = x′ and the triangle inequality. Sharpness Check recomputed for p < 1. Evidence below.

## REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIII/F02 (P2) — applied

Took the reviewer's second option. The Scope paragraph now names §8.2 of ContinuousRankLatticesAndFiltrationsPartII and §10.2, and says what Part II owns there: the rel bound and the action on filtrations. It says that this roadmap owns the class, f(⊥) = ⊥ (6.1(a)) and the rd bound (6.1(b)). "Neither roadmap needs the other" became a precise sentence. Evidence below.

## C01 (small correction) — applied

Summary: a continuous rank lattice now "has a least element ⊥ and a greatest element ⊤, and carries … val with val(⊥) = 0". The next sentence now says the roadmap drops the limit conditions and, wherever it can, also ⊥, ⊤ and val(⊥) = 0. This matches ContinuousRankLatticesAndFiltrations §1.1 at its head.

## N01 (format note) — applied

7.2, Check "Monotonicity (M) is needed": e(u, v) is now defined "for u < v, and ⊥ otherwise". plan.json test synced. Admissibility, (M) and (S) only read e at u < v, so the Check's values do not change.

## N02 (format note) — applied

4.1: "then val is a continuous rank lattice" → "then L with val is a continuous rank lattice". plan.json 4.1 statement synced.

## Evidence for F01

- The finding is right. Take p > 0. Put x′ = x. Then d(x, x)^p = 0 (`Real.zero_rpow`, Mathlib `Analysis/SpecialFunctions/Pow/Real.lean`, line 128, needs p ≠ 0). Drop the ⊔ term to get d(x ⊓ y, x ⊓ y′)^p ≤ d(y, y′)^p. `Real.rpow_le_rpow_iff` (same file, line 574, in `namespace Real`, hypotheses 0 ≤ x, 0 ≤ y, 0 < z) then gives d(x ⊓ y, x ⊓ y′) ≤ d(y, y′). The variable x is handled the same way. `dist_triangle` (`Topology/MetricSpace/Pseudo/Defs.lean`, line 212) finishes (a). (b) and (c) only use (a), and so does 1.2's route (1.1(a) and 1.1(c)). So the whole of Layer 1 holds for every real p > 0.
- The source asks only for a nonzero natural exponent: LSABC26, Lib/ValuedLattice/Basic.lean, the `variable` line of `namespace IsSortingLattice` (`{p : ℕ} … [NeZero p]`, extraction line 81; also line 111 for the completeness theorem). The README's source notes now say "for nonzero natural exponents".
- Why generalise rather than only change the sentence: once the Check is corrected, the restriction p ≥ 1 in the Conventions has no reason left. The general statement needs one library lemma less (`Real.add_rpow_le_rpow_add` is dropped from 1.1's Needs and from the Mathlib supplier contracts). No consumer is affected: the downstream note uses p = 2.
- New consequence, checked: the conditions for different exponents are not nested. On ℝ (and in any chain) the inequality fails for p < 1, at x = 0, x′ = 2, y = y′ = 1: the left side is 1 + 1 and the right side is 2^p. For p ≥ 1 it holds because abs(t)^p is convex: in the crossed case the pair (x − y′, y − x′) is majorised by (x − x′, y − y′). The 1.1 statement now says so, and its sharpness Check covers both directions.

## Evidence for F02

- ContinuousRankLatticesAndFiltrationsPartII §8.2, read at its open head with `roadmaps show`. It opens with a monotone f with val′∘f = val and f(⊤) = ⊤, and states "Then f(⊥) = ⊥". Its (a) is rel′(f(u), f(v)) ≤ rel(u, v), and the rest is the action on 𝔉(L). Its *Needs:* are Part II §§1.1, 2.3, 7.2 and ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1. So the finding is right: the class and f(⊥) = ⊥ had two statements and no owner was named.
- Owner chosen: this roadmap. Three reasons:
  - The dependency gate places this design right after ContinuousRankLatticesAndFiltrations (ORDER line 6), so it comes before ContinuousRankLatticesAndFiltrationsPartII (ORDER line 505). The brief's rule gives a duplicated object to the owner earlier in the merge order, with a citation from the later roadmap.
  - The other option, citing Part II §8.2 from 6.1, would make 6.1 and 6.2 wait behind Part II §7.2 (the L² cone) and the base's finite-mass systems (§12.1). Those are unrelated to a lattice fact that 3.1(a) proves in one line.
  - Nothing here uses Part II, and the gate still shows no edge to it.
- ContinuousRankLatticesAndFiltrationsPartII §10.2 route (b) does take "a greatest element of a closed sublattice", as the paragraph says; 5.3(a) is the general form.

## For the maintainers

- The matching change belongs to ContinuousRankLatticesAndFiltrationsPartII, in its own pull request. The opening sentence of its §8.2, "Then f(⊥) = ⊥", should cite ContinuousRankLatticesAndFiltrationsPartIII §6.1 (part (a)) once this design is placed in the merge order before it. No edit of this package can make that change.
- No id of this roadmap changed, and no name another roadmap cites changed.
- Ownership against open pull requests: checked by object against ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartII at their open heads (the only closest roadmaps that share objects; the overlap listing names no dropped id and no other pull request changing this roadmap).
- A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` comparison to run.

## Checks run

Dependency check (after the last edit):

    candidate: ContinuousRankLatticesAndFiltrationsPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 179 edges, 0 problem(s)

No UPWARD or CYCLE line.

Sections check (after the last edit):

    sections: 0 finding(s) against 16392d134f06 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citation resolver on the edited README: no cross-roadmap citation and no Lean name found nowhere. The resolver did not check Mathlib names on this host. The three new names (`Real.zero_rpow`, `Real.rpow_le_rpow_iff`, `dist_triangle`) were checked at the pin by file, line and namespace, as above. plan.json parses and still round-trips in its indent-2 format.

## Adversarial pass on changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) for p > 0 | p = 1/2, 1, 2; x = x′ | term d(x, x)^p = 0^p = 0; then d(x ⊓ y, x ⊓ y′)^p ≤ d(y, y′)^p, and rpow is monotone for p > 0 | holds for every p > 0 | route rewritten |
| 1.1(a), skewed Boolean lattice, p = 1/2 | x = x′ = a, y = b, y′ = ⊤, d(b, ⊤) = ε | sorting: left 1 + 0 = 1, right 0 + ε^(1/2) < 1, so the hypothesis fails; no counterexample | consistent | none |
| 1.1, p = 0 | same lattice and quadruple | sorting: 1 + 1 = 2 against 1 + 1 = 2; (a): 1 > 0 + ε | p = 0 must be excluded | Check sentence fixed |
| 1.1 on ℝ, p < 1 | x = 0, x′ = 2, y = y′ = 1 | left abs(0 − 1)^p + abs(1 − 2)^p = 2, right 2^p + 0 = 2^p < 2 | fails | stated in 1.1 and in the Check |
| 1.1 on ℝ, p ≥ 1 | crossed case x ≤ y, y′ < x′; p = 2 at (0, 2, 1, 1) | (x − y′, y − x′) majorised by (x − x′, y − y′), same sum; p = 2: 2 ≤ 4 | holds | stated in 1.1 |
| 1.1 Check, p > 1 | subsets of {1, 2}, x = y = ∅, x′ = {1}, y′ = {2} | left 0 + 2^p, right 2; p = 2: 4 > 2 | fails for p > 1, equality at 1 | none |
| 1.1 Check, p < 1 | x = ∅, x′ = {1, 2}, y = y′ = {1} | meets ∅, {1}: d = 1; joins {1}, {1, 2}: d = 1; left 2, right 2^p + 0^p; p = 1/2: 2 > 1.414 | fails for p < 1 | added bullet |
| 1.1 Check, p = 1 | all quadruples, val = cardinality | rd(A, B) = abs(A △ B), 2.2(e) | holds | none |
| Layer 1 Examples, small sets | subsets of ∅ and of {1} | one point; two-point chain, d^p = d for d ∈ {0, 1}, so every p > 0 holds | "for no other" needs ≥ 2 elements | Examples line scoped |
| 1.2 for p > 0 | route; atoms Check | route uses 1.1(a), (c) only; Check right side abs(1/n − 1/m)^p < 1 < 2 = left for p > 0 | holds | hypothesis p > 0 |
| Summary (C01) | ContinuousRankLatticesAndFiltrations §1.1 | bounded lattice, val(⊥) = 0, (i)–(iv); one-point lattice val = 0 | agrees | sentence fixed |
| 4.1 (N02) | ℚ ∩ [0, 1]; 𝔽₂³ | not complete, (iii) fails; finite, complete, val(0) = 0 | unchanged | wording |
| 7.2 Check (N01) | e at u ≥ v set to ⊥; t = v − u ∈ (1/(n+1), 1/n] | s(t) runs over [0, 1); admissibility only reads δ > 0, so u < v | P_e({x}) = ⊤ still | wording |
| Scope F02 paragraph | Part II §8.2 text; §10.2 route (b) | §8.2: same class, "Then f(⊥) = ⊥", rel bound; §10.2(b): closed sublattice has a greatest element | each claim found | paragraph rewritten |
| 6.1(a), (b) ownership | f(⊥): val′(f(⊥)) = val(⊥) = 0, then 3.1(a); rd bound from 2.2(h) with equality | no Part II input | owned here | none |
