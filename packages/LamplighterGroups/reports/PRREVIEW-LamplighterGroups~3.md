# Review of LamplighterGroups (pull request #6807 at 64d44c9)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The matrix model is now stated in `Suggested.lean`, the subgroup axioms of the restricted wreath product and the group axioms of `Lamplighter` are proved, and the file elaborates with `sorry` only in its ten theorems; the locators added for the word length formula and the dead-end theorem were read in the cited arXiv text and support the statements. There are one small correction and one format note, neither blocking. For a human: the book that carries most of the locators still could not be read legally.

## C01 — The failure of finite presentability is still cited to a paper without a locator

§2.2 (README line 128) cites "clayMargalit17, §15.1; baumslag61" for both statements. The second, `¬ Group.IsFinitelyPresented Lamplighter`, is the case `ℤ/2 ≀ ℤ` of Theorem 1 of baumslag61 (p. 23): a wreath product of finitely presented `A` by finitely presented `B` is finitely presented iff `A` is trivial or `B` is finite. An implementer who opens the paper has no pointer to where the statement is. Writing "baumslag61, Theorem 1" at the claim closes this; the two locators into clearyTaback05 that the same remark asked for are in place.

## N01 — `P.deadEndDepth g` in §3.2 does not resolve against the file

The file declares `Group.Generators.deadEndDepth` inside `namespace TauCetiRoadmap.LamplighterGroups`, so the dot notation of the README (lines 203–204, 210) is not available: `P.deadEndDepth g` on a copy fails with "the environment does not contain `Group.Generators.deadEndDepth`", and the file itself writes `Group.Generators.deadEndDepth P …`. Either write it that way in §3.2 or say that the dot form is the intended one once the declaration is in the root namespace. The other two names of this remark (`RegularWreathProduct.restricted`, `Lamplighter.rightReach` / `leftReach`) now agree.

## Previous findings

- R01 — repaired: `theorem exists_injective_hom_GL : ∃ φ : Lamplighter →* GL (Fin 2) (LaurentPolynomial (ZMod 2)), Function.Injective φ ∧ …` with `t ↦ !![T 1, 0; 0, 1]`, `a ↦ !![1, 1; 0, 1]`; the docstring lists §2.3.
- R02 — repaired: `mul_mem'`, `one_mem'`, `inv_mem'` of `RegularWreathProduct.restricted` and `mul_assoc`, `one_mul`, `mul_one`, `inv_mul_cancel` of `Lamplighter` are proved in place; no `sorry` remains outside the ten theorems.
- C01 (previous) — repaired: "Its main source is Office Hour 15 of …".
- C02 (previous) — partly repaired: clearyTaback05 Proposition 3.2 with Definition 3.1 at §3.1, Theorem 4.3 at §3.2 and the Summary, the depth convention stated; baumslag61 still has no theorem number (C01 above).
- C03 (previous) — repaired: `a_sq` is proved by `rfl` and its docstring calls it a check on the multiplication.
- C04 (previous) — repaired: the docstring names what is not stated and why, and says amenability is left as the corollary of `isSolvable` and AmenableGroups §9.5.
- C05 (previous) — repaired: §3.2, the Layer 3 dependencies and the supplier contracts cite CoarseGeometryOfGroupsDictionary §1.4; QuasiIsometries is no longer a supplier.
- N01 (previous) — partly repaired (N01 above). N02 — repaired: the three docstrings are there. N03 — repaired: ThompsonGroupF is listed as a consumer.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| `exists_injective_hom_GL` (§2.3) | product of two images; `φ(a)²`; `φ(t a t⁻¹)`; injectivity | `!![T^(m+n), T^m Q + P; 0, 1]` = law `S ∆ (T + m)`; `!![1, 2; 0, 1] = 1` in characteristic 2; `!![1, T; 0, 1]` = image of `({1}, 0)`; entries recover `m` and `S` | holds; same as README §2.3 |
| `RegularWreathProduct.restricted`, closure | `x * y`; `x⁻¹`; `1` | support ⊆ `supp x.left ∪ x.right · supp y.left`; ⊆ `x.right⁻¹ · supp x.left`; empty | proved in the file |
| `Group Lamplighter` | associativity; `1 * g`; `g⁻¹ * g`; `a * a` | both sides `S ∆ (T+m) ∆ (U+m+n)`; `∅ ∆ (S+0) = S`; `(S−m) ∆ (S−m) = ∅`; `({0} ∆ {0}, 0) = (∅, 0)` | proved in the file; `a_sq` by `rfl` |
| §3.1 formula against clearyTaback05 Def. 3.1, Prop. 3.2 | match of the two terms of the minimum, `r = i_k`, `l = j_l` | source: `2 j_l + i_k + |m − i_k|` and `2 i_k + j_l + |m + j_l|`; README: `2 l + r + |m − r|` and `2 r + l + |m + l|` | same formula |
| §3.2 against clearyTaback05 Thm 4.3 | length of `dₘ` in `L₂`; depth convention | source `4m + (2m+1) = 6m+1`; source shows depth ≥ `m` in the sense of Def. 4.2, i.e. nearest longer element at distance ≥ `m+1`, i.e. `m < deadEndDepth` | holds |
| §3.2 depth convention sentence | `ℤ` with `(2,3)` at `1` | nearest longer element `7` at distance `2`: README depth `2`; paths of length `1` stay in the ball: Def. 4.2 depth `1` | "one less" is right |
| `Group.Generators.deadEndDepth` | no longer element (finite group, greatest length) | index type empty, infimum `⊤` (closed by `simp` on a copy) | as §3.2 says |
| §3.2 finite depth, via CoarseGeometryOfGroupsDictionary §1.4 | infinite `G`, finite `P` | ball of radius `|g|` finite, so some `g * h` is longer: index type nonempty, depth `< ⊤` | supplier states what is used |

The rows of the previous review for the statements this change does not touch stand as in the previous review, of `0c903bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes, on main | yes: "For finite `P`, closed balls are finite" | earlier in the merge order |

- Source locators checked against the text: 4, all in clearyTaback05 as arXiv math/0309344v1 (Definition 3.1 and Proposition 3.2, printed p. 5; Definition 4.2 and Theorem 4.3, pp. 9–10; the introduction's description of depth, p. 2).
- Library declarations opened at the pin: `Group.isSolvable_of_ker_le_range` (`Mathlib/GroupTheory/Solvable.lean`), `Group.Generators.wordLength_le_iff` (`Mathlib/Geometry/Group/WordMetric.lean`).
- Cross-roadmap citations resolved: 1 changed (table above); ThompsonGroupF at its open head cites §1.1 and §4.2 of this roadmap, as the new consumer bullet says.
- Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates; "declaration uses sorry" on the ten theorems is the only warning. No `variable` block, so no binder can be lost.
- One-tactic probe: `exists_injective_hom_GL` needs the homomorphism constructed and its injectivity, decided by reading; `a_sq` is a marked check.
- The pull request's title and description agree with this head (suppliers named, the proved parts, the matrix model, the arXiv version read).

Overlap check: read ThompsonGroupF, RightAngledArtinGroups, GrowthOfGroups, DehnFunctions, AsymptoticDimension, QuasiIsometries, EndsOfGroups, CoarseGeometryOfGroupsDictionary; nothing shared (finite balls: owner CoarseGeometryOfGroupsDictionary §1.4, now cited directly).

Source independence: changed passages only: 3 passages compared with 1 source (clearyTaback05), none shared; largest share clayMargalit17, 7 of 12 locators; its text and table of contents could not be read; no layer was added, removed or reordered.

Research link: §3.1 and §3.2 are Proposition 3.2 and Theorem 4.3 of Cleary–Taback (2005), which shows that dead-end depth is unbounded in the lamplighter groups; §2.2 is the case `ℤ/2 ≀ ℤ` of Baumslag (1961), Theorem 1. Both from the texts read. The README names Parry (1992) for the growth series.

Scope: mainstream mathematics — geometric group theory. Baumslag, Math. Z. 75 (1961), venue read on the GDZ scan; Cleary–Taback, read as arXiv math/0309344v1 (Q. J. Math. 56 (2005) as the README gives it); Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17 (Office Hour 15): no legal copy; its section, theorem and exercise numbers remain unchecked as locators. The mathematics of each was checked independently.
- The formula of §3.1 for the family `(a * t, t)`: no source read states it; it stands as derived in the previous review.

Automatic checks set aside as false positives: two names in code font that the README cites as Mathlib declarations (the word length criterion and the solvability-by-extension lemma) were read as claims that this roadmap's Lean file declares them; both exist in the pinned Mathlib.

## Source issues

- **Misprint** in clearyTaback05 at Definition 4.2 (arXiv v1, p. 9): the source says the depth is the smallest `k` such that every path of length at most `k` from the word stays in the ball; it should be the largest such `k`, since `k = 1` has the property for every dead end; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries 7 of the README's 12 source locators and could not be read legally; wording and arrangement were compared only with clearyTaback05 and baumslag61.
- The pull request is one of ten from the same book by the same author; it now waits for three of them (GrowthOfGroups, HyperbolicGroups, AsymptoticDimension).
