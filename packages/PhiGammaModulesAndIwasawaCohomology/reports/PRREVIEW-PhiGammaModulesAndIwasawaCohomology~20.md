# Review of PhiGammaModulesAndIwasawaCohomology (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 151 changed lines since `8703658`. The new §§6.4–6.6, the changed Needs line of §6.0 and the new reference entries were read at every locator against Berger's *Limites de représentations cristallines*, Berger's *Représentations p-adiques et équations différentielles* and Wach 1996, every Check was recomputed (also at `p = 2`), and every supplier citation of the changed sections was opened on `main`. No statement is false or unsupported, so there is no finding; the three small corrections of the previous review are repaired. Accepted, with two small corrections (one on untouched text) and two format notes, none blocking; nothing is left for a human to decide beyond noting that a decision was applied.

## C01 — §6.5 uses "`V` is Hodge–Tate" for its semisimplicity step, and no cited section states it

The route of §6.5 (line 2760) ends: the action is semisimple because the quotient embeds in `(C⊗V)^{H_F}` "and `V` is Hodge–Tate". The Needs line cites PadicPeriodRings §§1.1–1.9 and 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4. PadicPeriodRings states no Hodge–Tate decomposition: its only mention is in its scope paragraph, which says PadicHodgeTheory adds Hodge–Tate descent, and PadicHodgeTheory consumes this roadmap, so it cannot be cited here. An implementer therefore has to find the step alone.

It does follow from what is cited, in two lines: `V` crystalline is de Rham (PadicPeriodRings §7.3, the crystalline-to-de Rham implication), and with `grⁱB_dR ≃ C(i)` (§3.3) the de Rham comparison gives `C⊗V ≅ ⊕_j C(−r_j)` in the standing convention; Ax–Sen–Tate (§1.2) then gives the `H_F`-invariants. The smallest repair is to replace "and `V` is Hodge–Tate" by that clause, for example "and `C⊗V ≅ ⊕_j C(−r_j)`, from PadicPeriodRings §§3.3 and 7.3".

## C02 — Untouched text: `Module.Dual.traceCompEquiv` (README, Exact supplier contracts, From Tau Ceti, line 3378) is not a declaration of the pinned Tau Ceti

The paragraph tells the reader to use `Module.Dual.traceCompEquiv` and `Module.Dual.traceCompEquiv_apply` in `TauCeti/RingTheory/Trace/Dual.lean`. At the pin that file declares only `Algebra.isPerfPair_mul_compr₂_trace` and `Module.Dual.apply_eq_zero_iff_forall_trace_eq_zero`; the equivalence `Hom_E(V,E) ≃ Hom_F(V,F)` is now `(Algebra.trace K L).dualTransferEquiv`, with `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` in `TauCeti/LinearAlgebra/Dual/Transfer.lean`. The pull request did not write this paragraph; it is for a separate pull request, which would name those declarations instead.

## N01 — The overview's new clause (lines 55–56) is the only place the guide to the layers cites section numbers

"Layer 6 also compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion" would say the same without them. Raised before; a matter of form only.

## N02 — Untouched text: the reference key Berger-Wach-2004 (References) names Wach, although Berger wrote the paper alone

With Wach-1996 now beside it, a reader may take the 2004 paper for joint work. A key such as Berger-2004 would avoid this, if the author wishes.

## Previous findings

The previous review (at `855180d`) had no finding. Its remarks at this head:

- C01 (§6.0's filtered comparison depends on §6.4, unsaid) — repaired: §6.0's Needs line now ends "§6.4 (1)–(2), for the filtered comparison", §6.4 says "is deduced from (1) and (2)", and §6.4's citation of §6.2 is narrowed to its two definitions.
- C02 (the inclusion of `D_cris(V)` in the Robba realization unnamed) — repaired: §6.4 states both inputs with locators (Berger-diffeq Theorem 3.6 and Proposition 3.7; Proposition 4.12 (5)) and its Needs line names §1.2.
- C03 (the description does not name this roadmap) — repaired: the description now names §§6.4–6.6, the two inputs, Wach 1996 and the new Needs clause of §6.0.
- N01 — not repaired (N01 above). N02 — untouched text, stands as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 header: `t = π∏φ^{s−1}(q)/p` | `p = 2`, first factor; partial products | `q/2 = (π+2)/2`, value `1` at `π = 0`; `((1+π)^{p^n}−1)/(p^nπ) → log(1+π)/π` | holds (Exemple I.3.3, p. 10) | none |
| §6.4 header: `B_F^+/φ^{s−1}(q) = B_rig,F^+/φ^{s−1}(q) ≅ F_s` | `p = 2, s = 1`; `p = 3, s = 1` | `q = π+2`, root `−2 = ζ₂−1`, quotient `F`; `q = π²+3π+3` vanishes at `ζ₃−1` | holds (Remarque I.3.1, p. 9) | none |
| §6.4 input: `D_cris(V) ⊆ D_rig(V)` without `t` | `V = ℚ_p(−1)`; `V = ℚ_p(1)` (excluded) | `te₋₁ ∈ B_rig^+e₋₁`; `t⁻¹e₁ ∉ D_rig(ℚ_p(1))`, and `ℚ_p(1)` is not positive | holds for positive `V` (Berger-diffeq Thm 3.6 with Prop. 3.7, last sentence) | none |
| §6.4 input: elementary divisors of `B_rig,F^+` | interval `[0,1)`, `K = F` | source: every `d×e` matrix over `B^I_K` is `P·diag(f_i)·Q`, `f_1 ∣ ⋯ ∣ f_d`; README states the square case | holds (Prop. 4.12 (5)) | none |
| §6.4 (1) | `V = ℚ_p(−1)` | invariants of `B_rig^+·πe₋₁`: `fπ ∈ ℚ_p·t`, giving `ℚ_p·te₋₁ = D_cris` | holds (II.2.1, p. 14) | none |
| §6.4 (2) | `V = E`; `ℚ_p(−1)`; `[F:ℚ_p]=2`, `(k₀,k₁)=(5,0)` | divisors `1`; `t/π`; coprime `f₀f₁ = (t/π)⁵` giving `1, (t/π)⁵` each `[E:F]` times, `m = [E:ℚ_p]` in all | holds (II.3.1, III.2.1) | none |
| §6.4 weights convention | source vs README | source: `r_j` opposites of weights with `ℚ_p(1)` of weight `+1`; README: `ℚ_p(1)` weight `−1`, `r_j` the weights | same integers | none |
| §6.5 statement and sign | `ℚ_p(−1)`, `s = 1`, `p` odd and `p = 2` | `γ(π)/π` at `ζ_p−1` is `1` (at `p = 2`: `((−1)^χ−1)/(−2) = 1`); eigenvalue `χ(γ)⁻¹`, `r = 1`; wrong sign gives `χ(γ)` | holds (III.2.2, p. 18) | none |
| §6.5 route, semisimplicity | provider of "Hodge–Tate" | PadicPeriodRings §§3.3, 7.3, 1.2 give `C⊗V ≅ ⊕C(−r_j)`; no section states it under that name | derivable, unnamed | C01 |
| §6.6 statement | Wach p. 380 item 4 with `r = 0`, Remarque a) p. 381; Berger III.4.1–III.4.2 | free rank-`d` `Γ`-stable `N`, trivial on `N/πN` ⇒ crystalline; Wach's `K ⊂ K_{0,∞}` holds for unramified `F`; equivalence gives `N = N(T)`, weights in `[0,h]` | supported | none |
| §6.6 Check, `Γ` condition | `N = πO_E[[π]]`, `χ(γ) = 1+p`, also `p = 2` | `φ^*N = qπA^+ = qN`, `h = 1`; `(γ−1)π = pπ+⋯` (at `p=2`: `2π+3π²+π³`) not in `π²O_E[[π]]` | true, discriminating | none |
| §6.6 Check `ℤ_p(−1)` | `N = πe₋₁ℤ_p[[π]]` | `φ(n) = qn`; `(γ(π)/π)χ(γ)⁻¹ ≡ 1` mod `π`; weight `1 ∈ [0,1]` | holds | none |
| §6.0 Needs (changed line) | statement loop §6.0 ↔ §6.4 | §6.4 uses existence, uniqueness, twist of §6.0; §6.0 uses §6.4 only for the filtered comparison | no cycle of statements | none |
| §6.1 (sampled, cited by the change) | Berger II.1.1, III.4.2 | II.1.1 with proof on pp. 11–13; III.4.2 on p. 21 | locators right | none |
| Headline `wittProjective_of_flat_phi` (unchanged) | elaborated type | binders as in the README; `sorry` the only warning | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.0 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `B_dR`, `B_cris`, `D_cris`, the crystalline predicate | citation unchanged by the pull request |
| §6.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `D_cris` (§6.1), crystalline predicate (§7.3), periods (§5) | none |
| §6.5 | PadicPeriodRings §§1.1–1.9 | yes, on `main` | yes: Ax–Sen–Tate (§1.2), Tate's calculation (§1.9) | "Hodge–Tate" not named there: C01 |
| §6.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `grⁱB_dR ≃ C(i)` (§3.3), crystalline ⇒ de Rham (§7.3) | none |
| §6.6 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: the crystalline predicate (§7.3) | none |

- Source locators checked against the text: 15 (Berger-Wach-2004: Exemple I.3.3, Remarque I.3.1, Propositions II.1.1, II.1.4, II.2.1, II.3.1, III.2.1, III.2.2, Définition III.4.1, Proposition III.4.2; Berger-diffeq: Théorème 3.6, Proposition 3.7, Proposition 4.12 (5); Wach-1996: Théorème p. 380, Remarque a) p. 381). Berger-Wach-2004 line 467 and line 481 cite the same Théorème 3.6 for the inclusion; line 296 cites §4.2 of that paper for the divisors.
- Library declarations opened at the pin: `TauCeti/RingTheory/Trace/Dual.lean` (two declarations, neither `traceCompEquiv`) and `TauCeti/LinearAlgebra/Dual/Transfer.lean` (`dualTransferEquiv`, `dualTransferEquiv_apply`). The change adds no Lean.
- Cross-roadmap citations resolved: 5 (table above), on `main`; WachLatticesOverTheCyclotomicTower's citations of §§6.4–6.6 at this head (its `Corollary of` lines for 6.4 and 6.5) match the three sections.
- Record: the README at the merge base has 8 layers; the head removes or retitles none and adds three sections at the end of Layer 6, before its Examples and Dependencies.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning; the pull request does not change the file against `main`, so the one-tactic probe was not repeated.
- Description: its sentences on this roadmap (the three sections, the two inputs, Wach 1996, §6.0's new Needs clause, no section lost or renumbered, no supplier gained, `Suggested.lean` unchanged) agree with the head.
- Downstream use: WachLatticesOverTheCyclotomicTower 6.4 (comparison after inverting `t`; one height bound gives crystallinity), 2 clauses: comparison → §6.4 consequence; criterion → §6.6. Its 6.5 (action of `Γ_s` modulo `φ^{s−1}(q)`), 1 clause → §6.5.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa, WachLatticesOverTheCyclotomicTower (and ShortGRH/CrystallineRepresentationsAndKisinModules §5.7, which adapts the same papers to Breuil–Kisin modules of a Kummer chart, a different object); the objects of §§6.4–6.6 have one owner, this roadmap; nothing shared.

Source independence: changed passages only; 10 passages compared with 3 sources (Berger-Wach-2004, Berger-diffeq, Wach-1996), none shared beyond formulas and statements of a dozen words (the sources are in French, the README's routes are its own summaries); largest share KPX, 90 of about 120 keyed mentions; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao; Layer 6's Wach modules (Wach 1996, Berger 2004) underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). Rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- none in the changed passages. The sampled sections outside the change and not affected by it (0.2, 1.1, 1.3, 2.3, 2.4, 2.6, 3.7, 5.4, 5.5, 6.2, 7.2, 7.3, 7.5, 7.8) were not re-read against their sources; §6.2 was read only for the two definitions §6.4 takes from it.

## Source issues

- **Gap** in Berger-Wach-2004 at Définition III.4.1, p. 21: the source defines a Wach module over `B_F^+` without an étaleness condition; it should require that the extension to `B_F` be an étale `(φ,Γ)`-module; affects a stated result; corrected in print at the author's errata, section 2.

## For the human reviewers

- The decision on published theorems leaving the family's roadmaps was applied: §§6.4–6.6 here state what the `Corollary of` lines of WachLatticesOverTheCyclotomicTower 6.4 and 6.5 cite.
