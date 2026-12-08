# Review of CrystallineRepresentationsAndKisinModules (pull request #4656 at 61bba01)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `cfef960`. The small correction and the format note of the previous review are both repaired: the `*Needs:*` line of 3.1 again lists the section that supplies `B_cris`, and the `*Needs:*` lines of 1.3 and 7.1 describe PadicPeriodRings §§5.1–5.3 by what those sections now contain. Accepted: no finding, no small correction and no format note. Three facts about the main source remain for the human reviewers.

## Previous findings

The previous report had no finding (no R-numbered remark). Its small correction and format note:

- C01 — repaired: the `*Needs:*` line of 3.1 reads "1.3, 1.5; PadicPeriodRings §§5.1–5.2, 6.1, 7.2–7.3"; §5.1 is where `B_cris`, its Frobenius and its de Rham embedding are supplied.
- N01 — repaired: 1.3 and 7.1 now gloss "5.1–5.3" as "crystalline and maximal period rings, comparison maps and injective Frobenius", the subjects of §§5.1, 5.2 and 5.3 at this head; 3.1 writes "§§" for its list.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.1 `*Needs:*`: PadicPeriodRings §§5.1–5.2, 6.1, 7.2–7.3 | the objects of 3.1's definitions | crystalline predicate and `H¹_f` use `B_cris` (§5.1 "Crystalline carriers, Frobenius and de Rham embeddings"); `B_max` and `B_cris → B_max` are §5.2; invariants §6.1; predicate §7.3 | every period ring named in 3.1 has its section listed | none |
| 1.3 and 7.1 `*Needs:*`: gloss of §§5.1–5.3 | section titles and contents at the head | §5.1 crystalline carriers; §5.2 "Maximal period rings and comparison maps" (`A_cris → A_max`, `φ(B_max) ⊆ B_cris`); §5.3 "Injectivity of Frobenius on maximal periods" | gloss matches the three sections in order | none |
| 7.1 (e), cited by the changed line: Frobenius injective on `B_max` (§5.3) | `x = [p^♭]/p`; `p = 2` | `φ(x) = [p^♭]^p/p = p^p x^p/p = p^{p−1}x^p`; `p = 2`: `2x²`, nonzero in the `p`-torsion-free `A_max`; `φ(t) = pt` carries injectivity to `B_max = B_max⁺[1/t]` | §5.3 states it for all `p` and arbitrary perfect residue field | none |
| 1.3 `*Needs:*`: "4.3 … the logarithmic period" | section titles | §3.3 "The logarithmic period and the associated graded"; §4.3 "Completion and the integral logarithmic period" | both listed | none |

The rows of the previous review for untouched statements stand as in that review, of `cfef960`.

- Source locators checked against the text: 0 new; the changed lines cite PadicPeriodRings only, no sampled section's external locator is touched, and the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: the three changed `*Needs:*` lines against PadicPeriodRings §§3.3, 4.3, 5.1, 5.2, 5.3 (headings and text read), with §§6.1, 7.2–7.4 by heading.
- Library declarations opened: none; the change names no library declaration.
- Record: the change since `cfef960` is three `*Needs:*` lines of the README; no heading, layer or item is removed or retitled against the merge base (7 layers on both sides); `Suggested.lean` is unchanged and declares nothing (no `set_option`, no `sorry`), so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 49 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no error and no warning; the automatic checks all passed; all 50 files the pull request changes lie in its roadmap folders.
- Outside this folder since `cfef960`: one line of `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/README.md`, which now says the crystalline predicate is used "in 5.1, 5.2 and 11.2, through CrystallineRepresentationsAndKisinModules §3.1"; §3.1 here still imports that predicate from PadicPeriodRings §7.3, so the citation resolves. The pull request's title and description are not contradicted by this head and need no addition for this change.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings; `A_max`, `B_max⁺`, `B_max`, `A_cris`, `B_cris`, the lift `K̄ → B_dR⁺` and the crystalline predicate are owned by PadicPeriodRings §§3.1, 5.1–5.3, 6.1, 7.3 and consumed here; the `B_max`-admissibility predicates, `H¹_f(Γ, T)`, charts, `M(L)` and `N(L)` are owned here; nothing has two owners.

Source independence: changed passages only; 2 passages (the two new glosses of the `*Needs:*` lines) compared with 1 source (Caruso2019), none shared, the other change being a section number; largest share [ShortProof], about 41 of 50 source locators, whose text is not in the sources cache; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Fontaine's crystalline representations and period rings (Fontaine 1994), Colmez's `B_max` (Colmez 1998), the comparison of `B_max`- and `B_cris`-admissibility (Caruso 2019, Theorem 4.3.6), the Bloch–Kato condition `H¹_f` (Bloch–Kato 1990) and the Breuil–Kisin embedding (Kisin 2006); from the README's summary and references and from Caruso2019.

## Not verifiable

- The [ShortProof] file and declaration names under the changed sections: the repository's text is not among the sources held for this roadmap; the change does not touch these lines.
- The sources PadicPeriodRings §§5.1–5.3 cites (Fontaine, Colmez, Brinon): not opened; this review checked that the supplier states what is cited.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The new PadicPeriodRings numbers were taken as they stand; this review checked that each changed citation lands on the section stating what is cited (all do) and that nothing of this folder's record is lost.
- **Scope.** The README's main source, [ShortProof], is a public Lean repository pinned by commit in References, not a refereed publication; about 41 of 50 source locators point into it.
- **Licence.** The licence of that repository was not read in this review; the README cites its file and declaration names.
- **Not tested.** The text of [ShortProof] is not in the sources cache, so wording and arrangement were not compared with it; the changed passages cite PadicPeriodRings only.
