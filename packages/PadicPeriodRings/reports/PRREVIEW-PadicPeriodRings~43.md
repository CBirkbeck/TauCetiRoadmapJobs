# Review of PadicPeriodRings (pull request #5289 at 770c4ff)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `95512ee`, so this round read the pull request's title and description against the head. Every sentence that describes this folder agrees with it, and the counts of the title and of the first bullets recompute. No finding; the one earlier finding stays deferred to PadicHodgeTheory. Three small corrections and one format note of the previous review, all in text this pull request does not change, still stand and do not block. One point is left for the human reviewers: the source cited most was not read.

## C01 — Untouched text: the supplier table's older Tau Ceti and Mathlib rows, and a sentence of §5.2, name pins that are not the pins

The supplier table has two Tau Ceti rows, "pinned at `2fd255d…`" (line 911) and "pinned at `f98bd9c…`" (line 912), so a reader cannot tell which holds. `lake-manifest.json` pins Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; the Mathlib row (line 910) says `1b1ccf4…`, and §5.2 (line 533) calls `f98bd9c` "later than the dependency pin".

A separate pull request could give the two older rows the manifest's revisions and drop that clause of §5.2. No statement changes.

## C02 — Untouched text: §6.2, *Source* line (line 724), still calls the consumer's realization comparisons finite-`K`

The line ends "the consumer's finite-`K` realization comparisons are separate targets", while Scope and ownership (line 900) says FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5 and R07.3.0 supply these interfaces "over the general base". Dropping "finite-`K`" would make the two agree.

## C03 — Untouched text: References give the wrong page range for Fontaine's *Le corps des périodes p-adiques*

The entry (line 935) says Astérisque 223 (1994), 59–111. The Numdam copy it links gives pp. 59–101; pages 103–111 are Colmez's appendix, which the References list separately.

## N01 — Three names in code font in the unit labels of §§5.7 and 7.5 are declared nowhere

`plusPeriodRingsOverC`, `crisPlusEigenspaces` and `crisPlusTateKernel` (lines 683, 865, 877) are in neither `Suggested.lean` nor the pinned libraries, so a reader who searches for them finds nothing. Writing them as proposed names in prose would settle it.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report, of `95512ee`, has no finding: its R01 of the round before is D01 above. Its C01–C03 and N01 are in untouched text, unchanged, and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.5, kernel of `θ` on `φ=p`, case `p=2` (the description's "includes `p = 2`") | `α=1+β` in characteristic 2; `|α|<1`; `|α|=1`, `α≢1` | `α⁴+α²+ϖα=(1+β)(β²(1+β)+ϖ)`; `|α|>|ϖ|` gives `|α|²≤|ϖ|²`, contradiction; `|α(α+1)|=1` | text's two cases exhaust; 2 residues | none |
| §5.7 Check 3 (`Nφ=pφN`) | `u`; `φ(u)=u` | `N(pu)=−p`, `pφ(−1)=−p`; wrong model: `−1≠−p` | true | none |
| §7.5(2), `m≥1` | `m=0`; `m=1` | `m=0`: `φ(1)=1` survives; `m=1`: `y∈⋂p^kA_cris=0` | true | none |
| Title, "46" | bullets of the description | `32+2+2+5+4+1=46` | agrees | none |
| Description, "35 new units in 12 supplier roadmaps" | rows of its table | `11+6+3+3+2+1+2+1+1+3+1+1=35`, 12 rows | agrees | none |
| Description, "17 stay declared" | rows of its table | `2+1+1+1+1+1+1+1+1+1+2+1+1+1+1=17` | agrees | none |
| Description, "Files changed: 24 README files" and four `Suggested.lean` | diff against the merge base `c62fffa` | 28 files: 24 READMEs; BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields | agrees | none |
| Description on this folder | diff of the folder against `c62fffa` | 52 insertions, 1 deletion: §§5.7, 7.5, a Scope paragraph, a Tau Ceti row; the deletion is "catalogue"→"list" | agrees | none |

The rows of the previous review for §§5.7 and 7.5 and the sampled §§4.2 and 5.5 stand as in the previous review, of `95512ee`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.7 | PerfectoidSpaces §P1.6 | yes, on `main` | functorial tilting | residue map of the tilt |
| §5.7 | PerfectoidSpaces §P1.16 | yes | primitive elements of degree one | — |
| §5.7 | PerfectoidSpaces §P1.17 | yes | `θ` is Mathlib's `fontaineTheta` | — |
| §5.7 | PerfectoidSpaces §P1.18 | yes | primitive kernel of `θ` | — |
| §7.5 | PerfectoidSpaces §P1.17 | yes | `θ` on Teichmüller lifts | — |
| §7.5 | PerfectoidSpaces §P1.18 | yes | a primitive element generates `ker θ` | — |
| §5.7 (prose) | PadicHodgeTheory §0.5 | yes | not a supplier; described accurately | D01 |
| §7.5 (prose) | VectorBundlesAndIsocrystals, *The fundamental untilt sequence and degree-one divisors* | yes | not a supplier | — |
| Scope and ownership | ProetaleCohomologyOfPAdicCurvesAndTowers §§1.2–1.4, 3.2–3.3 | yes, at this head | consumer; its *Needs:* lines cite §§5.7 and 7.5 | — |

- Pull request text: 9 sentences naming this folder read against the head (first bullet, the row of New units, the row for `relative-crystalline-constants`, the LocalGaloisDeformationRings §0.2 *Needs:* sentence, the notes on ProetaleCohomologyOfPAdicCurvesAndTowers, on §7.5 and on statements made twice); none contradicted. The last three lie past the cut of the quoted copy and were read in the live description.
- Consumers checked at this head: ProetaleCohomologyOfPAdicCurvesAndTowers cites §§5.7 and 7.5 in its Conventions, six *Needs:* lines and its supplier contracts; LocalGaloisDeformationRings §0.2 cites §§6.1–6.3 and 7.3; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII keeps its contract against this roadmap.
- Source locators: none reopened; the folder is unchanged and the seeded sample lies in text the previous review covered or that no change touches.
- Library pins: `lake-manifest.json` unchanged since `95512ee` (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), so the 27 declarations opened then stand.
- Cross-roadmap citations resolved: 9 (table above).
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else. The automatic checks all passed.
- README at the merge base against the head: 8 layers, none removed, retitled or added; 2 headings added (§§5.7, 7.5).

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5, which on `main` still constructs it without citing §5.7; its owner is PadicPeriodRings §5.7, the earlier roadmap (D01), and the description says so. Nothing else is shared. The two-adders line of AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder of this pull request.

Source independence: changed passages only; none changed since `95512ee`, so 0 passages compared this round (the previous review compared 3 passages with 2 sources, none shared). Largest share Brinon–Conrad, 31 citing lines, text not available. No layer added, removed or reordered, so contents not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace statements for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's sequence for `Fil^r B_cris^+` (Fontaine 1994, Thm 5.3.7); ProetaleCohomologyOfPAdicCurvesAndTowers uses them for period spaces over `C`. Rests on the README and the two texts read.

## Not verifiable

- Brinon–Conrad, CMI notes: no text in the sources cache; the change cites nothing from them.
- The seeded sample (§§0.3, 1.3, 1.6, 1.8, 2.1, 2.2, 2.5, 3.2, 5.2, 5.4, 5.6, 6.2, 7.3) lies in text no change touches and was not reopened; §§5.7 and 7.5 cite no source.
- "It was derived three times independently during review", in the description's note on §7.5: a statement about the process, not checkable against the head.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (31 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The pull request's changes to this folder cite no source and add no layer.
