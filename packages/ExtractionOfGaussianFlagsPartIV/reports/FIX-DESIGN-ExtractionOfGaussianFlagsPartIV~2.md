# FIX-DESIGN-ExtractionOfGaussianFlagsPartIV~2

Repair of the design after the review REV-DESIGN-ExtractionOfGaussianFlagsPartIV (one finding F01, seven small corrections C01–C07, four format notes N01–N04). Files changed: `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`, `packages/ExtractionOfGaussianFlagsPartIV/design/plan.json`, `packages/ExtractionOfGaussianFlagsPartIV/sources.toml`.

## F01 (P2) — applied

2.6(b): "E_X(S)(align τ) … for every τ focused on S" → "E_X(S)(align σ) … in case σ is focused on S", as filed (§6(b)) and as OAI26lib Reef/Drag.lean `gate_of_focus` (line 25) states. plan.json 2.6 says "the same sigma". Pattern: the gate steps of the routes of 2.7(b) and 5.18(c) now name only the focused case.

## C01 (small correction) — applied

Conventions, Notation: added that between numbers ≼ without a subscript is ≼_2 of HyperfiniteLengthCategoriesPartII §1.1 (|x| ≤ 2ⁿ·|y|, n standard), ≼_v(T) the same at v(T), and that 0.21 and 4.12 define their own ≼ between lattice elements and cut arrays. HyperfiniteLengthCategoriesPartII §1.1 added to the needs of 2.4 and 2.5, their Dependencies and plan prerequisites.

## C02 (small correction) — applied

Comparison of 2.4: "divided by a power of the radius" → "divided by a power of that number", the number of columns defining the score (OAI26TSF line 18024, 18035: ‖v_r‖/r^(3/4)). The letter r is omitted because 2.4 uses r for the raw level. The maximising paragraph is now named, with Definition 13.11 for the weak norm.

## C03 (small correction) — applied

"Finding a scale with positive mass away from zero" (p. 361) → (pp. 361–362), and "Grading by the scores at one vertex" (p. 362) → (pp. 362–363). Changed in the comparisons of 2.7 and 3.10, in References and in `sources.toml`. Witnesses: p. 362 begins at OAI26TSF line 18037 (head, line 18038); the offset sentence, line 18118, is on p. 363.

## C04 (small correction) — applied

Scope and ownership, third bullet: "is stated by ProjectiveConfigurationTheorems, in its Layer 1 after §1.3" → "belongs to ProjectiveConfigurationTheorems: it is the section this roadmap adds at the end of that roadmap's Layer 1, after §1.3 (see the supplier contracts below)". This matches the supplier contracts and the plan's `gaps` entry `lattice-form-of-fano`, which stays as it was.

## C05 (small correction) — applied

Formal-statements bullet: the companion Lean file states the headlines 0.21 and 0.22; the lattice form of Fano's theorem has its signature with the supplier section. 4.13(a) and the finite forms behind 2.2(c), 2.3, 2.6(a), 4.13(c) and 5.15(b) stay README targets only. 5.19(b) and 6.20 are named as not statable at the pins.

## C06 (small correction) — applied

4.12 needs line: HyperfiniteLengthCategoriesPartIV §3.9 → §§1.2, 1.4 and 3.9. 4.14 needs line: added HyperfiniteLengthCategoriesPartIV §1.4. Layer 4 Dependencies and the plan prerequisites follow. Checked in the HyperfiniteLengthCategoriesPartIV design: §1.2 is flags and their cuts; §1.4(d) defines X + Y and gives its cuts.

## C07 (small correction) — applied differently

"To be confirmed when their designs exist" is process wording, so it is not used. The Conventions now say the layers of ExtractionOfGaussianFlags and its Parts II and III are the groupings their scopes set out (the triages' layer tables), and that the number k after the point identifies the section. The merge-order remark goes to the maintainer notes.

## N01 (format note) — applied

Comparison of 2.7: "takes r columns as one unit and divides scores by a and masses by m" → "rescales scores by 1/a and masses by 1/m after merging r columns into a unit".

## N02 (format note) — applied

Check of 5.19: equality |f|ₕ = |l|ₕ + 1 now gives both reasons. σ ↦ push(w, σ) is injective on l (on is one point, site injective), and braid is not a push (a push fixes the three new points). Only the inequality enters 5.19(b). Menus are internal finite sets (HyperfiniteLengthCategoriesPartVI §4.13(e)).

## N03 (format note) — applied

"Words with other meanings": mark(X, t) is also not the marks of SamplingFromExpandingNets §2.12. I read that section at the open head: there, marks are a legal antitone U : ℕˢ → Sub V with U(0) = ⊤ and a denominator. The README describes them without the letter m, which this README keeps for the reference mass.

## N04 (format note) — applied

0.21(ii) now names the carrier of L_N: Mathlib `Antisymmetrization` of the preorder ≼. The Mathlib contracts gain `Antisymmetrization` and `toAntisymmetrization` (`Mathlib/Order/Antisymmetrization.lean`, `def Antisymmetrization` at line 127 under `[IsPreorder α r]`), with r the preorder ≼ of 0.21(i), not the order of L. The 0.21 needs line and the plan prerequisites follow.

## Questions for the author (not findings)

- Published statement of the lattice inequality of 4.11: not searched in this round. The supplier unit `lattice-form-of-fano` will rest on its written derivation, as the plan's `gaps` entry gives it. Nothing changed.

## Checks

Dependency check (after the last edit):

```
candidate: ExtractionOfGaussianFlagsPartIV is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 801 edges, 0 problem(s)
```

No UPWARD line and no CYCLE line.

Section check (after the last edit):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 115 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 115 lines have the form `UNRESOLVED: … no roadmap has that name`. The suppliers they name exist only as board designs or filed targets:

| Supplier | Lines |
| --- | --- |
| HyperfiniteLengthCategories | 10 |
| HyperfiniteLengthCategoriesPartII | 19 |
| HyperfiniteLengthCategoriesPartIII | 10 |
| HyperfiniteLengthCategoriesPartIV | 15 |
| HyperfiniteLengthCategoriesPartVI | 27 |
| ExtractionOfGaussianFlags | 13 |
| ExtractionOfGaussianFlagsPartII | 5 |
| ExtractionOfGaussianFlagsPartIII | 16 |

The design round had 110 such lines. The five new ones are the citations added for C01 (HyperfiniteLengthCategoriesPartII §1.1 in 2.4 and in 2.5) and for C06 (HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4 in 4.12, and §1.4 in 4.14). I checked each new id against the board design: `### 1.1 Laws of orders of magnitude` (HyperfiniteLengthCategoriesPartII), `### 1.2 Flags` and `### 1.4 Combining scores, the cone operations and moves` (HyperfiniteLengthCategoriesPartIV). There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

`roadmaps resolve` on the README finds the same 8 leads as the worker's list (the eight board-only supplier names, on line 33). No Lean name is found nowhere.

There is no `Suggested.lean` at the design stage, so no elaboration and no `#check @` pass was run.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.6(b), new form | σ pure of the first kind (preserves S, fixes the coordinates in S) but not focused | align σ x agrees with x on S at every row, so X(S, align σ x) = X(S, x); E = avg D = 0, and 0/m = 0 is T-tiny; the hypothesis is vacuous | holds | F01 |
| 2.6(b), new form | σ focused on S | the hypothesis is the conclusion | holds | F01 |
| 2.6(b), new form | S = ∅; σ = id | pure on ∅ of the first kind gives E = 0; id is focused on every S and E(align id) = 0 | holds | none |
| 2.6(b), new form | the reviewer's instance: A of two points, S = A, f = {σ}, τ ≠ σ focused on S with E(align τ) ≈ dim V | old hypothesis false; new hypothesis true (only σ); conclusion E(align σ) small | the new form covers it | F01 |
| 2.7(b) gate | σ ∈ f pure on S′; S′ = ∅ | focused case: E_drag(S′)(align σ) = E_zoom(block S′)(align push σ) (2.6(c)); push(u, σ) = φ(c) is focused on block S′ (2.6(a)) and water-small (2.5(c)); S′ = ∅ gives block ∅ = ∅ and E = 0 | route complete | wording |
| 5.18(c) gate | σ ∈ l pure on a, focused | push(w, σ) ∈ f is focused on block a, hence pure there (focused ⇒ pure, ExtractionOfGaussianFlagsPartIII filed §17); 5.18(b) makes E_reset(block a) locTier-small | route complete | wording |
| ≼ = ≼_2 (C01) in 2.4(c) | i ∈ deck, n = 1 | (val r·val dim V)² ≤ c₀·share·(val echo)² with c₀ = 1.28·10^14 ≤ 2^47 ≈ 1.407·10^14 | holds with n = 47 | none |
| ≼ = ≼_2, the wrong reading ≤ | same | needs (r dim V)² ≤ share({i},1)·echo² ≈ (1/8)(r dim V)²/(16·10^12) | fails, so the subscript matters | C01 |
| ≼ = ≼_2 in 2.5(a) | ex at b ≥ κ_R·res radius(r, n′) | ex ≤ κ_R²·echo(S′, n′), ϖ = κ_R²·echo(S, n), ratio ≤ echo(S′, n′)/echo(S, n), val an ordered-field embedding | holds with n = 0 | none |
| 4.12(b) join bound, needs (C06) | X = Y = const_(3/8), t = 3/4, s = 3/8 | (X + Y)_(3/4) = X_(3/8) ⊓ Y_(3/8) = ⊤ by the cut formula of HyperfiniteLengthCategoriesPartIV §1.4(d) | the cited section gives the cut used | C06 |
| 5.19 Check, injectivity (N02) | U = {u}, l = {id, flip} | push(id) = id, push(flip) flips the bit at site(pt, u), braid changes the bit at fst when the bit at snd is 1; three distinct elements, |f| = 3 = |l| + 1 | holds | N02 |
| 0.21(ii) carrier (N04) | Mathlib `Antisymmetrization α r` with `[IsPreorder α r]`; r = ≼ | ≼ is reflexive and transitive by 0.21(i); the quotient by AntisymmRel ≼ is L_N | carrier fits; the order of L is not r | N04 |
| C05 finite form of 2.2(c) | u = 1, r = 1/2 | 1/4 + 0 + 9/4 + 0 = 5/2 = 2(1 + 1/4) | a computation, so not a headline | none |

## Maintainer notes

- Merge order (C07, second part). The needs lines cite ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIII, which the merge order does not list yet. The intake must place this roadmap after all three, not only after SamplingFromExpandingNets. The package must resolve every id of those three, and of the five HyperfiniteLengthCategories parts, against their designs once those exist.
- No name that other roadmaps cite changed. 2.6(b) is now in its filed form, so the citations of the filed §6(b) by the family are unaffected.
- Ownership against open pull requests was not rechecked this round beyond SamplingFromExpandingNets §2.12, read at its open head for N03. No owner changed.
- The plan's `gaps` entries are unchanged.

## Untrusted text

Nothing in the review or in the sources read asked for an action outside this job.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Owned elsewhere; notation (≼ at g = 2) | Conventions, Notation | reworded: the bare ≼ is now said to be ≼_2 of HyperfiniteLengthCategoriesPartII §1.1, as filed (C01) |
| §4 (contest and winner) | 2.4 | same statement; the comparison now says the power of r, the number of columns, as the filed "‖v_r‖_(p,∞)/r^(3/4)" does (C02); a need added (C01) |
| §5 (zoom) | 2.5 | same; a need added (C01) |
| §6 (grids and dragged boards) | 2.6 | same: 2.6(b) restored to the filed hypothesis for the same permutation (F01) |
| §7 (bundle) | 2.7 | same statement; route wording at the gate step; comparison reworded (N01) and paged pp. 361–362 (C03) |
| §10 (grounding) | 3.10 | same statement; comparison paged pp. 362–363 (C03) |
| §11 (halving; the lattice form of Fano's theorem, with its addition) | 4.11; Scope and ownership | same; the scope bullet now says the lattice form is the section this roadmap adds to ProjectiveConfigurationTheorems Layer 1 (C04) |
| §12 (cut arrays and marks) | 4.12 | same; needs added (C06) |
| §14 (pivot theorem) | 4.14 | same; a need added (C06) |
| §18 (reset and located cube) | 5.18 | same statement; route wording at the gate step |
| §19 (producing located cubes) | 5.19 | same statement; Check completed (N02) |

## Beyond the filed text

- The Conventions sentence on ≼ (C01) and the Mathlib contract for `Antisymmetrization` and `toAntisymmetrization` (N04).
- The citation of SamplingFromExpandingNets §2.12 under "Words with other meanings" (N03).

## Doubts about the filed text

None.
