# FIX-DESIGN-RankTestsAndBlockApproximationPartII~15

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~14`, a review of `585946f`. The review has one finding, F01 (P2), with a `Re-raised: F01` line; round 14 had marked it not actionable. It has no small corrections and no format notes.

Since the review was written, the operator has decided the question F01 re-raises. The decision is in `packages/RankTestsAndBlockApproximationPartII/reports/MAINTAINER-NOTES.md` (board commit `d6e4f08`). The review itself says "No maintainer notes were supplied". The note makes two points:
- the two supplier additions are planned by the design as `gaps` entries of `design/plan.json`, and the package stage writes them as `additions.json` and `additions/`. Their absence at the design stage "is not a defect of the design and is not to be raised as one";
- the README must say, wherever it uses the planned ids DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, that the section is a planned addition. A passage that reads as if the section were already on main is to be raised.

This round follows that decision. Some of the review's text is not a finding, and nothing was changed for it:
- the "possibly out of scope" warning on the finite-field extraction of §§5.3 and 6.4;
- the two items under "For the human reviewers": that scope question, and the staging conflict, which the note now settles.

Files changed:
- `packages/RankTestsAndBlockApproximationPartII/design/README.md`: the routes of 2.1, 2.3, 2.4 and 2.5, the Layer 2 Dependencies and one sentence of Scope and ownership.

`design/plan.json` and `sources.toml` are unchanged.

## F01 (P2) — applied differently

Following the operator's staging decision, the units and `additions.json` are not written here: the package stage writes them from the plan's two `gaps` entries. What a design can repair is repaired instead: each route or Dependencies use of §7.11 or §2.5 now names the section, says this roadmap adds it, and points to its full statement under the supplier contracts.

### Why the requested repair is not made here

The review asks this round to do three things:
- deliver the two units, their records and a supplier signature;
- cite §7.11 and §2.5 on the *Needs:* lines;
- remove the `gap:` prerequisites from the plan.

The operator's note settles each of them:
- **Delivering the units.** The note gives this to the package stage, and says their absence is not a defect of the design.
- **The *Needs:* lines.** Against main these ids resolve to nothing. Round 13's probe with exact ids gave three blocking `UNRESOLVED` lines, so the *Needs:* lines keep naming the layers at whose end the sections go.
- **The plan's `gap:` prerequisites.** At the package stage, the plan's `gaps` entries are what require an addition record for each statement, so they stay.

What the review wants kept is kept:
- both general statements, with their Checks (ℤ/9; e = (2, 2, 2));
- the direct corner routes of 2.3, 2.4 and 2.5.

### The operator's first check: what the plan carries

`plan.json` records both entries:

| slug | supplier | section | neededBy |
|---|---|---|---|
| `length-test-for-freeness` | DeformationAndDerivedPatchingAlgebra | "Layer 7: Finite complexes, signed duality and coefficient towers (a new section at its end, after §7.10: §7.11)" | 2.3, 2.5 |
| `monomial-ideals-of-truncated-polynomial-rings` | ZeroDimensionalIdeals | "Layer 2: multiplication maps and Stickelberger's theorem (a new section at its end, after §2.4: §2.5)" | 2.4 |

Each `detail` holds the unit as the package writes it. The supplier entries read `§7.11 (addition at the end of Layer 7)` and `§2.5 (addition at the end of Layer 2)`.

Each unit is stated in its supplier's generality:
- **The length test** is stated for any commutative ring of finite length, which need not contain a field (the ℤ/9 Check), with a local form and an algebra form.
- **The monomial-ideal unit** is stated for any field, any finite set of variables and any e with every e_i ≥ 1.

Neither is shaped by the corners: those are the cases e = (m, B), and A_(m,B) or A_(a,b).

Neither is already stated at the pins. I searched by object:
- **Mathlib, `Mathlib/RingTheory/Length.lean`.** It has additivity (`Module.length_eq_add_of_exact`, line 168), lengths of products and of free modules (`Module.length_pi`, line 245; `Module.length_of_free_of_finite`, line 271) and `Module.length_eq_finrank` (line 292). These are the inputs of the unit's route. There is no freeness test.
- **Tau Ceti, length files.**
  - `TauCeti/RingTheory/Length/Free.lean` gives the length of a free module under restriction of scalars.
  - `RelationBound.lean` gives length bounds from relations modulo a maximal ideal.
  - `TauCeti/CategoryTheory/Abelian/Length.lean:111`, `CategoryTheory.isIso_of_epi_of_length_eq`, says that an epimorphism between objects of equal finite length in an abelian category is an isomorphism. That is the step K = 0 of the route, not the statement.
- **Tau Ceti, polynomial files.** `TauCeti/RingTheory/MvPolynomial/Ideal.lean` and `Quotient/Span.lean` mention annihilators only of cokernels and torsion sets. `MonomialOrder.IsGroebnerBasis.basisQuotient` gives the basis of a quotient and nothing on annihilators.
- **Other roadmaps and the board.**
  - The open heads add neither a `### 7.11` to DeformationAndDerivedPatchingAlgebra nor a `### 2.5` to ZeroDimensionalIdeals (`roadmaps grep --readme-only`). The `### 7.11` matches are in ShimuraVarieties and StableHomotopyKTheory.
  - `roadmaps overlaps ZeroDimensionalIdeals`: no open pull request changes it.
  - The only open pull request that changes DeformationAndDerivedPatchingAlgebra is #3027. At its head, Layer 7 ends with `### 7.10` (line 1539), and Layer 8 follows at line 1570.
  - No board `additions.json` names either supplier.
  - No other board `plan.json` plans an addition to ZeroDimensionalIdeals, or to Layer 7 of DeformationAndDerivedPatchingAlgebra. The six other packages' entries for that supplier give its sections 1.10, 3.2, 4.6, 5.4–5.6, 5.8, 6.5, 6.7–6.8, 8.6 and R03.3, none in Layer 7.

### The operator's second check: the ids and how the README reads them

The ids are the next free ones at content main `88af0cf`. I computed them with the worker's `additions.outline`, `additions.referenced_ids` and `additions.next_ids`:
- DeformationAndDerivedPatchingAlgebra Layer 7: the last unit is 7.10, and the next free id is 7.11;
- ZeroDimensionalIdeals Layer 2: the last unit is 2.4, and the next free id is 2.5.

`git diff --stat c1c913c 88af0cf` is empty for both supplier folders. Neither README mentions those ids in a way that forces a skip:
- DeformationAndDerivedPatchingAlgebra line 1285, "Boxer–Calegari–Gee–Pilloni, §7.11", follows an author;
- ZeroDimensionalIdeals line 210, "Sturmfels (2002), Proposition 2.5", follows an author.

Every use of §7.11 or §2.5 in the README, after this round:

| place | how it reads now |
|---|---|
| Conventions (two bullets) | "the sections this roadmap adds to its suppliers, DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5" (unchanged) |
| 2.1, the ring A_(m,B) | was "the ring A_e of ZeroDimensionalIdeals §2.5"; now "For m, B ≥ 1 this is the ring A_e … of the section on monomial ideals of truncated polynomial rings that this roadmap adds to ZeroDimensionalIdeals as §2.5 (stated under the supplier contracts below)" |
| 2.3(a) route | was "the algebra form of DeformationAndDerivedPatchingAlgebra §7.11 … The local form of §7.11"; now "the algebra form of the length test for freeness, the section that this roadmap adds to DeformationAndDerivedPatchingAlgebra as §7.11 (stated under the supplier contracts below) … The local form of the length test" |
| 2.4 route (two bullets) | was "of ZeroDimensionalIdeals §2.5" twice; now "of the section on monomial ideals of truncated polynomial rings that this roadmap adds to ZeroDimensionalIdeals as §2.5 (stated under the supplier contracts below)", then "of that added section" |
| 2.5 route | was "the algebra form of DeformationAndDerivedPatchingAlgebra §7.11 … So by §7.11"; now the same wording as 2.3, then "So by the length test" |
| Layer 2 Dependencies | each id now carries "a section this roadmap adds at the end of that roadmap's Layer 7" (or "Layer 2"), or "the same added section" |
| Scope and ownership | the list of the two additions is unchanged ("this roadmap adds each of them there as a new section"). The sentence on 2.1 was "the case e = (m, B) of ZeroDimensionalIdeals §2.5"; now "of the section this roadmap adds to ZeroDimensionalIdeals as §2.5" |
| Supplier contracts | "Section this roadmap adds, at the end of Layer 7 … after §7.10" and "… at the end of Layer 2 … after §2.4" (unchanged) |

The *Needs:* lines of 2.3, 2.4 and 2.5 are unchanged. They name the supplier layer, and add "the section this roadmap adds at the end of that layer".

In 2.1 the clause "For m, B ≥ 1" is new. The unit assumes every e_i ≥ 1, and its own Check notes that e_i = 0 gives A_e = 0, which is not local. 2.1's direct derivation still covers every m and B.

## Adversarial pass on the changed text

No statement, hypothesis or Check of this roadmap changed. The rows test each reworded citation: that the use falls within the cited unit's hypotheses, and that the unit gives the value the route needs.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1: A_(m,B) is the unit's A_e | m = 0, B = 2; m = B = 1; m = 2, B = 3 | m = 0: A_(0,2) = 0, the box is empty, dim 0 = 0·2, but e_1 = 0 lies outside the unit (A_e = 0 is not local). m = B = 1: A = k, box {(0, 0)}, dim 1, maximal ideal 0. (2, 3): box 6 = 2·3, (x, t)^4 = 0 since i + j ≤ 1 + 2 = 3 | the unit covers only m, B ≥ 1 | "For m, B ≥ 1" added |
| 2.3(a): local form and algebra form for A_(m,B) | m = B = 2, r = 1 and r = 2; the residue-degree countercontrol | A_(2,2) is local with residue field k, so it has residue degree 1 and length 4 = dim. J = A_(2,2): ρ = 1, length 4 = 1·4, free. J = A_(2,2)²: ρ = 2, length 8 = 2·4. The unit's 𝔽₄ over 𝔽₂ Check (length 1, dimension 2) does not arise, since the residue field is k | the hypotheses hold whenever mB > 0 | none |
| 2.4: reflected monomial and statement on free modules | κ = (1, 0) in A_(2,2), r = 1; I′_1 in A_(2,3), r = 2 | κ = (1, 0): N(I_κ) = {(0, 0)}, reflected monomial x^(1−0) t^(1−0) = xt, equal to the opposite monomial x^(m−1−i) t^(B−1−j) of (0, 0), and dim = 1·1 = r·Σκ̂. I′_1 = (x, t): N = {(0, 0)}, dim F/𝔞F = 2·1 = 2 = r·min(1, 2)·min(1, 3) | the unit's e − 1 − a matches the opposite monomial; e_i ≥ 1 holds since mB > 0 | none |
| 2.5: length test over A_(a,b) | J = A_(4,4), P = 2, a = b = 2, V = span{1, x, t, xt}; P = 0 | A_(2,2) acts through x², t², with residue field k: length(J) = dim J = 16 = 4·4 = dim V·length(A_(2,2)), so the 4 generators form a basis. P = 0 forces J = 0 before the unit is used | within the unit's hypotheses (a, b, P ≥ 1 on that branch) | none |
| Layer 2 Dependencies against the *Needs:* lines | the edges of 2.3, 2.4 and 2.5 | 2.3 and 2.5 cite DeformationAndDerivedPatchingAlgebra Layer 7, and 2.4 cites ZeroDimensionalIdeals Layer 2, both before and after; the section check reads the same edges (0 findings) | no edge changed | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 (route prose, as an added section) | the planned unit: `gaps` entry `monomial-ideals-of-truncated-polynomial-rings`, stated under the supplier contracts; Layer 2 on main ends with §2.4 (line 285) | yes: basis and locality of A_e, e_i ≥ 1 | 2.1 derives both directly and cites nothing for them |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (route, as an added section) | Layer 7 on main (lines 1380–1597), ending with §7.10 (line 1566); §7.11 is the planned unit, `gaps` entry `length-test-for-freeness` | yes, the planned unit's local and algebra forms | delivery at the package stage (maintainer note) |
| 2.4 | ZeroDimensionalIdeals Layer 2 (*Needs:*), §2.5 (route, as an added section) | Layer 2 on main (lines 199–321); §2.5 is the planned unit | yes, the planned unit's statement on free modules | delivery at the package stage |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (route, as an added section) | as for 2.3 | yes, the first statement and the algebra form | delivery at the package stage |
| Layer 2 Dependencies | DeformationAndDerivedPatchingAlgebra §7.11, ZeroDimensionalIdeals §2.5 | the planned units | yes | now marked as added sections |

`roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that resolves nowhere.

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 84 roadmaps, 332 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against 88af0cff5a99 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Plan.** `plan.json` is unchanged. The worker's `validate_plan` returns `[]`.

**Not run.**
- *Lean.* This is a design with no `Suggested.lean`, so nothing was elaborated and no `#check @name` comparison was made.
- *Sources.* Nothing was fetched and no `needs-references.toml` was written. No new source is cited.

**Ownership against open pull requests.** Checked for the two planned units, as above. Nothing else changed.

## For the maintainer

- **F01** is answered under the staging decision in `reports/MAINTAINER-NOTES.md`. At the package stage, the two `gaps` entries become:
  - `additions/length-test-for-freeness.md` (DeformationAndDerivedPatchingAlgebra §7.11);
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md` (ZeroDimensionalIdeals §2.5, with its theorem for that roadmap's `Suggested.lean`);
  - `additions.json`.

  Both ids are still the next free ones at `88af0cf`.
- **A possible route input for the package.** Tau Ceti `CategoryTheory.isIso_of_epi_of_length_eq` (`TauCeti/CategoryTheory/Abelian/Length.lean:111`) gives the step K = 0 of the length test in abelian-category form. The unit's route already gets that step from Mathlib's additivity. This round did not change the unit.
- **The scope question** on the finite-field extraction headline of §§5.3 and 6.4 is unchanged and is still for the maintainers.
- **Consequences for other roadmaps.** None. No section id, heading or Lean name changed, and no supplier file was touched.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (corners; A_(m,B) local for m, B ≥ 1) | 2.1 | same. Only the route's citation of the added ZeroDimensionalIdeals section is reworded, and it repeats the filed "for m, B ≥ 1" |
| §2 (free corners, staircases and tails, and the two additions) | 2.2–2.5 and the two supplier contracts | same. The routes of 2.3–2.5 and the Layer 2 Dependencies now mark §7.11 and §2.5 as sections this roadmap adds; the statements are unchanged |

## Beyond the filed text

Nothing added this round.

## Doubts about the filed text

None.
