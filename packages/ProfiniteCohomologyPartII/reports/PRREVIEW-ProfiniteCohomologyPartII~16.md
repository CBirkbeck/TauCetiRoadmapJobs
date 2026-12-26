# Review of ProfiniteCohomologyPartII (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `8afd7be`. The change is a supplier addition: §1.7 at the end of Layer 1, on superdiagonal quotients of `Uₙ₊₁(R)` over an additive subgroup `S` with `S·S ⊆ S`. I checked its three claims, its two specialisations and its three Checks by hand and by computation over nine pairs `(R, S)` and one negative control. I also checked its placement and number, the Tau Ceti declarations it cites, whether it duplicates anything, and the pull request's text. All of it holds. Accepted with no finding, one small correction (the downstream consumers do not record the roadmap that §1.7 was added for) and no format note. Nothing is left for a human to decide.

## C01 — The downstream consumers do not name the roadmap §1.7 serves, so a reader cannot tell why it is in Layer 1

No section of this roadmap cites §1.7, and `## Downstream consumers` (line 1927) lists only the Massey-product uses of Layers 0–10. A reader of this README sees a lemma about multiplicatively closed subgroups that nothing here uses. The one user is ResolutionInPositiveCharacteristicPartVI §1.1 (frames with entries in a subring through a distance), which cites ProfiniteCohomologyPartII §1.7 on its *Needs:* line. The supplier-addition rule allows one line in this list. A bullet would close the gap, for example: "ResolutionInPositiveCharacteristicPartVI §1.1 uses §1.7 for frames with entries in a subring, the unit ball of an ultrametric ring among them."

## Previous findings

- The previous report on this folder had no finding, small correction or format note, so there is nothing to account for. It read another pull request's head; this head keeps that text unchanged, and the only difference in the folder is the new §1.7.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §1.7: `G_d(S)` is a subgroup | `ℤ/4 ⊇ {0,2}` (`n ≤ 3`), `ℤ/6 ⊇ {0,3}`, `{0,2,4}`, `ℤ/8 ⊇ {0,4}`, `ℤ/9 ⊇ {0,3,6}`, `𝔽₂×𝔽₂ ⊇` diagonal subring, ideal `{(0,0),(1,0)}`; `S = 0`, `S = R` in `ℤ/4` | products and back-substituted inverses of all elements of `G_d(S)`, every `1 ≤ d ≤ n` | membership in `G_d(S)` | 0 failures in 21 cases | none |
| §1.7: `(gh)_ij − g_ij − h_ij ∈ S` for `j − i ≤ d` | same cases, all pairs (sampled 200000 pairs when `|G_d| > 600`) | `Σ_{i<k<j} g_ik h_kj`, all `k − i, j − k < d` | in `S` | 0 failures | none |
| §1.7: `g ↦ (g_{i,i+d} mod S)` hom, onto `(R/S)^{n+1−d}`, kernel `G_{d+1}(S)` | same cases; `d = n` gives kernel `G_{n+1}(S)` | image size `|R/S|^{n+1−d}`; kernel set | `G_{d+1}(S)` as a set | equal in every case | none |
| Negative control: `S` not closed under products | `𝔽₂[x]/(x³) ⊇ {0, x}`, `n = d = 2` | `x·x = x² ∉ S` | product rule and homomorphism fail (512 failing pairs) | hypothesis `S·S ⊆ S` is needed | none |
| §1.7, `S = 0`: `G_d(0) = U^{d−1}`, kernel `U^d` | HW indexing (Conventions); Tau Ceti `superdiagonalSubgroup d` | `G_d(0)`: entries `0 < j − i < d` vanish | `U^{d−1}`: first `d − 1` superdiagonals vanish | agree; `d = 1`: `U → Rⁿ`, kernel `U¹` = 1.3 | none |
| §1.7, `S = R` (Check 3) | `ℤ/4`, `S = ℤ/4`, `n ≤ 3` | every `G_d = U` | `(R/R)^{n+1−d} = 0` | trivial quotients | none |
| Check 1, first part | `S = ½ℤ ⊂ ℚ`, `g = h = e₀₁(½)e₁₂(½)`, `d = 2` | `g = [[1,½,¼],[0,1,½],[0,0,1]]`, `(gh)₀₂ = ¾` | `¾ − ¼ − ¼ = ¼ ∉ ½ℤ` | true | none |
| Check 1, second part | `e₀₁(½)`, `e₁₂(½)` in `G₃(S) ⊂ U₃(ℚ)` | corners `0`, distance-one entries `½, 0` in `S` | product corner `¼ ∉ S` | true (`G₃` is the `d = n = 2` kernel) | none |
| Check 2 | `S = 2ℤ`, `g = h = e₀₁(2)e₁₂(2)` | `g₀₂ = 4`, `(gh)₀₂ = 4 + 4 + 4 = 12` | `12 − 8 = 4 ∈ 2ℤ` | true | none |
| Consumer's use: ResolutionInPositiveCharacteristicPartVI §1.1 | unital `S` (a subring), its `d ≥ 1` | product rule, closure under products and inverses | §1.7's subgroup and product-rule clauses | covered; its `d = 0` case holds trivially | none |

- Filed text: none found.
- Change against `main`: one section added, 27 insertions to `README.md`, no deletion; no layer, item or heading removed or retitled; `Suggested.lean` unchanged. Nothing changes outside the folders the pull request lists as its own. §1.7 is the next free id of Layer 1. No old line of this README and no roadmap on main cites a `§1.7` of this roadmap. No sampled target lies in the changed text or depends on it.
- Library declarations opened at the pin: `TauCeti.upperUnitriangularGroup` (`UpperUnitriangular/Basic.lean`), `TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup` (`UpperUnitriangular/Nilpotent.lean`, entries with `j < i + r` equal to those of `1`, so it is `G_r(0)`), `TauCeti.UpperUnitriangularGroup.adjacentHom` and `ker_adjacentHom` (`UpperUnitriangular/AdjacentQuotient.lean`), `TauCeti.UpperUnitriangularGroup.mul_apply_of_lt` (the product formula of the route). Tau Ceti has only the `S = 0`, `d = 1` homomorphism; the pinned Mathlib has no unitriangular group.
- Cross-roadmap citations: §1.7 cites only this roadmap's 1.1 and 1.3 and Tau Ceti, so no supplier-citation table is owed. Its consumer's citations (ResolutionInPositiveCharacteristicPartVI §1.1, its Layer 1 Dependencies and its supplier contracts) resolve to §1.7 at this head and describe it correctly.
- Automatic checks, rerun at this head: dependency check `depcheck: 154 roadmaps, 797 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8afd7be9a1db`; `lake env lean` on `Suggested.lean` exits 0 with 8 `sorry` warnings and nothing else.
- Fingerprints: no unit of the folder changes fingerprint, and the new section needs no record.
- Pull request text: the description lists this folder among the supplier additions ("new sections at the end of a layer; nothing else in those folders changes") and says every other addition is cited from the roadmap. Both hold for §1.7.

Downstream use: no headline statement of this roadmap is affected. Dwyer's criteria (1.6), refined lifting (7.8, 8.x), local Massey vanishing (8.4) and the `ℤ/8` triple (Layer 11) cite nothing the change alters. The one use of §1.7 is ResolutionInPositiveCharacteristicPartVI §1.1, 3 clauses: subgroup → §1.7 clause 1; product rule for `j − i ≤ d` → §1.7 clause 2; inverses → §1.7 clause 1.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups (on main, none mentions unitriangular groups), and the open ResolutionInPositiveCharacteristicPartIV §1.1 (frames over a subring, all entries in `S`, the case `d = n + 1` only). Nothing shared: no roadmap, open or on main, states the distance-graded filtration over a multiplicatively closed `S`. The open pull request that also changes this roadmap adds nothing to Layer 1 and merges cleanly.

Source independence: changed passages only; 5 passages (the statement, the route and three Checks) compared with 1 source, HW §2, p. 4, none shared. §1.7 cites no source and derives its statement from its visible route. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019; Duke 2023) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion. The added §1.7 extends to multiplicatively closed `S` the filtration HW §2 (p. 4) describes for `S = 0`. Rests on the README's Summary and References and on HW §2.

Scope: mainstream mathematics — headline targets carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), 177–190. The change adds a supporting Layer 1 lemma extending HW §2's superdiagonal filtration; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Dwyer, Theorem 2.4, is cited by its locator alone (settled as uncertified); the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
