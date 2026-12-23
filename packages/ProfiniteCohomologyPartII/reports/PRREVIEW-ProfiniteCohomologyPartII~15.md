# Review of ProfiniteCohomologyPartII (pull request #8199 at cc88c42)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `74bd812`. Checked: the corrected last sentence of §2.2 and its new Check, against the action formula of §2.2, the definition of `B` in §2.1, HW (4.2), the two Tau Ceti commutator formulas the section needs, and a direct matrix computation of the conjugation action for `n = 2, …, 5` over `𝔽₂`, `𝔽₃` and `𝔽₅`; the sections that cite §2.2; the fingerprint record; and the pull request's text. The action on `B` is trivial exactly when `n = 2` and is moved by `e₂₃` for every `n ≥ 3` and every `p`, as the head now says. Accepted, with no finding, no small correction and no format note, and nothing left for a human to decide.

## Previous findings

- The previous report on this folder read this same head and had no finding, small correction or format note; there is nothing to account for.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §2.2, new: for `n ≥ 3` the action is not trivial, `e₂₃·e₀₂ = e₀₂ − e₀₃` | `n = 3`, `p = 3`, conjugation by `1 + E₂₃` | `(1+E₂₃)(1+E₀₂)(1−E₂₃) = 1 + E₀₂ − E₀₃`: coordinates `(0,2) ↦ 1`, `(0,3) ↦ 2` | formula, second case `i = l = 2`, `j = 3`: `e₀₂ − e₀₃`, distance `3 < 4` so kept | agree; not trivial | none |
| same witness where the sign is invisible | `n = 3`, `p = 2` | image `e₀₂ + e₀₃ ≠ e₀₂` | formula `e₀₂ − e₀₃ = e₀₂ + e₀₃` | not trivial at `p = 2` either | none |
| witness exists for every `n ≥ 3` | index `3 ≤ n`; `e₀₂`, `e₀₃` of distance 2, 3 | both are basis vectors of `B` as soon as `n ≥ 3` | at `n = 2` the index 3 is out of range and `e₂₃` is no generator | the bound `n ≥ 3` is exact | none |
| §2.2, new: for `n = 2` the action is trivial | `n = 2`, `p = 2, 3, 5`, `e₀₁(t)`, `e₁₂(t)`, all `t ≠ 0` | `E₀₁E₀₂ = E₀₂E₀₁ = E₁₂E₀₂ = E₀₂E₁₂ = 0`: conjugate of `e₀₂` is `e₀₂` | formula at `(k,l) = (0,2)`: `i + 1 ∈ {1,2} ≠ 0`, `i ∈ {0,1} ≠ 2`: third case | agree; trivial | none |
| trivial exactly at `n = 2`; formula of §2.2 | `n = 2,…,5`, `p = 2, 3, 5`, every adjacent generator and parameter, every basis vector | by matrix conjugation: trivial only at `n = 2`; `dim B = 1, 3, 5, 7` | formula: 0 mismatches in all 12 cases; `2n − 3 = 1, 3, 5, 7` | agree | none |
| §2.2, new Check (`n = 2`) | `e₀₁·e₀₂`, `e₁₂·e₀₂` | `e₀₂`, `e₀₂` by matrix product | `e₀₂`, `e₀₂` by the formula; `B = 𝔽_p` by the first Check of §2.1 | true; tests the degenerate case | none |
| sign of the witness from the cited Tau Ceti formula | `commutatorElement_transvectionUnit_reverse`, `(i, j, k) = (2, 3, 0)`, `c = d = 1` | `⁅e₂₃(1), e₀₂(1)⁆ = e₀₃(−1)` | `e₂₃ e₀₂ e₂₃⁻¹ = ⁅e₂₃, e₀₂⁆ e₀₂ ↦ e₀₂ − e₀₃` | minus sign confirmed | none |
| HW (4.2) against the formula of §2.2 (unchanged) | the three cases | HW: add `e_il` when `j = k`; subtract `e_kj` when `i = l`; else fixed | README: the same three cases, with distance-four terms read as zero | agree | none |
| §2.1 (sampled, untouched): `B = U¹/U³`, basis of distance 2 or 3 | `n = 2, 3` | HW §4: `B = U¹/[U¹,U¹] = U¹/U³`, basis `2 ≤ j − i ≤ 3` | README: dimension `2n − 3 = 1, 3`; computed 1, 3 | agree | none |

- Filed text: none found.
- Change against `main`: `README.md` §2.2 only, 3 insertions and 1 deletion. All 12 layers of the README at the merge base are kept, no heading or item is removed or retitled, no Lean declaration changes. Outside the folder the only change is the pull request's own fingerprint record.
- Source locators checked: HW (4.2) and the definition of `B` in HW §4 (HW lines 473–484, on the twelfth page of the arXiv file). HW says nothing about `n = 2`, and the head does not attribute the new sentence to HW. Of the seeded sample only §2.1 touches the change; the other sampled targets lie in untouched, unaffected text.
- Library declarations opened: `TauCeti.commutatorElement_transvectionUnit` and `TauCeti.commutatorElement_transvectionUnit_reverse`, both in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Transvection.lean` at the pin.
- Affected text: §§2.3, 2.4, 5.4, 5.7, 6.1, 6.2 and 6.3 list §2.2 in their needs or cite it. Each uses the action formula, which is unchanged; none uses non-triviality. No other sentence of the README asserts non-triviality of this action at `n = 2`. The changed section cites no other roadmap, so no supplier-citation table is owed.
- Fingerprints: the record marks §2.2 `strengthened` and the check reads it so. The section now also asserts triviality at `n = 2`, which is more than a rewording, so the kind is right.
- Automatic checks, rerun at this head: dependency check `depcheck: 93 roadmaps, 391 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s) against 74bd81225e30`; `lake env lean` on `Suggested.lean` exits 0 with 8 `sorry` warnings and nothing else (the file is unchanged, and none of its declarations mentions the action on `B`).
- Pull request text against the head: it says this corrects a roadmap on `main`, quotes the old sentence, says Layer 2 runs over `n ≥ 2` with `B = 𝔽_p` at `n = 2`, names the third case for both generators, the new Check and the `strengthened` record, and says `Suggested.lean` is unchanged; §2.3 and §§5.4–5.6 do state `n ≥ 3`. All agree with the head. None of the cited authors is the pull request's author.

Downstream use: no headline statement is affected; the statements the roadmap is for (Dwyer's dictionary of Layer 1, refined lifting and local Massey vanishing of Layers 7–8, the `ℤ/8` triple of Layer 11) do not use the sentence the change corrects.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality, InverseGaloisAndArithmeticFundamentalGroups and SeveriBrauerVarietiesAndMerkurjevSuslin; nothing shared (no other roadmap defines `B = U¹/U³` or the action of `A` on it).

Source independence: changed passages only; 2 passages (the new sentence and the new Check) compared with 1 source, HW at (4.2), none shared; largest share HW; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion; Layers 2–6 are the finite group theory of HW §4. Rests on the README's Summary and References and on HW §4.

Scope: mainstream mathematics — the change is a correction and adds no target; the headline targets are carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (journal reference verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), as cited.

## Filed text

Filed text: none found.

## Not verifiable

- None bearing on the change. Dwyer, Theorem 2.4, is cited by its locator alone; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
