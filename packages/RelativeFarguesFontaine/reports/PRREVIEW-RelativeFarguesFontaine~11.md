# Review of RelativeFarguesFontaine (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The folder is identical to the head the previous review read, so I re-resolved the twelve retargeted citations (VectorBundlesAndIsocrystals §3.1, §6.5, §6.7) and every other supplier citation of the changed sections against this head, re-read the source locators of the changed sections (the sampled 6.14a in full), reran the dependency check and elaborated `Suggested.lean`. Every retargeted citation lands on the section that holds the cited unit and no statement changes. There are no findings; the previous review's two small corrections are not repaired and stand (the description overstates what was retargeted here; some backticked supplier names on the changed lines are declared nowhere); no format notes. Nothing is left for a human to decide.

## C01 — The description says titled citations now name their section, but in this roadmap more than a hundred titled citations of VectorBundlesAndIsocrystals stay layer citations

Not repaired since the previous review (the README and the sentence are unchanged). A reader of the description expects each citation of a single VectorBundlesAndIsocrystals unit to carry its section id; the README instead cites the same unit in both forms. The Needs lines of 6.11, 6.12 and 6.14 cite "§3.1, “GAGA for the relative schematic curve”", while the supplier list of Layer 6 (line 2356) still cites "Layer 3, “GAGA for the relative schematic curve”". Section 6.14a cites §6.5 for the integral Frobenius comparison, while the Needs line of 6.15 (line 2316), line 2356 and the scope paragraph (line 2638) cite "Layer 6, “Integral Frobenius and local-system comparison”". The Needs line of 6.13 (line 2250) cites "Layer 3, “Two affine charts and cohomological dimension one”", which stands in §3.3 at this head. By my count at least 113 titled citations remain layer citations (76 under Layer 0, 15 under Layer 2, 6 under Layer 3, 14 under Layer 5, 2 under Layer 6). The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. All of these citations still resolve: each title is a heading of the named layer at this head.

Either retarget the rest (Layer 0 “Ramified coefficient rings and coefficient changes” to §0.1, Layer 3 “Two affine charts …” to §3.3, Layer 6 “Integral Frobenius …” to §6.5, and so on), or add an entry to the description, for example: "RelativeFarguesFontaine: no layer is divided. Its citations of the GAGA and global-generation, integral Frobenius and integral group-torsor units of VectorBundlesAndIsocrystals in §§5.3, 6.11, 6.12, 6.14, 6.14a and 7.0 and in two supplier paragraphs name §3.1, §6.5 and §6.7; its other titled citations of that roadmap stay layer citations."

## C02 — Several backticked supplier names on the changed lines are declared nowhere

Not repaired since the previous review. These names read like declarations, and a reader who searches for them finds nothing:

- `RelativeBPair` in the statement and Needs line of 6.14 (lines 2254, 2264);
- `AInf.Yan` and `AInf.integral_robba_frobenius_descent` in the Needs line of 6.14a (line 2280) and in the supplier paragraph at line 2698, which also names `BKF.reconstruct_modification`;
- `tensorIsomTorsor` in the statement and Needs line of 7.0 (lines 2362, 2375).

None occurs in the README or `Suggested.lean` of the cited supplier (PadicHodgeTheory, AInfCohomology) or in the pinned Tau Ceti. The cited sections do state what is used: PadicHodgeTheory §7.5 has the relative B-pairs, §5.5 the tensor torsor, and AInfCohomology §AI.2.3 the units "Boundary neighbourhoods and section rings of Y^an" and "Integral Robba Frobenius descent and no-leg shtukas". So only the labels mislead. They were on `main` already; this change rewrote the lines they stand on (the same names recur in untouched lines 2268 and 2292). The smallest repair is to cite the units by their titles in prose (for example "AInfCohomology §AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas*"), or to say the names are proposed.

## Verified sound

| statement | instances tried | README side (computed) | source / supplier side (computed) | result | change |
|---|---|---|---|---|---|
| 5.3 crystalline boundary, changed bullet | both charts, weight 1 | g=Σ_{j≥1}π^{j−1}φ^{−j}f: φg=f+πg. g=−Σ_{j≥0}π^{−(j+1)}φ^j f: φg=πg+f | FS proof of II.2.5, p. 63: series converge on the two charts; VBI §3.1 holds global generation | holds | none |
| 6.11 untilt complement affine | a=1, A=C | complement Spec(R₁), neighbourhood affine; GAGA from VBI §3.1 | KL Hyp. 8.9.1, Lemma 8.9.3(a),(b), p. 187; VBI §3.1 "GAGA for the relative schematic curve" at line 754 | holds | none |
| 6.12 relative period rings | φ(t)=pt | φ(1/t)=p⁻¹·(1/t)≠1/t, so 1/t∉B_e | KL Def. 8.9.4, p. 187: R₁ complement, R₂ completion | holds | none |
| 6.14 bundles = relative B-pairs | rank 0; rank 1 | zero triple ↔ zero bundle; rank 1 triple is a lattice in R₃ | KL Thm 8.9.6, p. 188; PadicHodgeTheory §7.5 | holds | none |
| 6.14a normalized tail comparison (sample) | unit shtuka; u∈ℤ_p^×, u≠1; orbit direction | W(C♭)^{φ=1}=W(𝔽_p)=ℤ_p; u sends 1↦u≠1, fails normalization; removed set ⋃_{n≥0}φⁿ(x_C), leg φ⁻¹(x_C) | SW Def. 12.3.1, Rem. 12.3.2 p. 103 (DVR, uniformizer p, residue C♭, completion W(C♭)); Prop. 12.3.5 p. 104; Cor. 12.4.1 p. 105: same set, same leg, unique φ⁻¹-equivariant, meromorphic | holds | none |
| 6.14a ↔ VBI §6.5 | R=C♭ | three-way equivalence Robba φ-modules / W(C♭) φ-modules / finite free ℤ_p | SW Thm 12.3.4 p. 104 = KL 8.5.3; VBI §6.5 "Integral Frobenius and local-system comparison", line 1806 | covered | none |
| 7.0 torsor–tensor dictionary | G=𝔾_m; flat vs smooth | χ^{⊗n}, n≥0 only, so duals are needed; étale local triviality only for smooth G | SW Thm 19.5.1 pp. 178–179 (smooth clause), 19.5.2 pp. 179–180; VBI §6.7 "Integral group torsors and Frobenius", line 2005 | holds | none |
| C02 labels | grep in suppliers and pinned Tau Ceti | 5 names, 0 declarations | content in PadicHodgeTheory §§5.5, 7.5 and AInfCohomology §AI.2.3 | labels dangle | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (prose bullet) | VectorBundlesAndIsocrystals §3.1 | yes | yes: global generation after positive twists | not a Needs item |
| 6.11 | PadicHodgeTheory §7.5 | yes | yes: chartwise curves, untilt divisor, period rings | on main |
| 6.11, 6.12, 6.14 | VectorBundlesAndIsocrystals §3.1, “GAGA for the relative schematic curve” | yes | yes | id given by this pull request |
| 6.12 | PadicHodgeTheory §7.5 | yes | yes | |
| 6.14 | PadicHodgeTheory §7.5/RelativeBPair | section yes, label no | yes: relative B-pairs | C02 |
| 6.14a | AInfCohomology §AI.2.3 (`AInf.Yan`, `AInf.integral_robba_frobenius_descent`) | section yes, names no | yes: boundary neighbourhoods; no-leg descent | C02 |
| 6.14a; supplier paragraph | VectorBundlesAndIsocrystals §6.5, “Integral Frobenius and local-system comparison” | yes | yes: KL 8.5.3 comparison | |
| 6.14a | AdicSpacesPartIII R3.5 | yes | yes: bundles on sheafy Tate affinoids | |
| 7.0 | PadicHodgeTheory §5.5/tensorIsomTorsor | section yes, label no | yes: tensor torsor over a field | C02 |
| 7.0 | ReductiveGroups Layer 1 | yes | yes: representations = comodules | layer citation |
| 7.0 | SchemeAndStackFoundations §§1.15, 2.3 | yes | yes: torsors and torsor classes | |
| 7.0; supplier paragraphs | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes | yes, in its ℤ_p scope | 7.0 extends it to O_E |
| 7.0 | DiamondsAndVStacks §D2.9 | yes | yes: pro-étale and v vector bundles | |
| 7.0 | PerfectoidSpaces P3.17a.1–P3.17a.4 | yes | yes: sousperfectoid rings and spaces | |
| 7.0 | `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor` | yes, Tannaka/GroupFunctor.lean | yes | pinned Tau Ceti |

- Previous review: no findings; C01 and C02 not repaired (the folder is byte-identical to the head it read; none of the cited supplier folders changed since either).
- Source locators checked against the text: 11 (SW 12.3.1, 12.3.2, 12.3.4, 12.3.5, 12.4.1, 19.5.1, 19.5.2; KL 8.9.1, 8.9.3, 8.9.4, 8.9.6; FS II.2.5 proof); every printed page matches. Of the seeded sample only 6.14a falls in changed text; the other fourteen targets are untouched and unaffected.
- Cross-roadmap citations resolved: 15 rows above, all at this head; no id this README cites is dropped or defined only by another open revision. The other open pull request touching the folder adds one line to `metadata.toml` and merges with this head without conflict.
- Record check: 0 headings removed or retitled, 0 Lean declarations changed; all 8 layers of the merge-base README keep their ids.
- Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) exits 0 with 14 warnings, all `declaration uses sorry`; no `set_option`.
- Nothing outside the pull request's own roadmap folders changes. Downstream-use check not run (a review of the change).

Overlap check: read FarguesFontaineDiamonds, AInfCohomology, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals; the changed lines touch relative GAGA (owner VectorBundlesAndIsocrystals §3.1), the integral Frobenius comparison (owner VectorBundlesAndIsocrystals §6.5; no-leg descent AInfCohomology §AI.2.3; this roadmap owns only the normalized tail comparison of 6.14a) and ℤ_p group torsors (owner VectorBundlesAndIsocrystals §6.7; the O_E extension is 7.0 here). Nothing else shared.

Source independence: changed passages only; 6 passages (5.3 bullet, 6.11, 6.12, 6.14, 6.14a, 7.0) compared with 3 sources (SW, KL, FS), none shared beyond runs of three or four words the mathematics forces; largest share FS, 43 of the 100 source lines that open with a source key; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze, Geometrization of the local Langlands correspondence, and restate Scholze–Weinstein (2020) Lectures 12 and 19 and Kedlaya–Liu (2015) §8.9 in relative form; rests on the README's sources and SW pp. 103–105, 178–180.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
