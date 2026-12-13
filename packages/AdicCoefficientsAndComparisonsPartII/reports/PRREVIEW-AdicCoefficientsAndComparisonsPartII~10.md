# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at 1e7b061)

**Verdict:** accepted

**Summary.** Accepted with no findings. Since the last reviewed head the folder changes only locators: every remaining reference to a line of a text extraction in Layers PA.5, PA.6 and the Worked examples is dropped, and the three places that had nothing else now cite a theorem, proof step and printed page, each of which agrees with the source. The title and the description's prose agree with this head for everything they say of this roadmap. Two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: two supplier contracts are still declared, not cited

Under `## Exact supplier contracts` the README still asks suppliers for two statements no roadmap states: the factorization of a finite-type quasi-separated morphism through a closed immersion into a finitely presented one (SchemeAndStackFoundations, line 1690) and descent of log smoothness along a surjective Kummer étale cover of the source (CrystallineCohomology, line 1722, used in the Dependencies of Layer PA.4, line 1032). Both were on main before this pull request, the description says they stay, and they do not block.

Each could be stated in its supplier as a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 0; CrystallineCohomology CR.5:log-algebra) and cited here, or stated in this roadmap where it is special to it.

## C02 — The description's merge-order block does not name #4629 among the pull requests that change this roadmap

In the generated block between `<!-- merge-order -->` and `<!-- /merge-order -->`, the line for this folder reads "`AdicCoefficientsAndComparisonsPartII`: **this pull request**. Also changed by #4628 (roed-math), #5417 (roed-math)." Pull request #4629 ("Divide the remaining large layers into sections") also changes this roadmap's README: its list of changed files contains `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/README.md`, and a three-way merge of its head `9ca8f3b` with this head over their common base `c62fffa` leaves 3 conflicting hunks in that file (#4628 likewise leaves 3). A reader of the block therefore does not learn that whichever of #4629 and this pull request merges second must be rebased in this folder.

The line would be right as "Also changed by #4628 (roed-math), #4629 (roed-math), #5417 (roed-math)."

## N01 — The proviso on strict localizations is always met

The contract on LefschetzPencilsAndVanishingCycles §0.16 restricts the strict-localization instance to quasi-excellent strict local rings, while the route of §PA.4.4 (line 949) lists strict localizations without proviso. For the X of §PA.4.4 the proviso always holds, since quasi-excellence is stable under strict henselization (ilo14, Exposé I, §8); a clause saying so would remove the apparent mismatch.

## Previous findings

- none: the previous report (of `26362ff`) had no findings. Its two small corrections and one format note:
- C01 (two declared contracts) — not repaired: lines 1690 and 1722 still read "What SchemeAndStackFoundations must provide …" and "What CrystallineCohomology must provide …" (C01 above; not blocking).
- C02 (40 lines with extraction line numbers) — repaired: no line of the README gives a line number of a text extraction; lines 1354, 1368 and 1617 now cite theorem, proof step and printed page.
- N01 (strict localizations) — not repaired: the route of §PA.4.4 is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Example of Layer PA.5 (line 1354): blow-up of a smooth special-fibre point of `A¹_R` is semistable, not stable | Exceptional `E ≅ P¹` meeting one other component in one node, no marked point | `deg ω_{(C′,D′)}|_E = −2 + 1 = −1 < 0`; stability needs relative ampleness, i.e. positive degree on every contracted component | Agrees with temkin10 Theorem 1.1 (stable iff ω relatively ample) | None |
| Same Example, new locator "temkin10, Theorem 1.1, arXiv v3 p. 3" | temkin10 line 104 | Theorem 1.1 stands under the running head numbered 3 (file page 3; front page stamped arXiv v3) | Locator correct | None |
| Same Example, new locator "ilo14, Exposé VI, Proposition 1.9, arXiv v1 p. 70" | ilo14 line 3126; node `uv = π` | Proposition 1.9: nodal curve over a log regular pair, smooth off T, is log smooth; file page 76 − 6 = printed 70. Chart `1 ↦ (1,1)`: cokernel `ℤ²/ℤ(1,1) ≅ ℤ`, torsion-free | Locator correct; value agrees | None |
| Route of §PA.6.1, Step 5 (line 1368): smoothness of the generic curve by Bertini or by a purely inseparable alteration, "ilo14 X proof of Theorem 3.5, Step 5, pp. 163–164" | ilo14 lines 7561–7581 | Step 5 opens on printed 163 (file 169); Bertini needs k perfect and infinite; the inseparable alteration of Y ends on printed 164 (running head "164 X. GABBER'S MODIFICATION THEOREM"). Degree `p^n`, a P-number when p ∈ P; characteristic 0: degree 1 | Locator and both hypotheses as in the source | None |
| Example of Layer PA.6 (line 1617): char(X)-alteration over `F₃` has degree `3^n`; ℓ = 2 theorem over a henselian trait of residue characteristic 3 has odd degree | `F₃`; `Q`; residue characteristic 3 | char(X) = {3}: degrees `3^n`, odd; over Q char(X) = ∅: degree 1; ilo14 X Theorem 2.4 with ℓ = 2 invertible: degree prime to 2 | True on each instance | None |
| Same Example, new locators "temkin17, Theorem 1.2.5, p. 99; ilo14, Exposé X, Theorem 2.4, arXiv v1 p. 152; dp23, proof of Proposition 3.4, arXiv v2 pp. 8–9" | temkin17 line 108; ilo14 line 6985; dp23 lines 350–377 | Running head 99 (file 3 + 96); file 158 − 6 = 152; Proposition 3.4 and its proof begin on printed 8, the use of ILO X Theorem 2.4 with ℓ = 2 is on 9 | All three correct | None |
| Retained locators of sampled targets 5.3, 5.4, 6.2, 6.6, 6.8, 6.11a after the line numbers were dropped | temkin10 lines 140, 156; temkin17 lines 1078, 1121, 149; ilo14 line 6985; moretbailly89 lines 188, 291; jannsen16 line 1052; dejong96 line 1447 | Printed pages read from the running heads: 3, 4; 123, 124, 100; 152; 165, 168; 24; 88 | Each equals the page the README gives | None |
| Description: "six Examples and one citation in the route of §PA.6.1 … cite the theorem, section or proof step and its page instead" | Diff against main | Examples re-cited: 4 at the earlier head + line 1354 (Layer PA.5) + line 1617 (Layer PA.6) = 6; route citation: line 1368 | True | None |
| Description: "An Example of its Layer PA.2 no longer cites Temkin's Theorem 3.2.12 for an Artin–Schreier computation" | main line 677 against head line 677; `u^p − u = t⁻¹` over `F_p(t)` | main ended "(temkin17 line 858)", the line of Theorem 3.2.12; head ends at "p = 3". `v(u^p) = −1` gives `v(u) = −1/p`, e = p | True; computation elementary | None |
| Description: this roadmap "cites LocalFieldsRamificationPartII §0.4, and LefschetzPencilsAndVanishingCycles §0.13 … and §0.16" | README contracts; supplier on main | README consumes "GF.0/maximal-p-extension", which the supplier's own table maps to its §0.4 "Maximal prime-supported extensions" (separable form included); §§0.13, 0.16 cited at lines 912, 955 | True | None |
| Description: "2 more declarations are settled in their consumer"; "keeps two other declarations" | Contract tokens removed and kept against main | Removed: 5 slugs (3 became citations, 2 settled in place); kept: 2 (lines 1690, 1722), statements unchanged | True | None |
| Title "Close 47"; "24 README files" and the Lean files named | Description's bullets; files changed against main | 33 + 2 + 2 + 5 + 4 + 1 = 47; 24 README files and 5 `Suggested.lean` files, all in the 24 folders the pull request names | Agrees | None |
| Merge-order block: pull requests that change this folder | Changed-file lists and three-way merges of #4628, #4629, #5417 | #4628: README, 3 conflicting hunks; #4629: README, 3 conflicting hunks; #5417: `metadata.toml` only | Block omits #4629 | C02 |

The rows for untouched statements stand as in the previous review, of `26362ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §PA.6.1, route (line 1368) | SchemeAndStackFoundations §0.9 | yes, on main | yes: limits of schemes with affine transition maps and spreading out, used for the descent from an infinite P-extension | citation untouched by the diff |
| §PA.6.1, route (line 1368) | SchemeAndStackFoundations §4.13 | yes, on main | yes: Bertini smoothness over an infinite field | the route adds "perfect", as ilo14 does |
| §PA.6.1, route (line 1368) | CrystallineCohomology CR.5:log-algebra.2 (Log fiber products) | yes, on main | yes: fs fibre product by saturation, with the induced modification of the underlying scheme | — |
| §PA.6.1, route (line 1368) | CrystallineCohomology CR.5:log-algebra.4 (Log smoothness over log regular schemes) | yes, on main | yes: log smooth over log regular, fs and locally noetherian, is log regular | — |

- Incremental re-review of 80 changed lines since `26362ff` (40 insertions, 40 deletions, README only): line-number references removed from all 40 changed lines, three of which are re-cited by theorem, proof step and page. Layers: 7 at the merge base, 7 at the head, same ids and titles; no heading and no Lean declaration added, removed or restated.
- Source locators checked against the text: 6 new (temkin10 line 104; ilo14 lines 3126, 6985, 7561–7581; temkin17 line 108; dp23 lines 350–377) and 10 retained (table above), each against the page number printed in the running head.
- Library declarations opened: none new; the diff touches no library name.
- Cross-roadmap citations resolved: 4 in the changed route of §PA.6.1 (table above), and LocalFieldsRamificationPartII §0.4 on main for the description's sentence.
- Pull request text: the title and the full live description read against the head; every sentence about this roadmap computed (table above). No section, headline or declaration is removed; no supplier added or dropped.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0; the only warnings are two `sorry` (lines 127, 137); 6 declarations, unchanged.
- Automatic checks: all passed on this head; the two inherited supplier gaps are C01. Dependency check output: `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none outside the 24 roadmap folders the pull request names. AlgebraicModuliForArithmeticGeometry §7.10.3, added by three pull requests (the second to merge renumbers its addition and its citations), is not cited by this roadmap.

Overlap check: read LocalUniformization (main), ToroidalSemistableReduction (main), LogicAndDefinabilityInNumberTheoryPartII (main); nothing shared with the change, which alters locators only; the owners recorded in the previous review stand.

Source independence: changed passages only; 3 changed passages (the Examples at lines 1354 and 1617, the Step 5 sentence of §PA.6.1) compared with 4 sources (temkin10 §1; ilo14 VI Proposition 1.9 and X Theorem 3.5, Step 5; temkin17 Theorem 1.2.5; dp23 proof of Proposition 3.4), none shared; largest share ilo14, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers PA.2–PA.6 lead to desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); rests on the README's summary and temkin17 §§2–3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reported the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (README line 1692) as found nowhere; it is declared in that roadmap's own `Suggested.lean`, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
