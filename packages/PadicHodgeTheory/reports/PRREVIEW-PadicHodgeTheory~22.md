# Review of PadicHodgeTheory (pull request #4880 at 8ee6911)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 85 changed lines since `a7c9b7b`. Every changed passage was read against its suppliers at this head and against the cited sources: the general perfect-residue base in the Conventions, §§0.6, 3.1, 3.3, 4.1, 4.3–4.5, 5.1, 5.3, 6.3, 6.4, 8.1 and 9.3, and the untouched passages that the new convention widens. No statement was found false or unsupported at the new generality, so the folder is accepted; there are seven small corrections and no format note, none blocking. The most useful one to act on is that the opening overview still says `K` is finite over ℚ_p, against the new Conventions. Nothing is left for a human to decide beyond the final approval.

## C01 — The opening overview still fixes `K` finite over ℚ_p, while the Conventions now make `K` any p-adic field with perfect residue field

A reader who stops at the overview takes the good-reduction criterion, the crystalline comparison and every unqualified `K` below as statements about finite extensions of ℚ_p; the Conventions and §§8.1, 9.3 now state them for every complete discretely valued `K` of mixed characteristic with perfect residue field. The overview sentence is "Throughout, `p` is any prime, 2 included, and `K` is finite over ℚ_p unless a statement says otherwise" (first paragraph, line 3); the Conventions (line 19) say "A p-adic field `K` is complete discretely valued of mixed characteristic with perfect residue field `k`". The pull request did not touch the overview, but it now contradicts it.

Replace the clause by the new standing hypothesis, for instance: "`K` is a complete discretely valued field of mixed characteristic `(0,p)` with perfect residue field, finite over ℚ_p where a statement says so (Weil–Deligne parameters, labelled weights, local duality, the last headline)".

## C02 — "Ohkubo, Theorem 3.1" in §4.4 names no paper, and in Ohkubo's note on Sen's theory Theorem 3.1 is Hyodo's cohomology computation, not Sen's Lie-algebra theorem

The new parenthesis in "Zero Sen operator and inertia" (line 830), "also Ohkubo, Theorem 3.1 for perfect residue field", sends the reader to a text the References do not list. The one candidate that could be read, S. Ohkubo, *A note on Sen's theory in the imperfect residue field case* (arXiv:0905.2151v1), has as its Theorem 3.1 the dimensions and generators of `H^q(G_K, C_p(n))` after Hyodo (Ohkubo line 203), for residue fields with a finite p-basis; it does not state that the Lie algebra of the inertia image is the smallest rational subspace containing the Sen operator.

The statement itself is supported at the new generality by the locator already there: Fontaine 2004, remark after Lemme 4.4, printed p.78, quotes Sen's theorem for a complete discretely valued `K` with perfect residue field (Fontaine2004 lines 73, 3122–3131). Either delete the parenthesis, or give the title, version and the right theorem number and add the paper to the References.

## C03 — The completed semistable evaluation is in §3.2.1 of Colmez–Dospinescu–Nizioł, not §3.2.2, and the paper is not in the References

In §0.6 (line 241) the new sentence cites "Colmez–Dospinescu–Nizioł, *Cohomology of p-adic Stein spaces*, §3.2.2". In arXiv:1801.06686v2 the rings `Â_st`, `B̂_st⁺`, the exact sequence `0→A_cr,n→Â_st,n→Â_st,n→0` (3.14) and the map `ι: B̂_st⁺→B_dR⁺` with `B_st⁺→B̂_st⁺→B_dR⁺` equal to `ι_ϖ` are in §3.2.1, "Period rings" (CDNStein lines 925–958); §3.2.2 defines overconvergent syntomic cohomology (line 961). The two entries for these authors in the References are other papers.

Cite §3.2.1 (with (3.14) for the exact sequence), say which version the number refers to, and add the paper to the References.

## C04 — The monodromy edge map of §0.6 is now stated over every p-adic field, but its locator proves it for finite `K/ℚ_p`

§0.6 now opens "For the general p-adic field", so the last paragraph (line 254) asks for the factorization of the edge map `((D⊗𝒦)/N)^(φ=p^r)→H¹(G_K,(D⊗B_st⁺)^(N=0))` through `D/ND` at that generality. Disegni–Liu's Appendix B fixes `K` finite over ℚ_p (DisegniLiu line 4926), and Lemma B.14 is proved there by reference to an earlier lemma in the same setting (line 5726). An implementer who opens the source finds a narrower statement than the target.

The general statement looks sound: Lemma B.13 rests on Breuil and Kato, who allow perfect `k`, and since `(B̂_st⁺)^(G_K)=𝒦` and `(D⊗B̂_st⁺)^(N=0)=(D⊗B_st⁺)^(N=0)`, the edge map is injective on `(D⊗𝒦)/N(D⊗𝒦)`; the factorization is then the injectivity of specialization on the `φ=p^r` part of this cokernel, a statement about `𝒦` alone. Say in the paragraph that the source assumes finite `K/ℚ_p` and that its argument uses only these inputs, or scope the edge-map target to finite `K/ℚ_p`.

## C05 — Four sentences still describe supplied interfaces as "finite-K" after the suppliers and this roadmap moved to the general base

They now disagree with the sentences beside them. In §0.5 (line 223): "for the finite-K de Rham/crystalline/semistable fixed fields", while §3.1 imports the same fixed fields "On the general p-adic base". In the Layer 0 Dependencies (line 262): "§§R07.P2–R07.P5 for the finite-K comparison interfaces", while §3.3 calls them "general-base comparison interfaces" and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 at this head is stated for a p-adic field with perfect residue field. In §3.1 (line 582): "it does not redefine those four finite-K dimension results". In the contract "From PadicLocalLanglandsForGL2Qp" (line 1534): "supplies, for finite `K/ℚ_p`, `D_dif^+(V)`", while that roadmap's §0.2 at this head constructs them "Over a general p-adic field".

Drop "finite-K" in the first three and replace "for finite `K/ℚ_p`" by "over a general p-adic field" in the fourth.

## C06 — The rewritten comparison in §4.3 lost its locator and the clauses that the supplier contract still attributes to it

The paragraph at lines 791–796 now asks only that the comparison with LocalGaloisDeformationRings §0.4 preserve "the compatible radius models" and be compatible with tensor products, duality, base change and the cyclotomic action, and it cites no source. The contract "From LocalGaloisDeformationRings" (line 1564) still says that this comparison "preserves these maps and the cyclotomic coefficient identification of §4.1, including integral and bounded subrings and the chart and inductive-limit topologies", and the text on `main` gave (B02, Thms. 1.2–1.3, pp.11–12; BI, §III.3, pp.24–25) for it.

Restore the locator, and either restate in §4.3 that the comparison preserves the coefficient identification of §4.1 with its integral and bounded subrings and topologies, or shorten the contract sentence to what §4.3 now states.

## C07 — Other open pull requests rewrite lines this one changes, and the description states no order

The tree-wide citation revisions open as #4396 and #4628 (and, by the same computation, #4186, #4189, #4349, #4355 and #4629) change this README; at the heads of #4396 and #4628 the Layer 5 Dependencies paragraph still reads "NoncommutativeAndEquivariantIwasawa §F.6 stage 3 supplies `N_dR(V)`", the line this pull request changes to "§F.6.3". Whichever merges second must be rebased, and a rebase of the other onto this one must keep §§F.6.1–F.6.4. Add a sentence to the description saying which is rebased on which.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: `K` complete d.v., mixed char., perfect `k` | `K=ℚ_p`; `K=W(F̄_p)[1/p]`; suppliers' base | PadicPeriodRings Conventions: same class; FFG §R07.3.0, Néron §5.3, Iwasawa §F.6.1/3/4 at head: same class | consistent | C01 (overview) |
| §0.6 map `S→Â_st`, `z↦[π^♭](1+X)⁻¹` | `X↦0` then `θ`; `e=1`, `π=p` | `E(π)=0`; image in PD ideal of `ker θ` and `X^[b]`; `u−p↦[p^♭](1+X)⁻¹−p`, `θ=0` | holds | none |
| §0.6 evaluation `X↦[π^♭]/π−1` | `z`; `log(1+X)`; `g(X)`; mod `Fil¹` | `z↦π`; `↦log([π^♭]/π)=ι_π(u_π)`; `g`: `[ε(g)][π^♭]/π−1` both sides; `Σa_nX^[n]↦θ(a₀)` | holds | C03 (locator) |
| §0.6 filtration `Fil^r Â_st` | against Breuil's `Fil^i` | both: `a_n∈Fil^(r−n)A_cris` for `n<r` (BreuilGriffiths lines 200–204) | agree | none |
| §0.6 exactness `0→B_cris⁺→B̂_st⁺→B̂_st⁺→0` | `N=−(1+X)/e·d/dX`; `e=2`; `log(1+X)` | kernel: constants; right inverse `X^[n]↦X^[n+1]`; `(1+X)⁻¹=Σ(−1)ⁿn!X^[n]`; `N(log(1+X))=−1/e` | holds; CDNStein (3.14) | none |
| §0.6 `lim R_l` = Breuil's `S` | `z^e` in PD ideal | `(z^e)ⁿ=n!(z^e)^[n]=0` mod `p^l` for large `n`; Breuil §4.1: `S⁰_min=lim R_n` | holds | none |
| §0.6 edge map (sampled) | source's base | Disegni–Liu: `K` finite over ℚ_p; B.13–B.15, fn. 40 on printed p.92 | true as far as checked; locator narrower | C04 |
| §4.4 zero Sen ⇔ finite inertia image (sampled) | `ℚ_p(1)`; unramified character of infinite order; `K=W(F̄_p)[1/p]` | Sen `1`, inertia infinite; Sen `0`, inertia trivial; `I_K=G_K` | holds; Fontaine p.78 | C02 |
| §4.5 labelled lattice "on the finite-base specialization" (sampled) | `K⊗E` for `K=W(F̄_p)[1/p]` | no finite set of embeddings; scoping needed and present | consistent | none |
| §5.3 Weil recipe on finite residue field (sampled) | `r_D(w)=w̄φ^(−α(w))` | `φ⁻¹Nφ=pN` ⇒ `r N r⁻¹=p^α N`; `Φ_K`: `q_K N` | holds; scope matches Iwasawa §F.6.4 | none |
| §6.3 ordinary ⇒ semistable over p-adic `K` (sampled) | extension of `ℚ_p` by `ℚ_p(1)`; reverse order | weight 1 ≥ 1 ⇒ `H¹=H¹_g`, Kummer classes semistable; reverse not ordinary | holds; B02 Cor. 6.3, Lemme 6.5, pp.62–63, `k` perfect | none |
| §6.4 weights {0,1} crystalline ⇔ p-divisible, all `p` (sampled) | `ℚ_2(1)`, `ℚ_p` over `W(F̄_p)[1/p]` | `V_p(μ_(p^∞))`, `V_p(ℚ_p/ℤ_p)` | holds; Liu Thm 1.0.1 p.662, `k` perfect | none |
| §8.1 crystalline comparison, general `K` | `ℙ¹`, `H²` | `ℚ_p(−1)`, `φ=p` on `H²_cris`; convention `ℚ_p(1)`: `p⁻¹` | holds; BMS Prop. 13.21 p.116, Thm 14.6 pp.121–122 | none |
| §8.1 algebraic model via completion | proper smooth over `W(F̄_p)` | generic fibre analytification = formal generic fibre needs properness, assumed | holds | none |
| §9.3 good reduction ⇔ crystalline, general `K` (sampled) | Tate curve `q=p` over `W(F̄_p)[1/p]`; `q=p^(pⁿ)` over `ℚ_p(μ_(pⁿ))` | `N≠0`, multiplicative; `p^n`-torsion generated by `ζ`, `p`: rational | holds; Coleman–Iovita p.3, BC Thm 7.1.13 p.90 | none |
| `potentiallyMultiplicativeTwistReduction` (headline) | elaborated type; one-tactic probe | `IsNonarchimedeanLocalField`+`CharZero`: finite over ℚ_p, as README; `simp`/`rfl`/`infer_instance`/`trivial` fail | unchanged, not padding | none |

- Source locators checked against the text: 14 (Breuil Lemme 2.1 and Cor. 4.1.3; Disegni–Liu B.13–B.15; CDN §3.2.1; BMS Prop. 13.21, Thm 14.6; Liu Thms 1.0.1, 2.2.1; Coleman–Iovita p.3; BC Def. 1.3.1, Thm 7.1.13, Thm 15.1.7; Fontaine 2004 p.78; B02 Cor. 6.3, Lemme 6.5; FO Prop. 6.62; Ohkubo Thm 3.1).
- Library declarations opened: none new; the one Lean statement is unchanged and its imports build at the pins.
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §§F.6.1, F.6.3, F.6.4; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P5, R07.3.0, R07.4.1, R07.1.25; PadicPeriodRings §§7.1–7.3; LocalGaloisDeformationRings §0.4; PadicLocalLanglandsForGL2Qp §0.2; NeronModelsAndSemistableAbelianVarieties §5.3; AInfCohomology §§AI.3.1, AI.5.1; SchemeAndStackFoundations §4.8; CrystallineCohomology §CR.6.1.
- Record: the README at the merge base and the head have the same 10 layers and the same headings; no item removed; §4.3's comparison item reworded (C06).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 177 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry`; `#check` of both declarations compared with the README, no binder lost.
- Downstream-use check: not run (review of a change; the headline statements are unchanged).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings; Breuil's `S` is owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 and cited, the cyclotomic norm field and overconvergence by NoncommutativeAndEquivariantIwasawa §F.6.1 and cited, the period rings and fixed fields by PadicPeriodRings and cited; nothing has two owners.

Source independence: changed passages only; 9 passages compared with 8 sources, none shared beyond statements the mathematics forces; largest share BC, 67 of about 176 abbreviated locators; arrangement not compared (the change adds, removes and reorders no layer).

Research link: Layers 7–8 are the comparison theorems of Scholze 2013, Bhatt–Morrow–Scholze 2018 and Česnavičius–Koshikawa; Layer 5 is Berger 2002/2008 and Colmez–Fontaine; §9.3 is the Coleman–Iovita and Breuil–Kisin–Liu good-reduction criterion. Rests on the README's sources and the texts read here.

## Not verifiable

- Kato, *Semi-stable reduction and p-adic étale cohomology*, §§2.2, 3.2–3.9: not opened; the formulas of §0.6 were checked against Breuil §2 instead.
- SGA 7 I, Exposé IX, Thm. 5.13: not opened; its statement was read in BC Thm 7.1.13.
- Ding, Lemma 2.1 (§4.5): the publisher's host is in no licence class for the sources service; the changed clause only scopes the sentence.
- Česnavičius–Koshikawa Thm 9.5 at the general base (§8.1, untouched paragraph): read only through AInfCohomology's standing hypotheses, which give `K` complete discretely valued with perfect residue field.
- The lemma of Langer that Disegni–Liu's Lemma B.14 refers to: not opened (C04).
- Which paper "Ohkubo, Theorem 3.1" means: the README gives no title (C02).

## Source issues

- none

## For the human reviewers

- none
