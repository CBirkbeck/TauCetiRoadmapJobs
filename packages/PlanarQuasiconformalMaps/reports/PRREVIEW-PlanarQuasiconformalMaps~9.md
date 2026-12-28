# Review of PlanarQuasiconformalMaps (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** An incremental re-review: since the head the previous review accepted (`cc81feb`), `README.md` and `Suggested.lean` of this folder have not changed; the 48 new lines are the two generated files `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which are `main`'s text, not the pull request's. There is no finding, no small correction and no format note; the description still describes this folder's change. For a human: the books that carry most of the locators could not be read.

## Previous findings

- The previous report (of `cc81feb`) has no finding, no small correction and no format note, so there is nothing to account for. Its record of the two earlier small corrections to the description stands: the "Left open" bullet on §2.5 and the paragraph on §§1.2 and 7.1 are in the description as before.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 length–area bound `M(Γ) ≤ area(E)/L²`, which the new `STATUS.md` and `PROGRESS.md` cite | rectangle `(0,a) × (0,b)`, paths joining the vertical sides; annulus `1 < \|z\| < 2`, joining paths | Rectangle: `L = a`, `area = ab`, bound `ab/a² = b/a`; §1.2 modulus `b/a`, equal. Annulus: bound `3π ≈ 9.42`; §1.2 modulus `2π/log 2 ≈ 9.06 ≤ 9.42` | consistent with §1.1 (line 130) and the Check of §1.2 (line 198) | none |
| §1.1 "a family containing a constant path has `M(Γ) = ∞`", cited by `STATUS.md` | constant path, any Borel `ρ` | `∫_γ ρ ds = 0 < 1` for every `ρ`, so no admissible density; infimum over the empty set is `∞` | agrees with README lines 135 and 147 | none |
| Description: §§1.2, 7.1 cite the homeomorphism of closures | the declaration at the pin; `Ω = 𝔻` | Pin: `∃ g`, continuous on `closedBall 0 1`, `BijOn g (ball 0 1) Ω`, and `e : closedBall 0 1 ≃ₜ closure Ω` with `e z = g z`. `𝔻`: `g = e = id` | true; README lines 189, 1012, 1163 cite it | none |
| Description: counts | files of the change against the merge base | 22 roadmap files changed; 6 of them `Suggested.lean` | agree with "in 22 files" and "Six Lean files change" | none |

The rows for the other statements stand as in the previous review, of `cc81feb`: `README.md` and `Suggested.lean` do not differ between that head and this one.

- Change since `cc81feb` in the folder: `STATUS.md` (36 lines) and `PROGRESS.md` (12 lines), both new, both byte-identical to `main`'s copies; no section, target, source, statement or `*Needs:*` line changed. No supplier citation of a changed section exists, so there is no citation table to give.
- Description against this head, for this folder: Summary has "at least two points" (line 28) and "that fixes `∞`" (line 42); §5.1 cites `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` (lines 820, 1131); the Dehn-twist Check has `s_j = r_j` (line 984); no overline remains; the *Needs:* line of §2.5 is still `§§1.3, 2.4`, as the "Left open" bullet says. Headings: 0 removed, 0 added; 7 layers kept.
- Library declarations opened at the pins: 2 (Tau Ceti `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier`, `TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`; Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`, `Mathlib/MeasureTheory/Function/Jacobian.lean`). The pins did not change since `cc81feb`.
- Automatic checks at this head: `depcheck: 160 roadmaps, 1059 edges, 0 problem(s)`; `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; the targeted build passed. `metadata.toml` has `math.CV` and `core = true`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PlanarQuasiconformalMaps/Suggested.lean` gives 16 `sorry` warnings and no other message.
- Fingerprint record: 33 units of this folder, all classified and read as recorded; `strengthened` for §§1.2, 6.3 and 7.1, `editorial` for the other 30 (the overview sentences and the `conj(…)` notation), which matches the text, unchanged since the previous review.
- Overlap check: read QuasiregularMaps, QuasiconformalDeformationsOfRationalMaps, FatouComponentsOfRationalMaps (the scope lines only, the folder's text being unchanged); nothing shared beyond what the earlier reviews record (the boundary values of §7.2, owner this roadmap). One other open pull request touches this folder and merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; the pull request's text in this folder did not change since `cc81feb`, so 0 passages compared this round. Largest share: Ahlfors, *Lectures on Quasiconformal Mappings*, 13 of 40 citing lines (not readable). Contents not compared, since no layer is added, removed or reordered.

Research link: §§4.3 and 6.2 are the fundamental lemma of quasiconformal surgery (Shishikura 1987) and Rickman's lemma as Douady and Hubbard (1985) use it; Layers 3–6 are what QuasiconformalDeformationsOfRationalMaps applies to rational maps. This rests on the README overview and its sources list.

Scope: mainstream mathematics — corrections only; no section, target or source added. Headlines rest on Ahlfors, Lectures on Quasiconformal Mappings (AMS, 2006), Lehto–Virtanen (Springer, 1973), Beurling–Ahlfors (Acta Math. 96, 1956), Shishikura (Ann. Sci. ÉNS 20, 1987) and Douady–Hubbard (Ann. Sci. ÉNS 18, 1985); the last two verified on Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's locators into Ahlfors' *Lectures*, Lehto–Virtanen, Branner–Fagella and Beurling–Ahlfors 1956: paywalled texts, not in the sources cache; no locator changed since the previous review.
- The library declarations that the generated `STATUS.md` and `PROGRESS.md` link to (`pathModulus_le_volume_div_sq` and the others): the Tau Ceti pinned here predates them, so they could not be opened; the two files are `main`'s generated text and were compared with README §1.1 only.
- The description's account of the other fifteen folders: each has a review of its own; here only the file counts were checked.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders listed `goals/GRH-items.md` and `goals/LMFDB-items.md`; both are generated lists that the merge commit regenerated, and at this head each is byte-identical to the copy on `main` now (`main` regenerated them after the merge base), so merging changes neither file.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators, Ahlfors' *Lectures on Quasiconformal Mappings* (13 of 40 citing lines), and the other books cited (Lehto–Virtanen, Branner–Fagella) could not be read legally; wording and arrangement were not compared with them.
