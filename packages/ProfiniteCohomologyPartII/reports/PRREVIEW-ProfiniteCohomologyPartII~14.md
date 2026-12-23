# Review of ProfiniteCohomologyPartII (pull request #8199 at cc88c42)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `74bd812`. Checked: the corrected sentence of §2.2 and its new Check, against the formula of §2.2, the definition of `B` in §2.1, HW (4.2) and a direct matrix computation of the conjugation action for `n = 2, …, 5` over `𝔽₂` and `𝔽₃`; the six sections that cite §2.2; the fingerprint record; and the pull request's text. The action is trivial exactly when `n = 2` and is moved by `e₂₃` for every `n ≥ 3` and every `p`, as the head now says. Accepted, with no finding, no small correction and no format note, and nothing left for a human to decide.

## Previous findings

- The previous report on this folder (at `6addf30`) had no finding, small correction or format note, so there is nothing to account for.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §2.2, new: for `n ≥ 3` the action is not trivial, `e₂₃·e₀₂ = e₀₂ − e₀₃` | `n = 3`, `p = 3`, conjugation by `e₂₃(1)` | `(1+E₂₃)(1+E₀₂)(1−E₂₃) = 1 + E₀₂ − E₀₃`; image has `(0,2)` coordinate 1, `(0,3)` coordinate 2 | formula, second case `i = l = 2`, `j = 3`: `e₀₂ − e₀₃` | agree; `e₀₃` coordinate nonzero, so not trivial | none |
| same, at `p = 2` (sign invisible) | `n = 3`, `p = 2` | image `e₀₂ + e₀₃ ≠ e₀₂` | formula `e₀₂ − e₀₃ = e₀₂ + e₀₃` | not trivial for `p = 2` too | none |
| §2.2, new: for `n = 2` the action is trivial | `n = 2`, `p = 3`, `e₀₁(t)`, `e₁₂(t)`, `t = 1, 2` | `E₀₁E₀₂ = E₀₂E₀₁ = 0`, `E₁₂E₀₂ = E₀₂E₁₂ = 0`: conjugate of `e₀₂` is `e₀₂` | formula at `(k,l) = (0,2)`: `i + 1 ≠ 0` and `i ≠ 2` for `i ∈ {0,1}`, third case | agree; trivial | none |
| trivial exactly at `n = 2` | exhaustive: `n = 2, …, 5`, `p = 2, 3`, every `e_{i,i+1}(t)`, every basis vector | conjugation by matrices: trivial only at `n = 2`; `dim B = 1, 3, 5, 7` | formula agrees in every case; `2n − 3 = 1, 3, 5, 7` | agree | none |
| §2.2, new Check (`n = 2`) | `e₀₁·e₀₂`, `e₁₂·e₀₂` | `e₀₂`, `e₀₂` by matrix product | `e₀₂`, `e₀₂` by the formula | true; tests the degenerate case of the formula | none |
| Conventions: `Z = U^{n−1}` central for `n ≥ 1` (untouched, consistent with the change) | `n = 2` | `U¹ = U^{n−1} = Z`, central in `U` | `B = U¹/U³ = Z`, so conjugation fixes `B` | consistent with the new sentence | none |
| HW (4.2), p. 12, against the formula of §2.2 | the three cases | HW: add `e_il` when `j = k`; subtract `e_kj` when `i = l`; else fixed | README: the same three cases, distance-four terms read as zero | agree | none |
| Sign of the witness from Tau Ceti | `commutatorElement_transvectionUnit_reverse` with `i, j, k = 2, 3, 0` | `[e₂₃(1), e₀₂(1)] = e₀₃(−1)` | `e₂₃e₀₂e₂₃⁻¹ = [e₂₃, e₀₂]·e₀₂ ↦ e₀₂ − e₀₃` | sign of the witness confirmed | none |
| Description: §2.3 and §§5.4–5.6 state `n ≥ 3` | README §§2.3, 5.4, 5.5, 5.6 | "For `n ≥ 3`", "for `n ≥ 3`", "for `n ≥ 3`", "Let `n ≥ 3`" | the description's sentence | agree | none |

- Filed text: none found.
- Change against `main`: `README.md` §2.2 only, 3 insertions and 1 deletion. Comparing the README at the merge base with the head: all 12 layers are kept, no heading or item is removed or retitled, and no Lean declaration changed. Outside the folder the only change is the pull request's own fingerprint record.
- Source locators checked: one, HW (4.2), p. 12 (HW lines 473–484). HW states nothing about `n = 2`, and the head does not attribute the new sentence to HW. No target of the seeded sample falls in the changed or affected text.
- Library declarations opened: `TauCeti.commutatorElement_transvectionUnit` and `TauCeti.commutatorElement_transvectionUnit_reverse`, both in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Transvection.lean` at the pin.
- Affected text: §§2.4, 5.4, 5.7, 6.1, 6.2 and 6.3 cite §2.2. Each uses the action formula, which is unchanged, and none uses the claim about non-triviality. No other sentence of the README asserts non-triviality at `n = 2`. The changed section cites no other roadmap, so no supplier-citation table is owed.
- Fingerprints: the record marks §2.2 `strengthened`, and the check reads it the same way. The section now asserts triviality at `n = 2` and restricts non-triviality to `n ≥ 3`, which is not a rewording, so the kind is right.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 91 roadmaps, 375 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 74bd81225e30`. `lake env lean` on `Suggested.lean` exits 0 with 8 `sorry` warnings and nothing else. The file is unchanged, and none of its declarations mentions the action on `B`.
- Pull request text, read sentence by sentence against the head: it says this is a correction of a roadmap on `main`; it quotes the old sentence; it says Layer 2 runs over `n ≥ 2` and that `B = 𝔽_p` at `n = 2` (§2.1); it names the third case for both generators, the new Check and the `strengthened` record; and it says `Suggested.lean` is unchanged. All of this agrees with the head. Personal mathematics: none of the cited authors (Harpaz, Wittenberg, Michailov, Moravec, Dwyer, Milne) is the pull request's author.

Downstream use: no headline statement is affected. Dwyer's dictionary (1.5–1.6), refined lifting with local Massey vanishing (7.8, 8.3, 8.4) and the `ℤ/8` triple (11.10) do not use Layers 2–6, as the Summary states, and the `*Needs:*` lines of Layers 7–11 confirm it.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups on `main`, and the open heads carrying ProfiniteCohomology, ArithmeticGaloisDuality and SeveriBrauerVarietiesAndMerkurjevSuslin. No roadmap but this one defines `B = U¹/U³` or the action of `A` on it, so nothing is shared.

Source independence: changed passages only; 2 passages (the new sentence and the new Check) compared with 1 source, HW (4.2), p. 12, with no wording shared; largest share HW, 36 of 40 parenthesised locators; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019; Duke 2023) use for Massey vanishing over number fields. Layer 1 is Dwyer's (1975) criterion, and Layers 2–6 are the finite group theory of HW §4, resting on Michailov and Moravec. This rests on the README's Summary and References and on HW §4.

Scope: mainstream mathematics — the change is a correction and adds no target; the headline targets are carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (journal reference verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), as cited.

## Filed text

Filed text: none found.

## Not verifiable

- None bearing on the change. Dwyer, Theorem 2.4, remains settled as cited by its locator alone; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
