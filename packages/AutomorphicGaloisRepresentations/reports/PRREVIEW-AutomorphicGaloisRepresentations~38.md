# Review of AutomorphicGaloisRepresentations (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 67 lines changed since `7ae4c71`. The previous review had no finding. All of the change in this folder since then comes from merging `main`: the build guide, the `*Needs:*` lines of §§0.4, 1.5a and 4.2 and the Layer 1 Dependencies paragraph now read as on `main`, and against `main` the pull request still changes only the `*Needs:*` lines of §§0.7 and 3.14 and one supplier-contract label. No statement changed and every citation in the changed lines resolves. One small correction on untouched text, carried from the previous review and not blocking; nothing is left for a human to decide.

## C01 — Untouched text: the Layer 3 Dependencies paragraph lists three suppliers' sections without a section sign

`README.md`, `### Dependencies` of Layer 3 (line 2003), unchanged from `main`: "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII AG2.0 and AG2.P". After a roadmap's bare name, the ids after the first (`R18.4`, `R17.3`, `AG2.P`) carry no sign of their own, and the tools that build the merge order from these paragraphs may read them as this roadmap's own and drop the supplier edge. The sections exist and are cited correctly on the `*Needs:*` lines of Layer 3. Writing "HilbertModularVarietiesAndShimuraCurves §§R18.2, R18.4–R18.5", "GL2AutomorphicRepresentationsAndTransfer §§R16.3, R17.3–R17.5" and "AutomorphicGaloisRepresentationsPartII §§AG2.0 and AG2.P" removes the doubt.

## Previous findings

- none: the previous report (of `7ae4c71`) had no finding. Its C01, on untouched text, is not taken up and is written again above as C01 (line 2003 reads as before).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes ("Finite-coefficient periods, descent and geometric comparison") | yes: the finite-coefficient period adapter on the labelled `K⊗E` factors, in the `HT(ε)=−1` convention | line as on `main`; narrowed from the whole layer AG2.P |
| §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes | yes: finite-coefficient crystalline periods, used to identify the rational filtered module with `D_cris(V)` | line as on `main` |
| §1.5a | LocalGaloisDeformationRings §1.6 | yes ("The Fontaine–Laffaille deformation condition") | yes: the common coefficient Fontaine–Laffaille category, its covariant realization, exactness and coefficient extension and reduction; it names §1.5a as the user of its free-lattice and torsion specialisation | item unchanged |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes ("Continuation and the Rankin–Selberg pole criterion") | yes: `Λ(s,π_n×π_m)` entire for `n≠m`, here `n=2`, `m=1`; simple pole for the trivial `GL₁` self-pair | narrowed by this pull request from the layer AL.3 |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes ("Rankin–Selberg nonvanishing on the boundary") | yes: no zeros of `L^S(s,π₁×π₂)` on `Re(s)≥1`, poles only in the contragredient-twist case; for `n=m=1` this is the Hecke-character value used | narrowed by this pull request |
| §0.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes (sixteen headings, "3.1 The canonical de Rham completion and its Galois action" to "7.4 The fundamental exact sequence") | yes: `B_dR` with its filtration, the crystalline and maximal period rings with Frobenius, the invariant modules and comparison maps, regularity and the comparison predicates | line as on `main`; item unchanged |
| §0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes ("Period functors with finite coefficients", "Labelled Sen operators") | yes: `D_dR(V)` for an `E`-representation with the `K⊗E` action retained, labelled Hodge–Tate weights with `χ_cyc` of weight `+1`, and the labelled Sen operator | item unchanged |
| §0.4 | RigidAnalyticGeometry Layers 1 and 6 | yes ("Layer 1: affinoid algebras and their topology", "Layer 6: general G-topologies and rigid gluing") | yes: the affinoid coefficient algebras of a family and the G-topology in which the family is glued | item unchanged |
| §1.5a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.9, R07.3.12–R07.3.17 | yes ("Tame inertia on the simple objects, and the weight dictionary"; "The essential image on the safe interval …" to "`G_K`-stable lattices of crystalline representations of weights in `[0, p − 2]`") | yes: the weight dictionary (a jump in degree `i` is Hodge–Tate weight `i`, `χ_cyc` of weight `+1`), strongly divisible lattices and their lattice functor, admissibility below length `p` | item unchanged |
| §1.5a | ArithmeticGaloisRepresentations §2.3 | yes ("Characters of inertia") | yes: the cyclotomic and tame inertia characters in which the labelled weights are read | item unchanged |
| §4.2 | DeligneWeightsAndPurity §§4.3, 7.15 | yes ("The Weil theorem for smooth projective varieties"; "Purity for proper smooth varieties and rational homology manifolds over a finite field") | yes: Frobenius eigenvalues on `Hⁱ` of a smooth projective variety are Weil numbers of weight `i`; purity of weight `n+i` for a lisse pure sheaf on a proper smooth variety | item unchanged; sections read at this pull request's head |
| §4.2 | HilbertModularVarietiesAndShimuraCurves Layer R18.4 | yes ("Coefficient cohomology, Ihara's lemma and finite-level comparisons") | yes: quaternionic local systems and finite-level cohomology (R18.4.1–R18.4.2), automorphic eigenspaces (R18.4.25), coefficient purity (R18.4.35–R18.4.36) | item unchanged; a whole layer is cited |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer Layer R17.4 | yes ("Cyclic, solvable and cubic base change") | yes: cyclic and solvable base change with all-place compatibility (R17.4.1–R17.4.11), used to reach a field where the quaternionic realization exists | item unchanged; a whole layer is cited |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer Layer R16.2 | yes ("Local representations and newvectors") | yes: the nonarchimedean classification (R16.2.1, R16.2.14) in which the Satake parameters bounded by the theorem are read | item unchanged |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes ("Automorphic induction and solvable Artin representations") | yes: automorphic induction with prescribed local components (R17.5.16) | item unchanged |
| §4.2 | ArithmeticGaloisRepresentations §§2.1–2.6 | yes ("Decomposition groups" to "Monodromy filtration and purity") | yes: decomposition groups, Frobenius, the Weil–Deligne adapter, local factors and the purity predicate the bound is stated with | item unchanged |
| §0.7 | ShimuraVarieties Layers 1–4 and §§8.18–8.23 | yes ("Layer 1: The complex analytic tower" to "Layer 4: Reciprocity, canonical models and foundational descent"; "8.18 Reflex-field descent of the minimal compactification" to "8.23 General-data minimal compactification interface") | yes: canonical models and the general-data canonical tower with its Hecke correspondences (8.22) | item unchanged by this pull request |
| §0.7 | PELModuli Layers M0–M4 | yes ("Layer M0: Linear algebra and reflex fields" to "Layer M4: Canonical models, twists and integral level changes") | yes: PEL data, moduli, smooth good models and canonical models of the auxiliary unitary surface | item unchanged |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes ("Quaternionic PEL bridge instance") | yes: the datum `B′=B⊗_F E` with its pairing and involution, specialised from PELModuli M0 and M1, which is the auxiliary PEL comparison named | item unchanged |
| §0.7 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7, F.8 | yes ("F.4.0 Stable lattices and integral models" to "F.4.6 Continuous actions and finite-level operation comparison"; "F.5 Exceptional inverse image and duality" to "F.8 Perverse t-structures over a field") | yes: `ℓ`-adic coefficients with continuous actions, duality, purity and Gysin maps, weak Lefschetz | item unchanged |
| §0.7 | LefschetzPencilsAndVanishingCycles Layers LPV.0–LPV.2 | yes ("Nearby and vanishing cycles over a henselian trait", "Inertia, variation and the monodromy operator", "Ordinary quadratic singularities and the Picard–Lefschetz formula") | yes: nearby cycles and the monodromy operator used for weight–monodromy on the surface | item unchanged |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes (as for §4.2) | yes: the Weil bound and purity on the proper smooth special fibres | item unchanged |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes ("Monodromy filtration and purity") | yes: Jordan strings and the tensor monodromy `N⊗1+1⊗N′` with its Clebsch–Gordan lengths, which is the tensor step | item unchanged; the own-section item §3.10 was moved to the front of the line by this pull request |
| §3.14 | ArithmeticGaloisRepresentations §§1.1–1.10 | yes ("Continuous representations" to "Coefficient twists and Teichmüller lifts") | yes: continuous representations, semisimplification and absolute irreducibility (1.7), Brauer–Nesbitt (1.8) | item unchanged |
| §3.14 | ArithmeticGaloisRepresentations Layer 5 | yes ("recognition by Frobenius polynomials") | yes: a continuous representation is determined up to semisimplification by Frobenius polynomials on a density-one set, used to split a reducible `ρ` into two characters | item unchanged |
| §3.14 | GL2AutomorphicRepresentationsAndTransfer Layer R17.4 | yes | yes: base change with all-place compatibility, as for §4.2 | item unchanged |
| §3.14 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 (cited as "AG2.0, The l-adic character r_{l,ι}(χ)") | yes ("The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight") | yes: the unique `r_{l,ι}(χ)` matching `χ_v` at the finite places, with `Art_F` sending uniformisers to geometric Frobenius | item unchanged |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.14 pole argument, against §§AL.3.6.1 and AL.3.6.3 | `a₁=a₂`, `θ₁=θ₂`; `a₁>a₂`; `a₁=a₂`, `θ₁≠θ₂` | right side `ζ_F^S(s)²`: pole of order 2 at 1; otherwise `L(θ₁/θ₂,1+a₁−a₂)` with argument `≥1`: nonzero, order 1; left side entire (`n=2≠m=1`) | contradiction in every case, as stated | none |
| §3.14, removed Euler factors | `q_v=2`, `t=1`, `|θ(ϖ_v)|=1` | `|1−θ(ϖ_v)q_v^(−t)|≥1−1/2=1/2` | nonzero, as stated | none |
| §3.14 Check, zeros off the range | `ψ=|·|⁻⁴` at 2; `|·|⁻³` at 1 | `ζ(2−4)=ζ(−2)=0`; `ζ(1−3)=ζ(−2)=0` | the ordering `a₁≥a₂` is needed; Check true | none |
| AL.3.6.1 Check used for `n=m=1` | `π₁=1`, `π₂=|·|^(2i)`, `σ=−2` | poles of `Γ_ℝ(s+2i)ζ(s+2i)` at `−2i=iσ` and `1−2i=1+iσ` | agrees with the pole criterion | none |
| §0.7 → §3.10 and §4.2 → §§0.7, 3.10 (build guide and `*Needs:*` lines) | needs of §3.10 read | §3.10 needs §§3.7, 3.3a and suppliers, neither §0.7 nor §4.2; section check: 0 findings | no cycle; the build guide's sentence agrees with the two lines | none |
| §4.2 bound at `π_Δ`, `p=2` | `w=10`, `t₂=−24` | `2·2^(11/2)≈90.5≥24`; `24²=576<8192` | bound holds | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

- Source locators checked against the text: none new (the changed lines are a paragraph of the build guide, three `*Needs:*` lines and one Dependencies paragraph; no locator is added or changed, and no seeded-sample target lies in them).
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 27 on the `*Needs:*` lines of the five changed sections (the rows above; 5 on lines this pull request or the merge changed, 22 on items that stand unchanged), headings and statements read at this head.
- Dependency check: `depcheck: 70 roadmaps, 278 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean`: one warning, `declaration uses sorry` (line 89), no error. The file is unchanged since the merge base.
- Record: against the merge base the README changes by 4 lines in and 4 out; 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added. `metadata.toml` has `core = true`.
- Pull request text: the bullet on this roadmap ("Make the §3.10 prerequisite explicit in `AutomorphicGaloisRepresentations` §0.7 and cite the Rankin–Selberg pole criterion and boundary nonvanishing in §3.14") agrees with the head; the merge-order paragraph names the two open pull requests whose heads conflict with this one and says the second to merge rebases.
- Filed text: none found.

Overlap check: the diff adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity, PotentialModularityAndCompatibleSystems, WeightsInEtaleCohomology, SerreWeightAndLevelOptimisation and AlgebraicModularFormsAndSerreWeights were not re-read for scope. One other open pull request ("Divide the remaining large layers into sections") changes this README and conflicts with this head; the description states the order. No id this README cites is dropped by an open pull request.

Source independence: changed passages only; 5 changed passages (the build-guide sentences, three `*Needs:*` lines, one Dependencies paragraph) compared with 0 sources, none shared, since none restates a source; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this roadmap were not checked.
- Skinner, Remark, p. 256 (cited in §3.14): the text is not in the sources cache; the statement it supports is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
