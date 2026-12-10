# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 1b8ac42)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `dcd4f41` (0 lines), and this round read the pull request's title and description against this head. Every sentence of the description that concerns this roadmap agrees with the head, and its counts (60 declarations, 55 new units in 12 suppliers, 7 contracts that stay declared) add up; no finding. Accepted, with two small corrections and one format note, all in text the pull request does not rewrite and none blocking; one point is left for the human reviewers.

## C01 — The closing sentence of §2.7 still points to a "microlocal G8 obligation"

A reader who looks for "G8" in the consuming roadmap finds nothing. The last sentence of §2.7 (`TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, line 410) reads "the unitary portion of the microlocal G8 obligation"; the README of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups at this head contains no "G8" (0 occurrences). Write "the unitary Ξ-integrability used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups".

## C02 — Thirty supplier contracts of this roadmap stay as declared gaps

This pull request turns four of the roadmap's gap declarations into citations (archimedean-globalization, archimedean-generic-induction, archimedean-seminorms, local-rankin-selberg) and leaves thirty as they are on `main`, each a "must provide" paragraph in the supplier contracts (for example local-categories, enhanced-packets, automorphic-spectrum, the five relative-comparison contracts). They are inherited, so they do not block. The repair is the same as for the four: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; or state it here when it is special to this roadmap.

## N01 — 224 locators still end with a line number of a private text extraction

For example "bp-arch §1.8, pp. 40–41, bp-arch line 1557–1568" in §3.3a. A reader holding the paper cannot use the line number; the theorem and printed page are enough.

## Previous findings

- The report on `dcd4f41` had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (the "G8" label in §2.7) — not repaired: line 410 still reads "the unitary portion of the microlocal G8 obligation". Written again as C01.
- Its N01 (extraction line numbers in locators) — not repaired: 224 remain. Written again as N01.
- Its question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; the text of §3.11a is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "Close 60 declared supplier gaps" (title), "58 … become ordinary citations", "2 declarations closed by statements of the consumer" | sum | 58 + 2 = 60 | Consistent | none |
| Description: "55 new units in 12 supplier roadmaps" | rows of its table | 3+3+13+10+1+2+8+7+2+4+1+1 = 55; 12 rows | Consistent | none |
| Description: new units of this roadmap "§2.7a, §3.11a" | headings at head against merge base | added: §2.7a (line 412), §3.11a (line 796), one supplier subsection; removed: 0 | Accurate | none |
| Description: `gap:tempered-local-regularity` stays and gains a sentence | gap tokens at merge base and head; contract paragraph | base 34 slugs, head 30; the 4 dropped are the archimedean three and local-rankin-selberg; contract ends with a sentence on AL.3.3.11 | Accurate | none |
| That appended sentence against AL.3.3.11 | AL.3.3.11 at head; contract's three factors | AL.3.3.11: tempered GL_n standard and pair factors, characteristic zero, holomorphic and nonzero on Re(s)>0; covers L_F(s,η^i) at s=i≥1; base-change temperedness and Ad at s=1 not stated | Sentence true | none |
| L_F(s,η^i) at s=i, 1≤i≤n+1, computed | F=ℚ_p, η unramified quadratic, i=1; split, η=1, i=1; F=ℝ, η=sgn, i=1 | (1+p⁻¹)⁻¹; (1−p⁻¹)⁻¹; Γ_ℝ(2)=π⁻¹: all finite, nonzero | Agrees with AL.3.3.11 on Re(s)>0 | none |
| Description: SmoothRepresentationsOfLocalGroupsPartII cited for the first time by this roadmap | README at merge base and head; that roadmap on `main` | base: 0 mentions; head: Needs of §3.11a and a contract subsection, both §3.7; `main` has §3.7 "Rodier's heredity of genericity" | Accurate | none |
| Description: the consumer's §7.5 Needs and Layer 7 dependencies name §3.11a; orthogonal-multiplicity-one was declared on this roadmap | consumer's README at head and on `main` | §7.5 (bold label) Needs: "GanGrossPrasadUnitaryGroups §3.11a (unitary pairs)"; Layer 7 dependencies name it; token on `main` 4 times, at head 0, replaced by TwistedAutomorphicDescents §1.4 | Accurate | none |
| Description: sources of §§2.7a and 3.11a are bp-arch and bp-unitary-tempered | locators in the two units | bp-arch Lemma 6.5.1(i), (6.5.1), Prop. 4.8.1(i), Cor. 7.6.1(i); thesis Lemme 12.0.5, Prop. 15.2.1; both sources in the references | Accurate | none |

The rows for the roadmap's statements stand as in the previous review, of `dcd4f41`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract tempered-local-regularity | AutomorphicLFunctionsAndLocalFactors AL.3.3.11 | yes, at this head | yes | regularity on Re(s)>0 of tempered GL factors |
| §§3.11, 5.1a, 5.3, 6.1 | AutomorphicLFunctionsAndLocalFactors AL.3.8.3 | yes, at this head | yes | Haar comparison for adjacent-rank periods |
| §§2.1, 2.1a, 2.2, 2.5, 3.3, 5.1a, 5.2 | AutomorphicFormsOnReductiveGroups §2.23 | yes, at this head | yes | smooth contragredients and bilinear forms |
| §3.11a Needs | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes, on `main` | yes | Rodier's heredity |

- Source locators checked against the text: 0 new this round (no passage changed; the six of §§2.7a and 3.11a were read in the previous review). The seeded sample falls in no changed passage.
- Library declarations opened: 0; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: 6 (the four above, the consumer's citations of §3.11a and of §2.7a).
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: 0 headings removed, 3 added against the merge base; no layer removed, retitled or added; 0 Lean declarations changed.
- The description is quoted to a cut in the middle of its note on roadmaps that cite each other; what follows was not read. The previous review read there the note on the other open pull request that changes this README (#4352).
- Overlap check: read AutomorphicSpectralTheoryPartII, TwistedAutomorphicDescents, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request (#4352) changes this README; no cited id is dropped. The two ids this pull request adds to suppliers that other open pull requests add too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are cited nowhere in this README (0 occurrences each): the second to merge renumbers its addition and its citations, and nothing here follows.
- Source independence: changed passages only; none changed, so 0 passages compared this round (the previous review compared 8 with bp-arch and bp-unitary-tempered, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- The part of the description after the cut of the quotation was not available to this check.
- Rodier's paper and Mœglin–Waldspurger's paper, which bp-arch cites for Proposition 4.8.1(i), are not in the manifest and were not read; the README cites bp-arch only.
- xue-bessel is waived; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
