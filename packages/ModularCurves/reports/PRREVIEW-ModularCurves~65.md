# Review of ModularCurves (pull request #5442 at 8d1b967)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `cccde23`, with the title and description read against this head. The three small corrections of the previous review are repaired in the folder: Layer 5.1, item 6 names the pinned declaration that proves it and the sorried copy has left `Suggested.lean`, and the three Tau Ceti names that were not at the pin are replaced by pinned declarations that state what is used. There is no finding. Accepted with one small correction (the description's opening paragraph still speaks of a changed binder form where the theorem is now dropped) and one format note, neither blocking. Nothing is left for a human to decide beyond the standing point that Katz–Mazur could not be read.

## C01 — The description's opening paragraph lists "the binder form of one theorem" of `ModularCurves` among its exceptions, while at this head that theorem is removed

The opening paragraph says that no statement changes outside, among others, "the binder form of one theorem of the `Suggested.lean` of `ModularCurves`". At this head `TauCetiRoadmap/ModularCurves/Suggested.lean` no longer declares `smoothOfRelativeDimension_one_yOne_structureMap` at all: against the base the declaration is removed, not restated, and nothing else in the file's statements changes. The description's later paragraph ("Five changes are not about cycles") says so correctly, so the two passages disagree, and a reader of the opening alone expects an equivalent restatement and not a removed declaration.

The opening would be right with, for example, "one theorem of the `Suggested.lean` of `ModularCurves` that the pinned Tau Ceti proves, which is dropped, with three Tau Ceti names of its README corrected to the pin". The rest of what the description says of this folder agrees with the head: §3.2's new paragraph is quoted exactly; item 6 keeps its statement and route and carries the *In Tau Ceti:* line; the contracts list the declaration beside `EllObj.smooth_yOne_structureMap`; and the three replaced names stand in §0.2, §0.9, §9.4 and the contracts as the description says.

## N01 — One line of the module docstring of `Suggested.lean` is 147 characters long

The repair joined two lines of the docstring ("and the simultaneous-problem, double-rigidifier and free-action steps …", line 135). Breaking it after "KM 4.7.0 (Layer 3.5)," restores the file's 100-column limit there.

<details><summary>What was checked</summary>

- Automatic checks: all pass at this head; `Suggested.lean` elaborates with exit code 0 and `declaration uses sorry` as its only warning (31, one fewer than before); the dependency check reports no problem.
- Earlier points: the previous review had no finding; its three small corrections are accounted for under "Previous findings".
- The title and the description's sentences about ModularCurves against the folder's change from the base; the merge-order lines for this folder against the two other open pull requests that change it (both merge cleanly).
- Not verifiable: Katz–Mazur's Notes Added in Proof, named in §0.9 beside a changed line, because the book could not be read.

Automatic checks set aside as false positives: none.

</details>

## Previous findings

- (none: the previous report had no finding)
- C01 of the previous report — repaired: "of relative dimension one. This is more than item 4. … *In Tau Ceti:* `EllObj.smoothOfRelativeDimension_one_yOne_structureMap`." (README line 2597); the sorried theorem is gone from `Suggested.lean`, which pins the declaration with `#check`.
- C02 of the previous report — partly repaired: the later paragraph now says the theorem is dropped; the opening paragraph still lists "the binder form of one theorem". Written again as C01.
- C03 of the previous report — repaired: `TauCeti.GroupScheme.isPullback_kernel_left`, `Scheme.Hom.isRegularLocalRing_stalk_iff_of_flat_of_formallyUnramified`, `Scheme.Hom.topologicalKrullDim_opens_eq_of_flat_of_surjective_of_locallyQuasiFinite` in all nine places; no old name remains.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 5.1, item 6, against the pinned `EllObj.smoothOfRelativeDimension_one_yOne_structureMap` | hypotheses side by side; `N = 0`; `𝔸²_B` | README: `N ≥ 4` invertible on `B`. Pin: `[NeZero N]`, `N ≠ 0` in every residue field, `4 ≤ N`; conclusion `SmoothOfRelativeDimension 1`. `N = 0` excluded by `4 ≤ N`; `𝔸²_B` smooth, dimension 2 | same statement; item realised at the pin | none |
| §0.2: kernel is the fibre over the identity section, `isPullback_kernel_left` | the square's four maps | `IsPullback (kernel.ι f)… (kernel f).X.hom f… η[H.X].left`: underlying schemes, fibre of `f` over the unit section | states what §0.2 uses | none |
| §0.9: étale invariance of regular local rings, `…_of_flat_of_formallyUnramified` | hypotheses against an étale `f` | needs `Flat`, `FormallyUnramified`, `LocallyOfFiniteType`; étale gives all three; conclusion an iff of regularity at `f x` and `x` | covers the étale use | none |
| §§0.9, 9.4: dimension along finite faithfully flat covers, `…_of_locallyQuasiFinite` | hypotheses against a finite flat surjective cover | needs `Flat`, `Surjective`, `LocallyQuasiFinite`; finite gives the third; all nonempty opens of source of dimension `d` gives same for target | README's parenthesis on quasi-finiteness agrees | none |
| Tau Ceti contracts, relative dimension paragraph (line 5547) | `Smooth` against `SmoothOfRelativeDimension 1` for `Y₁(N)` | both pinned in `ModularCurve/YOne/Basic.lean`; `#check` of both elaborates in `Suggested.lean` | true at the pin | none |

The rows of the previous review for untouched statements stand as in that review, of `cccde23`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.2, 0.9, 5.1, 9.4 (changed lines) | no other roadmap | n/a | n/a | the changed lines name Tau Ceti declarations only, each opened at the pin |

- Source locators checked against the text: 0 new (no changed passage carries a locator; of the seeded sample only §0.9 falls in the changed text, and its changed lines are library names).
- Library declarations opened at the pin: `isPullback_kernel`, `isPullback_kernel_hom`, `isPullback_kernel_left`, `kernelBaseChangeIso` (`TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean`, namespace `TauCeti.GroupScheme`); `isRegularLocalRing_stalk_iff_of_flat_of_formallyUnramified` (`Scheme/Regular/LocalRing.lean`); `topologicalKrullDim_opens_eq_of_flat_of_surjective_of_locallyQuasiFinite` (`Morphisms/Flat/Dimension.lean`); `isRegularOfDim_iff_of_etale_of_surjective` (`Scheme/Regular/Dimension.lean`); `smoothOfRelativeDimension_one_yOne_structureMap` (`ModularCurve/YOne/Basic.lean`).
- Old names remaining in the folder: 0 (`isPullback_kernel_scheme`, `…_iff_of_etale`, the dimension name without its suffix).
- Record: 11 layers at the merge base and at the head, none removed or retitled; 0 headings changed; 1 Lean declaration removed (proved at the pin, item kept in the README with its statement and route), none added.
- Headlines: the docstring no longer lists the `Y₁(N)` dimension among the stated headlines and lists it among what the pin proves; no statable headline is absent.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, 31 warnings, all `declaration uses sorry`, 0 errors; no `set_option`, no `lemma`.
- Changes outside the pull request's nine folders: none. The one name reported as found nowhere, `KatzMazurQuotientData.exists_of_hasProperty_affine`, is the roadmap's own declaration.

Overlap check: read SchemeAndStackFoundations, JacobianChallenge and GroupSchemesOverABase (on main); nothing new shared: the change moves no ownership, and `Y₁(N)`'s relative dimension stays Layer 5.1's item, now realised in Tau Ceti.

Source independence: changed passages only; 6 changed README passages and the changed docstring sentences compared with the docstrings of the pinned Tau Ceti files they name, no wording shared with a source; largest share KM (Katz–Mazur 1985), whose text could not be read; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 0–9 build the moduli theory of Katz–Mazur (1985), and Layer 10's compactified curves, cusps and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), II §§1–2. This rests on the README's summary and the Mazur interface.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985), the Notes Added in Proof named in §0.9 beside a changed line: the book is not among the texts held and has no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. No changed passage cites it, but the roadmap's wording and arrangement have not been compared with it.
