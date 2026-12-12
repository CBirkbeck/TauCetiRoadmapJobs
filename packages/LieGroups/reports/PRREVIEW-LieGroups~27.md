# Review of LieGroups (pull request #5317 at 9a0f7e4)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `41262a7`: the branch has merged `main`, whose new §5.5 (integration on connected sources) takes that number, so the symplectic section this pull request adds is now §5.6, and §2.4 now records the Tau Ceti instance proving that `SU(2)` is simply connected in place of the `sorry` restatement. Both changes are correct, every reference to the renumbered section follows it, and the description states both. Accepted with no finding and no small correction; two format notes carried from the previous review remain, neither blocking. Nothing is left for the human reviewers.

## N01 — Seven names in code font in §§5.6 and 6.10 are declared nowhere

Carried, unchanged: `simplyConnectedSpace_specialUnitaryGroup`, `fundamentalGroup_unitaryGroup`, `maslovIndex_fundamentalGroup`, `universalCover_symplecticGroup`, `symplecticDoubleCover_unique`, `lieBracketNorm_eq_max_norm_root` and `lieBracketNorm_rankOne_of_longest` occur neither in `Suggested.lean` nor at the pins, so a reader who searches for them finds nothing and cannot tell a proposed name from a declaration. Say that they are proposed names, or declare the statable ones.

## N02 — The Dependencies paragraphs of Layers 5 and 6 do not list what the new units use

Carried, unchanged: Layer 5's paragraph (line 1081) lacks the inputs of §5.6 (the real symplectic group and its Maslov index, the circle degree, the special-unitary sphere fibration, the polar deformation, §2.3); Layer 6's (line 1495) lacks `QuadraticMap.lieBracketNorm` and §1.3.

## Previous findings

The previous review (of `41262a7`) raised no finding (no R item). Its other remarks:

- C01 (the description's list of changed files) — repaired: it now reads "README files (7), the `Suggested.lean` of SchurWeyl and of LieGroups, and the module docstrings of the `Suggested.lean` of TensorProductCombinatorics … and of YangMillsConnectionsAndCaloricGauge", which is the eleven files the head changes.
- C02 (`simplyConnectedSpace_SU2`) — repaired: the `sorry` restatement is gone from `Suggested.lean`; §2.4 keeps its statement in words and carries "*In Tau Ceti:* `Matrix.instSimplyConnectedSpaceSpecialUnitaryGroupFinTwoComplex`"; the module docstring lists it among the headlines the library proves.
- N01 — not repaired (N01 above).
- N02 — not repaired (N02 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §2.4, `SU(2)` simply connected, now recorded by the Tau Ceti instance | `(a, b) = (0, 1)`; controls `SO(3)`, `U(1)` | matrix `[[0, −1], [1, 0]]`, `det = 0·0 − (−1)(1) = 1`; `π₁(SO(3))` of order 2, `π₁(U(1)) = ℤ`; instance type is `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin 2) ℂ)` | README statement = instance statement |
| §5.5 (from `main`), `f = lieMap φ` iff the lift kills `ker p` | `G = G' = Circle`, `f = c`; `G = SO(3)`, `G' = SU(2)`, `f = id`; `G = ℤ/2` (not connected), `G' = {±1}` | lift `x ↦ e^{icx}` on `2πℤ`: `e^{2πic} = 1` iff `c ∈ ℤ`; lift `id` sends `−1 ↦ −1 ≠ 1`, no `φ`; `f = 0` is `lieMap` of two homomorphisms | holds; connectedness needed for uniqueness |
| §5.1 Check after the merge | `G = Circle`, `p(x) = e^{ix}` | `ker p = 2πℤ ≅ ℤ` | holds |
| §5.6 (renumbered, text unchanged), Check `r = 1` | `SL₂(ℝ) = U/2ℤ` | `ker p = 2ℤ`, `⟨z²⟩ = 4ℤ`, `G̃₂ = U/4ℤ`, kernel `2ℤ/4ℤ` of order 2 | holds |
| Title, "Close 11 declared supplier gaps" | description's own counts | `6` citations `+ 5` against PDE | `11 = 11` |

The rows for the untouched statements stand as in the previous review, of `41262a7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.2 *Needs:* (line 2168, changed by the merge of `main`) | CotangentLagrangian §§2.0–2.1 | yes: "2.0 Elementary matrix polar package", "2.1 Compact intersections and group applications" | yes: the matrix polar decomposition and its group applications | `main`'s own text |
| Downstream consumers (line 2366) | SymplecticReidemeisterTorsionModSquares §8.1 | yes (line 1100) | yes for what §5.6 states; it cites LieGroups Layer 5 and keeps its token, as the description says | consumer sentence, renumbered to §5.6 |
| Downstream consumers (line 2366) | YangMillsConnectionsAndCaloricGauge §7.7 | yes, at this head (line 1355; its *Needs:* names LieGroups §6.6 and §6.10) | yes | unchanged |

- Renumbering: `§5.5`/`§5.6` occur at lines 836, 958, 971, 2367, 2375 and 2377 of the README, each pointing at the right section; no other roadmap in the tree cites LieGroups §5.5 or §5.6; sibling heads read (two) carry `main`'s §5.5 at the same place.
- Source locators checked against the text: 3, all in §5.5 (kirillov2008 line 216, Thm. 2.5; line 1113, Thm. 3.38; lines 1523–1527, the paragraph after Thm. 4.3): each supports the statement.
- Library declarations opened: 1 (`Matrix.instSimplyConnectedSpaceSpecialUnitaryGroupFinTwoComplex`, `TauCeti/Topology/Algebra/Quaternion/Unitary.lean`); the pins are unchanged since `41262a7`.
- Description claims checked against the head: the file list (11 files), the §2.4 note, the §5.6 paragraph, the units table, the title's count; none wrong.
- Record: 11 layers at the merge base (`c62fffa`), none removed or retitled; 2 headings added (§5.6, §6.10), at the ends of Layers 5 and 6; 1 Lean declaration removed (the one the library proves), stated in the description.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders; the head merges cleanly with `main`.
- Elaboration of `Suggested.lean`: exit 0, 25 warnings, each `declaration uses sorry`, nothing else; no `set_option`.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and CotangentLagrangian (main); nothing shared: none owns the fundamental groups of `SU(r)`, `U(r)`, `Sp_{2r}(ℝ)`, the connected double cover, or the bracket constant. No id this pull request adds is added by another open pull request now that `main` holds §5.5.

Source independence: changed passages only: 3 passages compared with 1 source (kirillov2008), none shared; largest shares kirillov2008 and knapp2002, as the previous reviews counted; no layer added, removed or reordered, so contents not compared.

Research link: §6.10 is the identity `γ₀ = |α|` for a highest root that Oh–Tataru (Lemma 6.4) use for the Yang–Mills ground-state energy (YangMills §7.7); §5.6 serves the symplectic torsion of SymplecticReidemeisterTorsionModSquares §8.1. Rests on those READMEs and on OhTataru-TopClass, as the previous review read it.

## Not verifiable

- §2.4's source line (Hall, Chs. 2–5): hall2015 is recorded as uncertified and was not read; the statement itself is the pinned instance.
- Seeded sample: of the fifteen targets only §2.4 lies in a changed passage, and §4.3 is cited by one (§5.5, checked above); the locators of the other thirteen (§§0.3, 1.4, 2.2, 2.3, 4.1, 4.4, 6.7, 7.1, 7.6, 7.7, 7.11, 8.4, 8.6) were not rechecked in this round.
- The description's sentences on the other six folders were checked only for their counts; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
