# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `7352636`: the headings of the Mathlib and Tau Ceti contracts now give the commits the repository pins, and two names follow those pins. Both new names are right at the pins, every other entry under the two headings was read again there and holds, and the pull request's title and description agree with this head for this folder. No findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- The previous review (of `7352636`) had no findings and no format notes. Its small correction C01 (the contract headings named commits that are no longer the pins) — repaired: "From Mathlib (pinned at `9a422c5b…`)", "From Tau Ceti (pinned at `f98bd9c3…`)", the commits of `lake-manifest.json`; the entries below them hold there (counts under Verified sound).

## Verified sound

`k` is a field. The diff changes no statement; the row is for the statement whose Needs line it changes.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| K3.5, product of ideals, on charts (its Needs line now names `Scheme.Cover.glueMorphisms`) | `R = k[x,y]`, `I = J = (x,y)`; `(a,c) = (x,x)` and `(x,y)`; also `I = (x)`, `J = (y)` | chart of `IJ` at `x²`: `k[x, y/x]`; at `xy`: `k[x,y,x/y,y/x]`; `Bl_(xy) = Spec R` | chart of `J·R[I/x] = (x)` at `x`: `k[x,u]`, `u = y/x`; at `y = xu`: `k[x,u,1/u]`; `b = b' = id` | Equal in all three | — |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `7352636`.

No changed passage cites another roadmap (the changed Needs line of K3.5 and the two contract lists cite Mathlib and Tau Ceti only), so the table of supplier citations has no new row.

- Changed names at the pins: `AlgebraicGeometry.Scheme.Cover.glueMorphisms` is declared in `Mathlib/AlgebraicGeometry/Gluing.lean` inside `namespace Cover`, taking an open cover, a family `𝒰.X x ⟶ Y` and its agreement on the pairwise pullbacks, as K3.5 uses it; the former name `AlgebraicGeometry.Scheme.OpenCover.glueMorphisms` is an unknown constant at Mathlib `9a422c5` (elaborated). `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase` is declared in `TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean` with no finite-type hypothesis; `ExceptionalDivisor.lean` only uses it. No occurrence of either old name or either old commit remains in the README or in `Suggested.lean`.
- Contract entries read again at the pins: under "From Mathlib", 52 declarations elaborated with `#check` in one scratch file and all found, the 7 module paths exist, and the `Algebra.FiniteType` and `IsNoetherianRing` instances of `reesAlgebra I` over a Noetherian ring are found by instance search; under "From Tau Ceti", the 14 modules exist and the 31 declarations named are each declared in the module the entry gives, under the namespace it gives.
- Source locators in the changed unit (K3.5, a target of the seeded sample): Stacks Lemma 31.33.12 (tag 080A) is the blow-up of a product of ideal sheaves as the composite of two blow-ups, and Lemma 31.33.2 (tag 0804) the affine chart description; both read at the locator (stacks lines 130340 and 130217). The other targets of the sample lie in untouched text and were not re-read.
- Pull request text against this head, for this folder: the title; "in DeformationAndDerivedPatchingAlgebraPartII the pins its library contracts name"; the table row "§K0.8 | DirectSummandsAndBigCohenMacaulay"; and the note that the headings give Mathlib `9a422c5` and Tau Ceti `f98bd9c`, that every entry under them holds there, and that the two names follow the pins "in those contracts and in the Needs line of K3.5". None is contradicted; no change to the folder is left unstated (81 insertions and 5 deletions against the merge base: K0.8, two list entries, the two headings, three name lines).
- Record: the README at the merge base `2c00ae5` has 5 layers; the head keeps them all, with their titles.
- Supply direction: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note of form on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`. Nothing changes outside the pull request's ten folders.
- Overlaps: no cited id dropped or defined only by an open revision; no id added twice; the open pull requests reported as conflicting with this one conflict in other folders, not in this one.

Overlap check: read DeformationAndDerivedPatchingAlgebra, IntegralClosureOfIdealsAndReductionsPartII, DirectSummandsAndBigCohenMacaulay (the list by results is empty); the transport of systems of parameters is owned only here (§K0.8) and cited by DirectSummandsAndBigCohenMacaulay; nothing else shared.

Source independence: changed passages only; 1 passage (the Needs line of K3.5, a list of declaration names) compared with 1 source (stacks, Lemmas 31.33.2 and 31.33.12), none shared; largest share cesnavicius, about 48 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for André's big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages or in the pull request's text about this folder. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text. The description is quoted up to a cut inside its generated merge-order block; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
