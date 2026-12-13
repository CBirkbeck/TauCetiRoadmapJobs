# Review of ModularityAndLanglandsExtensions (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 74 lines changed since `49e29ba`: accepted, with no finding. The change is `main`'s rewrite of 36 needs lines, which now name the supplier roadmap and layer in full, together with the corrected ModularCurves citation in the body of §2.23; no statement, proof route or Lean declaration changes, and every id the rewritten lines name resolves to a heading of its supplier with the subject the line uses. There are two small corrections and two format notes, all on text the change does not touch, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still cite "AutomorphicSpectralTheory AS.6", an id that roadmap does not have

A reader who follows the two sentences under "Trace formula and intertwining inputs" in the supplier contracts ("Import AutomorphicSpectralTheory AS.6 invariant trace formula", line 3117, and its needs line, line 3119) finds no unit labelled AS.6: the AutomorphicSpectralTheory README has no id of the form `AS.n` at all, and its trace-formula layer is "Layer 6: Paley–Wiener theory and trace distributions". The needs line of §3.2 (line 1345), which these two sentences serve, now reads "AutomorphicSpectralTheory Layer 6". The smallest change is "AutomorphicSpectralTheory Layer 6" in both sentences. The text is `main`'s, so it may equally be corrected there.

## C02 — Untouched text: two needs items name a supplier that does not state the item, while a neighbouring roadmap does

An implementer who opens the supplier named finds nothing to import. The needs line of §2.17 (line 783; the same item stands in the needs line at line 748) reads "GGD, symplectic induction": GlobalGaloisDeformations has polarized triples and their pairings in §8.1 and no unit on symplectic induction, which ArithmeticGaloisRepresentations §7.5 states (similitudes `χ` and `χη_{K/F}` of the two inductions). The needs line of §3.3 (line 1374) reads "SR, normalized induction and meromorphic intertwiners": SmoothRepresentationsOfLocalGroups Layer SR.2 has normalized induction, and the meromorphic local intertwining operators are AutomorphicSpectralTheory §2.1, a roadmap that line already cites for Eisenstein series. The smallest change names ArithmeticGaloisRepresentations §7.5 in the first and AutomorphicSpectralTheory §2.1 in the second. The change rewrote other items of these lines only, and the text is `main`'s.

## N01 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4, while the supplier contracts name that roadmap's §F.2.5 and §0.4 and its Hodge-type loci in prose. A line naming §3.4 would match. The change does not touch this text.

## N02 — Untouched text: the genus formula that §2.23 uses is ModularForms §10A, not §10B

The needs line of §2.23 (line 870) cites "ModularForms Layer 10B for the full-level genus calculation". The Riemann–Hurwitz genus formula and the counts for `Γ(N)` that the Check at q = 7 uses (index 168, 24 cusps, genus 3) are in §10A of that roadmap; §10B identifies the analytic with the topological genus. "ModularForms §§10A–10B" would name both.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for.

- C01 — repaired: the body of §2.23 now reads "Use ModularCurves §0.5 and §5.3's effective descent on the symplectic-frame torsor over K", the ids of that roadmap's headings and of the section's own needs line.
- N01 — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.23 body: "ModularCurves §0.5 and §5.3's effective descent" | headings of ModularCurves | §0.5 "Effective descent and spreading out"; §5.3 "The twisted curve `Y(ρ)`"; no §0E or §5C | resolves; agrees with the needs line | none |
| §2.24 needs (sampled): AutomorphicLFunctionsAndLocalFactors Layer AL.3, twice | units of Layer AL.3 | AL.3.7 "Strong multiplicity one"; AL.3.6 "Poles, functional equations and the closed boundary" | both uses are in the layer | none |
| §4.21 needs (sampled): AutomorphicGaloisRepresentationsPartII Layer AG2.5 | layer headings | "Layer AG2.5: Local comparison, monodromy and purity" | resolves; subject is the purity input used | none |
| §4.19 needs: Layer AL.3, "Whittaker realizations and parameter estimates" | AL.3.1 | heading AL.3.1 carries exactly that title | resolves | none |
| §2.3 needs: Layer AG2.6; IgusaVarietiesAndTorsionConcentration §7.15 | headings | "Layer AG2.6: Coefficient-prime comparison and compatible systems"; "7.15 The Caraiani–Newton middle-degree export" | resolve; old form `IG.7.15` is no heading there | none |
| §3.2 needs: AutomorphicSpectralTheory Layer 6 | layer headings | "Layer 6: Paley–Wiener theory and trace distributions"; no `AS.6` anywhere in that README | resolves; the contracts keep the old label | C01 |
| §§1.9, 3.5, 3.7, 4.13 needs: GL2AutomorphicRepresentationsAndTransfer Layers R17.5, R16.3 | layer headings | "Layer R17.5: Automorphic induction and solvable Artin representations"; "Layer R16.3: Local parameters and factors" | resolve | none |
| Headline §4.34 `satoTate_elliptic` (file unchanged since `49e29ba`) | elaboration at this head | `sorry` at line 65 the only warning; needs line now names Layers AL.2, AL.3 in full | unchanged | none |

The rows for untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | PotentialModularityAndCompatibleSystems §1.15 | yes | yes: "L-functions and archimedean factors" | cited as PMCS, by link |
| §0.1 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §0.1 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes | yes: AL.2.4, global Godement–Jacquet theory |  |
| §0.2 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: "Algebraic weights, characters and good-place attachment"; AG2.0.2, AG2.0.3, AG2.0.5 |  |
| §0.2 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §1.2 | AutomorphicFormsOnReductiveGroups §5.8 | yes | yes: unit 5.8a "Universal anemic presentation and eigensystems", under §5.8 | the tag after the slash is not a heading; 5.8a is the unit |
| §1.2 | GL2AutomorphicRepresentationsAndTransfer R16.4.4, R17.5.5 | yes | yes: "Hecke-data comparison for strong multiplicity one"; "From weak Artin matching to every finite place" | the tags after the slashes are not in that README; the ids resolve |
| §1.2 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes | yes: AL.2.4, global Godement–Jacquet theory |  |
| §1.2 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §1.2 | AdelicAlgebraicGroups §2.4 | yes | yes: "Gauge forms and Tamagawa normalization", item *convergence-factors* |  |
| §1.2 | AnalyticNumberTheoryPartI §§2.18, 2.31 | yes | yes: "Norm-regrouped Artin coefficient comparison"; "Artin continuation near the line one" |  |
| §1.2 | Chebotarev Layer 10 | yes | yes: "Dirichlet-density Chebotarev" | completed roadmap |
| §1.6 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes: SR.5.2 holds "Classical parameters and the generic convention", the finite-place `GL_n` correspondence | cited as SR |
| §1.6 | AutomorphicLFunctionsAndLocalFactors Representation prerequisites | yes | yes: AL.R.2 "Archimedean `GLₙ` parameters" |  |
| §1.6 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §1.9 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes | yes: "Automorphic induction and solvable Artin representations" |  |
| §1.11 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §1.13 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes | yes: "The Gelbart–Jacquet adjoint lift" |  |
| §1.13 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes | yes: AL.4.1 Satake factors and convergence, AL.4.2 factor operations |  |
| §1.14 | EndoscopicTransferAndUnitaryTraceComparison §§11.0f, 11.0h | yes | yes: "Analytic inputs for the rank-four transfers"; "… global classification and the rank-four transfers" |  |
| §1.14 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes | yes: AL.4.1 Satake factors and convergence, AL.4.2 factor operations |  |
| §2.3 | CrystallineLocalGlobalCompatibilityCM §§1.1–1.8, 2.3–2.4, 5.7–5.8, 6.6–6.13, 7.4 | yes | yes: P-ordinary parts 1.1–1.8; weight independence 2.3–2.4 (bold labels); boundary summands 5.7–5.8; degree shifting 6.6–6.13; 7.4 torsion local–global compatibility |  |
| §2.3 | IntegralHeckeAndGaloisDeterminants §1.6 | yes | yes: "Compatible local compression" |  |
| §2.3 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes | yes: "Coefficient-prime comparison and compatible systems" |  |
| §2.3 | IgusaVarietiesAndTorsionConcentration §7.15 | yes | yes: "The Caraiani–Newton middle-degree export" |  |
| §2.17 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: "Algebraic weights, characters and good-place attachment"; AG2.0.2, AG2.0.3, AG2.0.5 |  |
| §2.17 | GlobalGaloisDeformations (GGD), symplectic induction | roadmap yes; no unit on symplectic induction | no: §8.1 has polarized triples and pairings only; ArithmeticGaloisRepresentations §7.5 states symplectic induction | C02; untouched item |
| §2.20 | PotentialAutomorphyInfrastructure Layer 2 | yes | yes: "Soluble transport and rank-two compatible systems" | cited as PAI |
| §2.20 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §2.20 | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes | yes: "Local comparison, monodromy and purity" |  |
| §2.23 | ModularCurves §§0.5, 5.2–5.3 and Layer 10 | yes | yes: "Effective descent and spreading out"; "Full ordered bases and fixed pairing"; "The twisted curve `Y(ρ)`"; Layer 10, compactified coarse curves and cusps | the body's §0.5 and §5.3 repair the previous C01 |
| §2.23 | ModularCurvesPartII §§5.13–5.14, 4.10, 6.4–6.5 | yes | yes: "The fixed-pairing compactified curve"; "Compactified twisted curves `X(ρ)`"; 4.10 geometric connectedness of a fixed-pairing curve; 6.4 analytic comparison for a symplectic twist; 6.5 geometric irreducibility |  |
| §2.23 | ModularForms Layer 10B | yes | partly: §10B "Compact-Riemann-surface cohomology" equates the analytic and topological genus; the Riemann–Hurwitz formula `g = 1 + d/12 − ε₂/4 − ε₃/3 − ε∞/2` and the `Γ(N)` counts are §10A | N02; untouched item. Recomputed at q = 7: d = 168, ε∞ = 24, g = 1 + 14 − 12 = 3 |
| §2.23 | PotentialModularityAndCompatibleSystems (PMCS) §§2.8–2.10, 2.23 | yes | yes: "The integral-point theorem"; "From integral points to split-field density"; "Split-field density"; "Potential realization of local Galois data" | cited as PMCS |
| §2.23 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes | yes: its fixed-pairing twist for every number field and p ∈ {3, 5}, with the statement on rational points |  |
| §2.24 | AutomorphicSpectralTheory §7.1 | yes | yes: "Solvable `GLₙ` base change and descent" |  |
| §2.24 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.26–6.29 | yes | yes: 6.24 all-place compatibility of cyclic base change; 6.26 cyclic automorphic induction; 6.27 unitary base change and descent; 6.28 checks; 6.29 weak base change and descent | cited as ET |
| §2.24 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §2.26 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: "Algebraic weights, characters and good-place attachment"; AG2.0.2, AG2.0.3, AG2.0.5 |  |
| §2.26 | PotentialAutomorphyInfrastructure Layer 2 | yes | yes: "Soluble transport and rank-two compatible systems" | cited as PAI |
| §2.40 | PotentialModularityAndCompatibleSystems §§1.15, 1.16 | yes | yes: "L-functions and archimedean factors"; "The arithmetic representation ring" | cited as PMCS |
| §2.40 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §2.40 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes | yes: AL.2.4, global Godement–Jacquet theory |  |
| §2.41 | PotentialAutomorphyInfrastructure Layer 2 | yes | yes: "Soluble transport and rank-two compatible systems" | cited as PAI |
| §2.41 | PotentialModularityAndCompatibleSystems §§1.16, 1.17 | yes | yes: "The arithmetic representation ring"; "The common monodromy component field" | cited as PMCS |
| §2.41 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §2.43 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §2.43 | PotentialModularityAndCompatibleSystems (PMCS) §1.16 | yes | yes: "The arithmetic representation ring" | cited as PMCS |
| §2.43 | AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.6 | yes | yes: polarization twists and base change; coefficient-prime comparison and compatible systems |  |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§2.17, 4.7, 4.10, 5.2, 6.18, 11.0a–11.0d, 11.0g | yes | yes: weighted distributions 2.17; transfer 4.7, 4.10; intertwiner normalization 5.2; stabilization 6.18; weighted fundamental lemma and stabilization 11.0a–c; classifications 11.0d, 11.0g |  |
| §3.2 | AutomorphicSpectralTheory Layer 6 | yes | yes: "Paley–Wiener theory and trace distributions" | contracts keep "AS.6": C01 |
| §3.2 | SmoothRepresentationsOfLocalGroups, normalized induction and Jacquet modules | yes | yes: Layer SR.2 "induction, compact induction and Jacquet functors" | cited as SR, no section |
| §3.3 | AutomorphicLFunctionsAndLocalFactors Layers AL.4, AL.3 | yes | yes: AL.4.1 unramified factors; AL.3.6 Rankin–Selberg continuation and poles |  |
| §3.3 | SmoothRepresentationsOfLocalGroups, normalized induction and meromorphic intertwiners | yes for induction (Layer SR.2); no meromorphic intertwiner | partly: the meromorphic local intertwiners are AutomorphicSpectralTheory §2.1, a roadmap the line also cites | C02; untouched item |
| §3.3 | AutomorphicSpectralTheory, Eisenstein-series functional equations | yes | yes: its Layers 1–2 continue Eisenstein series and prove their functional equations | no section named |
| §3.5 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes: SR.5.2 holds "Classical parameters and the generic convention", the finite-place `GL_n` correspondence | cited as SR |
| §3.5 | GL2AutomorphicRepresentationsAndTransfer Layer R16.3 | yes | yes: "Local parameters and factors" |  |
| §3.7 | ClassFieldTheory Layer 7 | yes | yes: "the absolute local Artin map, its normalizations, and conductors" |  |
| §3.7 | GL2AutomorphicRepresentationsAndTransfer Layer R16.3 | yes | yes: "Local parameters and factors" |  |
| §3.8 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes: SR.5.2 holds "Classical parameters and the generic convention", the finite-place `GL_n` correspondence | cited as SR |
| §3.14 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes | yes: AL.4.1 Satake factors and convergence, AL.4.2 factor operations |  |
| §3.30 | AutomorphicSpectralTheory §7.1 | yes | yes: "Solvable `GLₙ` base change and descent" |  |
| §3.30 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 11.0d–11.0e, 11.0g–11.0h, 11.1 | yes | yes: 6.24; unitary local and global classification 11.0d–e; symplectic and orthogonal classification 11.0g–h; 11.1 `GSp_4`–`GL_4` transfer | cited as ET |
| §3.30 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §3.30 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes: "Deligne–Serre eigenvalue lifting" |  |
| §4.13 | ClassFieldTheory | yes | yes: roadmap on main; the line names no section | no section named |
| §4.13 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes | yes: "Automorphic induction and solvable Artin representations" |  |
| §4.15 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §4.15 | Chebotarev Layer 10 | yes | yes: "Dirichlet-density Chebotarev" | completed roadmap |
| §4.16 | PotentialAutomorphyInfrastructure §§2.12, 2.26 | yes | yes: "Rank-two large residual image"; "Prime-field large residual image" | cited as PAI |
| §4.16 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §4.18 | AutomorphicFormsOnReductiveGroups Layers 5–6 | yes | yes: "cohomological parameters and arithmetic coefficients"; "Hermitian pairs and coherent representations" | cited as AF |
| §4.18 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: "Algebraic weights, characters and good-place attachment"; AG2.0.2, AG2.0.3, AG2.0.5 |  |
| §4.19 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.1 Whittaker realizations and parameter estimates |  |
| §4.19 | PotentialModularityAndCompatibleSystems §§1.7–1.8 | yes | yes: "Linear-algebra operations on families"; "Operations with polarization witnesses" | cited as PMCS |
| §4.21 | PotentialModularityAndCompatibleSystems §1.21 | yes | yes: "Density-one residual irreducibility" | cited as PMCS |
| §4.21 | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes | yes: "Local comparison, monodromy and purity" |  |
| §4.28 | PotentialModularityAndCompatibleSystems (PMCS) §1.16 | yes | yes: "The arithmetic representation ring" | cited as PMCS |
| §4.28 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes | yes: AL.2.4, global Godement–Jacquet theory |  |
| §4.28 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §4.34 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: "Soluble base change and descent" | cited as PAI |
| §4.34 | PotentialModularityAndCompatibleSystems (PMCS) §1.16 | yes | yes: "The arithmetic representation ring" | cited as PMCS |
| §4.34 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes | yes: AL.2.4, global Godement–Jacquet theory |  |
| §4.34 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §4.34 | RepresentationTheory.CompactGroups Layers 5–6, §§E.2–E.5 | yes | yes: Peter–Weyl; characters; E.2 symmetric powers, E.3 torus characters, E.4 Weyl integration, E.5 classification |  |
| §4.38 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes: "Polarization twists, base change and discrete sums" |  |
| §4.38 | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes | yes: "Local comparison, monodromy and purity" |  |
| §4.42 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.7 strong multiplicity one; AL.3.6 poles, functional equations and the closed boundary |  |
| §5.4 | AutomorphicSpectralTheory Layer 6 | yes | yes: "Paley–Wiener theory and trace distributions" |  |
| §5.7 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes | yes: AG2.6.11 and AG2.6.12 carry the two titles the line names |  |
| §5.7 | EnhancedDerivedSheaves Layers E0, E5 | yes | yes: E0 higher-category operations and stable API; "E5:presentability: Presentable categories, Ind-completion and their extensions" |  |
| §5.7 | SmoothRepresentationsOfLocalGroups Layer SR.0d | yes | yes: "the derived smooth category" |  |
| §5.11 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.1 Whittaker realizations and parameter estimates |  |
| §5.11 | AutomorphicSpectralTheory §7.1 | yes | yes: "Solvable `GLₙ` base change and descent" |  |
| §5.11 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | yes: "All-place compatibility for supplied global cyclic base change" |  |

- Scope of the change: all 74 lines are `main`'s text (the tree-wide citation rewrite, merged in). Against `main` the folder still differs by 23 lines, the same as at `49e29ba`: §3.34, its consumer line and the theta-interfaces sentence.
- Cross-roadmap citations resolved: every supplier citation of the needs lines of the 37 changed sections, 96 rows (table above) covering the 84 section–roadmap pairs, each opened at its heading at this head; two items do not rest on the supplier named (C02), and one names the neighbouring unit of the right roadmap (N02).
- Source locators checked: none new; the change adds or alters no locator. Seeded sample: §§2.23, 2.24 and 4.21 fall in changed lines, in a citation only (rows above); the other twelve are untouched. The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. The dependency check printed `depcheck: 35 roadmaps, 189 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Record: the 6 layers at the merge base are kept with their titles; one heading added (§3.34), none removed or renumbered.
- Changes outside the folder: 51 READMEs and 7 Lean files, all in the roadmap folders the pull request names as its own.
- Pull request's text: read at its live state (66 thousand characters). Its sentences on this roadmap (§3.34, the theta-interfaces sentence, the consumer) agree with the head; it says that the tree-wide citation rewrite is on `main` and merged in, and lists the open pull requests that also change this folder.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. No open pull request drops an id this README cites, and none conflicts with this head inside this folder (the reported conflicts with two open pull requests lie in four other READMEs, which the description names).

Source independence: changed passages only; 0 passages compared with 0 sources, since the change alters citation forms of other roadmaps and no prose taken from a source; largest share unchanged from the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, as read in the previous review.

## Not verifiable

- The works the route of §3.34 names through Mœglin–Renard (Rallis 1984, Mœglin–Waldspurger 1995, Mœglin 2006, Yamana 2014) were not read; their content is taken as Mœglin–Renard report it. Unchanged from the previous review.
- The case (3) formulas of §3.34 stand as in the previous reviews: checked against Mœglin–Renard's statement only.

## Source issues

- none

## For the human reviewers

- none
