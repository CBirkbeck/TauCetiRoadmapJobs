# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 4278eb6)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 49 changed lines since `d2ef351`. Checked: the supplier addition §6.15 (local constancy in `p`-adic families: its three items, its route and its three Checks, each computed on Tate curves and ordinary elliptic curves), the four list lines added with it, the citations of AbelianSchemesAndArithmeticModuli A4.9–A4.10, and the consumer's use in AbelianSurfacesModularity. There is one finding. The second Check of §6.15 concludes that the Weil–Deligne item fails at `ℓ = p`. In fact the two Tate curves it uses have the same Weil–Deligne representation at `p`, as 6.10 of this roadmap requires; only `V_p` itself differs. There are also four small corrections (the toric rank of non-semistable fibres, 6.11 stated only over `ℚ_p`, the Frobenius twist of Serre–Tate parameters over a finite residue field, and inputs missing from the needs line) and one question about Kisin's Theorem 5.1, which is paywalled. Nothing is left for a human to decide.

## R01 (P2) — The second Check of §6.15 says the Weil–Deligne item fails at `ℓ = p`, but its two Tate curves have the same Weil–Deligne representation at `p`

The Check tells a reader that the `p`-adic Weil–Deligne parameter of `A_y` is not locally constant. That contradicts 6.10 of this roadmap, and the example does not show it. The computations in the Check are right. For `q = p` and `q = p(1 + p)` the invariant `log_p(q)/v_p(q)` is `0` and `log_p(1 + p) ≠ 0` respectively, so `V_p(E_p) ≇ V_p(E_{p(1+p)})`. The `ℓ`-adic classes both have `v_p(q) = 1`. But both curves are split multiplicative. For each, `D_st` has unramified Frobenius with eigenvalues `1` and `p` on `H¹` (the values of the 6.10 Check at `q = 2`) and monodromy of rank one. The two differ only in the Hodge filtration, which the Weil–Deligne representation forgets. Section 6.10 (`pure_WD_export`) states that the same Frobenius-semisimple parameter serves at `p` as well. So the Weil–Deligne form of the second item holds at `ℓ = p` wherever it holds for `ℓ ≠ p`. The closing clause at lines 4113–4114, "`V_ℓ` is the same for both, so the second item does not extend to `ℓ = p`", is therefore false.

The smallest repair is to that clause: "… `V_ℓ` is the same for both, and so is the Weil–Deligne representation at `p`; only `V_p` changes (and `q(1 + p^r)` gives such pairs arbitrarily close to `q`), so `V_p` itself is not locally constant."

## C01 — The route of §6.15 reads the toric rank as the rank of the monodromy, which holds only for semistable fibres

The second item asserts "the same toric rank" for every fibre, and 2.3 defines the toric rank `t = dim T` for every `A`. Take a split Tate curve over `ℚ_p` (`p` odd) and twist it by the ramified quadratic character. The twist has additive reduction, identity component `𝔾_a` and toric rank `0`, yet its Weil–Deligne monodromy has rank `1`. So the reading at line 4098 gives the wrong invariant off the semistable locus. The conclusion itself stays true: `t` is the number of Frobenius eigenvalues of weight `0` on the inertia invariants of `H¹`, which the Weil–Deligne representation determines. The route would say "the toric rank, for semistable fibres, as the rank of its monodromy". Alternatively, the second item could restrict "with the same toric rank" to semistable fibres.

## C02 — §6.15 applies the semistable-ordinary condition of 6.11 over a finite extension `K` of `ℚ_p`, but 6.11 defines it only over `ℚ_p`

Line 4089 says "(as in 6.11)", while 6.11 opens "For `A` over `ℚ_p`" and asks for `B` ordinary over `𝔽_p`. The intended meaning over `K` is clear: the abelian quotient `B` of the identity fibre is ordinary over `k`. Writing "(as in 6.11, with `B` ordinary over `k`)" would state it.

## C03 — Over a finite residue field the Serre–Tate parameter of an `O`-deformation is Frobenius-twisted, so the route's "open subgroup of `1 + m`" and the third Check's `q = 1 + p` need restating

A4.10 defines `q` "working over `k̄` with descent, or after trivializing the étale part". The route (lines 4103–4104) and the third Check (lines 4115–4118) drop this. Here is the computation for an ordinary `E₀/𝔽_p` with unit root `u`. We have `a_p = u + p/u` and `|a_p| ≤ 2√p < p + 1`, so `u ≠ ±1`. Frobenius therefore acts on `T_p(E₀^et) ⊗ T_p((E₀^∨)^et)` by `u² ≠ 1`. Descent then puts the parameter of a `ℤ_p`-deformation in `{t ∈ 1 + pW(𝔽̄_p) : σ(t) = t^{u²}}`. For `p` odd, the only element of that set lying in `1 + pℤ_p` is `t = 1`. So "the curve with `q = 1 + p`" exists over `W(𝔽̄_p)` but not over `ℤ_p`.

The conclusions survive. The `ℤ_p`-points of the twisted torus form a group isomorphic to `ℤ_p`, the class of `E[p]` is the parameter modulo `p`-th powers there, and a generator gives a non-split `E[p]`. The route would say "modulo `p^n`-th powers in the group of `O`-points of the Serre–Tate torus of A4.10, an open subgroup". In the Check, "a deformation whose parameter generates the `ℤ_p`-points of that torus" would replace `q = 1 + p` and `q ∈ 1 + pℤ_p`.

## C04 — The needs line of §6.15 omits what its first item uses

The first item's route uses three things: that `A[N] → X` is finite étale, the Weil pairing of `λ`, and Krasner's lemma. None of them is on the needs line at lines 4104–4105. Their providers are AbelianSchemesAndArithmeticModuli A3.2 (`A[n]` finite étale where `n` is invertible) and A3.7 (polarized Weil pairings), and Mathlib's `IsKrasner.krasner` with `IsKrasner.of_completeSpace_of_normal` (`Mathlib/Analysis/Normed/Field/Krasner.lean`). Adding them would let an implementer of the first item start without searching. The Layer 6 Dependencies already name A3.

## Questions for the author

- Does Kisin's Theorem 5.1 give one neighbourhood for all `ℓ ≠ p` at once? The statement of §6.15 asks for a single `U` that serves every `ℓ ≠ p`. If the theorem gives a neighbourhood for each `ℓ` separately, the route would add one step: take `U` for one `ℓ₀ ≠ p`, then pass to every `ℓ ≠ p` through the common Weil–Deligne class of 6.10 (Noot), which the needs line already cites. The paper is paywalled, so I could not read the theorem.

## Previous findings

- The previous report had no finding. Its one small correction, that §4.6 did not name the pinned lattice-pairing declarations, is repaired on `main`: §4.6 now ends with an *In Tau Ceti:* line naming `TauCeti.LatticePairing.discriminantPairing`, `bijective_discriminantPairing` and the rank-one declarations (line 2169). Its two questions concern §4.15, which this change does not touch.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| §6.15 item 1 (finite torsion with Weil pairing) | split Tate curves over `ℚ_p`, `p` odd, `N = p`; `q = p`, `p(1+p)`, `p(1+p²)` | Kummer classes in `ℚ_p^×/p`-th powers `≅ (ℤ/p)²`: `(1,0)`, `(1,1)`, `(1,0)` | `1+p²` is a `p`-th power, `1+p` is not; `U ⊆ {q′ : q′/q ∈ 1+p²ℤ_p}` for `N = p` | holds; `U` depends on `N` |
| §6.15 item 2 (Weil–Deligne for `ℓ ≠ p`, reduction type, Euler factor) | `q = p`, `p(1+p)`; twisted Tate curve | `ℓ`-adic class `v_p(q) = 1` for both; `P_v = 1 − T` for both | twist: monodromy rank `1`, toric rank `0` (2.3) | holds; route's toric-rank reading fails off the semistable locus (C01) |
| §6.15 item 2, uniformity in `ℓ` | one `ℓ₀` versus all `ℓ ≠ p` | single `U` asserted | 6.10: common `ℚ`-rational Frobenius-semisimple class (Noot); Noether–Deuring descends isomorphism | true via 6.10; route silent (question) |
| §6.15 item 3 (ordinary integral torsion) | ordinary `E₀/𝔽_p`, `p` odd; canonical lift versus generator of twisted torus | class of `E[p]` = parameter mod `p`-th powers | canonical lift split; generator non-split, since `Ext¹(E,M)/p ↪ Ext¹(E[p],M)` | holds |
| §6.15 item 3, openness | `K/ℚ_p` finite, `p = 2, 3` | `p^n`-th powers open | `exp` gives `1 + m^r ⊆ (1+m)^{p^n}` for `r > e/(p−1) + n·e` | holds |
| §6.15 Check 1 | `p(1+p) ≡ p^a` mod `p`-th powers? | `(1,1)` versus `(a,0)` | no `a` works | true |
| §6.15 Check 2 | `ℒ = log_p q / v_p q`; `D_st` | `ℒ(p) = 0`, `ℒ(p(1+p)) = log_p(1+p) ≈ p − p²/2 ≠ 0` | `D_st`: Frobenius `1, p` on `H¹`, `N` rank one, for both | last clause false (R01) |
| §6.15 Check 3 | unit root `u`, `a_p = u + p/u` | `|a_p| ≤ 2√p < p + 1`, so `u² ≠ 1` | twisted parameters meet `1 + pℤ_p` only in `1` | conclusion true, coordinate misstated (C03) |
| Line 4142, Dependencies sentence | needs line of 6.15 | names A4.9–A4.10 | 6.15 cites A4.9–A4.10 | true |
| Line 4193, consumer entry | AbelianSurfacesModularity at this head | "local points at 2 and 3" | its §4.13 (`ℚ₃`), §5.1 (`ℚ₂`), §§9.3–9.4 (2 and 3) cite 6.15 | true |
| Line 4773, contract sentence | A4.9, A4.10 | "Serre–Tate coordinates of ordinary deformations" | A4.10 defines `SerreTate.q`; A4.9 extends to complete bases | true |
| Lines 5035–5036, reference | Kisin, Math. Z. 230 (1999) | 569–593, DOI 10.1007/PL00004706, Theorem 5.1 | consumer's KIS99 entry on `main`: same data and locator | consistent |
| Headline theorems (`LocalExistence`, `DedekindExistence`, `GoodIsogeny`, `EquationGoodComparison`) | `Suggested.lean` unchanged | elaborates, `sorry` warnings only | no declaration added or changed | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.15 | AbelianSchemesAndArithmeticModuli A4.9 | yes, on `main` (its line 2106); folder unchanged here | yes: Serre–Tate equivalence with polarizations, extended to complete local Noetherian bases | covers `O`-points |
| §6.15 | AbelianSchemesAndArithmeticModuli A4.10 | yes, on `main` (its line 2124) | yes: `q` classifies `A[p^∞]` as étale-by-multiplicative extension; descent over perfect `k` | twist dropped in 6.15 (C03) |
| §6.15 | this roadmap 3.5, 3.11, 5.1, 6.10, 6.11 | yes (lines 1098, 1459, 2646, 3832, 3991) | yes; 6.11 only over `ℚ_p` (C02), 3.5 only semistable (C01) | internal |
| Downstream consumers, line 4193 | AbelianSurfacesModularity §§4.13, 5.1–5.3, 9.3–9.4 | yes, at this head (its lines 686, 714, 730, 744, 1044, 1078) | yes: torsion with pairing, prime-to-`p` WD data, ordinary integral torsion at 2 and 3 | consumer revised in this pull request |

- Downstream use: AbelianSurfacesModularity §4.13 (moving a lifted product seed over `ℤ₃` into the Torelli locus), 4 clauses: residual module with pairing → §6.15 item 1; good ordinary reduction and Frobenius polynomial → §6.15 item 2 with 5.1; same special fibre → item 3's residue disc; Torelli density → consumer §4.8.
- Source locators checked against the text: 0. Kisin 1999 is paywalled, and none of the fifteen sampled targets lies in the changed passages.
- Library declarations opened at the pin: Mathlib `IsKrasner`, `IsKrasner.krasner`, `IsKrasner.of_completeSpace_of_normal` (`Mathlib/Analysis/Normed/Field/Krasner.lean`); Tau Ceti `TauCeti.LatticePairing.discriminantPairing`, `bijective_discriminantPairing` (`TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean`).
- Cross-roadmap citations resolved: 3 (A4.9, A4.10, the consumer), plus PotentialAutomorphyDworkMotivesPartII §9.5 read for overlap.
- The folder against `main`: 47 insertions and 2 deletions. All 6 layers are kept; no heading is removed and one is added (§6.15, next after 6.14 and before Examples; the README at the merge base names no 6.15). No Lean change. The old lines grow only at their ends.
- Automatic checks: all passed. The note on the bare `import Mathlib` is not raised.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0, with `sorry` warnings at lines 68, 83, 112 and 124 only.
- Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Pull-request text: the table row and the AbelianSurfacesModularity bullet describe §6.15 correctly. Its Kisin locator is one the consumer's README already gave, as the description says of new units.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; none states local constancy in `p`-adic families, and AbelianSchemesAndArithmeticModuli owns the Serre–Tate coordinates §6.15 cites. PotentialAutomorphyDworkMotivesPartII §9.5 (on `main`, later in the merge order) states finite-level local constancy for lisse torsion sheaves on smooth varieties over local fields. That contains the first item without its Weil pairing. This roadmap is earlier and cannot cite it, so no shared ownership is raised. The open pull requests that change this roadmap conflict with this one only in other folders, and none adds a §6.15.

Source independence: changed passages only. One passage (§6.15's statement, route and Checks) was set beside its one cited source, Kisin 1999, Theorem 5.1, which is paywalled; no wording could be compared. Its Serre–Tate sentences follow the supplier A4.10 only in forced mathematical phrasing. No layer is added, removed or reordered, so the contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, Lemmas 9.4.2 and 10.3.6, as AbelianSurfacesModularity cites them). It rests on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate theory (Katz 1981, Theorem 2.1, through A4.10). This line rests on the README and the consumer's README.

## Not verifiable

- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1: paywalled and recorded as uncertified by the consumer; not read, so its uniformity in `ℓ` is unknown (question above).

## Source issues

- none

## For the human reviewers

- none
