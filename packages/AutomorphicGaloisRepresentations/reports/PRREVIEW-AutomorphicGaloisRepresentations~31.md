# Review of AutomorphicGaloisRepresentations (pull request #7288 at 7022c62)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `d021023`. The two narrowed `*Needs:*` items (§0.4 and §1.5a, from the layer AG2.P of AutomorphicGaloisRepresentationsPartII to its §AG2.P.2) were read against that section on `main`: it states the finite-coefficient period functors, the Hodge-label convention and the crystallinity criterion that the two sections use, and nothing either section uses lies in §§AG2.P.1 or AG2.P.3–AG2.P.5. No finding; two small corrections (one on the description, one on untouched text) and one format note, none blocking. Nothing is left for a human to decide.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (on main) | yes: period functors of a finite-coefficient representation with the commuting coefficient action, restriction to a finite extension, the crystalline criterion | changed; §0.4 uses no monodromy theorem (§AG2.P.1), trace adapter (§AG2.P.3) or compatible-system data (§§AG2.P.4–AG2.P.5) |
| §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (on main) | yes: `D_cris` with the labelled `K⊗E` factors, in the convention `HT(ε)=−1` that §1.5a's "`ε_ℓ^{−i}` of `D_HT` degree `i`" uses | changed |
| §0.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, all fifteen headings | yes (`B_dR^+` and its filtration, crystalline rings and Frobenius, invariant functors) | unchanged item |
| §0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes | yes (finite-coefficient period functors, labelled Sen operators for the Sen polynomial) | unchanged item |
| §0.4 | RigidAnalyticGeometry Layers 1 and 6 | yes | yes (affinoid algebras; gluing over admissible affinoids) | unchanged item |
| §1.5a | LocalGaloisDeformationRings §1.6 | yes | yes (the Fontaine–Laffaille condition with coefficients) | unchanged item |
| §1.5a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.9, R07.3.12–R07.3.17 | yes, all seven headings | yes (tame inertia on simple objects; lattices on the safe interval) | unchanged item |
| §1.5a | ArithmeticGaloisRepresentations §2.3 | yes | yes (characters of inertia) | unchanged item |

## C01 — The description states no order against #4629, which rewrites the same two lines

The open pull request #4629 ("Divide the remaining large layers into sections") changes the same two `*Needs:*` items, in §0.4 and §1.5a, to the same section, written with a comma instead of parentheses ("§AG2.P.2, finite-coefficient period API;" and "§AG2.P.2, finite-coefficient periods."). The two heads therefore conflict textually in `TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md` although they agree on the citation, and whoever merges second has to resolve it. A sentence in the description would settle it, for example: "#4629 makes the same two citations with other punctuation; whichever merges second takes the first's wording of these two lines."

## C02 — Untouched text: "How to read the build" says every internal prerequisite points backward, while §0.7 uses §3.10

`README.md`, "How to read the build" (line 90): "The internal prerequisites of each subsection point backward in this build." §0.7's needs paragraph (line 1174) says the tensor identification uses §3.10, and the Layer 0 Dependencies paragraph explains it. The change does not touch or affect either place. A clause naming the exception would make the sentence true; for a separate pull request.

## N01 — Untouched text: the Dependencies paragraph of Layer 1 names neither supplier of §1.5a's coefficient comparison

`README.md`, Layer 1 `### Dependencies` (line 1470) lists ModularForms, ModularCurvesPartII, ArithmeticGaloisRepresentations and FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3, but not LocalGaloisDeformationRings §1.6 or AutomorphicGaloisRepresentationsPartII §AG2.P.2, both on §1.5a's `*Needs:*` line. Adding them would let the paragraph be read alone; for a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.5a label convention against §AG2.P.2 | `ℚ_ℓ(1)` and `ℚ_ℓ(−i)`, `K=ℚ_ℓ` | `D_dR(ℚ_ℓ(1))=K·t⁻¹`, jump `−1`, `φ=ℓ⁻¹`; `ℚ_ℓ(−i)`: `t^i`, jump `i`. §AG2.P.2: label `−1`, Frobenius `ℓ⁻¹`; §1.5a: `ε^{−i}` degree `i` | agree | none |
| §1.5a Check, jump 1 | `V` and `U_S` | `V`: `ε⁻¹`, degree `+1`; dual `ε`, degree `−1` | agrees with §AG2.P.2's Tate-line Check | none |
| §0.4 Check, constant trivial line | `Y=1`, `Q=1`, any `k` | Sen polynomial `T`; `∏_{j<k}Q(−j)=1`, a unit; period `1∈(B_cris^+)^{φ=1}`, nonzero at each point | hypotheses met, conclusion true | none |
| §0.4 negative control | `Q(T)=T+1`, `k=2` | `Q(0)·Q(−1)=1·0=0`, not invertible | chart excluded, as the Check says | none |
| §0.4, §1.5a → §AG2.P.2 (cycle) | needs of §AG2.P.2 and §AG2.P.1 read | neither names this roadmap; all suppliers are other roadmaps | acyclic | none |
| what the old citation covered beyond §AG2.P.2 | §§AG2.P.1, AG2.P.3, AG2.P.4, AG2.P.5 against the text of §0.4 and §1.5a | de Rham ⇒ potentially semistable: not used; correspondence traces: not used; compatible data, independent members: not used | narrowing loses no input | none |

- Source locators checked against the text: none; the change alters no statement and no locator. The seeded sample (§§0.2a, 0.2f, 0.6, 3.1, 3.2, 3.15, 4.5, 4.12, 4.13, 5.5, 6.3, 6.8, 6.10, 6.11, 7.3) does not fall in changed or affected text; the README flags no locator as unverified.
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 8 rows above; 26 headings found in the supplier READMEs at this head, and §AG2.P.2 read in full on main.
- Dependency check: `depcheck: 52 roadmaps, 200 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe`.
- Elaboration: `Suggested.lean` is unchanged since the merge base; the worker's targeted build of its module passed at this head and was not rerun.
- Record: no layer, section or item removed, renumbered or retitled; 0 headings and 0 Lean declarations changed; nothing changed outside the folder.
- Pull request text: title and both bullets agree with the head; the statement that the section check shows no new error agrees with the run above. One omission, C01.
- Previous review: its report read another pull request (#7284), whose finding concerned a narrowed citation in §3.14; that change is not at this head (§3.14 cites the layer AL.3, as on main), so there is nothing to repair here. Its small correction is carried as C02; its format note concerned a line that pull request rewrote, not this one.

Overlap check: the change adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity and SerreWeightAndLevelOptimisation were not re-read for scope. #7284 merges cleanly with this head; #4629 rewrites the same two lines (C01).

Source independence: changed passages only; 2 changed passages (two citation items on `*Needs:*` lines) compared with 0 sources, none shared, since they hold no prose from a source; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the layers build the Galois representations of classical and Hilbert modular forms with their local–global compatibility, as in Carayol (1986), Saito (2009) and Skinner (2009); §0.4 is the family crystalline-period theorem of Kisin that Skinner's coefficient-prime argument uses. This rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the printed running heads of the cached text in an earlier review; other venues not re-verified in this review of a change.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15, and Skinner §2.4.2 (the sources of §0.4), and Diamond–Flach–Guo §1.1 and Dimitrov §2.7 (the sources of §1.5a): not in the sources cache and not opened; the statements they support are unchanged by this pull request.

## Source issues

- none

## For the human reviewers

- none
