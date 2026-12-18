# Review of NeronModelsAndSemistableAbelianVarieties (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `3102341`. Accepted with no finding; the previous review had none to repair, and the head is the one it read. The two supplier sections the *Needs:* line of 6.5 now cites, AbelianSchemesAndArithmeticModuli A0.1 and A1.6, exist on `main` and state what 6.5 uses, and the pinned `TauCeti.AlgebraicGeometry.AbelianScheme` is the structure the added contract sentence describes, field for field. There are two small corrections and no format note, neither blocking: the contracts' first line gives a Tau Ceti commit at which the newly named file does not exist, and the AbelianSchemesAndArithmeticModuli contract does not mention A1.6. Nothing is left for a human to decide.

## C01 — The added carrier sentence names a Tau Ceti file that does not exist at the commit the contracts give as the pin

A reader who checks the new sentence against the stated pin finds nothing. "Exact supplier contracts" opens (line 4506) with "The library pins are Mathlib `1b1ccf4b` and Tau Ceti `2fd255d9`". The file `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` is not in the tree of Tau Ceti `2fd255d9`; the repository's `lake-manifest.json` pins Tau Ceti `f98bd9c3` and Mathlib `9a422c5b`, and at `f98bd9c3` that file declares the structure `AbelianScheme` with exactly the fields the sentence lists. The line would be right as "The library pins are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`."

## C02 — The AbelianSchemesAndArithmeticModuli contract does not mention A1.6, which 6.5 now cites

A reader who follows the new *Needs:* entry of 6.5 to the supplier contracts does not find the section it names. The contract (line 4725) says "A0.1 supplies abelian schemes over bases, A1 supplies products and rigidity"; A1.6 is neither: it is the equivalence between abelian schemes of relative dimension one and ModularCurves' elliptic curves over a base. Appending ", and A1.6 the equivalence between abelian schemes of relative dimension one and elliptic curves over a base, used in 6.5" to that clause would list what is used.

## Verified sound

| Statement | Instances tried | Values, this README / Lean | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 6.5 `EquationGoodComparison` (headline; its *Needs:* changed) | `y² + y = x³ − x` over `ℤ_p`, `p ≠ 37` and `p = 37` | `b₂ = 0, b₄ = −2, b₆ = 1, b₈ = −1`; `Δ = −8·(−8) − 27 = 37`; `p ≠ 37`: `ord Δ = 0`, good | `p = 37`: `ord Δ = 1`, `c₄ = 48 ≡ 11` a unit, nodal fibre, model not smooth, no abelian-scheme model | three sides agree at both primes |
| 6.5 at residue characteristic 2 | same curve over `ℤ_2`; scaled by `u = 2` | `Δ = 37` odd; reduction `y² + y = x³ + x`, `∂/∂y = 1 ≠ 0`, smooth | scaled: `Δ′ = 2¹²·37`, not minimal, excluded by the `IsMinimal` instance | holds; agrees with the second Check |
| A1.6 as used by 6.5 | relative dimension 0 and 1 | 6.5's model has generic fibre `E`, dimension 1 | A1.6: dimension-one abelian schemes ≃ elliptic curves over `S`; identity `S → S` (dimension 0) is excluded there | applies exactly where 6.5 needs it |
| Added sentence: `AbelianScheme` carrier of A0.1 | the fields at the pin; 𝔾_m, constant `ℤ/2` | group object of `Over S`; proper, smooth, geometrically connected fibres | pin: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; 𝔾_m not proper, `ℤ/2` has 2 components | sentence matches the pin and A0.1 |
| Lean second conjunct of 6.5 against `AbelianScheme (Spec R)` | condition by condition | `Smooth`, `IsProper`, `GeometricallyConnected`, `Nonempty (GrpObj X)`, marked generic fibre | the structure's four conditions on `toOver` | same object; the README's description of the Lean model is right |
| Contracts' pin line (C01) | the file at two commits | README: Tau Ceti `2fd255d9` | absent at `2fd255d9`; present at the manifest's `f98bd9c3` | C01 |
| AbelianSchemesAndArithmeticModuli contract (C02) | "A1" description against A1.6 | "products and rigidity" | A1.6: relative elliptic equivalence | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | AbelianSchemesAndArithmeticModuli A0.1 | yes (main; kept at the open heads of #5417, #5447, #6719) | yes: abelian schemes over a base, base change, field adapters | added by this change |
| 6.5 | AbelianSchemesAndArithmeticModuli A1.6 | yes (main; kept at the same heads) | yes: dimension-one abelian schemes are equivalent to elliptic curves over a base, with zero section and group law | added by this change |
| 6.5 | EllipticCurves Layer 4 | yes (main) | yes: reduction of minimal Weierstrass equations | entry unchanged, line rewrapped |
| 6.5 | ModularCurves Layer 1 | yes (main) | yes: Weierstrass models over a base with their group law | entry unchanged, line rewrapped |

- Downstream use: `EquationGoodComparison` (6.5), 5 clauses: DVR `R` with fraction field `K` → Mathlib `IsDiscreteValuationRing`, `IsFractionRing`; minimal elliptic `W` → Mathlib `IsElliptic`, `IsMinimal`; equation-level good reduction → Mathlib `HasGoodReduction`; smooth projective model → Mathlib `integralModel`, `projModelOver`, ModularCurves Layer 1; abelian-scheme model with marked generic fibre → AbelianSchemesAndArithmeticModuli A0.1 (Tau Ceti `AbelianScheme`), A1.6.
- Previous review: no finding to repair; its two small corrections stand at this unchanged head and are C01 and C02 above.
- Source locators checked against the text: none; the changed lines carry no locator, and 6.5's own (Bosch–Lütkebohmert–Raynaud §1.5) is unchanged (below).
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`).
- Cross-roadmap citations resolved: the 4 rows above; no cross-roadmap citation of the README is unresolved.
- Record: 6 layers at the merge base, all kept with their titles; 0 headings and 0 Lean declarations changed; the pull request's other changes lie in the nine folders it names as its own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124). Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Pull-request text: the title, the background and this folder's table row ("names the pinned `AbelianScheme` carrier; a *Needs* line cites AbelianSchemesAndArithmeticModuli A0.1 and A1.6") agree with the head; the shared-folder paragraph names #4856, #6719 and #5417, each of which merges cleanly with this head.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; AbelianSchemesAndArithmeticModuli (on `main`) owns abelian schemes over a base (A0.1) and the relative elliptic equivalence (A1.6), which this roadmap cites and does not restate; nothing else shared.

Source independence: changed passages only; the 7 changed lines are a supplier citation and a description of a library declaration, with no source prose, so 0 passages compared with 0 sources; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the reduction theory of Bosch–Lütkebohmert–Raynaud, *Néron Models* (1990), and SGA 7 I, Exposé IX (Grothendieck, 1972): Néron models, semistable reduction and the monodromy pairing; FaltingsFinitenessAndIsogenyTheorems consumes it. Rests on the README's summary, references and downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are in Bosch–Lütkebohmert–Raynaud, *Néron Models*, Ergebnisse der Mathematik 21, Springer, 1990, and SGA 7 I, Exposé IX, Lecture Notes in Mathematics 288, Springer, 1972 (DOI 10.1007/bfb0068694). Venues are as the README and the manifest give them; publisher pages were not opened.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, *Néron Models*, §1.5, pp. 20–23 (the locator of 6.5, the one seeded target in the changed text): paywalled, not among the cached texts. The change does not touch the locator; the computed rows above cover the statement.
- The other fourteen seeded targets (2.2, 3.7, 4.3, 4.4, 4.5, 4.8, 4.9, 5.1, 5.1a, 5.3d, 5.3e, 5.4, 5.5, 6.4) lie outside the changed and affected passages and were not re-read. The README flags no locator as unverified.

## Source issues

- none

## For the human reviewers

- none
