# Review of KacMoodyPartII (pull request #7743 at 81ffe7c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `26c2db5`. The new target of §0.2, `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`, is true, while the old one, `A₀ ∩ A_∞ = ℚ`, was false (`v/(1 + v²)` lies in both rings). The new form is the one §7.7 already cites from §0.2, and the sections that cite §0.2 (§§2.2, 5.1, 5.4, 7.7) stay correct with it. The `strengthened` classification is right. Accepted, with no findings, two small corrections (one about untouched text) and no format notes. Nothing is left for a human to decide.

## C01 — §0.2 does not name the pinned Tau Ceti theorems that already prove its corrected intersections over any `K(T)`

An implementer reading §0.2 would prove from scratch statements the pinned library already has in general form. `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean` (Tau Ceti at `f98bd9c`) proves the following for a field `K` and a ring map `φ : R →+* K`:

- The Laurent polynomials with coefficients from `R` that are regular at `0` and at `∞` are the constants from `R`: `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring_inf_integers_infty`. With `φ = id` this is `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`.
- Those regular at `0` are the polynomials from `R`: `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring`. With `ℤ → ℚ` and with `id` this gives `A ∩ A₀ = ℤ[v]` and `A_ℚ ∩ A₀ = ℚ[v]`.
- `T ↦ T⁻¹` exchanges the two rings: `TauCeti.RatFunc.branchPointAut_swap_zero_two_mem_regularSubring_zero_iff`.

These theorems are stated for Tau Ceti's rings `regularSubring 0` and `(Place.infty K).integers`, not for the valuation rings `A₀` and `Ainf` that `Suggested.lean` defines. So the item is not complete, and an `*In Tau Ceti:*` line would claim too much. One sentence in §0.2, or an entry under From Tau Ceti, would do: it would name these theorems and say that identifying the two pairs of rings is what remains.

## C02 — Untouched text: README, Needs lines of §§1.1, 1.2, 1.3, 5.2, 6.3 and the Dependencies of Layers 1, 5 and 6 cite QuantumEnvelopingAlgebras sections without a section sign

This roadmap has its own §§1.1, 1.3, 2.2, 2.3, 3.1 and 3.2. The repository's tools can read an id written after a bare roadmap name as one of this roadmap's own sections. When that happens, the supplier edge is lost or a false edge into this roadmap appears. Examples are `QuantumEnvelopingAlgebras 1.1, 2.3` (line 277, §1.1), `QuantumEnvelopingAlgebras 1.1, 1.3, 2.3` (lines 309–310, §1.2), `QuantumEnvelopingAlgebras 2.3` (line 353, §1.3), `QuantumEnvelopingAlgebras 0.3, 3.1` (line 718, §5.2) and `QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2` (line 1007, §6.3), and the same in the Dependencies at lines 421, 876 and 1043. The fix is `QuantumEnvelopingAlgebras §§1.1 and 2.3`, `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and so on. This pull request did not write these lines. The previous review of this roadmap already raised them, and they belong in a separate pull request.

## Previous findings

The previous review of this roadmap (of an earlier pull request, at `d442110`) had no R findings.

- C01 of that review (unsigned QuantumEnvelopingAlgebras lists): not repaired, and the change does not affect those lines. It is carried as C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 old target `A₀ ∩ A_∞ = ℚ` | `f = v/(1+v²)`, `g = 1/(1+v²)` | `ord₀ f = 1`, `deg f = −1`, so `f` is in both rings; `f(1) = 1/2 ≠ f(0) = 0`; `g(0) = 1`, `g(∞) = 0` | false | repaired by this head |
| §0.2 new target, `⊆` | `p = Σ_(−m≤n≤M) aₙvⁿ` | `p ∈ A₀` iff `aₙ = 0` for `n < 0`; `p ∈ A_∞` iff `aₙ = 0` for `n > 0`; hence `p = a₀ ∈ ℚ` | true | none |
| §0.2 new target, instances | `v + v⁻¹`, `v/(1+v²)`, `3` | `v + v⁻¹ ∈ A_ℚ` has poles at `0` and `∞`; `v/(1+v²) ∉ A_ℚ` (poles at `±i`); `3` lies in all three | true in both directions | none |
| §0.2 `A ∩ A₀ = ℤ[v]` (same line, unchanged) | `2 + 3v`, `v⁻¹`, `1/(1+v²)` | the first lies in both; `ord₀ v⁻¹ = −1`; the third is in `A₀` but is not a Laurent polynomial | true | none |
| §5.1 Check 1 (needs 0.2) | `(A_ℚ, A₀, A_∞)` in `ℚ(v)` | `E = ℚ` by the corrected 0.2; `E → A₀/vA₀ ≅ ℚ` is `a ↦ a`, bijective | balanced; agrees with 0.2 | none |
| §5.1 Check 2 | `(A_ℚ, A₀, vA_∞)` | `E = ℚ + ℚv`; `a + bv ↦ a` has kernel `ℚv ≠ 0` | not balanced, as stated | none |
| §7.7 global-basis bullet (sample) | `V(ω) ⊗ V(ω)`, weight 0, `b₁ = Fη⊗η`, `b₂ = η⊗Fη + v⁻¹Fη⊗η` | `η⊗Fη = b₂ − v⁻¹b₁`, and `−v⁻¹ ∉ A₀`, so it is not in `Ψ(A_∞𝓛)`; `E = ℚb₁ ⊕ ℚb₂ ≅ 𝓛/v⁻¹𝓛` | balanced; uses exactly the corrected 0.2 | none |
| §7.7 bullet against the old reading | coefficient `v/(1+v²)` on `b₁` | lies in `A₀ ∩ A_∞`; only the `A_ℚ` factor excludes it | 7.7 needs the new form, which 0.2 now states | none |
| §2.2 non-example (sample, needs 0.2) | `V(1)`, `L = A₀u₊ ⊕ A₀v⁻¹fu₊` | `ẽ(v⁻¹fu₊) = v⁻¹u₊`, and `v⁻¹ ∉ A₀` (0.2 Check), so it is not in `L` | true; unaffected | none |
| §5.4 rank-one Check (sample, needs 0.2) | `x = y = θ^(2)` | `(1−v⁻²)(1−v⁻⁴) = (1−v⁻²)²(1+v⁻²)`, so the two sides agree | true; unaffected | none |

Supplier citations of the changed section (§0.2 cites no other roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | Mathlib `RatFunc.inftyValuation` | `Mathlib/FieldTheory/RatFunc/Valuation.lean` | yes | defines `A_∞` with `Valuation.integer` |
| 0.2 | Mathlib `Polynomial.idealX`, `Valuation.integer` | `RatFunc/AsPolynomial.lean`, `RingTheory/Valuation/Integers.lean` | yes | defines `A₀` |
| 0.2 | Mathlib `RatFunc.liftRingHom`, `RatFunc.transcendental_X` | `RatFunc/Basic.lean`, `RatFunc/AsPolynomial.lean` | yes | the bar involution |

- Downstream use: §7.7's balanced triple `(A_ℚ ⊗ 𝓛^λ, Ψ(A_∞𝓛^λ), A_∞𝓛^λ)`, 5 clauses: the canonical basis and its three basis properties → 7.7 (Bao–Wang 2016, Theorem 2.9(3)); `Ψ`-invariance → 7.7 and 7.5; the bar exchanging `A₀` and `A_∞` → 0.2; the coefficient ring `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` → 0.2 as corrected; balancedness via `E → L_∞/v⁻¹L_∞` → 5.1.
- Source locators checked (in the affected sections): Kashiwara 1993, Lemma 2.1.1 and Definition 2.1.2 (pp. 459–460), Definitions 3.1.2–3.1.3 (pp. 462–463); Banff, Definition 4.1 (p. 12), (4.3)–(4.4) and Proposition 4.1 (p. 13), §4.6 (p. 15), Proposition 12.1 with (12.3) (p. 37); Bao–Wang 2016, the paragraph after Remark 2.8 and Theorem 2.9(1)–(4) (pp. 4–5). All match.
- Library declarations opened at the pins: four in Tau Ceti's `LaurentRegular.lean` (including `TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty`, which the description names); six in Mathlib (table above). Mathlib states nothing about these intersections.
- Lean: `Suggested.lean` is unchanged by this pull request and states no intersection. Direct elaboration passed with only 14 `sorry` warnings.
- Automatic checks: every check the worker ran passed, none was set aside. Dependency check rerun: `depcheck: 76 roadmaps, 270 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 26c2db596c1e`.
- Fingerprints: one transition, `KacMoodyPartII.0.2`, recorded and read as `strengthened`. This is right: the required statement is replaced, and no completion could have been recorded against the false one. `metadata.toml` keeps `core = true`.
- Pull request text: each sentence checked against the head and the pin (§0.2 Check line 209, §7.7 line 1310, `STATUS.md` line 48, the Tau Ceti declaration). There is no change outside the folder apart from the pull request's own record.
- Filed text: none found.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KacMoody on main, and KLRAlgebras and TensorProductAlgebrasAndKnotHomology at their open heads. None of them states the scalar-ring intersections, which stay with this roadmap's §0.2. Another open revision of this roadmap changes only §3.3 (line 549). It does not touch §0.2, the two heads touch disjoint lines, and neither changes a unit the other changes.

Source independence: changed passages only. One changed passage, a formula, was compared with Kashiwara 1993 §2.1 and Banff §12.2: no wording is shared beyond the formula. The largest share of locators is Banff, 70 of about 184 mentions. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §0.2's intersection is the input to Kashiwara's balanced triples (Kashiwara 1993, §2; Banff §12), which give the global bases of Layer 5 and the canonical bases of tensor products of §7.7 (Bao–Wang 2016, Theorem 2.9, extending Lusztig 1993, Theorem 24.3.3). Rests on the README and on Kashiwara 1993 and Bao–Wang 2016.

Scope: mainstream mathematics — the change corrects a target. The roadmap's sources are Kashiwara 1991 (Duke Math. J. 63, no. 2, 1991) and Kashiwara 1993 (Duke Math. J. 69, no. 2, 1993), both venues read on the scans' first pages, and Bao–Wang 2016 (Amer. J. Math. 138, 2016, as the README and arXiv 1403.0039 give it).

## Not verifiable

- Lusztig 1993, 27.3.6, Theorem 24.3.3 and Lemma 24.2.1, cited in §7.7: no legal copy. The README records them as cited through Bao–Wang 2016, and that text supports them as cited.
- Lusztig 1992 (Proc. Nat. Acad. Sci. 89), cited in §7.7: not opened.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
