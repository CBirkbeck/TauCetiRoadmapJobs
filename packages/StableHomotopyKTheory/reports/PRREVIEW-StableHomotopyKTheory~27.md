# Review of StableHomotopyKTheory (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 64 lines changed since `61d121e`. The three small corrections of the previous review are all repaired in §4.24a and the scope section, and the repairs introduce nothing new; the other changed lines come from merging `main` (29 `*Needs:*` lines reordered without change of content, and §1.17 now naming the pinned Tau Ceti declaration in place of AlgebraicTopology 2.2). No finding, no small correction and no format note. For the human reviewers: the decision on published theorems was applied, and Arlettaz's survey still could not be read.

## Previous findings

The previous review (at `61d121e`) had no finding. Its three small corrections:

- C01 — repaired: step (i) now reads "this section proves it by H. Cartan's computation", and the `*Needs:*` line of §4.24a names DGFloer Layer 1 item 2 (Serre spectral sequence, step (ii)) and item 4 (the CW K(A,n), step (i)).
- C02 — repaired: the "Prove first" paragraph ends "(W IV Remark 4.11.2, p. IV.45, with Thm. 4.4.3, p. IV.39.)"; both read in the source at those pages.
- C03 — repaired: the Layer 4 clause of the scope section names "§4.24a's Segal-machine comparison for finite projective modules and bounded exponent of the Hurewicz kernel".

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §4.24a, the integers Lₖ (text unchanged, cited by the changed step (i)) | k = 2,…,8; p = 2, 3, 5 | p=2 admits (2), (2,1), (4), (4,1), (6), (6,1), (8); p=3 needs a₁ ∈ {4, 8}: only (4), (4,1), (8); p=5 only (8). So 2, 2, 6, 6, 2, 2, 30 | agrees with the README |
| §4.24a, step (i), now stated as proved in the section | i−n = 1, 2, 3, 4 in the stable range | Hₙ₊₁(K(G,n)) = 0, L₁ = 1; Hₙ₊₂ = G/2, L₂ = 2; Hₙ₊₃ = G[2], L₃ = 2; Hₙ₊₄ = G/2 ⊕ G/3, L₄ = 6 | each killed by Lᵢ₋ₙ; statement unchanged, wording now says who proves it |
| §4.24a, new locator W IV Thm. 4.4.3 | hypothesis on π₀ | source: π₀ countable or with a countable cofinal submonoid; README applies it with the classes of Rⁿ, a countable cofinal submonoid of the classes of finite projective modules | hypothesis covered |
| §4.24a, new locator W IV Remark 4.11.2 | the claim | source: BGL(R)⁺ is the zeroth space of the 0-connected cover of the spectrum built from iso P(R), via 4.11.1; printed p. 45 | supports the "Prove first" paragraph |
| §1.17, `*Needs:*` | `TopPair.singularHomologyFunctor` at the pin | defined in `TauCeti/AlgebraicTopology/Singular/Relative.lean`, namespace `TopPair`; AlgebraicTopology's README names it for its Stage 2 | name exists; it is the realisation of the section cited before |
| 29 reordered `*Needs:*` lines | item multisets before and after | compared mechanically: identical for all 29 (only §1.17 and §4.24a differ, as above) | no dependency added or lost |
| Sample 1.27 | W IV Local coefficients 3.5.1 | on printed p. 29 (WeibelKbookIV line 1298) | locator correct |

The rows of the earlier reviews for the untouched statements (the three clauses of §4.24a, Rⱼ, steps (ii)–(iv), §7.35, §6.1–§6.2) stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a | DGFloer Layer 1 item 2 | yes, DGFloer §1.2 | yes | homological Serre spectral sequence over an arbitrary base; new citation |
| §4.24a | DGFloer Layer 1 item 4 | yes, DGFloer §1.4 | yes | functorial K(A,n), n ≥ 1, with π_n ≅ A; new citation |
| §4.24a | GeneralizedCohomology G2.8 | yes | yes | unchanged |
| §4.24a | AlgebraicTopology 8.3 | yes | yes | unchanged |
| §4.24a | AlgebraicKTheory 5.1 | yes | yes | unchanged |
| §§1.27, 2.23, 2.25, 3.20, 3.22, 3.23, 3.32, 3.36, 7.27 | AlgebraicTopology 4.3, 4.5, 5.5, 8.2, 8.3, 8.5, 8.9, 8.10 | yes, each heading present | yes | order of the line only; citations as before |
| §§2.11, 2.24, 2.25, 3.20, 4.24, 4.25, 4.26, 5.12, 5.18, 5.19, 6.1, 7.8, 7.11, 7.12, 7.14, 7.19, 7.20, 7.27 | GeneralizedCohomology G2.1–G2.8, G2.10, G3.4, G3.7, G3.8, G3.9, G5.6 | yes, each heading present | yes | order of the line only |
| §§3.20, 3.32, 3.36 | DGFloer Layer 1 items 2 and 4 | yes | yes | order of the line only |
| §§4.23, 4.25, 5.18, 7.20 | BordismFormalGroups F6.5 | yes | yes | order of the line only |
| §4.14 | AlgebraicKTheory A1 | yes, its Layer 1 | yes | order of the line only |

- Source locators checked against the text: 3 (W IV Thm. 4.4.3 at WeibelKbookIV line 1866, printed p. 39; Remark 4.11.2 at line 2118, printed p. 45; 3.5.1 at line 1298, printed p. 29).
- Library declarations opened at the pin: 1 (`TopPair.singularHomologyFunctor`).
- Cross-roadmap citations resolved: the rows above, and the consumer BernoulliBoundsForClassGroupEigenspaces 9.8, which still cites §4.24a with the same Rₘ.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged since `61d121e` and elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: against the merge base the head removes, renumbers or retitles no layer or item; it adds the id 4.24a only (26 lines: §4.24a, its sentences in the Layer 4 Dependencies, the scope section and the AlgebraicKTheory contract, two references).
- Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; the Γ-space group completion is GeneralizedCohomology G2.8's and the Hurewicz map AlgebraicTopology 8.3's, both cited; the Hurewicz-kernel bound is stated nowhere else; nothing else shared. The other open pull requests that change this folder merge cleanly with it or conflict as before; none drops an id cited here.
- Source independence: changed passages only; 2 passages (the "Prove first" paragraph and step (i) of §4.24a) compared with 1 source (WeibelKbookIV), none shared; largest share W IV, as in the previous review; contents not compared, since no layer is added, removed or reordered.
- Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ), which BernoulliBoundsForClassGroupEigenspaces 9.8 uses with group-homology bounds for torsion in Kₘ(𝒪_L) and Banaszak (2012) uses for wild kernels; the roadmap is the homotopy foundation of Quillen–Waldhausen K-theory. Rests on the README and Banaszak's text.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), the items of §7 cited by §4.24a, pp. 52–55: the journal's host is one the sources service does not classify, and no other legal copy was found; as in the previous reviews.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- The pull request's description: the copy available to this review is cut off before any passage on this roadmap, so its sentences on StableHomotopyKTheory were not read again. The previous review read them as correct, and what they describe (§4.24a and its consumer) is unchanged.
- Sample targets 1.18, 2.4, 2.14, 2.30, 2.32, 2.34, 3.4, 3.10, 3.32, 4.6, 4.16, 5.14 and 7.29 lie in text the change does not touch (2.24 and 3.32 only have their `*Needs:*` items reordered); their locators were not checked in this re-review.

## Source issues

- none

## For the human reviewers

- Decision applied: published theorems of the family live in the general roadmaps. §4.24a states in full the Hurewicz bound that BernoulliBoundsForClassGroupEigenspaces 9.8 (a) cites; nothing leaves this roadmap.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal's host is unclassified). Its wording and the numbering of the cited items were not compared.
