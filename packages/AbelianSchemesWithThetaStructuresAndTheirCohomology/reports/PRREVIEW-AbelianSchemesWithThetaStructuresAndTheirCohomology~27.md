# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 248 changed lines since `c5393aa`. The folder's text is the one the previous review read; what changed since is a supplier, CrystallineRepresentationsAndKisinModules, so every citation of it in 9.7, 10.11 and the Conventions was resolved again at this head, and the two new statements, 10.4 (c) and 10.10 (c), were recomputed: both are correct as stated and their suppliers state what is used. No layer, section or lettered statement of the README on `main` is removed. The verdict is accepted, with one small correction (the description still leaves out two changes to this folder), no format notes, and one fact for the human reviewers.

## C01 — The description does not mention two changes to this roadmap

The previous review raised this; the description is unchanged in this respect, so it stands. The description names 10.4 (c) and 10.10 (c) only. It does not say that the hypothesis of 9.1 now reads "`A ⊂ Ω` a valuation ring of `Ω` (its fraction field is `Ω`)" (line 1860), nor that 10.4 is retitled "…, the exponential and theta coordinates" under its number. The first is a change of a hypothesis a reader must know of, and 9.1 (b) needs it: for `A = ℤ_(p) ⊂ ℚ`, `p` odd, `R = ℤ[1/2]`, `Y = Spec ℤ[1/2, i]`, complex conjugation stabilises `A` and is the identity on `𝔽_p`, yet swaps the two points of `Y_Ω` and so acts nontrivially on `V⁰(Y) = ℚ_ℓ²`.

One sentence in the description would do: "AbelianSchemesWithThetaStructuresAndTheirCohomology: 9.1 now states that `A` is a valuation ring of `Ω`, as its Origin already said; 10.4 is retitled under its number for its new statement (c)."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 10.4 (c), type `(B, χ)` | `B(u, v) = πH(v, u)`, `H` linear in the first variable | `B(l, z) + B(l, l)/2 = πH(z, l) + πH(l, l)/2`: the exponent of §A5.3; `B` is `ℂ`-linear in `v`; `Re B(u,v) = Re B(v,u)` | functional equation of 1.1 |
| 10.4 (c), signs | general `u, v`; then `ℤ + iℤ`, `H = z w̄` | `B(u,v) − B(v,u) = 2πi·Im H(v,u)`, so `E_B = −E`; `E(1, i) = −1`, `E_B(1, i) = +1` | as the Conventions say |
| 10.4 (c), positivity | `v = iu` | `B(u, iu) − B(iu, u) = 2πi·H(u, u)`, so `E_B(u, iu) = H(u, u) > 0` | positive Riemann form |
| 10.4 (c), semicharacter | `l, m ∈ Λ` | `exp(πi E_B(m, l)) = exp(−πi E(m, l)) = (−1)^{E(l, m)}`, `E` integral | rule of 1.1 equals rule of §A5.3 |
| 10.4 (c), every uniformisation | `exp = e∘G`, `e = exp∘F` | `exp∘(F∘G − 1) = 0`, so `F∘G − 1` is linear into discrete `Λ`: `0`; likewise `G∘F = 1`; `F(L) = Λ` | `F` an isomorphism; type `(B(F·,F·), χ∘F)` |
| 10.4 (c), degenerate `V = 0` | `A` a point, `Λ = 0`, `N` trivial | `H = 0` on `0`, positivity vacuous, `θ` a nonzero constant | consistent |
| 10.10 (c), hypotheses of the suppliers | `A` a valuation ring of algebraically closed `Ω` | roots of monic polynomials over `A` are integral, lie in `A`: aic; divisibility total; §8.5 (d) (i) and §8.6 (c) ask exactly this, `ℓ ∈ A^×`, `p ∈ 𝔪_A` | both apply |
| 10.10 (c), negative controls | `𝔸¹ ∖ {0, p}` over `ℤ_(p)`-type base; `ℓ = p`, ordinary elliptic curve | `H¹` rank 2 generic, 1 special; `#H¹(·, ℤ/p)`: `p²` against `p` | properness and `ℓ ≠ p` needed, both assumed |
| 10.10 (c), `ℤ/ℓ → ℤ/ℓ^m` | `0 → ℤ/ℓ → ℤ/ℓ^{m+1} → ℤ/ℓ^m → 0` | four outer maps bijective by induction, five lemma gives the middle one | every `m ≥ 1` |
| 10.10 (c), inertia | `g` stabilises `A`, identity on `k` | `g^*` on `Hⁿ(Y_A)` commutes with the bijective restriction to `Y_k`, where it is `1`; then `1` on `Hⁿ(Y_Ω, ℤ/ℓ^m)`, hence on `ℚ_ℓ ⊗ lim` | trivial; does not use 9.1 |
| 9.1, sharpened hypothesis | `A = ℤ_(p) ⊂ ℚ`, `Y = Spec ℤ[1/2, i]` | conjugation fixes `A` and `𝔽_p`, swaps the two points of `Y_Ω` | hypothesis necessary |
| 9.1, In standard terms | against 10.10 (b), (c) | 10.10 (b) states (a), (b) on `Hⁿ_ét`; 10.10 (c) states trivial inertia from base change | consistent |
| Conventions, `Vⁿ` | CohomologyOfFunctorsOnTestRings §3.4, §8.3 (a), (b) at this head | `ℚ_ℓ ⊗ Hⁿ(X_Ω|_Test, ℤ_ℓ)`; for `X` proper over `R`, `Ω′ = Ω`: `Hⁿ(X_Ω, ℚ_ℓ)`, natural, automorphism-compatible | same object |
| 9.7 (seeded), *Needs* | CrystallineRepresentationsAndKisinModules §3.1 (a), §3.7 (b), (c) | `B_max` criterion ⇔ comparison map; `β_{s^n, nm} = β_{s,m}^n`; `h ⊗ 1` intertwines `β` | the entries name what they give |
| 10.11, moved citations | §3.1 (a), (b); §3.4 (g)–(j); §3.5 (c)–(h); §3.7 (g), (h) at this head | each letter exists and states what the route uses; §3.4 (h): cyclotomic weight `+1`, jump `−1` | resolved; 10.11 (c) convention agrees |
| 10.4 (seeded) | statements (a), (b) | unchanged from the merge base; (c) as above | sound |
| 10.12 (seeded) | its inputs 10.10 (a), (b), 10.11 (a)–(c) | statements identical to the merge base; only (c) added to 10.10 | unaffected |
| 1.2 headline (`Suggested.lean`) | `ℤ + iℤ`, `B = π v ū`; then `2B` | `L^⊥ = L`, index 1, `dim Θ = 1`; `L^⊥ = ½L`, index 4, `dim Θ = 2` | `(dim Θ)² = [L^⊥ : L]`; signature unchanged |

- Previous review (at `67bfd4d`): no findings; its small correction C01 is not repaired (description unchanged there) and is carried above. Its remark to the human reviewers, that the description spoke of a Layer 7 the supplier no longer had, is settled: that README has Layer 7 with sections 7.1–7.6 again.
- Cross-roadmap citations resolved at this head or on main: 27 (CrystallineRepresentationsAndKisinModules §3.1 (a), (b), §3.4 (g)–(j), §3.5 (c)–(h), §3.7 (b), (c), (g), (h); CohomologyOfFunctorsOnTestRings §§1.3, 3.4, 8.3 (a), (b), 8.5 (d) (i), 8.6 (c); AbelianSchemesAndArithmeticModuli §§A0.1, A5.1, A5.2, A5.3; ComplexComparisonPartII §§C-1.1, C0.3, C0.4; EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2, F.4.5, F.4.6). No citation of the supplier's Layer 7 remains in this folder.
- The record: 77 headings at the merge base and at the head; the 168 lettered statements are kept, and 10.4 (c), 10.10 (c) are added; 10.4 is retitled under its id, 10.11 (c) is in place.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning only; the one declaration's elaborated type matches 1.2 (a), (c) with no binder lost; the file changed in its docstring only. No one tactic or library lemma closes it (Frobenius' dimension formula).
- Dependency check: `depcheck: 51 roadmaps, 255 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed everything; my run flagged only files of the other ShortGRH folders (set aside below). No change outside `TauCetiRoadmap/ShortGRH/`.
- Source locators read this round: 0 in external texts (the changed statements rest on supplier roadmaps, read as above).

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (by the overlap listing only), GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology and the ShortGRH index; nothing shared with the change. 10.4 (c) is this roadmap's comparison and cites AbelianSchemesAndArithmeticModuli §A5.3 for the classification; 10.10 (c) cites CohomologyOfFunctorsOnTestRings §8.5 (d), §8.6 (c) for base change and restates neither.

Source independence: 6 passages compared, changed passages only (10.4 (c) statement and route, 10.10 (c) statement and route, the 9.1 hypothesis and its In standard terms, the Conventions on cohomology), with 0 external sources and with the 3 supplier roadmaps they cite: no wording shared beyond formulae. Largest share of named sources: Mumford's works, 17 mentions; not read. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969), and Layer 1 is the classical theory of theta functions (Frobenius; Mumford 1966); this rests on the README's Origins, not on texts read this round.

## Not verifiable

- Stacks project Tags 0GKD and 03SN and Deligne, Sém. Bourbaki 355 (9.1 Origin): not reopened this round; the sentence citing them changed only by the word "étale".
- Mumford 1966 and *Abelian Varieties* (5.3 Origin, untouched): no text held; cited by locator.
- Seeded targets 1.5, 2.1, 2.3, 3.3, 4.3, 4.5, 6.7, 8.1, 8.3, 8.4, 9.5 and 10.1 lie in text the change neither touches nor affects; not checked in this review.
- Ownership against open pull requests was checked from the overlap listing only; ProjectiveModelsAndPeriodBoundsOnShimuraVarieties was not opened.

Automatic checks set aside as false positives: the check for files changed outside the folder, run for this folder alone, lists the files of the other ShortGRH roadmaps and of the family index, which this pull request owns.

## Source issues

- none

## For the human reviewers

- Not tested: Mumford's works have the largest share of the README's source mentions (17) and were not read; the changed passages do not rest on them, and the arrangement needed no comparison.
