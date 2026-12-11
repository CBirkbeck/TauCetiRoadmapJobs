# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 90c0e11)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `d2ef351`. Checked: the supplier addition §6.15 (local constancy in `p`-adic families) with its three items, its route and its three Checks, each recomputed on split Tate curves and on ordinary elliptic curves over `𝔽_p`; the five list lines added with it; its citations of AbelianSchemesAndArithmeticModuli A3.2, A3.7 and A4.9–A4.10 and of 3.5, 3.11, 5.1, 6.10 and 6.11 of this roadmap; and its use in AbelianSurfacesModularity. The one finding and the four small corrections of the previous review are repaired, and its question is answered in the route. There is no finding, no small correction and no format note. Kisin's Theorem 5.1 is paywalled and is cited by its locator alone; nothing is left for a human to decide.

## Previous findings

- R01 (the second Check said the Weil–Deligne item fails at `ℓ = p`): repaired. The Check now ends "`V_ℓ` is the same for both, and so is the Weil–Deligne representation at `p` (6.10); only `V_p` changes, … so `V_p` itself is not locally constant" (lines 4116–4119). Recomputed: both curves have Frobenius eigenvalues `1, p` and rank-one monodromy; `log_p(q)/v_p(q)` is `0` and `log_p(1 + p) ≠ 0`.
- C01 (toric rank read from the monodromy off the semistable locus): repaired. The item says "with the same toric rank when they are semistable" (line 4090) and the route "the toric rank of a semistable fibre as the rank of its monodromy" (line 4101).
- C02 (6.11 defined only over `ℚ_p`): repaired, "(as in 6.11, with `B` ordinary over `k`)" (line 4089).
- C03 (Frobenius twist of the Serre–Tate coordinate): repaired. The route places `q` in "the group of `O`-points of the formal Serre–Tate torus, on whose characters Frobenius acts through the étale Tate modules" (lines 4105–4107), and the third Check uses coordinates with `σ(t) = t^{u²}` (lines 4120–4128).
- C04 (needs line): repaired; it now names A3.2, A3.7 and `IsKrasner.krasner` with `IsKrasner.of_completeSpace_of_normal` (lines 4110–4112).
- The question on uniformity in `ℓ`: answered in the route, which applies Kisin's theorem at one `ℓ₀ ≠ p` and passes to every `ℓ ≠ p` through the common parameter of 6.10 and the Noether–Deuring theorem (lines 4096–4100).

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| §6.15 item 1 (torsion with Weil pairing) | split Tate curves over `ℚ_p`, `p` odd, `N = p` and `N = ℓ ≠ p`; `q = p`, `p(1+p)` | classes in `ℚ_p^×/p ≅ (ℤ/p)²`: `(1,0)`, `(1,1)`; modulo `ℓ`-th powers both `(1)` | `1 + pℤ_p` is `ℓ`-divisible, `1 + p` is not a `p`-th power | holds; `U` depends on `N` |
| §6.15 item 2 (Weil–Deligne, `ℓ ≠ p`) | `q = p`, `p(1+p)`; ramified quadratic twist | `ℓ`-adic class `v_p(q) = 1` for both; Euler factor `1 − T` for both | twist: monodromy rank `1`, toric rank `0`; item restricts toric rank to semistable fibres | holds |
| §6.15 item 2, one `U` for all `ℓ` | `ℓ₀` versus every `ℓ ≠ p` | route: 6.10 parameter over `ℚ̄`, Noether–Deuring | 6.10 `pure_WD_export` is local, for arbitrary `A/K`; Hom spaces commute with scalar extension, `det ≠ 0` on an infinite field | holds |
| §6.15 item 2, reduction type | semistable: `ker N` of dimension `2g − t` (3.5) | rank `N = t`; Frobenius polynomial of weight-one piece gives `B` | ordinarity over `k` is read from the Newton polygon of that polynomial | holds |
| §6.15 item 3 (ordinary integral torsion) | `E₀/𝔽_p` ordinary, `p` odd; canonical lift versus a generator | class of `E[p]` is the coordinate modulo `p`-th powers | `Ext¹(E_∞, M_∞)/p` injects into `Ext¹(E_1, M_∞)`: generator gives non-split `E[p]` | holds |
| §6.15 item 3, openness | `O` ramified, `p = 2` | `p^n`-th powers open in the torus points | points of a finite-height formal group over `O`: finitely generated `ℤ_p`-module, so `p^n` multiples have finite index | holds |
| §6.15 Check 1 | `p(1+p) ≡ p^a`? | `(1,1)` versus `(a,0)` | isomorphisms scale the class by `𝔽_p^×` since `μ_p ≇ ℤ/p` for `p` odd | true |
| §6.15 Check 2 | `log_p(q)/v_p(q)` at `q`, `q(1+p)`, `q(1+p^r)` | differs by `log_p(1+p)/v_p(q) ≠ 0`, and by `log_p(1+p^r) → 0` but `≠ 0` | Weil–Deligne data at `p` equal (6.10 Check on Tate periods `5`, `30`) | true |
| §6.15 Check 3 | unit root `u`, `a_p = u + p/u` | `u = ±1` would give `|a_p| = p + 1 > 2√p`; so `u² ≠ 1` | `W(𝔽̄_p)^{σ = u²}` is free of rank one; `t ∈ 1 + pℤ_p` forces `t^{u²−1} = 1`, so `t = 1` | true |
| Line 4155 (Layer 6 Dependencies) | needs line of 6.15 | A4.9–A4.10, `IsKrasner.krasner` | both on the needs line; A3 already named there | true |
| Line 4206 (consumer entry) | AbelianSurfacesModularity at this head | "local points at 2 and 3" | its §§4.13, 5.1–5.3 and 9.3–9.4 cite 6.15 over `ℚ₃` and `ℚ₂` | true |
| Line 4786 (supplier contract) | A4.9, A4.10 | "Serre–Tate coordinates of ordinary deformations" | A4.10 defines the coordinate, A4.9 extends to complete local Noetherian bases | true |
| Lines 5048–5049 (reference) | Kisin, Math. Z. 230 (1999) | 569–593, DOI 10.1007/PL00004706, Theorem 5.1 | same data in AbelianSurfacesModularity (KIS99) and PotentialAutomorphyDworkMotivesPartII on `main` | consistent |
| Headline theorems (`LocalExistence`, `DedekindExistence`, `GoodIsogeny`, `EquationGoodComparison`) | `Suggested.lean` unchanged | elaborates, `sorry` warnings only | no declaration added, removed or restated | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.15 | AbelianSchemesAndArithmeticModuli A3.2 | yes, on `main`; folder unchanged here | yes: `A[n]` finite étale where `n` is invertible, compatible with base change | `N` invertible on `X` in characteristic zero |
| §6.15 | AbelianSchemesAndArithmeticModuli A3.7 | yes, on `main` | yes: the pairing `e_{λ,n}` on `A[n]` with base-change compatibility | |
| §6.15 | AbelianSchemesAndArithmeticModuli A4.9 | yes, on `main` | yes: Serre–Tate with polarisations, extended to complete local Noetherian bases | covers `O` ramified |
| §6.15 | AbelianSchemesAndArithmeticModuli A4.10 | yes, on `main` | yes: `q` classifies `A[p^∞]` as an étale-by-multiplicative extension; descent over perfect `k` | |
| §6.15 | this roadmap 3.5, 3.11, 5.1, 6.10, 6.11 | yes | yes: inertia invariants, unipotence, triviality, the local `ℓ`-independent parameter, the ordinary condition | internal |
| Downstream consumers, line 4206 | AbelianSurfacesModularity §§4.13, 5.1–5.3, 9.3–9.4 | yes, at this head | yes: reduction type, toric rank, Frobenius eigenvalues, the integral item | consumer revised in this pull request |

- Downstream use: AbelianSurfacesModularity §5.1 (a local principally polarised point moved into the Torelli open), 4 clauses: semistable ordinary reduction → §6.15 item 2 with 6.11; toric rank → item 2; Frobenius eigenvalues → item 2 with 3.5; Torelli density → consumer §4.8.
- Source locators checked against the text: 0. Kisin 1999 is paywalled, and none of the fifteen sampled targets lies in the changed or affected passages.
- Library declarations opened at the pin: Mathlib `IsKrasner.krasner` and `IsKrasner.of_completeSpace_of_normal` (`Mathlib/Analysis/Normed/Field/Krasner.lean`).
- Cross-roadmap citations resolved: 5 (A3.2, A3.7, A4.9, A4.10, the consumer), plus PotentialAutomorphyDworkMotivesPartII §9.5 read for overlap.
- The folder against `main`: 60 insertions and 2 deletions, README only. All 6 layers are kept, no heading is removed, one is added (§6.15, next after 6.14, before Examples; the README at the merge base cites no §6.15). The two changed old lines grow only at their ends.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only.
- Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the table row "NeronModelsAndSemistableAbelianVarieties | §6.15" and the AbelianSurfacesModularity bullet ("§6.15, local constancy in p-adic families") agree with this head.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations, AbelianSchemesAndArithmeticModuli; none states local constancy in `p`-adic families, and AbelianSchemesAndArithmeticModuli owns the Serre–Tate coordinates and Weil pairings that §6.15 cites. PotentialAutomorphyDworkMotivesPartII §9.5 (on `main`, later in the merge order) states finite-level local constancy for the Dwork lattices and for lisse sheaves of finite modules; it has no Weil pairing, no Weil–Deligne and no integral item, and this roadmap, being earlier, cannot cite it. No open pull request adds a §6.15 here; the conflicts listed with other open pull requests lie in other folders.

Source independence: changed passages only. One passage (§6.15 with its route and Checks) was set beside its one cited source, Kisin 1999, Theorem 5.1, whose text is paywalled, so no wording could be compared; its Serre–Tate sentences were compared with the supplier's A4.10 and share only forced mathematical terms. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

## Not verifiable

- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1: paywalled and settled as cited by its locator alone; not read. The route uses it only for one prime `ℓ₀ ≠ p`.

## Source issues

- none

## For the human reviewers

- none
