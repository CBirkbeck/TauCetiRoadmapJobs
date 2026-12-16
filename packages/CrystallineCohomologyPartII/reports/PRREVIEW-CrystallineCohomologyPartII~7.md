# Review of CrystallineCohomologyPartII (pull request #6510 at 7e15d3b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `2461105`, so this round checked the pull request's title and description against this head and checked §4.7's citations against the suppliers this pull request edited since, in particular CrystallineCohomology §CR.3.6, whose parts (1)–(3) are now stated over any PD scheme. §4.7's use of §CR.3.6 (X smooth over a perfect field k, over W_n(k)) is an instance of the new statement, and the title and description agree with the head. Accepted, with no finding; one small correction and one format note are carried from the previous review, both about untouched text and neither blocking; the placement of §4.7 is still the one fact left for the human reviewers.

## C01 — Untouched text: Exact supplier contracts, *From TauCetiRoadmap.SchemeAndStackFoundations*: four supplier gaps are still written as requests to SchemeAndStackFoundations

The four paragraphs "What SchemeAndStackFoundations must provide" (lines 1863–1869) leave open gap:qcqs-frobenius-factorization, gap:reduced-flattening-by-blowup, gap:quasi-coherent-kunneth and gap:admissible-invariant-quotient-gluing. This pull request did not write them and its change does not touch them. Each would become a new section of SchemeAndStackFoundations, appended at the end of the layer that holds §0.26, §4.12, §2.6 and §1.17 respectively and cited from here, or be stated in this roadmap. This is for a separate pull request.

## N01 — §4.7 writes proposed names of SchemeAndStackFoundations in code font

`K0.toG0_bijective` (the *Needs:* line of §4.7, line 1023, the Layer 4 Dependencies paragraph and the supplier contract), with `K0`, `G0` and `projectiveBundle` in the contract, are names that SchemeAndStackFoundations §§5.4 and 5.7 propose in its README and declare in no Lean file (it writes *K0.toG0_bijective* in italics). A reader who searches for them finds no declaration. They would be written as that roadmap writes them, or cited by section and title alone.

## Previous findings

- none: the previous report (of `2461105`) had no finding. Its small correction C01 (the four inherited gaps) and its format note N01 (proposed names in code font) concern text this head leaves unchanged; they are written again above as C01 and N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.7 ¶2 and route step 3: pullback to the flag bundle is injective on `H^*_crys(−/W_n)` by CrystallineCohomology §CR.3.6, as restated at this head | S = Spec W_n(k), I = (p), S₀ = Spec k; X = Spec k, E = k², P = P¹; n = 1; p = 2 | (2) gives H⁰ = W_n, H² = W_n·ξ, else 0: π^* is the summand i = 0, injective. Log side H¹(P¹, W_nΩ¹_log) = ℤ/p^n·x ↦ ξ. n = 1: I = 0, trivial PD. p = 2: γ_m(p) = p^m/m! ∈ (p), and (p^n) is a sub-PD ideal | §4.7's case (X smooth over perfect k, over W_n) is an instance of the new (1)–(3); reductions W_{n+1} → W_n are in (3) | none |
| §4.7 comparison: limit over n and ⊗ K for X smooth projective | §CR.3.6 (4), §CR.3.2 (3) at this head | (4) keeps k perfect, X proper smooth, over W(k) and W(k)[1/p]: what MotivesAndAlgebraicCycles §2.9 uses; §4.7 itself takes the limit from §CR.3.2 (3), unchanged | consistent | none |
| §4.3 (sampled; cited by §4.7): Gros's class of an integral Y | Gro85 II Définition 4.1.7 | Gro85 line 1483, printed page 50 at line 1485; the class is the image under (4.1.6) of the class of the smooth locus | locator and statement hold | none |

The rows for the untouched statements stand as in the previous review, of `2461105`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | MotivesAndAlgebraicCycles §2.4, `cycleClassFromChern` | yes, at this head (line 397) | yes | unchanged since `2461105` |
| 4.7 | MotivesAndAlgebraicCycles §2.9, crystalline realization | yes, at this head (line 511) | yes: `H^*_crys(X/W)⊗K₀` on smooth projective k-schemes, cycle map §2.4's for CR.3.3's c₁ | unchanged since `2461105` |
| 4.7 | CrystallineCohomology §CR.3.2, *Proper smooth crystalline perfectness and reductions* | yes (line 2851) | yes, part (3) | — |
| 4.7 | CrystallineCohomology §CR.3.3, *The crystalline first Chern class and the hyperplane class* | yes (line 2915) | yes, over any PD scheme over Z_(p) | — |
| 4.7 | CrystallineCohomology §CR.3.6, *Crystalline projective-bundle formula* | yes (line 3555), changed since `2461105` | yes: (1)–(3) over any PD scheme (S,I,γ) and any V(I)-scheme with p locally nilpotent; covers S = Spec W_n(k), X smooth over k | the title §4.7 quotes is kept |
| 4.7 | CrystallineCohomology §CR.4.7, *Finite and infinite crystalline de Rham–Witt comparison* | yes (line 6634) | yes | — |
| 4.7 | CrystallineCohomology §CR.4.8, *Logarithmic Hodge–Witt sheaves* | yes (line 7167) | yes | — |
| 4.7 | SchemeAndStackFoundations §5.4, projective bundles | yes, on main (line 9077) | yes | — |
| 4.7 | SchemeAndStackFoundations §5.7, `K0.toG0_bijective` | yes, on main (line 9358), a proposed name | yes | N01 |

- Change since `2461105`: 0 lines in the folder; outside it, this pull request's own folders CohomologyComparisons, CrystallineCohomology, EtaleDualityAndPerverseSheaves and PeriodsAndSpecialValues changed. Of these only CrystallineCohomology §CR.3.6 is cited by this roadmap (§4.7 and its supplier contract); both were read against it. Nothing changes outside the six folders that are the pull request's own.
- Pull-request text against this head: the title (five new sections, six roadmaps edited) and the description were read sentence by sentence. For this folder: the §4.7 bullet (Gysin from the pushforward of §4.2, the graded-algebra product convention, the P² Check with −h², quasi-projectivity, §4.3 unchanged) matches lines 1009–1050; the table lists §4.7, the one heading the change adds; no layer, heading or Lean declaration is removed; MotivesAndAlgebraicCycles, CrystallineCohomology and SchemeAndStackFoundations were already suppliers at the merge base. The §CR.3.6 bullet states the generality the head now has ((1)–(3) over any PD scheme, (4) over a perfect field). No sentence contradicted, no change left unstated.
- Cross-roadmap citations resolved at this head: 9 (table above).
- Source locators checked against the text this round: 1 (Gro85 II Définition 4.1.7, p. 50). Of the fifteen sampled targets, only §4.3 is cited by text this pull request changes; the diff since `2461105` touches none.
- Elaboration of `TauCetiRoadmap/CrystallineCohomologyPartII/Suggested.lean` at this head: five `sorry` warnings and nothing else; the file is unchanged from `main`.
- Dependency check: `depcheck: 35 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all passed; the four inherited gaps are C01.
- Record: no layer or item of the README at the merge base `d31cf75` is removed or renumbered; §4.7 is added at the end of Layer 4.

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations (and MotivesAndAlgebraicCycles §§2.4, 2.9); crystalline c₁, projective-bundle formula and Gysin maps: CrystallineCohomology §§CR.3.3, CR.3.6, CR.3:duality.1 (cited); the crystalline realization, its cycle map and the crystalline blow-up, self-intersection and Riemann–Roch formulas: MotivesAndAlgebraicCycles §2.9 (cited); K_0 = G_0 and projective bundles: SchemeAndStackFoundations §§5.4, 5.7 (cited); logarithmic Chern classes, the logarithmic Gysin morphism and the comparison: this roadmap's §4.7 alone. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; the folder has no changed passage since `2461105`, so 0 passages were compared this round and the comparison of the previous review stands (6 passages with 2 sources, none shared beyond forced formulas); largest share CR12, about 102 of 295 source mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3 and 6 state the Berthelot–Bloch–Esnault slope < 1 comparison (BBE07, 2005) and Esnault's rational-point theorem (ESN03, 2002); Layer 5 states Chatzistamatiou–Rülling's Witt-rational singularities (CR12, 2011), used by Gongyo–Nakamura–Tanaka (GNT19) and Hacon–Witaszek (HW23); §4.7 is Gros (1985). Rests on the README's Summary and References.

## Not verifiable

- Jouanolou's Riemann–Roch without denominators, whose Chow-ring proof Gros transports for IV Théorème 3.1.3: no source is recorded for it, so the sufficiency of §4.7's listed inputs rests on the two differences Gros names on p. 85.
- Which product convention Gros himself uses: he does not state it; the README fixes the signed one, under which his Riemann–Roch sign and his crystalline comparison both hold.

## Source issues

- none

## For the human reviewers

- Scope: no other section of this roadmap cites §4.7; it stands here rather than in CrystallineCohomology (owner of §CR.4.8) because its comparison cites MotivesAndAlgebraicCycles §2.9, which itself cites CrystallineCohomology §§CR.3.2–CR.3.6.
