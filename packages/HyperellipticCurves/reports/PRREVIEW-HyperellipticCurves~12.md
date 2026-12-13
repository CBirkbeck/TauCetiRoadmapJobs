# Review of HyperellipticCurves (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. Accepted, with no finding, no small correction and no format note: at this head, EllipticCurves §4.5b.2, which the changed clause of 3.4 now cites, is the section that states the patching 3.4 uses. Checked: that section and the `*Needs:*` line of 3.4 against EllipticCurves at this head, the patching and the defect law of 3.4 on three models over `ℤ`, Liu's adjacent locator, the dependency check, the elaboration and the description. Nothing is left for a human to decide.

## Previous findings

- R01 of the previous review (Provenance dropped the hypotheses of the Abel–Jacobi class and of the reduced Mumford representative): repaired. Line 2238–2239 reads "for `f` moreover squarefree and `2 ≠ 0`, the class `ChabautyColeman.aj` of the point ideal". This text is already on `main` and this pull request leaves it alone.
- R02 (`ChabautyColeman.genus` is not in either linked file): repaired. Lines 2232–2233 read "(`ChabautyColeman.genus`, in [`Disks/CurvePoint.lean`]…)". This text is also on `main` and untouched here.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4, changed clause (line 915) | EllipticCurves §4.5b.2 | yes, at this head: "Patching local minimal changes of variables". This pull request adds it; on `main` Layer 4.5b has no numbered sections | yes: a principal defect ideal gives the global scale `u`, and finite approximation gives one global `(r, s, t)` | It is cited as the model of the argument. Its base is `𝓞_K`, and 3.4's approximation over a PID comes from Mathlib's CRT, listed in 3.4's *Needs:* |
| 3.4, *Needs:* (line 944, unchanged) | EllipticCurves Layers 4.5a–4.5b | yes, both layers at this head (4.5a.1–4.5a.7, 4.5b.1–4.5b.6) | yes: `IsGlobalMinimal` (4.5a.2), defect ideal and Weierstrass class (4.5a.4), patching (4.5b.2) | A layer citation covers the new sections |

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 3.4: a global minimal model exists over a PID, by patching as in EllipticCurves §4.5b.2 | `ℤ`, `y² = x³ − 5⁴x`, non-minimal only at 5 | `Δ = 2⁶·5¹²`; local `u = 5` gives `([[25,0],[0,1]], 125, 0)`; law `e⁻¹²det(M)¹² = 5⁻³⁶·5²⁴ = 5⁻¹²`; `Δ' = 64`, `v₂ = 6 < 12` | Holds |
| The same, two primes | `ℤ`, `y² = x³ − 6⁴x`, non-minimal at 2 and 3 | `Δ = 2¹⁸·3¹²`; `𝔍 = (2)(3) = (6)`, principal; `e = 216`, `M = diag(36, 1)`: ratio `6⁻¹²`, `Δ' = 64` | Holds: the principal ideal gives the global scale, as §4.5b.2 says |
| 3.4: defect law for odd `g`, `𝔍' = 𝔍·(e)⁻¹(det M)^{(g+1)/2}`, and `(Δ) = 𝔇·𝔍^{N_g}` | the two models above, `g = 1`, `N₁ = 12` | `(5)·(125)⁻¹·(25) = (1)`; `(6)·(216)⁻¹·(36) = (1)`; `(2⁶·5¹²) = (2⁶)·(5)¹²` | Agrees with the patched minimal model |
| Degenerate case: no prime to patch | `y² + y = x⁵` at 5; `O` a field | `Δ = 2⁻¹²·disc₆(4x⁵ + 1) = 2⁻¹²·2¹²·5⁵ = 5⁵`; `5 < N₂ = 10`, already minimal, so the patch is the identity. Over a field there is no height-one prime | Holds; the patching is vacuous |
| Generality of the cited section against 3.4 | `k[t]` with char `k ≠ 2`: a PID that is not a ring of integers | §4.5b.2 is stated over `𝓞_K` only; CRT `k[t] → k[t]/(tᵃ) × k[t]/((t − 1)ᵇ)` is onto for comaximal ideals | Holds: the cited section is the model of the argument, and the input is Mathlib's CRT |
| Liu, *Global Weierstrass equations*, Lemma 2.3 and Remark 2.5, p. 5 (same parenthesis, untouched) | Liu2021 lines 194, 208; running head "5" | Lemma 2.3: over a PID every Weierstrass model is defined by an integral equation. Remark 2.5: minimal Weierstrass models exist. Setting: `g ≥ 2` or elliptic | Supports the README's "genus at least two and elliptic curves" |

- Source locators checked against the text: 2 (Liu, arXiv:2109.07318v3, Lemma 2.3 and Remark 2.5, printed page 5).
- Library declarations opened at the pins: 3. Tau Ceti `WeierstrassCurve.IsGlobalMinimal` (`TauCeti/AlgebraicGeometry/EllipticCurve/GlobalMinimalModel.lean`) and `WeierstrassCurve.weierstrassDefectClass` (`TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Class.lean`); Mathlib `Ideal.quotientInfRingEquivPiQuotient` (`Mathlib/RingTheory/Ideal/Quotient/Operations.lean`).
- Cross-roadmap citations resolved: the 6 citations of EllipticCurves in the README (lines 322, 882, 915, 944, 1130, 2565–2568). Every cited layer or section exists at this head.
- Dependency check, my run: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`. It printed no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check. My run of the gate reported zero for every check except the one set aside below.
- Elaboration of `TauCetiRoadmap/HyperellipticCurves/Suggested.lean` with `lake env lean`: 16 `declaration uses sorry` warnings and nothing else. The diff does not touch the file.
- Title and description: the folder's change falls under "Citations elsewhere that name a single section's title or object now name that section". The description's count of "87 READMEs" matches the diff. No sentence is contradicted, and the folder adds or drops no section, declaration or supplier.
- Overlap: #5417, the other open pull request that changes this folder, leaves line 915 as it is on `main` and merges cleanly with this one. No id this README cites is dropped, and none is defined only by an open revision.

Overlap check: I read CurvesOverFiniteFields, CyclicCoverDescent and CanonicalModelsAndGonality (the two vocabulary lists; the list by results is empty), and EllipticCurves. The object the change touches is the patching of local minimal changes into a global minimal model. EllipticCurves §4.5b.2 owns it for Weierstrass curves over `𝓞_K`. This roadmap's 3.4 owns it for `𝒢_g` over a PID and cites §4.5b.2. Nothing is shared.

Source independence: changed passages only; 1 passage compared with 2 texts (Liu, arXiv:2109.07318v3, p. 5, and EllipticCurves §4.5b.2), none shared (the changed clause is a nine-word pointer). The largest share of locators is DDMM (arXiv:1808.02936v2), about 27 of about 229 lines that carry a locator, counted by line. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 2–5 hold the genus-two theory behind the LMFDB's genus-2 data. That is Igusa's invariants (Igusa 1960), Liu's minimal models and conductor (1993–1994) and global Weierstrass equations (arXiv 2021, v3 2022), the cluster pictures of Dokchitser–Dokchitser–Maistret–Morgan (2018), and 2-descent after Poonen–Schaefer (1997) and Stoll. This line rests on the README's summary and its References.

## Not verifiable

- The seeded sample (sections 0.2, 0.5, 1.2–1.4, 2.3, 2.4, 2.6, 3.7, 4.1, 4.10, 4.12, 4.13, 5.2, 5.6): none of these falls in the changed or affected text, which is one clause of 3.4, so this review did not re-read them.
- The description's tree-wide counts from its sectioning script (48 unsectioned layers to 0; 3188 to 3142 unresolved citations): these concern the whole tree, not this folder.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (so that edits to other roadmaps do not slip through one roadmap's review) flagged, in my own run without the list of folders this pull request owns, the 86 other READMEs it changes. Each of them is a folder of this pull request with its own review, so none is a change outside its scope; the worker's run, which excludes them, passed.

## Source issues

- none

## For the human reviewers

- none
