# Review of CstConjectureForDaggerVarieties (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `e63e000`. The change replaces two declared supplier gaps with citations of units that this pull request adds to its suppliers. The BC inverse-limit contract used by §§4.1 and 4.3 becomes *Countable inverse systems of BC objects* in VectorBundlesAndIsocrystals, and the dense-presentation contract used by §5.4 becomes VectorBundlesAndIsocrystalsPartII §2.15. Both units exist at this head, state what the consumer uses with hypotheses that cover the use, and are supplied downward; no statement, layer or Lean declaration of the roadmap changes. Accepted; there are two small corrections (the new citations use a layer label "VB3" that the supplier does not have, and one remark on the 21 gaps inherited from main), one format note and one question for the author, none blocking. Nothing is left for a human to decide.

## C01 — The new citations place the units in "VB3", a label VectorBundlesAndIsocrystals does not use

A reader who looks for "VB3" in VectorBundlesAndIsocrystals finds nothing. That README numbers its layers 0–6, and the two units sit in its Layer 5, under the group *Countable limits and bounded period targets*. The label also clashes with another scheme: IgusaVarietiesAndTorsionConcentration (README line 2364) numbers the same roadmap VB−1–VB4, where VB3 would be its Layer 4. The units' titles still identify them, so nothing is lost beyond the extra search. The change writes the label four times: in the *Needs:* of §4.1 (line 705) and of §4.3 (line 733), in the Dependencies of Layer 4 (line 809), and in the contract at line 998.

VectorBundlesAndIsocrystalsPartII §2.15, added by the same pull request, already cites the parent as "VectorBundlesAndIsocrystals, Layer 5, *…*". Both open tree-wide revisions of this README (#4628 and #4629) replace every existing "VectorBundlesAndIsocrystals VB3" with "Layer 5". Writing "VectorBundlesAndIsocrystals Layer 5, *Countable inverse systems of BC objects*" in these four places would make them resolvable now, and would spare the second of the two pull requests to merge from rewriting them.

## C02 — Untouched text: 21 supplier gaps inherited from main are still declared in the supplier contracts

`## Exact supplier contracts` and the sections that cite it still declare these 21 gaps as "must provide" contracts:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- PadicHodgeTheory: proper-pair-resolution-over-c, acyclic-arithmetic-period-hom, bounded-arithmetic-subfiltration, positive-crystalline-hom.
- VectorBundlesAndIsocrystals: period-lattice-gluing.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, de-rham-quotient-splitting, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

The change introduces none of them and removes two (bc-countable-inverse-limits, qbc-pairs) without leaving any trace. The repair, in a separate pull request, is the one this change applies to its two gaps: state each in its supplier as a new section at the end of the layer the contract names, and cite it; or state it in this roadmap where it is special to it.

## N01 — The rewritten contracts keep locators that give a line of a text extraction

The two rewritten contracts end "(CN25 Remark 3.15, line 764)" (line 998) and "(CN25 Theorem 9.8 proof, p.57, CN25 lines 2829–2835)" (line 1006). A reader of the manuscript or the journal cannot follow "line 764". The remark number and the page already give the place (Remark 3.15 is on p. 16), so the line numbers can be dropped. The same form occurs 57 times in the README, unchanged since the last review's format note.

## Questions for the author

- Which section gives the B_st half of §5.4's step "their maps to B_dR and B_st vanish" for the finite torsion pieces? The cited *VS Hom vanishing from torsion period modules* (VectorBundlesAndIsocrystals, Layer 5) and VectorBundlesAndIsocrystalsPartII §2.15 cover only B_dR⁺ and B_dR targets. The natural-period-hom contract compares TVS with VS Hom for P = B_st but proves no vanishing. The step needs a natural injection B_st(Λ) ⊂ B_dR(Λ) on sympathetic algebras, which CN25 uses on C-points (Introduction, p. 2). Is that injection meant to be part of the natural-period-hom contract? What stopped me: neither the contract nor any section at this head says so. The text is untouched by this change.

## Verified sound

Previous findings. The previous AI review of this folder (of an earlier pull request) had no finding. Its one format note, on extraction line numbers in CN25 locators, is not repaired: see N01, now on two rewritten lines.

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Contract (line 998) = VectorBundlesAndIsocrystals Layer 5 *Countable inverse systems of BC objects* | Constant tower ℚ_p, identity maps: δ(a)_n=a_n−a_(n+1); section a₀=0, a_n=−Σ_(k<n)b_k gives δ(a)_n=b_n; ker=constants=ℚ_p; H̃¹=0, H̃⁰=ℚ_p. | Holds; matches §4.1 Check |
| Same, degenerate towers | W_n=C with zero transitions: images 0 for m>n, lim=0, δ(a)=a onto. W_n=ℚ_p^n with projections: lim=ℚ_p^ℕ (product topology), contains (p^(−n)); δ onto. | Holds |
| Same, negative control | V_n=⊕_(j≥n)ℚ_p with inclusions: images never stabilise, so not BC; lim=0, R¹lim≅ℚ_p^ℕ/ℚ_p^(ℕ)∋[(1,1,…)]≠0. | Artinian hypothesis needed; consumer cites it |
| Same: degrees of the complex | Supplier: [∏W_n→∏W_n] in degrees 0,1. §4.1 Check: Cone(1−shift)[−1] in degrees 0,1, so (H⁰,H¹)=(ℚ_p,0). | Conventions agree |
| §4.3 criterion (Needs changed) | Constant exhaustion: all R¹lim=0. Dagger disc, r=i=1: A=H=O(D)/C, H/A=0 is BC, R¹lim=0. CN25 Lemma 8.10 proof uses Remark 3.15 for the BC quotient. | Supplier unit gives exactly that step |
| Contract (line 1006) = VectorBundlesAndIsocrystalsPartII §2.15 | M=B_m: F(M) has largest element M, union=𝐌(Λ). m=1, M=c₀(ℕ,C): union = finite-span sequences; (p^i e_i)∈c₀ not in union, so dense and proper. | Statement and Checks hold |
| §2.15, Hausdorff hypothesis | Q=𝐌/D, quotient topology indiscrete: projection continuous, natural, nonzero, zero on every 𝐍. Q=B_dR (Hausdorff): g=0. | Hypothesis needed; contract states it |
| §2.15 hypotheses vs the contract | Supplier: Q in Hausdorff nonarchimedean locally convex ℚ_p-spaces with continuous transitions. Contract: Hausdorff locally convex. LH(C_ℚ_p) is nonarchimedean throughout. | Covers the use |
| §5.4 headline (sampled), CN25 Theorem 9.8, p. 57 | Point: Hom_TVS(ℚ_p,B_st)=B_st=Hom_(Fⁿʳ)(Fⁿʳ,B_st); same with B_dR. Dagger disc, i=1: H¹_HK=H¹_dR=0, and §2.15 gives Hom from the torsion Pair O(D)/C =0. | Both sides agree |
| §5.4, P¹, i=2 | H²_proét=ℚ_p(−1) constant: Hom_TVS=B_st and B_dR (rank 1); H²_HK=Fⁿʳ, H²_dR=B_dR⁺, giving B_st and B_dR. | Agree |
| Locators of the changed and affected text | Remark 3.15: CN25 line 764, printed p. 16. Lemma 8.10, Remark 8.11, footnote 22: lines 2623–2654, p. 53. §8.2.1: line 2574, p. 52. Theorem 9.8: line 2821, p. 57; proof lines 2824–2853, p. 57. | All correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 *Needs:* | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5 (README line 1600) | yes: R¹lim=0 for BC towers in VS and, at each Λ, in the left heart | label "VB3" (C01) |
| §4.3 *Needs:* | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5 (README line 1600) | yes, for the BC lifts of H_n/A_n with BC transition maps (CN25 footnote 22) | label "VB3" (C01) |
| Layer 4 Dependencies | same unit | yes | list entry | label "VB3" (C01) |
| §5.4 *Needs:* | VectorBundlesAndIsocrystalsPartII §2.15 | yes (README line 498) | yes: dense finite-length exhaustion, the vanishing test, and vanishing into B_dR⁺/B_dR | B_st half: question above |
| §5.4 *Needs:* | VectorBundlesAndIsocrystals, *VS Hom vanishing from torsion period modules* | yes, Layer 5, group *Period modules and curvature calculus* (README line 1526; also on main) | yes for B_dR⁺ and B_dR: every VS natural map from a BC object killed by tʳ is zero (CN25 Corollary 3.18, p. 18); not for B_st | citation kept from main in the rewritten line; label "VB3" as on main; B_st half: question above |
| Layer 5 Dependencies | VectorBundlesAndIsocrystalsPartII §2.15 | yes | list entry | — |
| Contract, line 998 | VectorBundlesAndIsocrystals, *Countable limits and bounded period targets* / *Countable inverse systems of BC objects* | yes (lines 1596, 1600) | yes, including the H̃⁰ identification and compatibility with algebra maps | — |
| Contract, line 1006 | VectorBundlesAndIsocrystalsPartII §2.15 | yes | yes | — |
| Scope, line 939 | VectorBundlesAndIsocrystalsPartII §2.15 | yes | yes | — |

- Source locators checked against CN25: 8 (Remark 3.15; §8.2.1; Remark 8.9; Lemma 8.10; Remark 8.11 with footnote 22; Theorem 9.8 and its proof; Proposition 5.20; Corollary 3.18). The seeded sample falls in the change only at §5.4.
- Cross-roadmap citations resolved at this head: 9 (table above). Suppliers' consumer lists name this roadmap: VectorBundlesAndIsocrystals README line 2041; VectorBundlesAndIsocrystalsPartII README line 1153.
- Library: `TauCeti.ModuleTower.shift_surjective_of_isMittagLeffler` (cited by the supplier unit) exists at the Tau Ceti pin, `TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`.
- Record: against the merge base, no heading, layer, item or Lean declaration was removed, retitled or added; only *Needs:*, Dependencies, scope and contract lines changed. No trace of the two closed gap slugs is left.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Both suppliers are on main and earlier in the merge order.
- Automatic checks: all passed (one note on the bare `import Mathlib`, never a remark). Elaboration of `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output. The file is unchanged and has no declaration, so the signature, padding and library-match probes have no case.
- Description against the head for this folder: the two closures, the units cited and the B_st caveat ("CstConjectureForDaggerVarieties §5.4 uses the test … for the target B_st, which depends on the still declared natural-period-hom") all hold. No supplier is added or dropped.
- Other open pull requests changing this README: #4628 and #4629, tree-wide, both rewrite the §5.4 *Needs:* line this change rewrites. The description gives the order (this pull request, then #4628) and says the second to merge takes main.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers and VectorBundlesAndIsocrystals (main, and its revision at #4629), PadicHodgeTheory (main) and LocallyAnalyticDistributions §0.2. R¹lim vanishing for BC towers is owned by VectorBundlesAndIsocrystals (Layer 5). LocallyAnalyticDistributions §0.2's *Strict countable inverse limits* assumes strict surjectivity of the Roos map and does not state the BC case. Dense finite-length exhaustion of period Pairs is owned by VectorBundlesAndIsocrystalsPartII §2.15. Both are cited here; nothing has two owners.

Source independence: changed passages only; 4 passages (the two contracts, the §5.4 *Needs:* line, the scope sentence) compared with 1 source (CN25 Remark 3.15 and the Theorem 9.8 proof), none shared beyond "dense" and "finite length". Largest share is CN25, 161 of 174 source mentions; this is a roadmap of that article's main theorem. No layer was added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, Duke 2025): bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. The changed lines supply the R¹lim and dense-presentation steps of CN25 Lemma 8.10 and Theorem 9.8. Rests on the README and CN25.

## Not verifiable

- Journal pagination of CN25 (Duke 174, 2203–2301) was not compared. The README states that its pages refer to the author manuscript, and they were checked against that manuscript.

## Source issues

- none

## For the human reviewers

- none
