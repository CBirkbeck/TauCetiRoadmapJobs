# Review of ThetaKernelsForUnitaryDualPairs (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. The change adds AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 to the *Needs:* line of 5.7c; that section is on `main` and states the unramified evaluation `z(s, ω; 1_O) = L(s, ω)` that 5.7c (d) uses for the cone and the dual cone. I checked that citation and the eleven other supplier citations of the line, the dependency direction, the elaboration of `Suggested.lean` and the description's sentences about this roadmap. There is no finding, so the folder is accepted; one small correction and one format note, both on untouched text and for a separate pull request, and one carried question. Nothing in the mathematics is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, module docstring: the account of what Tau Ceti has at the pin is out of date

The docstring says that Tau Ceti has `TauCeti.HeisenbergGroup` (unipotent `3 × 3` matrices), "which is not the Heisenberg group of a symplectic space with its Schrödinger representation". A reader concludes that the pinned Tau Ceti has no such carrier, and it has: `LinearMap.schroedinger` in `TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.lean` is the Schrödinger representation of the Heisenberg group of a polarized space `X × Y`, and `TauCeti.fockHom` in `TauCeti/Algebra/Lie/GeneralLinear/Oscillator/DualPair.lean` is the Lie-algebra action on the polynomial Fock module of a pair `(U(p, q), U(r, s))`. Neither is an action of a metaplectic group or of `U(V) × U(W)`, so no headline becomes statable; only the inventory sentence is stale. One clause naming the two carriers, and saying that they carry no group-level Weil representation, would repair it.

## N01 — Untouched text: README 3.46a, *The form of the formal proof* (lines 484–485): the range "`ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`" hides its third member

In `Formalism/SharpRestriction/Divisibility/SchurIrreducible.lean` the five are `ArchimedeanRallisFirst`, `ArchimedeanRallisSecond`, `ArchimedeanRallisUpDownLine`, `ArchimedeanRallisFourth`, `ArchimedeanRallisFifth`, so a search for "Third" finds nothing. Naming the third would do.

## Questions for the author

- Untouched text, 3.47 *Status* (carried over): is the identification of `Θ`, `Θ′` with `α_w ∘ det_a × β_w ∘ det_{a′}` in Kudla–Sweet (1997) at a place where `E = F × F`? Harris–Kudla–Sweet (1996) describes that paper as treating the degenerate principal series of `U(n, n)` for a quadratic field extension (HKS96 lines 33, 287–290). Kudla–Sweet has no readable copy, so I could not settle it.

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result |
|---|---|---|---|
| 5.7c (d) cone, inert place, via §AL.1.2.1 | `q_F = 3`, `q_E = 9`, `μ(ϖ) = t`; numerically `t = 1`, `z = 1` | cone on lattice vector: `Σ_{n≥0}(t·9^{−z})^n = 9/8` / §AL.1.2.1: `(1 − t·9^{−z})^{−1} = 9/8` | match: `L(z, μ)` |
| 5.7c (d) cone, split place | `E_v = F × F`, `q = 5`, `μ = (μ₁, μ₂)`, `t₁ = t₂ = 1`, `z = 1` | `(1 − 1/5)^{−2} = 25/16` / §AL.1.2.1 on each factor: `L(1, μ₁)L(1, μ₂) = 25/16` | match; §AL.1.2.1 (a field) used once per factor |
| 5.7c (d) dual cone | `ψ`, `E/F` unramified, self-dual measure | Fourier transform of `1_{𝒪_E}` is `1_{𝒪_E}`, value again `L(z, μ)` / (d): same factor "with the Fourier transform of that indicator" | match |
| 5.7c (d) constant from the line's ideal | ideal `ϖ𝒪_E`, `q_E = 9`, `t = 1`, `z = 1` | `Σ_{n≥1} 9^{−n} = 1/8 = (1/9)·(9/8)` / (d): "a value of μ and a power of the residue cardinality" times `L` | match; nonzero |
| 5.7c (d), negative control | `μ` ramified | `∫_{𝒪_E^×} μ = 0`, so the integral of `1_{𝒪_E}` is `0 ≠ L = 1` / (d) assumes `μ` unramified | consistent; §AL.1.2.3 not needed |
| 5.7c (d), half-plane | `μ = 1`, `z = 0` | `Σ 1` diverges / (d) and §AL.1.2.1 both take `Re z > 0` for unitary characters | agree |
| 5.7c (d), measure | unramified place, different trivial | Kudla: `vol 𝒪^× = 1`; Tate: `N𝔡^{−1/2} = 1` / §AL.1.2.1 states both | agree |
| Description: 3.47 irreducibility | README 3.47 | "`ν` is ramified, or unramified with `ν(ϖ) ≠ 1`" / description: "ν ramified or with ν(ϖ) ≠ 1" | agree |
| Description: 5.7c gains §AL.1.2.1 | the diff | one line: `§§AL.1.3.2 and AL.1.6.1` → `§§AL.1.2.1, AL.1.3.2 and AL.1.6.1` / description: "5.7c (§AL.1.2.1)" | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, `#### AL.1.2.1` on `main` | yes: `F` nonarchimedean, `ω` unramified, `z(s, ω; 1_O) = L(s, ω)`, `Re s > 0` for unitary `ω` | the added citation; covers (d) |
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes: rank-one local functional equation | unchanged |
| 5.7c | AutomorphicLFunctionsAndLocalFactors §AL.1.6.1 | yes | yes: normalised global distribution comparison | unchanged |
| 5.7c | MetaplecticAutomorphicForms §3.3 | yes, "Unitary dual-pair splittings" | yes | unchanged |
| 5.7c | MetaplecticAutomorphicForms §5.1 | yes, "Theta kernel" | yes | unchanged |
| 5.7c | MetaplecticAutomorphicForms §5.2 | yes, "Theta smoothness and growth transfer" | yes | unchanged |
| 5.7c | MetaplecticAutomorphicForms §5.5 | yes, "Metaplectic constant terms and Whittaker coefficients" | yes | unchanged |
| 5.7c | AutomorphicFormsOnReductiveGroups §4.1 | yes, "Constant-term compatibility and transitivity" | yes | unchanged |
| 5.7c | AdelicAlgebraicGroups §2.2 | yes, "Parabolic modulus and homogeneous integration" | yes | (U) |
| 5.7c | AdelicAlgebraicGroups §3.1 | yes, "Rational parabolics and Iwasawa integration" | yes | (U) |
| 5.7c | AnalyticNumberTheoryPartII §5.3g | yes, bold label | yes: self-dual measures, Fourier inversion | unchanged |
| 5.7c | AnalyticNumberTheoryPartII §5.3h | yes, bold label | yes: adelic Schwartz–Bruhat functions, Poisson summation | unchanged |

- Previous review (same head): no finding. Its small correction (docstring), format note (3.46a) and question (Kudla–Sweet) are on untouched text, unrepaired, and carried as C01, N01 and the question; each was re-verified at this head.
- Change: one *Needs:* line of 5.7c. No statement, heading, layer, Check or Lean declaration added, removed or renumbered; the four layers of the README at `2eed295` are at the head with their titles. Since `2eed295`, `main` changed AutomorphicLFunctionsAndLocalFactors only by adding §AL.4.1.3 and a reference; §AL.1 is as it was.
- Cross-roadmap citations resolved: 12 (the whole *Needs:* line of 5.7c), on `main` at `b7f7393`. The supplier contract "§AL.1: Tate's local zeta integrals, their functional equation and the local γ-factors" already covers §AL.1.2.1.
- Dependency check: `depcheck: 39 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check` comparison and no one-tactic probe. The automatic checks all pass (a bare `import Mathlib` is noted by them; no remark).
- Library declarations opened at the pin: 3 (`LinearMap.schroedinger`, `TauCeti.fockHom`, and the docstring's `TauCeti.HeisenbergGroup`); no metaplectic group action at the pin.
- Seeded sample: none of the fifteen targets lies in changed text (5.7c is not among them). The changed line carries no source locator, and the README flags none as unverified. Source locators checked against a text: 0 in the change; HKS96 lines 33, 287–290 for the question.
- Other changes of the pull request: only the folders it names (15 files); nothing else outside this folder. Downstream-use check: not part of a review of the change.

Overlap check: read MetaplecticAutomorphicForms, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, LocalFactorsOfTwistsAndTypes, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData; the diff adds no object and moves no ownership; nothing shared beyond the citations already in place. Open pull request #3027 also changes this folder; the description states the order (whichever merges second is rebased on the first). Its head was not among the checkouts given, so its text of this line was not compared.

Source independence: changed passages only; 1 changed line (a list of section ids, no prose) compared with the 1 supplier section it adds; nothing shared. Largest share of locators: the formal proof's Lean files. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–6 state, for unitary dual pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014), inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on the README's References.

## Not verifiable

- Kudla–Sweet 1997 (3.47): no readable copy; the subject of the carried question.
- Rallis 1987, Kudla–Rallis 1994 and Tate's thesis (the source line of 5.7c, unchanged): not read; the added citation was checked against the supplier's text.
- Kudla94, Li89, Weil65, KV78, Paul98, Yamana14, GJ72, Rallis87, PSR87, Ichino07, Ichino04, KS97: settled as uncertified.

## Source issues

- none

## For the human reviewers

- Scope fact: the source with the largest share of locators is the formal proof (README References, "FormalProof" and "Announcement"), a Lean repository announced in November 2026, not a refereed publication; published theta-correspondence literature carries the rest.
