# Review of CrystallineCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The five changed lines, the untouched passages that cite the PadicPeriodRings sections this pull request renumbers, the pull request's text, the dependency direction and the elaboration were checked. Changes are needed: one finding. The renumbering was applied to four lines of CR.5.5 only, so the overview, the supplier contract and two sentences of CR.5.5 itself still cite PadicPeriodRings by its former numbers, which at this head denote other mathematics (§3 is the de Rham rings, §4.1 has no Frobenius). There are two small corrections and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## R01 (P2) — Three passages still cite PadicPeriodRings by the numbering this pull request replaces, and at this head those numbers name different sections.

An implementer who follows this roadmap's supplier contract is sent to the wrong mathematics: after the merge "PadicPeriodRings §3" is Layer 3, *De Rham period rings*, and "§4.1" is *The principal algebraic divided-power envelope*, which constructs no Frobenius. PadicPeriodRings at this head carries no table from the former numbers to the new ones, so the old citations cannot be read through one.

What the head of `TauCetiRoadmap/PadicPeriodRings/README.md` shows: `PadicFieldCompletion` is constructed in §2.1; `periodPDEnvelope`, its universal property, its completion and `θ_cris` in §§4.1–4.3; Witt Frobenius on `A_cris` (with `φ(ξ)∈(p,ξᵖ)`) in §5.1; the invariant functors in Layer 6 and the fixed fields in Layer 7. Against that, in `TauCetiRoadmap/CrystallineCohomology/README.md`:

- the overview bullet (lines 116–119) says "the ordinary principal Fontaine envelope and its p-adic completion `A_cris(O_C)` (§3), and their period structures (§4.1)", and that the "topological period carriers, invariant functors and fixed-field identities" are "§§4.1–4.3". At the head these are §§4.1–4.3, §5.1 and Layers 5–7;
- the supplier contract (lines 505–508) says "§3 (`periodPDEnvelope`, its ordinary p-adic completion, `θ_cris`, logarithm and functorial maps); §4.1 (Frobenius and the compatible period structures)". At the head: §§4.1–4.3 and §5.1;
- inside CR.5.5, *The induced log structure on A_cris*: line 9228, "the θ_cris and Frobenius of §§3, 4.1", and, in a line this pull request rewrote (9248), "§4.1 for Frobenius". The *Needs:* line of the same target (9262–9263), also rewritten here, gives Frobenius as "§3.1–3.3, 5.1–5.6", so the target now contradicts itself about where Frobenius comes from.

The smallest change: in those three passages write §2.1 for `C_K`, §§4.1–4.3 for the envelope, its completion and `θ_cris`, §5.1 for Frobenius and the period structures, and Layers 5–7 (or §§5.1–5.6, 6.1–6.3, 7.1–7.4) for the carriers, functors and fixed-field identities PadicPeriodRings owns.

## C01 — The rewritten citations of CR.5.5 are wider than what the target uses.

Lines 9224, 9248 and 9262 cite "§§2.1–2.8" for `C_K`, and line 9263 "§3.1–3.3, 5.1–5.6 (Frobenius)". At the head `PadicFieldCompletion` and its action are §2.1 alone (§§2.2–2.8 are trace estimates and the Tate–Sen cohomology calculation, which §2.1 says the construction does not use), and Frobenius on `A_cris` is §5.1 alone (§§5.2–5.6 are the maximal and semistable rings and their topologies; §§3.1–3.3 are the de Rham rings, needed by §5.1 for the embedding into `B_dR`, not by this target). An implementer of CR.5.5 is thereby placed behind the whole Tate–Sen layer, which the reorganisation was made to avoid. Would "§2.1 (`PadicFieldCompletion`)" and "§5.1 (Frobenius)" do? The second range also lacks its "§§".

## C02 — The description's sentence on consumer citations does not hold for this roadmap.

The description says: "Supplier-contract prose and documentation-only citations were also updated." For CrystallineCohomology the supplier contract (lines 505–508) and the overview bullet (lines 116–119) are unchanged and keep the former numbers, as R01 sets out. Once R01 is repaired the sentence is true; until then it should say which consumers' contract prose was left.

## N01 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, citation of *Crystalline cup products* (line 3058): the chapter name "Cohomology on Sites" is written twice.

## N02 — Untouched text: `TauCetiRoadmap/CrystallineCohomology/README.md`, *Crystalline Leray spectral sequence* (line 3347): "pp.17–19" is given for the proof of Bhatt–Morrow–Scholze Theorem 2.10; the previous review read the theorem on p.16 and its proof on pp.16–17 of the linked copy.

## Previous findings

The previous review had no findings and no small corrections. Its two format notes lie in text this change neither touches nor affects; they are not repaired (lines 3058 and 3347 are as before) and are restated above as N01 and N02.

## Verified sound

| Statement | Instances tried | Left-side value | Right-side value | Result; change |
| --- | --- | --- | --- | --- |
| CR.5.5: `C_K` from PadicPeriodRings §§2.1–2.8 (lines 9224, 9248, 9262) | heading and text of §2.1 at the head | §2.1 "Construct PadicFieldCompletion, the valued completion `C_K` of `K̄`", action and valuation ring | §§2.2–2.8: trace ideals, tower estimates, Tate–Sen cohomology | Resolves; over-wide (C01) |
| CR.5.5: `periodPDEnvelope`, completion, `θ_cris` from §§4.1–4.3 (lines 9227, 9262) | §4.1, §4.2, §4.3 at the head | 4.1 defines `periodPDEnvelope`; 4.2 universal property; 4.3 completion `A_cris(O_C)` and `θ_cris` with quotient `O_C` | README: "p-adic completion of `periodPDEnvelope`", "completion and θ_cris" | Correct |
| CR.5.5: Frobenius (lines 9228, 9248, 9263) | where φ on `A_cris` is at the head; ξ=p−[p♭], p odd and p=2 | head §5.1: Witt Frobenius with φ(ξ)∈(p,ξᵖ); φ(ξ)=p−[p♭]ᵖ≡±ξᵖ mod p, both parities | README: "§§3, 4.1", "§4.1 for Frobenius", and "§3.1–3.3, 5.1–5.6" | Three different locators, two wrong: R01 |
| Overview and supplier contract (lines 116–119, 505–508) | headings of Layers 3, 4, 5, 6, 7 at the head | §3 = de Rham period rings; §4.1 = algebraic PD envelope; §§4.1–4.3 = envelope and completion | README: §3 = envelope, §4.1 = Frobenius, §§4.1–4.3 = carriers, functors, fixed fields | Stale: R01 |
| CR.5.5: v(C×)=ℚ with v(p)=1 (statement the changed sentence carries) | K=ℚ_p; K with e=2; completion step | v(p^(1/n))=1/n so v(K̄×)⊇ℚ; with e=2, v(π)=1/2, hull still ℚ; values of algebraic elements rational | \|x−y\|<\|x\| gives \|y\|=\|x\|, so completion adds no value | True; unchanged |
| CR.5.5: sharp monoid ℚ≥0, Frobenius acts by p on the characteristic | x∈O_C♭ with v=1/p, Teichmüller chart | φ[x]=[xᵖ], valuation p·(1/p)=1 | multiplication by p on ℚ≥0 sends 1/p to 1 | Agree; unchanged |
| Headline theorems of `Suggested.lean` | diff of the file against the merge base | 0 lines changed | elaboration: two `sorry` warnings (lines 49, 82) | Unchanged; rows of earlier reviews stand |

- Source locators checked against the text this round: none; the changed lines alter section numbers of a supplier roadmap only, and no sampled target lies in a changed or affected passage.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §2.1, §§4.1–4.3, §5.1, Layers 3, 6, 7 (headings and text read); DerivedDeRhamCohomology §PD.7 with *Specialization to the ordinary period envelope* (present). All seven mentions of PadicPeriodRings in this README were read.
- Record of the roadmap: 0 headings, 0 layers and 0 Lean declarations removed, renamed or added against the merge base.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry`; file unchanged, so signatures and the one-tactic probe stand as before.
- Nothing is changed outside `TauCetiRoadmap/`; the other changed folders are the pull request's own.
- Overlaps: four other open pull requests (#4355, #4396, #4628, #4629) conflict with this one, in files of other folders, not in this folder; the description says their changes are not included. No cited id dropped, no second copy.
- Pull request text: title and description read against the head; one sentence contradicted for this folder (C02). The description is about PadicPeriodRings; for this folder it correctly implies citation changes only.

Overlap check: read DerivedDeRhamCohomology, AInfCohomology, PrismaticCohomologyPartIV (scope as in the previous review; the change adds no object); the `A_cris(O_C)` carrier is owned by PadicPeriodRings (Layer 4) and identified by DerivedDeRhamCohomology §PD.7, the log structure on it by this roadmap (CR.5.5); nothing else shared.

Source independence: changed passages only: the 5 changed lines carry section numbers and no prose, so 0 passages compared with 0 sources, none shared; largest share Stacks Project, 191 of about 530 locators (count of the previous review, not recomputed); contents not compared, since no layer is added, removed or reordered.

Research link: CR.6 is Hyodo–Kato theory (Hyodo–Kato 1994) for semistable reduction; CR.5.5 places the log structure on A_cris used by Česnavičius–Koshikawa (2019) and Beilinson (2013) for the semistable comparison. Rests on the README's summary and the citations of CR.5.5.

## Not verifiable

- The Česnavičius–Koshikawa and Beilinson locators of CR.5.5 were not re-read: the change does not touch them.
- The page numbers of N02 were not re-read this round; they are carried from the previous review.

## Source issues

- none

## For the human reviewers

- none
