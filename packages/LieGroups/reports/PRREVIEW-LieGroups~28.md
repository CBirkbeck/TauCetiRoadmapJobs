# Review of LieGroups (pull request #5317 at 3c6d6ec)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `9a0f7e4`: the branch has merged `main` again, and the only change in the folder is `main`'s own, the *Needs:* line of §7.5 now citing CotangentLagrangian §2.0 where it cited the former id C2.0. The citation resolves and states what §7.5 uses, and nothing in the description is made wrong by it. Accepted with no finding and no small correction; the two format notes of the previous review remain, neither blocking. Nothing is left for the human reviewers.

## N01 — Seven names in code font in §§5.6 and 6.10 are declared nowhere

Carried, unchanged: `simplyConnectedSpace_specialUnitaryGroup`, `fundamentalGroup_unitaryGroup`, `maslovIndex_fundamentalGroup`, `universalCover_symplecticGroup`, `symplecticDoubleCover_unique`, `lieBracketNorm_eq_max_norm_root` and `lieBracketNorm_rankOne_of_longest` occur neither in `Suggested.lean` nor at the pins, so a reader who searches for them finds nothing and cannot tell a proposed name from a declaration. Say that they are proposed names, or declare the statable ones.

## N02 — The Dependencies paragraphs of Layers 5 and 6 do not list what the new units use

Carried, unchanged: Layer 5's paragraph (line 1081) lacks the inputs of §5.6 (the real symplectic group and its Maslov index, the circle degree, the special-unitary sphere fibration, the polar deformation, §2.3); Layer 6's (line 1495) lacks `QuadraticMap.lieBracketNorm` and §1.3.

## Previous findings

The previous review (of `9a0f7e4`) raised no finding (no R item) and no small correction. Its other remarks:

- N01 — not repaired (N01 above).
- N02 — not repaired (N02 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §7.5, the ambient polar decomposition its changed *Needs:* line cites (CotangentLagrangian §2.0) | `A = [[0, −2], [1/2, 0]]` (§2.0's Check); `G = Circle`, `z = −2` (§7.5's Check) | `AAᵀ = diag(4, 1/4)`, `P = diag(2, 1/2)`, `U = P⁻¹A = [[0, −1], [1, 0]]`, `UᵀU = I`; `−2 = 2 · (−1)`, `P = U(1) · ℝ_{>0} = ℂˣ` | holds; §2.0 gives the unitary–positive factorisation and logarithm §7.5 uses |
| §7.5 Check, `G = SO(3)` | defining representation | `π₁(SO(3)) = ℤ/2 = π₁(SO₃(ℂ))`, as the polar retraction `K × 𝔨` requires | holds |

The rows for the untouched statements stand as in the previous review, of `9a0f7e4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.5 *Needs:* (line 1656, changed by the merge of `main`) | CotangentLagrangian §2.0 | yes: "2.0 Elementary matrix polar package" (line 241 of its README) | yes: unique `A = PU`, the Hermitian logarithm inverse to the exponential, smoothness of both factors, over ℂ as §7.5 needs | `main`'s own text; the line is identical on `main` |
| §7.5 *Needs:* (same line, unchanged items) | CompactGroups §§1.2, 5.2 | as in the previous reviews | as in the previous reviews | not changed by this head |

- The change: one line, identical to `main`'s line 1507; the pull request's own diff against `main` does not touch it. The other mentions of the former ids (C2.0, C2.1 at lines 1645, 2154, 2159, 2312, 2433) are `main`'s text too and resolve through CotangentLagrangian's former-numbering paragraph (C2.0 → §2.0, C2.1 → §2.1).
- Library declarations opened: 3 (`Matrix.GeneralLinearGroup.cartanHomeomorph`, `TauCeti/Analysis/Matrix/Cartan/Basic.lean`; `Matrix.GeneralLinearGroup.existsUnique_posDef_mul_unitary`, `TauCeti/Analysis/Matrix/Polar.lean`; `Matrix.contDiffOn_cfc_log`, `TauCeti/Analysis/Matrix/Exponential/Log.lean`).
- Source locators checked against the text: 0; the changed line carries none, and §7.5's source line (Bump, Parts I–III) is uncertified.
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added (§5.6, §6.10), 1 Lean declaration removed (the one the library proves), all stated in the description, as before.
- Description checked against this head: the LieGroups sentences (§2.4 note, §5.6 paragraph, units table, file list of 11 files, the shared-folder line naming #6810) all still hold; the pull request's diff against `main` is the same 11 files.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders; #6810, the other open pull request changing this folder, merges cleanly with this head.
- Elaboration of `Suggested.lean`: exit 0, 25 warnings, each `declaration uses sorry`, nothing else; no `set_option`. The file is unchanged since `9a0f7e4`.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and CotangentLagrangian (main); nothing shared: the matrix polar package is CotangentLagrangian §2.0's and §7.5 cites it; none owns the fundamental groups of `SU(r)`, `U(r)`, `Sp_{2r}(ℝ)`, the connected double cover, or the bracket constant.

Source independence: changed passages only: 1 passage (a *Needs:* line, no prose) compared with 0 sources, none shared; largest shares kirillov2008 and knapp2002, as the previous reviews counted; no layer added, removed or reordered, so contents not compared.

Research link: §6.10 is the identity `γ₀ = |α|` for a highest root that Oh–Tataru (Lemma 6.4) use for the Yang–Mills ground-state energy (YangMills §7.7); §5.6 serves the symplectic torsion of SymplecticReidemeisterTorsionModSquares §8.1. Rests on those READMEs and on OhTataru-TopClass, as the previous review read it.

## Not verifiable

- §7.5's source line (Bump, Parts I–III): bump2013 is recorded as uncertified and was not read.
- Seeded sample: none of the fifteen targets (§§0.4, 1.1, 2.1, 3.1, 3.2, 4.1, 4.3, 5.1, 6.8, 6.10, 7.4, 7.10, 8.4, 9.4, 9.5) lies in the changed line or cites it; their locators were not rechecked in this round.
- The description's sentences on the other six folders were not rechecked; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
