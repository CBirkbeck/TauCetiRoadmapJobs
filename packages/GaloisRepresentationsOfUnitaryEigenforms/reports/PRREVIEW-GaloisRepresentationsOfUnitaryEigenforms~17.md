# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3429 at 62d7d92)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review, of 0 changed lines in the folder since `08d5774`, that reads the pull request's title and description against this head: accepted, with no finding, no small correction and no format note. The one small correction of the previous review is repaired: the description now names Brinon's direct proof as the route to the injectivity of Frobenius on `B_max`, as PadicPeriodRings §4.1 does. The three supplier passages changed since `08d5774` were recomputed and still support what this roadmap cites them for; the scope question for the human reviewers stands as before.

## Previous findings

- C01 (a small correction; the previous report had no finding) — repaired: the description now reads "The supplier proves Frobenius injectivity on A_max and B_max by Brinon's direct argument (Lemmas 1–3, Proposition 1 and Theorem 1)", which is what PadicPeriodRings §4.1 (lines 423–439) says.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Corrected inclusion `I^n ⊆ x^(n−1)A_max + pA_max` in PadicPeriodRings §4.1 (lines 428–434), named by the description as the "minor exponent correction" | `I = (π,p)^(p−1)A_max + xA_max` modulo `p` in `(O_C^♭/p^♭)[x]`; `p = 2`, `p = 3`; `n = pm`, `n = pm+1` | Mod `p`, `I = (π^(p−1), x)`; `π^p = p^♭ = 0`, and `2(p−1) ≥ p` for all `p ≥ 2` (`p = 2`: `π² = 0`), so `I^n` is spanned by `x^n`, `π^(p−1)x^(n−1)`. `n = pm+1` lands in `(x^(pm))`; `n = pm` contains `π^(p−1)x^(pm−1) ∉ (x^(pm))`, as `π^(p−1) ≠ 0` (valuation `(p−1)/p < 1`) | the corrected inclusion holds, the uncorrected one fails, as the supplier says; the description's sentence agrees |
| CrystallineRepresentationsAndKisinModules §7.2 (e) (line 1727), now citing §7.2 (g) instead of (c) | `T` free of finite rank over `ℤ_p`; `E = ℚ_p` in (g) | (g), lines 1790–1794: potential equivalence for `V` finite-dimensional over any `E`, no continuity; `T ⊗ ℚ_p` has finite `ℚ_p`-dimension. (c) stands under Layer 7's continuity convention, which (e) is proving | the new citation is the non-circular one; the uses of (b), (c), (g) in 10.3 here (continuous `V_{C′}`; `ℚ̄_ℓⁿ` over `E = ℚ̄_ℓ`) are unaffected |
| IdelicReciprocityCountsAndCyclotomicClassGroups §5.1, item 2 (lines 998–1002): a lattice in a class is potentially crystalline | `Y` free of finite rank over `O`; `O[1/p]` not a field (a product) | Each `1⊗y_i` is a finite `B_max`-combination of periods fixed near `1`; finitely many in all, fixed by the inverse image of one `G_L`; `O` commutes with the action, so their `O`-multiples are fixed and span `B_max⊗Y`; (g) needs no field of coefficients for the non-potential equivalence over `L` | sound as written; this roadmap's citations of that roadmap (§§1.1, 2.1, 7.1, 7.5, 9.1) are untouched |
| Conventions here (lines 106–112): the predicate of PadicPeriodRings §4.3, potential form over one finite extension, equivalence by §7.2(g) | `V = 0`; trivial `V = ℚ̄_p`; `ℚ̄_ℓⁿ` | §4.3 (lines 541–548, 558–559): `V = 0` satisfies the predicate; for `ℚ̄_p`, `D_cris = K₀⊗ℚ̄_p` and the map is tensor associativity; `ℚ̄_ℓⁿ` has dimension `n` over `E = ℚ̄_ℓ`, so (g)'s potential criterion applies | the cited sections say what the Conventions use them for at this head |

The rows for the untouched statements stand as in the previous review, of `08d5774`.

- Changed passages in the folder: none (0 lines since `08d5774`); against the base the folder differs by 43 lines (README 30, `Suggested.lean` 13, comments only), no heading, layer, declaration or *Needs:* line added or removed.
- Files changed outside the folder since `08d5774`: the READMEs of PadicPeriodRings (Brinon's exponent estimate made explicit; the Caruso reference dropped from References), CrystallineRepresentationsAndKisinModules (§7.2 (e) cites (g)) and IdelicReciprocityCountsAndCyclotomicClassGroups (§5.1), all folders the pull request owns; the diff against the base outside those folders and the family index is empty.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.1 (line 404), §4.3 (line 529, "Crystallinity by the comparison map" at line 539); CrystallineRepresentationsAndKisinModules §1.3 (line 206), §3.1 (line 575), §7.2 (line 1700; parts (b), (c), (e), (f), (g)), §7.3 (line 1805), §7.4 (line 1852). The remaining mention of Caruso, in the *Origin* of §7.2 there, carries its own full citation and does not need the dropped reference entry.
- The description against this head, sentence by sentence: none contradicted. Checked: Brinon's route with Lemmas 1–3, Proposition 1, Theorem 1, arbitrary perfect residue field and `p = 2`, and the exponent correction (PadicPeriodRings §4.1, lines 423–439); injectivity of the comparison map for every linear action, with dimension statements kept finite-dimensional and continuous (§4.3, lines 531–536, 552–556); the ramified `A_max,K`, norm comparisons and `θ_v` injectivity in §4.1 with no dependence on PadicHodgeTheory (lines 441–455); `log[ε] = μ·u` proved in CrystallineRepresentationsAndKisinModules §1.3 before §§1.4–1.5 (lines 226–241); `PotentiallyMaxAdmissible` named in the general-module lemmas (line 612); arbitrary `E ⊆ E′` in §7.2 (f); the potential criterion over any commuting coefficient field in §7.2 (g); Mathlib's `BDeRhamPlus` and `BDeRham` used directly (§1.3); the two Colmez references separated; the three changed `Suggested.lean` files differing from the base in comments only. The title describes the change. The description presents the change as a revision of roadmaps on main and names no removed section, declaration or supplier; the head removes none.
- Library: `Suggested.lean` declares nothing (a module docstring after `import Mathlib`), so there is no `#check @name` comparison and no one-tactic probe.
- Seeded sample: none of its targets lies in a changed passage (there is none); not checked again against the sources.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0).

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; nothing new is shared. The crystalline predicate is owned by PadicPeriodRings §4.3, the auxiliary `B_max` predicates and their comparison by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, both cited here; the local conditions of 1.3 are owned here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage). Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample lies wholly in untouched text and was not checked again against its sources.
- Brinon's manuscript was not opened: that its Proposition 1 displays the stronger inclusion is the supplier's statement; only the corrected inclusion and the failure of the stronger one were recomputed.
- The sibling roadmaps' own changes were read only at the sections cited here, those changed since `08d5774` and those the description names; each has its own review.
- [ShortProof] was not opened in this round: no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read in earlier rounds only at four declarations; wording elsewhere and the arrangement were not compared with it.
