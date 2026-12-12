# Review of AdelicAlgebraicGroups (pull request #4856 at fe8df41)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines the folder changed since `4276caa`, and a reading of the title and description against this head. The one change adds §1.7 to the *Needs* line of §4.15, which is the repair the previous review asked for; it is correct and creates no cycle. The title and the description's sentences on this roadmap agree with the head, except one sentence on other pull requests that edit this README, which is out of date. Accepted, with one small correction and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description says six other pull requests conflict with this one in the downstream-consumer table of this README; one of them is merged and the other five no longer conflict there.

The sentence is "AdelicAlgebraicGroups is also edited by #4172, #4186, #4189, #4349, #4355 and #4396, which write the supplied-target cells of its downstream-consumer table as `§x.y` in place of `AA.x.y` … each of those heads conflicts with this one there and nowhere else in that README" (it stands late in the description, among the notes on other pull requests). A reader planning the merge order is told of five conflicts that do not exist. #4172 is merged: its change is on `main` and, through the merge of `main`, in this branch, whose table already writes `§4.2`, `§1.2`, `§3.4` in the older rows. A trial merge of this head with the present heads of #4186 (`2b84e4b`), #4189 (`165ab2e`), #4349 (`3cf90df`), #4355 (`216b1ae`) and #4396 (`9a9ee1c`) gives no conflict in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`.

Text that would be right: "The supplied-target cells of the downstream-consumer table of AdelicAlgebraicGroups are written `§x.y` since #4172, on `main`; this pull request adds three rows there (two for AutomorphicSpectralTheoryPartII and one for BorelRegulators). No other open pull request but #3027 conflicts with this one in that README." The sentence before it, on #3027, is true at this head: the trial merge with `7978d12` has one conflict in this README, at the end of Layer 2, where #3027 adds its §2.6 and this pull request §2.8.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## N02 — The three rows this pull request adds to the downstream-consumer table write their targets as `AA.4.15`, `AA.3.9` and `AA.2.8`, where every other row of the table at this head writes `§x.y`; write `§4.15`, `§3.9` and `§2.8`.

## Previous findings

The previous report had no findings; its small correction and its format note at this head:

- C01 — repaired: the *Needs* line of 4.15 (line 5243) reads "AA.1.2; AA.1.7; AA.2.1; AA.3.1; AA.3.4; Mathlib `PontryaginDual`"; §1.7 (line 1248) needs only §1.2 and §1.4, so no cycle.
- N01 — not repaired: `PontryaginDual` appears in the README only on the *Needs* line of 4.15; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.7, cited by the changed *Needs* line: `G(F_∞) = (Res_{F/ℚ} G)(ℝ)` is a Lie group with finitely many components, applied to `G = Z_M` | `Z_M = G_m²`, `F = ℚ(√2)`; `Z_M = μ₂`, `F = ℚ(√2)`; `Z_M = Res_{E/ℚ} G_m`, `E` imaginary quadratic, `F = ℚ` | `(ℝ^×)⁴`, dimension 4, 16 components; `{±1}²`, dimension 0, 4 components; `ℂ^×`, dimension 2, 1 component | holds; §1.2 alone states it only for a group over `ℝ` |
| 4.15 (i): the identity component of `C_J` has Lie algebra `c_M^1`, with `c_M` the Lie algebra of `Z_M(F_∞)` taken from §1.7 | `G = GL₂`, `M` diagonal, `F = ℚ(√2)`; `G = M = Res_{E/ℚ} G_m`; `G = M = SL₂` | `dim c_M = 4`, `dim a_M = 2`, `dim c_M^1 = 2`, and the identity torus of `C_J` has dimension 2 (unit rank 1 in each factor); `dim c_M = 2`, `dim c_M^1 = 1`, the circle of the third Check; `c_M = 0` | both sides agree; the citation of §1.7 supplies `c_M` in each case |
| Order of sections after the change | §1.2, §1.4, §1.7, §4.15 | §1.7 *Needs:* §1.2, §1.4; neither cites Layer 4 | no cycle, no forward reference |

The rows of the previous review for the statements this change does not touch stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.15 (*Needs* line) | no other roadmap: §§1.2, 1.7, 2.1, 3.1, 3.4 of this roadmap and Mathlib `PontryaginDual` | §1.7 at line 1248; `PontryaginDual` in `Mathlib/Topology/Algebra/PontryaginDual.lean` at the pin | yes: §1.7 gives the Lie group `G(F_∞)` for `G` over a number field, here `G = Z_M` | the only changed line |

- Source locators checked against the text: 0; the changed line carries none, and no target of the seeded sample falls in it.
- Library declarations opened at the pin, 1: `PontryaginDual` (`Mathlib/Topology/Algebra/PontryaginDual.lean`).
- The roadmap as a record: against the merge base `c62fffa` the folder differs by 258 insertions and 1 deletion in the README; 3 headings added (§2.8, §3.9, §4.15), none removed or renumbered; `Suggested.lean` is `main`'s.
- Title and description against this head: the title's 111 is the description's 95 citations plus 16 statements of the consumer; 114 gap labels leave the READMEs between the merge base and the head, the 111 and the three the description counts apart (one not needed, two met by derivation). 51 READMEs and seven Lean files change, as stated. On this roadmap: §3.1 gains the Cartan-involution condition at archimedean places, with the `n(x) O(2) n(−x)` Check and the admissibility of `K ∩ M_R(𝔸)`, as described; §3.9 carries the four named targets; the table of new units lists §2.8, §3.9, §4.15; SelmerIwasawaCohomologyPartII at this head has no supplier contract for AdelicAlgebraicGroups; AutomorphicSpectralTheoryPartII cites §3.9 in the *Needs* lines of its §§2.1–2.4. The sentence on #3027 holds (one conflict, at the end of Layer 2). One stale sentence: C01.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error. No file outside the roadmap folders is changed.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared.

Source independence: 0 passages compared (changed passages only: the one changed line is a *Needs* line with no prose and no locator); largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- The printed page numbers of [Milne], Lemma 5.13 (p. 57) and [Witte Morris], Theorem A4.6 (p. 435) were not read from a running head; the statements are at those numbers, and both locators are untouched by the change.

## Source issues

- none

## For the human reviewers

- none
