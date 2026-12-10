# Review of CstConjectureForDaggerVarieties (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `e63e000`. The change turns two declared supplier gaps into citations of units this pull request adds to the suppliers: R¹lim vanishing for countable towers of BC objects (used by §§4.1 and 4.3) is now *Countable inverse systems of BC objects* in VectorBundlesAndIsocrystals, and the dense finite-length presentation of torsion period Pairs (used by §5.4) is now VectorBundlesAndIsocrystalsPartII §2.15. I read both units at this head against the uses and against CN25 (Remark 3.15, Lemma 8.10 with footnote 22, the proof of Theorem 9.8): each exists, states what is used with hypotheses that cover the use, and lies below this roadmap; no statement, layer or Lean declaration changes. Accepted, with one small correction (the 21 gaps inherited from main, in untouched text), two format notes and one question for the author, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: 21 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

The supplier contracts (README lines 968–1054) and the *Needs:* lines that refer to them still declare, as "must provide" contracts, statements no roadmap states:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- PadicHodgeTheory: proper-pair-resolution-over-c, acyclic-arithmetic-period-hom, bounded-arithmetic-subfiltration, positive-crystalline-hom.
- VectorBundlesAndIsocrystals: period-lattice-gluing.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, de-rham-quotient-splitting, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

This change introduces none of them and closes two. For a separate pull request, the repair is the one applied here to those two: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap where it is special to it.

## N01 — The four new citations use the label "VB3", which VectorBundlesAndIsocrystals does not carry

The README's older lines already write "VectorBundlesAndIsocrystals VB1–VB3" (14 times on main), and the new citations (lines 705, 733, 809, 998) follow them. The supplier numbers its layers 0–6; the cited unit is in its Layer 5, group *Countable limits and bounded period targets*, and its title identifies it. "VectorBundlesAndIsocrystals, Layer 5, *Countable inverse systems of BC objects*" would resolve directly; VectorBundlesAndIsocrystalsPartII §2.15, added by the same pull request, cites the parent in that form.

## N02 — The two rewritten contracts keep locators by line of a text extraction

Line 998 ends "(CN25 Remark 3.15, line 764)" and line 1012 "(CN25 Theorem 9.8 proof, p.57, CN25 lines 2829–2835)". A reader of the manuscript cannot follow a line number; "Remark 3.15, p. 16" and "Theorem 9.8, proof, p. 57" already give the places. The same form stands in the untouched text throughout.

## Questions for the author

- Which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts ("their maps to B_dR and B_st vanish")? VectorBundlesAndIsocrystals *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only; the general test of §2.15 applies to B_st once B_st is a Hausdorff functor on sympathetic algebras, but then still needs vanishing on the pieces, for instance through a natural injection of B_st into B_dR on sympathetic algebras. CN25 (proof of Theorem 9.8, p. 57) kills the Pair for B_dR only and reaches B_st through Proposition 5.20. Is that injection meant to be part of the natural-period-hom contract? What stopped me: the contract does not say, and the description only records that the B_st case depends on it. The route sentence is untouched by this change.

## Verified sound

Previous review. It read this same head and had no finding. Its small correction on the label "VB3" (lines 705, 733, 809, 998) is not repaired; on rereading, the label is the README's own older convention, so it is N01 here. Its remark on the inherited gaps (C01) and its format note on extraction line numbers (N02) stand unchanged, as the head is unchanged. Its line numbers for the §2.15 contract and the scope sentence were off (they are lines 1012 and 940), and §4.1 is in the seeded sample, which it did not say.

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Contract, line 998 = VectorBundlesAndIsocrystals Layer 5, *Countable inverse systems of BC objects* | Constant tower ℚ_p: δ(a)_n=a_n−a_(n+1); a₀=0, a_n=−Σ_(k<n)b_k gives a_n−a_(n+1)=b_n; ker δ=constants. (H̃⁰,H̃¹)=(ℚ_p,0). | Holds; equals §4.1's Check |
| Same, zero transitions | W_n=C, f_n=0: im(f_(n,m))=0 for m>n (stationary), δ=id, lim=0, coker=0. | Holds |
| Same, negative control | V_n=⊕_(j≥n)ℚ_p, inclusions: b_n=e_n forces a_n=Σ_(k≥n)e_k, not a finite sum; R¹lim≠0, images never stationary. | BC (Artinian) hypothesis needed; cited unit has it |
| Same, generality against the use | Supplier: BC objects, BC maps, every sympathetic Λ, VS and left heart. §4.3 uses towers H_n/A_n lifted to BC with BC restriction maps (CN25 footnote 22). | Covers the use |
| §4.1 (sampled; *Needs:* changed), CN25 §8.2.1 | README: R¹lim X_n=R¹lim F̄_n=0, X≅lim X_n, B≅lim B_n. CN25 Remark 8.9(i)–(ii) (lines 2601–2614, p. 53): same four; (8.5)–(8.8) at lines 2580–2597, p. 52. | Locator and statement agree |
| §4.3 (*Needs:* changed), CN25 Lemma 8.10 | Dagger disc, r=i=1: A=H=O(D)/C, H/A=0, R¹lim=0. CN25 line 2640: R¹lim of the BC quotient is 0 "by Remark 3.15" (stationarity only, line 764, p. 16). | Supplier unit supplies the step from stationarity to R¹lim=0 |
| Contract, line 1012 = VectorBundlesAndIsocrystalsPartII §2.15 | M=B_m: largest element of F(M) is M, union = 𝐌(Λ). m=1, M=c₀(ℕ,C): (pⁱe_i) lies in c₀(I,M), coordinates span infinite dimension, so not in the union: dense, proper. | Holds; contract says dense, not equal |
| §2.15, Hausdorff hypothesis | Q=𝐌/D, D dense proper: quotient topology indiscrete, projection continuous, nonzero, zero on each 𝐍. Q=B_dR Hausdorff: zero on dense set ⇒ zero. | Needed; contract line 1012 states "Hausdorff" |
| §2.15, fixed m against the use | Supplier: a pair of B_m-modules for one m. §5.4's A^(r,i)=ker(F^(r,i)→B^i) is a quotient of DR^(r,i−1), killed by tʳ: m=r. | Covers the use |
| §5.4 (*Needs:* changed), CN25 Theorem 9.8 | Point: both sides B_st, resp. B_dR. Dagger disc, i=1: M=0, B=0, and Hom from the torsion Pair O(D)/C into B_dR is 0 by §2.15. P¹, i=2: both sides free of rank 1. | Agree; locator p. 57, lines 2821–2853 |
| Scope sentence, line 940 | Says the dense period-Pair presentations are VectorBundlesAndIsocrystalsPartII §2.15; that section exists (heading "2.15 Finite-length exhaustion of period Pairs"). | True |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 *Needs:* (line 705) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5, README line 1600 | yes: R¹lim=0 for countable BC towers, in VS and at each Λ in the left heart | label "VB3" (N01) |
| §4.3 *Needs:* (line 733) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5, README line 1600 | yes, for the BC lifts of H_n/A_n | label "VB3" (N01) |
| Layer 4 Dependencies (line 809) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5, README line 1600 | list entry | label "VB3" (N01) |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystalsPartII §2.15 | yes, README line 498 | yes: dense finite-length exhaustion and the vanishing test for Hausdorff targets; vanishing for B_dR⁺, B_dR | B_st: question above |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystalsPartII §§2.7–2.8 | yes, lines 452 and 476 | yes: completed balanced Modules, period Pairs for one m | unchanged from main |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystals, *VS Hom vanishing from torsion period modules* | yes, Layer 5, line 1526 | yes for B_dR⁺ and B_dR; not B_st | unchanged from main; question above |
| Layer 5 Dependencies (line 910) | VectorBundlesAndIsocrystalsPartII §2.15 | yes | list entry | — |
| Scope (line 940) | VectorBundlesAndIsocrystalsPartII §2.15 | yes | yes | — |
| Contract (line 998) | VectorBundlesAndIsocrystals, *Countable limits and bounded period targets* / *Countable inverse systems of BC objects* | yes, lines 1596 and 1600 | yes, including H̃⁰ = classical limit and compatibility with algebra maps | — |
| Contract (line 1012) | VectorBundlesAndIsocrystalsPartII §2.15 | yes | yes | — |

- Source locators checked against CN25: 6 (Remark 3.15, p. 16; §8.2.1 with (8.5)–(8.8), p. 52; Remark 8.9, p. 53; Lemma 8.10 with footnote 22, p. 53; Theorem 9.8 and proof, p. 57; Remark 9.9(ii), p. 58). Of the seeded sample, only §4.1 falls in the change (its *Needs:* line); §5.4, also changed, was checked the same way. The other sampled sections are untouched and unaffected.
- Cross-roadmap citations resolved at this head: 10 (table above). The suppliers' consumer lists name this roadmap (VectorBundlesAndIsocrystals README line 2041; VectorBundlesAndIsocrystalsPartII README line 1153).
- Library: `TauCeti.ModuleTower.shift_surjective_of_isMittagLeffler`, which the supplier unit names, exists at the Tau Ceti pin in `TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`.
- Record: against the merge base no heading, layer, item or Lean declaration is removed, retitled or added; the folder on current main equals the merge base. No trace of the two closed gap slugs remains in the README.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Both suppliers are on main and earlier in the merge order; no file outside the pull request's own roadmap folders changes.
- Automatic checks: all passed (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file is unchanged, 58 lines, no declaration, so the signature and one-tactic probes have no case.
- Description against the head, for this folder: "two units at the end of Layer 5" and "§2.15" for CstConjectureForDaggerVarieties, the five gaps listed as not closed, and the sentence that §5.4's use for B_st depends on natural-period-hom all hold. No supplier is added or dropped, no section or declaration removed.
- Other open pull requests changing this README: #4628 and #4629. A trial merge of each head with this head conflicts in this README (both re-label the supplier citations this change touches). The description states the rule: whichever merges second takes main.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals (main and the open revision), PadicHodgeTheory. R¹lim vanishing for BC towers: owner VectorBundlesAndIsocrystals Layer 5. Dense finite-length exhaustion of period Pairs: owner VectorBundlesAndIsocrystalsPartII §2.15. A search of every roadmap on main and at the open heads finds no other statement of either; both are cited here, nothing is shared.

Source independence: changed passages only; 4 passages (the two contracts, the §5.4 *Needs:* line, the scope sentence) compared with 1 source (CN25 Remark 3.15 and the proof of Theorem 9.8), none shared beyond the forced terms "dense" and "finite length"; largest share CN25, 161 of 174 source mentions, as befits a roadmap of that article's main theorem; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. The changed lines concern the R¹lim step of CN25 Lemma 8.10 and the dense-presentation step of Theorem 9.8. Rests on the README and CN25.

## Not verifiable

- The journal pagination of CN25 was not compared: the README cites the author manuscript, and pages were read from that text's running heads.

## Source issues

- none

## For the human reviewers

- none
