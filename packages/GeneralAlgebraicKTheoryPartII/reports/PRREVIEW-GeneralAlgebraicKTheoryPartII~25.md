# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding. Since the head read before, the folder changed only in its generated status and progress files, brought in by a merge of `main`; the README and `Suggested.lean` are unchanged, and the Tau Ceti pin moved without breaking the build or the three declarations §4.30b names. Two small corrections and two format notes remain in untouched text, for a separate pull request; none blocks. The limitation on checking the largest source remains for the human reviewers.

## C01 — Untouched text: README supplier contracts still contain 13 inherited gaps

The contracts leave prerequisites unassigned, for example “What EnhancedDerivedSheaves must provide” in `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/README.md`, line 2302, and the EllipticCohomology requests at lines 2453 and 2459. The merge base and the head contain the same 13 distinct gap tokens. In a separate pull request, cite an existing owner where there is one; otherwise state each result at the end of its supplier's appropriate layer, or here when it is special to this roadmap, and cite it.

## C02 — Untouched text: Suggested.lean's module docstring does not relate its James carrier to Tau Ceti's

An implementer cannot tell how the retained targets relate to the versions the library has. `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean`, lines 8–15, describes the Δ-generated carrier, and lines 126 and 147 keep its universal property and continuous multiplication. README §4.30b, lines 998 and 1001, records these results on Tau Ceti's compactly generated carrier and explains that the two agree for Hausdorff CW complexes. In a separate pull request, add that comparison to the module docstring; the difference of carriers is no reason to call the two declarations literal duplicates.

## N01 — Untouched text: README cites the same Morava realization in two forms

In `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/README.md`, line 1604 says “E2.6”, while line 1625 (and the *Needs:* lines at 894, 910, 949, 1640 and 2065) say “Layer 2, with item 6”. Both resolve; a separate edit could use §E2.6 throughout.

## N02 — Untouched text: README §4.31 includes extraction line numbers in its locators

In `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/README.md`, line 1053, “thom line 400” and similar labels name an extraction readers do not hold. A separate edit could omit them and keep the source's definition, theorem and section numbers.

## Previous findings

The previous report, of `5ec944d`, had no finding. Its C01, C02, N01 and N02 concern untouched text and stand as above; the README and `Suggested.lean` have not changed since.

## Verified sound

| Statement | Instances tried | Left-side value | Right-side value | Result; change |
|---|---|---|---|---|
| §4.30b connectivity of the stages, cited by the changed progress text: J_rW→J(W) is ((r+1)c−1)-connective | W=S², c=2; r=0,1 | Formula: r=0 gives 1, r=1 gives 3; general 2(r+1)−1=2r+1 | r=0: π₁ΩS³=π₂S³=0, π₂ΩS³=ℤ≠0. r=1: π₂ ℤ→ℤ iso; π₃S²=ℤ→π₄S³=ℤ/2 onto; first missing cell in dimension 4 | Agrees with the (2r+1) the README and the progress text state; a bound 2r+2 fails at r=0; none |
| §4.30b universal property, *In Tau Ceti:* line | Discrete W={*,a}; M=(ℕ,+); f(*)=0, f(a)=3 | φ(a⁰), φ(a), φ(a²)=0,3,6; φ(a·a²)=9 | φ(a)+φ(a²)=3+6=9; any monoid map with φ(a)=3 is k↦3k | Unique extension; the zero map fails at a; `lift` and `lift_unique` still at the new pin; none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Changes: 53 lines since `5ec944d`, all in `STATUS.md` and `PROGRESS.md`, identical to `main`'s copies (the folder differs from `main` only in the README's 11 insertions and 9 deletions); no heading, statement or Lean declaration changed. The Tau Ceti pin moved from `f98bd9c` to `9843f4f`.
- PR text: the sentence on §4.30b naming what the pin has and the paragraph on citation updates match the folder's diff from the merge base; 91 READMEs and 15 `Suggested.lean` files changed against `main`, as stated; the only file outside the listed folders is the named fingerprint record.
- Source locators reread: 0; no source-bearing statement changed, so no seeded target falls in the change.
- Pinned library, at the new pin: `TauCeti.JamesReducedProduct.lift` and `lift_unique` in `TauCeti/AlgebraicTopology/JamesReducedProduct/Basic.lean` (lines 805, 829) and the instance `continuousMul` in `TauCeti/AlgebraicTopology/JamesReducedProduct/TopologicalMonoid.lean` (line 245); the carrier still uses the compactly generated refinement (Basic line 584). The pin has no CW structure or James theorem for the reduced product, so the five sorried targets are not yet proved there.
- Cross-roadmap citations of the pull request's own lines: EllipticCohomology §§E2.2, E2.3, E2.6 and E5.1–E5.4 are headings at this head (README lines 482, 512, 700, 1635, 1671, 1693, 1743).
- Automatic checks: all passed at this head, the targeted build, the dependency check, the section check and the supplier-gap check included. My runs: `depcheck: 169 roadmaps, 1179 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean` at the new pin gives only the five `sorry` warnings, at lines 126, 137, 147, 157 and 175. The seven definitions listed as having lost `[TopologicalSpace X]` are the algebraic carrier and its maps, whose types do not mention a topology; the five theorems carry their instances.
- Filed text: none found.

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods and BordismFormalGroups scope and ownership. ChromaticHomotopyTheory attributes periodic and localized K-theory inputs to this roadmap; RefinedTraceMethods owns K/TC and trace constructions; BordismFormalGroups owns formal groups, localization and periodicity. Nothing shared is added by this change. The other open pull request that changes this roadmap, #6810, merges cleanly with this head.

Source independence: changed passages only; 0 passages and 0 sources newly compared, since the README and `Suggested.lean` have no change since `5ec944d`. The earlier count stands: lmmt, about 92 of 197 locators, the largest share, settled as uncertified; arrangement unchanged and not compared again.

Research link: the headline targets are published results: the purity theorem and Theorem A of Land–Mathew–Meier–Tamme (2024), redshift for Lubin–Tate theories by Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent and vanishing theorems of Clausen–Mathew–Naumann–Noel (2020, 2024). Rests on the README overview and on yuan and cmnn20 as read in an earlier review.

Scope: mainstream mathematics — purity: Land–Mathew–Meier–Tamme, J. Amer. Math. Soc. 2024 (DOI 10.1090/jams/1043); descent: Clausen–Mathew–Naumann–Noel, J. Eur. Math. Soc. 22 (2020); redshift: Yuan, J. Eur. Math. Soc. 28. Venues verified in Crossref metadata. Algebraic K-theory; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report was available for this head, so the kinds in the pull request's record under `goals/fingerprint-changes/` and the description's totals were not independently verified.
- lmmt remains settled as uncertified, cited by locator only; its text and arrangement were not compared.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (about 92 of 197) and is cited by locator only (settled as uncertified), so wording and arrangement could not be compared with it.
