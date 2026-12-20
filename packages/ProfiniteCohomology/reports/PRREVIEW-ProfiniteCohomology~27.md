# Review of ProfiniteCohomology (pull request #7247 at cf4f0f8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 38 lines changed since `9bb12c3`. Both findings of the previous review are repaired: 14.2 now states `cd_p = sup` and `scd_p = sup` for `c` the finite `p`-groups and two-sided bounds for a general class, with the counterexample as a Check, and Layer 14 no longer names ProfiniteProPGroups as a supplier. One small correction (in untouched text, carried over) and one format note remain, neither blocking. The text of NSW, the only source of Layer 14, could not be read; that is left to the human reviewers.

## C01 — Untouched text: `README.md`, §3.4, line 945, "so that it replaces them"

The sentence asks that the cochain-induced `R`-module structure replace the two pinned `ZMod n` instances, but the structure of 3.4 is introduced for discrete `M` with `[SMulCommClass G R M]`, while the pinned instance on `H²` (`TauCeti/RepresentationTheory/Homological/ContCohomology/H2ZMod.lean`) is stated for every topological module with no such hypotheses. Replacing as written would lose it on non-discrete coefficients. Ending the sentence at "is theirs" (where both are defined) would be right. This pull request does not touch the passage; it is a remark for a separate pull request.

## N01 — A whole layer on the needs line of 14.2

"Layer 6" (line 3700) names the whole layer on change of groups where 14.2 uses restriction to the subgroups `G_x`; naming the sections used would let 14.2 be scheduled without the Mackey formula of 6.4. The other items of the line and the needs line of 14.3 now name sections.

## Previous findings

- R01 — repaired: "For `c` the finite `p`-groups this gives `cd_p(∗_X 𝒢) = sup_x cd_p G_x` … For a general class `c` it gives only `sup_x cd_p G_x ≤ cd_p(∗_X 𝒢) ≤ max(1, sup_x cd_p G_x)`", with the `ℤ/2 ∗ ℤ/2`, `p = 3` Check.
- R02 — repaired: needs lines of 14.1 and 14.3 cite `TauCeti.FiniteGroupClass`, `TauCeti.freeProCPointed`, `TauCeti.isProC_freeProCPointed` and `TauCeti.IsProP.surjective_iff_surjective_frattiniQuotient`; no needs line names ProfiniteProPGroups.
- C01 — repaired: "the restricted sum `⊕'_x A/A^{G_x}` is the subgroup of `∏_x A/A^{G_x}` defined by the same condition"; the `c`-part is defined by the primes `p` with `ℤ/p ∈ c`.
- C02 — repaired: "Sources: [NSW, Ch. IV §3] for 14.1–14.2 and [NSW, Prop. 1.6.15] for 14.3."
- C03 — not repaired: §3.4, line 945, still reads "so that it replaces them rather than adding a second one beside them"; untouched text, C01 above.
- N01 — partly repaired: 14.3 cites §5.5 and 14.2 cites "§§10.1, 10.3–10.4 and 11.1", but "Layer 6" remains whole; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 14.2 equalities, `c` = finite `p`-groups | all `G_x = 1`; `ℤ_p ∗ ℤ_p`; one `G_x = ℤ/p`; `X = ∅` | `0 = 0`, `0 = 0`; `cd 1 = 1`, `scd 2 = 2`; `∞ = ∞`; `G = 1`, empty sup `0` | true; sup `cd` is `0` only if `G = 1`; nontrivial pro-`p` has `scd_p ≥ 2` | none |
| 14.2 bounds, general `c` | `c` all finite, `ℤ/2 ∗ ℤ/2`, `p = 3`; `p = 2` same group | `p = 3`: `0 ≤ 1 ≤ max(1,0)`, `0 ≤ 2 ≤ max(2,0)`; `p = 2`: `∞ ≤ ∞ ≤ ∞` | true; upper bound attained, so "only" is right | none |
| 14.2 `scd` upper bound | `n ≥ 3`, torsion-free `B` | `Hⁿ(G, B) ≅ Hⁿ⁻¹(G, B ⊗ ℚ/ℤ)`, `n − 1 ≥ 2`, so the restriction isomorphism applies; fails only at `n = 2` | `max(2, ·)` is the right constant | none |
| 14.2 sequence, `c`-primary `A`, and `c`-parts for general torsion `A` | `c` = `2`-groups, `ℤ/2 ∗ ℤ/2`, `A = ℤ/3` sign; `A = ℤ/2 ⊕ ℤ/3` | `c`-part `0`: `0 → 0 → 0 → 0 → H¹ = 0 → 0` exact; `(A^G)_c = (A_c)^G`; `Hⁿ(G, A_{c'}) = 0` for `n ≥ 1` since `G` is pro-`c` | true | none |
| 14.2 new Check | `G = Ẑ ⋊ ℤ/2`, `A = ℤ/3`, generators by `−1` | `A^G = 0`, `A/A^{G_x} = A`, `H¹(ℤ/2, ℤ/3) = 0`: `H¹(G, A) = (ℤ/3)²/ℤ/3 ≅ ℤ/3`; `H²(Ẑ, ℤ)(3) = ℚ₃/ℤ₃ ≠ 0` so `scd₃ = 2` | true | none |
| 14.2 `c`-part definition | `c` = `p`-groups; all finite groups; `2`-groups | `p`-primary part; all of `A`; `2`-primary part; primes of `c` are exactly those dividing orders in `c` (closure under subgroups) | determines the object | none |
| 14.3 route with the cited declaration | `φ` injective on `H¹(−, ℤ/p)` | dual map on Frattini quotients surjective, so `φ` surjective by `surjective_iff_surjective_frattiniQuotient` (codomain pro-`p`, `φ` continuous, source compact) | hypotheses covered | none |

The rows for untouched statements stand as in the previous review, of `9bb12c3`.

No changed section cites another roadmap, so there is no table of supplier citations; the incoming citations were read: StableSetsOfPrimes §§4.5–4.6 use 14.2 and 14.3 for pro-`p` groups only (the unconditional case), ArithmeticGaloisDuality §R02.3.1a uses 14.1.

- Source locators checked against the text: 0 (every locator of the changed passages is to NSW, not readable); the mathematics was recomputed. No section of the seeded sample falls in the changed passages.
- Library declarations opened at the pin: `TauCeti.FiniteGroupClass` (`TauCeti/GroupTheory/FiniteGroupClass.lean`), `TauCeti.freeProCPointed`, `TauCeti.isProC_freeProCPointed` (`TauCeti/Topology/Algebra/Group/Profinite/Free/Pointed/Basic.lean`), `TauCeti.IsProP.surjective_iff_surjective_frattiniQuotient` (`TauCeti/Topology/Algebra/Group/Profinite/ProP/Surjective.lean`).
- Own sections on the changed needs lines resolved: §§0.1–0.3, 5.5, 10.1, 10.3, 10.4, 11.1, 14.1 and Layer 6 all exist with the subjects used.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: exit 0, `sorry` the only warning (two declarations); the file is unchanged since `9bb12c3`.
- `metadata.toml` gains `core = true` under `topic = "math.GR"`: right for a roadmap in algebra.
- Pull request text against this head: the Layer 14 bullet (provisos "at least `1`, resp. `2`") and "Layer 14 takes no roadmap supplier" both agree with the head. Changes outside the folder: only the two sibling folders the pull request owns.

Overlap check: read ProfiniteProPGroups (Completed, on main), ArithmeticGaloisDuality and StableSetsOfPrimes (this pull request); free pro-`C` groups on pointed profinite spaces are Tau Ceti's and are cited; free products of bundles and their cohomology are owned here alone; nothing shared. The one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 0 passages could be set beside a source text (all locators of the changed passages are to NSW, not readable); the general-class bounds and the new Check are the roadmap's own derivation from the stated sequence; no layer added, removed or reordered since `9bb12c3`.

Research link: Layer 14 supplies the free products and the isomorphism criterion in which Riemann's existence theorem for stable sets (Ivanov 2016, Thm. 5.1(B)) is stated and proved in StableSetsOfPrimes; the roadmap as a whole is the Galois-cohomology language of Neukirch–Schmidt–Wingberg (2008). Rests on the READMEs.

Scope: mainstream mathematics — the added statements are attributed to Neukirch–Schmidt–Wingberg, Cohomology of Number Fields, 2nd ed., Springer Grundlehren 323, 2008 (§4.3 and Prop. 1.6.15); venue from the publisher's catalogue, text not read; no statement is the contributor's own, and StableSetsOfPrimes uses each.

## Not verifiable

- NSW Def. 4.3.13, Thm. 4.3.14, Cor. 4.3.15 and Prop. 1.6.15 (and the other locators of Layer 14): the text is recorded as uncertified and is not in the sources cache; in particular whether Cor. 4.3.15 is stated for pro-`p` products only, as 14.2 now attributes it, was not compared.

## Source issues

- none

## For the human reviewers

- Not tested: every locator of Layer 14 is to NSW, whose text could not be read; wording and arrangement of Layer 14 were not compared with NSW §4.3.
- Placement: the description says Layer 14 would belong to ProfiniteProPGroups, which is archived, and puts it here; 14.1 is group theory with no cohomology (`TauCetiRoadmap/ProfiniteCohomology/README.md`, scope item 13).
