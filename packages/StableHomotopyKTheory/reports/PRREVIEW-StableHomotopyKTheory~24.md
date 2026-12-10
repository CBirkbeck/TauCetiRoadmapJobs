# Review of StableHomotopyKTheory (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `fac0236`: the folder is accepted. The change is the merge of `main`, which brought the generated `PROGRESS.md` and `STATUS.md` of this folder; `README.md` and `Suggested.lean` are the same as at `fac0236`, and against `main` the folder still differs only by §7.35, its three list sentences and the three `continuous_subtypeVal` lines. No finding; one small correction, carried from the previous review, on a misplaced locator in untouched §7.23; no format note; nothing is left for a human to decide.

## C01 — Untouched text: `README.md` §7.23 (line 2583) cites W IV Exercise 3.7 for the spectral sequence of a filtered spectrum, but that exercise treats another object

A reader who looks up the locator for the construction of §7.23 finds the wrong thing. W IV Exercise 3.7 (p. IV.34; WeibelKbookIV line 1616) builds, for a cofibred functor F:C→D, a first-quadrant double complex whose row filtration gives `E²_pq = H_p(D; H_q F⁻¹) ⇒ H_*(C; ℤ)`; it says nothing about filtered spectra. §2.30 (line 835) cites it for exactly that sequence. The HA locators in the same parenthesis are the ones that belong to §7.23. A separate pull request could drop "W IV Exercise 3.7, p. IV.34" from §7.23, or say that it is the category-homology analogue. This pull request did not write the line and is not asked to change it.

## Previous findings

- The previous review, of `fac0236`, had no finding (no R item). Its one small correction, C01 on the W IV locator of §7.23, concerns untouched text and stands as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| §4.3 Check (cited by the changed `STATUS.md` frontier): no natural transformation from the unit to id⊗swap for objects n, automorphisms GLₙ(ℤ) | η at (1,1), class of (α,β) modulo GL₂(ℤ), γ=βα⁻¹; naturality along (0,0)→(1,1), then along the automorphism (−1,1) | first forces γ=1; second needs diag(1,−1)·γ·diag(−1,1)=γ, i.e. diagonal entries of γ zero; γ=1 has diagonal 1 | no such η; Check true (the automorphism alone would allow γ antidiagonal, so both steps are needed, as stated) |
| §7.35 Check 1 (the pull request's change against `main`), C₂ acting on ℤ by sign | periodic resolution tensored with ℤ⁻ | d₁=2, d₂=0, d₃=2: H_n = ℤ/2, 0, ℤ/2, 0 for n=0..3; untwisted: ℤ, ℤ/2, 0, ℤ/2 | as stated; coinvariant edge ℤ/2 |
| `Suggested.lean`, all 24 declarations | elaboration at this head | exit 0, 11 `sorry` warnings (lines 84, 93, 111, 166, 175, 182, 192, 203, 221, 238, 268), no other message | unchanged since `fac0236` |

The rows of the previous review for untouched statements stand as in the previous review, of `fac0236`.

Supplier citations of changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (none) | — | — | — | the change since `fac0236` touches no section of `README.md`; the §7.35 rows of the previous review stand: BordismFormalGroups' folder is identical at both heads, GeneralizedCohomology's differs only in its generated `PROGRESS.md` and `STATUS.md` |

- Change since `fac0236`: `PROGRESS.md` (+7) and `STATUS.md` (36 lines), both generated and identical to `main`'s at the merge base `428e90c`; `git diff fac0236 HEAD` is empty for `README.md` and `Suggested.lean`.
- Folder against `main` (three-dot and two-dot agree): `README.md` +20/−3, `Suggested.lean` +3/−3; headings removed 0, added 1 (§7.35); 7 layers at the merge base and at the head, none removed, retitled or added.
- Seeded sample: none of the fifteen targets lies in changed text. Source locators read against the text: 1 (W IV Exercise 3.7, p. IV.34, WeibelKbookIV lines 1616–1622, for C01).
- Library at the pins: the pins are unchanged since `fac0236` (`lake-manifest.json` identical). The four README names the citation tool lists as found nowhere (`IsAcyclicMap.iff_homology`, `IsPlusConstruction.nonempty_piTwoEquiv`, `IsPlusConstruction.fiber_universalCentralExtension`, `IsPlusConstruction.hSpaceRecognition`) are declared in `Suggested.lean` at lines 166, 192, 203, 221.
- Cross-roadmap citations: none found nowhere; ArithmeticKTheory §3.5 still cites §7.35 (lines 1118, 1131), README unchanged since `fac0236`.
- Dependency check: `depcheck: 33 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed at this head (one note about `import Mathlib`, never a remark).
- Pull request text: its sentences on this folder (§7.35 in the table of new sections; `continuous_subtypeVal` in five continuity proofs across this file and AlgebraicTopologyPartII's, "no statement changes") agree with the head; the merge of `main` changes nothing they describe.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; homotopy orbits of finite-group actions are owned by BordismFormalGroups F6.5 and cited here, the homotopy-orbit spectral sequence is owned here only; nothing else shared. No open pull request drops an id this README cites, none conflicts with this pull request in this folder, and the one id two pull requests add twice (DiophantineApproximationAndTranscendence §5.8) is not in this folder.

Source independence: changed passages only: the change since `fac0236` adds no prose of the roadmap (two generated files), so 0 new passages; the previous comparison stands (5 passages with 1 source, none shared); largest share WeibelKbookIV, about 115 of some 310 locators; contents not compared (the change adds, removes or reorders no layer).

Research link: Layers 1–6 are the homotopy foundations of Quillen's (1973) and Waldhausen's (1985) K-theory, and Layer 7 reaches Burklund's Eₙ-structures on Moore spectra (2022); §7.35 is what ArithmeticKTheory §3.5 uses for finite generation of Grothendieck–Witt groups of number rings (Calmès et al., Hermitian K-theory III, Cor. 2.3.18). Rests on the two READMEs.

## Not verifiable

- Lurie, *Higher Algebra*, Prop. 1.2.2.14 (pp. 52–53), the locator of untouched §7.24 on which §7.35's convergence rests: the text is not among the sources held for this roadmap. Unchanged since the previous review, which checked the convergence step directly.
- `STATUS.md` names Tau Ceti declarations (the symmetric monoidal structure on S⁻¹S) of a library commit later than the pin; the file is generated on `main` and is not this pull request's text, so it was not checked against the pin.

## Source issues

- none

## For the human reviewers

- none
