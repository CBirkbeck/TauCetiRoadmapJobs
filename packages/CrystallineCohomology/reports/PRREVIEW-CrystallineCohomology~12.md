# Review of CrystallineCohomology (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `a7a9df2`. The one finding of the previous review is repaired: every citation of PadicPeriodRings in this roadmap (the overview bullet, the supplier contract, and the statement, proof sketch and *Needs:* line of CR.5.5) now names the section that holds the cited mathematics at this head, and the three passages agree with each other. Accepted; two format notes on untouched text remain, neither blocking, and nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, citation of *Crystalline cup products* (line 3058): the chapter name "Cohomology on Sites" is written twice.

## N02 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, *Crystalline Leray spectral sequence* (line 3347): "pp.17–19" is given for the proof of Bhatt–Morrow–Scholze Theorem 2.10; an earlier review read the theorem on p.16 and its proof on pp.16–17 of the linked copy (not re-read this round).

## Previous findings

- R01 — repaired: lines 116–119 now read "`C_K` (§2.1) … `A_cris(O_C)` (§§4.1–4.3) … period structures (§5.1) … (Layers 5–7)"; lines 505–508 "§2.1 … §§4.1–4.3 … §5.1"; line 9228 "θ_cris and Frobenius of §§4.3, 5.1"; line 9248 "§5.1 for Frobenius".
- C01 — repaired: the statement, proof sketch and *Needs:* line of CR.5.5 cite "§2.1 (`PadicFieldCompletion`)" and "§5.1 (Frobenius)"; the Tate–Sen sections §§2.2–2.8 and the de Rham sections §§3.1–3.3 are no longer required.
- C02 — repaired: the sentence is no longer in the description; its present sentence on consumer citations ("corrected stale bare and backtick-qualified references in supplier tables, Needs lists and prose; narrowed dependencies") holds for this folder.
- N01 — not repaired: line 3058 still reads "Cohomology on Sites, Cohomology on Sites"; restated above.
- N02 — not repaired: line 3347 still reads "proof of Theorem 2.10, pp.17–19"; restated above.

## Verified sound

| Statement | Instances tried | Left-side value | Right-side value | Result; change |
| --- | --- | --- | --- | --- |
| `C_K` from PadicPeriodRings §2.1 (lines 116, 505, 9224, 9248, 9262) | text of §2.1 at the head | §2.1 constructs `PadicFieldCompletion` with action and valuation ring, and says the Tate–Sen theorem is not assumed | README: "§2.1 (`PadicFieldCompletion`…)" | Agree; repaired |
| Envelope, completion, `θ_cris`, logarithm, functorial maps from §§4.1–4.3 (lines 117, 506–507, 9227, 9262) | §4.1, §4.2, §4.3 at the head | 4.1 `periodPDEnvelope` as principal presentation; 4.2 universal property and functorial maps; 4.3 completion, `θ_cris` with quotient `O_C`, `log[ε]` | README lists exactly these under §§4.1–4.3 | Agree |
| Frobenius from §5.1 (lines 118, 508, 9228, 9248, 9263) | ξ=p−[p♭], p odd and p=2 | φ(ξ)=p−[p♭]ᵖ; ξᵖ≡(−1)ᵖ[p♭]ᵖ mod p, so φ(ξ)≡ξᵖ (p odd), φ(ξ)≡−ξ²≡ξ² mod 2: φ(ξ)∈(p,ξᵖ) | head §5.1: Witt Frobenius on `A_cris` with φ(ξ)∈(p,ξᵖ), φ(t)=pt | Agree; one locator in all five places |
| "It owns the topological period carriers, invariant functors and fixed-field identities (Layers 5–7)" (line 119) | headings and scope section of PadicPeriodRings at the head | Layer 5 crystalline, maximal, semistable rings and topologies (§5.6); Layer 6 period functors; Layer 7 fixed fields | README: Layers 5–7 | Agree |
| CR.5.5: v(C×)=ℚ with v(p)=1 (sentence the changed line carries) | K=ℚ_p; e=2; completion | v(p^(1/n))=1/n gives ⊇ℚ; e=2: v(π)=1/2, hull still ℚ; algebraic elements have rational values | \|x−y\|<\|x\| forces \|y\|=\|x\|: completion adds no value | True; unchanged |
| DerivedDeRhamCohomology §PD.7, *Specialization to the ordinary period envelope* (lines 120, 509, 9228, 9265) | heading and item at the head | §PD.7 "The crystalline period ring" has the item of that title | cited by that section and title | Resolves |

Rows for the untouched statements, including the headline theorems of `Suggested.lean`, stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text this round: none; the changed lines alter section numbers of a supplier roadmap only, and no target of the seeded sample lies in a changed or dependent passage.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §2.1, §§4.1–4.3, §5.1, Layers 5–7 and its scope section (text read); DerivedDeRhamCohomology §PD.7 with its named item. All seven lines of this README that mention PadicPeriodRings were read.
- Record of the roadmap: 0 headings, 0 layers and 0 Lean declarations removed, renamed or added against the merge base.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 53 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: PadicPeriodRings, DerivedDeRhamCohomology, then CrystallineCohomology, as the README says.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49, 82); the file is unchanged against the merge base, so the signatures and the one-tactic probe stand as before.
- Nothing is changed outside `TauCetiRoadmap/`; the other changed folders are the pull request's own.
- Overlaps: four other open pull requests (#4355, #4396, #4628, #4629) conflict with this one in files of other folders, not in this folder; the description states the order it prefers. No cited id dropped, no second copy.
- Pull request text: title and description read against the head; no sentence is contradicted for this folder, whose change is citation numbers only, as the description says of consumers.

Overlap check: read DerivedDeRhamCohomology, AInfCohomology, PrismaticCohomologyPartIV (scope as in the previous review; the change adds no object); the `A_cris(O_C)` carrier is owned by PadicPeriodRings (Layer 4) and identified by DerivedDeRhamCohomology §PD.7, the log structure on it by this roadmap (CR.5.5); nothing else shared.

Source independence: changed passages only: the 12 changed lines carry section numbers and no prose from a source, so 0 passages compared with 0 sources, none shared; largest share Stacks Project, 191 of about 530 locators (count of an earlier review, not recomputed); contents not compared, since no layer is added, removed or reordered.

Research link: CR.6 is Hyodo–Kato theory (Hyodo–Kato 1994) for semistable reduction; CR.5.5 places the log structure on A_cris used by Česnavičius–Koshikawa (2019) and Beilinson (2013) for the semistable comparison. Rests on the README's summary and the citations of CR.5.5.

## Not verifiable

- The Česnavičius–Koshikawa and Beilinson locators of CR.5.5 were not re-read: the change does not touch them.
- The page numbers of N02 were not re-read this round; they are carried from an earlier review.

## Source issues

- none

## For the human reviewers

- none
