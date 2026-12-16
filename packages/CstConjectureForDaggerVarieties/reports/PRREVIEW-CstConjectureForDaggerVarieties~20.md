# Review of CstConjectureForDaggerVarieties (pull request #6292 at fe986f2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `17bb72a`, with the pull request's title and description read against this head. The change repairs the two small corrections of the previous review that concerned the new citation: the Layer 3 Dependencies, the Scope and the AdicSpacesPartIV contract now name F1.17–F1.18, and §3.6 and its tube contract write their charts as F1.17's weak formal spectra `Spwf(O_K⟨T₁,…,T_n⟩†/(T₁⋯T_s−π))`. Each added sentence agrees with F1.17–F1.18 as they stand at this head, and the description's two sentences about this folder say exactly what the folder's change against `main` does. Accepted with one small correction and two format notes, all three carried from the previous review in untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: fifteen supplier contracts inherited from main are still phrased as requests to their suppliers

These are in `## Exact supplier contracts`: four under AdicSpacesPartIV (lines 982–988), the rest under VectorBundlesAndIsocrystalsPartII, LocallyAnalyticDistributions, CohomologyComparisons and ClassicalAdicEtaleCohomology. A reader cannot cite a section for, say, the unfiltered tube quasi-isomorphism that §3.6 rests on, because no supplier states it.

The change alters one of them, geometric-finiteness-tubes, only in the notation of its chart (`Spwf` for `Spf`), and adds none. For a separate pull request, the repair is to state each one in its supplier as a new section at the end of the layer the contract names, and cite that section; geometric-finiteness-tubes would go at the end of AdicSpacesPartIV Layer F1, after F1.18. A contract special to this roadmap would be stated here instead.

## N01 — Untouched text: the label "VB1–VB3" survives outside the needs lines

The needs lines cite VectorBundlesAndIsocrystals by "Layer 2 / Layer 4 / Layer 5"; the Layer 0 and Layer 2 Dependencies (lines 252 and 561), the Scope (lines 947 and 949) and the contract paragraphs (lines 968 and 998–1002) still use "VB1–VB3" for the same layers.

## N02 — Untouched text: more than eighty lines carry a locator that ends with a line number of a text extraction

§3.6 is one example: "CN25 line 2538; … GK04 line 556" (line 649). The theorem number with its printed page is enough for a reader of the manuscript.

## Questions for the author

- Carried, untouched text: what route is intended for the positivity criterion that §5.5 states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), and the README sets it aside. What stopped me: I have neither a proof nor a counterexample for the trivial line at r=1.
- Carried, untouched text: which section gives the vanishing of natural maps to B_st that §5.4's route asserts for the finite torsion pieces? VectorBundlesAndIsocrystalsPartII §2.15 states it for B_dR⁺ and B_dR only. What stopped me: the natural-period-hom contract does not say whether a natural injection of B_st into B_dR is part of it.

## Previous findings

The previous review, of `17bb72a`, had no finding (no R01). Its other remarks:

- C01 (new sections only in §3.6's needs line) — repaired: line 691 "AdicSpacesPartIV F1.11–F1.12 and F1.16–F1.18"; line 948 "weak formal schemes, their dagger generic fibres and dagger tubes are its F1.17–F1.18"; line 980 "F1.17–F1.18 supplies weak formal schemes … which §3.6 uses".
- C02 (`Spf` charts against F1.17's `Spwf`) — repaired: lines 645 and 988 read "Spwf(O_K⟨T₁,…,T_n⟩†/(T₁⋯T_s−π))". The `Spf O_K⟨T⟩` of §3.7's Check (line 675) is a formal chart of P¹ and is rightly unchanged.
- C03 (fifteen inherited request-style contracts) — not repaired: untouched; carried as C01 above.
- N01 ("VB1–VB3" labels) — not repaired: untouched; carried.
- N02 (extraction line numbers in locators) — not repaired: untouched; carried.

The repairs introduce no new problem.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| §3.6 chart `Spwf(O_K⟨T₁..T_n⟩†/(T₁⋯T_s−π))` against F1.17 | F1.17: `Spwf(A)`, `A=O_K⟨Y⟩†/J` weakly complete f.g.; here J=(T₁⋯T_s−π). Mod π: k[T]/(T₁⋯T_s); s=1: k[T₂..T_n], smooth | Chart is an affine weak formal scheme in F1.17's sense; étale-to-chart is a morphism of weak formal schemes |
| Same chart, n=s=2 | O_K⟨X,Y⟩†/(XY−π): generic fibre \|π\|≤\|X\|≤1, dagger annulus; equals F1.18's own semistable Check | Agrees |
| §3.6 boundary 𝔝=V(T_j) | F1.17: `Spwf(A/I)→Spwf(A)` closed immersion, homeomorphism onto V(Ī); I=(T_j), s<j≤m; 𝔛_k∖𝔝_k open, so locally closed | Dagger tube ]𝔛_k∖𝔝_k[ defined by F1.18; m=s gives empty index set, as the Check says |
| Contract sentence (line 980): "F1.17–F1.18 supplies weak formal schemes over a complete discrete valuation ring with their étale morphisms and closed immersions, their dagger generic fibres and the dagger tubes of locally closed subsets" | F1.17: complete DVR O_K with uniformiser π; étale = every 𝔛_m→𝔜_m étale; closed immersion by ideals. F1.18: 𝔛_K, ]Z[^† for locally closed Z⊆\|𝔛_k\| | Each clause is stated there |
| Scope sentence (line 948) | F1.16 formal tubes (formal models), F1.17 weak formal schemes, F1.18 dagger generic fibre and tubes | Ownership as stated |
| Layer 3 Dependencies (line 691) "F1.16–F1.18" | Layer 3 needs lines citing AdicSpacesPartIV: §3.6 cites F1.16, F1.17–F1.18 (line 658) | Dependencies now cover the needs line |
| geometric-finiteness-tubes contract (line 988) | Chart notation only; local instance O_K⟨T⟩†, s=1, 𝔝=V(T): punctured dagger disc vs circle, (H⁰,H¹) dims (1,1) both | Statement unchanged; unfiltered comparison consistent |
| Description: "CstConjectureForDaggerVarieties 3.6 … now cite AdicSpacesPartIV F1.17–F1.18" and "3.6 and its AdicSpacesPartIV contract for tube complements also write their local charts as F1.17's weak formal spectra …" | Folder diff against `main`: 6 lines changed in README.md, 0 headings, 0 declarations: §3.6 statement and needs, Dependencies, Scope, contract paragraph, tube contract | Both sentences true; no change left unstated |
| Title: "62 sections in seventeen roadmaps" | Table of the description: 17 roadmaps gaining sections; this folder gains none, only citations | Not contradicted by this folder |

The rows for the untouched statements (the headline theorems, the seeded sample, the GK04 and CN25 locators of §§3.4–3.7) stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.6 | AdicSpacesPartIV F1.16, formal tubes | yes, at this head | yes: formal generic fibres and tubes | citation unchanged |
| §3.6 | AdicSpacesPartIV F1.17, weak formal schemes | yes, at this head (added by this pull request) | yes: `Spwf`, weak formal schemes over a complete DVR, étale morphisms, closed immersions, special fibre | F1.17 unchanged since `17bb72a` |
| §3.6 | AdicSpacesPartIV F1.18, dagger generic fibres | yes, at this head (added by this pull request) | yes: 𝔛_K, dagger tube of a locally closed subset, 𝔘_K=]𝔘_k[^† | F1.18's completion argument expanded since `17bb72a`; its statement (a)–(d) is the same |
| Layer 3 Dependencies | AdicSpacesPartIV F1.11–F1.12, F1.16–F1.18 | yes | yes, as the needs lines of §§3.1–3.7 use them | range widened by the change |
| Scope and ownership | AdicSpacesPartIV F1.7–F1.12, F1.16, F1.17–F1.18 | yes | yes | sentence added by the change |
| From AdicSpacesPartIV | F1.17–F1.18 | yes | yes | sentence added by the change |
| §3.6 | geometric-finiteness-tubes, dagger-analytic-complexes, dagger-de-rham-finiteness-over-c | contracts in this README | stated as requests, not sections | inherited from main, C01 |

- Source locators read against the text: none new; the diff changes no locator. CN25 Proposition 8.3 (CN25 line 2538) was reopened for the chart: it writes the chart in the source's own `Spf` notation for a weak formal model, so the `Spwf` rewriting changes notation, not the object.
- Library: `Suggested.lean` is unchanged and declares nothing; `lake env lean` on it exits 0 with no output. The signature and one-tactic probes have no case.
- Cross-roadmap citations resolved at this head: 3 (AdicSpacesPartIV F1.16, F1.17, F1.18); ProetaleCohomologyOfPAdicCurvesAndTowers §5.1 writes the same charts as `Spwf` and cites F1.17.
- Record: against the merge base no heading, layer or item is removed, retitled or added; no Lean declaration is added or removed.
- Dependency check: `depcheck: 36 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark; the fifteen inherited contracts are C01).
- Changes outside the pull request's own folders: none.
- Other open pull requests: one tree-wide revision also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory. The object the change touches is weak formal schemes with their dagger generic fibres and tubes; its owner is AdicSpacesPartIV F1.17–F1.18, cited here and by ProetaleCohomologyOfPAdicCurvesAndTowers §5.1. Nothing else is shared beyond what is cited.

Source independence: changed passages only. 5 passages compared (the chart of §3.6, the Dependencies range, the Scope sentence, the contract sentence, the chart of the tube contract) with 2 sources (CN25 Proposition 8.3, GK04 Corollary 3.8): none shared; the added sentences are citations of another roadmap and hold no source prose. Largest share CN25, 158 of 171 locators. No layer was added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes, including the tube complements of §§3.6–3.7 built on Grosse-Klönne's comparison (GK04, 2004), and the recovery of Hyodo–Kato and de Rham cohomology. This rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The description's sentences about the other folders of the pull request were not checked here; each folder has its own review.

## Source issues

- **Error** in CN25 at Proposition 8.3(1), p. 51: the source says the restriction to the tube complement is a filtered quasi-isomorphism, attributing this to Grosse-Klönne's Corollary 3.8, which gives only an isomorphism; it should be unfiltered: for weak formal P¹ minus ∞, gr⁰ compares entire functions with overconvergent functions on the disc; affects the proof.

## For the human reviewers

- none
