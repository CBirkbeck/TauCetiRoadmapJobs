# Review of GSp4NonregularModularityLifting (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of 8 changed lines since `90c0e11`: the route and the third Check of §2.9, the *Needs:* line of §2.5 and the supplier contract for AutomorphicGaloisRepresentationsPartII. The route of §2.9 now names the principal series, and the choice is the correct one: I recomputed the valuations (0,0,1,1) for `i_B(χv|ρ_G|)` and the two rejected readings, and checked the Borel and ρ against BCGP25 §1.8.8. No finding remains in this folder; the one earlier finding is deferred to AutomorphicGaloisRepresentationsPartII. Three small corrections on untouched text are carried over, none blocking, and there is no format note. One question about BCGP25's publication status is left to the human reviewers.

## Deferred findings

- D01 — stands

## C01 — Untouched text: Exact supplier contracts, the 19 "What … must provide" paragraphs (lines 1514–1640)

These contracts are on `main`, and §2.9 uses one of them: its monodromy clause cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)" (line 1628), which SR.4.5 does not state at this head, so the N-bearing clause of §2.9 is as conditional as §2.6. In a separate change each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; for the pure-monodromy uniqueness of BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2, whose §2.6 defines purity of Weil–Deligne representations, is a natural place.

## C02 — Untouched statement: §2.5 relies on the same regular-weight input as the deferred finding (lines 339–355)

§2.5 retains "the four ordered ordinary characters" from the family over a totally real F⁺. Its *Needs:* line now cites AutomorphicGaloisRepresentationsPartII AG2.6 beside AG2.P and AG2.5, which is the layer that holds the GSp₄ construction and the ordinary triangular shape, but both are stated there for cuspidal representations over ℚ (CG20 Proposition 6.8). The unit that settles D01 would serve this route too.

## C03 — Untouched text: 81 locators of the form "<source> line N" throughout the README

Examples are §2.4 ("M14 line 1677", line 324), §2.5 ("BCGP25 line 641", line 343) and §2.6 ("BCGP25 line 679", line 361). They point into a numbered extraction that a reader of the published or arXiv text does not hold; each already stands beside a theorem number and a printed page, so dropping them loses nothing. §2.9 has none.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (route of §2.9 does not name the principal series) — repaired: "πv is a constituent of the normalised principal series i_B(χv|ρ_G|) (|ρ_G|=δ_B^(1/2))" (line 419), and the third Check now carries the valuations 0,0,1,1 with the two rejected readings (line 425).
- C02 (19 inherited contracts) — not repaired: untouched text, carried as C01 above.
- C03 (§2.5 and the regular-weight input) — not repaired: the *Needs:* line now names AG2.6 (line 355), whose units are over ℚ; carried as C02 above.
- C04 ("line N" locators) — not repaired: untouched text, carried as C03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.9 route: πv a constituent of `i_B(χv\|ρ_G\|)` | dual identification of BCGP25 §1.8.8, (a,b;c) ↦ ((c−a−b)/2,(c+a−b)/2,(c−a+b)/2,(c+a+b)/2); \|p\|=p⁻¹ | v(χv)=(0,−1,−1,−2); v\|ρ_G\|=(−3/2,−1/2,1/2,3/2); v\|ν^(−3/2)\|=(3/2,3/2,3/2,3/2); sum (0,0,1,1) | equals valuations of a,b,q/b,q/a | none |
| §2.9 route: "\|ρ_G\|=δ_B^(1/2)", B of §1.8.8 | positive roots (1,−1;0),(−2,0;0),(−1,−1;0),(0,−2;0) | sum (−2,−4;0), half (−1,−2;0)=ρ_G; δ_B=\|2ρ_G\| | true | none |
| §2.9 route: Jacquet module along the opposite Borel | unnormalised Jacquet along B′ has characters wσ·δ_B′^(1/2), π ⊂ i(σ) | B′=B̄: σ=χv\|ρ_G\|, (0,0,1,1); B′=B: σ=χv\|ρ_G\|⁻¹, (3,1,0,−2); normalised: (3/2,1/2,1/2,−1/2) | only B̄ unnormalised matches Theorem 1.8.17 | none |
| §2.9 Check 3, new sentence | WD parameter of χ̃v drops the algebraic factor λv·ρ_Gν^(−3/2) | χv\|ρ_Gν^(−3/2)\|: (0,−1,−1,−2)+(0,1,2,3)=(0,0,1,1); `i_B(χv)`: (3/2,1/2,1/2,−1/2); `i_B(χv\|ρ_G\|⁻¹)`: (3,1,0,−2) | all three as stated; multisets differ from {0,0,1,1} | none |
| §2.9 Check 3, "unnormalised induction of χv from B is `i_B(χv\|ρ_G\|⁻¹)`" | i_B(σ)=Ind(σδ_B^(1/2)) | Ind(χv)=i_B(χvδ_B^(−1/2))=i_B(χv\|ρ_G\|⁻¹) | true | none |
| §2.5 *Needs:* adds AG2.6 | AutomorphicGaloisRepresentationsPartII Layer AG2.6 at this head | holds "`GSp₄` construction and normalization", "Ordinary `GSp₄` triangular shape": weight (a,b), a≥b≥3, over ℚ | layer exists, states the regular members over ℚ | C02; over F⁺ is D01 |
| Supplier contract line 1532 | headings of AG2.P and AG2.6 | "`GSp₄` construction and normalization" is a unit of AG2.6, not of AG2.P; the other two titles are units of AG2.6 | the reordered sentence is right | none |
| Deferred D01 | AutomorphicGaloisRepresentationsPartII in this pull request against `main` | README identical to `main`; ordinary shape still over ℚ | stands | none |

The rows for the untouched statements stand as in the previous review, of `90c0e11`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5 | AutomorphicGaloisRepresentationsPartII AG2.6 | yes | partly: regular-weight construction and ordinary shape over ℚ | over F⁺ deferred (D01); C02 |
| §2.5 | AutomorphicGaloisRepresentationsPartII AG2.P, AG2.5 | yes | yes: finite-coefficient periods; semisimplified local comparison | unchanged |
| §2.5 | IntegralHeckeAndGaloisDeterminants IHG.3a–IHG.3b | yes (Layers 3a, 3b) | yes: GSp₄ spin Hecke polynomial with full multiplier and geometric Frobenius convention; maximal ideals of Galois type | unchanged |
| §2.5 | IntegralHeckeAndGaloisDeterminants §1.7 (the pseudocharacter-reconstruction contract) | section yes (GL reconstruction); the GSp₄ contract only in this README (line 1580) | no | inherited from `main`; C01 |
| §2.5 | PadicFamiliesPartII E6, S7 and F8 | yes: the supplier's table of its former numbering maps them to Layers 7, 8 and 9 | partly: integral Hida modules with classical specialization (§9.3) for GSp₄ over ℚ | unchanged; over F⁺ as in C02 |
| §2.5 | OverconvergentAutomorphicForms §§8.6–8.7 | yes | yes: toroidal analytic coefficients for a general Shimura datum; Bruhat-domain coefficient families in all degrees | unchanged |
| §2.5 | ModularityAndLanglandsExtensions §§3.2, 3.9, 3.26 | yes | yes: co-tempered packets; general-type transfer with rec_GT at every finite place, F totally real; Arthur's classification for GSp₄ | unchanged |
| §2.9 (route) | ModularityAndLanglandsExtensions §3.5 | yes | yes: each constituent of χ₁×χ₂⋊σ has rec_GT^ss=σ⊗(χ₁χ₂⊕χ₁⊕χ₂⊕1), normalised induction | |
| §2.9 (route) | SmoothRepresentationsOfLocalGroups SR.2.2 (first adjointness) | yes | yes: δ_P, normalised and unnormalised Jacquet functors and induction | |
| §2.9 (route) | PadicHodgeTheory §5.3 | yes | yes: Weil–Deligne parameter of potentially semistable periods | |
| §2.9 (route) | SmoothRepresentationsOfLocalGroups SR.4.5 (pure-monodromy uniqueness contract) | section yes; the contract only in this README (line 1628) | no | inherited from `main`; C01 |
| contracts, line 1532 | AutomorphicGaloisRepresentationsPartII AG2.P; AG2.5; AG2.6 with three unit titles | yes, all three titles under AG2.6 | yes | |

- Source locators checked against the text: BCGP25 §1.8.5 (lines 418–439), §1.8.8 (p.10, lines 460–495: the Borel, the positive roots, ρ, the dual identification), the definition of ordinary p-stabilization in §1.8.12 (p.12, lines 591–599), Theorem 1.8.13 with (1.8.14) (pp.12–13), Remark 1.8.15 (p.13, lines 625–633). No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved at this head: 18 sections (AutomorphicGaloisRepresentationsPartII AG2.P, AG2.5, AG2.6; ModularityAndLanglandsExtensions §§3.2, 3.5, 3.9, 3.26; SmoothRepresentationsOfLocalGroups SR.2.2, SR.4.5; PadicHodgeTheory §5.3; IntegralHeckeAndGaloisDeterminants Layers 3a, 3b and §1.7; PadicFamiliesPartII Layers 7, 8, 9; OverconvergentAutomorphicForms §§8.6, 8.7).
- Record: 12 layers at the merge base, 12 at the head, none retitled; one heading added (§2.9), none removed; no Lean declaration changed.
- Automatic checks: the worker's all passed (19 supplier contracts inherited from `main`, noted once as C01). `lake env lean` on the unchanged `Suggested.lean`: no output, exit 0; it has no named declaration, so there is no signature to compare and no one-tactic probe to run. Dependency check: `depcheck: 36 roadmaps, 179 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Description: its table of new units lists "GSp4NonregularModularityLifting | §2.9", its text names §2.9 as replacing AbelianSurfacesModularity's all-place surface comparison, and its merge-order paragraph places this folder against the two other pull requests that change it; all match this head. The change since `90c0e11` alters nothing the description states.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AbelianSurfacesModularity, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII; nothing shared (ordinary local–global compatibility at p for weight-two GSp₄ is §2.9 here alone). No id this README cites is dropped by an open pull request, and this pull request drops none.
- Source independence: changed passages only; 2 passages (the route sentence of §2.9 and the added sentence of its third Check) compared with 1 source (BCGP25 §1.8.5–1.8.15), none shared; largest share CG20, as in the previous review; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.

## Not verifiable

- none

Automatic checks set aside as false positives: a rerun of the checks on this folder alone reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own and each has a review of its own.

## Source issues

- **Misprint** in BCGP25 at Remark 1.8.15, p. 13: the source says the twisting character carries the inverse absolute value of ρν^(−3/2) and is unit-valued; it should carry the absolute value itself (|p| = p⁻¹), which alone is unit-valued and reproduces (1.8.14); affects nothing.

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
