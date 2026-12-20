# Review of AutomorphismsOfTheAffinePlane (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7bd4391`. The head is the one the previous review read, so the four changed passages were checked again from scratch: the rewording in §2.1, the descent declaration added to the *Needs* of §4.2, the definition of length in the first route of §4.3 (the induction was recomputed step by step and is valid with it), and the citation dropped from §4.4. No finding; the verdict is accepted, with one small correction, no format notes and one question for the author. A human still decides on the sources that could not be read legally (Freudenburg, Kambayashi, Makar-Limanov's notes).

The previous review had no finding to repair; its one small correction (C01) stands at this unchanged head and is repeated below.

## C01 — §4.4 removes the README's only citation for the classification of forms by `H¹`, and §4.1 states that classification without a locator

The change shortens the route of §4.4 (line 506) to "by the general theory of forms", with no citation. On `main` that phrase cited Serre, *Cohomologie galoisienne*, Chapter III, §1, the only place where the README named a source for the correspondence between forms and `H¹`. The Classification bullet of §4.1 (lines 385–393) states that correspondence with no locator, and References has no entry for the book, so a reader of §4.1 has no reference for the bijection or for its inverse by twisted descent.

The smallest repair would be one of two: keep the citation in §4.4 and add *Cohomologie galoisienne* to References, or give the Classification bullet of §4.1 a locator of its own. I could not open the book, so I do not vouch for the locator.

## Questions for the author

- In §2.1 (lines 181–182), "the values of the derivation at `x` and `y`": is the derivation whose values Makar-Limanov's notes, §3, count `Jac(f, ·)` itself or its homogenisation? The sentence names `Jac(f, ·)` just before, so a reader takes it to be that one. The notes could not be read legally (the address could not be confirmed as the author's own page), so this was not checked.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.3 length (new definition) vs §2.3 `r` | `σ = (y, x)`, `j = (x, y + x²)`, word `jσjσ` | amalgam length 1, 1, 4; §2.3 `r` (letters `jᵢ` only, line 271) = 0, 1, 2 | the lengths differ, as the new sentence says | none |
| §4.3, step `L ≤ 1` | `c(σ) ∈ U₁∖C`, `c(τ) ∈ U₂∖C`, `Γ` stabilising both factors | `σ•c(τ) ∈ U₂∖C`; `c(στ)` reduced of length 2 > 1 | true | none |
| §4.3, end letters and reduction | `c(s) = a₁⋯a_L`, `L ≥ 2`; a value `b₁⋯b_m`; a value in `C` | ends in different factors: `c(s²)` reduced, length `2L > L`; so `L`, `m` odd, ends in `U₁`; after `φ = a₁`: lengths `≤ m`, `≤ 1`, and `c'(s) = a₂⋯(a_L·s•φ)` of length `≤ L − 1` | pair decreases lexicographically | none |
| §4.3, worked instance | `ℂ/ℝ`, `c(s) = σ·(x, y − 2i x²)·σ` | length 3, ends in `Aff₂∖B`; `φ = σ` gives `(x, y − 2i x²)`, length 1 | agrees with the route | none |
| §4.2, `V = K ⊗ V^G` with the added declaration | finite Galois `K/k`, `V = ℂ[x]` over `ℂ/ℝ` | declaration needs `[IsGalois]`, `[ρ.IsSmooth]`, semilinearity; finite `G` is discrete so smooth; `V^G = ℝ[x]`, `ℂ ⊗ ℝ[x] ≅ ℂ[x]` | applies | none |
| §4.2, trace formula | cocycle `c`, `v = ∑ τ(θ) c(τ)`, `Tr θ = 1` | `σ•v = ∑ στ(θ)(c(στ) − c(σ)) = v − c(σ)` | `c(σ) = v − σ•v` | none |
| §4.4, plane and line | dgl2020 Theorem 2.8; Theorem 2.9 with `R = k` | 2.8: `L` separably algebraic, `A ⊗ L = L[2]` ⇒ `A = k[2]`; 2.9: rank-one projective over `k` is `k`, so `k[1]` | matches the README | none |
| §2.1, reworded sentence | `f = x + y²`, `D = Jac(f, ·)` | `D(x) = −2y`, `D(y) = 1`; `D(f) = 0` | object well defined; account of the source not verifiable | question |
| §4.1 Classification (C01) | `A₀ = k × k`, `K/k` quadratic | `H¹ = Hom(ℤ/2, ℤ/2)`, 2 classes ↔ `k × k`, `K` | true; no locator after the change | C01 |
| Headline: `h1_aut_trivial` | `ℂ/ℝ`, `c(σ) = (−x, y)`, `u = (i x, y)` | `σ•u = (−i x, y)`; `u⁻¹·σ•u = (−x, y)` | true | none |
| Headline: amalgam, degree | word `1·j·σ·j·1`, `j = (x, y + x²)` | `deg = 2·2 = 4 ≥ 2²`; degrees 2 and 4, `2 ∣ 4` | true | none |
| Headline: Kambayashi, Lean | `L = k`; `L` purely inseparable | the given equivalence itself; excluded by `Algebra.IsSeparable` (Das's example) | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §1.4 | yes (this head) | yes | constructions, transport |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §1.5 | yes (this head) | yes | exponential maps of a polynomial ring |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §4.2 | yes (this head) | yes | graded homogenisation; only the filtered form is changed by this pull request |
| 2.1 | LocallyNilpotentDerivationsAndExponentialMaps §5.3 | yes (this head) | yes | invariants `k[h]`, `h` a coordinate |
| 4.2 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (main, unchanged here) | yes | cocycles and `H¹`, discrete topologies |
| 4.3 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (main) | yes | as above |
| 4.3 | FreeGroupsAndLimitGroups §4.7 | yes (main, unchanged here) | yes | Bass–Serre tree |
| 4.4 | LocallyNilpotentDerivationsAndExponentialMaps §5.5 | yes (this head) | yes | cancellation, used in a Check |

- Source locators checked against the text: 2 (dgl2020 Theorem 2.8 at dgl2020 lines 72–73, Theorem 2.9 at lines 78–81).
- Library declarations opened at the pin: `TauCeti.GaloisDescent.liftBaseChange_invariants_bijective` (`TauCeti/RepresentationTheory/GaloisDescent/Discrete.lean`; hypotheses `[IsGalois k L]`, `[ρ.IsSmooth]`, semilinearity) and `TauCeti.GaloisDescent.span_invariants_eq_top` (`TauCeti/RepresentationTheory/GaloisDescent/Span.lean`).
- Cross-roadmap citations resolved: 8 (table above); the two suppliers on `main` are not changed by this pull request.
- Record: headings, layers 1–4 and items are the same at the merge base and at the head; `Suggested.lean` and `metadata.toml` (`core = true`) are untouched.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The other automatic checks passed.
- Elaboration of `Suggested.lean`: 9 warnings, all `declaration uses sorry`; the elaborated signatures agree with the README and none lost a binder. No declaration changed, so the one-tactic probe was decided by reading: each is a headline theorem.
- The pull request's text: its row for this roadmap (no blocking, small corrections only) and "Lean files change in docstrings only, except two" agree with the head; nothing about this folder is contradicted or left out.
- Downstream use: `h1_aut_trivial`, 4 clauses: finite Galois `K/k` → Mathlib `IsGalois`, `FiniteDimensional`; action → `galoisConj` (`Suggested.lean`); cocycle and coboundary → AnabelianGeometryAndNonabelianChabauty §0.1; vanishing → §4.3 through §§2.3, 3.1, 4.2.

Overlap check: read LocallyNilpotentDerivationsAndExponentialMaps, the only roadmap of the three closest-roadmap lists; exponential maps on the plane (§5.3) and cancellation (§5.5) are its and are cited here, the automorphism group, the amalgam and forms of the plane are this roadmap's; nothing shared.

Source independence: changed passages only: 4 passages compared with 1 readable source (dgl2020 Theorems 2.8–2.9), none shared beyond what the statement forces; largest share Freudenburg 2017, about 8 of 28 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 2–4 are the structure theorem of Jung (1942) and van der Kulk (1953) and Kambayashi's theorem (1975), which Dutta, Gupta and Lahiri (2020) state as Theorem 2.8 and extend to `𝔸²`-forms over one-dimensional Noetherian domains; README and dgl2020.

Scope: mainstream mathematics — the change adds no section, target or source. Kambayashi, J. Algebra 35 (1975), and Dutta–Gupta–Lahiri, Nagoya Math. J. 239 (2020), were verified from their DOI records; Freudenburg, Springer EMS 136 (2017), by citation. The pull request's author wrote none of the cited sources.

## Not verifiable

- Kambayashi 1975 (§2 Theorem 1; §4 Lemma 2 and Theorem 3), the source of §§4.2–4.4: paywalled, cited by locator without the text.
- Makar-Limanov's lecture notes, §3 and Lemma 9, the source of the reworded sentence of §2.1: no legal copy confirmed.
- Freudenburg 2017 (Theorems 4.5 and 5.2), cited in §§2.1 and 4.4: no open copy.
- Serre, *Corps locaux*, Chapter X (§4.2) and *Cohomologie galoisienne*, Chapter III, §1 (removed from §4.4): no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Freudenburg 2017, the source with the largest share of the locators, and Kambayashi 1975 and Makar-Limanov's notes, whose proofs the changed sentences of §§2.1, 4.3 and 4.4 describe, could not be read; their wording was not compared.
