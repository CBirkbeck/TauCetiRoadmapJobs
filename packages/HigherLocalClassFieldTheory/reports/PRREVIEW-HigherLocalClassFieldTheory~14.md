# Review of HigherLocalClassFieldTheory (pull request #1813 at 0904e7f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder did not change since the review of `921ff7c`; this round read the pull request's title and description against the head. There are two small corrections and no format note, none blocking: the description still calls FunctionFieldArithmetic an open pull request although it is on main, and the description and the module docstring of `Suggested.lean` say Milnor K-theory has no declaration at the pins, while the pinned Tau Ceti has `TauCeti.MilnorK` (as the same description says under Part II). Left for a human: as before, that the topological statements at `p = 2`, `n ≥ 2` and the comparison of the two theories are in no roadmap.

## C01 — The description calls FunctionFieldArithmetic an open pull request, and it is on main

The dependency list of the description says "`FunctionFieldArithmetic` (TauCetiProject/TauCetiRoadmap#1474, open): §3.1, Artin–Schreier–Witt theory; §4.2 …". The branch has main merged in, and main has `TauCetiRoadmap/FunctionFieldArithmetic/README.md` with §§3.1, 4.2 and 4.3 as cited, so this roadmap has no supplier outside main, and a reader is told to wait for a merge that has happened. Write "`FunctionFieldArithmetic`: §3.1, …" as for the other suppliers. (Carried from the previous review, where it was C01.)

## C02 — Milnor K-theory is said to have no declaration at the pins, and the pinned Tau Ceti has `TauCeti.MilnorK`

The description's Lean point for this roadmap says the later headlines are "statements about `K_n^top(F)` and Kato's norm, whose carrier (`K2SymbolsBrauer` §5.4, §10.24) has no declaration at the pins", and the module docstring of `TauCetiRoadmap/HigherLocalClassFieldTheory/Suggested.lean` says the same of "K2SymbolsBrauer §5.4 and §10.24". At the pinned Tau Ceti, `TauCeti/RingTheory/MilnorK/Basic.lean` declares `TauCeti.MilnorK`, `MilnorK.symbol` and `MilnorK.degree`, which is §5.4; the description itself says so three paragraphs later, under Part II ("Milnor K-groups are at the pins (`TauCeti.MilnorK`)"). Only the norm of §10.24 is absent: I found no norm or transfer on `MilnorK` for a finite field extension at the pin.

The conclusion is unaffected: every later headline is about `K_n^top(F) = K_n(F)/Λ_n(F)`, and `Λ_n` needs the Layer 1 topologies and, for the reciprocity statements, the norm, so none becomes statable. The smallest change, in both places: "its carrier `TauCeti.MilnorK` is at the pins, but Kato's norm (K2SymbolsBrauer §10.24) has no declaration there, and neither have the Layer 1 topologies that define `Λ_n(F)`".

## Questions for the author

- Scope and ownership says of Fesenko's statements at `p = 2`, `n ≥ 2`: "No published proof covers `p = 2`", and the description repeats it ("have no published proof"). What I could read supports less: that the proofs cited here ([Fesenko 2001, §4.7], through the map of its §3.2) do not. Is there a source for the general negative? If not, "the proofs cited here do not cover `p = 2`" says what is known. Fesenko 1991a is behind a paywall and Beliaeva–Vostokov 1998 was not read. (Asked in the previous review; the text did not change.)

## Previous findings

- The previous report had no finding (R): nothing to repair.
- C01 of the previous report — not repaired: "`FunctionFieldArithmetic` (TauCetiProject/TauCetiRoadmap#1474, open): §3.1, Artin–Schreier–Witt theory; §4.2, existence and injectivity in dimension one; §4.3, the Schmid–Witt symbol." Written again as C01.
- The question of the previous report stands as asked.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Description, Signs: `(t, {t, p})_ℓ = (−1)^{(p−1)/ℓ}` on `ℚ_p{{t}}` (README 5.1 Check) | `p = 3, ℓ = 2`; `p = 5, ℓ = 2`; `p = 7, ℓ = 3` | uniformizer last: `∂{t,t,p} = {t̄,t̄} = {t̄,−1}`, `∂{t̄,−1} = −1`; `(−1)^{(p−1)/ℓ}` = `−1`, `+1`, `+1` | agrees with the README |
| Description, Signs: `[t₁⁻¹, {1 − t₁, t₂})₁ = −1` on `𝔽_p((t₁))((t₂))` (README 2.5, 5.2 Checks) | any `p` | `t₁⁻¹·dlog(1−t₁)∧dlog t₂ = −t₁⁻¹(1+t₁+…)dt₁∧dt₂/t₂`; coefficient of `t₁⁻¹t₂⁻¹` is `−1` | agrees |
| Description: "(A4a) is claimed for prime degree, and (A3c) for `F_d` in every degree" | README 3.2(b), 3.5 | 3.2: "Axiom (A4) asks for prime degree only"; 3.5: prime `d` by (A4a), composite `d` by induction along `F ⊂ F_{d'} ⊂ F_d` | agrees |
| Description and docstring: "no declaration at the pins" for K2SymbolsBrauer §5.4 | pinned Tau Ceti | `TauCeti.MilnorK`, `MilnorK.symbol`, `MilnorK.degree` in `TauCeti/RingTheory/MilnorK/Basic.lean`; no norm for finite extensions under `TauCeti/RingTheory/MilnorK`, `TauCeti/FieldTheory/MilnorK` | half wrong: C02 |
| Description, dependency list of this roadmap | README `## Exact supplier contracts` | seven `### From` headings; K2SymbolsBrauer §§5.4, 9.11, 9.16, 9.17, 10.24, 10.26; KTheoryFiniteLocalFields §§3.0, 3.0a, 3.5, 6.10; ProfiniteCohomology Layers 10, 12; FunctionFieldArithmetic §§3.1, 4.2, 4.3; FormalLaurentPuiseux L2–L3 | same sections; "open" is out of date (C01) |
| Description, layer list | 46 numbered headings of the head | Layers 0–5 with 0.1–0.6, 1.1–1.3, 2.1–2.10, 3.1–3.5, 4.1–4.7, 5.1–5.5; each bullet names sections that exist, 3.5 after 3.2 | agrees |
| Description, Lean point: "states Layer 0 only" | `Suggested.lean` | five declarations: `IsHigherLocalField`, `existsUnique_residue_valuativeRel`, `isHigherLocalField_one_iff`, `LaurentField`, `isHigherLocalField_laurentField` | agrees |
| Description, Part II's use of this roadmap: §§0.1, 0.3, 0.5, 0.6, 2.2, 2.8 | Part II `### From HigherLocalClassFieldTheory` at this head | six bullets, the same six sections; all six are headings of this README | agrees |

The rows for the untouched statements stand as in the previous review, of `921ff7c`.

No section of the folder changed, so no changed section cites another roadmap and the table of supplier citations has no row this round.

- Folder change since `921ff7c`: 0 lines; the files changed outside it are Part II's README and `Suggested.lean`, the pull request's own; nothing else outside the two folders.
- Title and description read against the head: 2 sentences out of date or contradicted (C01, C02); the title ("parts I and II") and "Two new roadmaps" agree with the change (both folders added, 56 headings and 5 declarations here).
- Library declarations opened at the pin: `TauCeti.MilnorK`, `MilnorK.symbol`, `MilnorK.degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`).
- Cross-roadmap citations resolved: FunctionFieldArithmetic is on main; Part II's six citations of this roadmap resolve to headings here.
- Dependency check: `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head.
- Elaboration of `Suggested.lean` under the defaults: three `sorry` warnings (lines 49, 54, 79) and nothing else.
- Seeded sample: no sampled target falls in a changed passage (there is none); the five elaborated signatures are unchanged and none lost a binder.

Overlap check: read HigherLocalClassFieldTheoryPartII (this head), and FunctionFieldArithmetic, KTheoryFiniteLocalFields, LocalAnabelianGeometryPartII, LocalFieldsRamification as in the previous review; Bloch–Kato's graded quotients are split by stated boundary (2.8 here; the top piece and characteristic `p` in Part II §1.1); Kato's reciprocity map and Fesenko's are different objects with one owner each; nothing else shared.

Source independence: changed passages only: 0 passages changed in the folder, so none compared this round; largest share Fesenko 2000a, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–5 are the explicit higher local class field theory of Fesenko (1991, 2000, 2001) for the reciprocity map of Parshin (1984) and Kato (1979–82), with Vostokov's (1985) formula and Bloch–Kato (1986); it rests on the README's references and on the texts read.

Scope: mainstream mathematics — number theory; headlines in Fesenko, Zhukov, Vostokov, Invitation to higher local fields, Geometry & Topology Monographs 3 (2000) (venue read in the texts' running heads), Fesenko, Algebra i Analiz 13 (2001), Parshin, Trudy MIAN 165 (1984), Kato, J. Fac. Sci. Univ. Tokyo (1979–82) (as the README gives them); no source by the pull request's author.

Scope evidence (the previous report had no `Scope:` line, so the check was made in full). Field: class field theory of higher local fields, number theory. Published mathematics: the four recorded texts carry "Geometry & Topology Monographs, Volume 3 (2000)" and their section and page ranges in their own heads; the other venues are from the README's reference list and were not opened this round. Personal mathematics: the authors cited are Parshin, Kato, Vostokov, Bloch, Fesenko, Kurihara, Beliaeva, Zhukov; none matches the pull request's author, and the README cites no repository or manuscript. Importance and fit: the theory generalises local class field theory (ClassFieldTheory, compared in 4.7) and is taken up by Kato's theory in Part II; the lowest rung is Layer 0, stated in `Suggested.lean` on Mathlib's `ValuativeRel` and `IsNonarchimedeanLocalField`.

## Not verifiable

- Fesenko 1991a (2.7: §§3–4; 3.2: Proposition 4.1; 5.4: Proposition 3.3): behind a paywall, no open copy found.
- Kurihara 1998 and Beliaeva–Vostokov 1998 (scope paragraph): not read; known only through Fesenko 2001, §4.7.
- "No published proof covers `p = 2`" (scope paragraph and description): a negative about the literature; asked as a question.
- The description's sentence that `check_sections.py`, `gen_goals.py --validate` and `check_roadmap_topics.py` pass against main: not run here.
- The description's paragraphs on Part II were read only where they cite this roadmap; the rest belongs to that folder's review.

## Source issues

- none

## For the human reviewers

- Scope: at `p = 2`, `n ≥ 2`, mixed characteristic, Part II owns the class field theory; the statements for `K_n^top` (2.7, 2.9, existence) and the comparison of Kato's openness and `Ψ_F` with Fesenko's are declared in no roadmap (README Scope and ownership).
- Name: K2SymbolsBrauer and CrystallineCohomology on main name a consumer `HigherLocalFieldsAndHigherClassFieldTheory`; this folder is `HigherLocalClassFieldTheory`. Whether the names are aligned is yours to decide.
- Sources: the README cites sixteen works and four are recorded for it. Fesenko 2001, Bloch–Kato 1986 and Fesenko–Vostokov 2002 (author's page) were read earlier and are unrecorded; Fesenko 1991a, 1991b, Kurihara 1998, Beliaeva–Vostokov 1998 and Serre were not read.
