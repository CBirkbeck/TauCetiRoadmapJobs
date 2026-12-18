# Review of EtaleDualityAndPerverseSheaves (pull request #6701 at 74160cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `11b3c3e`, and of the title and description against this head. The three small corrections of the previous review are repaired: the two §8.1 similitude theorems that the pinned Tau Ceti proves are gone from `Suggested.lean` (with the sentences that named them), the route of §7.6 speaks of the alternating trace, and the description states the five dropped statements. Accepted with no finding; one small correction (the description still says this folder's files are byte-identical to #3027's) and three carried format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description says this folder's two files are byte-identical to their versions in #3027, and they no longer are

The description says "The text of the 15 files is carried from #3027. Apart from the READMEs named next, each is byte-identical to its version there", and the list that follows does not name EtaleDualityAndPerverseSheaves. That was true at the head the previous review read; the repairs made since changed both files. Against the head of #3027 (`5181fd7`), `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md` differs in 4 lines (the overview sentence on `Suggested.lean`, the two lines of the §7.6 route, the sentence of §8.1 that named the Lean statements) and `Suggested.lean` in 47 (the two `form_similitude_det_*` theorems and the module docstring). A reader who relies on the sentence expects #3027 to merge over this folder without conflict; it will conflict in these passages.

One sentence after the others of that paragraph would do, for example: "EtaleDualityAndPerverseSheaves' README and `Suggested.lean` differ as well: `Suggested.lean` does not restate §8.1's two similitude theorems, which Tau Ceti proves, and the README no longer names them and writes 'alternating trace' in the route of §7.6; merging `main` into #3027 once this part is merged keeps this part's text."

## N01 — §2.1's item (iii) is named by a generated instance name that no source file contains

Carried. `CategoryTheory.Triangulated.TStructure.instIsTriangulatedClosed₂Heart_tauCeti` (README line 1312) is the generated name of an anonymous instance in Tau Ceti's `CategoryTheory/Triangulated/TStructure/Heart.lean`; a reader who searches the source finds nothing. Describing it as that instance, with its file, would serve better.

## N02 — Untouched text: README §6.5, line 7019

Carried. The bullet naming EndoscopicTransferAndUnitaryTraceComparison and AutomorphicGaloisRepresentationsPartII stands under **Checks.** but checks nothing, and its label "contracting-hecke-trace-formula" matches no heading of that roadmap. It would sit better under `## Downstream consumers`, without the label.

## N03 — §7.6, and EtaleCohomologyFoundations §§F.2.5a and F.10.4a which it cites, are added by #3027 as well

Carried. Both pull requests add these ids; the second to merge renumbers its addition and its citations, or, as the description says, #3027 drops them when `main` is merged there. Nothing changes in this folder.

## Previous findings

The previous review (at `11b3c3e`) raised no finding. Its small corrections and format notes:

- C01 — repaired: `Suggested.lean` no longer declares `form_similitude_det_alt` or `form_similitude_det_symm`; its docstring says the similitude signs of §8.1 "are proved in the pinned Tau Ceti … and are not restated here"; §8.1 keeps its statement and its *In Tau Ceti:* line.
- C02 — repaired: "The alternating trace of `(g⁻¹)^*` is the complex conjugate of the alternating trace of `g^*` under any embedding `ℚ̄_ℓ → ℂ`, and the latter is rational" (§7.6, lines 7470–7471).
- C03 — repaired: the description now says the folder "drops from `Suggested.lean` the five statements the pinned Tau Ceti proves" and names the §§0.1, 2.1, 8.1, 8.2 declarations and the pin update. The repair of C01 made another sentence of the description stale (C01 above).
- N01, N02, N03 — not repaired: carried above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.6 route, `Lef(g) = Lef(g⁻¹)` as reworded | finite-order `g^*`, eigenvalues `ζ_j` in degrees `i_j`; inversion on `𝔾_m` | `Σ(−1)^{i_j} ζ_j⁻¹ = conj(Σ(−1)^{i_j} ζ_j)`; rational, so equal. `𝔾_m`: `−(−1) + 1 = 2` for `g` and `g⁻¹ = g` | true for the alternating sum; no degreewise rationality claimed now | none |
| §8.1 formSimilitudeDeterminant against its *In Tau Ceti:* line | `V = F`, `B = xy`, `φ = −1`, `c = 1`, `s = 1`; hyperbolic plane, `φ = diag(a, c/a)` | rank 1: `m_− = 1`, `m_+ = 0`, `det = −1 = (−1)^1·1^1 = (−1)^{1−0}`; alternating plane: `det = c = c^{2/2}`, `b = 2` even | (a)–(c) hold; all eight named theorems are in Tau Ceti at the pin (`LinearAlgebra/Determinant/Basic.lean`, `BilinearForm/SymplecticBasis.lean`, `BilinearForm/Similitude.lean`) | none |
| Overview line 21 and module docstring against `Suggested.lean` | declarations at this head | file declares `SimpleSubquotientsIn`, `exists_unique_torsion_subobject` (§5.4), `frobPoly`, `poincareReciprocityExport` (§8.2); README names exactly these | agree | none |
| §8.2 `poincareReciprocityExport` (cited by the changed docstring) | `d = 0`, `H 0 = E`, `F 0 = a`, symmetric perfect form | similitude forces `a² = 1`; `det = a`, `m_{−1} ∈ {0,1}`: `(−1)^{m} = a`; `Δ² = a² = 1 = q^0`; `0·χ` even | holds on the instance; statement untouched | none |

The rows of the previous review for the untouched statements stand as in that review, of `11b3c3e`.

- Diff since `11b3c3e`: 55 lines, all read; it adds no section, target or source, and removes no README statement. The seeded sample falls in no changed passage (§§2.1, 2.5, 2.10, 3.4, 3.5, 3.7, 4.5, 5.1, 5.4, 5.5, 5.6, 5.7, 5.9, 6.2, 6.5 are untouched; the docstring's mention of §5.4 matches the kept theorem). No changed passage cites another roadmap, so no citation table is owed; the Dependencies of Layer 7 and §8.1's use of DeligneWeightsAndPurity §0.16 are unchanged.
- Library declarations opened at the pin: 8 (the names of §8.1's *In Tau Ceti:* line), each found as a `theorem` in the pinned Tau Ceti.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 62 and 91), no error; no `set_option`, no sorried data. `#check` types of the four declarations read: the section binder flagged as possibly dropped (`[Category C]`) is present in both.
- Dependency check: `depcheck: 41 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed; none set aside.
- Record: against the merge base `ecfde0d` the head removes or retitles no layer, heading or item; one heading added (§7.6). The five Lean declarations removed are statements the pinned Tau Ceti proves, each named in its README item.
- Description against the head: title count (45 sections, eight roadmaps: 22 + 14 + 2 + 2 + 2 + 1 + 1 + 1), "15 files", "five `Suggested.lean` files", and this folder's bullet are true; the byte-identity sentence is not (C01). No file outside the pull request's ten folders changes.
- Head of the pull request at the time of writing: `74160cd`.

Overlap check: read EtaleCohomologyFoundations (at this head), LefschetzPencilsAndVanishingCycles and FourierDeligneTransform scope as in the previous review; the change touches no ownership. #3027 adds §7.6 too and conflicts in this folder's two files (C01, N03); #6792 and #5417 merge cleanly. Nothing shared.

Source independence: changed passages only. 1 passage compared with 2 sources (the reworded sentence of the §7.6 route with Dudas–Michel Cor. 13.2 and Serre-1977 Prop. 1), none shared. Largest share [BBD-1982], 79 of 744 bracketed citations, as in the previous review. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: §7.6 states the Lefschetz-number theory of Deligne and Lusztig (1976: integrality, Jordan formula, connected groups), as presented by Serre (1977) and Illusie–Zheng (2013); DeligneLusztigTheory Layer 1 uses it for `R_T^G(θ)` and Green functions. Rests on the README and on Serre-1977 §2.

Scope: mainstream mathematics — the added §7.6 states results of Deligne–Lusztig, Ann. of Math. 103 (1976) (venue read from Serre's and Illusie–Zheng's bibliographies), Serre, Séminaire Bourbaki exp. 487, 1977 (Numdam header read), and Illusie–Zheng, IMRN 2013 (arXiv v3 read; venue from the README). No cited work is the pull request author's.

## Not verifiable

- [Deligne-Lusztig-1976]: paywalled, not in the sources cache; as in the previous review, its numbering is corroborated by Serre-1977 and Illusie–Zheng. The change cites nothing new from it.

## Source issues

- none

## For the human reviewers

- none
