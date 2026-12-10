# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `e63e000`. The change has two parts. It replaces the endomorphism gap of §4.6 by PadicDifferentialEquationsAndRigidCohomology §RD.7.23, and it narrows the period-ring contract to what PadicPeriodRings §§5.7 and 7.5 do not state. Each part was checked against the supplier as this pull request leaves it: the cited sections exist, their hypotheses cover the uses, and the new contract sentence is true. There are no findings. Four small corrections and one format note do not block: the two gaps inherited from `main`, *Needs:* lines that do not yet cite §§5.7 and 7.5, and, on untouched text, one unprovided step in §4.6's route and `Suggested.lean` definitions that the pinned Tau Ceti now has. Two points of bookkeeping are left to the human reviewers.

## C01 — Two supplier gaps inherited from `main` stay declared, and the one this change narrows can now be closed

The *Needs:* lines of §§1.2–1.4 and 3.2–3.3 still rest on `gap:period-rings-general-C`, and §5.3 rests on `gap:formal-syntomic-period-comparison`. No section states either contract. The sentence this change appends to the first contract (supplier contracts, line 1007) is accurate:

- PadicPeriodRings §5.7 makes `B_cris^+` a `C̆`-algebra only through a chosen section `s` of `O_{C^♭} → k_C`. Its last Check exhibits two such sections when `k_C` is an algebraic closure of `𝔽_p(T)`, a residue field that the last Check of §1.3 admits here.
- The embeddings into `B_dR^+` over an arbitrary `C` are stated nowhere. PadicPeriodRings §5.1 constructs `A_cris → B_dR^+` for `C_K` only, while its §3.1 gives `B_dR^+` over every `C`. CohomologyComparisons §0.1 takes `A_cris → B_dR^+` as a parameter. The pinned Tau Ceti has only `TauCeti.toBDeRhamPlus` on `W(O_C^♭)`.

The remaining contract could be closed in three steps:

1. Fix the section `s` in the Conventions, next to the choice of `r ↦ p^r`, and cite §5.7 with it.
2. State the embeddings in PadicPeriodRings, as a new section at the end of Layer 5, over every `C`:
   - `B_cris^+ → B_dR^+`, from the universal property of §4.3 into the `ℚ`-algebra `B_dR^+` of §3.1;
   - `B_st^+ → B_dR^+`, sending `u` to `log([p^♭]/p)`.

   Cite that section.
3. Drop the token.

For the second gap: state the bounded comparison in CohomologyComparisonsPartII, as a new section at the end of Layer 4 (*Classical period maps and their precise ranges*), and cite it. Or, if it is special to this roadmap, state it in Layer 5 here.

## C02 — The *Needs:* lines that use the general-`C` period rings do not cite PadicPeriodRings §§5.7 and 7.5

The contract now says that §§5.7 and 7.5 supply the rings and the eigenspaces over an arbitrary `C`. Yet the *Needs:* lines of §§1.2, 1.3, 1.4, 3.2 and 3.3 (lines 162, 180, 207, 350, 370) and the Dependencies of Layers 1 and 3 still name only PadicPeriodRings §§3.1–3.3, 5.1 and 5.5–5.6, which are stated over `C_K`, together with the gap token. The places that use these statements are:

- the second bullet of §1.3 uses `(B_cris^+)^{φ=1} = ℚ_p` and `(B_cris^+)^{φ=p^{−1}} = 0`, which are §7.5(1) and §7.5(2) with `m = 1`;
- its Check for `M = C̆` is §7.5(3);
- the identification of `X^1_st(C̆)` with `(B_cris^+)^{φ=p}` uses `ker N = B_cris^+`, which §5.7 states.

An implementer following the *Needs:* lines would not find the general-`C` statements. Add "PadicPeriodRings §§5.7, 7.5" to those lines and to the two Dependencies blocks.

## C03 — Untouched text: §4.6, the passage from the Jacobian to the component curve in crystalline cohomology has no provider

This concerns the route of §4.6 (line 477). The step on a component uses that `H¹_ét(Y_s^sp, ℚ_ℓ)` and `H¹_cris(Y_s^sp)` are similar representations of `End(J_s)`.

§RD.7.23 now gives equal characteristic polynomials of every endomorphism on `V_ℓ J_s` and on rational crystalline `H¹` of `J_s`. Two inputs are still needed to get from there to the curve:

- **The comparison of `H¹_crys` of a smooth proper curve with that of its Jacobian, compatibly with endomorphisms.** On the ℓ-adic side, JacobianChallenge Layer D is reachable through §2.5, but the crystalline comparison is stated nowhere. CrystallineCohomology states only ranks for curves, in its computations of proper smooth crystalline cohomology. K3SurfacesAndSymplecticBoundedness declares Oda's comparison as a gap against CrystallineCohomology.
- **The semisimplicity of `End⁰(J_s)`,** which turns equal characteristic polynomials into similarity.

The contract on `main` never asked for either, so this change does not affect them. For a separate pull request: cite owners for both, or add the first as a section of CrystallineCohomology.

## C04 — Untouched text: `Suggested.lean` defines carriers that the pinned Tau Ceti now has

The pinned Tau Ceti already declares these carriers:

- `TauCeti.TitsSystem.steinbergRelations`, `TauCeti.TitsSystem.steinbergRelations_le_comap` and `TauCeti.TitsSystem.generalizedSteinberg`, in `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean`. They are the same quotient `LC(G/P_J, M)/Σ_{s∉J} LC(G/P_{J∪{s}}, M)`, for any Tits system and any coefficient module.
- `TauCeti.hyperplaneCocycles`, in `TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.lean`. It imposes the cocycle identity and vanishing on dependent tuples, on `TauCeti.Hyperplane K ι`.

The local copies are `translation`, `steinbergRelations`, `steinbergRelations_le_comap`, `generalizedSteinberg`, `hyperplaneTranslation` and `hyperplaneCocycles`. They give a reader two carriers for one object, and the headline theorems would then have to be transported to the library's carrier. For a separate pull request, two options:

- state the four `sorry`'d theorems on Tau Ceti's carriers;
- or keep the local definitions and add the comparison with the library's carriers.

In either case, name these declarations on an *In Tau Ceti:* line in §§0.3 and 0.5. That line would also name `TauCeti.hyperplaneCocycles_eq_bot` and `TauCeti.nonempty_equiv_hyperplaneCocycles_zero`, which prove the degree-`r > d` and degree-0 parts of §0.5.

## N01 — Untouched text: several source locators give line numbers of a text extraction

Examples are the Conventions ("CDN-CURVES line 92"), §1.2 ("footnote 5, line 170") and §4.6 ("Théorème 8.12, lines 4542–4543"). A reader holding the paper cannot resolve these numbers. The theorem, remark or footnote number given beside each one is enough. This note carries over from the previous review.

## Previous findings

- N01 of the previous review (a format note; that report had no finding and no small correction): not repaired, and not expected here. It is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §RD.7.23 as used by §4.6 (char poly of `α` on `V_ℓ` = on `H¹_crys ⊗ K_0`) | `E: y²=x³−x/𝔽_5`, `α(x,y)=(−x,2y)` | `4≡−1` so `α²=−1`, `P_α=T²+1`, roots `±√−1∈ℚ_5`; `#E(𝔽_5)=8`, `P_π=T²+2T+5`, `π=−1±2α` (trace −2, norm 5) | consistent; supplier's Check recomputed | none |
| §RD.7.23 hypotheses against the use on `J_s` over `k_C=𝔽̄_p` | `α=[0]`; `ℓ=p` on supersingular `E`; `α=(−x,iy)` on `y²=x³−x/𝔽_3` | `P=T^{2g}`, `deg[0]=0`; `rank T_pE=0` against `dim H¹_crys=2`; `i∈𝔽_9∖𝔽_3`, covered by the base-change bullet | hypotheses cover the use | none |
| §4.6 component step (equal char polys ⇒ similar) | `J_s` supersingular over `𝔽̄_p`, `End⁰=B_{p,∞}` | both sides are the unique 2-dimensional simple module of `B⊗Ω≅M_2(Ω)`; reduced char poly of degree 2 matches | holds given semisimplicity and the curve–Jacobian identification | C03 |
| §4.6 Check: `y²+y=x³` over `𝔽_2` | point count; twist by `(1)` | `x=0`: 2 points; `x=1`: none; plus `∞`: 3, so `a=0`; untwisted `X²+2`, twisted `X²+1/2` on both sides | true | none |
| Contract sentence: §5.7 gives the `C̆`-structure only for a chosen section | `k_C=𝔽̄_p`; `k_C` an algebraic closure of `𝔽_p(T)` | unique: Teichmüller lifts of roots of unity; two: `T̃`, `T̃+a` with `a∈m_{C^♭}`; §1.3 admits the second field | true; residual real | C01 |
| Contract sentence: §7.5 eigenspaces | `m=1`, `m=0`; `p=2` | `m=1` is §1.3's `φ=p^{−1}` statement; `m=0` false (1 fixed), correctly excluded; `p=2`: surjectivity needs `N≥2` for `c=1` | true; covers every use | C02 (citation) |
| Contract sentence: embeddings into `B_dR^+` over such `C` unsupplied | `C` = spherical completion of `ℂ_p` (value group `ℚ`, `k_C=𝔽̄_p`, not `C_K`) | PadicPeriodRings §5.1 is for `C_K` only; §3.1 has `B_dR^+` over every `C`; Tau Ceti has only `TauCeti.toBDeRhamPlus` on `W(O^♭)` | true | C01 |
| §1.3 second bullet with §7.5 | `N=0`, `M=F′⊗M^{φ=p^r}` | `X^r_st=M^{φ=p^r}⊗(B_cris^+)^{φ=1}=M^{φ=p^r}`; `X^{r−1}_st=M^{φ=p^r}⊗(B_cris^+)^{φ=p^{−1}}=0` | true; *Needs:* lacks §7.5 | C02 |
| Headlines in `Suggested.lean` (Steinberg, §§0.4–0.5) | `d=1`; `r>d` | `Sp_∅=LC(ℙ¹(K),A)/A`, `Sp_{s}=A`, composition length `2¹=2`; cocycles vanish for `r≥d+1` (pinned `TauCeti.hyperplaneCocycles_eq_bot`) | file unchanged; elaborates | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes: Frobenius polynomials, crystalline = ℓ-adic, smooth projective over `𝔽_q` | components `Y_s^sp` are smooth projective curves |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes, added in this pull request | yes, for `J_s`; endomorphisms over `𝔽_{q^r}` by its base-change bullet | the curve-to-Jacobian step is C03 |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.4.38 | yes | yes: rational rigid–crystalline comparison, smooth proper | unchanged |
| Layer 4 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes | as above | — |
| Supplier contracts, line 1006 | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes | yes: every endomorphism of an abelian variety over a finite field, `V_ℓ` against rational crystalline `H¹` | the supplier's consumer list names §4.6 |
| Supplier contracts, line 1007 | PadicPeriodRings §5.7 | yes, added in this pull request | yes: `A_cris`, `B_cris^+`, `B_st^+`, `θ`, `θ_0`, `φ`, `N` over every `C`; `C̆`-structure per section | — |
| Supplier contracts, line 1007 | PadicPeriodRings §7.5 | yes, added in this pull request | yes: `φ=1`, `φ=p^{−m}` (`m≥1`), exact sequence, `p=2` included | — |

- Source locators read against the text: 9, at CDN-CURVES Théorème 8.12 and its proof, Remarque 8.6(i), Remarque 0.16(ii), footnote 5, Théorème 0.4 and Remarque 6.33(i), and CDN-STEIN §1 (the definition of `ι_ϖ`). These are the sampled targets §§1.2, 1.4, 4.6 and 4.7 where they meet the change. The rest of the sample lies in untouched, unaffected text.
- Supplier sections opened at this head: PadicDifferentialEquationsAndRigidCohomology §§RD.4.38, RD.7.7, RD.7.17 and RD.7.23; PadicPeriodRings §§3.1, 5.1, 5.7 and 7.5; AbelianSchemesAndArithmeticModuli §A6.11; CohomologyComparisons §0.1; CohomologyComparisonsPartII Layer 4. All exist under the cited numbers.
- Pinned Tau Ceti `f98bd9c` opened: `GeneralizedSteinberg.lean`, `HyperplaneCocycles.lean`, and `BDeRham/Valuation.lean` (`toBDeRhamPlus`). There is no map from `A_cris` or `B_cris^+` to `B_dR^+` at the pin.
- Record against the merge base: 8 layers, none removed, retitled or added. No heading or item is removed. The one deleted bullet is the closed gap contract.
- Elaboration of `Suggested.lean` (unchanged): only `sorry` warnings, at lines 131, 145, 159 and 272.
- Automatic checks: all pass. Dependency check: `depcheck: 30 roadmaps, 163 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or defines one it cites. This pull request drops none of its ids.
- Downstream use: not rerun. This is a review of a change, and no headline statement or Lean declaration is touched.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties and PadicHodgeTheory. Nothing is shared with this roadmap. The two objects the change touches are owned by its suppliers and cited here: the Katz–Messing endomorphism statement (PadicDifferentialEquationsAndRigidCohomology §RD.7.23) and the plus period rings over an arbitrary `C` (PadicPeriodRings §§5.7 and 7.5). No roadmap on `main` states the first.

Source independence: changed passages only. 3 passages were compared with 2 sources: the route of §4.6 with CDN-CURVES, proof of Théorème 8.12 (CDN-CURVES lines 4548–4561); the definition of §1.2 with footnote 5 (line 170); the embedding of §1.4 with CDN-STEIN lines 327–328. Nothing is shared beyond forced formulas and a statement of about a dozen words. The largest share is CDN-CURVES, 123 of 312 source mentions. The contents were not compared, because no layer is added, removed or reordered.

Research link: Layers 3–5 contain the fundamental diagrams of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018). Layers 6–7 apply them to Drinfeld half-spaces and to the Drinfeld and Lubin–Tate towers (CDN20 2017, CDN23 2022), as used by PadicLocalLanglandsForGL2QpPartII and Thorne (THO24, 2024). This line rests on the README's summary and its sources.

## Not verifiable

- KM74, Theorem 2: settled as uncertified and not read. §RD.7.23 rests on it alone, and this review checked it only by computation (the rows above).
- SS91, IS01, DS01, NAK84 and BW00: settled as uncertified; this change does not touch them.

## Source issues

- none

## For the human reviewers

- The planned-gap list of this package still names `gap:endomorphism-characteristic-polynomials`, with supplier §RD.7.7. The README at this head cites §RD.7.23 instead, so the entry should be retired when this pull request merges.
- This acceptance assumes that PadicDifferentialEquationsAndRigidCohomology §RD.7.23 and PadicPeriodRings §§5.7 and 7.5 merge as they stand at this head. Those folders have reviews of their own. §RD.7.23 is taken from KM74, Theorem 2 without derivation. KM74 is recorded as uncertified, and its text was read neither here nor, by the pull request's own account, by its author.
