# Review of PadicFamilies (pull request #5337 at 1f9774c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 53 changed lines since `45dc7df`. The change turns §§4.0.1–4.0.3 into citations of KatoEulerSystems §§0.0, 3a.3–3a.4 and 4.0 and keeps the family Euler-system bound; each changed passage was read against KatoEulerSystems, EulerSystemsAndKolyvaginSystems, SelmerIwasawaCohomology, AlgebraicModularFormsAndSerreWeights and PadicHodgeRegulators at this head, and against Ochiai §2 and Kings–Loeffler–Zerbes §8.2. Two findings: the new supply from KatoEulerSystems closes two cycles of roadmaps (through CompletedCohomologyAndLocalGlobalCompatibility and through EllipticCurveModularityPartII), and one Check of §4.0.3 is deleted without being carried to the new owner. Three small corrections and one format note, none blocking; one question is left for the human reviewers.

## R01 (P2) — With §4.0 supplied by KatoEulerSystems, PadicFamilies and KatoEulerSystems each depend on the other through a third roadmap

No order of the roadmaps now puts every supplier before its consumers, so the plan has no build order at the level of roadmaps. On `main` the supply ran one way: KatoEulerSystems had a contract `### From PadicFamilies §4.0`, and the README of PadicFamilies did not name KatoEulerSystems at all (no occurrence at `45dc7df`). At this head the `*Needs:*` lines of §§4.0.1, 4.0.2 and 4.0.3 (README lines 2297, 2306, 2315) cite KatoEulerSystems §§0.0, 3a.3–3a.4 and 4.0, and two suppliers of KatoEulerSystems are consumers of PadicFamilies:

- KatoEulerSystems §2.3 needs CompletedCohomologyAndLocalGlobalCompatibility §2.6 (its `*Needs:*` line, and its contract `### From CompletedCohomologyAndLocalGlobalCompatibility`); CompletedCohomologyAndLocalGlobalCompatibility §3.7a needs "PadicFamilies §§5.9a–5.10 (Hilbert forms and families)" and its Layer 3 Dependencies take the eigencurve charts of PadicFamilies §§2.4–2.10.
- KatoEulerSystems has the contract `### From EllipticCurveModularityPartII` (§6.0e, cited by its 7.9); EllipticCurveModularityPartII §6.0e has "*Needs:* PadicFamilies §§4.0.1–4.0.3 for the raw classes, raw reciprocity and CM comparison", and a contract `### From TauCetiRoadmap.PadicFamilies`.

So PadicFamilies → KatoEulerSystems → CompletedCohomologyAndLocalGlobalCompatibility → PadicFamilies, and PadicFamilies → KatoEulerSystems → EllipticCurveModularityPartII → PadicFamilies. No single section lies on a cycle (§4.0 here uses KatoEulerSystems §§0.0, 3a, 4.0, whose own needs stay inside Layers 0–3a of that roadmap), which is why the description's closure check and the dependency check show nothing; the cycle is between roadmaps. I traced these two paths only; EllipticCurveModularity and AutomorphicCongruences were not traced.

The ownership has to move so that the supply is one-way again. Three ways, in increasing size: keep the statements of §§4.0.1–4.0.2 and the single-form part of §4.0.3 in PadicFamilies as on `main`, and let KatoEulerSystems Layer 3a hold only what it adds (the proof route through LocalExplicitReciprocity and the labelled formulas), citing §4.0.2; or put the finite-level classes, the reciprocity law and the single-form bound (KatoEulerSystems §§0.0, 3a, 4.0 with the §§1.1–1.2, 2.0–2.2, 3.1–3.3 they need) in a roadmap that consumes neither of the two roadmaps above, which PadicFamilies and KatoEulerSystems both cite; or remove the back edges from KatoEulerSystems (its §2.3 and its use of §6.0e move to a roadmap after PadicFamilies' consumers). With the second or third, EllipticCurveModularityPartII §6.0e, which still says that "PadicFamilies §§4.0.1–4.0.3 owns the normalized theta/Siegel units", and BeilinsonFlach, AutomorphicCongruences and ModularIwasawaMainConjecturesPartII, which cite §4.0.1–§4.0.3 for the statements, then cite an owner that only forwards.

## R02 (P1) — The first Check of §4.0.3 on `main` is deleted and appears nowhere at this head

A Check of the roadmap on `main` is part of its record and stays, here or with the statement it tests. The diff removes from §4.0.3 the Check that localizing away from `p` removes the `p`-power auxiliary denominators but proves nothing at the height-one prime `(p)`. The single-form bound it tests is now KatoEulerSystems §4.0, which has no Checks, and a search of both READMEs at this head for "auxiliary denominators" finds nothing. (The seven Checks of §4.0.1 are carried verbatim to KatoEulerSystems §0.0, and the four of §4.0.2 are carried, reworded, to its §3a.3.)

Restore the Check: under §4.0.3 here, or under KatoEulerSystems §4.0 beside the rational and integral bounds it separates.

## C01 — The first Check kept under §4.0.3 speaks of "the rational theorem", which §4.0.3 no longer states

After the change the only theorem stated in §4.0.3 is the family bound, and that bound requires `τ` acting as `(1 P_τ; 0 1)` with `P_τ ≠ 0`. For a CM family the image of `G_(ℚ(μ_(p∞)))` lies in the normalizer of a torus, which contains no nontrivial unipotent element, so the family bound does exclude the CM case; the Check ("At a CM form the rational theorem still applies; a hypothesis requiring a nontrivial non-CM unipotent would exclude this case", line 2320) reads as contradicting the statement above it. It is true of the single-form rational bound, now KatoEulerSystems §4.0. Writing "the rational theorem of KatoEulerSystems §4.0" would say which theorem is meant; the same holds for "the proved non-torsion statement" in the second Check.

## C02 — Three supplier sentences in the contracts still describe uses that left with §§4.0.1–4.0.2, and the one new supplier has no entry

In the paragraph of `## Exact supplier contracts` at line 3012, "`AlgebraicModularFormsAndSerreWeights`, §§6.1–6.2, supplies the logarithmic de Rham/parabolic comparison, primitive rank-two coefficient realization and classical higher-weight Galois attachment" and "`SelmerIwasawaCohomology`, §3.15, supplies the degree-one restricted-ramification comparison for Kato's open-curve convention" name inputs of the class construction and of the modular dual exponential. Those are now needs of KatoEulerSystems §§0.0 and 3a.2 (its `*Needs:*` lines cite exactly these sections); no layer of this README cites §§6.1–6.2 or §3.15 any more (the only other citation of that roadmap is R15.5 in §1.8a). A reader of the contracts takes them for inputs of this roadmap. Either drop the two sentences or say that they reach this roadmap through KatoEulerSystems.

Conversely, the changed Check of §4.6 (line 2482) cites PadicHodgeRegulators §8.8 for Perrin-Riou's regulator, and PadicHodgeRegulators is named nowhere else in the README. §8.8 does define the crystalline Perrin–Riou regulator, so the citation is right (the former pointer, §4.0.2, was not); a line for it in the contracts, marked as used by that Check only, would complete the list.

## C03 — The description leaves out three things a reader of this folder's change must know

It says the sections "keep their IDs and point to the new owner, with the family Euler-system bound staying", which the head confirms. It does not say that the heading of §4.0 changes from "Finite-level modular zeta classes and cyclotomic bounds" to "Finite-level inputs and the family Euler-system bound"; that one Check of §4.0.3 is removed (R02); or that EllipticCurveModularityPartII, BeilinsonFlach, AutomorphicCongruences and ModularIwasawaMainConjecturesPartII, which the pull request does not touch, cite PadicFamilies §§4.0.1–4.0.3 for statements that are no longer there. Its sentence "the closures rooted at KatoEulerSystems and PadicFamilies have no newly dropped stated dependencies" is silent on the dependency the change adds and the cycles of R01. One sentence for each would do.

## N01 — The retitled heading of §4.0 loses its anchor

The id and the subject stay, but the anchor generated from the old words is gone. A line `<a id="40-finite-level-modular-zeta-classes-and-cyclotomic-bounds"></a>` before the heading keeps old links alive (no README at this head links to it by anchor; the citations are by id).

## Previous findings

- The previous review of this folder read another pull request and raised no finding. Its remarks concerned a §5.15 that this head does not contain (Layer 5 ends at §5.14 here), so there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.0.1 (cites KatoEulerSystems §0.0) | `k = 2, r = 1`, `ℓ ∤ N` and `ℓ | N`; `c = 1` | `ℓ^(−r) = ℓ⁻¹`, `ℓ^(k−1−2r) = ℓ⁻¹`: factor `1 − A_ℓ/ℓ + B_ℓ/ℓ`; bad prime linear; divisor `c²[0]−[c]⁎[0] = 0` at `c = 1` | §0.0 states the text removed here, with its 7 Checks | none |
| §4.0.2 (cites §§3a.3–3a.4) | `p | M`; `p ∤ M, p | N`; `p ∤ MN`; `k = 2, r = 1` | degrees 0, 1, 2; `p^(−r) = p^(k−1−2r) = p⁻¹` | §3a.3 has the same hypotheses and three operators; §3a.4 the eigenform formula | none |
| §4.0.3, single-form bound (cites §4.0) | CM form; `p = 2` | rational bound has no unipotent hypothesis; integral bound asks `p` odd and `SL₂(ℤ_p)` image | stated in KatoEulerSystems §4.0 | R02 (one Check lost) |
| §4.0.3, family bound (text unchanged) | `n = 1`; CM family; `z(1) = 0` | Ochiai Thm 2.4 (i)–(v) and (Im) match item by item; CM image has no unipotent `≠ 1`; `z(1) = 0` fails (i) | supported; `B = 𝒪[[X₁,…,Xₙ]]` as in the source | none |
| §4.0.3 Check 1 | CM family against (Im) | normalizer of a torus: unipotent elements are trivial, so `P_τ = 0` | true of KatoEulerSystems §4.0, not of the bound stated here | C01 |
| §4.0.3 Check 2 | DVR `R`, `ϖⁿ`, and `0` | `length R/ϖⁿ = n`; `R/0 = R` not torsion | true | none |
| §4.6 Check, `M` finite free | `M = ℤ_p`, `M = 0` | KLZ Thm 8.2.3: for finite free `M` the map is Perrin-Riou's; PadicHodgeRegulators §8.8 defines `L_V` on `H¹_Iw` | true; pointer now resolves | C02 (no contract line) |
| §4.5, the sentence with the capital corrected | — | cites §§4.0.1, 4.0.2; both ids present | resolves through §4.0 | none |
| Roadmap-level supply | PadicFamilies → KatoEulerSystems → {CompletedCohomologyAndLocalGlobalCompatibility, EllipticCurveModularityPartII} → PadicFamilies | 0 occurrences of KatoEulerSystems in this README at `45dc7df`, 10 at the head; back edges on `main` unchanged | two cycles | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.0.1 | KatoEulerSystems §0.0 | yes, at this head | yes: theta and Siegel units, ordered symbol, Chern class, moment and norm relations | closes a cycle (R01) |
| §4.0.2 | KatoEulerSystems §3a.3 | yes | yes: two-index law, three Euler operators | R01 |
| §4.0.2 | KatoEulerSystems §3a.4 | yes | yes: labelled classes, newform quotient | R01 |
| §4.0.3 | KatoEulerSystems §4.0 | yes | yes: zeta submodule, rational and integral bounds, CM case, ordinary Selmer bound | R01 |
| §4.0.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6–8.7 | yes | twisting, Rubin's hypotheses, `ind_Λ`: the inputs of an Euler-system bound over `Λ` | the multi-variable descent is this section's own target |
| §4.0.3 | SelmerIwasawaCohomology §§3.1–3.2 | yes | Iwasawa cohomology and Shapiro's lemma | — |
| §4.6 Check | PadicHodgeRegulators §8.8 | yes | yes: crystalline Perrin–Riou regulator | Check only |
| Layer 4 Dependencies | KatoEulerSystems | yes | as §4.0 | — |
| contracts, line 2998 | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0 | yes | yes | — |
| contracts, line 3012 | KatoEulerSystems §§3.1, 3a.1–3a.4 | yes | yes: §3.1 the modular dual exponential, Layer 3a the reciprocity | — |
| contracts, line 3012 | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes (the ids R15.5A.1–R15.5A.2 name the same sections) | yes, but no longer used here | C02 |

- Source locators checked against the text: 4. Ochiai Definition 2.3 and Theorem 2.4 (printed p. 123; ochiai lines 420–452) and Theorem 2.6 (p. 124; lines 468–478); KLZ Definition 8.2.1 and Theorem 8.2.3 (arXiv v6 p. 42; klz lines 2508–2527). Of the seeded sample only §4.6 falls in changed text.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 11 (table above), each at this head; 6 further READMEs read for the back edges of R01.
- Record: no layer removed, retitled or renumbered; §§4.0.1–4.0.3 keep ids and titles; their statements stand in KatoEulerSystems §§0.0, 3.1, 3a.1–3a.4, 4.0; one Check gone (R02).
- Dependency check output: `depcheck: 28 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. The cycles of R01 were found by reading the needs lines and contracts of the roadmaps named there.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; the pull request does not change the file, so no one-tactic probe was run.
- Changes outside the folder: only the four other roadmap folders the pull request owns.
- Downstream use: not rerun (a review of a change); the statements §4.0 exists for are the family bound (stated here, Ochiai Thm 2.4) and the inputs of §§4.5–4.8, each clause now provided by KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared. The modular zeta classes, their reciprocity and the single-form bound pass from PadicFamilies to KatoEulerSystems in this pull request: one owner, but see R01. Four other open pull requests conflict with this one in `TauCetiRoadmap/KatoEulerSystems/README.md`, none in this folder.

Source independence: 4 passages compared with 2 sources (changed passages only: the three citing paragraphs and the family bound against Ochiai §2; the §4.6 Check against KLZ §8.2), nothing shared beyond the forced list of hypotheses of Theorem 2.4; largest share of linked citations Bellaïche, 39; contents not compared (no layer added, removed or reordered).

Research link: Layer 4 states Ochiai's (2005) Euler-system bound for Hida's nearly ordinary deformations, built on Kato's (2004) zeta elements and explicit reciprocity law; the regulator is that of Kings–Loeffler–Zerbes (2017). From the README's citations, with Ochiai §2 and KLZ §8.2 read.

## Not verifiable

- Kato's Astérisque article (Theorems 12.4–12.5, §§15.12–15.17, §§17.1–17.5, cited for the bound kept in §4.0.3) is not among the texts held; the citation is unchanged from `main` and was not checked. The family bound was checked against Ochiai instead.

## Source issues

- none

## For the human reviewers

- Record: §§4.0.1–4.0.3 keep their ids and titles, but their statements now stand in KatoEulerSystems §§0.0, 3a and 4.0 and the sections here are citations (README lines 2291–2316). Whether that keeps the record of this roadmap is yours to decide.
