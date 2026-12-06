# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 248 changed lines since `c5393aa`. The two new statements are correct as stated, and the suppliers they cite say what is used: 10.4 (c), which obtains the conclusion of 5.3 for complex abelian varieties from the Appell–Humbert theorem, and 10.10 (c), which obtains trivial inertia from proper and smooth base change. The citations that moved from Layer 7 of CrystallineRepresentationsAndKisinModules to its §§3.1, 3.4, 3.5 and 3.7 match what 9.7 and 10.11 use, read against that roadmap at this head. The README on `main` is kept as a record: no layer, section or lettered statement is removed. The verdict is accepted, with one small correction (the description leaves out two changes to this folder) and no format notes; the human reviewers have one fact to weigh, about what the description says of another folder of the pull request.

## C01 — The description does not mention two changes to this roadmap

The description names the new statements 10.4 (c) and 10.10 (c). It does not say that the hypothesis of 9.1 now states that `A` is a valuation ring of `Ω` itself, "its fraction field is `Ω`" (line 1860). 9.1 (b) needs this hypothesis. Take `A = ℤ_(p) ⊂ ℚ` for an odd prime `p`, `R = ℤ[1/2]` and `Y = Spec ℤ[1/2, i]`. Every automorphism of `Ω` stabilises `A` and fixes its residue field, so complex conjugation would lie in the "inertia group". Yet it swaps the two points of `Y_Ω`, so it acts nontrivially on `V⁰(Y) = ℚ_ℓ²`. The description also does not say that 10.4 has a new title, "…, the exponential and theta coordinates". One sentence would cover both: "AbelianSchemesWithThetaStructuresAndTheirCohomology: 9.1 now states that `A` is a valuation ring of `Ω`, as its Origin already said; 10.4 is retitled for its new statement (c)."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 10.4 (c), signs | `ℤ + iℤ`, `H(z, w) = z w̄`, `B(u, v) = π v ū` | `E(1, i) = −1`; `E_B(1, i) = +1 = −E(1, i)`; `E_B(1, i·1) = 1 = H(1, 1)` | `E_B = −E` and positivity as stated |
| 10.4 (c), semicharacter | same lattice, `l = 1`, `m = i` | `exp(πi E_B(i, 1)) = e^{−πi} = −1`; `(−1)^{E(1, i)} = −1` | rule of 1.1 equals rule of §A5.3 |
| 10.4 (c), factor of automorphy | `B(l, z) = π H(z, l)`, `B(l, l) = π H(l, l)` | 1.1's `χ(l)exp(B(l,z) + B(l,l)/2)` equals §A5.3's `α(λ)exp(πH(z,λ) + πH(λ,λ)/2)` when `χ = α` on `Λ` | equal |
| 10.4 (c), other uniformisations | `e = exp∘F`, `exp = e∘G` | `G∘F − 1` is linear with image in the discrete `L`, so it is `0`; `E_{B(F·,F·)}(u, iu) = E_B(Fu, iFu) > 0` | `F` an isomorphism, type `(B(F·,F·), χ∘F)` positive |
| 10.10 (c), degenerate and negative cases | `n = 0`; `𝔸¹ ∖ {0, p}` over `ℤ_(p)`; a nodal degeneration; `ℓ = p` with an ordinary elliptic curve | `π₀` agrees in all three fibres; `H¹` rank 2 against 1; rank 2 against 1; `#H¹(·, ℤ/p)` is `p²` against `≤ p` | properness, smoothness and `ℓ ∈ A^×` are each needed and assumed |
| 10.10 (c), passage to `ℤ/ℓ^m` | `m = 1 → 2` via `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` | restriction and pull-back commute with `δ`; outer maps are bijective (8.5 (d) (i), 8.6 (c)), so the middle is too | holds for every `m` |
| 10.10 (c), inertia | `g` stabilises `A`, identity on `k` | `g^*` commutes with restriction to `Y_k` (bijective, `g^* = 1` there), so `g^* = 1` on `Y_A`, then on `Y_Ω` | trivial on each `ℤ/ℓ^m`, hence on `ℚ_ℓ` (8.3 (b)) |
| 9.1 (hypothesis "valuation ring of `Ω`") | `A = ℤ_(p) ⊂ ℚ`, `Y = Spec ℤ[1/2, i]` | conjugation stabilises `A` and fixes `𝔽_p` but swaps the two points of `Y_Ω` on `V⁰ = ℚ_ℓ²` | the sharpened hypothesis is necessary; consumers use places of `Ω` |
| Conventions, `Vⁿ` | CohomologyOfFunctorsOnTestRings §3.4 and §8.3 (b) at this head | `ℚ_ℓ ⊗ Hⁿ(Y_Ω|_Test, ℤ_ℓ)` on both sides; for proper `Y`, `Hⁿ_ét(Y_Ω, ℚ_ℓ)`, Galois-compatibly | same object |
| 10.11, convention witness | cyclotomic character | Crystalline §3.4 (d): jump `−1`, weight `+1` there; 10.11 (c): `ℂ_ℓ(1) = ℂ_ℓ(−h)` with `h = −1`, weight `−1` | agrees with the Summary's "weight `−1`" |
| 10.11, moved citations | old §7.2 (a), (b), (d), (f), (g), §7.3 (b)–(d), §7.4 (b), (c) | new §3.5 (c), (d), (f), §3.1 (b), (a), §3.4 (h), (i), (j), §3.7 (g), (h): each read; each states what the route uses | resolved |
| 9.7 (c), new supplier §3.7 | `d_k = 2` | `β_{g², 2f} = β_{g,f}²` (§3.7 (b)); the `F_i` intertwine `β` (§3.7 (c)) | Needs entry is right |
| 5.3, In standard terms | against 10.4 (c) | same `B(u, v) = πH(v, u)`, `χ = α` on `Λ`; no class hypothesis | consistent; no dependency |
| 9.8 (seeded; inputs changed) | Deligne 1969, Thm 4.9 | the theorem is the congruence formula, traced to Eichler, in §4 | supports the citation; statement unchanged |
| 5.1 (seeded; used by 10.4 (c)) | factorisation clause; 5.1 (d) | both present as written; 10.4 (c) uses only these | sound |
| 1.2 headline (`Suggested.lean`) | `ℤ + iℤ`, `B = π v ū`, then `2B` | `L^⊥ = L`, index 1, `dim Θ = 1`; `L^⊥ = ½L`, index 4, `dim Θ = 2` | `(dim Θ)² = [L^⊥ : L]`; signature unchanged |

- Source locators checked against the text: 3 (Stacks Tags 0GKD and 03SN; Deligne 1969, Thm 4.9).
- Cross-roadmap citations resolved: 27. CrystallineRepresentationsAndKisinModules §3.1 (a), (b), §3.4 (g)–(j), §3.5 (c)–(h), §3.7 (b), (c), (g), (h) and CohomologyOfFunctorsOnTestRings §§1.3, 3.4, 8.3 (a), (b), 8.5 (d) (i), 8.6 (c), all at this head. AbelianSchemesAndArithmeticModuli §§A0.1, A5.1, A5.2, A5.3, ComplexComparisonPartII §§C-1.1, C0.3, C0.4 and EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2, F.4.5, F.4.6, on main.
- The record: the scripted comparison of headings and lettered statements against the merge base found the 168 statements kept and 10.4 (c), 10.10 (c) added. 10.4 is retitled under the same id; nothing on main or in an open pull request links its old anchor.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning. `#check @finrank_thetaFunctions_sq_eq_relIndex_dualLattice` matches README 1.2 (a), (c); no binder was dropped. The file changed in its docstring only.
- Dependency check: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`.
- Automatic checks: the worker's run passed everything; my own run flagged only the files of the other ShortGRH folders and the family index (set aside, below).
- Padding probe: the one theorem is Frobenius' dimension formula, which no single library lemma or tactic closes. Unchanged.
- Changes outside the folder: none apart from the 24 other ShortGRH roadmap folders and the family index, all of which the pull request owns.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, HodgeTateLatticesAndLubinTateLogarithms, EndoscopicTransferAndUnitaryTraceComparison, GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology and the ShortGRH index; nothing is shared with the change. 10.4 (c) is this roadmap's comparison, owned here, and cites AbelianSchemesAndArithmeticModuli §A5.3. 10.10 (c) cites CohomologyOfFunctorsOnTestRings §§8.5, 8.6 and restates nothing of LefschetzPencilsAndVanishingCycles, whose trivial-inertia statement is over a henselian discrete valuation ring.

Source independence: 7 changed passages compared, changed passages only: the 10.4 (c) statement and route, the 10.10 (c) statement and route, the 9.1 Origin and its In standard terms, and the Conventions on cohomology. They were compared with 3 sources (Stacks 0GKD, Stacks 03SN, Deligne 1969 §4) and with the supplier roadmaps cited; no wording is shared beyond formulae. The largest share is Mumford's (the 1966 papers and *Abelian Varieties*), about 14 of 60 source citations. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 8–10 are this roadmap's version of the construction of Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, with the Eichler–Shimura congruence relation (Deligne 1969, Thm 4.9; Harris–Taylor 2001, ch. VII; Wedhorn 2000). Layer 1 is the classical theory of theta functions (Frobenius 1884; Mumford 1966). This rests on the README's Origins and on Deligne 1969 §4, which I read.

## Not verifiable

- Mumford, *Abelian Varieties* §§1–2, and Breen, LNM 980 (5.3 Origin, text the change does not touch): not opened.
- SGA 4 XVI 2.2 and SGA 5 XV (9.1 Origin, given in parentheses after the Stacks tags): not opened; the Stacks tags were read.
- Harris–Taylor ch. VII and Wedhorn 2000 (9.8 Origin, untouched): not opened.
- Seeded targets 1.5, 3.1, 3.5, 3.6, 5.5, 6.6, 7.4, 10.5 and 10.9 lie in text that the change neither touches nor affects; this review does not check them.

Automatic checks set aside as false positives: the check for files changed outside the folder, run on this folder alone, lists the 33 files of the other ShortGRH roadmaps and of the family index, all of which the pull request owns.

## Source issues

- none

## For the human reviewers

- The description says that CrystallineRepresentationsAndKisinModules keeps all six sections of its Layer 7. At this head that README has no Layer 7, and its family index says so. This roadmap no longer cites that layer.
- Not tested: Mumford's works, the largest share of locators, were not read. The changed passages do not rest on them, and the arrangement needed no comparison.
