# Review of ThompsonGroupF (pull request #6808 at 9b5f6cd)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the explicit two-relator presentation of `F`, which the summary and §3.2 give as a headline, is statable against the pinned Mathlib and is absent from `Suggested.lean`, where only its consequence `Group.IsFinitelyPresented ThompsonF` stands in for it. Every statement, Check and proof sketch of the README was recomputed and none was found false; the four supplier citations resolve and state what is used. There are two small corrections and two format notes, none blocking. No source could be read legally, so no locator was checked against its text; that, and the comparison with the book's table of contents, is left to the human reviewers.

## R01 (P2) — The presentation of `F` by `x₀`, `x₁` and the two commutator relators is statable at the pins and is not stated; `isFinitelyPresented` stands in for it

The acceptance test as written is passed by any finite presentation of `F` whatever, so it does not test the theorem the roadmap announces: the summary says "`F` is presented by `x₀`, `x₁` and the two relators `⁅x₀ x₁⁻¹, x₀⁻¹ x₁ x₀⁆`, `⁅x₀ x₁⁻¹, x₀⁻² x₁ x₀²⁆`", and §3.2 (line 199) states the isomorphism with `u ↦ x 0`, `v ↦ x 1`, from which finite presentability is only the "hence". `Suggested.lean` (line 256) states the "hence" alone, and its docstring does not list the presentation among what is not stated.

The statement needs no carrier beyond those the file already has. The device of `exists_closure_eq_top` (quantify over the elements of `ThompsonF` with the values `x0Fun`, `x1Fun` on `[0, 1]`) is enough; the following elaborates on a copy of the file, with `sorry` the only warning:

```lean
open scoped commutatorElement in
theorem exists_presentedGroup_mulEquiv :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∃ e : PresentedGroup ({⁅(.of 0 * (.of 1)⁻¹ : FreeGroup (Fin 2)), (.of 0)⁻¹ * .of 1 * .of 0⁆,
          ⁅(.of 0 * (.of 1)⁻¹ : FreeGroup (Fin 2)), (.of 0)⁻¹ ^ 2 * .of 1 * .of 0 ^ 2⁆} :
          Set (FreeGroup (Fin 2))) ≃* ThompsonF,
        e (PresentedGroup.of 0) = x₀ ∧ e (PresentedGroup.of 1) = x₁ := by
  sorry
```

The smallest change is to add this statement (the bracket on group elements is a scoped instance, hence the `open scoped`); `isFinitelyPresented` may stay beside it as its corollary. The same device states the relations of the first headline, `x (n + 1) = (x 0)⁻¹ ^ n * x 1 * x 0 ^ n` and `(x k)⁻¹ * x n * x k = x (n + 1)` for `k < n`, by quantifying over `x : ℕ → ThompsonF` with the two prescribed values; that form elaborated as well, and would be worth adding with it. The normal form of §3.1 can be written the same way with exponent families `Fin (n + 1) → ℕ`; if that encoding is judged too long for the file, the docstring should say so rather than leave the reason unstated.

## C01 — The file given for the group structure on `α ≃o α` does not exist at the pin

The *Needs:* line of §1.1 (line 69) and the Mathlib contracts (line 344) send the reader to `Mathlib/Order/RelIso/Group.lean`. The pinned Mathlib has no such file: the instance `Group (r ≃r r)`, with `RelIso.mul_apply` that `Suggested.lean` uses, is in `Mathlib/Algebra/Order/Group/End.lean`. Replace the path in both places.

## C02 — The module docstring lists what is not stated without saying what each statement lacks, and passes over three headlines

The docstring of `Suggested.lean` (lines 16–19) says that tree pairs, the normal form, the shift and the large-scale consequences are not stated, and gives no reason; it mentions neither the wreath product of §4.3, nor the relations of §1.2, nor the explicit presentation (R01). A reader cannot tell a statement that waits for a carrier from one that was left out. What the pins show: exponential growth, `Group.asdim` and hyperbolic groups are notions of GrowthOfGroups, AsymptoticDimension and HyperbolicGroups and exist in neither pinned library; the restricted wreath product is LamplighterGroups §1.1 (Mathlib has only the unrestricted `RegularWreathProduct`); tree pairs and the shift need the constructions `ofTreePair` and `shift`, which are targets of this roadmap with proof obligations of their own. One clause for each would do.

## N01 — Code-font names of this roadmap that are declared nowhere, and declared names the README never uses

`ThompsonF.x`, `ThompsonF.ofTreePair`, `ThompsonF.shift`, `T.dyadicIntervals`, `ψ₀`, `ψ₁` are in code font and are not declarations; the Conventions say such names are proposals, which a reader who lands in §2.2 does not see. Conversely `IsDyadic`, `x0Fun`, `x1Fun` and the eight theorem names of `Suggested.lean` appear nowhere in the README, so a prose statement cannot be matched to its formal one by name. Writing the proposals in prose and naming the declared statements where they are stated would settle both.

## N02 — Two references are cited nowhere

`belk04` and `burillo` are in the reference list and no statement cites them; `burillo` has neither year nor venue. Either cite them where they are used, with locators, or drop them from the list.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Definition | identity; `t²`; breakpoint `1/3`; slopes `3`, `1/3` at `1/4` | identity: `n = 1`, slope `2^0`; `3·1/4 + (1/3)·3/4 = 1`, so a homeomorphism, slope not a power of 2 | Checks true; Lean carrier equals the Conventions | none |
| 1.2 Generators and relations | `x₀⁻¹x₁x₀`, `x₀x₁x₀⁻¹`, `k = n = 1`, `x₀x₁⁻¹` on `[3/4,1]` | fixed set `x₀⁻¹[0,1/2] = [0,3/4]` vs `x₀[0,1/2] = [0,1/4]`; `x₁⁻¹t = (t+1)/2`, `x₀` gives `t` | relations hold for `(f*g)x = f(g x)`; all three Checks true | none |
| 1.2 Check on `x₁`; `x1Fun` | `t = 3/4, 7/8`; pieces of `(1 + x0Fun(2t−1))/2` | `t/2+1/4`, `t−1/8`, `2t−1`; `x1Fun(3/4) = 5/8`, `x1Fun(7/8) = 3/4` (also by `norm_num`) | README and Lean agree | none |
| 2.1 Dyadic subdivisions | two 3-leaf trees; `[0,1/4],[1/4,3/4],[3/4,1]` | intervals as stated; `[1/4,3/4]` has length `1/2` and `1/4 ≠ a/2` | Checks true; uniqueness by halving at the root | none |
| 2.2 Tree pairs | `x₀` as a pair; `(T,T)`; slope formula on first leaf of `x₀` | `[0,1/2]→[0,1/4]`, `[1/2,3/4]→[1/4,1/2]`, `[3/4,1]→[1/2,1]`; `d=1, e=2`, slope `2^(−1)` | true; composition order `R→S` then `S→T` matches the product | none |
| 2.3 Generation | `(nil△nil)△nil`; `nil△((nil△nil)△nil)`; `(nil△(nil△nil))△nil` | exponents `1,0,0`; `0,1,0,0` with images `[1/2,5/8],[5/8,3/4],[3/4,1]` = `x₁`; `1,1,0,0` = `x₀∘x₁` computed as tree pair | order of the product is right for this convention | none |
| 3.1 Presentation and normal form | `x₁x₀`, `x₀x₂x₀⁻¹`, `x₀x₁x₀⁻¹` | `x₁x₀ = x₀x₂`; first word: `a₀b₀ ≠ 0`, `a₁ = b₁ = 0`, equals `x₁`; second: `b₁ = 1`, normal | Checks true; sketch's reduction `xᵢ x_{n+1} xᵢ⁻¹ = xₙ` correct | none |
| 3.2 Finite presentation | the two relators in `F`; in the presented group | `⁅x₀x₁⁻¹, x₂⁆`, `⁅x₀x₁⁻¹, x₃⁆` with supports in `[0,3/4]` and `[3/4,1]`; `v⁻¹y₂v = u⁻¹y₂u = y₃` | true; Lean states only the corollary | R01 |
| 4.1 Abelianization | `x₀`, `xₙ`, `x₀x₁⁻¹`, `⁅x₀⁻¹,x₁⁆` | `(−1,1)`, `(0,1)` span `ℤ²`; `(−1,0)`; `x₂x₁⁻¹`: on `[7/8,1]`, `2((t+1)/2)−1 = t` | true | none |
| 4.2 Shift | `x₀`; `g` with `x₀⁻¹gx₀ = shift g` | `x₀⁻¹x₀x₀ = x₀ ≠ x₁`; equation forces `g = 1` on `[0,1/4]`, then on `[0,3/8]`, `[0,7/16]`, … so on `[0,1/2]` | "only on the range" is true | none |
| 4.3 Torsion, abelian, wreath | `n = 0`, `n = −1` conjugates; `IsMulTorsionFree` at the pin | `x₀[1/4,1/2] = [1/8,1/4]`, `x₀⁻¹[1/4,1/2] = [1/2,3/4]`; pinned class asks `aⁿ = bⁿ ⇒ a = b` for commuting `a, b` only | Lean statement equals "no element of finite order" for a group | none |
| 4.4 Normal subgroups, free subgroups | `N = ⊥`; sketch step `⁅w, hwh⁻¹⁆ = 1` in a free group | `⊥` excluded by `hN`; commuting conjugates in a free group share a root, so `hwh⁻¹ = w`, against disjoint supports on `J` | sketch sound | none |
| 4.5 Large scale | lamplighter group against the four properties | exponential growth, solvable; not finitely presented, has torsion | Check true; suppliers state each implication used | none |
| `exists_closure_eq_top` | uniqueness of the two elements | identity outside `[0,1]` plus prescribed values determine `x₀`, `x₁` | not vacuous | none |
| `exists_injective_hom_pi_int`, `commutator_le_of_normal`, `not_injective_freeGroup_hom`, `isSimpleGroup_commutator`, `nonempty_abelianization_mulEquiv` | `n = 0`; one-tactic probes (`simp`, `infer_instance`) | `n = 0`: trivial group embeds; every probe failed | none is padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | LamplighterGroups §1.1 | yes, at the head of its open pull request | yes: `RegularWreathProduct.restricted D Q` and its base group | new roadmap, named in the description |
| 4.5 | LamplighterGroups §4.2 | yes | yes: the restricted wreath product of `ℤ` by `ℤ` has exponential growth | |
| 4.5 | GrowthOfGroups §1.3 | yes | yes: `Group.HasExponentialGrowth`; it passes from finitely generated subgroups | |
| 4.5 | AsymptoticDimension §4.2 | yes | yes: injective `Multiplicative (Fin n → ℤ) →* G` for every `n` gives `Group.asdim G = ⊤` | |
| 4.5 | HyperbolicGroups §6.2 | yes | yes: a hyperbolic group has no subgroup isomorphic to `Multiplicative (ℤ × ℤ)` | |

- Source locators checked against the text: 0 of 22 (no source readable legally; see below).
- Library declarations opened at the pin: `BinaryTree`, `BinaryTree.numLeaves`, the notation `△` (`Mathlib/Data/Tree/Basic.lean`); `Group.IsFinitelyPresented` (`Mathlib/GroupTheory/FinitelyPresentedGroup.lean`); `IsMulTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`) with `isMulTorsionFree_iff_not_isOfFinOrder` (`Mathlib/GroupTheory/OrderOfElement.lean`); `Group.Abelianization` (`Mathlib/GroupTheory/Abelianization/Defs.lean`); `Group (r ≃r r)` (`Mathlib/Algebra/Order/Group/End.lean`); `Group (X ≃ₜ X)` (`Mathlib/Topology/Homeomorph/Defs.lean`); `RegularWreathProduct`; `commutatorElement`.
- Cross-roadmap citations resolved: 5 of 5, at the heads of the four open pull requests that add the suppliers. No roadmap on main and no other open pull request states Thompson's group; LamplighterGroups, GrowthOfGroups, AsymptoticDimension, HyperbolicGroups and DehnFunctions name this roadmap as a consumer only.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: no error, 8 `sorry` warnings and nothing else; no `set_option`, no sorried data; the file has no section variables, so no declaration can have lost a binder.
- Padding probe: 7 sorried theorems tried with one tactic each, none closed. Scratch statements of the explicit presentation and of the relations elaborated (R01).
- Downstream use: "`F` is presented by `x₀`, `x₁` and two relators", 4 clauses: `F` → `ThompsonF` (§1.1, declared); `x₀`, `x₁` → Conventions, `x0Fun`, `x1Fun`; the relators → §3.2, Mathlib `PresentedGroup`; the isomorphism → §3.2, absent from the Lean file (R01).
- Downstream use: "`F` is finitely presented, torsion-free and has no free subgroup of rank two" (the test case named for AmenableGroups), 3 clauses: finitely presented → §3.2, `isFinitelyPresented`; torsion-free → §4.3, `isTorsionFree`; no free subgroup → §4.4, `not_injective_freeGroup_hom`.

Overlap check: read LamplighterGroups, RightAngledArtinGroups, AsymptoticDimension, DehnFunctions, GrowthOfGroups, EndsOfGroups, HyperbolicGroups; restricted wreath products are owned by LamplighterGroups, growth by GrowthOfGroups, asymptotic dimension by AsymptoticDimension, hyperbolicity by HyperbolicGroups, each cited here; nothing owned twice.

Source independence: 0 passages compared with 0 sources, since none of clayMargalit17, cannonFloydParry96, brinSquier85 could be read legally; largest share clayMargalit17, 12 of 22 locators; contents not compared with clayMargalit17 (its section list was not readable). By the README's own locators Layers 2, 3 and 4 draw on its §§16.2, 16.3 and 16.4 in that order; the order is forced by the *Needs:* lines (2.2 on 1.1, 3.1 on 2.2 and 2.3, 4.1 on 3.2, 4.4 on 3.1), and Layer 4 also takes §16.1, cannonFloydParry96 §4 and four supplier roadmaps.

Research link: Thompson's group `F` is the standard test case for amenability of finitely presented groups without free subgroups (README, Downstream consumers); its presentations, normal form and simple commutator subgroup are those of Cannon, Floyd and Parry (1996) and the absence of free subgroups is Brin and Squier (1985), as the README cites them.

Scope: mainstream mathematics — geometric group theory. Headlines are carried by Cannon–Floyd–Parry, Enseign. Math. 42 (1996) (the journal archive's record of volume 42, 1996, resolved; text behind a login), Brin–Squier, Invent. Math. 79 (1985) (Springer DOI), and Clay–Margalit (eds.), Princeton University Press, 2017 (publisher's page read). No cited author matches the pull request's author; the lowest rung is Mathlib's order automorphisms.

## Not verifiable

- clayMargalit17, every locator (Theorem 16.1; §§16.1–16.4; Exercises 1, 3, 5–11, 17, 19–26, 31–36): the book is not open; the sources service found no legal copy.
- cannonFloydParry96, Theorems 2.5, 3.4, 4.1, 4.3, 4.5, Corollaries 2.6, 4.9, Corollary-Definition 2.7: the journal archive asked for a login; three guesses at an author's page returned nothing.
- brinSquier85, Theorem 3.1: paywalled; the description says the authors' paper was not consulted either.
- Which of the four statements of §4.3 the locator "§16.1, Exercises 5 and 6" covers (the wreath product and the trivial centre in particular): not checkable without the book.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 12 of 22 locators and could not be read, so neither the wording nor the arrangement (Layers 2–4 against its §§16.2–16.4) was compared with it.
- Not tested: no locator of cannonFloydParry96 or brinSquier85 was checked against the text; a holder of the papers can confirm the nine theorem numbers in minutes.
