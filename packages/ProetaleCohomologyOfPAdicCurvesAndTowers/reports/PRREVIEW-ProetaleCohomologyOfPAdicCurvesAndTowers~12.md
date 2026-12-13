# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #5289 at 59bc19d)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 43 lines changed since `95512ee`, which close the two remaining supplier gaps. The citations that replace them resolve: PadicPeriodRings §§5.7 and 7.5, AInfCohomology §AI.0:period-comparison.1 and CohomologyComparisonsPartII §4.6 exist and state what §§1.2–1.4, 3.2–3.3 and 5.3 use. One finding: the Conventions now fix an arbitrary section `s: k_C → O_{C^♭}`, but when a discretely valued `K ⊂ C` is in play (§1.4, Layer 5) the section has to extend the one that `K` determines, or the right vertical maps are not defined and `G_K` does not act. Two small corrections and one format note are carried from the previous review and do not block; the title and description agree with this head. One bookkeeping point is left to the human reviewers.

## R01 (P2) — The section `s` fixed in the Conventions must extend the section determined by `K`; for an arbitrary `s` the maps `θ ⊗ ι_HK` of §1.4 and Layer 5 are not defined and `G_K` does not act on `B_st^+ ⊗̂_F M`

The Conventions (line 26) say "Fix also a ring section `s: k_C → O_{C^♭}` of the residue map", with no condition, and make `B_cris^+` a `C̆`-algebra through `W(s)` and `C̆` a subfield of `C` through `θ ∘ W(s)`. §1.4 (line 184) then takes a discretely valued `K ⊂ C` with perfect residue field `k` and `F = W(k)[1/p] ⊂ C̆`, and Layer 5 does the same with `C` the completion of `K̄`. Now `F` reaches `C` in two ways: as `F ⊂ K ⊂ C`, and through `θ ∘ W(s)`. The right vertical map `θ ⊗ ι_HK^ϖ: B_st^+ ⊗̂_F M → C ⊗̂_K M_dR`, with `ι_HK^ϖ` defined on `K ⊗̂_F M`, is `F`-balanced only when the two agree, and the `G_K`-compatibility of the comparison of §5.4 (and of the diagrams of §§4.2 and 5.5) needs `W(s)(F)` to be fixed by `G_K`. Neither holds for every `s` once `k` is not algebraic over `𝔽_p`, a case the Conventions and Layer 5 admit.

An instance: let `k` be the perfection of `𝔽_p(T)`, `K = F = W(k)[1/p]`, `C` the completion of `K̄`. The inclusion `W(k) ⊂ O_C` gives the section `s_K(x) = ([x^{1/p^n}] mod p)_n` of `k`. Put `s′(T) = s_K(T)·ε` with `ε = (1, ζ_p, ζ_{p²}, …)`; its residue is `T`, so it extends to a section of `k_C` by the construction of PadicPeriodRings §5.7. Then `θ(W(s′)[T^{1/p}]) = (s_K(T)^{1/p} ε^{1/p})^♯ = ζ_p·[T^{1/p}]`, while the inclusion gives `[T^{1/p}]`. So `θ ⊗ ι_HK` takes the values `ζ_p[T^{1/p}]θ(b) ⊗ ι(m)` on `[T^{1/p}]b ⊗ m` and `[T^{1/p}]θ(b) ⊗ ι(m)` on `b ⊗ [T^{1/p}]m`, which differ. And `g ∈ G_K` sends `W(s′)[T^{1/p}] = [s_K(T)^{1/p}][ε^{1/p}]` to `[s_K(T)^{1/p}][ε^{χ(g)/p}]`, a different element unless `χ(g) ≡ 1 mod p`. For `k_C = 𝔽̄_p` (Layers 6–7, `K` finite over `ℚ_p`) the section is unique and nothing is lost.

The smallest change is one sentence in the Conventions: whenever a complete discretely valued `K ⊂ C` with perfect residue field `k` is given, `s` is taken to restrict on `k` to `s_K`, so that `θ ∘ W(s)` restricted to `F` is the inclusion `F ⊂ K ⊂ C`. Such an `s` exists by the argument of PadicPeriodRings §5.7 run over `k` in place of `𝔽_p` (a transcendence basis of `k_C` over `k`, then Hensel and Zorn). When `C` is the completion of `K̄`, `k_C = k̄` is separable algebraic over `k`, so the extension is unique by Hensel's lemma, hence `G_K`-equivariant; say so, since Layer 5 uses it. The relative existence statement is not in §5.7 as it stands (it lifts a transcendence basis over `𝔽_p`); state it here in the Conventions, or as a clause of a new section at the end of Layer 5 of PadicPeriodRings.

## C01 — Untouched text: §4.6, two steps between §RD.7.23 and the component curve are not cited

The route of §4.6 uses that `H¹_ét(Y_s^sp, ℚ_ℓ)` and `H¹_cris(Y_s^sp)` are similar representations of `End(J_s)`. PadicDifferentialEquationsAndRigidCohomology §RD.7.23 gives equal characteristic polynomials of each endomorphism on `V_ℓ J_s` and on rational crystalline `H¹` of `J_s`. Two inputs remain: the identification of `H¹_crys` of a smooth proper curve with that of its Jacobian, compatibly with endomorphisms, which no roadmap states; and the semisimplicity of `End⁰(J_s)`, which AbelianSchemesAndArithmeticModuli §A6.8 states and the *Needs:* line of §4.6 (line 486) does not cite. For a separate pull request: cite §A6.8, and cite an owner for the first input or add it as a section of CrystallineCohomology.

## C02 — Untouched text: `Suggested.lean` defines carriers that the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.TitsSystem.steinbergRelations`, `TauCeti.TitsSystem.steinbergRelations_le_comap` and `TauCeti.TitsSystem.generalizedSteinberg` (`TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean`) and `TauCeti.hyperplaneCocycles` (`TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.lean`). The local definitions of the same names give a reader two carriers for one object. For a separate pull request: state the four `sorry`'d theorems on Tau Ceti's carriers, or keep the local definitions and state the comparison; in either case name the declarations on an *In Tau Ceti:* line in §§0.3 and 0.5.

## N01 — Untouched text: many source locators give line numbers of a text extraction

Seventy-five lines of the README carry such locators, among them the changed Conventions line ("CDN-CURVES line 586"). A reader holding the paper cannot resolve them; the theorem, remark, section or footnote number beside each is enough.

## Previous findings

The previous review (of `95512ee`) had no finding; its five small corrections and its format note are accounted for here.

- C01 (credit to KM74 Theorem 2) — repaired: the supplier line for §RD.7.23 no longer names KM74, and the reference entry reads "cited by locator for … §RD.7.7 (the Katz–Messing equality of Frobenius polynomials)".
- C02 (two inherited gaps) — repaired, with a new problem: no gap token or contract remains; §§5.7, 7.5, AInfCohomology §AI.0:period-comparison.1 and CohomologyComparisonsPartII §4.6 are cited. The section `s` is fixed without the compatibility with `K`: R01.
- C03 (*Needs:* lines without §§5.7, 7.5) — repaired: §§1.2, 1.4, 3.2 cite "§§3.1–3.3, 5.1, 5.5–5.7", §§1.3 and 3.3 add §7.5, and the Dependencies of Layers 1 and 3 follow.
- C04 (§4.6, two uncited steps) — not repaired: untouched; written again as C01.
- C05 (local Steinberg carriers) — not repaired: untouched; written again as C02.
- N01 (extraction line numbers) — not repaired: untouched; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `θ ∘ W(s)` makes `C̆` a subfield of `C` | kernel of `W(k_C) → O_C` | a prime of the DVR `W(k_C)` not containing `p` (`p ↦ p ≠ 0`), so `0` | true | none |
| Conventions: `θ_0 ∘ W(s) = id`, `φ ∘ W(s) = W(s) ∘ σ` | functoriality of `W` | `W(r) ∘ W(s) = W(r ∘ s) = W(id)`; Witt Frobenius is natural | true, as §5.7 *Unramified constants* | none |
| Conventions: `θ_0(p̃_r) = 0`, `r > 0` | `r = 1` | `θ_0([p^♭]) = [r(p^♭)] = [0] = 0`; `θ([p^♭]) = p` | true, §5.7 first Check | none |
| Conventions with §1.4, Layer 5: arbitrary `s` and `F ⊂ K ⊂ C` | `k` = perfection of `𝔽_p(T)`, `s′(T) = s_K(T)ε`; `k_C = 𝔽̄_p` | `θ(W(s′)[T^{1/p}]) = ζ_p[T^{1/p}]` against `[T^{1/p}]`; `g` moves `[ε^{1/p}]` to `[ε^{χ(g)/p}]`; over `𝔽̄_p` `s` unique | fails for `s′` | R01 |
| §1.4: `ι_ϖ`, `ι_p` are `B_cris^+`-algebra maps with `θ(ι(u)) = 0` | `u ↦ log([p^♭]/p)` | `θ([p^♭]/p) = 1`, so the series lies in `ker θ` of the complete DVR; no injectivity claimed or used | true | none |
| §1.3 second bullet against §7.5 | `m = 1`, `m = 0` | `(B_cris^+)^{φ=1} = ℚ_p` is §7.5(1); `φ = p^{−1}` gives `0` by §7.5(2); at `m = 0` the element `1` is fixed | true | none |
| §5.3 route against CohomologyComparisonsPartII §4.6 | chart `xy = π^h`, `h > 1`; Drinfeld half-plane model; `p = 2` | admitted (`1 ≤ h ≤ e`); non-quasi-compact admitted; bound `Nr + c_p` with enough roots, `d` bounded for `p = 2` | hypotheses cover §5.3 | none |
| §5.3: a weak formal piece enters through its completion | `A^†` against `Â` | `A^†/p^n = Â/p^n`; §4.6's `S′_n(r)` depends only on the reductions | true | none |

The rows of the previous review for untouched statements stand as in that review, of `95512ee`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PadicPeriodRings §5.7 | yes, added in this pull request | yes: `θ`, `θ_0`, sections `s`, `W(s)`, `σ`-semilinearity, uniqueness over `𝔽̄_p` | no section relative to `k`: R01 |
| §1.2 *Needs:* | PadicPeriodRings §§5.5–5.7 | yes | yes: `B_cris^+`, `B_st^+ = B_cris^+[u]` over every `C` | — |
| §1.3 *Needs:* | PadicPeriodRings §§7.4–7.5 | yes | yes: §7.5(1)–(3) for the second bullet and the Checks | — |
| §1.4 *Needs:* | PadicPeriodRings §§5.5–5.7 | yes | yes: Teichmüller logarithms with `φ = p`, `θ(log[x]) = log(x^♯)`, `log[ε] = t` | — |
| §1.4 *Needs:* | AInfCohomology §AI.0:period-comparison.1 | yes, on `main`, unchanged by this pull request | yes: `A_cris → B_dR^+` for general `C`, complete DVR, lift of finite extensions of `W(k)[1/p]` | supplier earlier in the order |
| §3.2 *Needs:* | PadicPeriodRings §§5.5–5.7 | yes | yes | — |
| §3.3 *Needs:* | PadicPeriodRings §§5.5–5.7, 7.5 | yes | yes | — |
| §5.3 *Needs:* | CohomologyComparisonsPartII §4.6 | yes, added in this pull request | yes: bounds `A(e,p,r)` and `Nr + c_p` on formal nearby cycles, completed charts | its consumer list names §5.3 |
| Dependencies of Layers 1, 3, 5 | the same sections | yes | as above | — |
| Supplier contracts | PadicPeriodRings §§5.7, 7.5; AInfCohomology §AI.0:period-comparison.1; CohomologyComparisonsPartII §4.6; PadicDifferentialEquationsAndRigidCohomology §§RD.7.7, RD.7.23 | yes | yes | KM74 now credited for §RD.7.7 only |

- Supplier sections opened at this head: PadicPeriodRings §§5.7 and 7.5 in full; AInfCohomology Layer AI.0:period-comparison (identical to `main`); CohomologyComparisonsPartII §4.6 in full and its consumer list.
- Source locators read against the text: none; the changed lines hold citations of roadmaps, and none of the fifteen sampled targets lies in a changed passage.
- Record against the merge base: 8 layers, none removed, retitled or added; no heading and no Lean declaration removed.
- Elaboration of `Suggested.lean` (unchanged since `95512ee`): `sorry` warnings only, at lines 131, 145, 159 and 272.
- Automatic checks: all pass for this folder (no gap token, no contract). Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Overlaps: #5417 also changes this roadmap and merges cleanly with this head; no id cited here is dropped or defined only by an open revision; this pull request drops none of its ids.
- Title and description against this head: the table rows for PadicPeriodRings §§5.7, 7.5, CohomologyComparisonsPartII §4.6 and §RD.7.23, and the note on how this roadmap closes its two period gaps (the section in the Conventions, AInfCohomology for `A_cris → B_dR^+`, "algebra map" in §1.4, weak formal schemes through completions), agree with the folder; 24 README files changed, as stated.
- Downstream use: not rerun; this is a review of a change, and no headline statement or Lean declaration is touched.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared. The objects the change touches are owned by suppliers and cited here: the plus period rings and eigenspaces over an arbitrary `C` (PadicPeriodRings §§5.7, 7.5), `A_cris → B_dR^+` (AInfCohomology §AI.0:period-comparison.1), the formal bounded comparison (CohomologyComparisonsPartII §4.6).

Source independence: changed passages only; 4 passages compared with 1 source (the Conventions sentence, the §1.4 bullet and the §5.3 route with CDN-CURVES and CDN-STEIN at the places they cite), none shared; the changed lines are citations of roadmaps and the roadmap's own wording. Largest share CDN-CURVES, 123 of 312 source mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 are the fundamental diagrams of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018); Layers 6–7 apply them to Drinfeld half-spaces and the Drinfeld tower (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII and Thorne (THO24). Rests on the README's summary and sources.

## Not verifiable

- KM74: settled as uncertified and not read; the README now cites it only for §RD.7.7.
- SS91, IS01, DS01, NAK84 and BW00: settled as uncertified; the change does not touch them.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's folder reports 24 files; they lie in the other roadmap folders of this pull request, which are its own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- The planned-gap list of this package still names `gap:endomorphism-characteristic-polynomials` with supplier §RD.7.7; the README at this head cites §RD.7.23 instead, so the entry can be retired when this pull request merges.
