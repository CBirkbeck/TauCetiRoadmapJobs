# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `e63e000`. The folder is unchanged since the previous review, but its two suppliers in this pull request were repaired, so the changed lines were checked again against PadicDifferentialEquationsAndRigidCohomology §RD.7.23 and PadicPeriodRings §§5.7 and 7.5 as they now stand: the sections exist, their hypotheses cover the uses, and the sentence appended to the period-ring contract is true. There are no findings. Five small corrections and one format note do not block; one is new: the supplier list and the reference entry still credit Katz–Messing's Theorem 2 for a statement that §RD.7.23 now derives and says that theorem does not give. Two points of bookkeeping are left to the human reviewers.

## C01 — The supplier list and the KM74 entry credit Katz–Messing's Theorem 2 with a statement that §RD.7.23 now says it does not give

A reader who follows the credit is sent to a theorem that, by the cited section's own account, does not contain the statement. The supplier contracts (line 1006) describe §RD.7.23 as "its extension to all endomorphisms: … on `V_ℓ` and on rational crystalline `H¹`, KM74 Theorem 2", and the reference entry (line 1048) reads "cited by locator (Theorem 2) for PadicDifferentialEquationsAndRigidCohomology §RD.7.23".

At this head §RD.7.23 no longer takes the equality from the source. Its proof identifies `H¹_crys(A/W)` with the contravariant Dieudonné module of `A[p^∞]` and applies AbelianSchemesAndArithmeticModuliPartII §F1.3. Step 3 of its proof says that Theorem 2 of Katz–Messing does not give the crystalline equality: part 2 is stated for Weil cohomologies, and part 1 concerns only the Künneth components of the diagonal. The proof of CDN-CURVES Théorème 8.12 (CDN-CURVES lines 4555–4561) cites no source for the step. KM74 is behind a paywall and was not read, so this review does not decide which text is right about it; the two texts of this pull request should agree.

The smallest change: in line 1006 drop "KM74 Theorem 2;" from the parenthesis, and let the KM74 entry read "cited by locator for PadicDifferentialEquationsAndRigidCohomology §RD.7.7", which is Katz–Messing's equality of Frobenius polynomials.

## C02 — Two supplier gaps inherited from `main` stay declared, and the one this change narrows can now be closed

The *Needs:* lines of §§1.2–1.4 and 3.2–3.3 still rest on `gap:period-rings-general-C`, and §5.3 rests on `gap:formal-syntomic-period-comparison`. No section states either contract. The sentence this change appends to the first contract (line 1007) is accurate:

- PadicPeriodRings §5.7 makes `B_cris^+` a `C̆`-algebra only through a chosen section `s` of `O_{C^♭} → k_C`. Its last Check exhibits two sections when `k_C` is an algebraic closure of `𝔽_p(T)`, a residue field the Conventions here admit.
- §5.7 states no map to `B_dR^+`. PadicPeriodRings §5.1 constructs the de Rham embeddings for `C_K` only. The pinned Tau Ceti has `toBDeRhamPlus` on `W(O_C^♭)` and nothing from `A_cris` or `B_cris^+`.

The remaining contract could be closed in three steps:

1. Fix the section `s` in the Conventions and cite §5.7 with it.
2. State the embeddings `B_cris^+ → B_dR^+` and `B_st^+ → B_dR^+` over every `C` in PadicPeriodRings, as a new section at the end of Layer 5, and cite it.
3. Drop the token.

For the second gap: state the bounded comparison in CohomologyComparisonsPartII, as a new section at the end of its Layer 4, and cite it; or state it in Layer 5 here if it is special to this roadmap.

## C03 — The *Needs:* lines that use the general-`C` period rings do not cite PadicPeriodRings §§5.7 and 7.5

The contract now says that §§5.7 and 7.5 supply the rings and the eigenspaces over an arbitrary `C`. The *Needs:* lines of §§1.2, 1.3, 1.4, 3.2 and 3.3 (lines 162, 180, 207, 350, 370) and the Dependencies of Layers 1 and 3 still name only PadicPeriodRings §§3.1–3.3, 5.1 and 5.5–5.6, which are stated over `C_K`, with the gap token. The second bullet of §1.3 uses `(B_cris^+)^{φ=1} = ℚ_p` and `(B_cris^+)^{φ=p^{−1}} = 0`, which are §7.5(1) and §7.5(2) with `m = 1`; `ker N = B_cris^+` is in §5.7. An implementer following the *Needs:* lines would not find these. Add "PadicPeriodRings §§5.7, 7.5" to those lines and to the two Dependencies blocks.

## C04 — Untouched text: §4.6, two steps between §RD.7.23 and the component curve are not cited

The route of §4.6 (line 477) uses that `H¹_ét(Y_s^sp, ℚ_ℓ)` and `H¹_cris(Y_s^sp)` are similar representations of `End(J_s)`. §RD.7.23 gives equal characteristic polynomials of each endomorphism on `V_ℓ J_s` and on rational crystalline `H¹` of `J_s`. Two further inputs are needed:

- The identification of `H¹_crys` of a smooth proper curve with that of its Jacobian, compatibly with endomorphisms. No roadmap states it: CrystallineCohomology states only ranks for curves, and K3SurfacesAndSymplecticBoundedness declares Oda's comparison as a gap against CrystallineCohomology.
- The semisimplicity of `End⁰(J_s)`, which turns equal characteristic polynomials (hence equal characters) into similarity. AbelianSchemesAndArithmeticModuli §A6.8 states it; §4.6 does not cite it.

For a separate pull request: cite §A6.8, and cite an owner for the first input or add it as a section of CrystallineCohomology.

## C05 — Untouched text: `Suggested.lean` defines carriers that the pinned Tau Ceti now has

The pinned Tau Ceti declares `TauCeti.TitsSystem.steinbergRelations`, `TauCeti.TitsSystem.steinbergRelations_le_comap` and `TauCeti.TitsSystem.generalizedSteinberg` (`TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean`) and `TauCeti.hyperplaneCocycles` (`TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.lean`). The local `steinbergRelations`, `steinbergRelations_le_comap`, `generalizedSteinberg` and `hyperplaneCocycles` give a reader two carriers for one object. For a separate pull request: state the four `sorry`'d theorems on Tau Ceti's carriers, or keep the local definitions and state the comparison; in either case name the declarations on an *In Tau Ceti:* line in §§0.3 and 0.5, together with `TauCeti.hyperplaneCocycles_eq_bot` and `TauCeti.nonempty_equiv_hyperplaneCocycles_zero`.

## N01 — Untouched text: many source locators give line numbers of a text extraction

Seventy-five lines of the README carry such locators, for example "CDN-CURVES Théorème 8.12, lines 4542–4543" in §4.6. A reader holding the paper cannot resolve them; the theorem, remark or footnote number beside each is enough.

## Previous findings

The previous review had no finding. The folder has not changed since, so its four small corrections and its format note stand and are written again above as C02–C05 and N01. Its remark on §4.6 is sharpened in C04: the semisimplicity input has an owner on `main`, which only needs citing. C01 is new: it follows from the repair of §RD.7.23 in this pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §RD.7.23 as cited by §4.6 and line 1006 (char poly of `α` on `V_ℓ` equals that on `H¹_crys ⊗ K_0`) | `E: y²=x³−x/𝔽_5`, `α(x,y)=(−x,2y)` | `(2y)²=−y²=(−x)³+x`; `α²=[−1]`, `P_α=T²+1`; points `1+1+2+2+1+∞=8`, `P_π=T²+2T+5`, `π=−1±2α`: trace −2, norm 5 | consistent | none |
| §RD.7.23 hypotheses against the use on `J_s` over `k_C=𝔽̄_p` | `α=[n]`; `ℓ=p`, `E` supersingular; `α` defined over `𝔽_{q^r}` | `(T−n)^{2g}` both sides; `rank T_pE=0` against `dim H¹_crys=2`, excluded by `ℓ≠p`; base-change bullet covers `𝔽_{q^r}` | hypotheses cover §4.6 | none |
| Line 1006 credit "KM74 Theorem 2" | §RD.7.23 proof step 3 at this head | supplier: Theorem 2 does not give the crystalline equality; README: credits it | the two texts disagree | C01 |
| §4.6 component step (equal char polys ⇒ similar) | `End⁰=ℚ(i)` on `E` above; a non-semisimple algebra `ℚ[N]/N²` | `ℚ(i)`: both sides the sum of the two embeddings; `N` and `0` share `T²` but are not similar | needs §A6.8 and the curve–Jacobian step | C04 |
| §4.6 Check: `y²+y=x³` over `𝔽_2` | point count, twist `(1)` | `x=0`: 2 points, `x=1`: 0, plus `∞`: 3, `a=0`; `X²+2` untwisted, `X²+1/2` twisted | true | none |
| Contract sentence: `C̆`-structure only for a chosen section | `k_C=𝔽̄_p`; `k_C` an algebraic closure of `𝔽_p(T)` | unique (roots of unity lift uniquely); two lifts `T̃`, `T̃+a` | true | C02 |
| Contract sentence: §7.5 gives `φ=p^{−m}` for `m≥1` | `m=1`, `m=0` | `m=1` is the contract's `φ=p^{−1}`; `m=0` has `1` fixed, so `≥1` is needed | true | C03 (citation) |
| Contract sentence: embeddings into `B_dR^+` over such `C` not supplied | §5.7 read in full; §5.1 opening; pinned Tau Ceti | §5.7: no map to `B_dR^+`; §5.1: `C_K` only; pin: `toBDeRhamPlus` on `W(O^♭)` only | true | C02 |
| Headlines in `Suggested.lean` (unchanged) | `d=1` | `Sp_∅=LC(ℙ¹(K),A)/A`, `Sp_{s}=A`, length `2¹=2` | elaborates, 4 `sorry` warnings | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes: crystalline and ℓ-adic Frobenius polynomials agree, smooth projective over `𝔽_q` | components are smooth projective curves |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes, added in this pull request | yes, for `J_s`; `𝔽_{q^r}` by its base-change bullet | now derived from Dieudonné theory; see C01, C04 |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.4.38 | yes | yes: rational rigid–crystalline comparison, smooth proper | unchanged |
| Layer 4 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes | as above | — |
| Supplier contracts, line 1006 | PadicDifferentialEquationsAndRigidCohomology §RD.7.23 | yes | yes; the supplier's consumer list names §4.6 | credit to KM74: C01 |
| Supplier contracts, line 1007 | PadicPeriodRings §5.7 | yes, added in this pull request | yes: `A_cris`, `B_cris^+`, `B_st^+`, `θ`, `θ_0`, `φ`, `N` over every `C`; `C̆`-structure per section | — |
| Supplier contracts, line 1007 | PadicPeriodRings §7.5 | yes, added in this pull request | yes: `φ=1`, `φ=p^{−m}` (`m≥1`), the exact sequence, `p=2` included | — |

- Source locators read against the text: 2, CDN-CURVES Théorème 8.12 and its proof (CDN-CURVES lines 4542–4561), for §4.6, the one section the change touches. None of the fifteen sampled targets lies in changed or affected text.
- Supplier sections opened at this head: PadicDifferentialEquationsAndRigidCohomology §§RD.7.7 and RD.7.23 (statement, proof, *Needs:*, Checks); PadicPeriodRings §§5.1, 5.7 and 7.5; AbelianSchemesAndArithmeticModuli §§A6.8, A6.10, A6.11; AbelianSchemesAndArithmeticModuliPartII §F1.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.10, R07.2.20, R07.2.27 (headings).
- Pinned Tau Ceti `f98bd9c` opened: `GeneralizedSteinberg.lean`, `HyperplaneCocycles.lean`, and the `BDeRham` files holding `toBDeRhamPlus`.
- Record against the merge base: 8 layers, none removed, retitled or added; no heading and no Lean declaration removed. The one deleted bullet is the closed gap contract.
- Elaboration of `Suggested.lean`: `sorry` warnings only, at lines 131, 145, 159 and 272.
- Automatic checks: all pass. Dependency check: `depcheck: 28 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites or defines one it cites; this pull request drops none of its ids.
- Downstream use: not rerun; this is a review of a change, and no headline statement or Lean declaration is touched. The pull request's sentences about this folder (§RD.7.23 for §4.6; the period-ring contract kept with one sentence; Katz–Messing still named here) agree with this head.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared. The two objects the change touches are owned by suppliers and cited here: the endomorphism statement (PadicDifferentialEquationsAndRigidCohomology §RD.7.23) and the plus period rings over an arbitrary `C` (PadicPeriodRings §§5.7, 7.5).

Source independence: changed passages only; 2 passages compared with 1 source (the route of §4.6 and its statement with CDN-CURVES, proof of Théorème 8.12, CDN-CURVES lines 4542–4561), none shared beyond a statement of about a dozen words; the changed lines themselves hold citations and no source prose. Largest share CDN-CURVES, 123 of 312 source mentions; contents not compared, since no layer is added, removed or reordered. KM74 could not be read.

Research link: Layers 3–5 are the fundamental diagrams of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018); Layers 6–7 apply them to Drinfeld half-spaces and the Drinfeld tower (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII and Thorne (THO24). Rests on the README's summary and sources.

## Not verifiable

- KM74, Theorem 2: settled as uncertified and not read; what it states for crystalline cohomology could not be checked (C01 rests on the supplier's text at this head, not on the source).
- SS91, IS01, DS01, NAK84 and BW00: settled as uncertified; the change does not touch them.

## Source issues

- none

## For the human reviewers

- The planned-gap list of this package still names `gap:endomorphism-characteristic-polynomials` with supplier §RD.7.7; the README at this head cites §RD.7.23 instead, so the entry can be retired when this pull request merges.
- The pull request's branch has commits after `95512ee` (its description counts 23 README files; this head changes 19). This acceptance covers this folder at `95512ee`, with §RD.7.23 and PadicPeriodRings §§5.7, 7.5 as they stand there.
