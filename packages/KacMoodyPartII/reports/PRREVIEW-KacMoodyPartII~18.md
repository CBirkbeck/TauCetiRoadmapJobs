# Review of KacMoodyPartII (pull request #7743 at 81ffe7c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `26c2db5`. The one changed statement, the target `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` of §0.2, is true, and the target it replaces, `A₀ ∩ A_∞ = ℚ`, was false (`v/(1 + v²)` lies in both rings and is not constant). The sections that cite §0.2 (§§2.2, 5.1, 5.4, 7.7) were read against the new statement and stay correct; §7.7 already used this form. The `strengthened` classification is right. Accepted, with no findings, two small corrections (one about untouched text) and no format notes; nothing is left for a human to decide.

## C01 — §0.2 does not name the pinned Tau Ceti theorems that already prove its corrected intersections over any `K(T)`

An implementer reading §0.2 would prove again what the pinned library has in general form. `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean` proves, for a field `K` and a ring map `φ : R →+* K`:

- the Laurent polynomials with coefficients from `R` that are regular at `0` and at `∞` are the constants from `R` (`TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring_inf_integers_infty`); with `φ = id` on `ℚ` this is `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`;
- those regular at `0` are the polynomials from `R` (`TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring`); with `ℤ → ℚ` and with `id` this gives `A ∩ A₀ = ℤ[v]` and `A_ℚ ∩ A₀ = ℚ[v]`;
- `T ↦ T⁻¹` exchanges the two rings (`TauCeti.RatFunc.branchPointAut_swap_zero_two_mem_regularSubring_zero_iff`).

These are stated for Tau Ceti's `regularSubring 0` and `(Place.infty K).integers`, not for the valuation rings `A₀` and `Ainf` that `Suggested.lean` defines, so the item is not complete and an `*In Tau Ceti:*` line would claim too much. One sentence in §0.2, or an entry under From Tau Ceti, naming these theorems and saying that identifying the two pairs of rings is what remains, would do.

## C02 — Untouched text: README, the Needs lines of §§1.1, 1.2, 5.2 and 6.3 list QuantumEnvelopingAlgebras sections without a section sign

This roadmap has sections 1.1, 1.3, 2.3 and 3.1 of its own, and the repository's tools read an id that follows a bare roadmap name as possibly this roadmap's, so a supplier edge is lost or a false internal edge appears. The lines are `QuantumEnvelopingAlgebras 1.1, 2.3` (§1.1, line 277), `QuantumEnvelopingAlgebras 1.1, …` (§1.2, line 309), `QuantumEnvelopingAlgebras 0.3, 3.1` (§5.2, line 718) and `QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2` (§6.3, line 1007); the form that is read correctly is `QuantumEnvelopingAlgebras §§1.1 and 2.3`, and so on. This pull request did not write these lines; they are for a separate pull request.

## Previous findings

The previous review of this folder read this same head and had no findings. Its two small corrections are not acted on (the head is unchanged) and are carried as C01 and C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 old target `A₀ ∩ A_∞ = ℚ` | `f = v/(1+v²)` | `ord₀ f = 1`, `deg f = −1`: in both rings; `f(0) = 0`, `f(1) = 1/2`: not constant | false | replaced at this head |
| §0.2 new target `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` | `p = Σ aₙvⁿ`; `v + v⁻¹`; `v/(1+v²)`; `3` | `p ∈ A₀` iff `aₙ = 0` for `n < 0`; `p ∈ A_∞` iff `aₙ = 0` for `n > 0`; so `p = a₀`. `v/(1+v²) ∉ A_ℚ` (poles at `±i`); `3` in all three | true, both inclusions | none |
| §0.2 `A ∩ A₀ = ℤ[v]`, `A_ℚ ∩ A₀ = ℚ[v]` (same sentence) | `2 + 3v`, `v⁻¹`, `1/(1+v²)` | first in both; `ord₀ v⁻¹ = −1`; third in `A₀`, not Laurent | true | none |
| §0.2 Check `v/(1+v²) ∈ vA₀ ∩ v⁻¹A_∞` | `[2]⁻¹` | `v·1/(1+v²)`, `1/(1+v²) ∈ A₀`; `v⁻¹·1/(1+v⁻²)`, second factor in `A_∞` | true; agrees with the new target, refutes the old | none |
| §5.1 Check 1 (sample; needs 0.2) | `(A_ℚ, A₀, A_∞)` | `E = ℚ` by the new 0.2; `E → A₀/vA₀ ≅ ℚ` is `a ↦ a` | balanced | none |
| §5.1 Check 2 | `(A_ℚ, vA₀, A_∞)`; `(A_ℚ, A₀, vA_∞)` | `E = 0`, target `≅ ℚ`; `E = ℚ + ℚv`, `a + bv ↦ a` has kernel `ℚv` | not balanced, as stated | none |
| §7.7 global-basis bullet | coefficient `c` on a canonical basis element | basis of all three lattices, so `c ∈ A_ℚ`, `c ∈ A₀`, `c ∈ A_∞`; `c = v/(1+v²)` passes the last two, fails the first | uses exactly the new 0.2 | none |
| §2.2 (sample; needs 0.2) | rank one, `L = A₀u₊ ⊕ A₀v⁻¹fu₊` | `ẽ(v⁻¹fu₊) = v⁻¹u₊`, `v⁻¹ ∉ A₀` | uses only `A₀` and `vA₀`; unaffected | none |
| §5.4 (needs 0.2) | bar on `ℚ(v)` | uses `barRat` exchanging `A₀`, `A_∞` only | unaffected | none |

Supplier citations of the changed section (§0.2 cites no other roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | Mathlib `RatFunc.inftyValuation`, `Valuation.integer` | at the pin; used by `Ainf` in `Suggested.lean` | yes | defines `A_∞` |
| 0.2 | Mathlib `Polynomial.idealX` | at the pin; used by `A₀` | yes | defines `A₀` |
| 0.2 | Mathlib `RatFunc.liftRingHom`, `RatFunc.transcendental_X` | at the pin; used by `barRat` | yes | the bar involution |

- Downstream use: §7.7's balanced triple `(A_ℚ ⊗ 𝓛^λ, Ψ(A_∞𝓛^λ), A_∞𝓛^λ)`, 4 clauses: canonical basis and its three basis properties → 7.7 (Bao–Wang 2016, Theorem 2.9(3)); `Ψ`-invariance → 7.7; coefficient ring `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` → 0.2 as corrected; balancedness → 5.1.
- Source locators checked: Kashiwara 1993, Lemma 2.1.1 (p. 459), Definition 2.1.2 (p. 460), Lemmas 2.2.2–2.2.4 (pp. 461–462), Definitions 3.1.2–3.1.3 (pp. 462–463) (`Kashiwara1993` lines 147–152, 177, 221–240, 261–279); Bao–Wang 2016, Theorem 2.9(1)–(4) and the reduction to Lusztig's Theorem 24.3.3 (`BaoWang2016` lines 193–203). All support the text as written.
- Library declarations opened at the pins: `TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty` (the one the description names) and the three of C01, in `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean`; the definitions `A₀`, `Ainf`, `laurentQ`, `laurentZ`, `barRat` of `Suggested.lean` against their Mathlib carriers.
- Lean: `Suggested.lean` is unchanged and states no intersection; it elaborates with 14 `sorry` warnings and nothing else.
- Automatic checks: all passed, none set aside. Rerun: `depcheck: 86 roadmaps, 351 edges, 0 problem(s)`; `sections: 0 finding(s) against 26c2db596c1e`.
- Fingerprints: one transition, `KacMoodyPartII.0.2`, recorded and read as `strengthened`; right, since the required statement is replaced. No file changes outside the folder except that record; `metadata.toml` keeps `core = true`.
- Pull request text: each sentence checked against the head (§0.2 Check, §7.7 global-basis bullet, `STATUS.md`'s next-steps entry on 0.2, the Tau Ceti declaration): none contradicted; no layer, heading or declaration removed.
- Filed text: none found.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KacMoody on main; nothing shared: no roadmap on main or open states the scalar-ring intersections, which stay with §0.2. Three other open revisions of this roadmap leave line 198 as on main and merge cleanly with this one.

Source independence: changed passages only; 1 passage (a formula) compared with 1 source, Kashiwara 1993 §2.1, none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.2's intersection is the scalar input to Kashiwara's balanced triples (Kashiwara 1993, §2), which give the global bases of Layer 5 and the canonical bases of tensor products of §7.7 (Bao–Wang 2016, Theorem 2.9, extending Lusztig 1993, Theorem 24.3.3). Rests on the README and on both texts as read.

Scope: mainstream mathematics — the change corrects a target and adds none. Headline sources: Kashiwara 1993 (Duke Math. J. 69, no. 2, February 1993, read on the scan's first page); Bao–Wang 2016 (Amer. J. Math. 138, as the README gives it; arXiv 1403.0039 read).

## Not verifiable

- Kashiwara, *On crystal bases* (Banff), Proposition 12.1 and (12.3) cited in §5.1, and Definition 4.1, (4.3)–(4.4), Proposition 4.1, §4.6 cited in §2.2: the author's preprint was fetched but its text layer is unreadable and the pages could not be rendered in this run. The change does not touch these citations.
- Lusztig 1993, Theorem 24.3.3 and 27.3.6, cited in §7.7: no legal copy; read only as Bao–Wang 2016 quotes them.

## Source issues

- **Misprint** in Kashiwara1993 at Definition 2.1.2, p. 460: the source says the equivalent conditions are those of Lemma 2.1.2 (as read from an OCR of the scan); it should be Lemma 2.1.1, the only lemma stating them; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
