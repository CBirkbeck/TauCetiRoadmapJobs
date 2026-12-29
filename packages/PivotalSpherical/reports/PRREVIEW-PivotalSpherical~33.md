# Review of PivotalSpherical (pull request #6418 at c41f2cf)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `c6b93de` (0 changed lines), and the previous review had no finding, small correction or format note to carry. The pull request's title and description were read against this head and say nothing about this folder that the head contradicts; the two files changed elsewhere in the pull request (BraidedFusionAndModularData) cite this roadmap correctly. No finding, no small correction, no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous review (of `c6b93de`) had no findings, small corrections or format notes; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

Here `ω` is a primitive cube root of unity in an algebraically closed field `k` of characteristic zero; the pointed example `Vec(C₃)` has trivial associator and braiding `c(gᵃ,gᵇ) = ωᵃᵇ`, and its canonical spherical cover of §6.8 has simples `(gᵃ,ε)`, `ε = ±1`, with twist `εω^(a²)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.8 as cited by the changed BraidedFusionAndModularData §4.1 (field-general common exponent, inverse-twist diagonal) | The six simples of the cover of `Vec(C₃)` over `k` | Twists `1, ω, ω, −1, −ω, −ω`; inverse twists `1, ω², ω², −1, −ω², −ω²`; sixth powers all `1`; `N = 6 > 0`; `N = 3` fails on `(𝟙,−1)`: `(−1)³ = −1`. | one positive exponent exists; no ℂ-specific input used | none |
| Double right dual `Xᘁᘁ`, as the changed Conventions line of BraidedFusionAndModularData attributes it to this roadmap | README Conventions (`pivotalIsoApp X : X ≅ Xᘁᘁ`, `𝟭 C ≅ doubleRightDualFunctor C`); Mathlib notation at the pin | Mathlib: prefix `ᘁ` is `leftDual`, postfix `ᘁ` is `rightDual` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`); this README uses postfix twice with `TauCeti.doubleRightDualFunctor`. | attribution correct; this README needs no change | none |
| §10.1 as cited by BraidedFusionAndModularData §4.1 (spherical/ribbon comparison) | `(g,−1)` and its dual `(g²,−1)` in the cover | Twist on the dual `−ω⁴ = −ω`; dual of the scalar twist of `(g,−1)` is `−ω`. | equal | none |

The rows of the previous review for untouched statements stand as in the previous review, of `c6b93de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.8 | no other roadmap (10.1 of this roadmap; Mathlib `BraidedCategory`, `Functor.Braided`; `TauCeti.balancedOfBraidedPivotal`) | — | — | no section of the folder changed since `c6b93de`; §6.8, the pull request's one changed section, has no cross-roadmap prerequisite |

- Change since `c6b93de`: 0 lines in the folder. Outside it, the BraidedFusionAndModularData README and `Suggested.lean` and the pull request's fingerprint record; its citations of PivotalSpherical §§2.1, 6.1, 6.3, 6.4, 6.8, 6.9, 10.1, 11.1–11.6 all resolve to headings of this head.
- Seeded sample: none of the fifteen sampled sections lies in a changed passage (there is none); §§6.8 and 10.1 were recomputed above because the outside change cites them.
- Library declarations opened at the pins: Mathlib `leftDual`/`rightDual` notation (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`); `TauCeti.doubleRightDualFunctor` (`TauCeti/CategoryTheory/Monoidal/Rigid/DualFunctor.lean`); `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), as README line 1237 and the description name it.
- Pull-request text against this head: the title; the statements on §6.8 and the References ([EGNO] Theorem 8.18.1 and Corollary 8.18.2(i), pp. 233–234, README lines 430–431 and 1321–1323); the kept locators Definition 4.2.5 and Remark 4.10.4 (line 1318); the Layer 2 contract name; "45 sections of 4 roadmaps: 43 editorial, 2 strengthened"; "only three files changed against `c6b93de`" (confirmed by the diff of the two heads). No sentence about this folder is contradicted, and the folder's change (the §6.8 braided paragraph, its needs, the Layer 6 Dependencies sentence, the References locators; no heading or Lean declaration removed) is stated.
- Fingerprints: the ten units of this folder keep their classification (§6.8 `strengthened`; Layer 6 and §§6.1–6.7, 6.9 `editorial`, changed only through the Layer 6 Dependencies sentence); the record's update since `c6b93de` touches BraidedFusionAndModularData digests only.
- Automatic checks: all passed, including the targeted build and the supplier-gap check. Rerun: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. No file outside the pull request's own folders and record is changed. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read OcneanuRigidity (main and #6725, #6785, #6810), PresentationsOfMonoidalCategories (main and #6810), BraidedFusionAndModularData (main, #6418 and #7707); nothing shared: PivotalSpherical owns pivotalization, traces, dimensions and ribbon compatibility, BraidedFusionAndModularData owns the finite-order theorem (now also over a general field) and consumes §§6.8 and 10.1. The three other open changes to this folder (#6759, #6810, #10191) merge cleanly with this head.

Source independence: changed passages only; no passage of the folder changed since `c6b93de`, so 0 new passages were compared (the previous review compared the pull request's 3 added passages with EGNO and HPT, none shared; EGNO carries all 5 added locators). Arrangement not compared again: no layer added, removed or reordered.

Research link: The new paragraph supplies braided equivariantization for the Anderson–Moore–Vafa finite-order argument, EGNO (2015), §§8.18 and 8.23. Its underlying spherical cover also supplies the characteristic-zero nonvanishing argument of Etingof–Nikshych–Ostrik (2005), Theorem 2.3 and Remark 3.1. These uses are stated in the README and the sources read.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

## Not verifiable

- The description's statements about other pull requests' heads (#7707 at `5c4a7a8`, the clean merge with a later `main`) and about the other folders of this pull request: outside this folder's review. The description as quoted is cut; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
