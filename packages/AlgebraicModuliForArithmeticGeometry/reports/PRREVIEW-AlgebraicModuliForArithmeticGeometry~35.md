# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at fe8df41)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `4276caa`: the folder is as the previous review accepted it, and this round read the pull request's title and description against the head. Their sentences on this folder (§§7.10.3–7.10.4, the suppliers of the route, the conflict with #5289) agree with the head, and the title and the first paragraph now give the same count. Accepted with no finding; one small correction on the description (it does not mention the §7.10.3 that #3027 adds to this README) and two format notes carried from the previous review, none blocking, and nothing is left for a human to decide.

## C01 — The description names #5289's §7.10.3 but not the one #3027 adds at the same place

The description's paragraph on this README says it "is also edited by #5289, which adds a §7.10.3 on another subject", and gives the rule for the second to merge. At its head (`7978d12`) #3027 appends a third §7.10.3 at the end of Layer 7, "Relative representability of Picard sheaves along surjective proper morphisms", and a trial merge of the two heads conflicts in this README at the new units (one passage, where this pull request adds §§7.10.3–7.10.4). The list of shared folders in the description names #3027 for this folder and gives the order rule, but a reader does not learn that the id §7.10.3 is claimed three times.

The second to merge renumbers its addition and its citations. One sentence after the one on #5289 would say it, for example: "#3027 also adds a §7.10.3 there (relative representability of Picard sheaves along surjective proper morphisms); the two heads conflict at the new units only, and the same rule applies: whichever merges later gives its §7.10.3 a number that README does not use and moves its citations with it."

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; algebraic stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the description does not mention #5289's §7.10.3) — repaired for #5289: "AlgebraicModuliForArithmeticGeometry is also edited by #5289, which adds a §7.10.3 on another subject … Whichever of the two merges second gives its §7.10.3 a number that README does not use". #3027's is not named: C01 above.
- C02 (title 105, description 111) — repaired: the title reads "Close 111 declared supplier gaps …" and the first paragraph "closes 111 of these declarations".
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3 smooth charts through rational points (as the description states it) | `𝒳=B(ℤ/2)` over `F_q`, `x` the nontrivial torsor `P=Spec F_{q²}`; `k′=k` | trivial chart: fibre `Isom(triv,P)=P`, 0 `F_q`-points; chart `x`: fibre `Aut(P)=ℤ/2`, 2 `F_q`-points. `k′=k`: `Γ` trivial, `W=V` | Agrees with "a `k`-point lies under a `k`-point of an affine scheme smooth over the stack"; none |
| §7.10.3, Check 2 | `V×_𝒳V` over `x` is `P×P`, `Γ={1,φ}` | diagonal action `(a,b)↦(φa,φb)`: 0 fixed pairs of 4; twisted `(a,b)↦(φb,φa)`: 2 fixed, `(u′,φu′)`, `(φu′,u′)` | Consistent with the route; none |
| §7.10.4 étale neighbourhoods on decent spaces | folded line `L`, point `t²=2`; `𝔸¹_ℚ/ℤ` | invariants of `t↦−t` on `ℚ[t,t⁻¹]`: `ℚ[t²,t⁻²]`, residue field at `t²=2` is `ℚ`; atlas preimage `(t²−2)`, residue field `ℚ(√2)`, degree 2≠1 | Agrees with the description's "same residue field"; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`), §1.14a (`spaceFppfDescent`), §§1.6–1.9, §§1.17–1.23 | yes, at this head (unchanged against `main`) | yes; §1.17 itself is not used | N02; no line of these sections changed since `4276caa` |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9 (and §1.12 in the Checks) | yes | yes | unchanged since `4276caa` |
| Layer 7 Dependencies | SchemeAndStackFoundations §0.8, §1.14a, §§1.3, 1.6–1.9, §§1.17–1.23 | yes | yes | N02 |

- **Changed passages.** None in the folder since `4276caa` (0 lines). Outside it, four READMEs of the pull request's own folders changed (AdelicAlgebraicGroups, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensions, ShimuraVarietiesPartII); the ShimuraVarietiesPartII change touches none of its three citations of §7.10.3 (lines 1180, 1202, 1460), which still name the section and state it within its hypotheses.
- **The pull request's text.** Title and full description (184 lines) read against the head. Against the merge base the folder gains 66 lines and loses 2, two headings (§§7.10.3–7.10.4), no layer and no Lean declaration; the description's sentences on the unit, on its route (§0.8, §1.14a, §7.10.4, Stacks, Decent Algebraic Spaces, Lemma 11.4), on the reference gained and on the gap it replaces (`main`'s ShimuraVarietiesPartII lines 1168, 1190, 1452: "Layer 4 … finite type over F_q") all agree. The three conflict passages it names against #5289 (new units, Layer 7 dependencies, last paragraph of the downstream consumers) are the three a trial merge with `cc53cfa` shows; against #3027 (`7978d12`) the trial merge shows one passage, at the new units (C01).
- **Changes outside the folder.** The pull request changes 51 roadmap folders, README.md and Suggested.lean only, each named as its own; nothing else.
- **Seeded sample.** No sampled target falls in a changed passage; the README flags no locator as unverified. No source locator was reopened this round.
- **Library declarations opened at the pin:** `AlgebraicGeometry.Scheme.residueField` (`Mathlib/AlgebraicGeometry/ResidueField.lean`), cited by §7.10.4.
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.3, 1.6–1.9, 1.12, 1.14a, 1.17, 1.18, 1.23 at this head; ShimuraVarietiesPartII §6.3, Layer 6 Dependencies and its supplier contract (the consumer side).
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous review did; nothing shared, and the unchanged folder moves no ownership. No open pull request drops an id this roadmap cites or cites an id it drops. §7.10.3 is added by #3027, #4856 and #5289, each on its own subject: the second to merge renumbers its addition and its citations (C01).

Source independence: changed passages only; the folder did not change, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- The Stacks tags of §7.10.4 (03I8, 03JX, 03K4, 0EMW, 0BBP, 03ID) were not reopened this round: the text citing them is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
