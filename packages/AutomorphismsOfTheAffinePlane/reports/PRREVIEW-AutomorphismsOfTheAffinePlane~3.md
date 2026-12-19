# Review of AutomorphismsOfTheAffinePlane (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7bd4391`. I checked all four changed passages against the mathematics and against the suppliers as this pull request leaves them: the rewording in §2.1, the descent declaration added to the *Needs* of §4.2, the definition of length in the first route of §4.3, and the citation dropped from §4.4. All four are correct, and the new definition of length makes the induction of §4.3 valid as written. The verdict is accepted, with one small correction, no format notes and one question for the author. A human still has to decide on the sources that could not be read legally (Freudenburg, Kambayashi, Makar-Limanov's notes).

## C01 — §4.4 removes the README's only citation for the classification of forms by `H¹`, and §4.1 states that classification without a locator

The change shortens the route of §4.4 (lines 505–507) to "by the general theory of forms", with no citation. On `main` that phrase cited Serre, *Cohomologie galoisienne*, Chapter III, §1. That was the only place where the README named a source for the correspondence between forms and `H¹`. The Classification bullet of §4.1 (lines 385–393) states that correspondence and gives no locator, and References (lines 631–671) has no entry for the book. A reader or implementer of §4.1 therefore has no reference for the bijection or for its inverse by twisted descent.

The smallest repair would be one of two: keep the citation and add *Cohomologie galoisienne* to References, or give the Classification bullet of §4.1 a locator of its own. I could not open the book, so I do not vouch for the locator myself.

## Questions for the author

- In §2.1 (lines 179–184), the derivation whose values at `x` and `y` are counted could be `Jac(f, ·)` itself or its homogenisation. In Makar-Limanov's notes, §3, which one is it? The new wording names `Jac(f, ·)` just before, so a reader will take it to be that one. The notes could not be read legally: the Wayne State address could not be confirmed as the author’s own page.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.3 length (new definition) vs §2.3 `r` | `σ = (y, x)`, `j = (x, y + x²)`, `jσjσ` over `K` | amalgam length 1, 1, 4; §2.3 length `r` = 0, 1, 2 | the two lengths differ, as the new text says | none |
| §4.3, step `L ≤ 1` | `c(σ) = (y, x) ∈ U₁∖C`, `σ•c(τ) = j ∈ U₂∖C` | product `(y, x + y²)`: degree 2, `x ↦ y` not `a x + b`; length 2, in neither factor | true | none |
| §4.3, reduction step | `ℂ/ℝ`, `u = (x, y + i x²)·σ`, `c(s) = u⁻¹·s•u` | `c(s) = σ·(x, y − 2i x²)·σ`, length 3, ends in `Aff₂∖B`; `φ = σ` gives `c'(s) = (x, y − 2i x²)`, length 1 | pair decreases; `c(s)·s•c(s) = 1` checked | none |
| §4.2, `V = K ⊗ V^G` with the newly cited declaration | `ℂ/ℝ`, `V = ℂ[x]` with conjugated coefficients; Lean probe, finite Galois `K/k` | `V^G = ℝ[x]`, `ℂ ⊗ ℝ[x] ≅ ℂ[x]`; probe elaborates, smoothness from the discrete Krull topology | applies | none |
| §4.2, trace formula | additive cocycle `c`, `v = ∑ τ(θ) c(τ)`, `Tr θ = 1` | `σ•v = ∑ στ(θ)(c(στ) − c(σ)) = v − c(σ)` | `c(σ) = v − σ•v` true | none |
| §4.4, plane and line | DGL Theorem 2.8; Theorem 2.9 with `R = k`; Das; `ℝ[x, y]/(x² + y² − 1)` | 2.8: separably algebraic `L`, `A ⊗ L = L[2]` gives `k[2]`; 2.9: rank-one projective over `L` is `L`, so `k[1]` | matches; inseparable and circle forms excluded | none |
| §2.1, reworded comparison sentence | `f = x + y²`, `D = Jac(f, ·)` | `D(x) = −2y`, `D(y) = 1`, degrees 1 and 0; `D³(x) = 0`, `D(f) = 0` | the object is well defined; the account of the source is not verifiable | question |
| §4.1 Classification (C01) | `A₀ = k × k`, `K/k` quadratic | `H¹ = Hom(ℤ/2, ℤ/2)`, 2 classes ↔ forms `k × k` and `K` | true; no locator after the change | C01 |
| Headline: Jung, van der Kulk | `α = (y + x², x + (y + x²)²)` | in Mathlib's order `α = j·σ·j`: `x ↦ y + x²`, `y ↦ x + (y + x²)²` | in the closure | none |
| Headline: amalgam, divisibility | reduced word `1·j·σ·j·1` | `deg = 2·2 = 4 = max(2, 4)`; `2 ∣ 4` | true | none |
| Headline: bounded degree, linearisation | `(−x + 1, −y)`, `τ = (x + 1/2, y)`; `(x, y + x²)` in characteristic `p` | `τ⁻¹(−x, −y)τ = (−x + 1, −y)`; `|H| = p = 0` in `k`, so the hypothesis fails | true | none |
| Headline: `H¹` trivial | `ℂ/ℝ`, `c(σ) = (−x, y)`, `u = (i x, y)` | `σ•u = (−i x, y)`, `u⁻¹·σ•u = (−x, y)`, the Lean form `c σ = u⁻¹ * galoisConj σ u` | true | none |
| Headline: Kambayashi, Lean | `L = k`; purely inseparable `L` | `e` itself; excluded by `Algebra.IsSeparable` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §1.4 | yes (this head) | yes: transport along an isomorphism | unchanged by this pull request |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §1.5 | yes (this head) | yes: `ExponentialMap.shift j` with invariants `R[xᵢ : i ≠ j]` | only its additive-polynomial citation changes |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §4.2 | yes (this head) | yes: graded homogenisation with finitely many homogeneous generators; `top(A^φ) ⊆ A^φ̄` | only the filtered form is rewritten; graded form unchanged |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §5.3 | yes (this head) | yes: invariants `k[f]`, `f` a coordinate, over any field | unchanged |
| 4.2 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (main) | yes: `c(gh) = c(g)·g•c(h)`; gauge `u·c(g)·(g•u)⁻¹`, discrete topologies | the README's convention is the gauge with `u⁻¹` |
| 4.3 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (main) | yes | as above |
| 4.3 | FreeGroupsAndLimitGroups §4.7 | yes (main) | yes: Bass–Serre tree, action without inversions, conjugate stabilisers | unchanged |
| 4.4 | LocallyNilpotentDerivationsAndExponentialMaps §5.5 | yes (this head) | yes: cancellation for the plane over every field | used in a Check only |

- Source locators checked against the text: 2 (Dutta–Gupta–Lahiri, Theorem 2.8 at dgl2020 lines 72–73 and Theorem 2.9 at lines 78–81, arXiv v2). Venues from the Crossref DOI records: Kambayashi, J. Algebra 35 (1975), 449–456; Dutta–Gupta–Lahiri, Nagoya Math. J. 239, 346–354.
- Library declarations opened at the pins: Tau Ceti `TauCeti.GaloisDescent.liftBaseChange_invariants_bijective` (`RepresentationTheory/GaloisDescent/Discrete.lean`, needs `[ρ.IsSmooth]`) and `TauCeti.GaloisDescent.span_invariants_eq_top` (`Span.lean`); the instance making a representation of a discrete group smooth (`RepresentationTheory/Smooth/Basic.lean`); Mathlib `krullTopology_discreteTopology_of_finiteDimensional` (`FieldTheory/KrullTopology.lean`). A probe applying the first to a finite Galois `K/k` elaborates with no warning.
- Cross-roadmap citations resolved: 8 (table above). The pull request's changes to LocallyNilpotentDerivationsAndExponentialMaps leave the statements consumed here unchanged; FreeGroupsAndLimitGroups and AnabelianGeometryAndNonabelianChabauty are unchanged against `main`.
- Record: the README at the merge base and at this head have the same headings, the same layers 1–4 and the same items; no statement was removed or renumbered, and `Suggested.lean` and `metadata.toml` (`core = true`) are untouched.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 9 warnings, all `declaration uses sorry`. The elaborated signatures were compared with the README: no binder is lost. The file states every headline theorem, and none closes in one tactic: they are the Jung–van der Kulk, amalgam, bounded-subgroup, `H¹` and Kambayashi theorems, decided by reading.
- Ownership: a search over `main` and the open heads for van der Kulk, Kambayashi and de Jonquières finds them stated only here; LocallyNilpotentDerivationsAndExponentialMaps and AdditivePolynomialsAndWoundUnipotentGroups mention them only to place them here.
- Downstream use: `h1_aut_trivial`, 4 clauses: finite Galois `K/k` → Mathlib `FiniteDimensional`, `IsGalois`; action → `galoisConj` (`Suggested.lean`); cocycle and coboundary → AnabelianGeometryAndNonabelianChabauty §0.1; vanishing → §4.3 through §§2.3, 3.1, 4.2.

Overlap check: I read the scope of LocallyNilpotentDerivationsAndExponentialMaps, the only roadmap in the three closest-roadmap lists. Exponential maps on `k[x, y]` (§5.3) and cancellation (§5.5) belong to it and are cited here. Its scope gives the automorphism group, tameness, the amalgam and forms of the plane to this roadmap. Nothing has two owners.

Source independence: changed passages only. I compared 4 passages (the §2.1 comparison sentence, the §4.3 definition of length, the §4.4 route sentence and the §4.4 statement) with 1 readable source, dgl2020 Theorems 2.8–2.9, and found nothing shared beyond the statement that the mathematics forces. The largest share of the locators is Freudenburg 2017's, about 8 of 28, and that text is not readable. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layers 2–4 are the structure theorem of Jung (1942) and van der Kulk (1953) and Kambayashi's theorem (1975). Dutta, Gupta and Lahiri (2020) state Kambayashi's theorem as their Theorem 2.8 and extend it to `𝔸²`-forms over one-dimensional Noetherian domains. This rests on the README and on dgl2020 (abstract and Theorem 2.8).

Scope: mainstream mathematics — the change adds no section, target or source. Kambayashi, J. Algebra 35 (1975), and Dutta–Gupta–Lahiri, Nagoya Math. J. 239 (2020), were verified from their DOI records; Freudenburg, Springer EMS 136 (2017), by citation. The pull request's author wrote none of the cited sources.

## Not verifiable

- Kambayashi 1975 (§2 Theorem 1; §4 Lemma 2, Theorem 3), the sources of §§4.2–4.4: paywalled, and recorded as cited by locator without the text.
- Makar-Limanov's lecture notes, §3 and Lemma 9, the source of the reworded sentence of §2.1: the Wayne State address could not be confirmed as the author’s own page, so no legal copy was found.
- Freudenburg 2017 (Theorems 4.5 and 5.2), cited in §§2.1 and 4.4: a Springer book with no open copy.
- Serre, *Corps locaux*, Chapter X (§4.2, "as cited by Kambayashi") and *Cohomologie galoisienne*, Chapter III, §1 (removed from §4.4): books with no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Freudenburg 2017, the source with the largest share of the locators, and Kambayashi 1975 and Makar-Limanov's notes, whose proofs the changed sentences of §§2.1, 4.3 and 4.4 describe, could not be read. Their wording was not compared.
