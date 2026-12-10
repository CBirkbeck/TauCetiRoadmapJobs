# Review of PadicHodgeTheory (pull request #4856 at 805936a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `cc01c42`. I checked the new §8.4, its five added list lines and the new reference against Kisin–Madapusi Pera–Shin at the cited locators, against §§7.2 and 8.1–8.3, against ShimuraVarieties §7.0i and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19, and against the consumers ShimuraVarietiesPartII and ReductiveGroupsPartIII. One finding blocks: the last clause of §8.4 takes the identification of `D_cris(V)` with crystalline cohomology of the special fibre, compatible with the de Rham comparison, from §8.1 for every perfect residue field, but §8.1 states it only for finite `K/ℚ_p`, and the consumers use it over `W(F̄_p)[1/p]` (R01). The rest of the earlier finding on generality is repaired, and §8.5 is gone. There are two small corrections and no format note; nothing is left for a human beyond the final approval.

## R01 (P2) — §8.4 takes the crystalline identification with `H¹_cris` of the special fibre, compatible with the de Rham comparison, from §8.1 over every perfect residue field, where §8.1 states it only for finite `K/ℚ_p`

ShimuraVarietiesPartII §0.5 places its tensors in `D(A_x[p^∞])[1/p]^⊗` at a geometric point `x`, so over finite extensions of `W(F̄_p)[1/p]`. It needs exactly this clause: the tensor in the Dieudonné module whose image under Berthelot–Ogus is `t_dR`. An implementer who follows the pointer finds the statement for finite residue fields only.

§8.4 is stated for "a complete discretely valued field of characteristic zero with perfect residue field" and ends (line 1369): "the crystalline comparison of §8.1 for `𝔄`, whose `B_dR`-extension is the de Rham comparison, identifies `D_cris(V)` with `H¹_cris(𝔄_k/W(k))[1/p]`". §8.1 opens "Let `K/ℚ_p` be finite" (line 1302), and §8.3's agreement of the abelian maps with §8.1's is in the same range. CohomologyComparisons §3.4 says of §8.1 that it owns these maps "for finite `K/ℚ_p`"; it extends them, but it is a consumer of this roadmap and cannot be cited here. Kisin–Madapusi Pera–Shin use the compatibility of their (1.3.3.1)–(1.3.3.3) over `W(F̄_p)[1/p]` in the proof of Proposition 1.3.7 (p. 17), so the clause is the part of §8.4 their argument rests on.

Everything before that clause is now supplied at the stated generality: the de Rham map by §7.2, crystallinity by §R07.4.19, and the Frobenius-invariance of `1⊗t_p` and `t_dR∈Fil⁰` follow from Galois invariance alone. Two more pieces are supplied for every perfect `k`:

- §R07.4.19 gives `D_cris(V_p(G)^∨)≅D(G_k)(W(k))[1/p]`, with the Hodge filtration of `D(G)(O_K)` after extension to `B_dR`.
- AbelianSchemesAndArithmeticModuli §A4.CR.7.2 identifies `D(𝔄[p^∞])` with the de Rham cohomology of an abelian-scheme lift.

What no section states outside finite `K/ℚ_p` is that the `B_dR`-extension of §R07.4.19's map, read through §A4.CR.7.2, is §7.2's de Rham comparison on `H¹` of `𝔄`.

Smallest change: replace the last clause by a target at §8.4's generality. For instance: "Prove that §R07.4.19's comparison for `𝔄[p^∞]`, which identifies `D_cris(V)` with `D(𝔄_k[p^∞])(W(k))[1/p]=H¹_cris(𝔄_k/W(k))[1/p]` (AbelianSchemesAndArithmeticModuli §A4.CR.7.2), has as its `B_dR`-extension the de Rham comparison above; for finite `K/ℚ_p` this is §8.3's agreement with §8.1." Add §A4.CR.7.2 to the *Needs:* line and to the Layer 8 Dependencies sentence.

## Deferred findings

- D01 — resolved: this head removes §8.5 from this roadmap; ShimuraVarietiesPartII §0.6 still cites it, which is that folder's matter (see C02).

## C01 — The locator given for §8.4 states the theorem only over finite extensions of `W(F̄_p)[1/p]`

A reader who opens the source finds less than §8.4 states, and no route is given for the rest. Kisin–Madapusi Pera–Shin, (1.3.4.2), p. 16, is stated for points of a Hodge-type Shimura variety over a finite extension of `L=W(F̄_p)[1/p]` and for the tensors defining the group; they attribute it to Blasius and Wintenberger without stating that theorem. §8.4 takes every abelian variety over every complete discretely valued `K` with perfect residue field.

Passing from Shimura points to any `A` and any absolute Hodge tensor is routine: add the tensor to a defining family of the Mumford–Tate group. The passage to a residue field not algebraic over `F_p` is not in the locator. I could not open Blasius's paper to see the generality of its statement. Smallest change: say in the parenthesis which range the locator covers, and name the source or the argument that gives the other residue fields (a specialization through §7.0i's family form and §7.3, if that is the intended route).

## C02 — Another open pull request adds a different §8.4, and the renumbering would land this section on an id that ShimuraVarietiesPartII already cites for something else

Pull request #4811 adds its own §8.4 (a relative crystalline comparison) at the same place; the second to merge renumbers its addition and its citations. Both descriptions now say so, and #4811's puts itself first for this README. This section then becomes §8.5. ShimuraVarietiesPartII §0.6 at this head still cites "PadicHodgeTheory §8.5" (its lines 159 and 181) for the family comparison that this pull request no longer adds, so after the renumbering that citation would resolve to the absolute-Hodge section, which does not state it. When the renumbering is done, the citations of §8.4 in ShimuraVarietiesPartII, in ReductiveGroupsPartIII §5.11 and in this README's four list lines follow the new id, and the stale §8.5 citation needs its own owner first.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.4, de Rham correspondence | endomorphism `f`; `A=0` | `t=f∈H¹⊗H¹∨`: comparison commutes with pullback (§8.2), `f*_et⊗1↦1⊗f*_dR`; `A=0`: only `ℚ(0)`, `1↦1` | holds | none |
| §8.4, polarization Check | Weil pairing into `ℚ_p(1)` | `H²` jump 1, twist jump −1, total 0; rescaling `ℚ_p(1)` by `c` sends `t_p` to `c·t_dR` | holds; discriminates | none |
| §8.4, invariant tensors | `t_p∈(V^⊗)^{G_K}` | `1⊗t_p∈(B_cris⊗V^⊗)^{G_K}`, `φ(1⊗t_p)=1⊗t_p`; `V^⊗⊂B_dR⁺⊗V^⊗=Fil⁰`; `B_dR^{G_K}=K` so `t_dR∈H_dR(A/K)^⊗` | holds, any perfect `k` | none |
| §8.4, de Rham map at general `K` | `K` finite over `W(F̄_p)[1/p]` | §7.1/§7.2: any complete discretely valued `k/ℚ_p` with perfect residue field; S13 Thm. 8.4 same range | supplied | none |
| §8.4, crystallinity | `G=𝔄[p^∞]`, `k` perfect, `p=2` | §R07.4.19: `K/K₀` finite totally ramified, any perfect `k`, `p=2` in its Check; `D_cris(V_p(G)^∨)≅D(G_k)(W(k))[1/p]` | supplied | none |
| §8.4, last clause | `k=F̄_p` | §8.1: "Let `K/ℚ_p` be finite"; §8.3 same; CohomologyComparisons §3.4: §8.1 owns finite `K/ℚ_p` | cited outside its range | R01 |
| §8.4, source | (1.3.4.2), p. 16; Prop. 1.3.7, pp. 17–18 | source: `L′/L` finite, `L=W(F̄_p)[1/p]`, Shimura points; README: every `A`, every perfect `k` | locator narrower | C01 |
| §8.4, absolute Hodge tensors over `K̄` | `τ∈Aut(ℂ/ιK̄)` | §7.0i: `t_dR`, `t_et` transported by every `τ`; invariance gives `t_dR` over `K̄`; `H_et(A_ℂ)=H_et(A_K̄)` | consistent with §7.0i | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged from `main`; one `sorry` warning; binders `IsNonarchimedeanLocalField`, `CharZero` as before | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.4 | ShimuraVarieties §7.0i | yes, on main | yes: Hodge tensors with finite-adelic étale and de Rham realizations, transport by `Aut(ℂ)`, Tate lines | — |
| §8.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes, on main | yes: crystallinity of `V_p(G)` over `O_K`, any perfect `k` | also gives `D_cris≅D(G_k)[1/p]`, usable for R01 |
| §8.4 | own §7.2 | yes | yes: filtered `B_dR` comparison, general base | — |
| §8.4 | own §8.1 | yes | algebraic/analytic agreement yes; crystalline comparison only for finite `K/ℚ_p` | R01 |
| §8.4 | own §8.2 | yes | yes: pullback, cup product, duals, normalized Tate line | — |
| §8.4 | own §8.3 | yes | abelian form, finite `K/ℚ_p` | R01 |
| Layer 8 Dependencies (line 1386) | §7.0i; §R07.4.19 | yes | yes | — |
| Downstream consumers (grown, line 1495) | ShimuraVarietiesPartII; ReductiveGroupsPartIII §5.11 | yes, at this head | yes: *Needs:* of §§0.5 and 1 cite §8.4; §5.11 cites §§8.3–8.4 | — |
| From FiniteFlatGroupsAndIntegralPadicHodgeTheory (grown, line 1538) | §R07.4.19 | yes | yes | — |
| From ShimuraVarieties (lines 1598–1600) | §7.0i | yes | yes | — |

Earlier findings (previous review, at `0eb9d1b`):

- R01 — partly repaired. The de Rham map now comes from §7.2 and crystallinity from §R07.4.19 ("On every such `K` this comparison is §7.2's filtered comparison"); the crystalline identification still rests on §8.1 outside its range (R01 above).
- R02 — not repaired: deferred (D01)
- R03 — repaired: §8.5 and its lines crediting §R07.2 are removed.
- C01 — repaired: the Check belonged to §8.5, which is removed.
- C02 — repaired: the description now says "#4811 also adds a PadicHodgeTheory §8.4; the second to merge renumbers its §8.4 and its citations" (see C02 above for what remains).
- N01 — repaired: "with values in the de Rham realization of the Tate line of §8.2".
- Question on the generality of §8.4: the text is unchanged; raised as C01.

Counts:

- Source locators checked against the text, 3: Kisin–Madapusi Pera–Shin (1.3.3.1)–(1.3.3.3) and (1.3.4.2), printed p. 16 (KMPS lines 718–757); Proposition 1.3.7 and its proof, pp. 17–18 (KMPS lines 774–807). Printed page numbers read from the running heads.
- Seeded sample: every target lies in untouched text the change does not alter; §8.2, which §8.4 cites, was read for what §8.4 uses, not re-checked against its sources.
- Cross-roadmap citations resolved, on `main` unless noted: ShimuraVarieties §7.0i; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19; AbelianSchemesAndArithmeticModuli §A4.CR.7.2; CohomologyComparisons §3.4; at this head ShimuraVarietiesPartII §§0.5–0.6 and ReductiveGroupsPartIII §5.11.
- Record: 10 layers at the merge base and at the head, none removed or retitled; two headings added (§8.4, From ShimuraVarieties); the two changed old lines only grow at their ends; 8.4 is the next free id of Layer 8 and the unit stands after §8.3's Checks, before Examples.
- Added list lines: each is true and names only what §8.4 needs or which roadmap uses it; none carries a statement, a proof or an instruction.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 163 edges, 0 problem(s)`; ShimuraVarieties (114) and FiniteFlatGroupsAndIntegralPadicHodgeTheory (73) precede this roadmap (133), and ShimuraVarieties does not cite it.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`; the change touches no Lean file and §8.4 carries no signature.
- Downstream use: ShimuraVarietiesPartII §0.5, 3 clauses: tensor match at each lift over a finite extension of `W(F̄_p)[1/p]` → §8.4 with §7.2; Frobenius-invariant tensor in `D(A_x[p^∞])[1/p]^⊗` → §8.4's last clause (R01); independence of the lift → its own §0.5. ReductiveGroupsPartIII §5.11, 2 clauses: isocrystal of the reduction → §8.3 (finite residue field there); crystalline realizations of tensors → §8.4.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings, and for the new object CohomologyComparisons and ShimuraVarieties; the general-residue crystalline comparison is shared: CohomologyComparisons §3.4 owns it for proper smooth formal schemes, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 for `p`-divisible groups (R01); absolute Hodge tensors are owned by ShimuraVarieties §7.0i and cited; no other roadmap states their `p`-adic de Rham correspondence.

Source independence: changed passages only; 5 passages compared with 1 source (Kisin–Madapusi Pera–Shin): §8.4's statement, its consequence for good reduction, its two Checks and the reference entry; none shared beyond the forced formula "carries `1⊗t_p` to `1⊗t_dR`" (KMPS line 752–753). Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160 abbreviated locators. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.4 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read here.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): the publisher's page refused access (HTTP 403) and no legal copy was found; C01 rests on Kisin–Madapusi Pera–Shin's text alone.
- The date "27 January 2021" of the author PDF in the reference entry: the extracted text carries no date.

## Source issues

- none

## For the human reviewers

- none
