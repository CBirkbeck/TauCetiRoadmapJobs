# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The folder is unchanged since the review of `b41d2ab`; this round read the pull request's title and description against this head and found no sentence the head contradicts and no change to this folder that they leave unstated. Nothing is left for a human to decide in this folder.

## Previous findings

- none: the report on `b41d2ab` had no finding, small correction or format note (its one earlier point, C01, was recorded there as repaired, and the passage it concerned, §10.16, is unchanged).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6 automorphic induction, cuspidality by the pole count, citing AL.3.6.1 (text the description's first bullet covers) | `E/F` quadratic, `χ` a Hecke character of `E`, `π = AI(χ)` on `GL₂` | `L(s,π×π∨) = ζ_E(s)·L_E(s,χ/χ^σ)`: pole order at 1 is 1 if `χ≠χ^σ`, 2 if `χ=χ^σ`; AL.3.6.1 gives order 1 for cuspidal `π` | agree: cuspidal iff `χ≠χ^σ` | none |
| Layer 5 Dependencies, AL.3.6.2 for the functional equation used in §5.2 | `n=m=1`, trivial characters over `ℚ` | `Λ(s)=Γ_ℝ(s)ζ(s)=Λ(1−s)`, `ε=1`; AL.3.6.2 gives `Λ(s,π×π′)=ε·Λ(1−s,π∨×π′∨)` with `ε=1` | agree | none |
| Description: “Some supplier summaries still cite whole layers” | this README's ownership and contract entries | two entries cite `AL.1` whole (Tate normalization; local epsilon factors and Gauss sums); all `AL.3` citations of the changed passages name sections | sentence true at this head | none |

The rows of untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | Global Rankin–Selberg functional equation; on main and at this head |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | yes | Local Rankin–Selberg `L`-factor and local functional equation |
| §6 automorphic induction; Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | Pole at 1 of `Λ(s,π×π′∨)` iff `π≅π′`, unitary cuspidal, number field |
| §6 automorphic induction; Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1, AL.3.7.2 | yes | yes | Strong multiplicity one, cuspidal and isobaric |
| §10.16 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.5, AL.2.2.4 | yes | yes | As in the previous review; supplier text unchanged since `b41d2ab` |

- Change since `b41d2ab` in this folder: 0 lines. The supplier README AutomorphicLFunctionsAndLocalFactors is also unchanged since `b41d2ab`; the nine section ids checked (AL.2.2.4, AL.3.2.3, AL.3.3.2, AL.3.3.5, AL.3.6.1, AL.3.6.2, AL.3.7.1, AL.3.7.2, AL.3.9.7) are headings both on main and at this head.
- Files changed outside the folder since `b41d2ab`: four READMEs of the pull request's other listed folders and its fingerprint record; this README cites none of those four roadmaps. Against main the pull request changes nothing outside its listed folders and that record.
- Title and description: read against the 40-line change of this folder (citations narrowed from `AL.2`/`AL.3` to sections; no heading, layer or Lean declaration added or removed). The first bullet states it; the merge-order paragraph names #3027, whose head conflicts in this README. The two other open pull requests that change this README merge cleanly.
- Source locators checked: 0 new; none of the fifteen seeded targets lies in a changed passage. Library declarations opened: 0 (`Suggested.lean` declares nothing).
- Automatic checks: the worker reports that all passed. Run again here: `depcheck: 154 roadmaps, 815 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean exited 0 with no output. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: the earlier scope readings of IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII and AutomorphicSpectralTheory stand; nothing shared is added, and no id is dropped.

Source independence: changed passages only; the folder has no changed passage since `b41d2ab`, so 0 passages were compared; no layer was added, removed or reordered, and the earlier assessment stands.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time), so the kind recorded for this folder was not checked.
- The conflict with #3027 is taken from the overlap report; no trial merge was made.
- The description's bullets about other folders were read only where this folder relies on them; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
