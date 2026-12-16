# Review of ThetaKernelsForUnitaryDualPairs (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. The change adds AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 to the *Needs:* line of 5.7c. That section exists on `main` and states Tate's unramified evaluation `z(s, ω; 1_O) = L(s, ω)`, which is what 5.7c (d) uses for the unramified values of the cone and dual cone, both at inert places and, factor by factor, at split ones. I also checked the other twelve supplier citations of 5.7c, the dependency direction, the elaboration of `Suggested.lean` and the description's three sentences about this roadmap. Nothing blocks: there is no finding, so the folder is accepted. There is one small correction and one format note, both about untouched text and meant for a separate pull request, and one question carried over from the previous review. Nothing in the mathematics is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, module docstring: the list of what Tau Ceti has at the pin is out of date

The docstring describes `TauCeti.HeisenbergGroup` (the `3 × 3` unipotent matrices) as "not the Heisenberg group of a symplectic space with its Schrödinger representation". A reader would infer that the pinned Tau Ceti has no such carrier, but it does. `TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.lean` defines `LinearMap.schroedinger`, the Schrödinger representation of the half-form Heisenberg group of the polarized symplectic space `X × Y`, built on the extension of `LinearMap.BilinMap.bilinearFactorSet` (`TauCeti/GroupTheory/SpecificGroups/Heisenberg/Bilinear.lean`). `TauCeti/Algebra/Lie/GeneralLinear/Oscillator/DualPair.lean` defines `TauCeti.fockHom`, the action of `𝔤𝔩 I × 𝔤𝔩 I′` on the polynomial Fock module of `(U(p, q), U(r, s))`. Neither of them is an action of a metaplectic group or of `U(V) × U(W)`, so none of the four headlines becomes statable. Only the inventory sentence is stale. Adding one clause naming these two carriers, and saying that they carry no group-level Weil representation, would fix it.

## N01 — Untouched text: README 3.46a, *The form of the formal proof* (lines 484–485): the range "`ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`" hides the name of its third member

This is carried from the previous review and is still unrepaired. In `Formalism/SharpRestriction/Divisibility/SchurIrreducible.lean` the five are `ArchimedeanRallisFirst`, `ArchimedeanRallisSecond`, `ArchimedeanRallisUpDownLine`, `ArchimedeanRallisFourth`, `ArchimedeanRallisFifth`. Naming the third would do.

## Questions for the author

- Untouched text, 3.47 *Status* (carried over): is the identification of `Θ`, `Θ′` with `α_w ∘ det_a × β_w ∘ det_{a′}` really in Kudla–Sweet (1997) at a place where `E = F × F`? Harris–Kudla–Sweet (1996) describes that paper as treating the Siegel degenerate principal series of `U(n, n)` for a quadratic field extension (HKS96 lines 33, 287–290). I could not settle this because Kudla–Sweet is recorded without a readable copy.

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result |
|---|---|---|---|
| 5.7c (d) cone, inert place, via AL.1.2.1 | `E_v/F_v` unramified, `q_F = 3`, `q_E = 9`, `μ(ϖ) = t`, `u₀` primitive | `r₁^{(l)}` of lattice vector `= 1_{𝒪_E}(l)·φ₁⁰`; cone `= Σ_{n≥0}(t·9^{−z})^n φ₁⁰` / AL.1.2.1: `z(s, ω; 1_O) = (1 − tq^{−s})^{−1}`, `q = 9` | match: `L(z, μ)φ₁⁰` |
| 5.7c (d) cone, split place | `E_v = F × F`, `q = 5`, `μ = (μ₁, μ₂)`, `μ_i(ϖ) = t_i` | cone `= (1 − t₁5^{−z})^{−1}(1 − t₂5^{−z})^{−1}φ₁⁰` / AL.1.2.1 applied to each factor: `L(z, μ₁)L(z, μ₂) = L(z, μ)` | match (AL.1.2.1 stated for a field, used twice) |
| 5.7c (d) dual cone | `ψ` unramified, `E/F` unramified, self-dual measure | Fourier transform of `1_{𝒪_E}` is `1_{𝒪_E}`; dual cone `= L(z, μ)φ₁⁰` / (d): "with the Fourier transform of that indicator" | match |
| 5.7c (d) constant for the ideal of the line | line ideal `ϖ𝒪_E`, `q_E = 9` | `Σ_{n≥1}(t·9^{−z})^n = t·9^{−z}·L(z, μ)` / (d): "a value of μ and a power of the residue cardinality" | match (translation law AL.1.1.2, in AL.1.2.1's *Needs:*) |
| 5.7c (d), negative control | `μ` ramified, conductor 1 | `∫_{𝒪_E^×} μ = 0`, so `z(z, μ; 1_{𝒪_E}) = 0` (AL.1.1.2 Check) / (d) assumes `μ` unramified | consistent; AL.1.2.3 not needed |
| 5.7c (d), half-plane | `μ = 1`, `z = 0` | `Σ_{n≥0} 1` diverges / (d) and AL.1.2.1 both take `Re z > 0` for unitary characters | agree |
| 5.7c (d), measure normalisation | unramified place, `𝔡 = 𝒪` | Kudla: `vol 𝒪^× = 1`; Tate: `N𝔡^{−1/2} = 1` / AL.1.2.1 allows either | agree |
| Description: 3.47 irreducibility hypothesis | README line 637 | "`ν` ramified, or unramified with `ν(ϖ) ≠ 1`" / description: "ν ramified or with ν(ϖ) ≠ 1" | agree |
| Description: 4.4a property (5) gloss | README 4.4a (5) | continuity of `(g, h) ↦ Σ_ξ (ρ(w)ω′(g, h)φ)(ξ)` / gloss: "theta function of ω(g, h)φ depending continuously on (g, h) at every point" | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, `#### AL.1.2.1` on `main` | yes: `F` nonarchimedean, `ω` unramified, `z(s, ω; 1_O) = L(s, ω)`, `Re s > 0` for unitary `ω` | the added citation; covers (d), with the split case taken one factor at a time |
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes: local functional equation with `γ`, meromorphic continuation | (a), local |
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.6.1 | yes | yes: normalised global distribution equation (4.7), with AnalyticNumberTheoryPartI §2.3a cited in its own *Needs:* | (a), global |
| 5.7c | MetaplecticAutomorphicForms §3.3 | yes, "Unitary dual-pair splittings" | yes: splittings from `χ_V`, `χ_W` | splitting of `U(X)` |
| 5.7c | MetaplecticAutomorphicForms §5.1 | yes, "Theta kernel" | yes | the kernel `θ(g, h; φ)` |
| 5.7c | MetaplecticAutomorphicForms §5.2 | yes | yes: growth of the kernel on Siegel sets | absolute convergence |
| 5.7c | MetaplecticAutomorphicForms §5.5 | yes | yes: constant term over `U(F)\U(𝔸)` | the constant term along `N_x` |
| 5.7c | AutomorphicFormsOnReductiveGroups §4.1 | yes | yes: constant terms and their equivariance | |
| 5.7c | AdelicAlgebraicGroups §2.2 | yes (*quotient-measure*) | yes: integration in stages | (U) |
| 5.7c | AdelicAlgebraicGroups §3.1 | yes | yes: rational parabolics, Iwasawa integration | (U) |
| 5.7c | AnalyticNumberTheoryPartII §5.3g | yes, bold label | yes: self-dual measures, Fourier inversion | partial Fourier transform |
| 5.7c | AnalyticNumberTheoryPartII §5.3h | yes, bold label | yes: adelic Schwartz–Bruhat space, Poisson summation | Poisson summation along the line |

- Previous review (of the same folder in the pull request it was split from): no finding. Its format note on 3.46a is not repaired and lies in untouched text, so it is carried as N01. Its question on Kudla–Sweet is carried.
- Change: one *Needs:* line of 5.7c. No statement, heading, layer, Check or Lean declaration was added, removed or renumbered. All four layers of the README at `2eed295` are at the head with their titles. `main` has not changed this folder or its cited suppliers since `2eed295`. The pull request changes nothing outside the folders it names. Open pull request #3027 carries the identical line, so it does not conflict here.
- Cross-roadmap citations resolved: 12, all of 5.7c's *Needs:* line, on `main` at `c37ec46`. The supplier contract "§AL.1: Tate's local zeta integrals, their functional equation and the local `γ`-factors" already covers §AL.1.2.1.
- Dependency check: `depcheck: 38 roadmaps, 154 edges, 0 problem(s)`, with no UPWARD or CYCLE line. AutomorphicLFunctionsAndLocalFactors is on `main` and earlier in the merge order.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so no `#check` comparison or one-tactic probe applies. The automatic checks all pass.
- Library declarations opened at the pin: `TauCeti.HeisenbergGroup` (`TauCeti/GroupTheory/SpecificGroups/Heisenberg/Basic.lean`), `LinearMap.schroedinger` (`TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.lean`), `TauCeti.fockHom` (`TauCeti/Algebra/Lie/GeneralLinear/Oscillator/DualPair.lean`) and `TauCeti.hermiteFunction`. No metaplectic group action exists at the pin.
- Seeded sample: of the fifteen targets, only 5.7c falls in changed text. The changed line carries no locator into a published source; its one new citation is checked above. The README flags no locator as unverified.
- Downstream-use check: not part of a review of the change. The headlines and `Suggested.lean` are untouched.

Overlap check: read MetaplecticAutomorphicForms, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, LocalFactorsOfTwistsAndTypes, SiegelWeilAndRallisFormulasOnUnitaryGroups and WeilRepresentationsOnBanachSpacesOfData. The diff adds no object and moves no ownership. MetaplecticAutomorphicForms owns the general theorems behind 3.3b, 3.9a, 3.45, 3.46, 5.6a and 6.11. SiegelWeilAndRallisFormulasOnUnitaryGroups and WeilRepresentationsOnBanachSpacesOfData cite this roadmap (5.7c, 6.4a, 6.11, 6.13a; 3.21a, 4.4a) as the owner of the standard forms. Nothing else is shared.

Source independence: changed passages only. One changed line (a *Needs:* list of section ids, no prose) was compared with the one supplier section it adds, AutomorphicLFunctionsAndLocalFactors §AL.1.2.1; nothing is shared beyond section ids. The largest share of locators is the formal proof's Lean files (77 file locators at this head). Arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 5–6 state, for unitary pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014). These are inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on README References, KR88b and GQT §11.

## Not verifiable

- Kudla–Sweet 1997 (3.47): no legal copy recorded; this is the subject of the carried question.
- Rallis 1987 (LNM 1245), Kudla–Rallis 1994 and Tate 1950, the sources line of 5.7c: not read. That line is unchanged, and the added citation was checked against the supplier's text instead.
- Kudla94, Li89, Weil65, KV78, Paul98, Yamana14, GJ72, Rallis87, PSR87, Ichino07, Ichino04, KS97: settled as uncertified.

## Source issues

- none

## For the human reviewers

- Scope fact: the source with the largest share of locators is the formal proof (README, References "FormalProof", "Announcement"), a Lean repository announced on 20 November 2026 and not a refereed publication. Published theta-correspondence literature carries the rest.
