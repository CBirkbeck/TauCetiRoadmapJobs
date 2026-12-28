# Review of VectorBundlesAndIsocrystals (pull request #9861 at fcfcaf9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e6a60b0`. The corrected definition of nonpositive curvature in the Layer 5 subsection *Curvature* (prose, API bullet and citation) was checked against Colmez–Nizioł, Definitions 3.5 and 4.4(i), against the untouched sections that use the class, and against the fingerprint record. The new definition is right: the old wording held for every object, and the new class is the one of CN Corollary 3.19 and Lemma 3.24, so orthogonality, the canonical filtration and the extension criterion stand as written. Accepted, with no finding, no small correction and one format note; nothing is left for a human to decide beyond the final approval.

## N01 — A Check would show that modules killed by a power of t give the same class

The citation in *Curvature* (line 1368) says the source takes modules killed by a power of t, and leaves open whether that changes the class; the description says this was not verified. It does not. If a BC object W embeds in `Λ↦M⊗_{B⁺_dR}B⁺_dR(Λ)` with M finitely generated, the kernels of the composites to the period spaces of `M/t^kM` form a descending chain of sub-BCs, stationary by *Artinian property of BC*, with intersection inside `⋂_k t^k(M⊗B⁺_dR(Λ)) = 0`; so W embeds for some k. For instance `U₁ = H⁰(O(1))` embeds into `B₂` (kernel `H⁰(O(−1)) = 0`) but not into `B₁` (θ kills `ℚ_p t`). A Check saying this would close the citation's last clause; it would use *Artinian property of BC*.

## Previous findings

The previous review read this same head and had no finding and no small correction. Its one format note is N01 above, which stands: the head is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lines 1347/1355: curvature ≤0 iff W embeds into the period space of a finitely generated M | `ℚ_p`; `V₁`; zero object | M = `B⁺_dR`: `ℚ_p⊂B⁺_dR(Λ)`; M = `B⁺_dR/t`: period space is `V₁`; M = 0 | all three ≤0, as the Checks and <0 ⊂ ≤0 need | none |
| Same, negative control | `V₁/ℚ_p = H¹(O(−1))` | Hom to `V₁` is 0, hence to every `B_k` (dévissage by `V₁`), hence to `B⁺_dR = lim B_k` and to torsion M | no embedding of a nonzero object: not ≤0 | none |
| Line 1347: `w↦1⊗w` embeds every W into `Λ↦B⁺_dR(Λ)⊗_{ℚ_p}W(Λ)` | `W = V₁/ℚ_p`, `Λ = C` | `ℚ_p→B⁺_dR(Λ)` splits as `ℚ_p`-vector spaces, so `x↦1⊗x` is injective, naturally in Λ | true; the old wording put `V₁/ℚ_p` in ≤0 and `id≠0` broke (>0,≤0) orthogonality | none |
| Line 1368: CN Def 3.5 p. 13 and Def 4.4(i) p. 21 | CN author copy lines 598–603, 992–996 | 3.5 lists five classes, ≤0 by injection into a `B⁺_dR`-Module with a one-clause gloss; 4.4(i) base-changes a topological module killed by a power of t | locators and the README's description of both correct | none |
| Finitely generated M against torsion M on BC | `U₁` into `B₁`, `B₂` | `U₁∩ker θ = ℚ_p t ≠ 0`; `U₁∩t²B⁺_dR = H⁰(O(−1)) = 0` | embeds into `B₂`, not `B₁`; same class in general by the Artinian chain | N01 |
| *Curvature orthogonality* (line 1374) under the new definition | `W = V₁/ℚ_p`, `W′ = ℚ_p⊕B₂` | Hom(W,`B₂`) = 0 from Hom(W,`V₁`) = 0; Hom(W,`ℚ_p`) ⊂ Hom(W,`B⁺_dR`) = 0 | Hom = 0; a sub-VS of an embedded W embeds | none |
| *Curvature and HN support* (line 1537), *Nonpositive curvature extension criterion* (line 1577) | `H⁰(O(1))⊕B₂`; `ℚ_p` | embeds into period space of `B⁺_dR⊕B⁺_dR/t²`; `0→ℚ_p→ℚ_p→0→0` with affine quotient 0 | agree with CN Cor 3.19, Lemma 3.24 | none |
| Fingerprint record, Layer 5 `strengthened` | merge base against head, lines 1347/1355 | old class = all of BC (row 3); new class excludes `V₁/ℚ_p` (row 2) | the section requires more: `strengthened` is right | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Curvature | PadicHodgeTheory §0.2 | yes (main) | yes: `B_dR⁺` via the theta ideal and its filtration | Needs line unchanged |
| Curvature | PadicHodgeTheory §0.3 | yes (main) | yes: topology and Fontaine's t | unchanged |
| Curvature | PadicHodgeTheory §0.4 | yes (main) | yes: crystalline periods, for `U₁` in the Checks | unchanged |
| Curvature | PadicHodgeTheory §0.5 | yes (main) | states maximal and semistable periods; the changed lines do not use them | unchanged |
| Curvature | PadicHodgeTheory §2.2 | yes (main) | yes: de Rham period sheaves, extended to sympathetic algebras in *Sympathetic Vector Spaces* | unchanged |
| Curvature, the tilted coherent heart and HN invariants | DiamondsAndVStacks D3 | yes (main, `## Layer D3: effective descent and morphisms of stacks`) | yes: v-descent and the morphism classes of pro-étale stacks, for the sheaf realization in *Le Bras equivalence* | untouched text of the enclosing layer section; the changed lines do not use it |
| Curvature, the tilted coherent heart and HN invariants | DiamondsAndVStacks D5 | yes (main; *relative-representability* is D5.12) | yes: maps representable in diamonds, for the diamond realization in *HN decomposition and connected components* | untouched text; the changed lines do not use it |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §2.18 | yes (main, `### 2.18 Derived categories of quasi-coherent complexes`) | yes: `DCoh X` and `D^b_Coh` for locally Noetherian X, the derived coherent category of the layer's opening and of *The tilted coherent heart* | untouched text; the changed lines do not use it |
| Curvature, the tilted coherent heart and HN invariants | SchemeAndStackFoundations §§0.3, 0.4, 3.3, 3.4 | yes (main: Proj; direct images and coherent extension; degrees, Riemann–Roch and Serre duality on curves; Picard groups) | headings resolved; statements not re-read, since *The tilted coherent heart* is untouched and the change does not affect it | untouched text |

- Changed passages: `README.md` lines 1347, 1355 and 1368, all in *Curvature*. No heading, layer, item, source or declaration added or removed; the 7 layers of the merge base are kept; `Suggested.lean` unchanged. Outside the folder only the pull request's own fingerprint record changed.
- Source locators checked against the text: 2 (CN author copy Definition 3.5, p. 13; Definition 4.4(i), p. 21), with Remark 3.6, Corollary 3.19 and Lemma 3.24 read for the affected sections. The seeded sample names API paragraphs; the one in changed text, the nonpositive-curvature bullet, is row 1.
- Library: the pinned Tau Ceti has no `hasNonpositiveCurvature` (searched the whole package), so the item has no `*In Tau Ceti:*` line to add.
- Automatic checks: all passed at this head. Run again: `depcheck: 167 roadmaps, 1146 edges, 0 problem(s)`; `sections: 0 finding(s) against e6a60b0cc4a0 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81; the 4 elaborated signatures lose no binder.
- Other open pull requests changing this roadmap: 2. Trial merges: one merges cleanly; the other conflicts only in three other roadmaps' READMEs, not in this folder.
- Pull request text, read live against this head (live head = reviewed head): title and every sentence hold; it states that it corrects a roadmap on `main`, the three places changed, `Suggested.lean` untouched, the record `strengthened`.
- Downstream use: nonpositive curvature of a BC object, 4 clauses: W ∈ BC → *Finite-Dimensional Banach–Colmez presentations*; finitely generated `B⁺_dR`-module → PadicHodgeTheory §0.2 and Mathlib `Module.Finite`; period space `Λ↦M⊗B⁺_dR(Λ)` → *Sympathetic Vector Spaces*; embedding → monomorphism of sympathetic Vector Spaces.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; the curvature classes of BC objects are owned by this roadmap's Layer 5 *Curvature* and consumed by the others; the change adds no object, nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (CN author copy, Definitions 3.5 and 4.4(i)), longest shared run 3 words, the defined term; largest share FS, 43 of 159 linked locators, as on `main`; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization (2021) and Fargues–Fontaine's classification (2018); Layer 5's curvature classes are Colmez–Nizioł's Definition 3.5, used in their C_st-conjecture for dagger varieties. Rests on the README's summary and references and on CN §3.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The jobs-board report the description names as the origin of the correction was not opened; no statement of the roadmap rests on it.
- The two library declarations the description says it read are not in the pinned Tau Ceti and were not opened this round; the README does not cite them.

## Source issues

- **Error** in CN (author copy) at Definition 3.5, p. 13: the source says a `B⁺_dR`-Module is any Vector Space with a `B⁺_dR` action, which every Vector Space embeds into; it should be the base change of a module killed by a power of t, as in Definition 4.4(i), p. 21; affects a stated result.

## For the human reviewers

- none
