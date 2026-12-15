# Review of CstConjectureForDaggerVarieties (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `c50442c`. The one changed line adds AdicSpacesPartIV F1.17–F1.18 (weak formal schemes, their dagger generic fibres and dagger tubes, added by this pull request) to the needs of §3.6. Both sections were revised since the previous review and were read again at this head: they still define what §3.6 uses, namely the weak formal model over a complete discrete valuation ring, étale morphisms, closed immersions, the dagger generic fibre and the dagger tube of a locally closed subset of the special fibre. The locators of §§3.4–3.7 agree with CN25 and GK04, and the description's sentence about this folder is accurate. Accepted with three small corrections and two format notes, none blocking; the folder is unchanged since the previous review, so all five are carried from it. Nothing is left for a human to decide.

## C01 — The new supplier sections appear only in §3.6's needs line

A reader of the Layer 3 Dependencies, the Scope or the AdicSpacesPartIV contract cannot see that §3.6 rests on F1.17–F1.18. These three lists still name only the earlier F1 sections:

- the Layer 3 Dependencies (line 691) list "AdicSpacesPartIV F1.11–F1.12 and F1.16";
- the Scope entry (line 948) says dagger spaces, logarithmic forms and formal tubes are "AdicSpacesPartIV F1.7–F1.12 and F1.16";
- the AdicSpacesPartIV contract (line 980) has F1.12 and F1.16 supplying "formal generic fibres and tubes".

The fix is to add "F1.17–F1.18, weak formal schemes, their dagger generic fibres and dagger tubes (§3.6)" to each of the three.

## C02 — §3.6 writes its charts as `Spf`, but the newly cited F1.17 uses `Spwf` for weak formal spectra

§3.6 (line 645) and the geometric-finiteness-tubes contract (line 988) write the charts as "Spf(O_K{T₁,…,T_n}/(T₁⋯T_s−π))". This is CN25's notation (Proposition 8.3). The newly cited AdicSpacesPartIV F1.17 writes `Spwf(O_K⟨Y_1, …, Y_n⟩†/J)` for the weak formal spectrum, and in that roadmap `Spf` is the π-adic formal spectrum, which F1.17 uses for the completion `Spf Â`. Read against F1.17, an étale map from a weak formal 𝔛 to a `Spf` is not a morphism of weak formal schemes, so the text suggests the completed chart. ProetaleCohomologyOfPAdicCurvesAndTowers §5.1 already writes `Spwf` for the same charts.

The fix would be to write `Spwf(O_K⟨T₁,…,T_n⟩†/(T₁⋯T_s−π))` in both places. Alternatively, say once that `Spf` and `O_K{…}` there are CN25's names for the weak formal spectrum and the weakly complete algebra.

## C03 — Untouched text: fifteen supplier contracts inherited from main are still phrased as requests to their suppliers

This is in the contracts of `## Exact supplier contracts`: four under AdicSpacesPartIV (lines 982–988), and the rest under VectorBundlesAndIsocrystalsPartII, LocallyAnalyticDistributions, CohomologyComparisons and ClassicalAdicEtaleCohomology. Three of them are named in §3.6's needs line: geometric-finiteness-tubes, dagger-analytic-complexes and dagger-de-rham-finiteness-over-c.

The change neither adds nor alters any of them. For a separate pull request, the repair is to state each one in its supplier as a new section at the end of the layer named in the contract, and cite that section. For example, geometric-finiteness-tubes would go at the end of AdicSpacesPartIV Layer F1, which now ends with F1.17–F1.18. A contract that is special to this roadmap would instead be stated here.

## N01 — Untouched text: the label "VB1–VB3" survives outside the needs lines

The needs lines cite VectorBundlesAndIsocrystals by "Layer 2 / Layer 4 / Layer 5". The Layer 0 and Layer 2 Dependencies (lines 252 and 561), the Scope (lines 947 and 949) and the contract paragraphs (lines 968 and 998–1002) still use the label "VB1–VB3" for the same layers.

## N02 — Untouched text: 87 lines carry a locator that ends with a line number of a text extraction

§3.6 is one example: "CN25 line 2538; … GK04 line 556" (line 649). The theorem number with its printed page is enough for a reader of the manuscript.

## Questions for the author

- Carried, untouched text: what route is intended for the positivity criterion that §5.5 states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), and the README sets it aside. What stopped me: I have neither a proof nor a counterexample for the trivial line at r=1.
- Carried, untouched text: which section gives the vanishing of natural maps to B_st that §5.4's route asserts for the finite torsion pieces? VectorBundlesAndIsocrystalsPartII §2.15 states it for B_dR⁺ and B_dR only. What stopped me: the natural-period-hom contract does not say whether a natural injection of B_st into B_dR is part of it.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| §3.6, with its changed needs line | Weak formal P¹, 𝔝=∞: dagger A¹ and closed dagger disc, de Rham dims (1,0) both; (1−πT)⁻¹ in O†(D), not O(A¹), so gr⁰ differs | Unfiltered quasi-isomorphism holds, filtered one fails; README claims only unfiltered |
| §3.6, local chart instance | O_K⟨T⟩†, s=1, 𝔝=V(T): punctured dagger disc vs dagger circle {\|T\|=1}: (H⁰,H¹) dims (1,1) and (1,1), H¹ spanned by dT/T | Agrees with GK04 Cor. 3.8(a) |
| §3.6, degenerate index sets | m=s: 𝔝=𝔛, both sides ∅, zero complexes. Empty union: 𝔝=∅, U=]𝔛_k[=𝔛_K by F1.18(c), restriction = identity | Agrees with its Check |
| §3.6, lattice inclusion step | Trivial line, B_dR⁺ ⊆ t⁻¹B_dR⁺: O→O(1), torsion cokernel; H¹(O)=0 ⇒ H¹(O(1))=0. Reverse inclusion permits O(−1), H¹≠0 | Direction as stated transfers acyclicity |
| §3.6 base against F1.17's hypothesis | Conventions: K complete discretely valued, char 0, perfect residue field; F1.17 asks a complete DVR O_K with uniformiser π | Covered; π a uniformiser on both sides |
| AdicSpacesPartIV F1.17 at this head, chart algebra | O_K⟨T₁..T_n⟩†/(T₁⋯T_s−π) weakly complete f.g.; mod π it is k[T]/(T₁⋯T_s); s=1: k[T₂..T_n] smooth; étale = étale mod every π^m | Provides charts, étale maps, closed immersions Spwf(A/I)→Spwf(A) |
| F1.17 closed-immersion Check | A=O_K, I=(π): Spwf(k)→Spwf(O_K), one point each, ring map O_K→k not bijective | Closed immersion carries its ideal; 𝔝=V(T_j) well defined |
| AdicSpacesPartIV F1.18 at this head, semistable Check | O_K⟨X,Y⟩†/(XY−π): \|Y\|=\|π\|/\|X\|≤1 ⇒ \|π\|≤\|X\|≤1, dagger annulus; Spwf(k)_K=∅; 𝔘_K=]𝔘_k[^† | Agrees; provides U=]𝔛_k∖𝔝_k[ and 𝔛_K∖𝔝_K |
| Sample "3.4 almost proper varieties and tube complements" | CN25 Thm 8.1 on p.50, (c) proved p.51; Prop 8.3 p.51 (line 2538), paragraph to p.52; Prop 8.4 p.52 (line 2557) | Hypotheses match |
| GK04 locators of §§3.6–3.7 | Prop. 3.7 ends line 555, printed pp.14–16; Cor. 3.8(a),(c) lines 556–571, printed p.16; stated for formal R-schemes, isomorphism of RΓ_dR, no filtration | Agree with arXiv v1 pagination; CN25 Prop 8.3 restates it for weak formal schemes |
| Headline: failure sequence (§2.4) | Proper point, i=r=0: 0→Q_p→Q_p⊕B_dR⁺→B_dR⁺→0, (x,y)↦x−y, kernel diagonal Q_p | Exact; unchanged by the diff |
| Headline: equivalence (§§2.5–2.7) | Dagger disc: H¹_proét(D,Q_p(1)) height 0 = dim H¹_dR(D) = 0 | Consistent; unchanged |
| Headline: geometric classes (§§3.1–3.7, 4.7) | Two annuli: Künneth (1,1)⊗(1,1) = (1,2,1), degree two dT/T∧dS/S | Consistent; unchanged |
| Headline: recovery (§§5.3–5.4) | X a point over K: Hom_{G_K}(Q_p,B_dR) = B_dR^{G_K} = K, dual of H⁰_dR = K | Consistent; unchanged |
| Description: "CstConjectureForDaggerVarieties 3.6 … now cite AdicSpacesPartIV F1.17–F1.18" | Diff: one line, the §3.6 needs line, adds exactly that citation; headings 0 removed, 0 added | Agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.6 | AdicSpacesPartIV F1.16, formal tubes | yes, at this head | yes: strictly semistable formal models, their generic fibres and tubes | citation unchanged |
| §3.6 | AdicSpacesPartIV F1.17, weak formal schemes | yes, at this head (added by this pull request, revised since the previous review) | yes: weak formal schemes over a complete DVR, étale morphisms, closed immersions by ideals, special fibre, completion | new citation |
| §3.6 | AdicSpacesPartIV F1.18, dagger generic fibres and tubes | yes, at this head (added by this pull request) | yes: generic-fibre functor, ]Z[^† for locally closed Z, 𝔘_K=]𝔘_k[^†, Raynaud fibre of the completion | new citation |
| §3.6 | geometric-finiteness-tubes (AdicSpacesPartIV contract) | contract in this README, line 988 | stated as a request, not a section | inherited from main, C03 |
| §3.6 | dagger-analytic-complexes (CohomologyComparisons contract) | contract in this README | stated as a request, not a section | inherited from main, C03 |
| §3.6 | dagger-de-rham-finiteness-over-c (AdicSpacesPartIV contract) | contract in this README, line 982 | stated as a request, not a section | inherited from main, C03 |

Downstream use: §3.6 (U_C has nonnegative de Rham slopes), 7 clauses: weak formal 𝔛/O_K → AdicSpacesPartIV F1.17; étale semistable charts → F1.17 (étale modulo every π^m); closed 𝔝 → F1.17 closed immersion; 𝔛_K smooth proper dagger → F1.18(a), F1.7; U=]𝔛_k∖𝔝_k[ → F1.18 (dagger tube, (c)); unfiltered de Rham quasi-isomorphism → geometric-finiteness-tubes contract (C03); slopes ≥0 → §3.4, §0.4, §1.1, dagger-analytic-complexes contract.

- Source locators read against the text: 6 (CN25 Theorem 8.1 and its part (c), Proposition 8.3 with the following paragraph, Proposition 8.4; GK04 Proposition 3.7, Corollary 3.8).
- Library: `Suggested.lean` declares nothing (59 lines, a module docstring); its line for §3.6 ("lacks weak formal generic fibres, dagger tubes …") stays true, since AdicSpacesPartIV's sections are README targets and no carrier exists at the pins.
- Cross-roadmap citations resolved at this head: 3 (AdicSpacesPartIV F1.16, F1.17, F1.18).
- Record: against the merge base, no heading, layer or item is removed or retitled, none is added, and no Lean declaration is added or removed.
- Dependency check: `depcheck: 27 roadmaps, 121 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (only a note on the bare `import Mathlib`, which is never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output. With no declaration, the signature and one-tactic probes have no case.
- Changes outside the pull request's own folders: none.
- Other open pull requests: one tree-wide revision also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request.

Previous review (same pull request, head 00ef3d5): it had no finding. The folder is unchanged since, so its C01, C02, C03, N01 and N02 are not repaired and are carried under the same numbers (C01 and C02 concern the changed line; C03, N01 and N02 lie in untouched text), and its two questions are carried.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory. The object the change touches is weak formal schemes and their dagger generic fibres; its owner is AdicSpacesPartIV F1.17–F1.18, which ProetaleCohomologyOfPAdicCurvesAndTowers §5.1 also cites at this head. Nothing else is shared beyond what is cited.

Source independence: changed passages only. One passage compared (the changed needs line, which holds no source prose), and §3.6's statement compared with CN25 Proposition 8.3 and GK04 Corollary 3.8: no run of more than three words shared, 2 sources. Largest share CN25, 158 of 171 locators. No layer was added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes, including the tube complements of §§3.6–3.7 built on Grosse-Klönne's comparison (GK04, 2004), and the recovery of Hyodo–Kato and de Rham cohomology. This rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The description's sentences about the other folders of the pull request were not checked here; each folder has its own review.

## Source issues

- **Error** in CN25 at Proposition 8.3(1), p. 51: the source says the restriction to the tube complement is a filtered quasi-isomorphism, attributing this to Grosse-Klönne's Corollary 3.8, which gives only an isomorphism; it should be unfiltered: for weak formal P¹ minus ∞, gr⁰ compares entire functions with overconvergent functions on the disc; affects the proof.

## For the human reviewers

- none
