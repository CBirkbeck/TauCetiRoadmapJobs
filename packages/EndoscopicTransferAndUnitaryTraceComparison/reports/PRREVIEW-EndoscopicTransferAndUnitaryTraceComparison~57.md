# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The folder has not changed since the previous review of this same head; this round read the pull request's title and description against this head and against the folder's 40-line change, and found no sentence the head contradicts and no change to this folder that they leave unstated. Nothing is left for a human to decide in this folder.

## Previous findings

- none: the previous report on `26b4db1` had no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.26 automorphic induction: cuspidality by the pole count, citing AL.3.6.1 | `E/F` quadratic, `χ` a unitary Hecke character of `E`, `π = AI(χ)` on `GL₂` | `L(s,π×π∨) = ζ_E(s)·L_E(s,χ/χ^σ)`: pole order at 1 is 1 if `χ≠χ^σ`, 2 if `χ=χ^σ`; AL.3.6.1: simple pole iff cuspidal | agree: cuspidal iff `χ≠χ^σ` | none |
| §6.26 uniqueness, citing AL.3.7.1 and AL.3.7.2 | `GL₂`, `χ₁⊞χ₂` against `χ₁′⊞χ₂′` with equal Satake multisets almost everywhere | pole order at 1 of `L^S(s,π×χ₁⁻¹)`: `1+[χ₂=χ₁]` on the left, `[χ₁′=χ₁]+[χ₂′=χ₁]` on the right; equality forces equal multisets | agree with AL.3.7.2 (multiset with multiplicities) | none |
| §10.16 conductor input, citing AL.3.3.5 and AL.2.2.4 | `n=1`; ramified `χ∘det` on `GL₂(F)`; a supercuspidal of `GLₙ` | `n=1`: `c` = character conductor; `χ∘det`: `diag(u,1)` acts by `χ(u)≠1`, no `K₁(P^m)`-vector (nongeneric); supercuspidal is generic, so `c` exists | AL.3.3.5's genericity hypothesis covers the use | none |
| Description: “Some supplier summaries still cite whole layers” | this README's ownership and contract entries | whole-layer citations remaining: `AL.1` (three entries), `AL.2` and `AL.4` (one contract entry); every `AL.3` citation of a changed passage names sections | sentence true at this head | none |

The rows of untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | The global Rankin–Selberg functional equation; heading on main and at this head |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | yes | Local Rankin–Selberg `L`-factor; local functional equation |
| §6.26; Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | `Λ(s,π×π′∨)` has a pole at 1 iff `π≅π′`; unitary cuspidal, number field |
| §6.26; Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1, AL.3.7.2 | yes | yes | Strong multiplicity one, cuspidal and isobaric; number field |
| §10.16 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.5, AL.2.2.4 | yes | yes | Generic finite-place newforms, all `n`; Casselman's newvector theorem for rank two |
| Layer 13 passages (§13 inputs and Dependencies) | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3, AL.1.3.1–AL.1.3.5, AL.1.6.1, AL.2.1.4, AL.2.1.5, AL.3.1.2, AL.3.3.1, AL.3.5.3, AL.3.6.3, AL.3.8.1, AL.3.9.5, AL.3.9.6, AL.4.2.5 | yes | yes | Each id is a heading on main and at this head with the title the citation gives; statements as accepted in the earlier rounds, supplier text of these sections not altered by the pull request |

- Change in this folder since the previous review: 0 lines. Against the merge base: 40 lines of the README (21 added, 19 removed), all citations narrowed from `AL.1`–`AL.4` to sections; no heading, layer or Lean declaration added or removed.
- Cross-roadmap citations resolved: 27 section ids of AutomorphicLFunctionsAndLocalFactors cited by the changed passages, each a heading both on main and at this head; three opened and read at this head (AL.3.3.5, AL.3.6.1, AL.3.7.2).
- Title and description: the first bullet states this folder's change (narrowed citations; some whole-layer summaries remain, which the head confirms). Bullets about other folders were spot-checked against the head: the `AnalyticNumberTheoryPartI` §2.3a and `AnalyticNumberTheoryPartII` §5.3g citations, §AL.5.2.2 in `ModularSymbolsPadicLFunctions`, the §3.10 prerequisite and §§AL.3.6.1, AL.3.6.3 in `AutomorphicGaloisRepresentations`, the new §3.17a of `ModularityAndLanglandsExtensions`, §AL.3.7.2 in `ClassicalSerreModularity`; all present. The merge-order paragraph names #3027, the one open pull request whose head conflicts in this README.
- Changes outside the pull request's listed folders and its fingerprint record: none.
- Source locators checked: 0 new; none of the fifteen seeded targets lies in a changed passage. Library declarations opened: 0 (`Suggested.lean` declares nothing; its docstring names each headline as not statable).
- Automatic checks: the worker reports that all passed. Run again here: `depcheck: 169 roadmaps, 978 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean exited 0 with no output. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: the earlier scope readings of IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII and AutomorphicSpectralTheory stand; nothing shared is added, and no id is dropped.

Source independence: changed passages only; the folder has no changed passage since the previous review, so 0 passages were compared; no layer was added, removed or reordered, and the earlier assessment stands.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time), so the kind recorded for this folder's changed units was not checked.
- The conflict with #3027 is taken from the overlap report; no trial merge was made.
- The description's bullets about other folders were spot-checked only; each of those folders has its own review. Its statements about #4629, #6711 and #7280 concern other folders and were not checked.

## Source issues

- none

## For the human reviewers

- none
