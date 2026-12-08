# Review of WeightedResolutionCharacteristicZero (pull request #4797 at 0d1dae2)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the ten README lines changed since `4918aad`: the three small corrections of the previous review are all repaired, each repair is mathematically correct and introduces no new problem, and no statement of `Suggested.lean` changed. The title and description were read against this head: one sentence of the description states the finiteness of the values of the invariant without the quasi-compactness the README requires, which is the single small correction. There are no findings, no format notes, and nothing for the human reviewers to decide.

## C01 — The description states finiteness of the values of the invariant with no quasi-compactness

The second paragraph of the description says that, for a coherent ideal "on a smooth scheme or smooth Deligne–Mumford stack", the roadmap proves "that the invariant is upper semicontinuous, takes finitely many values and is unchanged by smooth morphisms". On a smooth scheme that is not quasi-compact the middle claim fails: on `⊔_{n≥1} 𝔸¹_k` with the ideal `(xⁿ)` on the `n`-th copy the invariant takes the values `(n)` for every `n`. The README says it correctly ("takes finitely many values when `Y` is quasi-compact", Summary; 3.3), `finite_setOf_maximal_admissible_inv` carries `CompactSpace Y`, and the description's own summary block has "assuming quasi-compactness only where the invariant is maximised". Write "takes finitely many values on a quasi-compact scheme or a stack of finite type".

## Previous findings

The previous review had no findings (P1 or P2); its three small corrections are accounted for here.

- C01 — repaired: Downstream consumers now reads "A proposed WeightedBlowUpsPartII, the Part II on destackification that WeightedBlowUps places outside its own scope", and the description "a proposed WeightedBlowUpsPartII would destackify its output".
- C02 — repaired: 3.1 reads "`inv_I(p) ∈ Γ_{dim 𝒪_{Y,p}}` with `b`-sequence"; the route of 3.4 reads "on an affine neighbourhood of `p`, of dimension `m`, … the successor `α⁺` of `inv_I(p)` in the well-ordered `Γ̄_m`".
- C03 — repaired: the exchange item of 2.2 reads "replacing one `x_i` by `x_i + Σ_{j ≠ i, a_j ≤ a_i} λ_{ij}x_j` does not change `J`".

## Verified sound

| Statement | Instances tried | Source / README side | Computed / Lean side | Result |
|---|---|---|---|---|
| 2.2 exchange, second clause (changed) | `a₁ = a₂`, `x₁ ↦ x₁ + λx₂` alone; `a₁ < a₂`, `x₂ ↦ x₂ + λx₁`; `x₁ ↦ x₁ + x₂` with `a₂ > a₁` (excluded) | Quek, Remark 3.5: triangular substitution `x′_i = x_i + Σ_{j<i} λ_{i,j}x_j`, equality of the two minima | `a_i·v(x′_i) ≥ min(a_i v(x_i), a_j v(x_j)) ≥ J`, inverse likewise: equal. Excluded: `(x²,y³)`, `v(x)=v(y)=1`, `v(x+y)=5`: `2 ≠ 3` | holds |
| 3.1 `inv_I(p) ∈ Γ_{dim 𝒪_{Y,p}}` (changed) | closed point of `𝔸²` (cusp, `(2,3)`, `k = 2 ≤ 2`); generic point of `V(x)` for `(x²)` (`(2)`, dim 1); generic point of `Y` | 3.1 first item: `1 ≤ k ≤ dim 𝒪_{Y,p}`; 0.2: `Γ_n` for `n ≥ 1`, sequences of length `≤ n` | at a generic point the local ring is a field, `I_p ∈ {0, 𝒪}`, values `()`, `(0)`, no `Γ₀` needed; `⊔_m 𝔸^m`: statement no longer mentions `dim Y` | holds |
| 3.4 route, fourth item (changed) | cusp at origin, `m = 2`: `α = (2,3)`; `⊔_m 𝔸^m_k`; `I_p` zero or unit (excluded by hypothesis) | 0.2: `Γ̄_m` well-ordered, top `()`; 3.3: `{inv ≥ α}` closed | affine smooth neighbourhood is of finite type, `m < ∞`; values at its points lie in `Γ_{dim 𝒪_q} ∪ {(0),()} ⊆ Γ̄_m`; `inv_I(p) ≠ ()`, so `α⁺` exists; `{inv > α} = {inv ≥ α⁺}` on it | holds |
| Downstream consumers, WeightedBlowUpsPartII (changed) | name searched | Scope and ownership: "a proposed WeightedBlowUpsPartII" | 0 on main, 0 in merge order, 0 open heads, 0 occurrences in WeightedBlowUps README at its open head (it says "a Part II of this roadmap") | consistent |
| `finite_setOf_maximal_admissible_inv` (touched by C01) | cusp; `⊔_n 𝔸¹` with `(xⁿ)` | README 3.3: finitely many values when `Y` is quasi-compact | values `{(2,3),(1)}`; without `CompactSpace Y` the values `(n)`, infinitely many | holds; description sentence lacks the hypothesis |

The rows for the untouched statements stand as in the previous review, of `4918aad`.

- Source locators checked against the text: 1 in the changed passages (Quek 2022, Remark 3.5, quek2022 line 698–703: the substitution is triangular in `j < i`, which the README's one-parameter form with `a_j ≤ a_i` contains). The other sampled targets fall outside the changed passages and stand as verified at `4918aad`.
- Library declarations opened: none new; the diff changes no library citation and no Lean statement.
- Cross-roadmap citations resolved for the changed passages: WeightedBlowUps at its open head (§§4.7, 6.2, 6.5 present; a Part II on destackification is announced there in prose, under no roadmap name); ResolutionOfSingularitiesCharacteristicZero, SchemeAndStackFoundations, StackPointsAndResidualGerbes, VirtualFundamentalClass are on main.
- Pull request text: title and description read against the head. The summary block agrees with the README (proposed Part II, quasi-compactness where the invariant is maximised, the five suppliers' roles); the list of what `Suggested.lean` states matches its six theorems; one sentence of the prose is C01.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else; the file is byte-identical to the one read at `4918aad`, so the binder comparison and the one-tactic probes of that review stand.

Overlap check: read WeightedBlowUps, VirtualFundamentalClassPartII, ResolutionOfSingularitiesCharacteristicZero, StackPointsAndResidualGerbes; unchanged from the previous review: centres, reduced centres and weighted blow-ups are owned by WeightedBlowUps and cited (§§5.1, 6.5, 4.7); derivative ideals and the stalk order by ResolutionOfSingularitiesCharacteristicZero (§§1.2, 2.15, 4.1); closed substacks and their ideals by StackPointsAndResidualGerbes (§0.4); nothing shared with VirtualFundamentalClassPartII. The diff adds no object.

Source independence: changed passages only: 3 passages compared with 2 sources (Quek 2022, Remark 3.5; ATW 2024, Theorem 5.3.1 and §5.1), none shared; largest share abramovich-temkin-wlodarczyk2024, about 54 of about 110 locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared at `4918aad`: independent.

Research link: The headline targets are Theorems 1.2.2, 5.3.1, 6.2.1 and 8.1.1 of Abramovich–Temkin–Włodarczyk 2024, found independently by McQuillan 2020, and the trivial-logarithmic case of Quek 2022, Theorem 6.5, on which logarithmic weighted resolution (Quek 2022; Abramovich–Quek 2024) builds; README Summary and Downstream consumers, and abramovich-temkin-wlodarczyk2024.

## Not verifiable

- The description's sentence on AI assistance (the number of review and red-team rounds on the board) is outside what the folder or the head can confirm.

Automatic checks set aside as false positives: the citation resolver reported `Stacks.points.atlasOpenSurjective` as found nowhere; it is the proposed member `.atlasOpenSurjective` of `Stacks.points` in SchemeAndStackFoundations §1.20, as in the previous review.

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), p. 1559: the source writes the pulled-back step as a fibre product over `Y` with the blown-up stack `Y₁`; it should be the base change along `Y′ → Y`; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), p. 1574, and Theorem 1.2.5 (3), p. 1560: the source normalises with `b_j!`; it should be `(b_j − 1)!`, as its own recursion after Remark 5.1.2 and its §7.1 use; affects a stated result (as printed, `a₁ ≤ a₂` fails for `x⁵ + x³y³ + y⁸`).

## For the human reviewers

- none
