# Review of LieHighestWeight (pull request #6892 at fcf1504)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** Accepted: the four changed lines introduce no mathematical defect, and no blocking finding remains from the previous review. The corrected library path resolves, and removing the Rees boundary note loses no prerequisite or target; both updates come from main. Five previous format notes remain, with no small corrections and nothing requiring a human decision beyond final approval.

## N01 — §6.3 still lacks a source locator for the tensor, unit and dual actions.

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 973–1019, the construction could cite Etingof, *Lie Groups and Lie Algebras*, §11.1, Definition 11.1, Example 11.3 and the formulas following Exercise 11.4, p. 59.

## N02 — §6.3 leaves the universe of module carriers implicit.

In the same README, line 978, “in one universe” could explicitly include module carriers. The native `LieModuleCat` has a separate carrier universe (`TauCeti/Algebra/Category/LieModuleCat/Basic.lean`, lines 65–73); choosing the field's universe makes the stated unit `k` available directly.

## N03 — §6.3's native inputs are absent from the supplier contracts.

The same README names `TauCeti.LieModuleCat`, `TauCeti.FGLieModuleCat`, the tensor action and dual action in §6.3, but not in its supplier lists beginning at line 2925. Naming their category, tensor-product and dual-module files there would make the inputs easier to locate.

## N04 — Untouched text: README §9.4 still lacks a source locator.

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, line 2249, Etingof, *Representations of Lie Groups*, Theorem 14.1 and Remark 14.2, pp. 70–71, could accompany the central-character comparison. This is for a separate pull request.

## N05 — Untouched text: README §9.4's native inputs are absent from the supplier contracts.

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 2294–2302, `TauCeti.reductiveCentralCharacter` and `TauCeti.ReductiveVermaModule` are named locally but absent from “From Tau Ceti”. Listing them there is for a separate pull request.

## Previous findings

The review of `578f68e` had no R-numbered findings. Its format notes remain:

- N01 — not repaired: §6.3 still has no source locator; retained as N01.
- N02 — not repaired: §6.3 still says “over `k` in one universe”; retained as N02.
- N03 — not repaired: §6.3's categories and action inputs remain outside the supplier lists; retained as N03.
- N04 — not repaired: §9.4 remains untouched and has no literature locator; retained as N04 for separate work.
- N05 — not repaired: §9.4's native inputs remain absent from the supplier lists; retained as N05 for separate work.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1: central scalar action and its tower | `A=M₂(ℚ)`, `z=2I`, `a=E₁₂`; scalars 2,3 | `z·a=2E₁₂=za`; `(2·3)·a=6E₁₂=2·(3·a)` | Inclusion action agrees; noncentral `E₁₁` fails: `E₁₁E₁₂=E₁₂`, `E₁₂E₁₁=0` | Path only |
| §3.1: integral generators give central finiteness | Abelian `L=ℚx`, `U(L)=ℚ[t]`, `S=ℚ[t²]`; `L=0` | Relation `T²−t²` vanishes at `t`; basis `{1,t}`, rank 2 over `S`; `U(0)=ℚ`, rank 1 | Matches the native theorem; over `ℚ` alone, `t` is not integral and rank is infinite | None |
| §3.1: polynomial evaluation of the Rees bracket | `[x,y]=y`, `p=x²`, `q=y`, `ξ(x)=2`, `ξ(y)=3`; abelian algebra | Left: `E(2xy)=12`; right: `ξ([4x,y])=12`; reversed order: `−12=−12`; abelian: `0=0` | Deleting the boundary note changes neither formula nor inputs | None |

Rows for untouched statements stand as in the previous review of `578f68e`.

- Seeded sample: §3.1 is the sole affected sampled section; checked the two edited contexts and the polynomial-bracket signature at lines 186–197. No mathematical statement or Lean declaration changed.
- Source locators opened: Gutt, *Deformation Quantization and Symmetries*, Lecture 1, slide 14; Etingof, *Lie Groups and Lie Algebras*, §11.1, p. 59; Etingof, *Representations of Lie Groups*, Theorem 14.1 and Remark 14.2, pp. 70–71.
- Library inputs opened: `Subalgebra.centerAlgebra`, `TauCeti/Algebra/Subalgebra/Center/Basic.lean:111`; `moduleFinite_of_isIntegral_of_span_eq_top`, `TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Finite.lean:129`; `Subalgebra.toAlgebra`, `Mathlib/Algebra/Algebra/Subalgebra/Basic.lean:865`; scalar towers, `Mathlib/Algebra/Algebra/Subalgebra/Tower.lean:56–62`.
- Citation check: GroebnerGeometry §4.1 concerns commutative weight filtrations; the deleted sentence supplied no input to §3.1. HopfBraidingAndDoubles §4.1 still consumes §6.3 in one direction. No new cross-roadmap supplier citation.
- Record and scope: neither incremental update belongs to the PR's diff against its merge base; no existing layer, item or statement is removed. The PR's §6.1 fingerprint entry is correctly editorial: its tensor structure is unchanged. The family retains `core = true`; the outside-folder diff is empty after the authorized exclusions.
- Automatic checks: the worker reported all checks passed; the independent gate rerun passed substance, dependency, section and supplier-gap checks, flagging only the two authorized HopfBraidingAndDoubles files (set aside below). The targeted build and direct elaboration passed with exactly 15 `sorry` warnings; `Suggested.lean` is unchanged. The two signature leads retain `LieModule.IsTriangularizable K (↥H) L` explicitly.
- Pull-request title and description agree with this head: a revision adding §6.3, §6.1's reference and the consumer paragraph, with no Lean change in this folder.
- Filed text: none found.

Dependency-check output: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against 6317157cb157 (CYCLE, UNRESOLVED and HELD block)`.

Overlap check: read the scopes of LieHighestWeightPartII, SpinRepresentations, ClassicalGroups and GroebnerGeometry, and HopfBraidingAndDoubles §4.1. The PBW Rees carrier and central action are native Tau Ceti; GroebnerGeometry owns commutative weight-Rees comparisons; LieHighestWeight retains the polynomial bracket comparison and §6.3's Lie-module tensor structure. No ownership change results from the four-line update; the earlier overlap conclusions stand.

Source independence: changed passages only; no mathematical prose added, one context passage compared with GuttDeformationQuantization, slide 14, with no borrowed expression. The corrected path was verified in Tau Ceti. The previous locator estimate stands: Etingof's two notes have about 23 of about 66 locator lines. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: §6.3 is the symmetric tensor structure on representations of a Lie algebra (Etingof 2022, §11.1), whose Grothendieck ring §6.1 maps to Weyl-invariant characters; HopfBraidingAndDoubles §4.1 compares it with modules over the enveloping Hopf algebra. Rests on the README's summary and consumer paragraph and on the Etingof text.

Scope: mainstream mathematics — the change adds the tensor, unit and dual of Lie-algebra representations, stated in Etingof, *Lie Groups and Lie Algebras* (arXiv:2201.09397, read) §11.1 and in the roadmap's textbooks Humphreys (Springer, 1972) and Bourbaki (Springer, 2005), whose venues are taken from the source records, not opened.

## Not verifiable

- HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry remain settled as uncertified; the incremental changes require none of their text.

Automatic checks set aside as false positives: the rule restricting changes beyond the reviewed roadmap prevents unrelated edits, but the rerun incorrectly applies it to HopfBraidingAndDoubles, which is explicitly included in this pull request and reviewed separately.

## Source issues

- none

## For the human reviewers

- none
