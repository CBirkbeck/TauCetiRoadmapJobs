# Review of PadicLocalLanglandsForGL2Qp (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `a7c9b7b`. Accepted: the change narrows five citations of NoncommutativeAndEquivariantIwasawa §F.6 to §§F.6.3–F.6.4 and widens the base field of two paragraphs of §0.2 from finite `K/ℚ_p` to perfect residue field, keeping finite residue field for the Weil comparison; the cited sections state what is taken from them at this head, and Berger and Brinon–Conrad prove the differential-period statements at that generality. No finding; one small correction (the term "general p-adic field" is not defined in this README) and no format note. Nothing is left for a human to decide.

## C01 — "General p-adic field" is used in §0.2 without a definition, and its usual meaning is the one the change moves away from

In §0.2 the two new opening sentences (README lines 91–95: "potentially semistable periods over general p-adic fields" and "Over a general p-adic field construct `D_dif^+(V)`…") rely on a term this README never defines. Many readers take "p-adic field" to mean a finite extension of `ℚ_p`; with that reading the next sentence, "The Weil normalization comparison in this paragraph uses finite residue field", restricts nothing, and the widening the paragraph is meant to state is lost. The intended meaning is the supplier's: NoncommutativeAndEquivariantIwasawa §F.6 opens by defining a p-adic field as a complete discretely valued field of mixed characteristic with perfect residue field, and the first paragraph of §0.2 here already spells that class out in full without naming it.

The smallest change: name the class where §0.2 first states it ("…with perfect residue field of characteristic `p` (a p-adic field below)"), or replace the two occurrences by "the field `K` of the first paragraph".

## Previous findings

- The previous report (accepted, of pull request #4656) carried no finding, small correction or format note. Nothing to carry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2: semistabilization and `D_pst` over perfect-residue `K`, from §§F.6.3–F.6.4 | Supplier text at this head | F.6.3 proves de Rham ⇔ potentially semistable "over every p-adic field"; F.6.4 builds `D_pst` for every such `K` | Supplier states both at the cited generality | none |
| §0.2: the Weil comparison needs finite residue field | `K=ℚ_p`; `k` algebraically closed | `ℚ_p`: `f=1`, `r(w)=w_Dφ^(−d)`, `rN_pr⁻¹=φ^(−d)N_pφ^d=p^dN_p`. `k=k̄`: no Frobenius, `q_K` infinite, `r` undefined | Restriction is needed and matches F.6.4 ("for finite residue field also construct…") | none |
| §0.2: `N_K=e_KN_p` transport (unchanged Check, now under the new paragraph) | `e_K=1`, `e_K=2`, ramified quadratic extension | `e=1`: `N_K=N_p`; `e=2`: `N_p=N_K/2`; extension: `N_K→2N_K`, `e→4`, `N_p` unchanged | Agrees with the README Check and with F.6.4's Tate-curve Check (`5`, `5/2`; `10`, `5/2`) | none |
| §0.2: de Rham ⇔ full horizontal basis of `D_dif`, over perfect-residue `K` | `ℚ_p(1)`; a character of Sen weight `s∉ℤ` | `ℚ_p(1)`: `γ(t⁻¹e)=χ⁻¹χ·t⁻¹e`, fixed, rank 1. Weight `s`: `t^ke` has weight `s+k≠0`, no horizontal vector | Criterion separates the two; Brinon–Conrad Def. 1.3.1 takes perfect residue field, Prop. 15.4.15 as cited | none |
| §0.2: `D_cris(V)=(D_rig(V)[1/t])^Γ` over perfect-residue `K` | `ℚ_p(1)` with and without inverting `t` | With `t⁻¹`: `t⁻¹e`, `φ=p⁻¹`, Γ-fixed, rank 1. Without: invariants of `χ`-twist are 0, rank 0≠1 | Inversion of `t` is needed; Berger Theorem 0.2 states both identities for perfect `k` | none |
| §4.1: `WD(V)` from `D_pst(V)` by §§F.6.3–F.6.4 | `V` over `ℚ_p` (finite residue field), `ℚ_p(r)` | F.6.4 Check: crystalline Frobenius `p^(−r)`, arithmetic Weil Frobenius `p^r`, `N_p=0`; README §0.2 Check for `χ`: `φ=p⁻¹`, jump `−1` | Same values at `r=1`; monodromy theorem is in F.6.3, recipe in F.6.4 | none |
| Scope-table row and supplier contract citing §§F.6.3–F.6.4 | Supplier headings | F.6 has subsections F.6.1–F.6.4; F.6.3 "Embedded differential lattice and semistabilization", F.6.4 "Potentially semistable periods and Weil realization" | Both ids exist with the cited subjects | none |

- Source locators checked against the text: 5 (BERGER02 standing hypothesis, Theorems 0.2 and 0.4, §5.3; BC09 Definition 1.3.1, Theorem 9.3.5, Definition 15.4.14 and Proposition 15.4.15, printed p. 285).
- Cross-roadmap citations resolved at this head: the 5 changed citations of NoncommutativeAndEquivariantIwasawa §§F.6.3–F.6.4 (both subsections read in full); PhiGammaModulesAndIwasawaCohomology §5.6a (stated for a p-adic field with perfect residue field) and §1.0; the unchanged citation of §F.6 in §4.1a for the Bloch–Kato exponential still resolves (the period-sequence paragraph of §F.6).
- Record: no heading, layer or Lean declaration removed, added or retitled; 7 layers at the merge base and at the head.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage (the changed line of §4.1 alters a citation only, and §§1.7 and 4.2 depend on no altered statement). Downstream use: not rerun (review of a change; no headline statement changed).
- Changes outside the folder: 19 files, all under roadmap folders that have their own review; nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line. All five suppliers named in the changed lines are on main.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 107 and 146), nothing else; the file is unchanged, so signatures and the one-tactic probe stand as before. The name `SmoothTorsion.finiteLength_of_finitelyGenerated_admissible` reported as found nowhere is declared in `Suggested.lean` at line 146.
- Pull request's text: 6 sentences bearing on this folder checked (semistabilization and potentially semistable periods on the general base; the classical Weil–Deligne recipe keeping its domain; consumers citing the general constructions); none contradicted by the head. No section or declaration is removed and no supplier added or dropped, so nothing is left unstated.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, ModpRepresentationsOfGL2OverLocalFields; nothing shared. `D_dif`, the Sen operator and the horizontal-basis criterion stay owned by §0.2 here: PadicHodgeTheory §4.4 at this head imports them and states that it constructs none again. One other open pull request changes this folder (a pin bump); the two merge cleanly.

Source independence: changed passages only; 4 passages compared with 2 sources (BERGER02, BC09), none shared; largest share COLMEZ10, 32 of 139 reference links, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds Colmez's p-adic local Langlands correspondence for `GL₂(ℚ_p)` (Colmez 2010), with Berger–Breuil's unitary completions, Paškūnas's blocks and Breuil–Mézard results and Kisin's multiplicity inequality; these feed completed-cohomology local–global compatibility. Rests on the README's summary and reference list.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver reports the Lean name of README line 545 as found nowhere, although `Suggested.lean` declares it in the namespace `SmoothTorsion`.

## Source issues

- none

## For the human reviewers

- none
