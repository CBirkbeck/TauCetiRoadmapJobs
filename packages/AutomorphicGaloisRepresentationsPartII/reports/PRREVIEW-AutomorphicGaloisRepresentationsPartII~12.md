# Review of AutomorphicGaloisRepresentationsPartII (pull request #5144 at 0e8b065)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in this folder since `4f8d072`; this round read the pull request's title and description, which now also describe the corrected Buzzard locator in QuaternionicModularForms and the corrected supplier citation in HilbertModularVarietiesAndShimuraCurves, against the head. Every sentence checked agrees with the head, and the account of the conflicts with eight open pull requests was reproduced by trial merges. There is no finding and no small correction. Four format notes on untouched text are carried and do not block. One fact is left to the human reviewers.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 1268 ("mantovan’s"), 1369 ("shin"), 1680 and 2205 ("cH"), 1774 and 1784 ("hLTT") and 2278 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" uses a prefix that roadmap's headings do not carry

On `main` its headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` at lines 2695, 2765 and 4418–4419 would let the citation resolve.

## N03 — Untouched text: AHTW is cited by PDF page, not by the printed folio

Line 33 declares the convention, so no reader is misled, but printed pages are the usual form. "pp.74–78" (line 3212) are printed pp.73–77, "pp.98–99" (line 3171) are printed pp.97–98, and "pp.104–107" (lines 3171 and 3212) are printed pp.103–106.

## N04 — Untouched text: "dimension predicates of PadicPeriodRings §§6.1–6.3, 7.1–7.4" (lines 118–119) uses a name the supplier does not give

PadicPeriodRings §7.3 is headed "Comparison-isomorphism predicates, implications and coefficient independence" and defines its predicates by bijectivity of the comparison maps. "Comparison-isomorphism predicates" would match the supplier's words.

## Previous findings

- The previous review, of `4f8d072`, had no finding (no R01) and no small correction.
- Its N01–N04 — not repaired: the folder is unchanged since `4f8d072`; carried above as N01–N04.

<details><summary>What was checked</summary>

- The folder: `git diff 4f8d072..0e8b065` is empty for it. Against `main` it is the 397-line change the earlier reviews read (one new unit at the end of Layer AG2.0, one sentence on that layer's Dependencies line, one in Scope, three supplier-contract entries); no heading, layer or item removed; no Lean change.
- The pull request changes nothing outside its six folders (the three-dot diff against `main` lists six README files, 1673 insertions, 25 deletions).
- The title and description, sentence by sentence against the head:
  - "Adds twelve sections to six existing roadmaps", the table, "README files only (6); no Lean file changes": twelve new headings (2 + 3 + 2 + 1 + 3 + 1), each at the title the table gives; six README files.
  - "Existing text that is amended": a word-level comparison with `main` finds old words removed in exactly these places. QuaternionicModularForms: "holomorphic realisations at real split places,"; "theory." before the added exception; "Field-valued"; and "§8," twice (the weight dictionary of 1.3 and the Buzzard reference entry, both now "§9, p. 70"). HilbertModularVarietiesAndShimuraCurves: "§1.7" three times (the gluing step of R18.4.27, its needs line, the IntegralHeckeAndGaloisDeterminants row under Scope and ownership), each now §1.3. QuaternionArithmetic: the full stop of 3.4's needs line, which becomes "; 0.8 for …". The other three READMEs lose no word.
  - "cite that roadmap's §1.3 instead of §1.7": on `main` IntegralHeckeAndGaloisDeterminants has "1.3 Henselian lifting and generalized matrix algebras" and "1.7 GL reconstruction and generic representation algebras", as the description says.
  - "R18.2.19 states the congruence relation … point by point": item (iv) at the head says the element "maps each point x of `(M⊗̄k̄_v)_{A₁}` to itself", the paragraph after it says the relation "describes their action point by point", and the source line distinguishes the Proposition of §10.3 from the whole-scheme form of the second paper's §1.6.4; no `T_v` relation at maximal level is stated.
  - "One new citation between the six roadmaps": HodgeTateAndCanonicalSubgroups 5.15 cites HilbertModularVarietiesAndShimuraCurves §§H2.2, H2.5, H2.6, H2.10 in its needs line.
  - Skipped identifiers, named declarations, the remaining "Ranges stated on purpose" sentences and the needs-line note: unchanged in the description and in the head since `4f8d072`, where they were read.
  - The conflict paragraph: trial three-way merges of this head with the present heads of #3925, #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629. #3925 merges cleanly. The other eight conflict in this README in two hunks each; all but #4172 also conflict in QuaternionArithmetic in two hunks each. This is what the description says.
- Automatic checks: the worker's run passes every check. The check that every supplier is earlier in the merge order reports 30 roadmaps, 177 edges, 0 problems. `Suggested.lean` elaborates with `sorry` warnings at lines 42 and 89 only.
- Open pull requests: none drops an id this README cites; this one drops none; no id added twice.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Rank-two dictionary and dual (unit "Hecke eigensystems…", 742–745, 871–874) | `n=2`, roots α, β of `X²−t₁X+q t₂` | Roots `q/α`, `q/β` give `X²−(t₁/t₂)X+q/t₂`; with `t^∨=(t₁/t₂, 1/t₂)`: `X²−t^∨₁X+q t^∨₂`, the same | holds |
| `P_v(t^∨;X)` has roots `q^{n−1}/β` (871–874) | `n=2`, `t=(α+β, αβ/q)`, α=1, β=q | `P=(X−1)(X−q)`; dual roots `q, 1`; `t^∨=((1+q)/1, 1)`: `X²−(1+q)X+q` | holds |

The rows for the other statements stand as in the previous review, of `4f8d072`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §§3a.1, 3b.1, 3b.2 | yes, on `main` | yes | headings found again this round; content as read at `389e90f` |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §§1.2, 1.7, 1.8, 2.1, 2.2, 5.1, 5.3 | yes, on `main` | yes | same |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §§5.8a, 5.8b | yes, on `main` | yes | same |

- Source locators checked against the text: 2 (AHTW Remark 5.2.10 lies on PDF page 78, AHTW line 3073; §5.5 opens on PDF page 108, AHTW line 4316, so "Lemma 5.4.18 and proof, pp.104–107" ends before it). The seeded sample lies in untouched text.
- Library declarations opened at the pin: none new; the folder is unchanged.
- Cross-roadmap citations resolved: 12 supplier section headings of the AG2.0 unit found on `main`; IntegralHeckeAndGaloisDeterminants §§1.3 and 1.7 opened for the description.
- Description: 9 trial merges at the present heads; word-level comparison of the 6 READMEs with `main`; R18.2.19 and the needs line of 5.15 read at the head.
- Automatic checks: all pass in the worker's run. The direction-of-supply check, run again: `depcheck: 30 roadmaps, 177 edges, 0 problem(s)`; no upward or cyclic supplier.
- Elaboration: `sorry` warnings at lines 42 and 89, nothing else.

Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared, as at `4f8d072` (the folder and the lists are unchanged). The rank-two eigensystem is owned by AutomorphicFormsOnReductiveGroups §§5.8a–5.8b on `main`; the AG2.0 unit compares with it and does not restate it.

Source independence: changed passages only; none changed since `4f8d072`, so nothing was compared this round. As at `389e90f`: 6 passages compared with 3 supplier texts, none shared; largest share ACC+, 25 of 151 source parentheticals; no layer added, removed or reordered, so the contents were not compared.

Research link: the new section is the good-place interface in which the existence theorems of Harris–Lan–Taylor–Thorne (2016) and Allen et al. (ACC+, 2023, Theorem 2.3.2, Definition 2.3.6) are stated; the README's AG2.0 text and bibliography.

## Not verifiable

- The description's runs of its cycle and topic scripts ("the same 84 dependencies dropped for cycles, 29 strongly connected components and 470 unresolved references") were not rerun.
- The description's statement that its sources were read "in an open copy" was checked only as far as the locators the sections carry; the sources of the other five folders (Buzzard §9, Carayol §10.3 among them) were not opened in this review.
- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorems 2.3.3, 2.3.5 and 2.3.7, cited in the sampled targets, were not read this round. The sample lies in untouched text.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in the first hypothesis of Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` meets the `l`-adic places, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place, since primes with Frobenius complex conjugation rule out every finite `S` otherwise; affects a stated result.

## For the human reviewers

- **Licence.** The description says the list of requested API came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing is ported. No Lean is added; the README's proposed names were not compared with that repository.
