# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 8ffb4d2)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired (the docstring of 6.3 now says that `-m` is not an eigenvalue "when `t ≠ 0` and `m ≠ 0`", as the README does), and so are its small correction (the description carries the same hypothesis) and its format note (the stray "and" in the summary). There are no small corrections and no format notes; the scope and licence questions for the human reviewers stand unchanged.

## Previous findings

- R01 — repaired: the docstring of `exists_staggeredPathHamiltonian_mulVec_abs_eq` ends "`-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`", agreeing with README 6.3; the Lean statement is unchanged.
- C01 — repaired: the Layer 6 bullet of the description reads "`-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`".
- N01 — repaired: the summary reads "…; (4) as a linear-algebra prerequisite … ; (5) … ; and (6) …".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 docstring and README: `-m` is not an eigenvalue for `t ≠ 0`, `m ≠ 0` | `(N,t,m) = (1,1,1), (3,1,1), (5,1,1), (7,1.3,−0.7), (5,2,−3)`; characteristic polynomial `χ` of `m S − t A(P_N)` | `χ(−m) = 2, −4, 6, 27.03, −288`; all nonzero | true | none |
| The same claim without a hypothesis (negative control) | `(3,1,0), (1,1,0), (3,0,1)` | `χ(−m) = 0` in all three, so both hypotheses are needed | docstring now excludes these | none |
| 6.3 `exists_staggeredPathHamiltonian_mulVec_abs_eq` (Lean statement, unchanged) | the eight instances above, odd `N`, degenerate `t`, `m` included | `χ(m) = 0` in all eight, so `E = m` gives `|E| = |m|` | true | none |

The rows for the untouched statements stand as in the previous review, of `7c1eabb`.

- Source locators checked against the text: 0 new; the diff changes no locator. In the seeded sample only 6.3 falls in a changed passage (rows above); its one source, Kogut–Susskind 1975, could not be read.
- Library declarations opened at the pin: 0 new; the diff cites none.
- Cross-roadmap citations resolved: 0 new; the changed summary sentence keeps its citation of `GraphSpectra` §2.6 word for word.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 36 `sorry` warnings and no other message; no `set_option`. The diff changes one docstring and one README sentence, so no elaborated type changed.
- Pull request text read against the head: the Layer 6 bullet now agrees with the README and the docstring; no sentence found that the head contradicts.

Overlap check: read TightBindingAlphaModel, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `coherenceConstantSq` and `massConstantSq` are owned here, with `CM` of TightBindingAlphaModel 1.1 named as `massConstantSq` of 5.2; nothing else shared.

Source independence: changed passages only; 2 passages compared (the docstring of 6.3, the summary sentence), with no source text available for them (Kogut–Susskind not read); both are the roadmap's own wording of its own computation. Largest share physlib, 12 of 15 source locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 6 is the staggered-mass term of Kogut–Susskind 1975 (README; text not read). Layer 1.2 is the path spectrum of Brouwer–Haemers 2012, §1.4.4 (read). For `C_N(d)` and Layer 5 no refereed source was found; the only prior statement read is the 2026 physlib formalisation.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled, not in the sources cache; that it contains the staggered mass term it is cited for was not checked.
- Ownership against open pull requests: the overlap lists and `TightBindingAlphaModel` were read; the other open roadmaps were not read in full.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the source line of 5.4 was read as a declaration this roadmap claims; it is a declaration of physlib, cited as the source.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 3 and 5 (`C_N(d)`, the "mass constant", the "unified lattice gap") cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/` in physlib (2026).
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), calls its framework new definitions with no external source. Layers 4 and 6 are cited by no roadmap, this one included.
- **Scope.** The Conventions (README line 11) attach a physical reading, "for a Yukawa coupling `y` … `m = y * v`", that no statement uses.
- **Licence.** `maxCurrent` and `mandelstamTammRatio` carry the names of physlib's `Current/SpeedLimit.lean` and `Current/MandelstamTamm.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch has `TauCeti.pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `largestEigenvalue_pathGraph_four` (README 1.2 up to `-t`, and 1.3); the pinned Tau Ceti does not.
- **Not tested.** Kogut–Susskind 1975 could not be read; the wording of Layer 6 was not compared with it.
