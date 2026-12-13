# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `59bc19d`, with the title and description read against this head. Two of the three supplier contracts inherited from `main` are now ordinary citations: §2.1 reads the Hodge type of the Fermat eigenlines from ComplexComparisonPartII §C5.8, and step (2) of §7.10 is LefschetzPencilsAndVanishingCycles §1.13; both sections exist on `main`, state what is used, and the parameters the README substitutes into them were recomputed and agree. No finding; one small correction (the description does not say that this roadmap keeps its third declaration) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description's account of the declarations that stay does not name the one this roadmap keeps

The section "Declarations that are not closed" opens "These 17 stay declared", and the paragraphs after its table list the further declarations of two other consumers by name. This roadmap still declares `curve-crystalline-companions` against PadicDifferentialEquationsAndRigidCohomology (§7.12, with its contract in the supplier contracts), a supplier this pull request edits; the description mentions it only as "the companions theorem for curves, a separately declared gap", in the row of another consumer, without saying who declares it. A reader who takes the section as the account of what the touched consumers still declare misses it.

Nothing stated is false. One sentence after the paragraph on KloostermanSheavesAndBesselIsocrystals would complete it: "PotentialAutomorphyDworkMotivesPartII keeps one other declaration, with its contract unchanged and no unit written for it: `curve-crystalline-companions` against PadicDifferentialEquationsAndRigidCohomology."

## N01 — The twisted modular curve is cited under two numberings

The *Needs:* lines of §9.11 and §9.12 now cite ModularCurves §5.3, while the Layer 9 Dependencies (line 1586), the scope list (line 1633) and the supplier contract (line 1735) still write ModularCurves §5C. Both resolve, since ModularCurves keeps a table of its former numbering (Layer 5C is Layer 5.3); one spelling throughout would spare a reader the lookup.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — partly repaired: §2.1 now cites "ComplexComparisonPartII §C5.3 (`properPureHodge`), §C5.8" and §7.10 "LefschetzPencilsAndVanishingCycles §§0.5, 1.1, 1.6, 1.13"; the third declaration, crystalline companions on curves in §7.12, is deferred (D01).
- C02 — partly repaired: the description now says this roadmap "cites ComplexComparisonPartII §C5.8 … and LefschetzPencilsAndVanishingCycles §1.13"; the declaration it keeps is still not named with its consumer. Written again as C01.

<details><summary>What was checked</summary>

The diff since `59bc19d` is twelve lines of the README: the *Needs:* line and proof sketch of §2.1, the *Needs:* line and the paragraph on step (2) of §7.10, the Dependencies of Layers 2 and 7, two items of the scope list, two paragraphs of the supplier contracts, and the *Needs:* lines of §9.11 and §9.12 (ModularCurves §5C written as §5.3, a rewriting that came with the merge of `main`). `Suggested.lean` is unchanged. Each changed passage was read with the supplier section it cites, as that section is on `main`; neither supplier folder is changed by this pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 | ComplexComparisonPartII §C5.8 | yes, on `main`, last unit of C5 | yes | residue of `P·Ω₀/f^{q+1}` onto `gr_F^{m−q} H^m_prim` from the Jacobian ring; the `H`-equivariance the sketch adds follows from §C5.8's definition of the residue as the map induced by the residue of logarithmic forms, which the README's contract sentence records |
| §2.1 | ComplexComparisonPartII §C5.3, §C6.6 | yes | yes | unchanged citations, on the changed line |
| §2.1 | EtaleCohomologyFoundations §§F.2.1, F.3, F.4.2, F.4.5; EtaleDualityAndPerverseSheaves §4.3(c); InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | unchanged citations, as in the earlier reviews |
| §7.10 | LefschetzPencilsAndVanishingCycles §1.13 | yes, on `main`; its consumer list names §7.10 | yes | henselian `R`, smooth separated curve with a section, lisse `ℚ_ℓ`-sheaf, `O_L`-point meeting the section with valuation `d`; inertia acts by `ρ_∞(t(σ)^d)`, monodromy operator `d·N_∞` |
| §7.10 | LefschetzPencilsAndVanishingCycles §§0.5, 1.1, 1.6; ArithmeticGaloisRepresentations §2.4; EtaleCohomologyFoundations §F.0.2 | yes | yes | unchanged citations |
| §9.11, §9.12 | ModularCurves §5.3 | yes, on `main`: "The twisted curve `Y(ρ)`" | yes | the former Layer 5C, by ModularCurves' own table of former numbering |
| §9.11, §9.12 | ModularCurvesPartII §§5.14, 6.8; EllipticCurves Layers 3–4; PotentialModularityAndCompatibleSystems §§1.7, 2.20; LocalGaloisDeformationRings §§6.8, 6.19 | yes | yes | unchanged citations |

Seeded sample: one target falls in the changed passages, §9.11. Its locators were read again: Boxer–Calegari–Gee–Newton–Thorne, proof of Theorem 6.2.4, printed pp. 66–67 (BCGNT25 lines 3293–3296: the case `m = 2` uses a modular curve with level-`r` structure and is left to the reader; lines 3307–3317 for the properties of the auxiliary system) and Proposition 6.2.3(13), printed p. 62 (lines 3079–3083: image `GL₂(𝔽_p)` and linear disjointness of the projective fields when `m = 2`). They support the statement as written.

Title and description against this head: the count in the title was recomputed from the bullets (35 + 2 + 4 + 6 + 4 + 1 + 2 = 54); the nine citations of statements `main` already had include the two of this roadmap, and the description names both sections. The folder's change against `main` is 32 lines of the README: no heading, layer or Lean declaration removed, added or renamed; no supplier added or dropped. The pull request changes no file outside the roadmap folders it names.

Automatic checks: all pass. The check that every supplier this roadmap cites comes before it in the merge order read 35 roadmaps and 169 supplier edges and reported no problem: no upward citation and no cycle. `Suggested.lean` elaborates with nine `sorry` warnings and nothing else.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.1 sketch: "§C5.8 with `m = N − 2`, `d = N`, `q = k − 1`" | general `N`; `X^{b−1}`, `∑bᵢ = kN` | §C5.8 degree `(q+1)d − m − 2 = kN − N`; monomial degree `∑(bᵢ − 1) = kN − N`; `gr_F^{m−q} = gr_F^{N−1−k}`; `1 ≤ k ≤ N−1` gives `0 ≤ q ≤ m` | agree | none |
| Same, `N = 5` (quintic threefold) | `k = 1, 2` | `k = 1`: degree 0, one monomial, `gr_F³`, `h^{3,0} = 1`; `k = 2`: coefficient of `t⁵` in `(1+t+t²+t³)⁵` is 101 `= h^{2,1}` | agree | none |
| Same, `N = 3` (cubic curve) | `b = (1,1,1)`, `(2,2,2)` | `k = 1`: `a = (2,2,2)`, `∑⟨aᵢ⟩/N = 2`, `p = 1`; `k = 2`: `a = (1,1,1)`, `p = 0`; formula `p = N−1−k` gives `1, 0` | agree | none |
| Jacobian ring of the Fermat form | `∂F/∂Xᵢ = N·Xᵢ^{N−1}` | quotient `ℂ[X]/(Xᵢ^{N−1})`, basis exponents `0..N−2`, i.e. `1 ≤ bᵢ ≤ N−1` | as stated | none |
| `g*Ω₀ = (∏ξᵢ)Ω₀`, `g*F = F` | `g = (ξᵢ) ∈ μ_N^N` | each term of `Ω₀` carries every variable once: factor `∏ξᵢ`; `ξᵢ^N = 1`; class of `X^{b−1}Ω₀/F^k` scaled by `∏ξᵢ^{bᵢ}`, trivial on scalars since `N ∣ ∑bᵢ` | as stated | none |
| §7.10 step (2) as §1.13 | `R = O_{F_v}`, `C = ℙ¹_R − μ_N`, `z = 1/t`, `v(t) = −d` | `R` complete, so henselian; `l′ ≠ char k(v)`; point reduces to `∞`, not into `μ_N`; `v(z(t)) = −v(t) = d ≥ 1` | hypotheses of §1.13 met | none |
| "tamely ramified along `∞` … residue field `F_v`, of characteristic zero" | generic point of the section | residue field of the divisor's generic point is `Frac R = F_v ⊇ ℚ`; every extension of that discrete valuation is tame | true | none |
| Monodromy operator `d·N_∞` | `d = 1, 2`; `N_∞` one block of size `n` | `(dN_∞)^{n−1} = d^{n−1}N_∞^{n−1} ≠ 0` over `ℚ̄_{l′}`, `(dN_∞)^n = 0`: minimal polynomial `Xⁿ` for every `d ≥ 1`; `v(t) ≥ 0`: no `d`, case (1) | agrees with §7.10(2) and its necessity clause | none |
| §9.11 (sampled; *Needs:* line changed) | BCGNT25 p. 66, Prop. 6.2.3(13) | source: `m = 2` by a modular curve of level `r`, left to the reader; image `GL₂(𝔽_p)`; ModularCurves §5.3 requires `N ≥ 3`, here level `r` an odd prime | supported | none |
| Title: "54" | bullets of the description | `35 + 2 + 4 + 6 + 4 + 1 + 2 = 54` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `59bc19d`.

- Source locators checked against the text: 2 (BCGNT25, proof of Theorem 6.2.4 and Proposition 6.2.3(13)), both for the sampled §9.11.
- Cross-roadmap citations resolved: the 7 rows of the table above, against `main` (merge base `66d1f26`); ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 are not changed by this pull request.
- Library declarations opened: none; no Lean declaration changed.
- Dependency check (every cited supplier earlier in the merge order): 35 roadmaps, 169 edges, 0 problems.
- Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else; the file is identical to `main`'s, so the one-tactic probe and the `#check @name` comparison were not rerun.
- Record: 10 layers at the merge base, 10 at the head; no heading removed, added or retitled.
- Overlaps: no id this README cites is dropped by an open pull request and this change drops none; the open pull request that divides layers into sections conflicts with this one in another folder (AutomorphicCongruences), not here. AlgebraicModuliForArithmeticGeometry §7.10.3, which three open pull requests add, is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; nothing shared. Griffiths's residue description is owned by ComplexComparisonPartII §C5.8 and the specialization of tame monodromy at a point by LefschetzPencilsAndVanishingCycles §1.13; this roadmap now cites both and states neither.

Source independence: changed passages only; 3 passages (the new sentences of the §2.1 sketch, the paragraph on step (2) of §7.10, the two rewritten contract paragraphs) compared with 2 sources (DMOS82 Proposition 7.6 and its proof; BLGHT11 Lemma 5.1), none shared: the new text substitutes parameters into roadmap sections; largest share Qian (named 120 times in the README, against 59 for Barnet-Lamb et al.); contents not compared again, since no layer is added, removed or reordered.

Research link: §§7.12–7.13 obtain generic crystalline ordinarity of Dwork motives from Drinfeld–Kedlaya's slope theorem (2017), as Boxer–Calegari–Gee–Newton–Thorne (2023, Proposition 4.2.6) do toward Ramanujan and Sato–Tate for Bianchi modular forms; Layer 9 builds Qian's switching argument for potential automorphy. Rests on the README's summary, BCGNT25 §4.2 and DK17 §5.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
