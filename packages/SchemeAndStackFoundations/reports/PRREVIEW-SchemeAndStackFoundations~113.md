# Review of SchemeAndStackFoundations (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `f141f54`. I checked every edited passage against the Stacks project: §0.14's *Needs:* line, the sentences moved in §§1.7 and 2.18, the split of the affine-bundle isomorphism into §5.2's surjectivity and the new §5.13, §5.5's alias and the build guide. I also checked the README's *Needs:* graph (four section cycles at the base, none at this head), the dependency check and the elaboration of the unchanged `Suggested.lean`. Accepted with no finding: §5.13's route is the Stacks proof of Lemma 42.36.3, whose projective-bundle input uses only the surjectivity kept in §5.2, and §0.14 does use nothing of §0.13 (the Stacks proofs of 09XI, 09XK, 09ZL and 0H74 rely on Sections 15.9 and 15.11 only); two small corrections, no format notes, nothing for the human reviewers.

## C01 — VirtualFundamentalClassPartII still cites §5.2 for `chow_affine_bundle` in one place

A reader who follows that roadmap's homotopy-invariance bullet to §5.2 finds only the surjectivity of `p^*` there. At this head, `TauCetiRoadmap/VirtualFundamentalClassPartII/README.md` line 814 still says "on schemes it is SchemeAndStackFoundations §5.2's `chow_affine_bundle` under 2.3". Lines 768, 977 and 2521 of the same file, and `TauCetiRoadmap/EquivariantIntersectionTheory/README.md` line 373, already cite §5.13. The fix is to change "§5.2's" to "§5.13's" on line 814. That file has its own review; the point is raised here because the move is this roadmap's. The open revision of EquivariantIntersectionTheory in pull request #3027 also cites §5.2 for `chow_affine_bundle` (its README line 409), and whichever of the two pull requests merges second should carry §5.13. In the meantime, §5.2's closing pointer to §5.13 keeps both citations usable.

## C02 — The total-space supplier contract still names §§5.2–5.5 only

Under "From TauCetiRoadmap.AlgebraicVectorBundles" in the exact supplier contracts (line 634), the clause "the total space and projection of §§5.2–5.5 are Tau Ceti's `totalSpaceScheme`" no longer covers every section that uses them: §5.13 now states `chow_affine_bundle` on the same carrier. "§§5.2–5.5 and §5.13" would bring it up to date.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §5.13 `chow_affine_bundle`: `p^* : CH_k(X) → CH_{k+r}(E)` iso, `E` of constant rank `r` | `r = 0`; `X = ∅`; `X = Spec k`, `r = 2`; `X = ℙ¹`, `E = O(−1)` | `p = id`; `0 → 0`; `ℤ → CH_2(𝔸²) = ℤ`, `0 → CH_1(𝔸²) = 0`; `CH_0(ℙ¹) = ℤ → CH_1(Bl_0 𝔸²) = ℤ[exc]`, since `CH_1(𝔸²∖0) = 0` | holds; agrees with Stacks 02TY |
| §5.13 convention | Tau Ceti `𝕍(E) = Spec_X(Sym E^∨)` against Stacks `Spec(Sym E)` | `rank E = rank E^∨`, so the statement is convention-free; `E ⊂ ℙ(E ⊕ 1)` open in the layer's lines convention | consistent |
| §5.13 constant-rank hypothesis | `X = pt ⊔ pt`, ranks 0 and 1 | the shift is 0 on one component and 1 on the other: no single `k ↦ k + r` | hypothesis needed and present |
| §5.13 route (injectivity) | Stacks 02TY proof; 02TX proof | 02TY uses 02TX (decomposition of `β` on `D = ℙ(E)`); 02TX's surjectivity uses only 42.32.1 (affine-bundle surjectivity) | no cycle; §5.4 needs only §§5.2–5.3 |
| §5.13 Check: `pr^*` iso `CH_k(X) ≅ CH_{k+1}(X × 𝔸¹)` | `X = Spec k`; wrong shift `k ↦ k` | `ℤ ≅ CH_1(𝔸¹) = ℤ`; wrong shift gives `CH_0(𝔸¹) = 0 ≠ ℤ` | true; separates the shift |
| §5.2 surjectivity of `p^*` (new wording) | `X = Spec k`, `r = 1` | `CH_{−1}(pt) = 0 → CH_0(𝔸¹) = 0`; `CH_0(pt) = ℤ → CH_1(𝔸¹) = ℤ` onto | holds; no injectivity claimed |
| §5.4 `chow_basis`, no longer needed by §5.2 | `X = pt`, `e = 1` | `CH_*(ℙ¹) = ℤ[pt] ⊕ ℤ[ℙ¹] = ⊕ c₁(O(1))^i ∩ p^*CH(pt)`; Stacks 02TX uses 02TW and 42.32.1 | unaffected; acyclic |
| §5.5 alias `homotopy_invariance` = §5.13, zero-section Gysin | zero section of `O` over `pt` | `s^![𝔸¹] = [pt] = (p^*)^{−1}[𝔸¹]` | consistent; *Needs:* now lists §5.13 |
| §0.14 *Needs:* §0.12 only | Stacks proofs of 09XI, 09XK (§15.11), 09ZL, 0H74 (§15.13) | 09ZL uses Algebra 143.10 and 15.11.5–6; 0H74 uses 15.9.14 (07M7) and 15.11.6; neither uses §15.12 or ind-étale algebras | edit correct |
| §1.7 `points_pullback` (sampled) | `Spec ℂ ×_{Spec ℝ} Spec ℂ` | `|Spec(ℂ × ℂ)|` has 2 points over the 1 point of the fibre product of sets: onto, not injective | matches 03H4 (surjective only) |
| §1.7 locators (sampled) | 03BU, 03BV, 03H4, 03H5, 03BX (3), 03BY, 03BZ (1) | numbers 66.4.1–66.4.8 and statements agree with the text | verified (tags and numbers) |
| §2.18 `derivedObject_gluing` (moved sentence) | 0D67, 0D6C | Situation 20.45.3 and Theorem 20.45.8 (BBD gluing) agree; *Needs:* no longer lists the consumer §2.20 | verified |
| Build guide: §5.2 → §5.4 → §5.13 → §§5.5–5.6 | *Needs:* graph parsed | head: §5.13 needs {5.2, 5.4}, §5.5 needs {…, 5.13}, §5.4 needs {0.3, 5.2, 5.3}, §5.2 needs {5.1} | order realisable |
| Headline `hodge_index` (Layer 5, unchanged) | `ℙ¹ × ℙ¹`, `H = (1,1)`, `D = (1,−1)` | `H² = 2 > 0`, `D·H = 0`, `D² = −2 ≤ 0`; `D = 0` gives equality, and is numerically trivial | holds |
| Headline `weil_bound` (Layer 5, unchanged) | `ℙ¹/𝔽_q`; `y² = x³ + x` over `𝔽_3` | `|q+1−(q+1)| = 0 ≤ 0`; 4 points, `|4 − 4| = 0 ≤ 2√3` | holds |

Downstream use: the refined Gysin map `i^!` for a regular closed immersion (§5.5), 5 clauses: `CH_k` → §5.1 on Tau Ceti `Chow.ChowGroup`; normal cone in `f^*N` → §5.5 `normalCone_pullback`; specialization → §5.5, using §5.2 `localization_exact`; inverse of `p^*` for `f^*N` → §5.13 `chow_affine_bundle` on Tau Ceti `totalSpaceScheme` and `FiniteLocallyFreeSheaf.FixedRank`; regularity → Mathlib `RingTheory.Sequence.IsRegular`.

- Source locators checked against the text: 15 Stacks tags (02TX, 02TY, 09XI, 09XK, 09ZL, 0H74, 07M7, 03BU, 03BV, 03H4, 03H5, 03BX, 03BY, 03BZ, 0D67/0D6C), fetched as chapter PDFs.
- Library declarations opened at the pin: `TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace.lean` (`totalSpaceScheme`, `𝕍(E) = Spec_X(Sym E^∨)`), `TauCeti/AlgebraicGeometry/VectorBundle/FixedRank.lean`, `TauCeti/AlgebraicGeometry/Chow/Basic.lean` and `ClosedImmersion.lean`. Neither Tau Ceti nor Mathlib has flat pullback or homotopy invariance for Chow groups at the pin, so no item is realised.
- Cross-roadmap citations resolved: VirtualFundamentalClassPartII (lines 768, 814, 977, 2521), EquivariantIntersectionTheory (373, 619), StackPointsAndResidualGerbes (§§1.7, 1.20), PurityForFlatCohomology (§0.14 `henselian_finiteEtale_equivalence`), and the main-branch citations of §5.2 for pushforward, flat pullback, localization and degree, which stay valid.
- Record against the merge base: no layer or item removed; §5.2 keeps its id and subject; `chow_affine_bundle` and its Check keep their statements under the new id §5.13.
- README *Needs:* graph: 4 cycles at the merge base (§0.13↔§0.14; §§1.7, 1.9, 1.19, 1.20; §§2.18–2.21; §§5.2–5.4), 0 at this head.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`. The automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged by the diff): exit 0, 48 `sorry` warnings, nothing else.
- Open pull requests on this README: #2531's conflict with this head is identical to its conflict with `main` (two blocks, none in an edited passage), so no order needs stating; #3798, #4186, #4189, #4349, #4355 and #4396 merge cleanly.

Overlap check: read VirtualFundamentalClassPartII, StackPointsAndResidualGerbes, PurityForFlatCohomology, FunctorOfPoints. Vector-bundle homotopy invariance on schemes is owned here (§5.13); VirtualFundamentalClassPartII and EquivariantIntersectionTheory cite it, extending it to algebraic spaces and to equivariant torsors. Points of algebraic spaces and stacks are owned here (§§1.7, 1.20) and cited by StackPointsAndResidualGerbes. The henselian finite étale equivalence is owned here (§0.14) and cited by PurityForFlatCohomology. FunctorOfPoints shares nothing with the edited passages.

Source independence: changed passages only; 5 passages (§§0.14, 1.7, 2.18, 5.2, 5.13) compared with 1 source (stacks-project; Fulton 1998 could not be read), none shared beyond forced statements (at most 3 consecutive words, in Elkik's lemma); largest share stacks-project, about 820 of about 1,090 locators; contents not compared: no layer added, removed or reordered.

Research link: Layer 4's alteration theorems are de Jong 1996's, Layer 2's pro-étale foundations Bhatt–Scholze 2014's, and the henselian-pair package of §§0.12–0.14 is the input Clausen–Mathew–Morrow 2021 use for rigidity. Layer 5's homotopy invariance and Gysin maps are what VirtualFundamentalClassPartII extends to stacks. Based on the README's summary and References.

## Not verifiable

- Fulton 1998, *Intersection Theory*, Proposition 1.9 and Theorem 3.3(a), cited in the changed §§5.2 and 5.13: a Springer book with no legal open copy and no entry in the manifest. The same statements were checked at Stacks 42.32.1 and 02TY.
- The printed book pages of the moved Stacks locators (pp. 5297–5300 in §1.7, p. 1229 in §0.14, pp. 1896 and 1899–1900 in §2.18): the fetched chapter PDFs carry their own page numbers. The tags and theorem numbers were verified, and these lines were moved without change.

## Source issues

- **Misprint** in stacks-project at Lemma 42.36.3 (02TY), proof (chapter PDF p. 72): the source writes the last term of the expansion of `π^*α` as `c₁(O_D(1))^r ∩ π^*β_{r−1}`; it should be `c₁(O_P(1))^r ∩ π^*β_{r−1}`, the class on `P`, not on `D`; affects nothing.
- **Misprint** in stacks-project at Lemma 42.36.3 (02TY), proof (chapter PDF p. 72): the source concludes by citing Lemma 42.26.4, the projection formula for `c₁` under proper pushforward; it should cite Lemma 42.36.2, the uniqueness of the projective bundle decomposition for `ℙ(E ⊕ O)` of rank `r + 1`; affects nothing.

## For the human reviewers

- none
