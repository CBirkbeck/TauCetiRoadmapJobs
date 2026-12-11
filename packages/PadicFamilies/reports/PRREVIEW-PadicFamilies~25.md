# Review of PadicFamilies (pull request #5337 at 7659f44)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `1f9774c`: accepted, no finding. Both earlier findings are repaired: KatoEulerSystems no longer takes anything from CompletedCohomologyAndLocalGlobalCompatibility or EllipticCurveModularityPartII, so the two cycles are gone, and the deleted Check stands under KatoEulerSystems §4.4a. Three small corrections, none blocking: the supplier contracts lost their only entry for AlgebraicModularFormsAndSerreWeights although §3.0 still uses it, one contract sentence names fewer sections of KatoEulerSystems than §4.0.3 needs, and the description does not mention the changes to the contracts. One question is left for the human reviewers.

## C01 — The supplier contracts no longer list AlgebraicModularFormsAndSerreWeights, which §3.0 and §1.8a still use

A reader of `## Exact supplier contracts` now finds no entry for this roadmap. The sentence removed from the paragraph at line 3014 ("`AlgebraicModularFormsAndSerreWeights`, §§6.1–6.2, supplies the logarithmic de Rham/parabolic comparison, primitive rank-two coefficient realization and classical higher-weight Galois attachment") was its only entry, and only part of it described uses that moved to KatoEulerSystems. The preferred Eisenstein representation of §3.0 still says "This uses `AlgebraicModularFormsAndSerreWeights`, §R15.5A.2" (line 1962), and that roadmap's own numbering note identifies R15.5A.2 with its §6.2, "Classical eigenforms of weight at least two"; §1.8a needs its R15.5 (line 1183).

Restore the part that is still true, for example: "`AlgebraicModularFormsAndSerreWeights`, §R15.5A.2, supplies the classical higher-weight Galois attachment used in §3.0; R15.5 supplies the eigenvalue lifting of §1.8a."

## C02 — The contract sentence for KatoEulerSystems names §4.4a alone, where §4.0.3 needs §§4.2b, 4.4–4.4a and 7.3a

In the paragraph at line 3000, "KatoEulerSystems §§0.0, 3a.3–3a.4 and 4.4a supply the single-form modular zeta classes, their moment and norm identities, explicit reciprocity and the cyclotomic Euler-system bound" leaves out three sections that the `*Needs:*` line of §4.0.3 (line 2317) lists: §4.2b (non-torsion of the geometric zeta submodule, which the second Check of §4.0.3 cites), §4.4 (the module structure) and §7.3a (the ordinary Selmer bound with good periods). Writing "§§0.0, 3a.3–3a.4, 4.2b, 4.4–4.4a and 7.3a" and adding "non-torsion and the ordinary Selmer bound" to the list would make the two agree.

## C03 — The description does not say that the supplier contracts of PadicFamilies change

It states the retitling of §4.0, the new owner sections and where the Check about primes over `(p)` now sits, all of which the head confirms. It leaves out that the contracts of PadicFamilies gain a supplier, PadicHodgeRegulators §8.8 (used by one Check of §4.6; the README on `main` does not name that roadmap), and drop two sentences: AlgebraicModularFormsAndSerreWeights §§6.1–6.2 (see C01) and SelmerIwasawaCohomology §3.15. One sentence would do: "The supplier contracts of PadicFamilies add PadicHodgeRegulators §8.8 for a Check of §4.6 and drop the inputs of the class construction that now belong to KatoEulerSystems."

## Previous findings

- R01 — repaired: KatoEulerSystems §2.3 now has "*Needs:* … `CompletedCohomologyPartII` §§3.3, 6.3"; its contract from EllipticCurveModularityPartII is gone, and that roadmap no longer names PadicFamilies. Both are named only as consumers.
- R02 — repaired: KatoEulerSystems §4.4a carries "Localizing away from `p` removes `p`-power auxiliary denominators and leaves the integral assertion at primes over `p` to be proved separately."
- C01 — repaired: "At a CM form the single-form rational bound of KatoEulerSystems §4.4a applies with its separate elliptic-unit hypotheses. The family bound requires a nontrivial unipotent, so it excludes a CM family."
- C02 — partly repaired: the two sentences are dropped and "PadicHodgeRegulators §8.8 supplies the crystalline Perrin–Riou regulator used in the finite-free coefficient check of §4.6" is added; the drop removed a use that remains (C01 above).
- C03 — repaired: "Retitle PadicFamilies §4.0 to reflect those inputs and the family bound … The check about primes over `(p)` sits with the cohomological bound"; the contracts change is unstated (C03 above).
- N01 — repaired: the line `<a id="40-finite-level-modular-zeta-classes-and-cyclotomic-bounds"></a>` stands before the heading of §4.0.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.0.3, citing paragraph (KatoEulerSystems §§4.2b, 4.4–4.4a, 7.3a) | CM form; `p = 2`; smoothed class | §4.4a CM: assumes degree-two vanishing, elliptic-unit bound and span comparison; integral part asks `p` odd and `SL₂(ℤ_p)`; §4.4 at 2: torsion-free, rank one only | each cited section states what the paragraph says; "extra module and comparison hypotheses" are there | none |
| §4.0.3 Check 1 | CM family against `τ = (1 P_τ; 0 1)` | image in the normalizer of a torus: elements outside the torus have trace 0, a unipotent has trace 2, so it lies in the torus and is 1: `P_τ = 0` | true: family bound excludes CM; single-form CM bound is §4.4a with hypotheses | none |
| §4.0.3 Check 2 | DVR `R`, `ϖⁿ` with `n = 0, 1, 3`; the element 0 | `length R/ϖⁿ = 0, 1, 3`; `R/0 = R`, not torsion | true; "`z(1)` is not `B`-torsion" is a hypothesis of the family bound; §4.2b proves the single-form case | none |
| §4.0.3, family bound (text unchanged) | — | not recomputed; hypotheses unchanged from `1f9774c` | stands | none |
| Contracts, line 3000 | sections named against the Needs line of §4.0.3 | contract: 0.0, 3a.3, 3a.4, 4.4a; Needs lines: 0.0, 3a.3, 3a.4, 4.2b, 4.4, 4.4a, 7.3a | three sections missing | C02 |
| Contracts, line 3014 | uses of AlgebraicModularFormsAndSerreWeights in the layers | lines 1183 (R15.5) and 1962 (R15.5A.2 = §6.2); contract entries after the change: 0 | entry lost | C01 |
| Section-level supply through §4.0 | needs closure of KatoEulerSystems §§0.0, 3a.3–3a.4, 4.2b, 4.4–4.4a, 7.3a | closure: 0.0–0.4, 1.1–1.2, 2.0–2.2, 3.1–3.3, 3a.1–3a.4, 4.1–4.6, 5.1–5.4, 6.1–6.4, 7.1–7.2, 7.3a; 18 outside roadmaps, none with a needs line on PadicFamilies | no cycle; §§2.3 and 4.7 are not in the closure | none |

The rows of the previous review for untouched statements stand as in that review, of `1f9774c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.0.3 | KatoEulerSystems §4.2b | yes, at this head | yes: non-torsion of the geometric zeta submodule on every character component | — |
| §4.0.3 | KatoEulerSystems §4.4 | yes | yes: `H²` torsion, `H¹` torsion-free of rank one; CM branch with assumed degree-two vanishing | — |
| §4.0.3 | KatoEulerSystems §4.4a | yes | yes: length bound at height-one primes, rational and integral; CM with elliptic-unit hypotheses | carries the restored Check |
| §4.0.3 | KatoEulerSystems §7.3a | yes | yes: ordinary Selmer bound with good periods, rational and integral | — |
| §4.0.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6–8.7 | yes | twisting, Rubin's hypotheses, `ind_Λ` | unchanged |
| §4.0.3 | SelmerIwasawaCohomology §§3.1–3.2 | yes | Iwasawa cohomology, Shapiro's lemma | unchanged |
| contracts, line 3000 | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.4a | yes | yes, but fewer sections than §4.0.3 needs | C02 |
| contracts, line 3014 | KatoEulerSystems §§3.1, 3a.1–3a.4 | yes | yes: modular dual exponential, reciprocity | unchanged |
| contracts, line 3014 | PadicHodgeRegulators §8.8 | yes (on `main`) | yes: defines the crystalline Perrin–Riou regulator `L_V` on `H¹_Iw` | used by a Check of §4.6 only |
| contracts, line 3014 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2, R07.P3, R07.P5 | not reopened | — | sentence unchanged |

- Source locators checked against the text: 0. No seeded target falls in the changed passages, and the diff changes no locator; the changed text cites supplier sections only.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 9 at this head (table above); the README of KatoEulerSystems read for every needs line of its Layers 0–7, and CompletedCohomologyPartII, EllipticCurveModularityPartII, NoncommutativeAndEquivariantIwasawa, ModularCurves, ModularCurvesPartII, ModularSymbolsPadicLFunctions and ArithmeticGaloisDuality for how they name PadicFamilies (as a consumer in each, or not at all).
- Record: no layer or item removed; §4.0 keeps its id and gains the anchor of its former title; the Check lost at `1f9774c` stands in KatoEulerSystems §4.4a.
- Dependency check output: `depcheck: 28 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; the file is unchanged, so no probe was run. The automatic checks passed apart from the one set aside below.
- Changes outside the folder: only the seven other roadmap folders the pull request owns.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared. The single-form zeta classes, reciprocity and bounds are owned by KatoEulerSystems and the family bound by PadicFamilies §4.0.3. Four other open pull requests conflict with this one in `TauCetiRoadmap/KatoEulerSystems/README.md` or `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, none in this folder; the description states the order rule.

Source independence: 3 passages compared with 0 sources (changed passages only: the citing paragraph and the two Checks of §4.0.3 cite supplier sections and no source text), none shared; largest share of linked citations Bellaïche, 39; contents not compared (no layer added, removed or reordered).

Research link: Layer 4 states Ochiai's (2005) Euler-system bound for Hida's nearly ordinary deformations, built on Kato's (2004) zeta elements and explicit reciprocity law; the regulator is that of Kings–Loeffler–Zerbes (2017). From the README's citations, with Ochiai §2 and KLZ §8.2 read.

## Not verifiable

- Kato's Astérisque article (Theorems 12.4–12.5, §§15.12–15.17, §§17.1–17.5, cited for the bound kept in §4.0.3) is not among the texts held; the citation is unchanged from `main`.

Automatic checks set aside as false positives: the anchor line before the retitled heading of §4.0 was read as process residue; it keeps the link target of the former title, which is what a retitled heading should carry.

## Source issues

- none

## For the human reviewers

- Record: §§4.0.1–4.0.3 keep their ids and titles, but their statements now stand in KatoEulerSystems §§0.0, 3a, 4.2b, 4.4–4.4a and 7.3a and the sections here are citations (README lines 2293–2318). Whether that keeps the record of this roadmap is yours to decide.
