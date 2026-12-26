# Review of PadicPeriodRings (pull request #7907 at 1391e58)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `021968c`. The three reworded passages (the comparison-map sentence of §5.2, the pointer of §5.5 to PadicHodgeTheory §0.5, and the route and needs line of §7.5) repair the two small corrections of the previous review that lay in the pull request's reach, and each was checked against the pinned Tau Ceti and the sibling folder of this pull request; no statement, layer or Lean declaration changes. Accepted; one small correction on text the pull request does not touch and no format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the source line of §7.3 (`TauCetiRoadmap/PadicPeriodRings/README.md`, line 849) asks for Frobenius injectivity, which the route of §7.3 does not use

The line ends "Use §7.2 for comparison-map injectivity and §5.3 (Brinon, Theorem 1) for Frobenius injectivity", while the `*Needs:*` line of §7.3 does not list §5.3 and the converse route uses only injectivity of `B_cris⊗V→B_max⊗V` and of the comparison map. It was raised in the two earlier reviews and lies in text this pull request neither changes nor affects: it is for a separate pull request (drop the clause, or add §5.3 to the needs if the criterion is to be read through `D_cris(V) ≃ D_max(V)`).

## Previous findings

- C01 — repaired: §5.2 now says "transport the comparison maps and Frobenius factorizations to the canonical carriers. In the principal presentation they agree with `TauCeti.Perfectoid.toAMaxPre`, …"; §7.5 says "Use the canonical `A_max` … of §5.2 … Compute in their principal presentations", and its needs gain §5.2.
- C02 — repaired: §5.5 now reads "For `k` algebraic over `𝔽_p`, PadicHodgeTheory §0.5 constructs that full extension and compares it with this formula", which is what §0.5 states at this head.
- C03 — not repaired: untouched text the pull request does not affect; written again as C01 above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.2 | (no other roadmap on its `*Needs:*` line) | — | — | line unchanged |
| 5.5 (prose, consumer) | PadicHodgeTheory §0.5 at this head | yes | yes: for `k` algebraic over `𝔽_p`, the unique extension `log_K` with `log_K(q)=c` and the comparison `log_K(π)=(c+log(v))/e` | not a need |
| 7.5 | PerfectoidSpaces §§P1.17–P1.18 | yes, on main: `θ` is Mathlib's `fontaineTheta`; the primitive kernel | yes | citation unchanged; the line gains only this roadmap's own §5.2 |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2: comparison maps agree, in the principal presentation, with the five pinned maps | pin, `Perfectoid/AMax/ACris.lean`: types of `toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris`, `frobeniusToBCrisPlus` | `D →ₐ AMaxPre p ε`; `Dhat →ₐ AMax p ε`; `Dhat[1/p] →+* BMaxPlus p ε`; `AMax p ε →+* Dhat`; back to `Dhat[1/p]`: all on `ε`-indexed carriers | consistent with "principal presentation"; revision named is the pin | none |
| §5.2: `γ_n(ξ)↦(p^n/n!)(ξ/p)^n` | `n=1`; `p=2,n=2`; `p=3,n=3` | `ξ`; `2(ξ/2)²=ξ²/2`; `(27/6)(ξ/3)³=ξ³/6`; `v_p(p^n/n!)≥n−(n−1)/(p−1)>0` | holds | none |
| §7.5 item 1 route on the canonical `A_max` | `ξ=Σ_{j<p}[ε^{1/p}]^j`, `p=2,3`; transport along the presentation equivalence | `p=2`: `ξ̄=x−1` (`x=ε^{1/2}`); `p=3`: `1+x+x²=(x−1)²`; equivalence commutes with `φ`, so `(B_max^+)^{φ=1}` is unchanged, `=ℚ_p` | holds | none |
| §7.5: `bMaxPlusFrobeniusEqLocusEquiv` identifies `(B_cris^+)^{φ=1}` with `(B_max^+)^{φ=1}` | pin, `Perfectoid/AMax/Invariants.lean` | `(φBCrisPlus).eqLocus id ≃+* (BMaxPlus.frobenius p ε).eqLocus id`, built from `toBMaxPlus` and `frobeniusToBCrisPlus` | as cited | none |
| §5.5 pointer to PadicHodgeTheory §0.5 | `k` finite; `k` the perfection of `𝔽_p(T)` | first: §0.5 gives the full `log_K`; second: §0.5 uses only §5.5's branch constant `c`, and the sentence no longer claims more | true at this head | none |

The rows for untouched statements stand as in the previous review, of `021968c`.

- Library declarations opened at the pin (Tau Ceti `f98bd9c`, the revision the changed sentences name): `AMaxPre`, `AMax`, `BMaxPlus`, `AMaxPre.adjoinRootEquiv`, `AMax.frobenius_xiDivP_of_eq`, `AMax.isSMulRegular_natCast`, `AMax.instIsAdicComplete`, `AMax.theta` (`TauCeti/RingTheory/Perfectoid/AMax.lean`), the five maps and `frobeniusToBCrisPlus_toBMaxPlus`, `frobenius_toBMaxPlus` (`AMax/ACris.lean`), `bMaxPlusFrobeniusEqLocusEquiv` (`AMax/Invariants.lean`): all present.
- Cross-roadmap citations resolved: 2 (table above). Source locators: the changed passages add or alter none.
- Record: 8 layers at the merge base and at the head; no heading, item or Lean declaration removed.
- Fingerprint kinds: §5.2 `strengthened` (separate generator-dependent definitions are excluded: requires more); §§5.5 and 5.7 `editorial` (pointers to a consumer; hypotheses and conclusions as on main); §7.5 and its item 3 `editorial` (items 1–3 on `B_cris^+` unchanged; the route computes in the same pinned presentation and its needs name §5.2): all correct, and the content repository's check reports no unclassified unit.
- Dependency check: `depcheck: 143 roadmaps, 713 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 24c1923d74b6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; the pull request does not change the file. The automatic checks all passed; nothing changes outside the two folders and the two record files the pull request owns; `metadata.toml` has `core = true`.
- Pull request text: title and both bullets agree with this head (canonical carriers with presentation theorems in §5.2; principal-unit input for every perfect residue field, all-units extension for residue fields algebraic over `𝔽_p`). Seeded sample: of its targets only §5.5 is touched, by the pointer checked above. Downstream use: not repeated (incremental; no statement altered).
- Filed text: none found.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The canonical `A_max`, `B_max⁺`, `B_max` and the principal-unit logarithm are owned here; PadicHodgeTheory §0.5 (this pull request) and CrystallineRepresentationsAndKisinModules §1.3 cite them and own only the all-units extension and the chosen-generator use; nothing else shared. Two other open pull requests change this roadmap and both merge cleanly with this head.

Source independence: changed passages only; 3 passages compared, none cites or follows a source text (they name library declarations and a sibling section), none shared. Largest share Brinon–Conrad, 26 citing lines. No layer added, removed or reordered, so contents not compared.

Research link: Layers 5–7 are the period rings and admissibility predicates of Fontaine (1994) and Colmez (1998, 2002); the changed paragraphs fix the generator-independent form of `A_max` (Colmez 1998, §III.2) and the unit logarithm of Brinon–Conrad §9.2, used by PadicHodgeTheory and ShortGRH/CrystallineRepresentationsAndKisinModules. Rests on the README and the texts read.

Scope: mainstream mathematics — the change adds no section, target or source; the passages it rewords rest on Fontaine, Le corps des périodes p-adiques (Astérisque 223, 1994; venue read on the Numdam cover sheet) and Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local (Annals of Mathematics 148, 1998; read in the author-posted copy, venue not re-read).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's targets and the source lines outside the changed passages were not re-read: an incremental re-review, and none of them lies in or depends on the changed text.

## Source issues

- none

## For the human reviewers

- none
