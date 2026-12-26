# Review of KacMoodyPartII (pull request #7743 at 432ea67)
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines added since `81ffe7c`: one entry under From Tau Ceti in the supplier contracts, naming the three theorems of `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean` that prove the intersections of §0.2 and the exchange of `A₀` and `A_∞` over any `K(T)`. Each sentence of the entry agrees with the declarations at the pin, and it rightly says that the identification with the roadmap's own rings remains; this repairs the earlier C01. The title and description agree with the head. Accepted, with no findings, one small correction (about untouched text) and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: README, the Needs lines of §§1.1, 1.2, 5.2 and 6.3 list QuantumEnvelopingAlgebras sections without a section sign

This roadmap has sections 1.1, 1.3, 2.3 and 3.1 of its own, and the repository's tools read an id that follows a bare roadmap name as possibly this roadmap's, so a supplier edge is lost or a false internal edge appears. The lines are `QuantumEnvelopingAlgebras 1.1, 2.3` (§1.1, line 277), `QuantumEnvelopingAlgebras 1.1, …` (§1.2, line 309), `QuantumEnvelopingAlgebras 0.3, 3.1` (§5.2, line 718) and `QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2` (§6.3, line 1007); the form that is read correctly is `QuantumEnvelopingAlgebras §§1.1 and 2.3`, and so on. This pull request did not write these lines; they are for a separate pull request.

## Previous findings

The previous review (of `81ffe7c`) had no findings. Its two small corrections:

- C01 (§0.2 does not name the pinned Tau Ceti theorems) — repaired: the supplier contracts, under From Tau Ceti, now name the three theorems, say what they prove over `K(T)`, and say that identifying Tau Ceti's rings with `laurentQ`, `laurentZ`, `A₀`, `Ainf` and `barRat` remains.
- C02 (Needs lines without a section sign) — not repaired, and not this pull request's text: carried as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| New entry: Laurent polynomials over `R` regular at `0` and `∞` are the constants from `R` | `ℤ → ℚ`: `3`, `1/2`, `T + T⁻¹`; `id` on `ℚ`: `1/2`, `T/(1+T²)` | `3` on both sides; `1/2` not a Laurent image over `ℤ`, not in `ℤ`; `T + T⁻¹` has poles at `0` and `∞`; `T/(1+T²)` not Laurent | matches the declaration (`φ : R →+* K`, `R` a commutative ring) | none |
| New entry: those regular at `0` are the polynomials over `R` | `ℤ → ℚ`: `2 + 3T`, `T⁻¹`, `1/(1+T²)` | first on both sides; `ord₀ T⁻¹ = −1`; third regular at `0` but not Laurent, not a polynomial | matches; gives `A ∩ A₀ = ℤ[v]`, `A_ℚ ∩ A₀ = ℚ[v]` | none |
| New entry: `T ↦ T⁻¹` exchanges regular at `0` and at `∞` | `f = T`, `T⁻¹`, `T/(1+T²)` | `σT = T⁻¹ ∉ A₀`, `deg T = 1`, `T ∉ A_∞`; `σT⁻¹ = T ∈ A₀`, `T⁻¹ ∈ A_∞`; third fixed by `σ`, in both | matches `σf ∈ A₀ ↔ f ∈ A_∞` | none |
| §0.2 target `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` (cited by the entry; seeded sample) | `p = Σ aₙvⁿ`; `v/(1+v²)` | `p ∈ A₀` iff `aₙ = 0` for `n < 0`; `p ∈ A_∞` iff `aₙ = 0` for `n > 0`; so `p = a₀`; `v/(1+v²) ∉ A_ℚ` | true; the `R = ℚ` case of the first row | none |
| New entry: "identifying these with … is what 0.2 still needs" | the carriers on each side | Tau Ceti: valuation ring at `T − 0` via `Place.adicOfIrreducible`, `Place.infty`, range of `laurentToRatFunc`; roadmap: `Polynomial.idealX` valuation, `RatFunc.inftyValuation.integer`, `Algebra.adjoin`/`Subring.closure` of `{v, v⁻¹}`, `RatFunc.liftRingHom` | different terms, equal as sets; identification is a real remaining step | none |

The rows for the untouched statements stand as in the previous review, of `81ffe7c`.

No changed section cites another roadmap (the entry stands under From Tau Ceti and cites the pinned library only), so no table of supplier citations is owed.

- Library declarations opened at the pin, in `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean`: `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring_inf_integers_infty`, `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring`, `TauCeti.RatFunc.branchPointAut_swap_zero_two_mem_regularSubring_zero_iff`, `TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty`; and the carriers `TauCeti.laurentToRatFunc` (`TauCeti/Algebra/Polynomial/Laurent/RatFunc.lean`), `TauCeti.RationalSpecialization.regularSubring` (`TauCeti/FieldTheory/RatFunc/Specialization.lean`), `TauCeti.Place.infty` (`TauCeti/FieldTheory/FunctionField/Place/RatFunc/Basic.lean`), `TauCeti.RatFunc.branchPointAut` with `branchPointAut_swap_zero_two_X : … X = X⁻¹` (`TauCeti/FieldTheory/RatFunc/Mobius.lean`). All eight names exist with the namespaces the entry writes.
- Names of this roadmap in the entry: `laurentQ`, `laurentZ`, `A₀`, `Ainf`, `barRat` are all declared in `Suggested.lean`.
- Lean: `Suggested.lean` is unchanged; it elaborates with 14 `sorry` warnings and nothing else.
- Automatic checks: all passed, none set aside. Rerun: `depcheck: 137 roadmaps, 678 edges, 0 problem(s)`; `sections: 0 finding(s) against 26c2db596c1e`.
- Fingerprints: one transition, `KacMoodyPartII.0.2`, recorded and read as `strengthened` (the required statement was replaced); the new entry changes no fingerprint. Outside the folder the pull request changes only that record; `metadata.toml` keeps `core = true`.
- Pull request text: title and each sentence of the description checked against the head: the corrected target and its use in §7.7; the Tau Ceti declaration of the proper inclusion; `STATUS.md`'s next-steps entry on 0.2; the paragraph on the From Tau Ceti entry (three intersections, the exchange, any `K(T)`, the remaining identification, no fingerprint changed); the `strengthened` record. None contradicted, and no change is left unstated: no heading, layer, declaration or supplier roadmap is removed or added.
- Record: no layer or item of the README at the merge base is removed, renumbered or reduced; the change adds 14 lines and replaces one formula.
- Filed text: none found.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KLRAlgebras on main; nothing shared: none states the scalar-ring intersections, which stay with §0.2. The four other open pull requests that touch this folder merge cleanly with this one.

Source independence: changed passages only; 1 passage (the new entry) compared with 1 text, the module docstring of the Tau Ceti file it cites (no source is cited in it), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.2's intersection is the scalar input to Kashiwara's balanced triples (Kashiwara 1993, §2), which give the global bases of Layer 5 and the canonical bases of tensor products of §7.7 (Bao–Wang 2016, Theorem 2.9, extending Lusztig 1993, Theorem 24.3.3). Rests on the README and on both texts as read.

Scope: mainstream mathematics — the change corrects a target and adds none. Headline sources: Kashiwara 1993 (Duke Math. J. 69, no. 2, February 1993, read on the scan's first page); Bao–Wang 2016 (Amer. J. Math. 138, as the README gives it; arXiv 1403.0039 read).

## Not verifiable

- Nothing in the changed passage. The items of the previous review (Kashiwara's Banff paper for §§2.2 and 5.1; Lusztig 1993 for §7.7) concern untouched citations and stand as there.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
