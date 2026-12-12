# Review of ZerosOfLFunctions (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 98 lines changed since `6f088b9`: four `*Needs:*` lines (1.6, 3.1, 5.6, 6.5) now name LFunctions before each of its layers, the module docstring of `Suggested.lean` places 8.4a, 8.5a, 8.7a and 9.1, and its header imports single modules; the generated status and progress files are those of `main`. No statement changed and there is no finding; the previous small correction is repaired. One small correction, not blocking: the new id 9.1 is also taken by an open revision that merges first, and the description does not say so. Nothing new is left for a human to decide.

## C01 — The id 9.1 is also added, for another subject, by the open revision that the description places before this pull request.

The description orders this folder "`ZerosOfLFunctions`: #4396 → **this pull request** → #5417". At its head, #4396 divides Layer 9 into `### 9.1 Certificates of zeros in rectangles`, `9.2`, `9.3` and `9.4`, while this head adds `### 9.1 Primitive Dirichlet characters: the completed and the uncompleted hypothesis` (README line 2826). A trial merge of the two heads conflicts in this README. In the stated order the section added here takes the next free id (9.5), and its citations follow: RiemannHypothesisStatementsAndConsequences line 683 and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions lines 242, 254, 1920 and 1958. The description says this for AlgebraicModuliForArithmeticGeometry §7.10.3 but not here, so a reader of "§9.1" in those roadmaps cannot tell that the number will move.

A sentence beside the one on §7.10.3 would do: "ZerosOfLFunctions §9.1 is also the id that #4396 gives the first section of that roadmap's Layer 9; the second to merge renumbers its addition and its citations." (#4628 and #4629 contain the head of #4396 and change this README no further, so they need no line of their own.)

## Questions for the author

- 8.5a and the References cite Ingham by chapter only ("Ingham, Chapter IV", line 2149). Is the statement Theorem 30 of that chapter, and on which page? I found no legal copy to give the locator myself. (Carried from the previous review; the text is unchanged.)

## Previous findings

- C01 — repaired: the docstring now ends "… 6.4a, Selberg's formula for `ζ'/ζ` (8.4a), the prime counts at `ℚ` under a zero-free half-plane (8.5a), the independence of primitive characters from the reciprocity dictionary (8.7a), and the equivalence … (9.1)."
- First question of the previous report — answered: the description, read in full this time, says "ZerosOfLFunctions gains §8.4a … §8.5a … §8.6a … §8.7a … and §9.1" and names the two declarations of §8.6a.
- The previous report had no finding (R) to carry.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 6.5 (changed *Needs:*; no statement changed) | `K = ℚ`: order of `ζ` at `1` and at `1 + it`, `t ≠ 0` | README: orders `−1` and `0`, neither positive; LFunctions §3.5 and Layer 7 state `−1` and `0`; `ζ` has a simple pole at 1, `ζ(1+it) ≠ 0` | holds |
| 5.6 (changed *Needs:*), `Λ₀(0) ≠ 0` from nonvanishing at `s = 1` | `χ₋₄`, `N = 4`, `W = 1` | `Λ(1) = Gammaℝ(2)·L(1) = (1/π)(π/4) = 1/4`; `Λ(0) = 4^{1/2}·Λ(1) = 1/2 ≠ 0` | holds |
| Docstring line on 9.1 | principal character mod 2 (not primitive) | 9.1 is stated for primitive `χ`; the docstring says "for a primitive Dirichlet character"; zeros `2πik/log 2` on `Re s = 0` show why | agrees |

The rows of the previous review, of `6f088b9`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | LFunctions Layers 3 and 5 (family comparisons) | yes | yes | Dedekind zeta in Layer 3, finite-order Hecke in Layer 5 |
| 3.1 | LFunctions Layer 3 `completedPartialZeta_eq_mellin`, `completedDedekindZeta_eq_sum_completedPartialZeta`, `continuousOn_mellinKernel`, `mellinKernel_inv`, `mellinKernel_sub_const_isBigO` | yes (§§3.3–3.5) | yes | Mellin form on `Re s > 1`, continuity, inversion, exponential approach to the constant |
| 3.1 | LFunctions Layer 6 `completedHeckeLFunction_eq_mellin`, `Grossencharacter.continuousOn_heckeMellinTotal`, `heckeMellinTotal_inv`, `heckeMellinTotal_sub_const_isBigO` | yes (§6.10 and the kernel section of Layer 6) | yes | the first name is also mentioned in Layer 5; it is proved in §6.10 |
| 5.6 | LFunctions Layers 3 and 5; Layer 7 `heckeLFunction_ne_zero_of_one_le_re` | yes (§7.1) | yes | nontrivial primitive `χ`, `Re s ≥ 1` |
| 6.5 | LFunctions Layer 7 `heckeLFunction_ne_zero_of_one_le_re`, `meromorphicOrderAt_dedekindZetaC_one_add` | yes | yes | order `0` at `1 + it`, `t ≠ 0` |
| 6.5 | LFunctions Layer 3 `meromorphicOrderAt_dedekindZetaC_one` | yes (§3.5) | yes | simple pole at 1 |
| 6.5 | LFunctions Layer 5 `completedHeckeLFunction_one_sub_eventuallyEq` | yes | yes | germ functional equation for every `ψ`, the trivial one included |

- Source locators checked against the text: 0; the changed passages carry none. Of the seeded sample only 5.6 falls in a changed passage, in its *Needs:* line.
- Tau Ceti declarations opened at the pin: `meromorphicOrderAt_dedekindZetaC_one` (`NumberTheory/LFunctions/DedekindZeta/Completed.lean`), `completedPartialZeta_eq_mellin` (`NumberTheory/LFunctions/DedekindZeta/CompletedPartialZeta.lean`).
- Cross-roadmap citations resolved: 13 names of LFunctions against its README at this head (unchanged from `main`), each in the layer now named; 5 citations of §9.1 from two other roadmaps of this pull request located for C01.
- Record: the folder differs from `main` in `README.md` and `Suggested.lean` only; no heading and no Lean declaration removed, 10 layers kept with their ids and titles.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 38 roadmaps, 167 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else; one Mathlib module and nine `TauCeti.*` modules imported, no `set_option`. No declaration changed, so the signatures stand as the previous sweep printed them.
- Trial merges: #4396, #4628 and #4629 each conflict with this head in this README; the last two contain the head of #4396 and add no change of their own to it.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, ExplicitZetaBounds, AnalyticNumberTheoryPartI and LFunctions as far as the changed lines bear on them; nothing shared. The change adds no object.

Source independence: changed passages only; 0 passages compared with 0 sources, the change adding no text taken from a source (four *Needs:* lines and a docstring sentence listing section titles of this README); largest share and contents as in the previous review, no layer being added, removed or reordered.

Research link: 8.6a is the explicit formula of Ihara (2006) and Ihara, Murty and Shimura (2009) for Euler–Kronecker constants and `L′/L(1, χ)`; 8.4a is Selberg's formula (Titchmarsh, Theorem 14.20) and 8.5a Ingham's theorem (1932). This rests on the README's references and on the roadmaps that cite these sections.

## Not verifiable

- Ingham, Chapter IV (8.5a): no legal copy; untouched by this change.
- Ihara (2006), Ihara–Murty–Shimura (2009), Titchmarsh Theorem 14.20, Davenport §§9, 12 and Lagarias–Montgomery–Odlyzko: as in the previous review; untouched by this change.
- The sampled sections other than 5.6 (0.3, 1.1, 2.1, 2.3, 2.5, 3.2, 3.5, 4.3, 4.4, 5.4, 5.6a, 8.4a, 8.5, 9.1) lie in text the change does not touch and were not checked against their sources again.

## Source issues

- none

## For the human reviewers

- The decision on published sections moving from the family to general roadmaps was applied: this folder states §§8.4a, 8.5a, 8.6a, 8.7a and 9.1, and each states what the family's citing passages name.
- Not tested: the sources with the largest share of the added sections (Ihara 2006; Ihara–Murty–Shimura 2009) and Titchmarsh, Ingham and Davenport could not be read; the wording of 8.4a, 8.5a, 8.6a and 9.1 was not compared with them.
