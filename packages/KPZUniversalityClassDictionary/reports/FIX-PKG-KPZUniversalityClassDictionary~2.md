# FIX-PKG-KPZUniversalityClassDictionary~2: repair of the package review

One review (REV-PKG-KPZUniversalityClassDictionary): one finding (F01), three small corrections
(C01–C03) and two format notes (N01–N02). All were checked against main, the pins and the sources.
F01, C01, C02, C03 and N02 are applied. N01 cannot be carried by a package.

## F01 (P2) — applied

1.1, third Check: "On a compact Λ the condition is open" → "On a compact Λ with Σ finite the
condition is open", with its reason. New Check *Negative control: infinitely many curves*: the
reviewer's instance Σ = ℤ≥1, Λ = [0, 1], L_i ≡ −i, with the neighbour
L_(N+1) = L_(N+2) ≡ −(N + 1).

Verification. Σ is discrete, so a compact subset of Σ × Λ lies in {1, …, N} × Λ for some N, and a
basic compact-open neighbourhood of L constrains only the curves i ≤ N. The configuration M with
M_i = L_i for i ≠ N + 2 and M_(N+2) ≡ −(N + 1) is continuous, lies in that neighbourhood and has
M_(N+1) = M_(N+2), so it is not strictly ordered. With Σ finite and Λ compact, Σ × Λ is compact,
the topology is that of the sup norm, and L ↦ min over Λ of L_i − L_j is continuous, so the
condition is the finite intersection of open sets.

Pattern. The other strict-ordering statements of the README are already right: the bullet of 1.1
claims only that the set is Borel (a countable intersection of open sets {L_i > L_j on K_n}, each
for one pair and a compact K_n), and 2.1's "NC is open" concerns k curves on a compact [a, b]. The
same false sentence stands in the design copy, `packages/KPZUniversalityClassDictionary/design/README.md`
line 124, which this job may not edit; the package README, which is the roadmap, is repaired.

## C01 (small correction) — applied

Supplier contract under "From TauCetiRoadmap.DeterminantalPointProcesses": "§2.1 (the count form of
the definition, with its scope note on non-Hermitian kernels)" → "§2.1 (the count form of the
definition; that roadmap's scope section excludes the theory of non-Hermitian kernels, none of
which is used here)". Confirmed on main: §2.1 has no such note; its scope section has it.

## C02 (small correction) — applied

5.3 route: "integration by parts (§4.3)" → chain rule (§4.3) for FΦ(ξ), F built from bounded
smooth f with bounded derivatives, then integration by parts (§4.1, on 𝔻¹,² §4.2). Divergence
Check: "a smooth cylinder functional" → "lies in 𝔻¹,² with derivative Σ_j ∂_jF e_j, by the chain
rule (§4.3)". The contract line names integration by parts.

## C03 (small correction) — applied

`Suggested.lean`: the module docstring's list no longer calls `isSkorokhodIntegral_mul` "the
agreement with the Walsh integral"; "Not statable at the pins" now says the identification of
`F · W(h)` with the Walsh integral of `F h` needs README 5.2's Walsh integral, absent from the file
and the pins. The theorem docstring says the same. No statement changed.

## N01 (format note) — not actionable in this package: a package carries a supplier addition as its unit alone

`additions/<slug>.md` holds only the new unit, and `additions.json` has no field for lines in the
supplier's own lists, so no file of this package can append a sentence to StochasticCalculus
Layer 8's Dependencies. The note is true (§8.4 rests on §§6.1–6.2); the unit's own *Needs:* line
is complete, so nothing is unowned.

## N02 (format note) — applied

5.3, after the definition of a test functional, and the docstring of `IsSkorokhodIntegral`: added
that QRV Definition 8 admits every bounded differentiable F with bounded gradient, and that the C¹
class gives the same integrals, since it contains the smooth compactly supported functions to which
QRV Remark 9 reduces the test class (QRV2022 lines 549–553).

## Checks run

- Elaboration: `lake env lean packages/KPZUniversalityClassDictionary/Suggested.lean` from the content
  checkout: exit 0, twelve `declaration uses sorry` warnings (lines 111, 131, 160, 180, 208, 220, 248,
  254, 264, 272, 282, 299), nothing else. All five `TauCeti.*` imports had their object files.
- Signatures: a scratch copy of the file with `#check @name` for all 24 declarations elaborated with
  exit 0. Only docstrings changed, so no elaborated type changed. Each type still matches its
  README statement; the three section variables of the Skorokhod block appear in
  `IsSkorokhodIntegral`, `IsSkorokhodIntegral.ae_eq` and `isSkorokhodIntegral_mul`.
- Dependency check (the brief's command), after the last edit:

      depcheck: 30 roadmaps, 120 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Scratch package gate (README, `Suggested.lean`, `metadata.toml` in a scratch repository, `gate .`),
  rerun after the last README edit: every count 0, `OK`.
- Supplier-addition check (`additions.package_problems` against the supplier on main): 0 problems.
  `additions.json`, `additions/` and `design/plan.json` are unchanged.
- No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (route of `isSkorokhodIntegral_mul`) | WienerChaosAndMalliavinCalculus §4.1 | yes, "4.1 Smooth cylinder functionals" | yes | integration by parts E⟪DF, h⟫ = E[F W(h)] for smooth cylinder F |
| 5.3 (route of `isSkorokhodIntegral_mul`) | WienerChaosAndMalliavinCalculus §4.2 | yes, "4.2 Closability and the Sobolev space" | yes | 𝔻¹,², integration by parts on 𝔻¹,² |
| 5.3 (route and divergence Check) | WienerChaosAndMalliavinCalculus §4.3 | yes, "4.3 The chain rule" | yes | φ ∈ C¹ with bounded derivative, Fᵢ ∈ 𝔻¹,²; the W(e_j) and W(kᵢ) lie in 𝔻¹,² by §4.2 |
| 5.3 (divergence Check) | WienerChaosAndMalliavinCalculus §5.1 | yes, "5.1 Definition and domain" | yes | unchanged citation |
| Exact supplier contracts | DeterminantalPointProcesses §2.1 | yes, "2.1 The definition" | yes | count form; the exclusion of non-Hermitian kernels is in its scope section (Remark 4.2.4 of HKPV cited there) |
| Exact supplier contracts | WienerChaosAndMalliavinCalculus §§4.1–4.3 | yes | yes | as above |

No new supplier and no new section of a supplier is cited. Ownership against open pull requests was
not re-searched: no new object was introduced.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check: open for Σ finite, Λ compact | Σ = {1, 2}, Λ = [0, 1], L₁ ≡ 1, L₂ ≡ 0; Σ a singleton | min(L₁ − L₂) = 1, the sup-norm ball of radius ½ keeps M₁ − M₂ > 0; one curve: the condition is the whole space | true | new wording |
| 1.1 negative control | Σ = ℤ≥1, Λ = [0, 1], L_i ≡ −i, N = 3 | M = (−1, −2, −3, −4, −4, −6, …): agrees with L on curves ≤ 3, M₄ − M₅ = 0 | not ordered, so the set is not open | added as Check |
| 1.1 Check on Λ = ℝ (unchanged) | n = 2, t = 3 | L₁⁽²⁾(3) = 1/10 − 1 = −0.9 < 0 | true | none |
| 2.1 "NC is open" | k = 2 curves on [0, 1], f ≡ +∞, g ≡ −1 | finitely many continuous differences on a compact interval | true, in the finite-and-compact case of F01 | none |
| 5.3 route, chain rule for FΦ(ξ) | f = sin, Φ = arctan; f(x) = x | ∂φ = (cos x · arctan y, sin x/(1 + y²)), bounded by π/2 and 1; for f(x) = x, ∂_y(xΦ(y)) = xΦ′(y) is unbounded | bounded f with bounded derivatives is needed for §4.3 | route restricted to such f |
| 5.3 route, value | K = span(k), h ⟂ k | ⟨D(FΦ(ξ)), h⟩ = Φ(ξ)f′(W(k))⟨k, h⟩ + F Σ_j ∂_jΦ ⟨e_j, h⟩, first term 0 | E[F W(h)Φ(ξ)] = E[F Σ_j ⟨e_j, h⟩ ∂_jΦ(ξ)] | none to the theorem |
| 5.3 divergence Check, test functional in 𝔻¹,² | F(x) = x|x|/(1 + x²) | bounded by 1, F′(x) = 2|x|/(1 + x²)² ≤ 3√3/8, F″(0±) = ±2 | C¹ with bounded derivative, not smooth: not a smooth cylinder functional, but in 𝔻¹,² by §4.3 | wording |
| N02, test classes | F(x) = x² sin(1/x) times a cutoff | F′ = 2x sin(1/x) − cos(1/x) near 0, bounded, discontinuous at 0 | in QRV's class, not in the C¹ class; the identity extends to it by mollification since ξ has a density (Remark 9) | sentence added |
| C03, `isSkorokhodIntegral_mul` | statement unchanged | docstring only | true (as the review's table: h = 0, K = 0, Wick square) | docstring |

## For the maintainer

- No Lean name changed; no statement of `Suggested.lean` changed; no citation another roadmap makes of
  this one is affected.
- The design copy (`design/README.md`, not the roadmap) still carries the old sentence of F01.
- N01: when the addition StochasticCalculus §8.4 is ported, the sentence "§8.4 also uses §6.1 (restart
  at deterministic times) and §6.2 (reflection)" may be appended to Layer 8's Dependencies paragraph,
  which the rule for additions allows; the package format cannot carry it.
- No text read in this round asked for anything outside the job.
