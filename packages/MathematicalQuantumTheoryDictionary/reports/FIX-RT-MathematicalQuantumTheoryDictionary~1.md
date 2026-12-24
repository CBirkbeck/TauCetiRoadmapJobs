# Repair of red-team round 1: MathematicalQuantumTheoryDictionary

Reviews settled: `RT-MathematicalQuantumTheoryDictionary~1a` (one finding) and
`RT-MathematicalQuantumTheoryDictionary~1b` (three findings), both of head 3195b49. Review a's
C01 overlaps 1b/F01 and its C02 overlaps 1b/F03; each pair is settled once, under the finding.

## RT-MathematicalQuantumTheoryDictionary~1a/F01 (P2) — applied

Verified: at `n = 0`, (17) of Carpi–Kawahigashi–Longo–Weiner, Proposition 3.2 (CKLW18 lines
625–633) reads `h ≤ √(c/2)(h + 1)` on weight `h`. In `L(1/2, 0)`, `ν = L₋₂Ω` has `‖ν‖² = 1/4` and
`‖L₀ν‖ = 2‖ν‖ > (3/2)‖ν‖`. Changed in the second Check of 5.2: "energy bounds with `s = 3/2` rounded
up to `2` … by `‖L_n a‖ ≤ √(c/2)(…)`" → "`s = 2`, `k = 1`, a constant depending on `c` (the
Goodman–Wallach estimate)". The refuting instance is kept as a negative control, and the Check
notes that constant `1` works at `n = 0`. The printed constant is no longer asserted for `n ≠ 0`.
Pattern: there is no other `√(c/2)` bound in the README or the units, and CKLW's (18) and (21)
are not cited.

## RT-MathematicalQuantumTheoryDictionary~1b/F01 (P2) — applied

Also settles review a's C01. Verified at the pin: `VonNeumannAlgebra.spatialTensor`,
`VonNeumannAlgebra.IsFactor.spatialTensor`
(`TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`), `TauCeti.CStarConditionalExpectation`,
`Diffeomorph.isTopologicalGroup` and `TauCeti.ProjectiveUnitary` all exist. The full Fock space has
creation and annihilation operators. None of these exists at the pin: a type I factor predicate,
weights or operator-valued weights, an index, a conformal net, a symmetric Fock space with `dΓ`.

Old → new: the docstring and the Conventions "Formal statements" bullet now name only the
carriers that are missing (symmetric Fock space with `dΓ`, `a`, `a†`; conformal nets, type I
factors, the index of a normal expectation). 4.3 names `VonNeumannAlgebra.spatialTensor` where
`⊗̄` is introduced and in its Needs line. It is also added to "From Tau Ceti" and to Scope.

## RT-MathematicalQuantumTheoryDictionary~1b/F02 (P2) — applied

Verified: QuantumFoundations §6.4 defines `D_fin` as all finitely supported vectors, and §6.3 gives
`dΓ(A)` its maximal domain and the projected finite core (`ψ_n ∈ K_n`, built from a core `D_e`).
A one-particle vector `g ∉ H¹` is in `D_fin` but outside `D(dΓ(P_j))` for some `j`.

Old → new in `additions/total-momentum.md`: "algebraic tensor product of the Schwartz core and the
finite-particle vectors" → "… of `𝒮(ℝ^d)` and the projected finite core of `dΓ(P_j)` that §6.3
gives for the core `𝒮(ℝ^d)`: finitely supported, `n`-th component in `P₊K_n`". A negative-control
Check is added: `ψ ⊗ g` with `g ∉ H¹`. Pattern: the README uses finite-particle vectors only for
the bounded `a(f)` and `a†(f)` (2.1), where they are correct.

## RT-MathematicalQuantumTheoryDictionary~1b/F03 (P2) — applied differently

Also settles review a's C02. Verified: §7.4 needs `F ∈ 𝔻¹,²`, and 3.2 never showed that `αI_T`
is in it. Bley–Thomas assert it only in a sketch (BleyThomas17 lines 951–954 and 1548–1565).
Review b's repair rests on a fourth-moment computation that I did not verify. I used review a's
regularisation option instead, which needs no membership of `I_T`.

New route: apply the formula to `I_T^ε`, whose kernel `(|x|² + ε²)^(−1/2)` is smooth and bounded.
`αI_T^ε ∈ 𝔻¹,²` follows from Riemann sums and the closedness of `D` (WienerChaosAndMalliavinCalculus
§4.2; Bley–Thomas Appendix A.1). The bounds hold uniformly in `ε`, and `I_T^ε ↑ I_T` gives the
result by monotone convergence. WienerChaosAndMalliavinCalculus §4.2 is added to the Needs line,
the Dependencies paragraph, Scope and the contracts.

## RT-MathematicalQuantumTheoryDictionary~1b/C01, RT-MathematicalQuantumTheoryDictionary~1a/N01 (small correction, format note) — disputed

I replaced the five layer-and-description citations in the Needs lines of 2.1, 2.2, 2.3, 3.2 and
4.5 with `QuantumFoundations §8.5`, `§8.6`, `WienerChaosAndMalliavinCalculus §7.4` and
`Subfactors §2.7`, as both reviews asked. The section check then refused them, because it reads
Needs lines against main, where the units are not yet present:

    UNRESOLVED: …/README.md:304: QuantumFoundations §8.5: mentioned in the README, never defined
    UNRESOLVED: …/README.md:351: QuantumFoundations §8.5: mentioned in the README, never defined
    UNRESOLVED: …/README.md:385: QuantumFoundations §8.6: not in the README
    UNRESOLVED: …/README.md:515: WienerChaosAndMalliavinCalculus §7.4: not in the README
    UNRESOLVED: …/README.md:753: Subfactors §2.7: not in the README
    sections: 5 finding(s) …

An UNRESOLVED line is a defect, so those five citations are back in the layer-and-description form,
which passes. The body, the Dependencies paragraphs, Scope and the contracts keep the ids, so a
reader still finds the section. Once the units stand in their suppliers, the Needs lines can take
the ids.

## RT-MathematicalQuantumTheoryDictionary~1b/C03 (small correction) — disputed

The derivation is right: KLM Proposition 1 together with strong additivity gives
`A(E) ∨ A(E′) ⊇ A(J)` for every interval `J` (KLM01 lines 211–221). It does not, however, make the
headline "rest on one recorded result". The last step, `⋁_J A(J) = B(H₀)`, is the irreducibility of
the vacuum representation, which the roadmap has only as a Check of 4.4. That Check's argument needs
`U(g) ∈ ⋁A(I)`, from `U(g) ∈ A(I)` on `Diff_I(S¹)` and the fragmentation of `Diff₊(S¹)`, or else
Bisognano–Wichmann: review a's question names exactly this gap. The other route goes through the
Haag duality and factoriality recorded in 4.2. Either way the headline still rests on more than one
result from the literature, and the change would add a statement the findings do not need. No edit.

## RT-MathematicalQuantumTheoryDictionary~1b/C04 (small correction) — disputed

Kawahigashi §2.4 does define the minimum over expectations, although it never uses the words
"minimal index": if one expectation has finite index, there is a unique expectation of minimal
index, and `[M : N]` is defined as that index (Kawahigashi15 lines 384–388, printed page 10). KLM
§2 (KLM01 lines 223–229) takes the infimum of the Pimsner–Popa index `[M : N]_E = λ⁻¹`, which is
not Kosaki's (`n` against `n²` on `ℂ ⊂ M_n(ℂ)`). The same paragraph of 4.5 already cites KLM for
the name and records this difference. Citing KLM for the infimum of Kosaki indices would be the
wrong attribution, so 4.5 stays as it is.

## RT-MathematicalQuantumTheoryDictionary~1b/N04 (format note) — disputed

Not applied. Neither the manifest entries nor the cached arXiv texts of `LiebSolovej16` and
`BCHS21` give a journal reference (first pages and bibliographies searched). The brief forbids
adding a venue from memory, so the two entries keep their arXiv numbers.

## Small corrections and format notes applied

- 1a/C03: 4.6 now says "when moreover `ρ = π_(I₀)` maps `A(I₀)` into itself, which the recorded Haag
  duality and additivity of 4.2 give for every conformal net"; it no longer assumes them in the definition.
- 1a/N02: 3.4 range `(0, ∞]` → `[0, ∞]`, with `1/∞ = 0`.
- 1a/N03: the docstring of `integral_husimi` adds that positivity is not used. Recomputed:
  `∫u_ρ = Re Tr(ρP)/dim = Re Tr ρ/dim = 1/dim`.
- 1b/C02: in 4.6 the tensor product by localised endomorphisms is stated for nets of type III
  factors. By the dichotomy that is every conformal net but the trivial one, which gets the Hilbert
  tensor product (Connes fusion over `ℂ`) and dimension `dim H_π`.
- 1b/N01: Scope's "§7.3 there" → "WienerChaosAndMalliavinCalculus §7.3". `UnboundedOperators` is now
  `OperatorTheory/UnboundedOperators` everywhere in the README, as filed (heading included). The
  supplier units keep QuantumFoundations' own form.
- 1b/N02: 5.3 now reads "Theorem 3.4, which gives a representation of the universal cover of
  `Diff₊(S¹)`, one of `Diff₊(S¹)` because `e^(2πiL₀) = 1`" (CKLW18 lines 738–741).
- 1b/N03: the trivial-net Check of 4.6 now says the flip is symmetric and that `Rep^f(A)`, a fusion
  category with one simple object, is its own transparent centre. BraidedFusionAndModularData §0.1
  defines the transparent centre for braided fusion categories, so the citation stays valid.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 5.2 Check, `n = 0` | `c = 1/2`, `a = ν = L₋₂Ω` (weight 2) | `‖L₀ν‖ = 2‖ν‖`; `√(c/2)·3‖ν‖ = 1.5‖ν‖`; threshold `h > 1` | old false, new true | rewritten |
| same | `c = 2`; `c = 0` | `h ≤ h + 1`; `L_n = 0` | the restriction `0 < c < 2` is sharp | none |
| same, `s` | `(|n|+1)^(3/2) ≤ (|n|+1)²` | `n = 0`: `1 ≤ 1`; `n = 3`: `8 ≤ 16` | integer `s = 2` admissible | none |
| 3.2 regularised kernel | `−Δ(r² + ε²)^(−1/2)` | `3ε²(r² + ε²)^(−5/2) = 4πμ_ε`; `∫μ_ε = 3ε²·(1/(3ε²)) = 1` | `V_ε = |x|⁻¹ ∗ μ_ε` | added |
| 3.2 uniform bound | Lemma 4.2 (4.7) at `θ = 1`, `d = 3` | `θ|a||x|^(1−θ) ≤ 2‖h‖∞/(d − θ) = ‖h‖∞`, independent of `x` | survives averaging over `μ_ε` | added |
| 3.2 means | `E A_ε` | `≤ αE I_T ≤ 2√2αT` | uniform in `ε` | added |
| 3.2 limit | `ε ↓ 0` at `r > 0` and `r = 0` | `(r² + ε²)^(−1/2) ↑ 1/r`; `1/ε ↑ ∞` | monotone convergence applies | added |
| 3.2 degenerate | `α = 0` | `A_ε = 0`, `E e^0 = 1 = Z_(0,T)` | consistent | none |
| QF §8.5 core | `ψ ≠ 0`, `g ∉ H¹` | `ψ ⊗ g ∈ 𝒮 ⊗ D_fin`; `g ∉ D(P_j)` for some `j` | old domain fails; new core excludes it | rewritten, Check added |
| QF §8.5 conjugation on the new core | `ψ(x)η(k + x)` | `−i∂_x` gives `e^(ixP_f)(−i∇_x + P_f)` | `P_tot ↦ −i∇_x`, as stated | none |
| 4.6 trivial net | `A(I) = ℂ1` | cyclic `Ω` forces `H₀ = ℂΩ`; flip squared `= 1`; `d(ℂⁿ) = n` | symmetric, own transparent centre | reworded |
| 4.6 localised `ρ` | `x ∈ A(I₀)`, `y ∈ A(J)` with `J ⊂ I₀′` | `π_(I₀)(x)` commutes with `A(J)`, then additivity and Haag give `A(I₀)` | needs the recorded results, as now said | reworded |
| 3.4 range | `σ² = ∞`; `σ² = 0` | `m_eff = 0`; `m_eff = ∞` | `[0, ∞]` | reworded |
| `integral_husimi` remark | `Pρ = ρ`, `Q = P/dim` | `Re Tr(ρQ) = 1/dim` without positivity | true | docstring |
| docstring and Conventions absence claims | grep at the pin | no type I predicate, no weights or index, no conformal net, no symmetric Fock space with `dΓ` | true | rewritten |

## Checks

- Elaboration: `lake env lean packages/MathematicalQuantumTheoryDictionary/Suggested.lean`, run
  from the content checkout: exit 0. Its only output is the five `declaration uses 'sorry'` warnings
  (lines 87, 108, 153, 194, 203).
- `#check @name` for all 15 declarations, in one scratch file that copies the module: each elaborated
  type is identical to the one recorded before the round (only docstrings changed) and agrees with
  its README statement. No binder was lost.
- Dependency check: `depcheck: 113 roadmaps, 518 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
  Before the revert of the Needs ids, on an older main, it read `118 roadmaps, 537 edges, 0 problem(s)`.
- Section check, final:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)
      sections: 0 finding(s) against 2c3e5174d274 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Citation resolver: QuantumFoundations §8.6, WienerChaosAndMalliavinCalculus §7.4 and Subfactors
  §2.7 are not on main. These are this package's own units. Lean names found nowhere: none. I
  opened the new Tau Ceti names at the pin myself.
- Gate failures: none were listed for this round.

## For the maintainer

- `additions/total-momentum.md` (QuantumFoundations §8.5) changed only inside its unit: its domain
  sentence and one new Check. Its id, title and record in `additions.json` are unchanged, and so
  are `design/plan.json` and `metadata.toml`.
- No Lean name changed. In the README, the heading `### From TauCetiRoadmap.UnboundedOperators` is
  now `### From TauCetiRoadmap.OperatorTheory/UnboundedOperators`. The roadmap is not yet on main,
  so no other roadmap links to the old heading.
- `sources.toml`: `BleyThomas17` gains "Appendix A.1" in `locator` and `cited_for`. No source was
  fetched and no text is requested.
- Ownership against open pull requests: no new construction was introduced, so none was needed.

## Beyond the filed text

The regularisation step in the route of 3.2 and its citation of WienerChaosAndMalliavinCalculus
§4.2; the negative-control Checks in 5.2 and in QuantumFoundations §8.5; the Tau Ceti contract for
`VonNeumannAlgebra.spatialTensor`; the trivial-net clause of 4.6.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Builds on | Needs lines, contracts | same: `OperatorTheory/UnboundedOperators` is now cited as filed, no longer shortened to `UnboundedOperators` |
| L1 Fröhlich Hamiltonian ("Needs: Total momentum operator") | 2.1; QuantumFoundations §8.5 | reworded; the unit's domain is now a core of `dΓ(P_j)` (1b/F02), and the filed text states no domain |
| L1 Fröhlich polaron path measure | 3.2 | same; only the route of the target "finite, by the exponential integrability of `I_T`" changed (1b/F03) |
| L1 Effective mass of the Fröhlich polaron | 3.4 | reworded; `m_eff(α) = 1/σ²(α)` as filed, with range `[0, ∞]` |
| L2 Representation category | 4.6 | reworded; localised endomorphisms or, equivalently, Connes fusion, as filed; filed Check 3 carried with the flip as the trivial braiding |
| L2 Conformal net of a strongly local VOA | 5.3 with 5.2 | reworded; the 5.2 Check corrected (1a/F01) is the roadmap's own, not filed |
| Rules for this roadmap | Conventions bullet "Formal statements"; module docstring | reworded |
