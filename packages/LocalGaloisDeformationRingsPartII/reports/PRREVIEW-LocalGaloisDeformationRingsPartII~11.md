# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `25bb393`, with the title and description read against this head. Both small corrections of the previous report are repaired: the route of 4.4 now counts the crystalline invariants of the induced lift over `K ⊗_{ℚ_p} E`, and the scope paragraph says how 4.4 relates to the general crystalline-lift criterion of `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2; I recomputed both. No finding remains. One small correction, on the description, does not block, and nothing is left for a human to decide.

## C01 — The description does not say that the scope paragraph now assigns the general crystalline-lift equivalence to `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2

The description's note "LocalGaloisDeformationRingsPartII beyond its citations" lists the changes to 1.1, 4.4, 5.6, 6.3 and the list of imports, and stops there. The head also adds a sentence of ownership to Scope and ownership (line 724): the equivalence for every continuous `ρ` and `p > 2`, with nonsplit extensions and nonregular weights, is `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2, and 4.4 is its existence direction in the semisimple 1-deep tame case. That roadmap is named nowhere in the description, so a reader of the description meets the new 4.4 as a target owned here without qualification and does not learn that a roadmap outside this pull request is named as the owner of the general statement.

One sentence at the end of that note would do, for instance: "Its Scope and ownership says that the equivalence between membership in the Buzzard–Diamond–Jarvis set and a crystalline lift, for every continuous `ρ` and `p > 2`, is HilbertModularVarietiesAndShimuraCurvesPartII §0.2, and that §4.4 is its existence direction in the semisimple tame case, stated here because §5.6 needs it and that roadmap consumes this one."

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — repaired: the scope paragraph reads "The equivalence, for every continuous `ρ` … is `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2; 4.4 is its existence direction … stated here because 5.6 needs it and that roadmap consumes this one."
- C02 — repaired: 4.4 reads "those of the character under `G_{K₂}`, free of rank one over `K₂ ⊗_{ℚ_p} E` and so of rank `2` over `K ⊗_{ℚ_p} E`."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.4 invariants of the induced lift | `f=1`, `K=ℚ_p`, `K₂=ℚ_{p²}`, `E=K₂` | `K₂⊗E ≅ E×E`, `ℚ_p`-dimension `4`; `K⊗E=E`, rank `2`; required `dim_K = 2[E:ℚ_p] = 4` | crystalline; wording now right | none |
| 4.4 invariants, general `E` | `[K₂:K]=2`, `E ⊇ K₂` | rank one over `K₂⊗E` = rank `[K₂:K]=2` over `K⊗E`; `dim_K = 2[E:ℚ_p] = dim_{ℚ_p} r` | as stated | none |
| Scope sentence against §0.2, weights | `f=1`, `p=17`, `F(5,0)`: `σ_{t,s}` with `t=0`, `s=5` | §0.2: lift of `ρ` with weights `{t, t+s+1}={0,6}`, `HT(ε)=+1`; 4.4: `{a+1,b}={6,0}` | same weights, same input (no dual) | none |
| Scope sentence, "existence direction … semisimple" | très ramifiée extension of `1` by `ω`, `K=ℚ_p` | §0.2: `W(ρ)={Sym^{p−1}}`, nonsplit and `a−b=p−1`; 4.4 requires semisimple and `a−b ≤ p−2`: not covered | 4.4 is a proper special case, as said | none |
| Scope sentence, "that roadmap consumes this one" | README line 720; §0.2 *Needs* on main | it consumes 6.1–6.3, 7.2–7.3, 7.5; §0.2 needs this roadmap's Layer 0 | citing §0.2 from 4.4 would be a cycle; naming it in scope is not a supplier edge | none |
| headline `crossing_prime` | unchanged file | elaborates; one `sorry` warning at line 49 | as before | none |

The rows of the previous review for untouched statements stand as in the previous review, of `25bb393`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | `ModpRepresentationsOfGL2OverLocalFields` §§3.1, 3.4 | main and this head | yes (unchanged since `25bb393`) | |
| 4.4 | `PadicLocalLanglandsForGL2Qp` §§0.2, 0.3 | main and this head | yes (unchanged) | |
| 4.4 | `LocalGaloisDeformationRings` §8.20 | this head | yes (unchanged) | |
| Scope and ownership | `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2 | main | yes: "for every continuous ρ over unramified K and p>2", equivalence with a crystalline lift of `ρ` of weights `{t_j, t_j+s_j+1}`, nonsplit and nonregular included | an ownership statement, not a supplier citation |
| Scope and ownership | `LocalGaloisDeformationRings` §6.9 | main | yes (unchanged) | |

- Change read in full: the one sentence changed in 4.4 (line 405) and the sentence added to Scope and ownership (line 724). No heading, layer, statement or Lean declaration changed.
- Sources: 1 locator re-read, GHLS17 Lemma 2.1.12, pp. 12–13 (GHLS17 lines 591–613), beside the changed sentence of 4.4. None of the seeded-sample targets lies in the changed passages.
- Library: `TauCeti.normResidueSymbol_eq_iff_mul_inv_pow_mem_unitFiltration_one`, named in the description, is at the pin in `TauCeti/NumberTheory/LocalField/NormResidueSymbol/Tame.lean`.
- Cross-roadmap: 5 rows resolved (table above); `ClassicalArithmeticCompletion` §1.14 is on main.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the README has no gap token and no "must provide" contract.
- Lean: `Suggested.lean` is unchanged; `lake env lean` gives the `sorry` warning at line 49 only.
- Pull-request text, read whole: the title's 52 is 35 + 2 + 4 + 6 + 4 + 1; the table of new units has 35 units in 12 suppliers, and its rows for this roadmap (§R07.4.42, §4.12, §§6.36, 6.37, 8.20, §5.7, §1.17) are each cited in the README; 24 README files and five `Suggested.lean` files change, as stated; the README cites `ClassicalArithmeticCompletion` §1.14 with the Tau Ceti declaration (0.1, the Dependencies of Layer 0, the contracts); the notes on 1.1, 4.4, 5.6, 6.3 and on the two declarations answered in another supplier agree with the head. The description has no summary block. One omission: C01.

Overlap check: read the scope of HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, ModpRepresentationsOfGL2OverLocalFields and LocalGaloisDeformationRings; one shared subject, crystalline lifts in Serre weights: the general equivalence is owned by `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2, a consumer of this roadmap, and its semisimple tame existence case is stated here in 4.4, which the scope paragraph now says. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 passages compared with 1 source (GHLS17 pp. 12–13; the scope sentence has no source), none shared; largest share BHHMS23 (unchanged by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 give the single- and multiple-type potentially crystalline deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2020/2023), used there with patching to bound the Gelfand–Kirillov dimension of mod `p` cohomology for `GL₂`; the gauge method is Le–Le Hung–Levin–Morra (2018, 2023). Rests on the README summary and BHHMS23.

## Not verifiable

- Kisin06 (cited in 2.1) is settled as uncertified; the change does not touch what it is cited for.
- The sources of `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2 (EGS15, GK14, BDJ10) were not read: the scope sentence refers to that section as it is stated on main.
- The seeded-sample targets, all outside the changed text, were not re-read against their sources.

## Source issues

- none

## For the human reviewers

- none
