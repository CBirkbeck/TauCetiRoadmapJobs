# Review of HermiteExpansionsOfTemperedDistributions (pull request #3328 at c250159)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 15 lines changed since `112ce2f`, which adapt the roadmap to the new pins: the renamed Tau Ceti module is imported and cited correctly, the file elaborates, and all ten theorems remain open at the new pins. There are two small corrections, both consequences of what the new Tau Ceti pin now contains (the complex Hermite Schwartz functions and the growth of their Schwartz seminorms), and one format note carried from the previous review; none blocks. The questions for the human reviewers are unchanged.

## C01 — `complexHermiteSchwartzMap` is now a definition of the pinned Tau Ceti, and the roadmap states 3.1–3.3 on a second copy of it

The Conventions (README lines 42–44) now say, correctly, that the pinned Tau Ceti has `TauCeti.complexHermiteSchwartzMap` with the same body, and that "the roadmap keeps its own definition here". A definition is kept in `Suggested.lean` only to make a headline statable, and this carrier exists at the pins, so the copy asks an implementer for nothing and puts 3.1, 3.2 and 3.3 on an object the library's lemmas (`TauCeti.complexHermiteSchwartzMap_apply`, `TauCeti.toLp_complexHermiteSchwartzMap`, `TauCeti.exists_complexHermiteSchwartzMap_le_of_continuous`) do not mention. I checked that the two agree by unfolding: with `TauCeti.Analysis.SpecialFunctions.Hermite.Function.Schwartz.Complex` imported, `complexHermiteSchwartzMap n = TauCeti.complexHermiteSchwartzMap n` is closed by `rfl`, so no statement changes meaning.

The smallest change: import that module in place of `…Schwartz.Basic` (it imports it transitively), drop the definition at `Suggested.lean` line 31, write `TauCeti.complexHermiteSchwartzMap` in 3.1–3.3 and in the Conventions, and add the name to "From Tau Ceti". The description's "4 definitions … (`complexHermiteSchwartzMap`, …)" and its module name then follow.

## C02 — The seminorm growth cited from QuantumHarmonicOscillator 4.0 is a theorem of the pinned Tau Ceti

The route of 2.2, step (b), its `*Needs:*` line (README lines 200–201 and 213), the Scope ("QuantumHarmonicOscillator 4.0: the polynomial growth of the Schwartz seminorms of `hₙ`") and the supplier contract cite `exists_seminorm_hermiteSchwartzMap_le` from QuantumHarmonicOscillator, an open roadmap. At the pins this is `TauCeti.exists_seminorm_hermiteSchwartzMap_le` (`Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`), with the cited statement (`0 ≤ C` and `p_{k,m}(hₙ) ≤ C (1 + n)ᴺ` on `𝓢(ℝ, ℝ)`), and the complex form the route derives by the isometry argument is `TauCeti.exists_seminorm_complexHermiteSchwartzMap_le` (`…/Schwartz/Complex.lean`). A reader is told that 2.2 waits on an open roadmap for a fact the library already proves.

Cite the pinned declarations under "From Tau Ceti" and in the `*Needs:*` line of 2.2, and keep QuantumHarmonicOscillator 4.0 for `hasSum_hermiteSchwartzMap_expansion` alone, which the pinned Tau Ceti does not have. Step (b) then shrinks to the citation. The sentence of the description under "Builds on" changes with it. (The forward half of 3.1 is likewise `TauCeti.exists_complexHermiteSchwartzMap_le_of_continuous` applied to `f ↦ ‖T f‖`; the route through 2.2 is also valid, so this is an offer only.)

## N01 — The classical theorems 2.1, 2.2 and 3.4 carry no source locator

Unchanged from the previous review: 2.1, 2.2 and 3.4 have complete routes but no place in the literature; only 2.3, 3.1 and 3.2 are tied to a reference. A locator in Reed–Simon I §V.3 at each would let a reader compare hypotheses. I could not read that book, so I propose no theorem numbers.

<details><summary>What was checked</summary>

The automatic checks all passed on this head. The check that every supplier comes before this roadmap in the merge order read 34 roadmaps and 155 supplier edges and reported no problem: no upward citation and no cycle. `Suggested.lean` elaborates at the new pins with `sorry` as its only warning (ten warnings); a copy with each `sorry` replaced by one attempt of `infer_instance`, `rfl` and `simp` leaves all ten theorems open. The pull request changes nothing outside the folder. The title and description agree with this head (the module name in the description is the renamed one).

</details>

## Previous findings

- The previous report (of `112ce2f`) had no finding. Its format note on the "after the pins" sentence is repaired: the passage now reads "At the pins Tau Ceti has a definition with this name and body in its own namespace"; what that fact implies is C01. Its format note on locators stands as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, `complexHermiteSchwartzMap` (changed sentence) | pinned `…/Function/Schwartz/Complex.lean`; equality with the roadmap's copy | pinned body `postcompCLM Complex.ofRealCLM (hermiteSchwartzMap n)`; `rfl` closes the equality | sentence true; duplicate | C01 |
| Import of `…Function.Schwartz.Basic` (changed line) | elaboration at the pins; location of `hermiteSchwartzMap` | `Schwartz/Basic.lean` defines `TauCeti.hermiteSchwartzMap`; ten `sorry` warnings, no error | sound | none |
| Dependencies of Layer 1 and "From Tau Ceti" (changed lines) | each named file at the pin | `Basic`, `Schwartz/Basic`, `Oscillator`, `Operator`, `Lp`, `Orthonormal`, `HilbertBasis`, `Parseval` exist and hold the named declarations | sound | none |
| 2.2 `withSeminorms_oscillatorSeminorm`, step (b) | pinned type of the growth bound | `∃ C N, 0 ≤ C ∧ ∀ n, seminorm ℝ k m (hermiteSchwartzMap n) ≤ C * (1 + n) ^ N`; complex form with `seminorm ℂ` also pinned | contract true, owner is the pin | C02 |
| 2.1 `completeSpace_schwartzMap` | instance search at the new pins | `infer_instance` fails; no `CompleteSpace 𝓢(E, F)` in pinned Mathlib or Tau Ceti | still a target | none |
| 3.1 `exists_temperedDistribution_iff` | pinned `exists_complexHermiteSchwartzMap_le_of_continuous` with `p f = ‖T f‖` | gives `‖T(hₙ)‖ ≤ C (1 + n)ᴺ`: the forward half only; converse not in the pin; one-tactic probe fails | still a target | C02 (offer) |

The rows of the previous review, of `112ce2f`, stand for the statements this change does not touch.

- Library declarations opened at the new pins: 38 Mathlib names of the supplier contracts (all present, in the files named) and 12 Tau Ceti names (the 9 cited, plus `complexHermiteSchwartzMap`, `exists_seminorm_hermiteSchwartzMap_le`, `exists_seminorm_complexHermiteSchwartzMap_le`).
- Not at the pin: `hasSum_hermiteSchwartzMap_expansion`, a Hermite coefficient of Schwartz functions (the pinned `TauCeti.hermiteCoeff` is the Gaussian-measure coefficient of a real function, another object in another namespace), completeness of Schwartz space.
- Cross-roadmap citations resolved: QuantumHarmonicOscillator 4.0 at its open head still states both cited declarations.
- Elaboration: ten `sorry` warnings only; one-tactic probe: none of ten closed.
- Supplier order: 34 roadmaps, 155 edges, 0 problems; no file changed outside the folder.
- Source locators: the diff changes none.

Overlap check: read QuantumHarmonicOscillator, FractionalFourierTransform, SegalBargmannSpaceAndCoherentStates, OrthogonalL2Bases; nothing shared between roadmaps. The growth of the Schwartz seminorms of `hₙ` is stated by QuantumHarmonicOscillator 4.0 and by the pinned Tau Ceti; this roadmap cites it and does not own it (C02).

Source independence: changed passages only; 3 changed passages compared with 2 sources (ChiharaFuruyaKoshikawa2017, arXiv:1002.0454v1), none shared (they are library pointers); largest share ChiharaFuruyaKoshikawa2017, 2 of 4 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again. Reed–Simon I and Simon's article could not be read.

Research link: Simon's N-representation (Simon 1971; Reed–Simon 1980, §V.3), the sequence-space model of `𝓢` and `𝓢′` used for Hermite expansions of distributions (Chihara–Furuya–Koshikawa 2017) and for white-noise and stochastic distributions (Catuogno–Olivera 2010); rests on the README's References and on the two arXiv texts read.

## Not verifiable

- Reed–Simon, *Methods of Modern Mathematical Physics I*, §V.3, p. 143: not openly available; the page is confirmed only second-hand (arXiv:1002.0454v1).
- Simon, J. Math. Phys. 12 (1971), 140–148: behind a paywall; read as reported in ChiharaFuruyaKoshikawa2017, Theorem 1.
- The contents of the two public Lean developments named in the Scope were not opened.

## Source issues

- **Misprint** in ChiharaFuruyaKoshikawa2017 at Theorem 1, fourth item, p. 2: the source says the functional sums coefficients indexed by the dimension letter `n` against `(φ, hα)`; it should be the coefficients `aα` of the given sequence; affects nothing.

## For the human reviewers

- **Licence.** The Scope (README lines 425–442) credits two public Lean developments, `gaussian-field` (Apache-2.0) and `countably-infinite-dimension-strong-meyer-spaces` (MIT), and says nothing is taken from them; I did not open either repository to compare declarations.
- **Not tested.** Reed–Simon I §V.3 and Simon (1971) could not be read; wording and arrangement were compared only with arXiv:1702.07067v2 and arXiv:1002.0454v1.
