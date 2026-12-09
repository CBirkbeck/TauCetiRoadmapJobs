# Review of AutomorphicPadicLFunctionsPartII (pull request #4811 at 9025d40)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `27d4498`, together with a reading of the pull request's title and description against this head. The change drops the citation of ClassFieldTheory §13.2 from the *Needs:* line of §5.7 and from the Layer 5 Dependencies, which repairs the earlier small correction: §5.7 involves no prime p and its route uses ray classes only. The remaining citations of §13.2 (§8.3, the Layer 8 Dependencies, the supplier contract) were checked again against §13.2 as it stands at this head, which changed since the last review and still states all four clauses. Accepted, with no small correction and three format notes carried over, none blocking; one question for the author about the description, and one bookkeeping point for the human reviewers.

## N01 — Repeated entries in two Dependencies lines

The Layer 5 Dependencies (line 874) list "GlobalNumberFields Layers 9–10" and then "GlobalNumberFields Layers 2, 7 and 9"; the Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice. The Layer 5 line was edited again here and could be tidied in passing.

## N02 — Untouched text: AlgebraicTopology is cited by its former Stage numbering

README.md, seven citations of "AlgebraicTopology Stage 5/6/8" (in the *Needs:* lines of Layers 1, 2 and 7 and in the supplier contracts). They still resolve through that roadmap's table of former anchors; the present names are Layers 5, 6 and 8 with their §k.m sections.

## N03 — Untouched text: two locator slips in §6.1 and §7.3

README.md §7.3 (line 1057): equations (5.5.9)–(5.5.11) of KS-v4 are all on p. 72. §6.1 (line 884): "Propositions 5.4–5.6" takes in 5.5, which is a Lemma.

## Questions for the author

- The description says that gap declarations "become ordinary citations". In this folder the token `gap:ray-tower-tame-unit-kernel` stood at five places on `main`; at three it becomes the citation of ClassFieldTheory §13.2 (§8.3, the Layer 8 Dependencies, the supplier contract), and at two (the *Needs:* line of §5.7, the Layer 5 Dependencies) it is deleted together with its ClassFieldTheory entry, because §5.7 does not use the ray tower. Does the description say so somewhere? The quoted description is cut before its end, so I could not tell; if it does not, one sentence would do: "In AutomorphicPadicLFunctionsPartII, §5.7 and the Layer 5 Dependencies no longer cite ClassFieldTheory: the complex integrality theorem uses ray classes only."

## Previous findings

The previous report had no finding (no R-numbered remark); its other remarks are accounted for here.

- Earlier C01 (§5.7 cites §13.2) — repaired: the *Needs:* line of §5.7 now reads "§5.6; §5.1; GlobalNumberFields Layers 2, 7 and 9", and the Layer 5 Dependencies no longer name ClassFieldTheory. No new problem: §5.7's statement and route name no Artin map and no p.
- Earlier N01 — not repaired: both repetitions stand (lines 874 and 1262). Carried as N01.
- Earlier N02 — not repaired: "AlgebraicTopology Stage 5/6/8" stands. Carried as N02.
- Earlier N03 — not repaired: both locators stand. Carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §5.7 (its *Needs:* line changed): does it need the `f·p^∞` tower? | L=ℚ(i), p=5, f=(2+i) | §5.7 applies (no p in it); §13.2 does not: true kernel of `Cl_(5(2+i)) → Cl_(2+i)` has order 80/4=20, `(O/5)^×/U_f` order 16 | Dropping §13.2 is right; none |
| §5.7 Check, raw factor (same section) | χ=λ⁻⁴, c=(7), c′=(3) | (81−1)(49−2401) = −188160; ÷(2401·81): (80/81)(−48/49) = −1280/1323 | Agrees; none |
| §5.7 two conductor cases vs KS-v4 Thm 4.10, p. 51 | f≠O_L; f=O_L | Factors (χ(c)Nc−1) and (1−χ(c′))(χ(c)Nc−1); rings `O_E R[1/(f Nc)]`, `O_E R[1/N(cc′)]` on both sides | Unchanged statement; none |
| Contract sentence (line 1317) vs ClassFieldTheory §13.2 at this head | L=ℚ(i), p=5, f=(3), level n | `#Cl_(3·5^n)` = 8·16·25^(n−1)/4, `#Cl_3` = 2, kernel 16·25^(n−1) = `#(O/5^n)^×`, U_f = 1 | Agrees with §13.2's level sequence; none |
| Direction of the unit inclusion (§8.3, cites §13.2) | u=7, f=(3), χ((λ))=λ⁻⁴ | λ=7≡1 mod 3: χ((7)) = 7⁻⁴; §13.2 gives ι(u) = `globalArtinMap(u_p)⁻¹`, so χ(Art(7_p)) = 2401 | Matches the §8.3 Check; none |
| §13.2 Check used by the contract (f with U_f = 1) | L=ℚ(i), f=(1+i)³ | `#(O/f)^×` = 8·(1/2) = 4; i−1 has valuation 1, −2 valuation 2, both < 3: μ₄ injects, hence onto; U_f = 1 | Agrees; none |

The rows for the untouched statements stand as in the previous review, of `27d4498`.

- Seeded sample: of the fifteen targets, "5.7 Regularized integrality and algebraicity" lies in the changed passage and was checked (KS-v4 Theorem 4.10 and its proof in §4.4, pp. 51–53, cited by locator; the statement and the two conductor cases as in the rows above). The other fourteen are untouched and unaffected.
- Cross-roadmap citations resolved: ClassFieldTheory §13.2 at this head (heading at its README line 1870; its four items, transitions and limit, level kernel, limit sequence, idelic description, all present after that README's changes since `27d4498`; hypotheses "f prime to p", trivial infinite part, as the contract sentence says; its consumer sentence at line 2048 names this roadmap). GlobalNumberFields Layers 2, 7 and 9 stay on the §5.7 line as before.
- Revision against the base: 10 lines changed, 0 headings removed or added, 9 layers at the merge base and 9 here, no Lean declaration removed, added or restated.
- Library declarations: none newly cited; `Suggested.lean` unchanged since the base.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 67 and 91); no `set_option`, no `lemma`.
- Dependency check output: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed on this head. Changes outside this folder lie only in the other roadmap folders of this pull request.
- Pull request text: title and the quoted part of the description read against the folder's change (one gap token replaced by the citation of the new ClassFieldTheory §13.2; no section, headline or declaration removed); no sentence contradicted by this head. The table of new sections lists §13.2 under ClassFieldTheory; the conflict with the open revision that rewrites the §8.3 *Needs:* line is covered by the description's sentence on rebasing.

Overlap check: read NonordinaryCMSpecialValues, ModularIwasawaMainConjecturesPartII, GrossZagierAndArithmeticHeights (scopes as in the previous review; the change touches no owned object); the unit kernel of the `f·p^∞` tower is owned by ClassFieldTheory §13.2; nothing else shared.

Source independence: changed passages only; the two changed lines are citation lists with no prose, so 0 passages compared; largest share KS-v4 (the README's main source, 56 of 66 locators by the earlier count, not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for ordinary CM types (Theorem 5.27), which the source relates to Colmez–Schneps 1992. Rests on the README's references and KS-v4 as read.

## Not verifiable

- The part of the pull request's description after the cut of the quoted text was not read (see the question above).
- KS-v4 is cited by locator (waived text); Theorem 4.10 was not re-read in this round beyond the earlier review's reading.
- Statements of untouched, unaffected sections were not recomputed.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is, as for f=O_L); affects the proof.

## For the human reviewers

- The package design's gap list no longer has `ray-tower-tame-unit-kernel`, but lists `unit-type-classification` and `hecke-padic-avatar` (supplier GlobalNumberFields), which the README declares neither here nor on `main`. The README declares 9 gap slugs, the design 11.
