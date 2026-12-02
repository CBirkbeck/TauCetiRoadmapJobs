# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3429 at f7cdf3f)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the six lines changed since `08d5774`: the sentence of 5.1 (2) that a lattice in a class is potentially crystalline now carries its argument for every `ℤ_p`-algebra `O`, and the argument is correct and matches what CrystallineRepresentationsAndKisinModules §7.2 (g) states at this head. Both small corrections of the previous review are repaired, and the description now agrees with the head. Accepted, with no finding, no small correction and one format note carried over; the scope of the family's main source is left to the human reviewers.

## N01 — Untouched text: README, 3.1 and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 (line 648) and the group of allowed local cocycles in the table of symbols (line 124) and in the inequality of the overview (line 29). Another letter for the groups would remove the clash.

## Previous findings

- The previous review, of `08d5774`, had no finding (no R-numbered remark).
- C01 — repaired: the description now reads "The supplier proves Frobenius injectivity on A_max and B_max by Brinon's direct argument (Lemmas 1–3, Proposition 1 and Theorem 1)", as PadicPeriodRings §4.1 does.
- C02 — repaired: 5.1 (2) now argues from "the finite `O`-basis", applies §7.2 (g) "over `L`", and says "this uses finite generation over `O`, without requiring `O[1/p]` to be a field".
- N01 — not repaired, in untouched text; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 5.1 (2), added argument: finitely many near-`1` periods express the basis, one `G_L` fixes them, `O`-multiples span | `O = ℤ_p[x]`, `Y = O·e`, `Γ` acting by a ramified `η` of finite order, `L` cut out by `η` | `1 ⊗ e` fixed by `G_L`; `(1 ⊗ x^k)(1 ⊗ e)` fixed by `G_L`; these span `B_max ⊗ Y`; `MaxAdmissible` over `L` | true; `O[1/p]` not a field, argument unaffected |
| The same | `O = ℤ_p × ℤ_p`; `O = 𝔽_p`; `O = 0` | rank-`r` basis gives `r` vectors, finitely many periods; `B_max ⊗ Y = 0` in the last two, rational representation `0`, comparison map `0 → 0` | true in all |
| The same, negative control on the hypothesis used | `Y = ⊕_n ℤ_p(η_n)`, conductors of `η_n` unbounded (infinite rank, not a lattice) | each `1 ⊗ e_n` fixed near `1`, spanning holds; no `G_L` fixes all | fails without finite rank; excluded by definition (1), agrees with supplier §3.1 line 607 |
| "admissible along the supremum of `F` and the filter of neighbourhoods of `1`" gives near-`1` periods | filter supremum | a set lies in `F ⊔ N` iff it lies in both, so `Fix_{F⊔N} ⊆ Fix_N`; spanning passes to `Fix_N` | the argument's first step holds |
| Citation "comparison criterion of CrystallineRepresentationsAndKisinModules §7.2 (g) over `L`" | §7.2 (g) at this head (lines 1781–1789) | stated for any rational representation of `(Γ, j)`: comparison map iso ⇔ `MaxAdmissible`; no finite dimension, continuity or field; `B_max ⊗ Y = B_max ⊗ Y[1/p]` | supplier states exactly what is used |
| Supplier §7.2 (e) proof, changed to cite 7.2 (g); consumed by 11.2 here | `T` finite free over `ℤ_p`, `PotentiallyMaxAdmissible` | (g): finite dimension over `E = ℚ_p` gives one `G_L`; then continuity as before | consistent with 11.2's citation |
| PadicPeriodRings §4.1, inclusion `I^n ⊆ x^(n−1)A_max + pA_max` (changed, outside the folder) | `p = 2, 3`; `n = pm + 1` | mod `p`: `I = (π^(p−1), x)`, `π^p = px = 0`, `2(p−1) ≥ p`, so monomials `π^(a(p−1))x^b` vanish for `a ≥ 2`; `b ≥ n − 1 = pm` | holds, including `p = 2` |

The rows of the previous review for untouched statements stand as in that review, of `08d5774`.

- Folder: 6 lines changed since `08d5774` (5 added, 1 removed), all in 5.1 (2) of the README; no heading, layer or Lean declaration changed.
- Supplier text read at this head: CrystallineRepresentationsAndKisinModules §3.1 (lines 578–615), §7.2 (e) and (g) (lines 1723–1795); PadicPeriodRings §4.1 (changed lines 425–437) and its References.
- Cross-roadmap citations in the changed passage resolved: 1 (CrystallineRepresentationsAndKisinModules §7.2 (g)).
- Seeded sample: none of the fifteen targets falls in the changed passage; 5.2 depends on 5.1 only through definitions the change leaves as they were.
- Lean: `Suggested.lean` declares nothing (its docstring names the headlines as not statable); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in the sibling folders and the family index that are the pull request's own; the command for other changes prints nothing.
- Title and description read against the head: no sentence contradicted; the change to this folder is covered by "Repair downstream conventions, citations and comments"; the order with the other open revision of the family is stated.

Overlap check: read CrystallineRepresentationsAndKisinModules (§§3.1, 7.2), PadicPeriodRings (§4.1), and the scope of GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review; nothing shared. The crystalline predicate is PadicPeriodRings §4.3's and the auxiliary admissibility is CrystallineRepresentationsAndKisinModules §3.1's; this roadmap cites both and owns neither. The other open revision of the family conflicts in the family index and a sibling's Lean file, not in this folder, and the description states the order.

Source independence: changed passages only; 1 passage compared with 0 sources (the added argument cites a supplier roadmap, no external source; compared with the supplier's §7.2 (g), which is worded differently); largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states one divisibility of local Tate duality for Bloch–Kato crystalline cocycles; 10.2–10.7 adapt Kolyvagin's method for Gauss sums and Voronoi's congruence to class groups of cyclotomic CM fields; Layer 11 relates the counts to the Greenberg–Wiles formula. Rests on the README.

## Not verifiable

- The source locators of the fifteen sampled targets were not opened: none lies in the changed passage.
- Brinon's manuscript was not opened: the inclusion in PadicPeriodRings §4.1 was recomputed from the supplier's own text, and what the manuscript displays was not compared.
- [ShortProof] was not opened this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; the changed passage cites no external source.
