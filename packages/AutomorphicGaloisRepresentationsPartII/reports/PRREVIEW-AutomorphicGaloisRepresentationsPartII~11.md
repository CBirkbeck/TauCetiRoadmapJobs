# Review of AutomorphicGaloisRepresentationsPartII (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in this folder since `389e90f`; this round read the pull request's title and description against the head. The description now states the merge order against the eight open pull requests whose heads conflict in this README, and its account of those conflicts was reproduced by trial merges; no sentence of the title or description is contradicted by the head. There is no finding and no small correction. Four format notes on untouched text are carried and do not block. One fact is left to the human reviewers.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 1268 ("mantovan’s"), 1369 ("shin"), 1680 and 2205 ("cH"), 1774 and 1784 ("hLTT") and 2278 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" uses a prefix that roadmap's headings do not carry

On `main` its headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` at lines 2695, 2765 and 4418–4419 would let the citation resolve.

## N03 — Untouched text: AHTW is cited by PDF page, not by the printed folio

Line 33 declares the convention, so no reader is misled, but printed pages are the usual form. "pp.74–78" (line 3212) are printed pp.73–77, "pp.98–99" (line 3171) are printed pp.97–98, and "pp.104–107" (lines 3171 and 3212) are printed pp.103–106.

## N04 — Untouched text: "dimension predicates of PadicPeriodRings §§6.1–6.3, 7.1–7.4" (lines 118–119) uses a name the supplier does not give

PadicPeriodRings §7.3 is headed "Comparison-isomorphism predicates, implications and coefficient independence" and defines its predicates by bijectivity of the comparison maps. "Comparison-isomorphism predicates" would match the supplier's words.

## Previous findings

- The previous review, of `389e90f`, had no finding (no R01).
- Its C01 (no merge order against the conflicting open pull requests) — repaired: the description now names the eight pull requests, the two conflict places in this README, and "Whichever of a pair merges second merges `main` in and keeps both edits".
- Its N01–N04 — not repaired: the folder is unchanged since `389e90f`; carried above as N01–N04.

<details><summary>What was checked</summary>

- The folder: `git diff 389e90f..4f8d072` is empty for it. Against `main` it is the 397-line change the previous review read (one new unit at the end of Layer AG2.0, one sentence on that layer's Dependencies line, one in Scope, three supplier-contract entries); no heading, layer or item removed; no Lean change.
- The title and description, sentence by sentence against the head:
  - "Adds twelve sections to six existing roadmaps", the table, "README files only (6); no Lean file changes": six README files changed, twelve new headings (1 + 3 + 2 + 3 + 2 + 1), each at the title the table gives.
  - "Three existing sentences are amended" (QuaternionicModularForms): a word-level comparison with `main` finds exactly three places where old words go ("holomorphic realisations at real split places,"; "theory." before the added exception; "Field-valued"), each as described. In the other five READMEs the only old words that change are the full stop of QuaternionArithmetic 3.4's needs line, which becomes "; 0.8 for …", as the first paragraph says.
  - Skipped identifiers: ArithmeticFuchsianGroups has headings 1.5, 1.8, 1.9; QuaternionicModularForms 2.6, 2.8, 2.9 and 3.3, 3.5.
  - "One new citation between the six roadmaps": in the added lines only HodgeTateAndCanonicalSubgroups names another of the six as a supplier (HilbertModularVarietiesAndShimuraCurves §§H2.2, H2.2b, H2.5, H2.6, H2.10; the first four were cited before), and HilbertModularVarietiesAndShimuraCurves gains the matching consumer sentence.
  - "Ranges stated on purpose": H2.10 and 5.15 at the head state every p∤N, `p=2` and the primes dividing disc(F) included; 5.15's route runs the Frobenius-element argument on `X^ord`, irreducible by H2.10 (ii), with the points supplied through H2.10 (iii); R18.2.19 states the relation for the upper-triangular elements of the infinite-level tower and no `T_v` relation at maximal level; 2.8 opens with "a quaternion division algebra over `F`, definite or not".
  - Source list: the source lines of H1.11 (Rapoport §2.9.1), H2.10 and 5.15 (Deligne–Ribet §4, (4.5), (4.6); Deligne–Pappas introduction and §2.4), R18.2.19 (Carayol §§9.4, 10.1–10.4; §§1.6.1–1.6.4) carry these locators.
  - Named declarations: `TauCeti.QuaternionAlgebra.map` in 0.8, `TauCeti.RealSplitting` in 1.8–1.9, `TauCeti.stabilizerWeightedPairing` with its Hecke-operator lemma in 3.5, `glnHeckePolynomial` in the eigensystem unit; the `GL_1(B)` case of AA.1.2 "derived here" and "not consumed" in 0.8.
  - The conflict paragraph: trial three-way merges of this head with the heads of #3925, #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629. #3925 merges cleanly. The other eight conflict in this README in two hunks each (the new unit against a unit "Algebraic-character tensor of compatible data"; the AG2.0 Dependencies line against "…; AG2.P; SmallRamificationAnd…"). All but #4172 also conflict in QuaternionArithmetic in two hunks (3.4's needs line; the Layer 4 and 5 item after "3.4 also needs §0.8."), their side citing AdelicAlgebraicGroups by section. #3925 and #4629 carry `AG2.0.n` headings (13 and 14); the others none.
- Automatic checks: the worker's run passes every check. The check that every supplier is earlier in the merge order (so that no supply runs upward or in a cycle) reports 34 roadmaps, 193 edges, 0 problems. `Suggested.lean` elaborates with `sorry` warnings at lines 42 and 89 only.
- Open pull requests: none drops an id this README cites; this one drops none; no id added twice.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `P_v(t^∨;X)` has roots `q^{n−1}/β` (871–874) | `n=3`, `e₁=t₁`, `e₂=qt₂`, `e₃=q³t₃` | `q²e₂/e₃=t₂/t₃`; `q⁴e₁/e₃=q·t₁/t₃`; `q⁶/e₃=q³/t₃`: the coefficients of `P(t^∨)` | holds |
| `P_v(t.recip)=P_v(t)^{rec}` (875–878) | `n=3`, `recip_i=q^{−2i}t_{3−i}/t₃` | `q⁻²t₂/t₃=e₂/e₃`; `q·q⁻⁴t₁/t₃=e₁/e₃`; `q³q⁻⁶/t₃=1/e₃` | holds |
| Rank-two dictionary (742–745) | `n=2` | `X²−t₁X+q t₂` with `a=t₁`, `d=qt₂` | as stated |

The rows for the other statements stand as in the previous review, of `389e90f`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §§3a.1, 3b.1, 3b.2 | yes, on `main` | yes | headings found again this round; content as read at `389e90f` |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §§1.2, 1.7, 1.8, 2.1, 2.2, 5.1, 5.3 | yes, on `main` | yes | same |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §§5.8a, 5.8b | yes, on `main` | yes | same |

- Source locators checked against the text: none this round (no changed passage; the seeded sample lies in untouched text and was read at `389e90f`).
- Library declarations opened at the pin: none new; the folder is unchanged.
- Cross-roadmap citations resolved: 12 supplier section headings of the new unit found on `main`.
- Description: 9 trial merges, word-level comparison of the 6 READMEs with `main`, 5 sections of the other folders read for the description's account of them (H2.10, 5.15, R18.2.19, 2.8, the source lines of H1.11).
- Automatic checks: all pass in the worker's run. The check of the direction of supply against the merge order reports 34 roadmaps, 193 edges, 0 problems: no upward or cyclic supplier.
- Elaboration: `sorry` warnings at lines 42 and 89, nothing else.

Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared, as at `389e90f` (the folder and the lists are unchanged). The rank-two eigensystem is owned by AutomorphicFormsOnReductiveGroups §§5.8a–5.8b on `main`; the new unit compares with it and does not restate it.

Source independence: changed passages only; none changed since `389e90f`, so nothing was compared this round. As at `389e90f`: 6 passages compared with 3 supplier texts, none shared; largest share ACC+, 25 of 151 source parentheticals; no layer added, removed or reordered, so the contents were not compared.

Research link: the new section is the good-place interface in which the existence theorems of Harris–Lan–Taylor–Thorne (2016) and Allen et al. (ACC+, 2023, Theorem 2.3.2, Definition 2.3.6) are stated; the README's AG2.0 text and bibliography.

## Not verifiable

- The description's runs of its cycle and topic scripts ("the same 84 dependencies dropped for cycles, 29 strongly connected components and 470 unresolved references") were not rerun.
- The description's statement that its sources were read "in an open copy" was checked only as far as the locators the sections carry; the sources of the other five folders were not opened in this review.
- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorems 2.3.3, 2.3.5 and 2.3.7, cited in the sampled targets: no text in the sources cache. The sample lies in untouched text.

Automatic checks set aside as false positives: a run of the checks by hand reports the pull request's other four changed READMEs (ArithmeticFuchsianGroups, HodgeTateAndCanonicalSubgroups, QuaternionArithmetic, QuaternionicModularForms) as changes outside the folder that are not supplier additions; they are the pull request's own folders, each with its own review, and the pull request changes nothing outside its six folders.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in the first hypothesis of Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` meets the `l`-adic places, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place, since primes with Frobenius complex conjugation rule out every finite `S` otherwise; affects a stated result.

## For the human reviewers

- **Licence.** The description says the list of requested API came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing is ported. No Lean is added; the README's proposed names were not compared with that repository.
