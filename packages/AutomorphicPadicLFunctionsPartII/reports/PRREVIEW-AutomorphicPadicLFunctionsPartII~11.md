# Review of AutomorphicPadicLFunctionsPartII (pull request #4811 at a6f7a80)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `9025d40`: the folder is unchanged, so this round read the pull request's title and description against the folder's change and against this head. No sentence of them is contradicted by this head; the description leaves one detail of this folder's change unstated (C01). Accepted, with two small corrections and three format notes carried over, none blocking; one bookkeeping point is left for the human reviewers.

## C01 — The description does not say that §5.7 and the Layer 5 Dependencies stop citing ClassFieldTheory

A reader of the description expects every gap token to turn into a citation ("51 gap declarations become ordinary citations"). In this folder `gap:ray-tower-tame-unit-kernel` stood at five places on `main`: at three it becomes the citation of ClassFieldTheory §13.2 (the *Needs:* line of §8.3, the Layer 8 Dependencies, the supplier contract), and at two (the *Needs:* line of §5.7, line 829, and the Layer 5 Dependencies, line 874) it is deleted together with its entry "ClassFieldTheory Layers 11–13". The deletion is right (§5.7 has no prime p and its route sums over ray classes only), but the description, read in full, does not name this roadmap at all.

One sentence would do, for instance after the paragraph on ClassFieldTheory: "In AutomorphicPadicLFunctionsPartII, §8.3, the Layer 8 Dependencies and the supplier contract cite ClassFieldTheory §13.2; §5.7 and the Layer 5 Dependencies no longer cite ClassFieldTheory, since the complex integrality theorem uses ray classes only."

## C02 — Untouched text: nine supplier statements are still declared as gaps

The README, as on `main`, still marks nine supplier statements with `gap:` tokens and "must provide" contracts (equivariant-poincare-limit, torus-cap-projection, borel-bundle-currents, current-residue-trace, hecke-motive-periods, critical-cm-deligne-period, ordinary-cm-pairings, integral-multivariate-amice, bounded-fraction-criterion), so those statements have no owner. This pull request, whose subject is closing such declarations, closes one of this roadmap's ten. Not introduced here and not blocking; the repair for each is the one applied to the ray tower: state it in the named supplier as a new section at the end of its layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Repeated entries in two Dependencies lines

The Layer 5 Dependencies (line 874) list "GlobalNumberFields Layers 9–10" and then "GlobalNumberFields Layers 2, 7 and 9"; the Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice.

## N02 — Untouched text: AlgebraicTopology is cited by its former Stage numbering

Seven citations of "AlgebraicTopology Stage 5/6/8" (in the *Needs:* lines of Layers 1, 2 and 7 and in the supplier contracts). They still resolve through that roadmap's table of former anchors; the present names are Layers 5, 6 and 8 with their §k.m sections.

## N03 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057): equations (5.5.9)–(5.5.11) of KS-v4 are all on p. 72. §6.1 (line 884): "Propositions 5.4–5.6" takes in 5.5, which is a Lemma.

## Previous findings

The previous report had no finding (no R-numbered remark); its other remarks are accounted for here.

- Earlier N01 — not repaired: both repetitions stand (lines 874 and 1262). Carried as N01.
- Earlier N02 — not repaired: "AlgebraicTopology Stage 5/6/8" stands. Carried as N02.
- Earlier N03 — not repaired: both locators stand. Carried as N03.
- Earlier question to the author (does the description state the two deleted citations?) — answered by reading the whole description: it does not. Now C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Contract sentence (line 1317) vs ClassFieldTheory §13.2, case f=O_L | L=ℚ(i), p=5, f=(1), level 1 | `#Cl_5` = 16/4 = 4, `#Cl_1` = 1, kernel 4; `(O/5)^×` order 16 modulo all units μ₄: 4 | Agrees ("full unit closure" at f=O_L); none |
| Same, f≠O_L | L=ℚ(i), p=5, f=(3), level n | `#Cl_(3·5^n)` = 8·16·25^(n−1)/4; `#Cl_3` = 2; kernel 16·25^(n−1) = `#(O/5^n)^×`; U_f = 1 | Agrees; none |
| §5.7 Check, raw factor (the section whose citation the description omits) | χ=λ⁻⁴, c=(7), c′=(3) | 80·(49−2401) = −188160; ÷(2401·81=194481): both ÷147 gives −1280/1323 | Agrees; none |
| §5.7 needs no `f·p^∞` tower | statement and route read at lines 815–829 | no p, no Artin map; route "sum §5.6 over ray classes" | Dropped citation is right; none |

The diff since `9025d40` changes no statement; the rows for the untouched statements stand as in the previous review, of `9025d40`.

- Seeded sample: none of the fifteen targets lies in a changed passage (the folder did not change); no source locator was re-read this round.
- Cross-roadmap citations resolved: ClassFieldTheory §13.2 at this head (heading at its README line 1870, consumer sentence at line 2048); that README's changes since `9025d40` rename Tau Ceti declarations in Layers 3 and 14 and Scope only, and leave §13.2 untouched.
- Revision against the base: 10 lines changed (5 in, 5 out), 0 headings removed or added, 9 layers at the merge base and 9 here, no Lean declaration removed, added or restated.
- Library declarations: none newly cited; `Suggested.lean` unchanged since the base.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 67 and 91); no `set_option`, no `lemma`.
- Dependency check output: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed on this head. Changes outside this folder lie in the other roadmap folders of this pull request and in files that differ only because `main` moved since the previous head.
- Pull request text: title and the whole description (read from the pull request, about 29,800 characters) against the folder's change. It states that consumers' gap tokens become citations, lists §13.2 among ClassFieldTheory's new units with its sources, and states the order for textual conflicts with the broad open revisions ("whichever merges second is rebased on the other"), which covers the conflict in this README with the revision that divides layers into sections. It names this roadmap nowhere (C01). No section, headline or declaration of this folder is removed, and none is said to be.

Overlap check: read NonordinaryCMSpecialValues, ModularIwasawaMainConjecturesPartII, GrossZagierAndArithmeticHeights (scopes as in the previous review; nothing in the folder changed); the unit kernel of the `f·p^∞` tower is owned by ClassFieldTheory §13.2; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share KS-v4 (56 of 66 locators by the earlier count, not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for ordinary CM types (Theorem 5.27), which the source relates to Colmez–Schneps 1992. Rests on the README's references and KS-v4 as read.

## Not verifiable

- KS-v4 is cited by locator (waived text); no locator was re-read in this round.
- Statements of the untouched sections were not recomputed beyond the rows above.
- The counts in the description (51 declarations, 27 consumer roadmaps, 17 suppliers) concern the whole pull request and were not recounted in this folder's review.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is, as for f=O_L); affects the proof.

## For the human reviewers

- The package design's gap list no longer has `ray-tower-tame-unit-kernel`, but lists `unit-type-classification` and `hecke-padic-avatar` (supplier GlobalNumberFields), which the README declares neither here nor on `main`. The README declares 9 gap slugs, the design 11.
