# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `e63e000`. The change replaces two supplier gaps by citations: the Artin normalization of `ω_f` in 0.1 now rests on `ClassicalArithmeticCompletion` §1.14 with Tau Ceti's tame formula, and 3.8 on the new `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42. I recomputed the sign of the first on `ℚ₅` and on the unramified quadratic extension of `ℚ₂`, read the hypotheses of §R07.4.42 against 3.8 and against LLHLM23 Lemma 7.2.10, and found both correct; the previous review had no finding to repair. Accepted, with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description's table of declarations that stay open has no row for `gap:relative-monodromy-criterion`, which this README still declares against FiniteFlatGroupsAndIntegralPadicHodgeTheory

The description says of its table "These 20 stay declared", and FiniteFlatGroupsAndIntegralPadicHodgeTheory is one of the suppliers the pull request works through (it gains eleven units). The only row for this roadmap is `tame-types-unramified`, so a reader concludes that this roadmap has nothing left open against that supplier. The head still declares the relative monodromy criterion against its §R07.4.6: in 2.1 and 2.2, in the Dependencies of Layer 2 (README line 229), in 5.7, and as a contract (line 765). Add a row (`LocalGaloisDeformationRingsPartII | relative-monodromy-criterion | FiniteFlatGroupsAndIntegralPadicHodgeTheory | <reason>`), or let the sentence before the table say that it lists only the declarations that were examined.

## C02 — Six supplier gaps that this README already declared on `main` are still declared

The change did not introduce them, so they do not block:

- `tame-types-unramified`, against `PadicLocalLanglandsForGL2Qp` §4.4 (0.5, 4.3, contract at line 756);
- `deligne-lusztig-reduction`, against `ModpRepresentationsOfGL2OverLocalFields` (0.5, line 779);
- `descent-kisin-modules`, against `LocalGaloisDeformationRings` §6.9 (Layers 1, 2, 4, 5 and 7, line 772);
- `relative-monodromy-criterion`, against `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.6 (2.1, 2.2, 5.7, line 765);
- `ghls-existence`, against `LocalGaloisDeformationRings` (5.6, line 774);
- `power-invariance`, against `DeformationAndDerivedPatchingAlgebra` (6.3, line 784).

The repair for each is the one this change used for 3.8: state the statement in the supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap if it is special to it.

## N01 — The list of imports in Scope and ownership (lines 720–726) does not name the two new imports

The bullets on fundamental characters and on Breuil–Kisin material list neither the tame norm-residue formula (`ClassicalArithmeticCompletion` §1.14) nor the equality of `G_K`- and `G_{K∞}`-invariants (`FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42), which the supplier contracts now carry. A clause in each bullet would keep the two lists in step.

## Verified sound

Previous review (same head): no findings; its two small corrections and one format note concern the description and untouched lists, and stand as C01, C02 and N01 above.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 Needs and the ClassicalArithmeticCompletion contract: `ω_f(Art_K(u)) = σ₀(ū)^{−1}`, arithmetic normalization | general: `a = u`, `b = π`, `n = q − 1` in the tame formula | `v(a) = 0`, `v(b) = 1`: `c = (−1)^0 π^0 u^{−1} = u^{−1}`, exponent `(q−1)/n = 1`; symbol `≡ u^{−1}` | as stated | none |
| same, niveau 1 | `K = ℚ₅`, `u = 2`, `β^4 = −5` | Formula: `2^{−1} = 3`. Cyclotomic: `(ζ−1)^4 ≡ −5·(1-unit)`, `Art(2)ζ = ζ^3`, `(ζ^3−1)/(ζ−1) ≡ 3` | agree | none |
| same, niveau 2 | `K` unramified quadratic over `ℚ₂`, `q = 4`, `n = 3`, `u = ζ₃`, `b = 2` | Formula: `(ζ₃, 2) ≡ ζ₃^{−1} ≠ 1`. Norms of units from `K(2^{1/3})` are `U¹`, so `ζ₃` is not a norm: symbol nontrivial | agree | none |
| same, degenerate and convention | `K = ℚ₂`, `n = 1`; BHHMS23 Definition 2.3.1 (geometric) | `n = 1`: symbol `1 = ū^{−1}` in `𝔽₂`. Geometric map is the arithmetic one at `u^{−1}`: gives `σ₀(ū)`, as BHHMS23 defines `ω_{f′}` | consistent with *Conventions* | none |
| 3.8 through §R07.4.42 | `p = 3`, `ρ₁ = ρ₂ = 1` | `W = 1`; `ω ≠ 1` on every unramified `K′`, hypothesis holds; `Hom_{G_K} = Hom_{G_{K∞}} = 𝔽` | bijective | none |
| 3.8, hypothesis needed | `p` odd, `ρ₁ = 1`, `ρ₂` the extension of `1` by `ω` with Kummer class `−p` | `ρ₂^{G_K} = 0`; `ρ₂^{G_{K∞}} = 𝔽` since `p₁ ∈ K∞`; `ω` is a constituent, so not cyclotomic free | fails without it, as 3.8 says | none |
| 3.8, `p = 2` | `W` cyclotomic free, `ω = 1` | graded pieces are nontrivial characters of odd order; `K′_∞/K′` has 2-power degrees, so `W^{G_{K′_∞}} = 0 = W^{G_K}` | bijective (both zero) | none |
| §R07.4.42 setting against 3.8 | tower and field | *Conventions*: `K/ℚ_p` unramified, `p₀ = −p`, `p_n^p = p_{n−1}`. §R07.4.42: `K` unramified, `π₀ = −p`, `π_{n+1}^p = π_n`; same `K′` hypothesis as the definition in 3.7 | covers the use, every `p` | none |
| headline `crossing_prime` (unchanged) | `O = ℤ_p`, `n = 0`, `d = 1`, `u = 1`; `d = 0` | `x₀x₁ + p ∉ 𝔪²`: quotient regular of dimension 2, a domain. `d = 0`: `x₀x₁ + u` is a unit | prime; `0 < d` needed and present | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | `PadicLocalLanglandsForGL2Qp` §0.3 | this head, "0.3 Coefficient-linear duality and the residual ramification dictionary" | yes: fundamental characters at every niveau as the reduction of the Kummer character of a `(p^f−1)`-st root of a uniformiser; Teichmüller lift | text unchanged by the pull request |
| 0.1 | `LocalFieldsRamification` Layer 4 | Completed, table of former layers: Layer 4 = tame quotient, tame character | yes | |
| 0.1 | `LocalGaloisDeformationRings` §3.1 | main, "3.1 `p`-adic Hodge types and Galois types" | yes | |
| 0.1 | `ModpRepresentationsOfGL2OverLocalFields` §3.4 | main, "3.4 Tame Galois weights" | yes | |
| 0.1 | `ClassicalArithmeticCompletion` §1.14 | main, "1.14 The degree-n norm-residue symbol of a nonarchimedean local field" | yes: `(a,b) = Art_F(a)(β)/β`, arithmetic Frobenius, tame formula for `n` prime to the residue characteristic | needs `μ_n ⊆ F`; holds for `n = q − 1` |
| 0.1 | Tau Ceti `TauCeti.normResidueSymbol_eq_iff_mul_inv_pow_mem_unitFiltration_one` | `TauCeti/NumberTheory/LocalField/NormResidueSymbol/Tame.lean` at the pin | yes: same expression `((−1)^{v(a)v(b)} b^{v(a)} a^{−v(b)})^{(q−1)/n}`; `normResidueSymbol` is `artinMap K a` applied to the radical character (`Basic.lean`) | hypotheses `¬ ringChar 𝓀[K] ∣ n`, `HasEnoughRootsOfUnity K n` |
| 3.8 | `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42 | this head (supplier addition of this pull request) | yes: `H⁰(G_K, W) = H⁰(G_{K∞}, W)` and its `Hom` form | odd `p` rests on LLHLM23 Lemma 7.2.10(1); `p = 2` derived there |
| Layer 0 Dependencies | `ClassFieldTheory` Layer 7 | main | yes: absolute local Artin map, arithmetic normalization | |
| Layer 3 Dependencies | same supplier, §§R07.4.5, R07.4.39 | this head | yes (entries unchanged) | |

- Change read in full: the Needs line of 0.1, the route and Needs of 3.8, the Dependencies of Layers 0 and 3, one new Tau Ceti bullet, one new contract subsection, two gap contracts replaced. No layer, item, Check or locator is removed; the 8 layers of the merge-base README are all at the head with their titles.
- Sources: 3 locators read against the text. BHHMS23 Definition 2.3.1 with (11)–(12), printed p. 14 (BHHMS23 lines 612–648, geometric normalization at 620–621); BHHMS23, the recalled definition and Lemma 3.2.8, pp. 23–24 (lines 1094–1103); LLHLM23 Definition 7.2.9 and Lemma 7.2.10(1), (3), p. 107 (lines 4800–4824). Of the seeded sample only 0.1 lies in the changed text.
- Library: 3 Tau Ceti declarations opened at the pin: `normResidueSymbol_mul_inv_pow_mem_unitFiltration_one` and `normResidueSymbol_eq_iff_mul_inv_pow_mem_unitFiltration_one` (`NormResidueSymbol/Tame.lean`), `normResidueSymbol` (`NormResidueSymbol/Basic.lean`).
- Cross-roadmap: 9 citations of the changed lines resolved (table above). No open pull request changes this roadmap or drops an id it cites. The pull request's branch has moved on by seven commits since this head; none touches this folder, FiniteFlatGroupsAndIntegralPadicHodgeTheory or PadicLocalLanglandsForGL2Qp.
- Dependency check, run on this head: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. `ClassicalArithmeticCompletion` is on main.
- Automatic checks: the worker's run on this head reported no failure, and six gaps inherited from main (C02).
- Lean: `Suggested.lean` is unchanged since the merge base; `lake env lean` gives only the `sorry` warning at line 49, and the elaborated type of `crossing_prime` carries every binder of 5.3 (`0 < d`, the unit `u`, completeness of `O`).
- Pull-request text: title and prose read against the head. "LocalGaloisDeformationRingsPartII cites ClassicalArithmeticCompletion §1.14 and the Tau Ceti declaration … and states the one-line specialization it uses", the row "LocalGaloisDeformationRingsPartII (§R07.4.42)" and "§R07.4.42 for odd `p`" rest on a cited source: all match. The omission is C01. The description has no summary block.

Overlap check: read the scope of ModpRepresentationsOfGL2OverLocalFields, PotentialAutomorphyInfrastructurePartII, HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRings for the two objects the change touches (the third closest-roadmap list is empty); nothing shared. The Artin value of `ω_f` is derived here from `ClassicalArithmeticCompletion` §1.14, its owner; the invariants statement is owned by `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42.

Source independence: changed passages only; 5 passages compared with 2 sources (BHHMS23 pp. 14, 23–24; LLHLM23 p. 107) and the Tau Ceti module docstring, none shared beyond the hypothesis list of cyclotomic freeness, which the mathematics forces and which is on main; largest share BHHMS23 (unchanged by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 give the single- and multiple-type potentially crystalline deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2020/2023), used there with patching to bound the Gelfand–Kirillov dimension of mod `p` cohomology for `GL₂`; the gauge method is Le–Le Hung–Levin–Morra (2018, 2023). Rests on the README summary and BHHMS23.

## Not verifiable

- Kisin06 (cited in 2.1) is settled as uncertified and lies outside the changed passages.
- The seeded-sample targets other than 0.1 lie in untouched text and were not re-read against their sources in this review of the change.

## Source issues

- **Misprint** in LLHLM23 at Definition 7.2.9, p. 107: the source twists a mod-`p` representation by the inverse of what it has just called the `p`-adic cyclotomic character; it should be the inverse of its mod-`p` reduction; affects nothing.

## For the human reviewers

- none
