# Review of CyclotomicClassGroupsAndStickelberger (pull request #4740 at 87439e0)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `87439e0`: the folder is as the previous review accepted it, and this round reads the pull request's title and description against the head. Every sentence of the description holds, and the merge order it now states against the four open revisions of this README was reproduced (one conflicting line each, resolved as the description says). Accepted, with one small correction carried from the previous round, on untouched text and for a separate pull request; no format note; nothing is left for a human to decide.

## C01 — Untouched text: the good-reduction statement of §4.4 (lattice-realization paragraph, line 816) is a special case of NeronModelsAndSemistableAbelianVarieties §5.2

The sentence "Prove preservation of good reduction by isogeny after localization at a place where the original variety has a good abelian model" is on main word for word; this pull request only names the suppliers of its route, so the remark is for a separate pull request and does not bear on this one.

NeronModelsAndSemistableAbelianVarieties §5.2 on main ("Good reduction is isogeny invariant", `GoodIsogeny`) states this over every discrete valuation ring, for every isogeny, in both directions; §4.4 plans its characteristic-zero, one-direction case again. Citing §5.2 for the good reduction of the isogenous variety would leave A3.3 needed only for the explicit integral quotient map. Before switching, the author would check that the prerequisites of §5.2 do not lead back into Layer 4 of this roadmap.

## Previous findings

The previous report had no finding (R); its two small corrections, against this head:

- C01 (no merge order stated against four open revisions) — repaired: the description now has "This pull request merges first; the four revisions are rebased on it and keep both edits of that line", with the resolved line written out.
- C02 (good reduction by isogeny repeats NeronModelsAndSemistableAbelianVarieties §5.2) — not repaired, correctly left alone as untouched text: line 816 still has "Prove preservation of good reduction by isogeny after localization at a place…". Carried as C01 above.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result / change |
|---|---|---|---|---|
| Description: the four revisions conflict with this head "only in the *Needs:* line for Barsotti–Tate groups of §4.4" | three-way merge of this head's README with the README at #4355, #4396, #4628, #4629, base `b7348be` | this head, line 794: second clause → "AbelianSchemesAndArithmeticModuli A3.2" | each of the four: first clause → "ModularCurves Layers 0.2–0.3", second still "JacobianChallenge Layer E" | 1 conflict hunk in each of the 4 merges, that line only; the description's resolved line is the union of both edits |
| Description: "A3.2 and A3.3 need nothing of this roadmap" (README line 1245 says the same) | *Needs* of A3.2 and A3.3 on main (`4fa5cbe`) | A3.2: A1.1, A1.5, A2.4, A3.1, JacobianChallenge E; A3.3: A2.1, A3.1, ModularCurves 0E, SchemeAndStackFoundations, AlgebraicModuli §3.5 | this roadmap named in neither | True; dependency check: 0 problems |
| A3.2 contract (line 1321), cited by both changed *Needs* lines: ker `[n]` finite locally free for n ≠ 0 | g = 1: n = 5, n = −1, n = 0; g = 0 | rank 25; 1; n = 0 gives the whole scheme, not finite for g ≥ 1 | A3.2 on main: rank \|n\|^(2g) = 25; 1; "For n ≠ 0"; g = 0 rank 1 | Agree; n = 0 excluded on both sides |
| A3.3 contract (line 1321): quotient abelian scheme, kernel = H, initial, base change | H = E[2]; H = 0; rank-5 closure in E[5] | rank of q: 4, q = [2]; 1, q = id; 5 | A3.3 on main: isogeny of rank rk H, "initial among homomorphisms killing H", "No affineness of A is used" | Agrees with A3.3 as stated on main |
| Description: "ModularCurves' fppf quotient needs an affine group" | ModularCurves Layer 0 on main, items on torsors and finite locally free equivalence relations | "acting on an affine scheme"; "if X is affine and R ⇉ X…" | an abelian scheme of relative dimension ≥ 1 is proper, not affine | True: that quotient does not apply to A |
| Description: #4687 does not change the §4.4 paragraph | README at #4687 against the merge base | 3 lines differ: the closures *Needs* line (adds "0.10"), the closure statement (line 812), a ModularForms contract | line 816 identical | True; overlap tool reports a clean merge |

The rows of the previous review for untouched statements stand as in the previous review, of `87439e0`.

- Pull-request text against the head: title and all sentences of the description hold. Checked one by one: §4.3 quotients over a field; A3.2 and A3.3 in the lattice *Needs* line (792), the Layer 4 dependencies (878) and the contracts (1321); A3.2 in the Barsotti–Tate *Needs* line (794); the Downstream consumers sentence (1245); the four revisions and the resolved line. The description states that the change is to one file of a roadmap on main; it removes no section, declaration or supplier, and names the supplier it adds.
- Change against the merge base: 12 lines of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/README.md` (7 insertions, 5 deletions), no other file; 9 layers at the merge base and at the head, no heading or Lean declaration removed, added or restated.
- Cross-roadmap citations resolved on main at `4fa5cbe`: AbelianSchemesAndArithmeticModuli A3.2 and A3.3 (statements and *Needs*), ModularCurves Layer 0 quotient items, NeronModelsAndSemistableAbelianVarieties §5.2.
- Source locators: none due; no passage changed since the previous review, and the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 47 roadmaps, 204 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean` exits 0 with 21 `sorry` warnings and no other message; single `import Mathlib` plus four `TauCeti.*` modules, no `set_option`. No declaration changed, so no `#check` comparison and no one-tactic probe was due.
- Overlap facts: no id cited here is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none. #4172, #4656 and #4687 merge cleanly with this head. #4186, #4189 and #4349 are reported as conflicting in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md` and `umbrellas/GRH-targets.md`; this pull request changes neither file, so those conflicts are between those branches and main.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture (the open and main vocabulary lists; the list by results and headings is empty); nothing shared in the changed text. Torsion kernels and quotients of abelian schemes: AbelianSchemesAndArithmeticModuli A3.2–A3.3 (cited). Isogeny invariance of good reduction: NeronModelsAndSemistableAbelianVarieties §5.2 (C01).

Source independence: changed passages only; no passage changed since `87439e0`, so the comparison of the previous review stands (6 passages compared with 2 sources, ribet p. 161 and raynaud §2.1, none shared); largest share sharifi, as on main; contents not compared, since no layer is added, removed or reordered: independent.

Research link: Layer 4 is Ribet's modular construction of unramified extensions (Ribet, Invent. Math. 34, 1976), the converse of Herbrand's theorem; the changed §4.4 route supplies its good local model. Layers 6–8 feed IntegralIwasawaTheory and EulerSystemsCyclotomicMainConjecture. Rests on the README's References and ribet p. 161.

## Not verifiable

- The three-way merges used this pull request's merge base for all four revisions; their own merge bases with main were not computed, so conflicts they have with main itself are outside this check.
- The description as quoted may be cut; nothing after the quoted text was read.
- Faltings–Chai I.1.7–1.9, the source A3.3 gives for the quotient, was not opened: it is that roadmap's citation, not this one's.

## Source issues

- none

## For the human reviewers

- none
