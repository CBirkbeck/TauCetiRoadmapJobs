# Review of ModularityAndLanglandsExtensions (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 88 lines changed since `010f360` finds no finding. Two of those lines are this pull request's own, in §2.54: the base case now states the twist that makes the weights of the lifted character pairwise distinct, and the third Check has the exponent `−b`; both were recomputed under the README's conventions and are correct. The other changed lines are `main`'s re-pointing of supplier citations to the ids the suppliers' headings carry, merged into the branch; every re-pointed id resolves to a heading of the cited roadmap with the subject the citing line uses. One small correction (three older supplier citations that name the wrong place) and one format note, carried over, do not block; nothing is left for a human to decide.

## C01 — Three needs lines name a supplier for something it states elsewhere or not at all

A reader who follows these three citations does not find the named statement there. §2.17 (line 783) has "GGD, symplectic induction": GlobalGaloisDeformations states polarized deformation problems (Layer G7) and no symplectic induction; the construction is ArithmeticGaloisRepresentations §7.5. §2.23 (line 870) has "ModularForms Layer 10B for the full-level genus calculation": §10B is the cohomology of compact Riemann surfaces, and the genus formula for `Γ(N)` is §10A. §3.3 (line 1390) has "SR, normalized induction and meromorphic intertwiners": SmoothRepresentationsOfLocalGroups has the induction (Layer SR.2) and no meromorphic intertwining operators; their continuation is AutomorphicSpectralTheory §2.4, which the same line cites without a section.

The wording is older than this change, which altered other items of the same lines. Naming ArithmeticGaloisRepresentations §7.5 in §2.17, §§10A–10B in §2.23, and AutomorphicSpectralTheory §2.4 for the intertwiners in §3.3 would make the three true.

## N01 — In §2.54 `ρ̄₂` is the irreducible quotient, while in §2.53's lifting theorem `ρ̄₂` is the extension

§2.54 (line 1267) still applies §2.53's theorem "relative to those of `ρ₂`", where `ρ₂` plays the part of §2.53's α and §2.53's `ρ̄₂` is the middle term. Saying "`ρ₂` in the role of α" would let a reader match the two statements.

## Previous findings

- none: the previous report (at `010f360`) had no finding. Its other remarks:
- C01 — repaired: "a character whose reduction on inertia is `ū↦N(ū)^{−b}`, with N the norm from `𝔽_{p²}` to `𝔽_p`" (third Check of §2.54, line 1273).
- C02 — repaired: "(PadicHodgeTheory §3.6, then a twist: … the crystalline character that is `u↦∏_σ σ(u)^{(q−1)m_σ}` on units and 1 at a uniformizer has trivial reduction, and twisting by it moves the weight at each σ by `−(q−1)m_σ`)" (line 1267).
- N01 — not repaired: "relative to those of `ρ₂`" (line 1267); N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54, twist in the base case: sign of the weight shift | `K_n=ℚ_p`, `m=1`: the character `ε^{p−1}` | README conventions: `ε∘Art(u)=u` on units (geometric reciprocity), `HT(ε)=−1`; `ε^{p−1}` is `u↦u^{p−1}`, weight `−(p−1)` | shift `−(q−1)m_σ` as written | none |
| §2.54, twist: trivial reduction | residue field of `K_n` of cardinality q, any integers `m_σ` (negative too) | `σ(u)` reduces into a field of q elements, so `σ(u)^{q−1}≡1`; value 1 at the uniformizer | reduction trivial; the lift keeps `ψ̄` | none |
| §2.54, twist against PadicHodgeTheory §3.6 | its classification `ψ(Art^arith(u))=∏τ(u)^{−h_τ}`, weights `h_τ`, with `ℚ_p(1)` of weight `+1` | twist is `∏σ(u)^{−(q−1)m_σ}` on arithmetic Artin: supplier weight `+(q−1)m_σ`, README weight `−(q−1)m_σ` (opposite sign conventions) | crystalline on all units; consistent | none |
| §2.54, distinct weights reachable | `K=ℚ_p`, `n=2`, weights `(b,b)`, `m=(0,1)`, `q=p²` | new weights `(b, b−(p²−1))`, distinct since `p²−1≥3`; in general take the `m_σ` pairwise distinct with gaps exceeding the spread | pairwise distinct | none |
| §2.54, third Check, exponent | `K=ℚ_p`, `n=2`, weights `(b,b)` | `ψ∘Art(u)=N(u)^{−b}` on units; reduction `N(ū)^{−b}`, fixed by the Frobenius of `𝔽_{p²}` since `N(ū^p)=N(ū)` | Check true as written | none |
| §2.54, second Check against the new sign | `1⊕ε⁻¹` over `ℚ_p` | `ε⁻¹` is `u↦u⁻¹`, weight `+1`; weights `{0,1}` | agrees with the twist's sign | none |
| §4.15 (sampled; its needs line re-pointed) | newton-thorne-hilbert Lemma 2.1 | source: F totally real, π RAESDC with no nontrivial self-twist, `n≥1`, (1) all-place Π ⇔ (2) every `(p,ι)` ⇔ (3) some `(p,ι)`; README the same | same statement | none |
| §2.24 (sampled; its needs line re-pointed) | bcgnt-2025 Proposition 6.2.3 | source conclusion: `Sym^{n−1}R` weakly automorphic of level prime to `X₀`; `S_UA` of level prime to `X₀∪{v|pr}`; README the same | same conclusion | none |
| Headline §4.34 (its needs line re-pointed) | elaboration at this head | one `sorry` warning, line 65; 3 declarations, signatures as at `010f360` | unchanged | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | PotentialModularityAndCompatibleSystems §1.15 | yes: "L-functions and archimedean factors" | yes: L-functions of a system | unchanged citation |
| §0.1 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes: "Polarization twists, base change and discrete sums" | yes | was "AG2.2" |
| §0.1 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes: "Godement–Jacquet standard functions" | yes: standard L-functions | was "AL.2" |
| §0.2 | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.2 | yes: "Algebraic weights, characters and good-place attachment"; AG2.2 as above | yes: polarized automorphic representations | name written in full |
| §1.2 | AutomorphicFormsOnReductiveGroups §5.8 | yes: §5.8 "Residual and torsion Hecke eigenclasses", with its §5.8a "Universal anemic presentation and eigensystems" | yes: anemic eigensystems (in §5.8a) | unchanged citation |
| §1.2 | GL2AutomorphicRepresentationsAndTransfer §§R16.4.4, R17.5.5 | yes: "Hecke-data comparison for strong multiplicity one"; "From weak Artin matching to every finite place" | yes | unchanged citation |
| §1.2 | AutomorphicLFunctionsAndLocalFactors Layers AL.2, AL.3 | yes: AL.2 as above; "Rankin–Selberg theory and function-field factors" | yes: Godement–Jacquet theory; strong multiplicity one and boundary nonvanishing | name written in full |
| §1.2 | AdelicAlgebraicGroups §2.4 | yes: "Gauge forms and Tamagawa normalization", item *convergence-factors* | yes: convergence factors from the character module | unchanged citation |
| §1.2 | AnalyticNumberTheoryPartI §§2.18, 2.31 | yes: "Norm-regrouped Artin coefficient comparison"; "Artin continuation near the line one" | yes | unchanged citation |
| §1.2 | Chebotarev Layer 10 | yes (completed roadmap): "Dirichlet-density Chebotarev" | yes | unchanged citation |
| §1.6 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes: "Integral blocks, Whittaker projectives and families" | yes: generic local representations of `GL_n` | unchanged citation |
| §1.6 | AutomorphicLFunctionsAndLocalFactors, Representation prerequisites; Layer AL.3 | yes: "Representation prerequisites", §AL.R.2 "Archimedean `GLₙ` parameters"; AL.3 as above | yes | AL.3 written in full |
| §1.9 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes: "Automorphic induction and solvable Artin representations" | yes | was "GL2T" |
| §1.11 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes: strong multiplicity one, Rankin–Selberg nonvanishing | was "AL.3" |
| §1.13 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes: "The Gelbart–Jacquet adjoint lift" | yes: the `GL₃` lift entering `GL₂ × GL₃` | unchanged citation |
| §1.13 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes: "Parameters and local determinant comparisons" | yes | was "AL.4" |
| §1.14 | EndoscopicTransferAndUnitaryTraceComparison §§11.0f, 11.0h | yes: "Analytic inputs for the rank-four transfers"; "Symplectic and orthogonal global classification and the rank-four transfers" | yes: exterior-square transfer | unchanged citation |
| §1.14 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes, as above | yes | was "AL.4" |
| §2.3 | CrystallineLocalGlobalCompatibilityCM §§1.1–1.8, 2.3–2.4, 5.7–5.8, 6.6–6.13, 7.4 | yes: the end points of each range are headings or bold labels (1.1, 1.8, 2.3, 2.4, 5.7, 5.8, 6.6, 6.13, 7.4) | yes: P-ordinary parts, independence of weight, boundary summands, degree shifting, torsion compatibility | unchanged citation |
| §2.3 | IntegralHeckeAndGaloisDeterminants §1.6 | yes: "Compatible local compression" | yes | unchanged citation |
| §2.3 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes: "Coefficient-prime comparison and compatible systems" | yes | was "AG2.6" |
| §2.3 | IgusaVarietiesAndTorsionConcentration §7.15 | yes: "The Caraiani–Newton middle-degree export" | yes: middle-degree torsion-freeness and boundary surjectivity | was "IG.7.15" |
| §2.9 | EtaleCohomologyFoundations §§F.2.1–F.2.2, F.4.0–F.4.6, F.10.1–F.10.2, F.10.2b | yes (F.2.1, F.2.2, F.4.0, F.4.6, F.10.1, F.10.2, F.10.2b headings) | yes: proper and smooth base change, adic realization, Frobenius comparison | was "F.4 and F.10" |
| §2.9 | InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3 | yes: finite-coefficient and rational trace formulas | yes: trace formula | unchanged citation |
| §2.9 | PadicHodgeTheory (no section named) | yes: §8.1 "Proper smooth, crystalline and semistable realizations" | yes: proper smooth de Rham comparison | unchanged citation |
| §2.17 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes, as above | yes: polarized Galois representations | was "AG2.0" |
| §2.17 | GlobalGaloisDeformations (no section named) | Layer G7 "Polarized problems and arbitrary-rank Taylor–Wiles data" exists | no for the words "symplectic induction": that construction is ArithmeticGaloisRepresentations §7.5 | unchanged citation; C01 |
| §2.20 | PotentialAutomorphyInfrastructure Layer 2 | yes: "Soluble transport and rank-two compatible systems" | yes | unchanged citation |
| §2.20 | AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.5 | yes: AG2.2 as above; "Local comparison, monodromy and purity" | yes | names written in full |
| §2.23 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes: "Discriminants and coupling" | yes: its fixed-pairing twist `Yρ̄`, `Xρ̄` | unchanged citation |
| §2.23 | ModularCurvesPartII §§5.13–5.14, 4.10, 6.4–6.5 | yes: fixed-pairing compactified curve; compactified `X(ρ)`; geometric connectedness; analytic comparison; geometric irreducibility | yes | unchanged citation |
| §2.23 | ModularCurves §§0.5, 5.2–5.3, Layer 10 | yes: descent and spreading out; full ordered bases and fixed pairing; the twisted curve `Y(ρ)`; compactified coarse curves and cusps | yes | was "§§0E, 5B–5C" |
| §2.23 | ModularForms Layer 10B | yes: "Compact-Riemann-surface cohomology" | in part: 10B gives the genus as `dim H¹(X, 𝒪)`; the genus formula for `Γ(N)` is §10A of the same layer | unchanged citation; C01 |
| §2.23 | PotentialModularityAndCompatibleSystems §§2.8–2.10, 2.23 | yes: integral-point theorem; split-field density (two sections); potential realization of local Galois data | yes: point selection, local conditions | unchanged citation |
| §2.24 | AutomorphicSpectralTheory §7.1 | yes: "Solvable `GLₙ` base change and descent" | yes | unchanged citation |
| §2.24 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.26–6.29 | yes (five headings: all-place compatibility, cyclic automorphic induction, unitary base change and descent, worked checks, cohomological unitary weak base change) | yes | unchanged citation |
| §2.24 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes | was "AL.3" |
| §2.26 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes, as above | yes | was "AG2.0" |
| §2.26 | PotentialAutomorphyInfrastructure Layer 2 | yes, as above | yes: soluble comparisons | unchanged citation |
| §2.40 | PotentialModularityAndCompatibleSystems §§1.15, 1.16 | yes: "L-functions and archimedean factors"; "The arithmetic representation ring" | yes | unchanged citation |
| §2.40 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes, as above | yes | was "AG2.2" |
| §2.40 | AutomorphicLFunctionsAndLocalFactors Layer AL.2 | yes, as above | yes | was "AL.2" |
| §2.41 | PotentialAutomorphyInfrastructure Layer 2 | yes, as above | yes | unchanged citation |
| §2.41 | PotentialModularityAndCompatibleSystems §§1.16, 1.17 | yes: 1.16 as above; "The common monodromy component field" | yes | unchanged citation |
| §2.41 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes, as above | yes | was "AG2.2" |
| §2.43 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes | was "AL.3" |
| §2.43 | PotentialModularityAndCompatibleSystems §1.16 | yes, as above | yes | unchanged citation |
| §2.43 | AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.6 | yes, as above | yes: good-prime construction, away-prime comparison | name written in full |
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes | yes: §3.6 classifies crystalline characters by exponents on all units and gives crystalline lifts of characters; the twist is now written out | previous C02 repaired |
| §2.54 | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | yes, headings at this head | yes, as in the previous review | unchanged citation |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §2.17, §§11.0a–11.0c, 11.0d, 11.0g, §§4.7, 4.10, 5.2, 6.18 | yes (all ten headings) | yes: weighted distributions; weighted fundamental lemma and stabilization; tempered classifications; smooth and twisted transfer, intertwiner normalization, elliptic stabilization | §2.17 now named for the distributions |
| §3.2 | AutomorphicSpectralTheory Layer 6 | yes: "Paley–Wiener theory and trace distributions" | yes: invariant trace formula | was "AS.6" in the needs line |
| §3.2 | SmoothRepresentationsOfLocalGroups (no section named) | yes: Layer SR.2, §SR.2.2 "Jacquet functors and parabolic induction" | yes: induction and Jacquet modules | unchanged citation |
| §3.3 | AutomorphicLFunctionsAndLocalFactors Layers AL.4, AL.3 | yes, as above | yes: unramified factors; Rankin–Selberg continuation and poles | names written in full |
| §3.3 | SmoothRepresentationsOfLocalGroups (no section named) | Layer SR.2 exists, with parabolic induction | in part: induction yes; that README states no meromorphic intertwining operators | unchanged citation; C01 |
| §3.3 | AutomorphicSpectralTheory (no section named) | yes: §2.4 "Langlands meromorphic continuation and functional equations" | yes: Eisenstein functional equations | unchanged citation |
| §3.5 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, as above | yes | unchanged citation |
| §§3.5, 3.7 | GL2AutomorphicRepresentationsAndTransfer Layer R16.3 | yes: "Local parameters and factors" | yes | was "GL2T" |
| §3.7 | ClassFieldTheory Layer 7 | yes: "the absolute local Artin map, its normalizations, and conductors" | yes | unchanged citation |
| §3.8 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes | was "AL.3" |
| §3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, as above | yes | unchanged citation |
| §3.14 | AutomorphicLFunctionsAndLocalFactors Layer AL.4 | yes, as above | yes | was "AL.4" |
| §3.30 | AutomorphicSpectralTheory §7.1 | yes, as above | yes: cyclic base change and descent | unchanged citation |
| §3.30 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 11.0d–11.0e, 11.1, 11.0g–11.0h | yes (six headings: all-place compatibility, unitary local and global classification, `GSp_4`–`GL_4` transfer, symplectic local and global classification) | yes | unchanged citation |
| §3.30 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes, as above | yes | was "AG2.2" |
| §3.30 | AlgebraicModularFormsAndSerreWeights §5.10 | yes: "Deligne–Serre eigenvalue lifting" | yes | unchanged citation |
| §4.13 | ClassFieldTheory (no section named) | yes: Layers 7 and 11, local Artin map and global Artin reciprocity | yes: Hecke characters of the CM field | unchanged citation |
| §4.13 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes, as above | yes | was "GL2T" |
| §4.15 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes, as above | yes | was "AG2.2" |
| §4.15 | Chebotarev Layer 10 | yes, as above | yes | unchanged citation |
| §4.16 | PotentialAutomorphyInfrastructure §§2.12, 2.26 | yes: "Rank-two large residual image"; "Prime-field large residual image" | yes | unchanged citation |
| §4.16 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes, as above | yes | was "AG2.2" |
| §4.18 | AutomorphicFormsOnReductiveGroups Layers 5–6 | yes: "cohomological parameters and arithmetic coefficients"; "Hermitian pairs and coherent representations" | yes | unchanged citation |
| §4.18 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes, as above | yes: regular algebraic of weight λ | was "AG2.0" |
| §4.19 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes: Whittaker realizations, parameter estimates | was "AL.3" |
| §4.19 | PotentialModularityAndCompatibleSystems §§1.7–1.8 | yes: "Linear-algebra operations on families"; "Operations with polarization witnesses" | yes | unchanged citation |
| §4.21 | PotentialModularityAndCompatibleSystems §1.21 | yes: "Density-one residual irreducibility" | yes | unchanged citation |
| §4.21 | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes, as above | yes: purity | was "AG2.5" |
| §4.28 | PotentialModularityAndCompatibleSystems §1.16 | yes, as above | yes: Brauer decomposition of virtual classes | unchanged citation |
| §4.28 | AutomorphicLFunctionsAndLocalFactors Layers AL.2, AL.3 | yes, as above | yes | names written in full |
| §4.34 | PotentialAutomorphyInfrastructure §2.3 | yes: "Soluble base change and descent" | yes | unchanged citation |
| §4.34 | PotentialModularityAndCompatibleSystems §1.16 | yes, as above | yes | unchanged citation |
| §4.34 | AutomorphicLFunctionsAndLocalFactors Layers AL.2, AL.3 | yes, as above | yes | names written in full |
| §4.34 | RepresentationTheory.CompactGroups Layers 5–6, §§E.2–E.5 | yes: Peter–Weyl; characters of compact groups; symmetric powers, torus characters, Weyl integration, classification of irreducibles | yes: the range now reaches the classification the line names | was "§§E.2–E.4" |
| §4.38 | AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.5 | yes, as above | yes | names written in full |
| §4.42 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes | was "AL.3" |
| §5.4 | AutomorphicSpectralTheory Layer 6 | yes, as above | yes: invariant trace formula | was "AS.6" |
| §5.7 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes: §AG2.6.11 "Relative Fargues–Fontaine curves and degree-one divisors", §AG2.6.12 "Bundle strata, lisse categories and the geometric Hecke action" | yes | name written in full |
| §5.7 | EnhancedDerivedSheaves Layers E0, E5 | yes: "A concrete enhancement and higher-category operations"; E5:abstract and E5:presentability, the latter with "Compact generation and Ind-completion" | yes | unchanged citation |
| §5.7 | SmoothRepresentationsOfLocalGroups Layer SR.0d | yes: "the derived smooth category" | yes: derived smooth comparison | name written in full |
| §5.8 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes: §AG2.6.13 "The parameter stack and geometric spectral action" | yes: `parameterStack` | name written in full |
| §5.8 | LanglandsParameterStacks §§1.5, 1.8–1.11, 1.16–1.18 | yes (eight headings: complete-intersection parameter schemes, derived parameter stacks, classicality, Tate duality, cotangent complexes, singularities, Hochschild operators and singular support, nilpotence) | yes | unchanged citation |
| §5.8 | SmoothRepresentationsOfLocalGroups §§SR.6.1–SR.6.2 | yes: "Finite-wild parameters"; "Finiteness of the invariant quotient" | yes: the cocycle carrier | unchanged citation |
| §5.8 | SchemeAndStackFoundations (no section named) | yes: §1.21 "Quotient stacks, line bundles with a section, root stacks" | yes | unchanged citation |
| §5.8 | EnhancedDerivedSheaves Layer E5 | yes, as above | yes | unchanged citation |
| §5.8 | ReductiveGroupsPartII Layer RG2.5 | yes: "integral dual data" | yes: dual root data | unchanged citation |
| §5.8 | ClassFieldTheory Layer 9 | yes: "the local Weil group" | yes | unchanged citation |
| §5.11 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, as above | yes | was "AL.3" |
| §5.11 | AutomorphicSpectralTheory §7.1 | yes, as above | yes | unchanged citation |
| §5.11 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes: "All-place compatibility for supplied global cyclic base change" | yes | unchanged citation |
| supplier contracts, EndoscopicTransferAndUnitaryTraceComparison | AutomorphicSpectralTheory §§7.0a–7.0c, 7.1, 7.3 | yes (7.0a, 7.0b, 7.0c, 7.1, 7.3 headings) | yes: cyclic base change and Shintani lift | §7.3 added |

- Source locators checked against the text: 2 in the sampled sections whose lines changed (newton-thorne-hilbert Lemma 2.1, line 408; bcgnt-2025 Proposition 6.2.3, lines 3023–3096); the supplier's classification of crystalline characters read for the twist (PadicHodgeTheory §3.6). The other sampled sections that fall in changed lines (0.1, 3.5, 5.4, 5.11) changed only in the spelling of a supplier's name; their locators are as the earlier reviews read them.
- Cross-roadmap citations resolved: 101 rows above, each against the cited README at this head (which contains `main`); the citation search over `main` and the open heads lists none as found nowhere.
- Library declarations opened: none; `Suggested.lean` is unchanged since `010f360` and since the merge base.
- Automatic checks: every check passed. Elaboration of `Suggested.lean`: `sorry` (line 65) the only warning. Dependency check: `depcheck: 35 roadmaps, 189 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Record: against the merge base the folder differs by §2.54 and three list lines only (22 insertions, 2 deletions); the 6 layers keep their ids and titles, no heading is removed or renumbered.
- Outside the folder: the pull request changes nothing outside the 24 roadmap folders it names as its own (the diff against the merge base is empty elsewhere); the files changed since `010f360` outside them are `main`, merged in.
- Description: the row "ModularityAndLanglandsExtensions | §2.54 | CompletedCohomologyAndLocalGlobalCompatibilityPartII" and the sentence citing §2.54 agree with this head; the change since `010f360` alters nothing they describe.
- Duplication: no other roadmap on `main` or at an open head states the lift of §2.54 or cites Emerton–Gee's Theorem 6.4.4 for it; the only citations of §2.54 are those of this pull request's CompletedCohomologyAndLocalGlobalCompatibilityPartII (§1.2).

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII and PotentialAutomorphyInfrastructurePartII; nothing shared (the last two cite §2.1 here as the owner of potential diagonalizability; none states the lift of §2.54). The open pull requests that conflict with this one do so in other folders (ComplexMultiplicationAndExplicitReciprocity, OrdinaryAutomorphicFormsAndModularityLifting, SmoothRepresentationsOfLocalGroups), not in this one; no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 2 passages compared with 1 source (the twist clause and the third Check of §2.54 against emerton-gee-2023, proof of Theorem 6.4.4(1), pp. 168–169), none shared: the source takes the step from a cited lemma and does not write the twist out; largest share in the changed text emerton-gee-2023; no layer added, removed or reordered, so contents not compared.

Research link: §2.54 is Emerton–Gee's Theorem 6.4.4(1) (2023), the lift that removes the potential-diagonalizability hypothesis from the patching construction of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin as CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 uses it. Rests on README §2.54, the consumer's §1.2 and emerton-gee-2023, read here.

## Not verifiable

- Gee–Herzig–Savitt, Lemma 7.1.1, which Emerton–Gee cite for the base case, was not read; the twist was checked by computation and against PadicHodgeTheory §3.6 instead.
- The sources of the sampled sections 0.1, 3.5, 5.4 and 5.11 are not among the cached texts; only the spelling of a supplier's name changed in those sections, and their locators were not read again.

## Source issues

- **Misprint** in emerton-gee-2023 at Theorem 6.4.4(4), printed p. 169: the source bounds the weight gaps for indices up to `n−1`; it should be `d−1`, since the dimension is d throughout; affects nothing.

## For the human reviewers

- none
