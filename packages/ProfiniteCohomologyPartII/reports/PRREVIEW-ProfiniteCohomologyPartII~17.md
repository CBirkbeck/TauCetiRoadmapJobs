# Review of ProfiniteCohomologyPartII (pull request #9165 at 3bb30fc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `8afd7be`. The change is one supplier addition, §1.7 at the end of Layer 1 (superdiagonal quotients of `Uₙ₊₁(R)` over an additive subgroup `S` with `S·S ⊆ S`); the folder is identical to the one the previous review read. I recomputed its three claims, its two specialisations and its three Checks, reopened the Tau Ceti declarations it cites, and reran the dependency check, the section check and the elaboration. All hold: accepted with no finding, one small correction carried over (the downstream consumers still do not name the roadmap §1.7 serves) and no format note. Nothing is left for a human to decide.

## C01 — The downstream consumers do not name the roadmap §1.7 serves, so a reader cannot tell why it is in Layer 1

No section of this roadmap cites §1.7, and `## Downstream consumers` (line 1927) lists only the Massey-product uses of Layers 0–10, so a reader of this README meets a lemma about multiplicatively closed subgroups that nothing here uses. Its one user is ResolutionInPositiveCharacteristicPartVI §1.1 (frames with entries in a subring through a distance), which cites ProfiniteCohomologyPartII §1.7 on its *Needs:* line (line 180 of that README at this head). One bullet in the list would say so, for example: "ResolutionInPositiveCharacteristicPartVI §1.1 uses §1.7 for frames with entries in a subring, the unit ball of an ultrametric ring among them."

## Previous findings

- The previous review had no finding. Its small correction C01 (the consumers list) is not repaired: the list at line 1927 still has its two bullets, "The homogeneous-space proof of Massey vanishing over number fields …" and "Massey products in Galois cohomology of other fields …". It is carried above and does not block.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §1.7: `G_d(S)` closed under products (finite, so a subgroup) | `ℤ/4 ⊇ {0,2}`, `0`, `ℤ/4` (`n ≤ 3`); `ℤ/6 ⊇ {0,3}`, `{0,2,4}` (`n ≤ 3`); `ℤ/8 ⊇ {0,4}`, `ℤ/9 ⊇ {0,3,6}` (`n ≤ 2`) | all products (60000 sampled pairs when `|G_d| > 300`), every `1 ≤ d ≤ n` | membership in `G_d(S)` | 0 failures in 43 `(R,S,n,d)` cases | none |
| §1.7: `(gh)_ij − g_ij − h_ij ∈ S` for `j − i ≤ d` | same cases | `Σ_{i<k<j} g_ik h_kj` mod `m` | element of `S` | 0 failures | none |
| §1.7: `g ↦ (g_{i,i+d} mod S)` onto `(R/S)^{n+1−d}`, kernel `G_{d+1}(S)` | same cases, incl. `d = n` | image size, e.g. `ℤ/6, {0,3}, n=3, d=2`: `3² = 9`; kernel as a set | `|R/S|^{n+1−d}`; `G_{d+1}(S)` enumerated, e.g. `|G₃| = 192` | equal in all 43 cases | none |
| §1.7, `S = 0` | `ℤ/4`, `n = 3` | `|G_d(0)| = 4096, 64, 4` for `d = 1, 2, 3` | `|U^{d−1}| = 4⁶, 4³, 4¹` (first `d−1` superdiagonals zero) | agree; `d = 1` is `U → Rⁿ` with kernel `U¹`, i.e. 1.3 | none |
| §1.7, `S = R` (Check 3) | `ℤ/4`, `n ≤ 3` | `|G_d(R)| = 4096` for every `d` | `(R/R)^{n+1−d}` has 1 element | trivial quotients | none |
| Check 1, first part | `S = ½ℤ ⊂ ℚ`, `g = h = e₀₁(½)e₁₂(½)`, `d = 2` | `g₀₂ = ¼`, `(gh)₀₂ = ¾` | `¾ − ¼ − ¼ = ¼ ∉ ½ℤ` | true | none |
| Check 1, second part | `e₀₁(½)`, `e₁₂(½)` in `U₃(ℚ)` | corners `0`, adjacent entries `½, 0 ∈ S` | product corner `¼ ∉ S` | true | none |
| Check 2 | `S = 2ℤ`, `g = h = e₀₁(2)e₁₂(2)` | `g₀₂ = 4`, `(gh)₀₂ = 12` | `12 − 8 = 4 ∈ 2ℤ` | true | none |
| Consumer's use: ResolutionInPositiveCharacteristicPartVI §1.1 | `S` a subring, its `d ≥ 1` | product rule for `j − i ≤ d`; closure under products and inverses | §1.7's first two clauses | covered (unital case, as that section says) | none |

- Filed text: none found.
- Change against `main`: 27 insertions to `README.md`, no deletion; no layer, item or heading removed or retitled; `Suggested.lean` unchanged. The folder does not differ from the head the previous review read. §1.7 follows 1.6, the last unit of Layer 1, before `### Examples`, in the form of the units before it; no old line cites a §1.7. Nothing changes outside the folders the pull request names as its own. No sampled target lies in the changed text or depends on it.
- Library declarations opened at the pin (3, plus 2 for the route): `TauCeti.upperUnitriangularGroup` (`UpperUnitriangular/Basic.lean`), `TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup` (`UpperUnitriangular/Nilpotent.lean`), `TauCeti.UpperUnitriangularGroup.adjacentHom` with `ker_adjacentHom` (`UpperUnitriangular/AdjacentQuotient.lean`: kernel is `superdiagonalSubgroup 2`, i.e. `U¹ = G₂(0)`), and `mul_apply_of_lt` (the route's product formula). Tau Ceti has only the `S = 0`, `d = 1` map; the pinned Mathlib has no unitriangular group.
- Cross-roadmap citations: §1.7 cites only this roadmap's 1.1 and 1.3 and Tau Ceti, so no supplier-citation table is owed. The four citations of §1.7 in ResolutionInPositiveCharacteristicPartVI (its §1.1 statement and *Needs:* line, Layer 1 Dependencies, supplier contracts) resolve at this head and describe it correctly.
- Automatic checks, rerun at this head: `depcheck: 163 roadmaps, 881 edges, 0 problem(s)`; `sections: 0 finding(s) against 8afd7be9a1db`; `lake env lean` on `Suggested.lean` exits 0 with 8 `sorry` warnings and no other message.
- Fingerprints: no unit of the folder changes fingerprint.
- Pull request text: the description lists this folder among the supplier additions ("new sections at the end of a layer; nothing else in those folders changes") and says every addition but DerivedDeRhamCohomology §0.27 is cited from the roadmap; both hold for §1.7.

Downstream use: no headline statement of this roadmap is affected (Dwyer's criteria 1.6, refined lifting in Layers 7–8, local Massey vanishing 8.4 and the `ℤ/8` triple of Layer 11 cite nothing the change alters). The one use of §1.7 is ResolutionInPositiveCharacteristicPartVI §1.1, 3 clauses: product rule for `j − i ≤ d` → §1.7 clause 2; closure under products → §1.7 clause 1; inverses → §1.7 clause 1.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups (on main); nothing shared. A search of every open head and of main for the distance-graded statement finds it only in this pull request (here, and its unital case in ResolutionInPositiveCharacteristicPartVI §1.1, which cites §1.7). The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 5 passages (the statement, the route, three Checks) compared with 1 source, HW §2, p. 4, none shared. §1.7 cites no source and derives its statement from its visible route. No layer added, removed or reordered, so the arrangement was not compared.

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
