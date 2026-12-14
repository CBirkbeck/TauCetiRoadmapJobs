# Review of HeegaardFloer (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `5fb24ec`. The three rewritten GeometricCurrents citations (the prose and the `*Needs:*` line of 1.4, and Layer 1's Dependencies) were resolved against the supplier at the merge base and at this head, and the Hutchings locators of 1.4, the one sampled section the change touches, were read in the source. The sections named still exist and state what 1.4 uses, and the source supports 1.4 as written. No finding; one small correction, carried over from the previous review of this same head, no format notes, and nothing left for the human reviewers to decide.

## C01 — "G4 and G4a" names the whole layer G4 in the supplier's own usage, which the rewrite was meant to exclude

A reader of 1.4 cannot tell whether HeegaardFloer consumes only G4a or also G4b and the new sections G4c–G4k (flat chains, chains modulo p, cycle spaces, tangent cones).

In the GeometricCurrents README at this head the heading "G4. Weak and flat convergence, deformation and compactness" (line 764) has no text of its own: G4a begins directly under it. A bare "G4" there means the layer, and usually G4b: "after G4's closure theorem" (line 1265), "G4's compactness theorem" (line 1833). So in "GeometricCurrents G1–G3a, G4 and G4a" (README lines 506, 563 and 1445) the word "G4" either adds nothing or takes in G4a–G4k, and on the second reading the description's sentence that these citations "now name exactly the sections they named before" fails. What 1.4 uses is G1, G2, G3, G3a (the Lipschitz chains of G3's comparison) and G4a: the supplier's dependency paragraph (lines 1832–1836) says G3's proof uses the deformation and filling part of G4 before its compactness theorem. "GeometricCurrents G1–G3a and G4a" in the three places would say exactly that.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Citation set, lines 506/563/1445 | supplier headings at base and head | base "G1–G4a" = {G1, G2, G3, G3a, G4, G4a}; head enumeration = the same six; the old range read at head would add G3b, G3c | same set; reading of "G4": C01 | C01 |
| 1.4 locator: Hutchings Theorem 3.1, Proposition 3.2, pp. 13–14, footnote 13 | source text | Thm 3.1 on printed p. 13 (closed X, Morse–Smale pair, canonical iso with singular homology); Prop 3.2 and footnote 13 (smoothness not checked by the author) on p. 14 | locator and hypotheses agree; README makes smoothness its own target | none |
| 1.4 sign of `∂ overlineD(p)` | Prop 3.2, k = 1 | source exponent ind(p)+ind(q)+1; README exponent ind(p)+ind(r)+1 | equal | none |
| 1.4 `dF+Fd=DA−id`, AD = id | Lemmas 3.7, 3.8 | source: ∂F+F∂ = D∘A − id; A∘D = id from the constant flow line counted +1 | as stated | none |
| GeometricCurrents G3 integral comparison (cited by 1.4) | ℝP², d₂ = ±2, d₁ = 0 | H₂ = ker(2) = 0, H₁ = ℤ/2, H₀ = ℤ; real coefficients would give H₁ = 0 | integral coefficients needed, as 1.4 says | none |
| 1.4 quartic flow `x'=x(1−x²)` | y = x²; t = 0 | y' = 2y(1−y), y = 1/(1+(y₀⁻¹−1)e^(−2t)); at t = 0, y = y₀; linearisation 1 at 0, −2 at ±1 | formula and rates correct | none |
| 1.4 coordinate u | along the flow | x'/x = 1−x²; (−½log(1−x²))' = x·x'/(1−x²) = x²; sum = 1 | u' = 1 | none |
| 1.4 Check, truncated cube | 6 octagons, 12 squares, 8 hexagons | incidences 48+48+48 = 144; V = 144/3 = 48, E = 144/2 = 72, F = 26; χ = 2; with 6 faces 48−72+6 = −18 | as stated | none |
| 1.4 Check, octagon | truncated square | 8 vertices − 8 edges = 0; square: 4 − 4, four break edges missing | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (M.4) | GeometricCurrents G1 | yes | yes: currents, boundary, mass | head adds one pointer sentence to G3b, G4d, G4e |
| 1.4 (M.4) | GeometricCurrents G2 | yes | yes: integral carriers, pushforward, transverse pullback, rank drop | head adds one pointer sentence to G3c, G4f |
| 1.4 (M.4) | GeometricCurrents G3 | yes | yes: integral-current homology isomorphic to singular homology over ℤ | text identical to the merge base |
| 1.4 (M.4) | GeometricCurrents G3a | yes | yes: Lipschitz chains used by G3's comparison | text identical to the merge base |
| 1.4 (M.4) | GeometricCurrents G4, G4a | yes | G4a: deformation, approximation, local fillings | text identical to the merge base; C01 |
| 1.4 (M.4) | MorseTheory M2 | yes | untouched words of the changed line; not reread | on main, not changed here |
| Layer 1 Dependencies | GeometricCurrents G1–G3a, G4, G4a | yes | as the rows above | C01 |

- Previous review (same head): no finding to repair; its one small correction, on the reading of "G4", is not repaired, since the head is unchanged, and is C01 again.
- Source locators checked against the text: 4, all in Hutchings' notes (Theorem 3.1, p. 13; Proposition 3.2 and footnote 13, p. 14; Lemmas 3.7–3.8, pp. 17–18; Theorem 2.1, p. 10, for the sign 1.3 compares with). Of the fifteen sampled targets only 1.4 lies in changed or affected text; the README flags no locator as unverified.
- Record: 9 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration changed; `Suggested.lean` is byte-identical to the merge base.
- Cross-roadmap citations resolved: 6 GeometricCurrents sections, compared at base and head (G3/G3a and G4/G4a text identical; G1 and G2 gain one pointer sentence each). The other GeometricCurrents citations of this README (G3 in the overview and 1.6, G2–G3 in 1.7) name unchanged text.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. No one-tactic probe: the file is unchanged.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the pull request's own roadmap folders changes.
- The two other open pull requests that change this folder merge cleanly with this one; no id this README cites is dropped by an open pull request.
- Pull-request text: the sentence "Three range citations in HeegaardFloer…" matches the three changed lines, apart from C01. Downstream-use check: not part of a review of a change; no statement changes.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis; nothing shared. None states integral currents or the Morse/singular comparison: integral currents and their homology comparison are GeometricCurrents' (G2–G3), the comparison of 1.4 is this roadmap's.

Source independence: changed passages only: 3 changed lines compared with 1 source (Hutchings' notes, for the surrounding text of 1.4), none shared; the lines replace a range of supplier sections by a list and carry no source wording. No share or arrangement computed: no layer is added, removed or reordered.

Research link: the roadmap builds integral Morse homology and the Fredholm and holomorphic-curve foundations for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008); 1.4 is the Morse/singular comparison of Hutchings' lecture notes. Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for roadmap names that may not be cited as suppliers flagged three mentions of HamiltonianSystems (README lines 56, 2559, 4964); all three are untouched text naming it as a consumer of this roadmap, never as a supplier.

## Source issues

- **Gap** in Hutchings, *Lecture notes on Morse homology*, at Proposition 3.2, footnote 13, printed p. 14: the source says the evaluation map on the compactified descending manifold is smooth, and its footnote records that this was not checked; it should be proved, for instance under local-model hypotheses on the metric near critical points; affects the proof.

## For the human reviewers

- none
