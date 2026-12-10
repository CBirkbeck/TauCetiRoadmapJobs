# Review of PadicHodgeTheory (pull request #4856 at a9fb820)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `805936a`, all in §8.4 and the four list lines that name its suppliers. The earlier finding is repaired: the identification of `D_cris(V)` with the rational Dieudonné module, compatible with the de Rham comparison, is now a target of §8.4 at its own generality, resting on FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and AbelianSchemesAndArithmeticModuli §A4.CR.7.2, and §8.1 is used only for finite `K/ℚ_p`. The source parenthesis now says which range the locators cover and gives a specialization route for the other residue fields, which I checked step by step. No finding; two small corrections and no format note, none blocking; nothing is left for a human beyond the final approval.

## C01 — The source parenthesis of §8.4 reduces the tensor statement to finite extensions of `ℚ_p`, but gives no route for the new compatibility target over a residue field not algebraic over `F_p`

An implementer of the new target ("Prove also that §R07.4.19's comparison … has as its `B_dR`-extension the inverse of the de Rham comparison above", line 1369) finds a locator that covers `k=F̄_p` only and a reduction that does not apply to it. Kisin–Madapusi Pera–Shin (1.3.3), p. 16, states the compatibility for points over finite extensions of `W(F̄_p)[1/p]`, as the parenthesis says. The specialization argument that follows moves the horizontal section `t_p` along a component of a Shimura variety; it proves the correspondence `1⊗t_p↦1⊗t_dR`, not the agreement of two comparison isomorphisms, and a point over a finite extension of `ℚ_p` says nothing about the Dieudonné module at a residue field such as the perfection of `F_p(x)`.

The target is the right one and its inputs are cited. Smallest change: one sentence naming the route for the compatibility at general perfect `k` (for instance: both maps are functorial in `𝔄[p^∞]` and are determined by the period pairing of §R07.4.19 on maps from `ℚ_p/ℤ_p` over `O_K̄`, which §7.2's comparison respects by §8.2's functoriality), and the clause "the specialization concerns (1.3.4.2)" so that the reduction is not read as covering (1.3.3).

## C02 — Another open pull request adds a different §8.4 to this README

Pull request #4811 adds its own §8.4 at the same place; the second to merge renumbers its addition and its citations (in this README's four list lines, ShimuraVarietiesPartII and ReductiveGroupsPartIII §5.11). The description says so; nothing to change now.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "Prove also that §R07.4.19's comparison `B_cris⊗_{K₀}D(𝔄_k[p^∞])(W(k))[1/p]≅B_cris⊗_{ℚ_p}V` has as its `B_dR`-extension the inverse of the de Rham comparison above"; §8.1's crystalline comparison is now restricted by "For finite `K/ℚ_p`".
- C01 — repaired: "Both are stated for points of a Hodge-type Shimura variety over finite extensions of `W(F̄_p)[1/p]`", followed by the Mumford–Tate and specialization reductions (see C01 above for the new target).
- C02 — not repaired: deferred (D01); the renumbering against #4811 is stated in the description and repeated as C02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.4, new compatibility target: direction and carriers | `G=𝔄[p^∞]`, `V=H¹_et=V_p(G)^∨` | §R07.4.19 map goes `B_cris⊗D → B_cris⊗V_p(G)^∨`; de Rham map `B_dR⊗V → B_dR⊗H¹_dR`; so "inverse" is right; ranks `2g=ht(G)=dim H¹_dR` | holds | none |
| §8.4, Hodge filtration through §A4.CR.7.2 | `G=μ_{p^∞}`; `G=ℚ_p/ℤ_p` | `0→ω_G→D(G)(O_K)→Lie(G^∨)→0` against `0→H⁰Ω¹→H¹_dR→H¹(O)→0`: `ω_G=ω_A`; `μ_{p^∞}`: Frobenius `pσ`, jump 1 = `Fil¹`; étale: jump 0 | consistent with §7.3 (`Fil¹=f_*Ω¹`) | none |
| §8.4, `D(𝔄[p^∞])(O_K)` and §A4.CR.7.2's range | `p=2`; `e(K/K₀)≥p` | evaluation on the identity thickening of `O_K/pⁿ`: PD ideal `0`, nilpotent at `p=2` too; identification with `K⊗D(G_k)(W(k))` only after `[1/p]`, as written | within the supplier's hypotheses | none |
| §8.4, Frobenius-invariant tensor in the Dieudonné module | `t_p∈(V^⊗)^{G_K}`, any perfect `k` | `1⊗t_p∈(B_cris⊗V^⊗)^{G_K,φ=1}`; image under §R07.4.19 in `D(G_k)[1/p]^⊗`; `B_dR`-image `t_dR` by the first claim plus the new target | holds given the target | none |
| §8.4, specialization route | `k` = perfection of `F_p(x)`; component defined over number field `E′⊂K′` | closure of `E′` in `K′` is finite over `ℚ_p`; smooth nonempty variety over it has a point over a finite extension; `K″=K′F″` finite over `K′` | point exists | none |
| §8.4, horizontality step | global section `t_p` of `L^⊗` on a connected smooth rigid component | §7.3 pair `(L,E,c)`, `c` horizontal, pointwise the classical comparison: `c(t_p)` horizontal in `E^⊗`; two horizontal sections equal at one point are equal | holds | none |
| §8.4, base case of the route | point over finite `F/ℚ_p` | gives a point over `F·W(F̄_p)[1/p]`, in the range of (1.3.4.2); `B_dR` unchanged by this base change | covered by the locator | none |
| §8.4, compatibility target, source | (1.3.3), p. 16 | source: `L′/L` finite, `L=W(F̄_p)[1/p]`; README: every perfect `k`; no route for the rest | locator narrower, said so; route missing | C01 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | Lean file untouched; one `sorry` warning at its declaration | unchanged | none |

The rows for untouched statements stand as in the previous review, of `805936a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes, on main | yes: `K/K₀` finite totally ramified, any perfect `k`; crystallinity, `D_cris(V_p(G)^∨)≅D(G_k)(W(k))[1/p]`, the `B_cris` comparison, Hodge filtration of `D(G)(O_K)` after `B_dR` | — |
| §8.4 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes, on main | yes: `D(A[p^∞])` identified with first de Rham cohomology of an abelian-scheme lift on base-compatible thickenings with locally nilpotent divided powers | used on identity thickenings |
| §8.4 | ShimuraVarieties §7.0i | yes, on main | yes: realizations, and the family form with horizontal algebraic de Rham realization | — |
| §8.4 | ShimuraVarieties §7.0j | yes, on main | yes: tensor-moduli description of Hodge-type quotients, in families, with de Rham and étale realizations | — |
| §8.4 | own §7.2 | yes | yes: filtered comparison on every complete discretely valued base | — |
| §8.4 | own §7.3 | yes | yes: de Rham pairs with horizontal comparison for abelian families, pointwise the classical comparison | — |
| §8.4 | own §§8.1–8.3 | yes | yes; §8.1 and §8.3 now used only "for finite `K/ℚ_p`", their range | — |
| Layer 8 Dependencies (line 1386) | §§7.0i, 7.0j; §R07.4.19; §A4.CR.7.2 | yes | yes | — |
| From FiniteFlatGroupsAndIntegralPadicHodgeTheory (line 1538) | §R07.4.19 | yes | yes: the sentence restates the supplier's comparison and filtration clause correctly | — |
| From ArithmeticGaloisRepresentations (line 1592) | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | — |
| From ShimuraVarieties (line 1600) | §§7.0i, 7.0j | yes | yes | — |

Counts:

- Source locators checked against the text, 3: Kisin–Madapusi Pera–Shin (1.3.3), p. 16 (KMPS lines 718–730); (1.3.4.2), p. 16 (KMPS lines 751–757); Proposition 1.3.7 and proof, pp. 17–18 (KMPS lines 774–807). Printed pages read from the running heads.
- Seeded sample: of the sampled targets only §8.4 lies in the changed text, checked as above; §8.2 was read for what §8.4 uses; the others are untouched.
- Cross-roadmap citations resolved on `main`, 4: §R07.4.19, §A4.CR.7.2, ShimuraVarieties §§7.0i and 7.0j; ShimuraVarietiesPartII lines 159 and 181 at this head still cite §8.5 (D01).
- Record: the change touches one section's text and four list lines; no heading, layer or id is added, removed or renamed.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 146 edges, 0 problem(s)`; AbelianSchemesAndArithmeticModuli (47), FiniteFlatGroupsAndIntegralPadicHodgeTheory (73) and ShimuraVarieties (114) precede this roadmap (133).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`; no Lean file changed and §8.4 carries no signature.
- The pull request's text: its sentences on this folder (the table row §8.4, ReductiveGroupsPartIII §5.11's citation, the §8.5 sentence, the #4811 renumbering) agree with this head; the change adds no supplier roadmap that the README did not already cite.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings; the `p`-divisible-group crystalline comparison is owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited; its agreement with the de Rham comparison of an abelian variety is stated by no other roadmap and is owned here.

Source independence: changed passages only; 3 passages compared with 1 source (Kisin–Madapusi Pera–Shin): the new target, the restated consequence and the source parenthesis; none shared beyond the forced phrase on compatibility with the de Rham comparison. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.4 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read here.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous review); the generality of its statement was read only through Kisin–Madapusi Pera–Shin.

## Source issues

- none

## For the human reviewers

- none
