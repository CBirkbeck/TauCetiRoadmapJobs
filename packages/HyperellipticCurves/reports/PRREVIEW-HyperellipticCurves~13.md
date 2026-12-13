# Review of HyperellipticCurves (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. Accepted, with no finding, no small correction and no format note: the one changed clause, in 3.4, now cites EllipticCurves §4.5b.2, and at this head that section exists and states the patching that 3.4 takes as its model. Checked: that section and the `*Needs:*` line of 3.4 against EllipticCurves at this head, the patching and the defect law of 3.4 on four models, Liu's locator in the same parenthesis, the dependency check, the elaboration and the description. Nothing is left for a human to decide.

## Previous findings

- The previous review (at `233ef48`) had no finding, small correction or format note. The folder is unchanged since the head it read; the commits since then change four other READMEs of this pull request, among them EllipticCurves, where §4.5b.2 keeps its heading and statement (only its `*Needs:*` line changed).

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4, changed clause (line 915) | EllipticCurves §4.5b.2 | yes, at this head (line 1651): "Patching local minimal changes of variables". This pull request adds the section id; on `main` Layer 4.5b has no numbered sections | yes: a principal defect ideal gives the global scale `u`, and finite approximation gives one global `(r, s, t)` | Cited as the model of the argument, not as an input. Its base is `𝓞_K`; 3.4's approximation over a PID is Mathlib's Chinese remainder theorem, listed in 3.4's *Needs:* |
| 3.4, *Needs:* (line 944, unchanged) | EllipticCurves Layers 4.5a–4.5b | yes, both at this head (§§4.5a.1–4.5a.7, 4.5b.1–4.5b.6) | yes: global minimality (§4.5a.2), defect ideal and Weierstrass class (§4.5a.4), patching (§4.5b.2) | A layer citation reaches the new sections |

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 3.4: a global minimal model exists over a PID, by patching as in EllipticCurves §4.5b.2 | `ℤ`, `y² = x³ − 5⁴x`, non-minimal only at 5 | `Δ = −64·(−625)³ = 2⁶·5¹²`; `M = diag(25, 1)`, `e = 125`: `e⁻¹²·det(M)¹² = 5⁻³⁶⁺²⁴ = 5⁻¹²`; `Δ' = 64`, `v₂ = 6 < 12` | Holds |
| The same over a PID that is no ring of integers | `k[t]`, char `k ≠ 2`, `y² = x³ − t⁴x` | `Δ = 64t¹²`; `M = diag(t², 1)`, `e = t³`: ratio `t⁻¹²`, `Δ' = 64`, a unit. §4.5b.2 is stated over `𝓞_K` only | Holds; the cited section serves as a model, the input is the Chinese remainder theorem |
| 3.4: defect law, odd `g`: `𝔍' = 𝔍·(e)⁻¹(det M)^{(g+1)/2}`, with `(Δ) = 𝔇·𝔍^{N_g}` | first model, `g = 1`, `N₁ = gcd(12, 12) = 12` | `𝔍 = (5)`: `(5)·(125)⁻¹·(25) = (1)`; `(2⁶·5¹²) = (2⁶)·(5)¹²` | Agrees with the patched model |
| 3.4: defect law, even `g`: `𝔍' = 𝔍·(e)⁻²(det M)^{g+1}` | `g = 2`, `y² = 9(x⁵ + 1)` at 3, `N₂ = gcd(20, 30) = 10` | sextic discriminant scales by `(3²)¹⁰ = 3²⁰`, so `𝔍 = (3)²`; `(M, e) = (1, 3)`: ratio `e⁻²⁰ = 3⁻²⁰`, `𝔍' = (9)·(3)⁻² = (1)` | Agrees: `3²⁰ = (3²)^{10}` |
| Degenerate case: no prime to patch | `O` a field; `y² = x⁵ + 1` at 3 | a field has no height-one prime, empty product; `disc(x⁵ + 1) = 5⁵`, `v₃ = 0 < 10`, the local change is the identity | Holds; the patching is vacuous |
| Liu, *Global Weierstrass equations*, Lemma 2.3 and Remark 2.5, p. 5 (same parenthesis, untouched) | Liu v3 lines 194 and 208; running head "5" at line 180 | Lemma 2.3: over a PID every Weierstrass model has an integral equation. Remark 2.5: minimal Weierstrass models exist, by gluing | Supports the README's sentence |

- Source locators checked against the text: 2 (Liu, arXiv:2109.07318v3, Lemma 2.3 and Remark 2.5, printed page 5).
- Library declarations opened at the pins: 3. Tau Ceti `WeierstrassCurve.IsGlobalMinimal` (`TauCeti/AlgebraicGeometry/EllipticCurve/GlobalMinimalModel.lean`) and `weierstrassDefectClass` (`TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Class.lean`); Mathlib `Ideal.quotientInfRingEquivPiQuotient` (`Mathlib/RingTheory/Ideal/Quotient/Operations.lean`).
- Cross-roadmap citations resolved: the 6 citations of EllipticCurves in the README (lines 322, 882, 915, 944, 1130, 2565). Every cited layer or section exists at this head.
- Dependency check, my run: `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`. It printed no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; I did not run the whole gate again.
- Elaboration of `TauCetiRoadmap/HyperellipticCurves/Suggested.lean` with `lake env lean`: 16 `declaration uses sorry` warnings and nothing else. The diff does not touch the file.
- Record and description: no layer, heading or Lean declaration is removed, added or renamed. The folder's change falls under the description's sentence that citations naming a single section's object now name that section; "87 READMEs" matches the diff against `main` (87 files, all READMEs). No sentence is contradicted.
- Overlap: #5417, the other open pull request that changes this folder, is reported to merge cleanly with this one; its head was not among the files available to this review, so I did not read it. No id this README cites is dropped, and none is defined only by an open revision.

Overlap check: read CurvesOverFiniteFields, CyclicCoverDescent and CanonicalModelsAndGonality (the two vocabulary lists; the list by results is empty), and EllipticCurves. None of the first three mentions minimal models or patching. EllipticCurves §4.5b.2 owns the patching for Weierstrass curves over `𝓞_K`; 3.4 here owns it for `𝒢_g` over a PID and cites §4.5b.2. Nothing shared.

Source independence: changed passages only; 1 passage compared with 2 texts (Liu, arXiv:2109.07318v3, p. 5, and EllipticCurves §4.5b.2), none shared (the changed clause is a pointer of a few words). Largest share of locators as the previous review counted it, not recounted: DDMM (arXiv:1808.02936v2), about 27 of about 229 lines carrying a locator. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layers 2–5 hold the genus-two theory behind the LMFDB's genus-2 data: Igusa's invariants (Igusa 1960), Liu's minimal models and conductor (1993–1994) and global Weierstrass equations (arXiv 2021, v3 2022), the cluster pictures of Dokchitser–Dokchitser–Maistret–Morgan (2018), and 2-descent after Poonen–Schaefer (1997). Rests on the README's summary and References.

## Not verifiable

- The seeded sample (0.2, 0.5, 1.1, 1.2, 1.5, 2.3, 2.5, 3.2, 4.3, 4.5, 4.6, 4.8, 5.3, 5.5, 5.6): none falls in the changed or affected text, which is one clause of 3.4, so this review of the change did not read them against their sources.
- The description's tree-wide counts from its sectioning script (unsectioned layers, unresolved citations, cycles): they concern the whole tree, not this folder.
- The head of #5417: not available to this review; its clean merge with this pull request is taken from the computed overlap.

## Source issues

- none

## For the human reviewers

- none
