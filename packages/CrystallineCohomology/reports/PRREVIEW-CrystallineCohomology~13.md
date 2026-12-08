# Review of CrystallineCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `18b4017`, so this round read the pull request's title and description against the head and re-resolved the folder's citations of PadicPeriodRings, which the pull request has revised since. No finding. One small correction: PadicPeriodRings now constructs `PadicFieldCompletion` in its §1.1, and this README still cites §2.1 for it in five places. Three format notes on untouched text, none blocking; one decision of the human reviewers was applied.

## C01 — The README cites PadicPeriodRings §2.1 for the construction of `C_K`, which at this head is in §1.1

A reader who follows the citation lands on a section that uses `C_K` and compares it with Mathlib's `ℂ_p`, not on the one that constructs it, and the *Needs:* line of CR.5.5 asks for more than the target uses. At the head the previous review read, PadicPeriodRings §2.1 opened "Construct PadicFieldCompletion, the valued completion `C_K` of `K̄`". At this head §1.1 reads "Construct `PadicFieldCompletion`, the valued completion `C_K` of a normed algebraic closure `K̄`, with its valuation ring", and §2.1 opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and then proves functoriality and the comparison with `PadicComplex p`. The description's own migration table agrees ("Completed algebraic closure and action | §1.1; specified Cp comparison in §2.1"), and DerivedDeRhamCohomology in this same pull request cites "PadicPeriodRings §§1.1–1.2 (`PadicFieldCompletion`, `completedGaloisAction`)". Nothing stated becomes false: §2.1 needs §§1.1–1.2, so the dependency still holds through it.

The smallest change: write §1.1 for §2.1 in the five places of `TauCetiRoadmap/CrystallineCohomology/README.md` that cite it for `C_K`: the overview bullet (line 116), the supplier contract (line 505), and the statement, proof sketch and *Needs:* line of CR.5.5 (lines 9224, 9248, 9262). CR.5.5 uses neither the functoriality nor the `ℂ_p` comparison of §2.1.

## N01 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, citation of *Crystalline cup products* (line 3058): the chapter name "Cohomology on Sites" is written twice.

## N02 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, *Crystalline Leray spectral sequence* (line 3347): "pp.17–19" is given for the proof of Bhatt–Morrow–Scholze Theorem 2.10; an earlier review read the theorem on p.16 and its proof on pp.16–17 of the linked copy (not re-read this round).

## N03 — Untouched text: the overview bullet (line 119) says PadicPeriodRings owns "the topological period carriers, invariant functors and fixed-field identities (Layers 5–7)"; the de Rham carriers and their topology are its Layer 3 (§§3.1–3.3), so "Layers 3 and 5–7" would be complete.

## Previous findings

- N01 — not repaired: line 3058 still reads "Cohomology on Sites, Cohomology on Sites"; restated above.
- N02 — not repaired: line 3347 still reads "proof of Theorem 2.10, pp.17–19"; restated above.

The previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Left-side value | Right-side value | Result; change |
| --- | --- | --- | --- | --- |
| `C_K` from PadicPeriodRings §2.1 (lines 116, 505, 9224, 9248, 9262) | text of §1.1 and §2.1 at this head and at `18b4017` | head: §1.1 constructs `PadicFieldCompletion`; §2.1 uses it, proves functoriality and the `ℂ_p` comparison | README: "§2.1 (`PadicFieldCompletion`, the completed algebraic closure …)" | Section moved in the supplier since `18b4017`; C01 |
| Envelope, completion, `θ_cris`, logarithm, functorial maps from §§4.1–4.3 (lines 117, 506–507, 9227, 9262) | §4.1, §4.2, §4.3 at this head | 4.1 `D(I)` with `periodPDEnvelope` as principal presentation; 4.2 universal property, functorial maps; 4.3 completion, `θ_cris` with quotient `O_C`, `log[ε]` | README lists exactly these under §§4.1–4.3 | Agree |
| Frobenius from §5.1 (lines 118, 508, 9228, 9248, 9263) | ξ=p−[p♭], p odd and p=2 | φ(ξ)=p−[p♭]ᵖ; ξᵖ≡(−1)ᵖ[p♭]ᵖ mod p; p=2: φ(ξ)≡−ξ²≡ξ² mod 2, so φ(ξ)∈(p,ξᵖ) | head §5.1: Witt Frobenius on `A_cris` with φ(ξ)∈(p,ξᵖ), φ(t)=pt | Agree |
| CR.5.5: v(C×)=ℚ with v(p)=1 (the sentence carrying the §2.1 citation) | K=ℚ_p; e=2; completion | v(p^(1/n))=1/n gives ⊇ℚ; e=2: v(π)=1/2, hull still ℚ | \|x−y\|<\|x\| forces \|y\|=\|x\|: completion adds no value | True; unchanged |
| "owns … (Layers 5–7)" (line 119) | supplier's scope section at this head | de Rham, crystalline, maximal, semistable rings and topology: Layers 3–5; functors Layer 6; fixed fields Layer 7 | README: Layers 5–7 | True of what it lists, incomplete for de Rham; N03 |
| DerivedDeRhamCohomology §PD.7, *Specialization to the ordinary period envelope* (lines 120, 509, 9228, 9265) | heading and item at this head | §PD.7 "The crystalline period ring" has the item of that title, identifying its envelope with §§4.1–4.3's | cited by that section and title | Resolves |
| Description: "eight layers with 42 numbered sections" | section headings of PadicPeriodRings at this head | 6+9+8+3+3+6+3+4 = 42 sections in Layers 0–7 | 8 layers, 42 sections | Agree |

Rows for the untouched statements, including the headline theorems of `Suggested.lean`, stand as in the previous review, of `18b4017`.

- Source locators checked against the text this round: none; the folder has no changed line, so no target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.1, §2.1, §§4.1–4.3, §5.1, Layers 3–7 and its scope section (text read, and §§1.1, 2.1 also at `18b4017`); DerivedDeRhamCohomology §PD.7 with its named item. All seven lines of this README that mention PadicPeriodRings were read.
- Record of the roadmap: against the merge base `e13c39f` the folder changes 26 lines of one file, all section numbers of PadicPeriodRings; 0 headings, 0 layers and 0 Lean declarations removed, renamed or added.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 45 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49, 82); the file is unchanged against the merge base, so the signatures and the one-tactic probe stand as before.
- Changes outside the folder: all 48 changed paths are under `TauCetiRoadmap/`, in folders that are the pull request's own.
- Overlaps: seven other open pull requests (#4186, #4189, #4349, #4355, #4396, #4628, #4629) conflict with this one in files of other folders, none in this folder; the description names each and says that those merging later keep the migrated references. No cited id dropped, no second copy.
- Pull request text: title and description read against the head. For this folder they hold: the change is citation numbers only ("updates the affected roadmap and Suggested.lean citations"), no Lean declaration changes, the merge base is `e13c39f` as stated, and the migration table gives the section numbers that C01 asks for. No sentence is contradicted and no change of this folder is left unstated.

Overlap check: read DerivedDeRhamCohomology, AInfCohomology, PrismaticCohomologyPartIV (scope as in the previous review; the folder adds no object); the `A_cris(O_C)` carrier is owned by PadicPeriodRings (Layer 4) and identified by DerivedDeRhamCohomology §PD.7, the log structure on it by this roadmap (CR.5.5); nothing else shared.

Source independence: changed passages only: the folder has no changed line since `18b4017`, so 0 passages compared with 0 sources, none shared; largest share Stacks Project, 191 of about 530 locators (count of an earlier review, not recomputed); contents not compared, since no layer is added, removed or reordered.

Research link: CR.6 is Hyodo–Kato theory (Hyodo–Kato 1994) for semistable reduction; CR.5.5 places the log structure on A_cris used by Česnavičius–Koshikawa (2019) and Beilinson (2013) for the semistable comparison. Rests on the README's summary and the citations of CR.5.5.

## Not verifiable

- The Česnavičius–Koshikawa and Beilinson locators of CR.5.5 were not re-read: no change touches them.
- The page numbers of N02 were not re-read this round; they are carried from an earlier review.
- The description is quoted in full; its statements about other folders and about other pull requests (the audit of open pull requests, the validation counts other than the section count) were not checked here.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: the renumbering raised no remark, and each citation was checked by subject against the new sections (one small correction, C01).
