# Review of VectorBundlesAndIsocrystals (pull request #9861 at fcfcaf9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e6a60b0`. The corrected definition of nonpositive curvature in the Layer 5 subsection *Curvature* (its prose, API bullet and citation) was checked against Colmez–Nizioł, Definitions 3.5 and 4.4(i), against the untouched sections that use the class, and against the fingerprint record. The new definition is right, the old wording did hold for every object, and the new class is exactly the one of CN Corollary 3.19 and Lemma 3.24, so orthogonality, the canonical filtration and the extension criterion hold for it unchanged. Accepted, with no finding, no small correction and one format note (a Check that would settle the question the citation leaves open); nothing is left for a human to decide beyond the final approval.

## N01 — A Check would show that taking only modules killed by a power of t gives the same class

The citation in *Curvature* (line 1368) says that the source takes modules killed by a power of t. It does not say whether that changes the class of BC objects, and the description says this was not verified. It does not change the class. Suppose W is a BC object embedded in the period space `Λ↦M⊗_{B⁺_dR}B⁺_dR(Λ)`. Compose the embedding with the projections to the period spaces of `M/t^kM`, for k = 1, 2, …, and take the kernels. They form a descending chain of BC subobjects, which is stationary by *Artinian property of BC*. Their intersection lies in `⋂_k t^k(M⊗B⁺_dR(Λ)) = 0`. Hence W already embeds into the period space of some `M/t^kM`. For example, `U₁ = H⁰(O(1))` does not embed into `B₁`, because θ kills `ℚ_p t`. It does embed into `B₂`, because the kernel is `H⁰(O(−1)) = 0`. A Check that says this would answer the citation's last clause. The Check would use *Artinian property of BC*.

## Previous findings

The previous review read another revision of this folder (pull request #9029, since merged into `main`). It had no finding. Its one small correction, the hypothesis `|ϖy| = |ϖ||y|` in the third Check of *Relative annuli and their section rings*, is on `main` and stands at line 73 of this head. Nothing of it applies to this change.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 1347/1355: W has curvature ≤0 iff it embeds into the period space of a finitely generated M | `ℚ_p`; `V₁`; zero object | `ℚ_p⊂B⁺_dR(Λ)`, M = B⁺_dR; `V₁ ≅` period space of `B⁺_dR/t`; M = 0 | all three ≤0, as the Checks and Remark 3.6 need | none |
| Same, negative controls | `V₁/ℚ_p = H¹(O(−1))`; `U₁/ℚ_p t_x`, x≠∞ | Hom to `V₁` is 0 (disjoint supports for the second), so Hom to every `B_k` is 0, so Hom to `lim B_k = B⁺_dR` and to torsion is 0 | no embedding: not ≤0, as positive curvature requires | none |
| Line 1347: `w↦1⊗w` embeds every W into `Λ↦B⁺_dR(Λ)⊗_{ℚ_p}W(Λ)` | `W = V₁/ℚ_p`, `Λ = C` | `ℚ_p→B⁺_dR` is split injective over a field, so `C/ℚ_p → B⁺_dR⊗C/ℚ_p` is injective and natural in Λ | true; the literal reading puts `V₁/ℚ_p` in ≤0, and `id ≠ 0` breaks Remark 3.6(i) | none |
| Line 1368: CN Def 4.4(i), p. 21, takes modules killed by a power of t | CN author copy, Def 4.4(i) | requires a topological `B⁺_dR`-module killed by a power of t, base-changed with the completed tensor; running head p. 21 | locator and claim correct | none |
| The finitely generated reading agrees with the torsion one on BC | `U₁ = H⁰(O(1))` into `B₁`, `B₂`, `B⁺_dR` | `ker θ∩U₁ = ℚ_p t ≠ 0`; `U₁∩t²B⁺_dR = H⁰(O(−1)) = 0`; `U₁⊂B⁺_dR` | embeds into `B₂`, not `B₁`; general case by Artinian chain | N01 |
| Curvature orthogonality (1374), `(>0,≤0)`, under the new definition | `W = V₁/ℚ_p`, `W′ = ℚ_p⊕B₂` | Hom(W,V₁)=0 ⇒ Hom(W,B₂)=0; Hom(W,ℚ_p)⊂Hom(W,B⁺_dR)=0 | Hom = 0; sub-BCs of an embedded W embed | none |
| Curvature and HN support (1537) under the new definition | `H⁰(O(1))⊕B₂`; `H¹(O(−1))` | first embeds into `B⁺_dR⊕B₂` via the completion at ∞; second has `W_{>0}=W`, so no embedding | matches CN Cor 3.19 | none |
| Extension criterion (1577) | `ℚ_p`: `0→ℚ_p→ℚ_p→0→0`, M = 0 | ≤0 by both sides | consistent | none |
| Fingerprint record, Layer 5 `strengthened` | merge base 1347/1355 against head | old class = all of BC (row 3); new class excludes `V₁/ℚ_p` | requires more: `strengthened` right | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Curvature | PadicHodgeTheory §0.2 | yes (main) | yes: `B_dR⁺` through the theta ideal and its filtration | Needs line unchanged |
| Curvature | PadicHodgeTheory §0.3 | yes (main) | yes: topology and Fontaine's t (the citation's power of t) | unchanged |
| Curvature | PadicHodgeTheory §0.4 | yes (main) | yes: crystalline periods for `U_{h,d}` in the Checks | unchanged |
| Curvature | PadicHodgeTheory §0.5 | yes (main) | states the maximal and semistable period rings; the changed lines do not use them | Needs line unchanged |
| Curvature | PadicHodgeTheory §2.2 | yes (main) | yes: `B_dR⁺` on perfectoid charts, extended to sympathetic algebras in *Sympathetic Vector Spaces* | unchanged |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §0.3 | yes (main, *Proj, base change and the relative Proj*) | yes: the curve as a Proj, under which its coherent sheaves are taken | *The tilted coherent heart*; Needs line untouched, not affected by the change |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §0.4 | yes (main, *Direct images and extension of quasi-coherent and coherent modules*) | yes: kernels, cokernels and images of (quasi-)coherent modules, for the cohomology sheaves `H⁻¹K`, `H⁰K` | *The tilted coherent heart*; untouched |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §2.18 | yes (main, *Derived categories of quasi-coherent complexes*) | yes: `D^b_Coh` of a locally Noetherian scheme inside `DerivedCategory X.Modules`, for `Dᵇ(Coh_X)` of the (Noetherian) curve | *The tilted coherent heart*; untouched |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §3.3 | yes (main, *Degrees of vector bundles, Riemann–Roch and Serre duality on curves*) | partly: degrees on curves proper over a field; the curve's degree and slope come from the also-cited *Rank, determinant degree and rational slope* | *The tilted coherent heart*; untouched |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §3.4 | yes (main, *Picard groups: divisor classes, excision, Picard groupoids*) | yes: line bundles and their classes, for `O(1)`, `O(−1)` in the Checks | *The tilted coherent heart*; untouched |
| Curvature, the tilted coherent heart and HN invariants | DiamondsAndVStacks D3 | yes (main, *Layer D3: effective descent and morphisms of stacks*) | yes: v-descent of morphisms and objects (D3.1, D3.3–D3.5) for the pro-étale sheaf realisation; the diamond property is cited to SW Theorem 15.2.12 | *Le Bras equivalence*; untouched |
| Curvature, the tilted coherent heart and HN invariants | DiamondsAndVStacks D5 / relative-representability | yes (main, D5.12 *Relative representability*, slug *relative-representability*) | yes: maps representable in diamonds (over a diamond, the source is one iff the map is); components are cited to CN Remark 3.13(iv) | *HN decomposition and connected components*; untouched |

- Changed passages: `README.md` lines 1347, 1355 and 1368 of the subsection *Curvature*. No heading, layer, item, source or declaration was added or removed, and `Suggested.lean` is unchanged. Outside the folder, only the pull request's own fingerprint record changed. The 7 layers at the merge base are all kept, with their titles.
- Source locators checked: 2 (CN author copy Definition 3.5, p. 13; Definition 4.4(i), p. 21). Each printed page was read from its running head. The seeded sample names API paragraphs; the one in the changed text, the nonpositive-curvature API bullet, is in the first row of the table.
- Library: `BDeRhamPlus` is at `Mathlib/RingTheory/Perfectoid/BDeRham.lean` at the pin. The description's `TauCeti.SympatheticVectorSpace.exists_mono_bDeRhamPlus_module` and `hasNonpositiveCurvature` (embedding into the period space of a finite `B_dR⁺(C)`-module) exist on Tau Ceti `main` at `cdeab72`. They are absent at the pin `f98bd9c`, so the item has no `*In Tau Ceti:*` line to add.
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 157 roadmaps, 1094 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check, run again: `sections: 0 finding(s) against e6a60b0cc4a0 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged, and its 4 elaborated signatures lose no binder.
- Other open pull requests that change this roadmap: two. The README merges cleanly with each in a trial merge. The three conflicts of the other one, in other READMEs, are its own conflicts with `main`.
- Pull request text, read against this head: the title and each sentence of the description hold. It is a correction of a roadmap on `main`, changing three places in *Curvature*. `Suggested.lean` is untouched; no section, headline or supplier is added or removed; the record says `strengthened`. The live head equals the reviewed head.
- Downstream use: nonpositive curvature of a BC object, 4 clauses: W ∈ BC → *Finite-Dimensional Banach–Colmez presentations*; finitely generated module over `B⁺_dR(C)` → PadicHodgeTheory §0.2 and Mathlib `Module.Finite`; period space `Λ↦M⊗B⁺_dR(Λ)` → *Sympathetic Vector Spaces* (functorial `B_dR⁺(Λ)`); embedding → monomorphism of sympathetic Vector Spaces (*Sympathetic Vector Spaces*, exactness by evaluation). Consumers of the class (VectorBundlesAndIsocrystalsPartII §§5.1 and 6.6, CstConjectureForDaggerVarieties) use it through Corollary 3.19 and Lemma 3.24, which hold for it unchanged.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory. One object touches the change: the curvature classes of BC objects. Their owner is this roadmap's Layer 5 *Curvature*. VectorBundlesAndIsocrystalsPartII §5.1 extends them to qBCs through the filtration pieces, and CstConjectureForDaggerVarieties consumes them. The other three roadmaps do not mention curvature. The change adds no object.

Source independence: changed passages only. 3 passages (the prose definition, the API bullet, the citation) were compared with 1 source, CN (author copy) Definitions 3.5 and 4.4(i). The longest shared run is 3 words, the defined term "into a B⁺_dR-Module". Largest share of the locators: FS, 43 of 159 linked locators, as on `main`. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018). The curvature classes of Layer 5 are Colmez–Nizioł's (Definition 3.5), which their C_st-conjecture for dagger varieties is stated with. This rests on the README's summary and references and on CN §§3.1–3.2.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The jobs-board report that the description names as the origin of the correction was not opened. No statement of the roadmap rests on it.

## Source issues

- **Error** in CN (author copy) at Definition 3.5, p. 13: the source glosses a `B⁺_dR`-Module as any Vector Space with a `B⁺_dR` action, under which every Vector Space qualifies; it should be the base change of a module killed by a power of t, as Definition 4.4(i), p. 21, defines it; affects a stated result (Remark 3.6(i), read literally).

## For the human reviewers

- none
