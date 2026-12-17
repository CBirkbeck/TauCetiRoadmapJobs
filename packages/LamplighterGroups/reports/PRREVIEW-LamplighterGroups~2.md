# Review of LamplighterGroups (pull request #6807 at 0c903bd)
**Verdict:** needs changes

**Summary.** Needs changes, on two points of `Suggested.lean`; no mathematical error was found: every formula, Check and worked value of the README was recomputed and holds, and the word length formula, the dead-end theorem and the failure of finite presentability were read in the primary sources. The findings are that the matrix model, a headline theorem that is statable at the pins, is not stated, and that the subgroup `restricted` and the group structure of `Lamplighter` are declared with their proof fields left as `sorry`. There are five small corrections and three format notes, none blocking. For a human: the book that carries most of the locators could not be read legally, so its theorem and exercise numbers and its table of contents are unchecked.

## R01 (P2) — The matrix model of the Summary and §2.3 is statable at the pins and is not in `Suggested.lean`

The Summary lists among the headline theorems that `L₂` "is isomorphic to a group of `2 × 2` matrices over the Laurent polynomials with coefficients in `ℤ/2`", and §2.3 states it; the Lean file stops Layer 2 at `not_isFinitelyPresented`, and its docstring does not name §2.3 among what is stated or among what cannot be. An implementer who takes the file as the acceptance test would finish the roadmap without the faithful matrix representation.

Every carrier exists at the pinned Mathlib (`Matrix.GeneralLinearGroup`, `LaurentPolynomial`, `LaurentPolynomial.T`). This statement, appended to a copy of the file inside `namespace Lamplighter`, elaborates with `sorry` as its only warning:

```lean
open LaurentPolynomial in
theorem exists_injective_hom_GL :
    ∃ φ : Lamplighter →* GL (Fin 2) (LaurentPolynomial (ZMod 2)), Function.Injective φ ∧
      (φ t : Matrix (Fin 2) (Fin 2) (LaurentPolynomial (ZMod 2))) = !![T 1, 0; 0, 1] ∧
      (φ a : Matrix (Fin 2) (Fin 2) (LaurentPolynomial (ZMod 2))) = !![1, 1; 0, 1] := by
  sorry
```

Add it (under any name), with §2.3 in the docstring's list.

## R02 (P2) — `restricted` and the `Group Lamplighter` instance have `sorry` in their bodies

In `Suggested.lean`, lines 25–29 and 52–59, the three closure proofs of the subgroup and the four group axioms are `sorry`. The carrier and the operations are real, but every one of the ten theorems of the file is then a statement about a subgroup and a group whose existence is assumed, not constructed: a wrong multiplication or inverse would elaborate just as well.

All seven obligations are true (the axioms were checked by hand, for instance `((S, m)(T, n))(U, k)` and `(S, m)((T, n)(U, k))` both have lamps `S ∆ (T + m) ∆ (U + m + n)`), and all seven were proved in a copy of the file at the pins, so the repair is to prove them in place. For the group, three facts about `shift` suffice:

```lean
theorem shift_symmDiff (S T : Finset ℤ) (m : ℤ) :
    shift (symmDiff S T) m = symmDiff (shift S m) (shift T m) := by
  simp [shift, symmDiff_def, Finset.map_union, Finset.map_sdiff]
theorem shift_shift (S : Finset ℤ) (m n : ℤ) : shift (shift S m) n = shift S (m + n) := by
  ext x; simp [shift, add_assoc]
theorem shift_zero (S : Finset ℤ) : shift S 0 = S := by ext x; simp [shift]
```

Then `mul_assoc` is `ext1`, a `change` to the two sides, `rw [shift_symmDiff, shift_shift, symmDiff_assoc, add_comm h.pos]` and `add_assoc`; `one_mul` uses `shift_zero`; `mul_one` closes by `simp [shift]` and `inv_mul_cancel` by `simp` after the `change`. For the subgroup, `one_mem'` is `by simp`; `mul_mem'` follows from the inclusion of `mulSupport (a * b).left` in `mulSupport a.left ∪ (a.right * ·) '' mulSupport b.left` (with `RegularWreathProduct.mul_def`), and `inv_mem'` from its inclusion in `(a.right⁻¹ * ·) '' mulSupport a.left` (with `RegularWreathProduct.inv_left`).

## C01 — The Summary says the roadmap follows a source

"It follows Office Hour 15 of *Office Hours with a Geometric Group Theorist*" (README line 9). A roadmap's organisation is its own, and this one's is: Layers 1 and 4 are not from that chapter, and the order of Layers 2 and 3 is forced by the `*Needs:*` lines of §§3.1 and 3.2. The sentence says otherwise. "Its main source is Office Hour 15 of …" would be accurate.

## C02 — The word length formula, the dead-end theorem and the failure of finite presentability are cited to exercises and to a paper without a locator

§3.1 cites "Exercises 5 and 6" of the book for the word length formulas: an exercise states a result and proves nothing, so an implementer has no proof to follow. The references list the primary source, clearyTaback05, which no section cites. I read it (arXiv math/0309344v1): its Proposition 3.2, with Definition 3.1, is the formula of §3.1 for `(a, t)` exactly, and its Theorem 4.3 is the dead-end theorem of §3.2 with the same elements `dₘ`. I also read baumslag61: Theorem 1, p. 23, is that the wreath product of finitely presented `A` by finitely presented `B` is finitely presented iff `A = 1` or `B` is finite. Add these three locators at the claims (the formula for `(a * t, t)` is not in clearyTaback05).

One convention to state with the citation: the depth of §3.2 is the distance to the nearest longer element, which is the convention of the introduction of clearyTaback05; its Definition 4.2 counts one less.

## C03 — `a_sq` closes by `rfl`

`theorem a_sq : a ^ 2 = 1` (line 67) is closed by `rfl` in a copy of the file, so as a target it asks an implementer for nothing. If it is kept as a sanity check on the multiplication, mark it as one; the README already has it in §2.1.

## C04 — The module docstring does not say which headline theorems are not stated, and one of them is statable

The docstring lists what is stated and is silent on the rest of the Summary. Exponential growth, non-hyperbolicity and `asdim = ⊤` have no carrier in the pinned Mathlib or Tau Ceti (growth functions, hyperbolic groups and asymptotic dimension are defined only in GrowthOfGroups, HyperbolicGroups and AsymptoticDimension): say so. Amenability does have one: with `import TauCeti.GroupTheory.Amenable.Basic`,

```lean
theorem amenable [TopologicalSpace Lamplighter] [IsTopologicalGroup Lamplighter] :
    TauCeti.Amenable Lamplighter := by sorry
```

elaborates. Either state it, or say in the docstring that it is left as the corollary of `isSolvable` and AmenableGroups §9.5. The docstring also says "against the pinned Mathlib" where the README's proof of §2.2 uses Tau Ceti as well.

## C05 — Finite balls are stated by a roadmap on main

§3.2 and the supplier contracts cite QuasiIsometries §3.1 for the finiteness of balls of a finite generating family. CoarseGeometryOfGroupsDictionary, which is on main, states it in its 1.4 ("For finite `P`, closed balls are finite") and says in its Scope and ownership that it owns the word metric of QuasiIsometries §§3.1–3.3. Citing CoarseGeometryOfGroupsDictionary 1.4 gives §3.2 a supplier that is already merged and removes one of the four open pull requests this one waits for.

## N01 — Three names differ between the README and the Lean file

The README writes `RegularWreathProduct.restricted`, `S.rightReach` / `S.leftReach` and `P.deadEndDepth` (`Group.Generators.deadEndDepth` in the scope section); the file declares `TauCetiRoadmap.LamplighterGroups.restricted`, `Lamplighter.rightReach` / `Lamplighter.leftReach` and `deadEndDepth P`. Use one form for each.

## N02 — `a_sq`, `closure_a_t` and the `Group` instance have no docstring

## N03 — ThompsonGroupF is a consumer and is not listed

ThompsonGroupF cites §1.1 and §4.2 of this roadmap in two of its `*Needs:*` lines; `## Downstream consumers` could name it.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Group law, inverse (Conventions, §2.1) | associativity on general triples; `(S,m)(S−m,−m)` | both sides `S ∆ (T+m) ∆ (U+m+n)`; product `(∅, 0)` | holds; proved in Lean copy |
| §1.1 restricted wreath product | `D = Q = ℤ/2`; `Q` infinite; `D` trivial | order `2²·2 = 8`; constant function has infinite support; whole group | holds |
| §1.1 against Mathlib | `(a*b).left x = a.left x * b.left (a.right⁻¹ x)` at the pin | indicator of `S ∆ (T + m)` | matches §2.1 isomorphism |
| §1.2 solvability | abelian `D`, `Q`; `D = A₅`; centre of `ℤ/2 ≀ ℤ` | base abelian, quotient abelian: length ≤ 2; `A₅` embeds; centre trivial | holds |
| §2.1 Checks | `t*a`, `a*t`, `⁅t,a⁆`, `({0,2},1)·({0},−1)` | `({1},1)`, `({0},1)`, `({0,1},0)`, `({0,1,2},0)` | all as stated |
| §2.1 abelianization, torsion | `(S,0)²`; `(S,m)`, `m ≠ 0` | `(S ∆ S, 0) = 1`; position `km ≠ 0` | holds |
| §2.2 universal property | `H = 1`; `ℤ²` with `x = (1,0)`; negative `n` | hom exists; `x² ≠ 1` so excluded; conjugate of the `n ≥ 1` relation | holds; Lean matches |
| §2.2 not finitely presented | `Gₙ` as HNN extension; `n = 0` | `e₀·t eₙ t⁻¹·e₀·t eₙ t⁻¹` has no pinch (`eₙ ∉ ⟨e₀..eₙ₋₁⟩`, `e₀ ∉ ⟨e₁..eₙ⟩`); `G₀ = ℤ/2 ∗ ℤ` | route sound; baumslag61 Thm 1 |
| §2.3 matrices | product of two images; `t a t⁻¹` | `[[T^(m+n), T^m Q + P],[0,1]]`; `[[1, T],[0,1]]` | matches group law |
| §3.1 formula for `(a,t)` | `t³`; `({1},0)`; `({1},5)`; `a t` | `3`; `1+2 = 3`; `1 + min(7,5) = 6`; `2` | holds; clearyTaback05 Prop. 3.2 |
| §3.1 formula for `(a t, t)` | `a`; `a t`; `t³`; lamp at `−1` | `r' = 1`: `2`; `1`; `3`; `l = 1` edge `[−1,0]` crossed | holds (derived: lamp `k` toggles on edge `[k,k+1]`) |
| §3.2 depth, general | `ℤ` with `(2,3)` at `1`; finite group | neighbours `3,−1,4,−2` have lengths `1,2,2,1`; `7 = 1+3+3` has length `3`: depth `2`; empty infimum `⊤` | holds |
| §3.2 `dₘ` | `m = 0`; general `m`; `dₘ t^(2m+1)` | `1`; `(2m+1) + 4m = 6m+1`; `(2m+1) + min(6m+1, 4m+1) = 6m+2` | holds |
| §3.2 `m < depth` | `|h| ≤ m`: lamps in `[−m,m]`, `|n| ≤ m` | `|S'| ≤ 2m+1`; travel `≤ 4m` in both sign cases of `n` | holds; clearyTaback05 Thm 4.3 |
| §4.1 growth | words `t a^ε₁ ⋯ t a^εₙ` | `2ⁿ` distinct elements (lamps in `{1..n}`, position `n`), length `≤ 2n`; rate `≥ √2` (true value `(1+√5)/2`) | holds |
| §4.1 not hyperbolic, amenable | via §2.2 and §1.2 | hyperbolic ⇒ finitely presented (HyperbolicGroups §5.3); solvable ⇒ amenable (AmenableGroups §9.5) | holds |
| §4.2 `ℤ ≀ ℤ` | torsion; subgroups `ℤⁿ` | torsion-free; `Fin n → ℤ` embeds in the base for every `n` | holds |
| `existsUnique_hom`, `wordLength_eq`, `lt_deadEndDepth` (Lean) | compared with README | `y ^ n * x * y⁻¹ ^ n`, `n : ℕ`, `1 ≤ n`; `natAbs` of `pos + l`, `pos − r`; `(m : ℕ∞) <` | same generality as README |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | QuasiIsometries §3.1 | yes, at its open head | yes: balls of a finite family are finite | also on main, see C05 |
| §4.1 | GrowthOfGroups §1.1 | yes, at its open head | yes: `P.growth n` counts the ball | |
| §4.1 | GrowthOfGroups §1.3 | yes, at its open head | yes: `Group.HasExponentialGrowth`, `P.growthRate` | for finitely generated `G` |
| §4.1 | HyperbolicGroups §5.3 | yes, at its open head | yes: a hyperbolic group is finitely presented | |
| §4.1 | AmenableGroups §9.5 | yes, on main | yes: solvable groups are amenable, every group topology | |
| §4.1 (Check) | AmenableGroups §3.5 | yes, on main | yes: the free group on two generators | used by the Check only |
| §4.2 | GrowthOfGroups §1.3 | yes, at its open head | yes | |
| §4.2 | AsymptoticDimension §4.2 | yes, at its open head | yes: injective homs from `Multiplicative (Fin n → ℤ)` for all `n` give `asdim = ⊤` | |

- Source locators checked against the text: 3 (clearyTaback05 Definition 3.1 and Proposition 3.2, Theorem 4.3 with Definitions 4.1–4.2; baumslag61 Theorem 1, p. 23). The seven locators into clayMargalit17 were not checked.
- Library declarations opened at the pin: `RegularWreathProduct` (structure, `Mul`, `Inv`, `inl`, `rightHom`) in `Mathlib/GroupTheory/RegularWreathProduct.lean`; `Group.Generators` in `Mathlib/GroupTheory/Generators.lean`; `wordLength`, `wordLength_le_iff` in `Mathlib/Geometry/Group/WordMetric.lean`; `HNNExtension.of_injective`, `HNNExtension.ReducedWord.toList_eq_nil_of_mem_of_range`; `Group.isSolvable_of_ker_le_range`; `Group.IsFinitelyPresented.isFinitelyNormallyGenerated_ker` in `TauCeti/GroupTheory/FinitelyPresentedGroup.lean`; `TauCeti.Amenable`.
- Cross-roadmap citations resolved: 8 of 8 (table above).
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning. `#check`-level comparison of the 10 theorems with the README: no binder lost (no `variable` block is used).
- One-tactic probe: `a_sq` closes by `rfl`; `isSolvable` (`infer_instance`), `closure_a_t` (`simp`) do not close.
- Duplication by object: no lamplighter group, restricted wreath product or dead-end depth in the pinned Mathlib or Tau Ceti, on main, or at the open heads (FinitenessAndDualityOfGroups uses the lamplighter group in one Check and defines nothing).
- Downstream use: word length formula (§3.1), 4 clauses: group → §2.1 `Lamplighter`; family `(a, t)` → Mathlib `Group.Generators` with `P.val = ![a, t]`; word length → Mathlib `Group.Generators.wordLength`; reaches → `rightReach`, `leftReach`. Downstream use: not finitely presented (§2.2), 2 clauses: group → §2.1; predicate → Mathlib `Group.IsFinitelyPresented`. Downstream use: dead ends of every depth (§3.2), 3 clauses: depth → `deadEndDepth`; elements `dₘ` → `Finset.Icc`; family → as above.

Overlap check: read ThompsonGroupF, RightAngledArtinGroups, GrowthOfGroups, DehnFunctions, AsymptoticDimension, QuasiIsometries, EndsOfGroups, CoarseGeometryOfGroupsDictionary; nothing shared (ThompsonGroupF leaves restricted wreath products to this roadmap; finite balls: owner CoarseGeometryOfGroupsDictionary 1.4, cited here through QuasiIsometries §3.1, see C05).

Source independence: 6 passages compared with 2 sources (clearyTaback05, baumslag61), none shared; largest share clayMargalit17, 7 of 8 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it.

Research link: §3.1 and §3.2 are Proposition 3.2 and Theorem 4.3 of Cleary–Taback (2005), which shows that dead-end depth is unbounded in the lamplighter groups; §2.2 is the case `ℤ/2 ≀ ℤ` of Baumslag (1961), Theorem 1. Both from the texts read. The README names Parry (1992) for the growth series.

Scope: mainstream mathematics — geometric group theory. Baumslag, Math. Z. 75 (1961), venue read on the GDZ scan; Cleary–Taback, read as arXiv math/0309344v1 (Q. J. Math. 56 (2005) as the README gives it); Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17 (Office Hour 15): no legal copy found (publisher's book, no open version); §15.1, §15.4, Theorem 15.1 and Exercises 1, 2, 5, 6, 10–14 are unchecked as locators. The mathematics of each was checked independently (table above).
- The formula of §3.1 for the family `(a * t, t)`: no source read states it; it was derived and checked on four instances.
- parry92: not opened; it is cited only for a consumer's statement.

## Source issues

- **Misprint** in clearyTaback05 at Definition 4.2 (arXiv v1, p. 9): the source says the depth is the smallest `k` such that every path of length at most `k` from the word stays in the ball; it should be the largest such `k`, since `k = 1` has the property for every dead end; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries 7 of the README's 8 source locators and could not be read legally; wording and arrangement were compared only with clearyTaback05 and baumslag61.
- The pull request is one of ten from the same book by the same author; it waits for four of them (QuasiIsometries, GrowthOfGroups, HyperbolicGroups, AsymptoticDimension).
