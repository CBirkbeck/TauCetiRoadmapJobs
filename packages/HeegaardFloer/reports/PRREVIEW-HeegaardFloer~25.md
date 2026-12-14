# Review of HeegaardFloer (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `5fb24ec`. The three rewritten GeometricCurrents citations, in the prose and `*Needs:*` line of 1.4 and in Layer 1's Dependencies, were checked against the supplier at the merge base and at this head. They name the same sections the old range "G1–G4a" named, and those sections still supply everything 1.4 uses: G1–G3, G3a and G4a are unchanged apart from two pointer sentences added to G1 and G2. No finding. One small correction, no format notes, and nothing left for the human reviewers to decide.

## C01 — In GeometricCurrents' own usage, "G4 and G4a" means all of layer G4, which is what the rewrite was meant to exclude

The supplier list of 1.4 is ambiguous: a reader cannot tell whether HeegaardFloer consumes only G4a or also G4b and the new flat-chain, mod-p and tangent-cone sections G4c–G4k.

In the GeometricCurrents README at this head, the G4 heading (line 764) has no text of its own before G4a. Elsewhere in that README a bare "G4" means the whole layer: "after G4's closure theorem" (line 1265) and "G4's compactness theorem" (line 1833) both refer to G4b. So "GeometricCurrents G1–G3a, G4 and G4a" (README lines 506, 563 and 1445) either adds nothing by "G4" or takes in all of G4a–G4k. On the second reading, the description's statement that these citations "now name exactly the sections they named before" does not hold. 1.4 uses G1, G2, G3 (whose comparison proof runs through G3a's Lipschitz chains) and G4a. "GeometricCurrents G1–G3a and G4a" would name exactly those sections in all three places. The citations "G2–G3" in 1.7 (lines 1052 and 1115) name the objects they use (orientation-line currents, interval product, rank drop), so they need no change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Citation set, lines 506/563/1445 | heading order at base and head | base "G1–G4a" = {G1,G2,G3,G3a,G4,G4a}; head enumeration = same six; old range read at head = those plus G3b, G3c | same set (G4 reading: C01) | C01 |
| GeometricCurrents G3 `integralCurrentHomologySingularIso`, integral coefficients (cited by 1.4) | ℝP² | ∂π#[upper hemisphere] = π#[equator] = 2[ℝP¹], so the class of [ℝP¹] has order 2: H₁ = ℤ/2; a real filling ½π#[D] would kill it | matches singular H₁(ℝP²;ℤ) = ℤ/2 | none |
| GeometricCurrents G2 rank drop (1.4's "dimension-drop") | T = [[0,1]²] in ℝ², f(x,y) = (x,0) | rank Df = 1 < 2; f#T(φ dx∧dy) = ∫ φ(x,0)·det Df = 0 | f#T = 0, as stated | none |
| GeometricCurrents G4a cone estimate | k = 1, T = circle of radius r about the centre | M(cone T) = πr²; r·M(T)/(k+1) = r·2πr/2 = πr² | equality, bound holds | none |
| 1.3/1.4 integral Morse complex of ℝP² | d₂ = ±2, d₁ = 0 | H₂ = ker d₂ = 0, H₁ = ℤ/2ℤ, H₀ = ℤ; over 𝔽₂ all three are 𝔽₂ | agrees with singular homology | none |
| 1.4 quartic flow `x'=x(1−x²)` | x₀ ∈ (−1,1)∖{0}; t = 0 | y = x² satisfies y' = 2y(1−y), so y = 1/(1+(x₀⁻²−1)e^(−2t)); at t = 0, x = x₀; rates 1 at 0, 2 at ±1 | formula and rates correct | none |
| 1.4 coordinate `u = log|x| − ½log(1−x²)` | along the flow | x'/x = 1−x², d/dt[−½log(1−x²)] = x·x'/(1−x²) = x²; sum 1 | u' = 1 | none |
| 1.4 Check, truncated 3-cube | 6 octagons, 12 squares, 8 hexagons | V = 8·6 = 48; E = (48+48+48)/2 = 72; F = 26; χ = 2; six faces only: 48−72+6 = −18 | as stated | none |
| 1.4 Check, octagon | vertex-truncated square | 8 − 8 = 0 | boundary circle | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (M.4) | GeometricCurrents G1 | yes, "G1. Test forms, currents and mass" | yes: currents, boundary, mass | adds only a pointer sentence (lines 250–252) |
| 1.4 (M.4) | GeometricCurrents G2 | yes | yes: integral carriers, pushforward, transverse submanifold intersection/pullback (line 431), rank-drop vanishing | adds only a pointer sentence (lines 296–297) |
| 1.4 (M.4) | GeometricCurrents G3 | yes | yes: `integralCurrentHomologySingularIso` with integral coefficients and its ℤ/2 check for ℝP² | identical to merge base |
| 1.4 (M.4) | GeometricCurrents G3a | yes | yes: the Lipschitz chain complex used in G3's comparison | identical to merge base |
| 1.4 (M.4) | GeometricCurrents G4, G4a | yes | G4a: deformation, approximation and cone fillings used by G3 | identical to merge base; C01 |
| 1.4 (M.4) | MorseTheory M2 | yes, 2.4 "CW exhaustion" | yes: CW complex homotopy equivalent to M, one λ-cell per critical point | not changed by this pull request |
| Layer 1 Dependencies | MorseTheory M1–M6; DifferentialGeometry Layers 2, 3, 8, 10; AlgebraicTopology Stages 5–6, 4.3; ComplexKahlerGeometry 5.1 (K5a), 7.1–7.2; CharacteristicClasses 2.3 (C2.3) | yes, every heading | not reread: untouched words of the changed line | all on main, none changed here |

- Previous findings: the previous report (of another pull request on this roadmap) has no finding, small correction or format note to account for.
- Source locators checked against the text: 0. The changed lines carry no locator. None of the seeded sample targets (1.5, 1.8, 1.9, 1.10, 2.8, 2.9, 3.1, 4.4, 6.2, 6.5, 6.7, 7.1, 7.2, 7.5, 8.2) lies in changed or affected text, and none of them cites GeometricCurrents. The README flags no locator as unverified.
- Record: 9 layers at the merge base; none removed, retitled or added; no heading and no Lean declaration changed. `main`'s HeegaardFloer and GeometricCurrents READMEs are identical to the merge base's.
- GeometricCurrents at base and head: the G3 and G3a text (base 430–663, head 444–677) and the G4 and G4a text (base 664–703, head 764–803) are identical; the new G3b, G3c and G4c–G4k lie outside the named sections.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. The file is unchanged since the merge base, and its elaborated signatures show no dropped section binder.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other open pull requests that change this folder (the momentum-map rename and the marking of core roadmaps) leave the three lines as `main` has them, and both merge cleanly with this one. No id this README cites is dropped by an open pull request. Nothing outside the pull request's own roadmap folders changes.
- Pull-request text: the title, the 34-section count and the description's paragraph on HeegaardFloer ("Three range citations in HeegaardFloer…") describe this folder's change, apart from the reading of "G4" in C01.
- Downstream-use check: not part of a review of a change. No statement of the roadmap changes.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps (closest by vocabulary) and PseudoholomorphicCurveAnalysis (closest by results). None of them states integral currents, their homology comparison or the geometric Morse/singular comparison of 1.4. Integral currents and `integralCurrentHomologySingularIso` are owned by GeometricCurrents (G2–G3), and the comparison of 1.4 by this roadmap. Nothing else is shared.

Source independence: changed passages only. The 3 changed lines replace a range of GeometricCurrents sections with an enumeration and contain no source wording. 0 passages compared with the 4 readable sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`); no share or arrangement computed, because no layer is added, removed or reordered.

Research link: The roadmap builds integral Morse homology and the Fredholm, Cauchy–Riemann and holomorphic-curve foundations needed for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008). 1.4 is the integral Morse/singular comparison of Hutchings' lecture notes. This rests on the README's summary and references.

## Not verifiable

- Hutchings, Theorem 3.1, Proposition 3.2 and footnote 13 (1.4): untouched words next to the changed citation. The text is not among those held for this roadmap and was not opened.

Automatic checks set aside as false positives: the scan for roadmap names the project no longer accepts as suppliers flagged three mentions of HamiltonianSystems (README lines 56, 2559 and 4964). All three are in untouched text and name it as a consumer of this roadmap, never as a supplier. That roadmap exists as an open pull request adding it.

## Source issues

- none

## For the human reviewers

- none
