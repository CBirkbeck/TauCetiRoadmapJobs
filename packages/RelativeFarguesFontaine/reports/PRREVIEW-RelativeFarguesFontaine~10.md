# Review of RelativeFarguesFontaine (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The change repoints twelve lines that cited VectorBundlesAndIsocrystals Layer 3 or Layer 6 so that they cite §3.1, §6.5 and §6.7, the sections this same pull request gives that roadmap. I checked each new id against that roadmap at this head, every supplier citation in the changed sections, and the source locators in them (Kedlaya–Liu, Scholze–Weinstein, Fargues–Scholze, Caraiani–Scholze, Deligne–Milne). I also ran the dependency check and elaborated `Suggested.lean`. Each retargeted citation lands on the section that holds the cited unit, and nothing in the mathematics changes. There are no findings, two small corrections (the description overstates how many citations were retargeted, and some backticked supplier names on the changed lines are declared nowhere) and no format notes. Nothing is left for a human to decide.

## C01 — The description says titled citations now name their section, but in this roadmap 105 titled citations of VectorBundlesAndIsocrystals stay layer citations

A reader who relies on the description will expect every citation of a single VectorBundlesAndIsocrystals unit to carry that unit's section id. Instead, the README now cites one unit in both forms. Section 6.14a cites the integral Frobenius comparison as VectorBundlesAndIsocrystals §6.5, while the Needs line of 6.15 (line 2316) and the supplier list (line 2356) still cite it as "Layer 6, “Integral Frobenius and local-system comparison”". The Needs line of 6.13 (line 2250) cites "Layer 3, “Two affine charts and cohomological dimension one”", which is §3.3 at this head. The description says "Citations elsewhere that name a single section's title or object now name that section". Here only the global generation/GAGA, integral Frobenius and integral group-torsor citations moved, on twelve lines. Of the README's 130 titled citations of that roadmap, 80 under Layer 0, 17 under Layer 2, 6 under Layer 3 and 2 under Layer 6 remain layer citations. The other 16 are under Layer 5, which has no numbered sections. All 130 still resolve: each title is a heading in the named layer at this head.

Either retarget the rest (for example Layer 0 “Ramified coefficient rings and coefficient changes” to §0.1, Layer 3 “Two affine charts …” to §3.3, Layer 6 “Integral Frobenius …” to §6.5), or narrow the sentence for this roadmap. Suggested wording: "In RelativeFarguesFontaine only the citations of the GAGA and global-generation, integral Frobenius and integral group-torsor units now name VectorBundlesAndIsocrystals §3.1, §6.5 and §6.7; its other titled citations remain layer citations."

## C02 — Several backticked supplier names on the changed lines are declared nowhere

These names read like declarations, but a reader who searches for them finds nothing:

- `RelativeBPair` in the statement and Needs line of 6.14 (lines 2254, 2264);
- `AInf.Yan` and `AInf.integral_robba_frobenius_descent` in the Needs line of 6.14a (line 2280) and in the supplier paragraph at line 2698, which also names `BKF.reconstruct_modification`;
- `tensorIsomTorsor` in the statement and Needs line of 7.0 (lines 2362, 2375).

None of them occurs in the cited supplier's README or `Suggested.lean` (PadicHodgeTheory, AInfCohomology), or in the pinned Tau Ceti or Mathlib. The sections they hang off do state what is used: PadicHodgeTheory §7.5 has the relative B-pairs, §5.5 the tensor-isomorphism torsor, and AInfCohomology §AI.2.3 the units "Boundary neighbourhoods and section rings of Y^an" and "Integral Robba Frobenius descent and no-leg shtukas". So only the labels mislead. These labels were already on `main`; this change only rewrote the lines they stand on. The same names recur in untouched lines 1976, 2268, 2292 and 2320. The smallest repair is to cite the units by their titles in prose (for example "AInfCohomology §AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas*"), or to mark the names as proposed.

## Verified sound

| statement | instances tried | README side (computed) | source / supplier side (computed) | result | change |
|---|---|---|---|---|---|
| 5.3 crystalline boundary, changed bullet (sample) | n=1; f in B_[0,1]; f in [ϖ]B_[1,∞] | g=Σ_{j≥1}π^{j−1}φ^{−j}f gives φg−πg=f; g=−Σ_{j≥0}π^{−(j+1)}φ^j f gives φg−πg=f | FS proof of II.2.5, p. 63: same series, same two-chart sequences with q and 1; VBI §3.1 holds global generation | holds | none |
| 6.11 untilt complement affine | a=1, A=C; E=W(𝔽_q)[1/p] | complement Spec(B_e), B_e=B[1/t]^{φ=1}; GAGA cited from VBI §3.1 | KL I Lemma 8.9.3(a),(b), p. 187; VBI §3.1 GAGA for affinoid perfectoid S, arbitrary E | holds | none |
| 6.12 relative period rings | φ(t)=pt; unit change z↦uz | 1/t has eigenvalue p⁻¹≠1, so 1/t∉B_e; R₂[1/(uz)]=R₂[1/z] | KL I Def. 8.9.4, p. 187: R₃=R₂[z⁻¹]; CS p. 33: Spec B_dR is the fibre product | holds | none |
| 6.14 bundles = relative B-pairs (sample) | rank 1 lattice t⁻¹B_dR⁺ at A=C; rank 0 | t⁻¹ lattice enlarges by one step: degree +1, O(1); rank 0 gives zero triple | KL I Thm 8.9.6(c), p. 188: triples (V₁,V₂,ι); CS Thm 3.5.1, p. 33: ⊗ and exact sequences | holds | none |
| 6.14a normalized tail comparison | unit shtuka; u∈ℤ_p^×, u≠1 | W(C♭)^{φ=1}=W(𝔽_p)=ℤ_p, since C♭ has p elements fixed by x↦x^p; u sends 1↦u, failing normalization | SW Prop. 12.3.5 p. 104, Cor. 12.4.1 p. 105: leg φ⁻¹(x_C), remove ⋃_{n≥0}φⁿ(x_C); Rem. 12.3.2: uniformizer p, completion W(C♭) | holds | none |
| 7.0 torsor–tensor dictionary | G=𝔾_m, V=χ; G=GL_n | ⊗-powers of χ give χⁿ, n≥0 only; χ⊕χ⁻¹ gives all χⁿ; GL_n case is local systems | SW Thm 19.5.1 pp. 178–179, 19.5.2 pp. 179–180; FS III.1.1 p. 88, footnote to O_E; DM 2.20(b), 2.21(b) p. 25 | holds | none |
| VBI §6.7 as supplier of 7.0 | flat versus smooth G over ℤ_p | 7.0 proves the flat O_E case itself (SW 19.5.1) and uses §6.7 "in its stated scope" | VBI §6.7: smooth affine G/ℤ_p, connected fibres; GL_n gives the integral local-system equivalence | covered | none |
| C02 labels | grep in suppliers and pins | `RelativeBPair`, `tensorIsomTorsor`, `AInf.Yan`, `AInf.integral_robba_frobenius_descent`, `BKF.reconstruct_modification`: 0 declarations | PHT §7.5 and §5.5, AInfCohomology §AI.2.3 state the content | labels dangle | C02 |
| Headline: ramified Dwork criterion (unchanged) | π=0 (over 𝔽_q), x=(0,0,…), x′=(0,1,0,…) | w₀=0 for both; w₁=x₀^q+πx₁=0 for both | README negative control: torsion-freeness needed | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (prose bullet) | VectorBundlesAndIsocrystals §3.1 | yes | yes: global generation after positive twists | not a Needs item |
| 6.11 | PadicHodgeTheory §7.5 | yes | yes: chartwise Proj, untilt Cartier divisor, B_e and B_dR⁺ | on main |
| 6.11, 6.12, 6.14 | VectorBundlesAndIsocrystals §3.1, “GAGA for the relative schematic curve” | yes | yes: bundle GAGA for affinoid perfectoid S, arbitrary E | id added by this pull request |
| 6.12 | PadicHodgeTheory §7.5 | yes | yes: completed ring and complementary ring | |
| 6.14 | PadicHodgeTheory §7.5/RelativeBPair | section yes, label no | yes: relative B-pairs and the bundle equivalence | C02 |
| 6.14a | AInfCohomology §AI.2.3 (`AInf.Yan`, `AInf.integral_robba_frobenius_descent`) | section yes, names no | yes: boundary neighbourhoods of Y^an; no-leg descent (SW 12.3.1–12.3.5) | C02 |
| 6.14a; supplier paragraph | VectorBundlesAndIsocrystals §6.5, “Integral Frobenius and local-system comparison” | yes | yes: KL 8.5.3 comparison; at R=C♭ it is SW 12.3.4 | |
| 6.14a | AdicSpacesPartIII R3.5 | yes | yes: bundles on sheafy Tate affinoids | |
| 7.0 | PadicHodgeTheory §5.5/tensorIsomTorsor | section yes, label no | yes: finite-type tensor-torsor comparison over a field | C02 |
| 7.0 | ReductiveGroups Layer 1 | yes | yes: representations = comodules | Layer 1 not divided here |
| 7.0 | SchemeAndStackFoundations §§1.15, 2.3 | yes | yes: torsors and torsor classes | |
| 7.0; supplier paragraphs | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes | yes, for smooth affine G/ℤ_p with connected fibres | 7.0 extends it |
| 7.0 | DiamondsAndVStacks §D2.9 | yes | yes: pro-étale and v vector bundles | |
| 7.0 | PerfectoidSpaces P3.17a.1–P3.17a.4 | yes | yes: sousperfectoid rings and spaces | |
| 7.0 | `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor` | yes, Tannaka/GroupFunctor.lean | yes: points ≅ tensor automorphisms | pinned Tau Ceti |

- Source locators checked against the text: 16 (KL I 8.9.3, 8.9.4, 8.9.5, 8.9.6, 4.1.13, 8.8.19; SW 12.3.1, 12.3.2, 12.3.4, 12.3.5, 12.4.1, 19.5.1, 19.5.2; FS II.2.5 proof, III.1.1 with footnote; CS 3.5.1; DM 2.20(b), 2.21(b) with footnote 11). Every printed page matches.
- Retargeted ids: VectorBundlesAndIsocrystals at this head has "GAGA for the relative schematic curve" and "Global generation and vanishing after positive twists" in §3.1, "Integral Frobenius and local-system comparison" in §6.5 and "Integral group torsors and Frobenius" in §6.7. On `main` those layers carry no numbered sections, so the ids come from this pull request's own change to that roadmap.
- All 130 titled citations of VectorBundlesAndIsocrystals in the README resolve at this head: each title is a heading in the named layer or section.
- Cross-roadmap citations resolved: 16 rows above, all to roadmaps on `main`. No other pull request drops or redefines an id this README cites. The other open pull request that changes this roadmap (`meta: mark the core roadmaps`) merges cleanly with this head.
- Pinned library declarations opened: `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor` (Tannaka/GroupFunctor.lean). The five C02 labels were searched in the pinned Tau Ceti and Mathlib with no hits.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged by this pull request) exits 0 with 14 warnings, all `declaration uses sorry`, and 0 errors. The file has no `set_option`.
- Downstream-use check: not run, because this is a review of the change. Nothing outside the roadmap folders changes.

Overlap check: read FarguesFontaineDiamonds, AInfCohomology, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals. The changed lines touch three shared objects, each with one owner:
- relative GAGA is owned by VectorBundlesAndIsocrystals §3.1;
- the integral Frobenius comparison is owned by VectorBundlesAndIsocrystals §6.5, and the no-leg descent at C♭ by AInfCohomology §AI.2.3 (this roadmap owns only the normalized tail comparison of 6.14a);
- ℤ_p group torsors are owned by VectorBundlesAndIsocrystals §6.7, and their O_E extension by this roadmap's 7.0.

Nothing else is shared.

Source independence: changed passages only. 9 passages (5.3 bullet, 6.11, 6.12, 6.14, 6.14a, 7.0 and three supplier paragraphs) were compared with 5 sources (KL I, SW, FS, CS, DM); the longest shared run is four words, forced by the mathematics. The largest share of locators is FS, 55 of 193. Contents were not compared, because the change adds, removes or reorders no layer.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze (2021) on Bun_G and Hecke operators, to Scholze–Weinstein (2020) Lectures 12–14 and 19, and to Caraiani–Scholze (2017) §3.5, where KL Theorem 8.9.6 defines the Newton stratification. Rests on the README's motivation, CS p. 33 and FS p. 88.

## Not verifiable

- none

## Source issues

- **Misprint** in FS at Definition/Proposition III.1.1, printed p. 88: the source credits the adic-space torsor equivalence to Scholze–Weinstein, Berkeley lectures, Proposition 19.5.1; it should be Theorem 19.5.2 (19.5.1 is the scheme case); affects nothing.

## For the human reviewers

- none
