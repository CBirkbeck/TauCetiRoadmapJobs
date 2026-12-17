# Review of NeronModelsAndSemistableAbelianVarieties (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `3102341`. Accepted with no finding. The two cited supplier sections, AbelianSchemesAndArithmeticModuli A0.1 and A1.6, exist on `main` and state what 6.5 uses: A1.6 is the input that makes the smooth Weierstrass scheme an abelian scheme. The pinned `TauCeti.AlgebraicGeometry.AbelianScheme` is exactly the structure the added sentence describes. There are two small corrections and no format notes. The new carrier sentence names a Tau Ceti file that is not present at the commit the contracts' first line gives as the pin, and the AbelianSchemesAndArithmeticModuli contract does not mention A1.6. Nothing is left for a human to decide.

## C01 — The added carrier sentence names a Tau Ceti file that is not present at the commit the contracts give as the pin

A reader who checks the new sentence against the stated pin finds nothing there. The section "Exact supplier contracts" opens (line 4506) with "The library pins are Mathlib `1b1ccf4b` and Tau Ceti `2fd255d9`". At Tau Ceti `2fd255d9` the file `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` does not exist: it enters Tau Ceti's history on 2026-11-21, while `2fd255d9` dates from 2026-11-04. The repository's `lake-manifest.json` pins Tau Ceti `f98bd9c3` and Mathlib `9a422c5b`. At `f98bd9c3` the structure `AbelianScheme` is declared in that file with exactly the fields the sentence describes. The line was already out of date for two files the contract names, `AbelianVariety/Isogeny/Basic.lean` and `IntegralLattice/RankOne.lean`, neither of which is present at `2fd255d9`. The line would be right as "The library pins are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`."

## C02 — The AbelianSchemesAndArithmeticModuli contract does not mention A1.6, which 6.5 now cites

A reader who goes from the *Needs:* line of 6.5 to the supplier contracts does not find the section it now names. The contract (line 4725) says "A0.1 supplies abelian schemes over bases, A1 supplies products and rigidity". A1.6 is neither of those: it is the equivalence between abelian schemes of relative dimension one and ModularCurves' elliptic curves over a base. Appending ", and A1.6 the equivalence between abelian schemes of relative dimension one and elliptic curves over a base, for 6.5" to that sentence would list what is used. The Layer 6 Dependencies already cover it through `A0.1–A0.3, A1`.

## Verified sound

| Statement | Instances tried | Values, this README / Lean | Values, supplier or source | Result |
|---|---|---|---|---|
| 6.5 `EquationGoodComparison` (headline; its *Needs:* changed) | `E: y² + y = x³ − x` over `ℤ_p`, `p ≠ 37` and `p = 37` | `b2 = 0, b4 = −2, b6 = 1, b8 = −1`, `Δ = 64 − 27 = 37`; `p ≠ 37`: `ord Δ = 0`, Mathlib valuation `= 1` | `p = 37`: `ord Δ = 1`, `c4 = 48` a unit, nodal fibre, not smooth, no abelian-scheme model | all three sides agree on both primes |
| 6.5 at residue characteristic 2 | the same curve over `ℤ_2`; rescaled by `u = 2` | `Δ = 37` odd, `ord₂ Δ = 0`; reduction `y² + y = x³ + x` over `𝔽₂`, `∂/∂y = 1`, smooth | rescaled: `Δ' = 2¹²·37`, `IsMinimal` fails, so the statement does not apply (instance argument) | holds; matches the second Check |
| AbelianSchemesAndArithmeticModuli A1.6, used by 6.5 | relative dimension 0 and 1; `ℤ_37` | 6.5's model has generic fibre `E`, relative dimension 1 | identity `S → S` is an abelian scheme, not an elliptic curve; nodal Weierstrass scheme over `ℤ_37` not smooth, so A1.6 gives nothing | A1.6 applies exactly where 6.5 needs it |
| Added sentence: the `AbelianScheme` carrier (A0.1) | the structure's fields; 𝔾_m, `(ℤ/2)_K` | group object of `Over S`; proper, smooth, geometrically connected | pin: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; 𝔾_m fails properness, `(ℤ/2)_K` connectedness | sentence matches the pin |
| Lean second conjunct of 6.5 against `AbelianScheme (Spec R)` | condition by condition | `∃ X`, `Smooth`, `IsProper`, `GeometricallyConnected`, `Nonempty (GrpObj X)`, marking | `AbelianScheme`: the same four conditions as fields; Mathlib's `GeometricallyConnected` requires every geometric fibre connected (so nonempty) | equivalent; the added sentence describes the Lean model correctly |
| Contract pin line (C01) | the file at two commits | README pin: Tau Ceti `2fd255d9` | file absent at `2fd255d9`; present at manifest pin `f98bd9c3`, structure at line 72 | small correction C01 |
| AbelianSchemesAndArithmeticModuli contract (C02) | A1 description against A1.6 | "A1 supplies products and rigidity" | A1.6: relative elliptic equivalence | small correction C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | AbelianSchemesAndArithmeticModuli A0.1 | yes (main; kept at the heads of #5447, #6719 and #6797) | yes: abelian schemes over a base, with the field adapters | added by this change |
| 6.5 | AbelianSchemesAndArithmeticModuli A1.6 | yes (main; kept at the heads of #5447, #6719 and #6797) | yes: relative-dimension-one abelian schemes are equivalent to elliptic curves over a base, preserving the zero section and group law | added by this change |
| 6.5 | EllipticCurves Layer 4 | yes (main) | yes: the reduction theory on a minimal Weierstrass equation | entry unchanged; line rewrapped |
| 6.5 | ModularCurves Layer 1 | yes (main, §§1.1–1.5) | yes: projective Weierstrass models over a base and their group law | entry unchanged; line rewrapped |

- Downstream use: `EquationGoodComparison` (6.5), 5 clauses: DVR `R` with fraction field `K` → Mathlib `IsDiscreteValuationRing`, `IsFractionRing`; minimal elliptic `W` → Mathlib `IsElliptic`, `IsMinimal`; equation-level good reduction → Mathlib `HasGoodReduction`, `hasGoodReduction_iff_isElliptic_reduction`; smooth projective model → Mathlib `integralModel`, `projModelOver`, ModularCurves 1.1; abelian-scheme model with marked generic fibre → AbelianSchemesAndArithmeticModuli A0.1 (Tau Ceti `AbelianScheme`), A1.6, Mathlib `Over.pullback`.
- Source locators checked against the text: none. The changed lines carry no locator. 6.5's locator (Bosch–Lütkebohmert–Raynaud §1.5) is unchanged and not verifiable (below).
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`); Mathlib `HasGoodReduction`, `IsMinimal`, `hasGoodReduction_iff_isElliptic_reduction` (`Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean`); `GeometricallyConnected` (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`).
- Cross-roadmap citations resolved: the 4 rows above. A0.1 and A1.6 were checked on `main` and at the heads of the open revisions #5447 and #6797 of AbelianSchemesAndArithmeticModuli; both revisions keep both ids.
- Record: 6 layers at the merge base, all kept with their titles; 0 headings removed or added; 0 Lean declarations changed; no change outside the folders the pull request names.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only, at lines 68, 83, 112 and 124; no error.
- Dependency check: `depcheck: 40 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. AbelianSchemesAndArithmeticModuli is on `main`.
- Pull-request text: the title, the background paragraph and this folder's row of the table ("names the pinned `AbelianScheme` carrier; a *Needs* line cites AbelianSchemesAndArithmeticModuli A0.1 and A1.6") agree with the head. #6719's head carries the same two hunks, and the two merge cleanly.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations. AbelianSchemesAndArithmeticModuli (on `main`) owns abelian schemes over a base (A0.1) and the relative elliptic equivalence (A1.6), and this roadmap cites them without restating either. Nothing else shared. No open pull request drops an id this README cites. #4856, #5417 and #6719 also change this folder, and each merges cleanly with this one.

Source independence: changed passages only. The 7 changed lines are a supplier citation and a description of a library declaration, with no source prose, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the reduction theory of Bosch–Lütkebohmert–Raynaud, *Néron Models* (1990), and of SGA 7 I, Exposé IX (Grothendieck, 1972): Néron models, semistable reduction and Grothendieck's monodromy pairing. FaltingsFinitenessAndIsogenyTheorems consumes it. This rests on the README's summary, references and downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are in Bosch–Lütkebohmert–Raynaud, *Néron Models*, Ergebnisse der Mathematik 21, Springer, 1990, and SGA 7 I, Exposé IX, Lecture Notes in Mathematics 288, Springer, 1972 (DOI 10.1007/bfb0068694). Venues are as the README and the manifest give them; publisher pages were not opened.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, *Néron Models*, §1.5, pp. 20–23 (the locator of 6.5, the one seeded target in the changed text): paywalled, and no legal open copy was found. The change does not touch this locator. The computed rows above cover the statement.
- The other fourteen seeded targets (1.7, 1.11, 2.1, 2.6, 2.7, 3.2, 3.5, 4.2, 4.9, 4.15, 5.5, 5.7, 6.4b, 6.11) lie outside the changed and affected passages. The README flags no locator as unverified.

## Source issues

- none

## For the human reviewers

- none
