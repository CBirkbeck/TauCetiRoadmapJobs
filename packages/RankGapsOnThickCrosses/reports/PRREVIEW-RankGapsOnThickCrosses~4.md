# Review of RankGapsOnThickCrosses (pull request #7685 at 5e30586)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is not in the mathematics: the commit that merged main into the branch also rewrote two generated lists, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which lie outside the folders of this pull request, and the head now conflicts with main in exactly those two files. The roadmap's own text was read in full again and its statements, Checks and supplier citations hold; since the last review it changed only by following the renumbered supplier sections (SchemeAndStackFoundations §§0.33–0.35 and 2.27–2.30), and every citation resolves. There is one small correction and no format note; nothing is left for a human to decide.

## R01 (P2) — The head changes two generated lists outside the roadmap folders, and conflicts with main in them

A maintainer cannot merge this head: merging it with main stops with conflicts in `goals/GRH-items.md` and `goals/LMFDB-items.md` and in no other file. These lists are generated on main from the READMEs, and `goals/README.md` says, under "Pull requests that change a roadmap", that the workflow "does not fail because the generated items files are now stale: the author of a roadmap change does not regenerate them". Every regeneration on main therefore conflicts again with a branch that carries its own copy.

How I know. The merge commit `5e30586` differs from its second parent, main at `703fe0c`, in these two files (97 lines added, 72 removed): the `needs:` lists of other roadmaps' items gain `AlgebraicModuliForArithmeticGeometry.1.8`–`1.10` and `SchemeAndStackFoundations.0.32`–`0.35`, `2.26`–`2.30`, `4.26` and `StableReduction.2.9`, and ten items of AlgebraicModuliForArithmeticGeometry get new fingerprints. Nothing is removed from a `needs:` list. So the files were regenerated on the branch, not merged. A trial merge of the head with the present main reports conflicts in these two files only. The previous head, `0eaa575`, had no change outside the four folders.

The smallest change: take main's copies of the two files (for instance `git checkout origin/main -- goals/GRH-items.md goals/LMFDB-items.md` after merging the present main) and commit that; the fingerprint record `goals/fingerprint-changes/AlgebraicModuliForArithmeticGeometry-08e6c429.toml` stays. The description's sentence that the pull request changes no path outside its roadmap folders is false at this head and becomes true again with that commit.

## C01 — The Status of §6.2 says (ii) is proved "in the files named", but its declaration is in a file the Locator does not name

A reader who looks for the formal form of §6.2(ii) (split evaluation gives evaluation-completeness for `L^m`, `m` large) in the three files of the Locator (line 1396) does not find it. `UniformRankGap/EvalEventual.lean` has `EvalSplit` and `VB.eventually_evalSplit`, `UniformRankGap/EvalComplete.lean` has `EvalComplete`, `of_probes` and `fwd_of_probes`, and `UniformRankGap/Supply.lean` uses the statement in its private lemma `probe` through `EvalSplit.eventually_evalComplete`, which is declared in `UniformRankGap/EvalLift.lean` (OAI26lib; proper `π`, `M` a vector bundle, `L` ample, the same hypotheses as (ii)).

Add `UniformRankGap/EvalLift.lean (EvalSplit.eventually_evalComplete)` to the Locator of §6.2 and "(ii) by EvalSplit.eventually_evalComplete" to its Status line (line 1400).

## Deferred findings

- D01 — resolved: main was merged; the additions are now SchemeAndStackFoundations §§0.33–0.35 and 2.27–2.30, after main's §§0.32 and 2.26, and every citation in the four folders follows.

## Previous findings

The previous report has no finding (R); its one small correction is accounted for.

- C01 — repaired: the description now reads "Six other open pull requests append differently titled sections at the end of the same layers", names "DivisorClassesOnSurfacesOverFiniteFields (#8015) adds §2.26 (universe invariance of sheaf cohomology)", and has a paragraph on "TwistedBundlesAndHermitianPencilsPartII (#7915) adds a differently titled §1.10".

## Verified sound

| statement | instances tried | values computed (README / here) | result | change |
|---|---|---|---|---|
| 1.1 Flags | ℙ², `(x, y, w)` and `(x, y, y)`; OAI26lib `BFlag` | common zero of `(x,y,y)`: `(0:0:1)`; `BFlag` fields: `Hx`, `H`, three families, marks `Side → ℕ`, three normalisations | agrees | none |
| 1.2 Panels | ℙ², `O(a)`, `a = 1, 2`; `BFlag.Over`, `Split`, `Surface` | rank of `[y:w]` on `D`: `a·a` = 1, 4; source asks `2 ≤ d`, flat, qc, lft, separated, `x` regular, rank `d` | agrees; a line gives no panel | none |
| 1.3 Tilts and boards | conic panel `x = Y²−XZ`, `y = X²−Z²`, `w = X²+Z²`; 𝔸² char 2; `t ↦ t+1` on `𝔽₃[t]` | `y = s⁴−t⁴`, `w = s⁴+t⁴`, 8 marks, `u ↦ −u` fixes none; `k[u,v]/(u²)` over `k[v²]`: rank 4; `(t+1)³−(t+1)−1 = t³−t−1` | Checks true; `Panel.Tilt`, `Board` fields match | none |
| 1.5 Families of germs | `Spec ℚ`, `x=y=w=1`; `𝔽₃[t,v]`, `t ↦ 2t³` | `z = 2 ≠ 1`, normalised frame gives `1/2`; `2·2t³ = t³` in `𝔽₃`, `T^♮x = 2t³ ≠ x³` | Checks true; normalisations as in `BFlag` | none |
| 2.1 Cofaces (used by 2.2, 2.3) | `d₀=δ¹`, `d₁=δ⁰`, `d₀₁=δ²`, `d₀₂=δ¹`, `d₁₂=δ⁰` | `δ²δ¹=δ¹δ¹`, `δ²δ⁰=δ⁰δ¹`, `δ¹δ⁰=δ⁰δ⁰`: the three identities; opposite naming gives `d₁₂d₁ = d₀₁d₀`, false for Čech | holds | none |
| 2.2 Curvature and gerbes | `L = ∂u`; `L_M = d₀(e)/d₁(e)`; frame `ue` | `curv(∂u)`: numerator `d₀₂d₁u/d₀₂d₀u`, denominator `d₁₂d₁u/d₀₁d₀u`, equal; `L_M` changes by `(∂u)⁻¹`; `∂v = L_M ⇔ d₁(ve) = d₀(ve)` | holds; `IsGerb`, `GenericLine` match | none |
| 2.3 Charge convention (with supplier §2.28) | `A` of size 1; `A^T`; `A^{−T}` | `d₀₂L = g·d₁₂L·d₀₁L ⇔ g = curv L`; supplier cocycle `d¹g = d⁰g·d²g` is the same order; `A^T` reverses factors, `A^{−T}` has charge `g⁻¹` | conventions agree | none |
| 2.6 Bounds and readiness | ℙ¹: `O(−1)`; elliptic curve `O`, `L = O(P)` | `H¹(O(−1+n)) = 0 ⇔ n ≥ 0`; dual `O(1)`: `n ≥ −2`; bound 0; ready at `t ⇔ t ≥ −1`; `h⁰(O(P)) = 1`, not generated | Checks true; `Regular`, `HasBound`, `Ready`, `Subframe` match | none |
| 2.7 The bridge (headline) | `n = 3`, `a = 1`; `K = ℝ`; `X = Spec k ⊔ Spec k` | `ζ` acts by `ζ`, not `ζ²`; `ℝ^×/N(ℂ^×) = {±1}`; ranks `(1,2)` not represented, `(r,r)` are | holds | none |
| 2.8 Lifting and levels | `D → D_2`, `n = 2`, `1+ε`; `N = 1` | `(1+ε/2)² = 1+ε`; `μ_n` bijective on strictly henselian local rings, so one lift per root; only level `(1,1,1)` | holds; `Level`, `Transport`, `exists_transport` (commuting tilt) match | none |
| 2.9 Warps, looms, batches | full warp `q = 2`, `a = (2,−1,−1)` and `(1,−1,−1)` | weight `2+1+1 = 4 = 2q`; sums 2 and 0; charge of `Q^*E·c^a`: `(Q^*g)^a(g^q/Q^*g)^a = g^{qa}` | holds; `Batch` fields match | none |
| 2.10 Change of point system | `Spec k`, `P′ = {Spec k^sep}` | `C⁰_{P′} = k^sep`; classes `H²(k, 𝔾_m) ≅ Br(k)` on both sides; supplier §2.28 has the point-system statement | holds | none |
| 3.2 Trades | `f = id`; Frobenius of 𝔸¹, `S` a point | cost 0, bonus 1; `P = Spec k[t]/(t^p)`, `p` graded pieces, `χ` times `p`; `trade_radicial`: same hypotheses | holds | none |
| 3.3 Motions | `#J = 2`; `e ↦ x + ⌈e/r⌉`, `r ≥ 2` | rank factor `r^{2·2} = r⁴`; `x + ⌈(2x+2)/2⌉ = 2x+1 ≤ 2x+2`; `f^*Q^*g′ = g^q·curv(c)⁻¹ = Q^*g` | holds; `Motion`, `Compress`, `Motion.euler` match | none |
| 4.1 Regularisation | against OAI26lib `Approx` | quantifiers in the same order: level, `I`, `G`, eventually in `e`, then `h`, `M`, `E`, `J` with `n²` elements, then `L′`, `F` | agrees | none |
| 4.2 Regular alphabets (headline) | `q = 2`, `x = 3`, `c = 0` | `1 + 12n² ≤ n³`: `n = 12`: 1729 > 1728; `n = 13`: 2029 ≤ 2197; `eventually_approx`: bound `n³ − c`, perfect field | holds | none |
| 5.1 Rank-one threshold (headline) | `2×2` matrix `ad = bc`, `a` unit; `e = 1`; `g = 1` | `(1, c/a)^T·(a, b)`; `H¹(O(−dD))` grows on a curve; `1 = curv 1`; negative vanishing needs `i < e`, used with `i = 0, 1 < 2` | holds | none |
| 6.2 Split evaluation and supply | `ℙ¹_{𝔽_{p²}}` over `𝔽_p`; nodal conic; two points | `(ω^{p^n})^{p^n} − ω = ω^{p^{2n}} − ω = 0`; `H⁰(O) = k`; kernel `W` at first point; `ρ·rank = q^{2n} ≤ h⁰` | holds; (ii)'s declaration is in another file (C01) | Locator |
| 7.1 Ahead condition | pair warp, `s = (0, i)`; empty index | `sign(0) + sign(i) = 0`; `0 ≤ 0`; source `nh` divides by the index size, real `0/0 = 0` | agrees with `ChargedData`, `Ahead` | none |
| 7.2 Comparisons | `O` on ℙ², `n = 2`; `A = H^{t−1}`; (vi) | `χ(O_{2D}) = 1 + 0 = 1 = χ(O) − χ(O(−2))`; difference `n·δ`; `nχ(W) = χ(W)/(R²·rank A) ≤ χ(V)/R²` | holds; `eulerD_ready`, `eventually_shift`, `hD_compare` match | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (iii) | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, base change for integral `f` |
| Conventions (iii) | SchemeAndStackFoundations §2.27 | yes | yes | lifts, stalk formula, off the image, counit |
| Conventions (iii) | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance |
| 1.4 | SchemeAndStackFoundations §0.9 | yes | yes | descent to a finite stage |
| 1.4 | SchemeAndStackFoundations §0.29 | yes | yes | both named declarations present |
| 1.4 | SchemeAndStackFoundations §0.35 | yes | yes | (a), (d), (e) |
| 1.4 | JacobianChallengePartII §0.0 | yes | yes | line bundles, morphisms, equalities |
| 1.5 | SchemeAndStackFoundations §2.5 | yes | yes | the term `G⁰` |
| 2.1 | SchemeAndStackFoundations §2.28 | yes | yes | Godement functor, strict functoriality |
| 2.2 | SchemeAndStackFoundations §2.28 | yes | yes | exactness, `H¹` |
| 2.3 | SchemeAndStackFoundations §2.28 | yes | yes | local triviality of 1-cocycles, same order of factors |
| 2.5 | SchemeAndStackFoundations §0.33 | yes | yes | finite locally free direct images |
| 2.5 | SchemeAndStackFoundations §2.27 | yes | yes | lifts and finite stalk formula |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | regularity, bound, (b) |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes | yes | headings read |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes | yes | class of a banded gerbe |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | weight by `ζ ↦ ζ^i`, noetherian `X` |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes | yes | weight kept, rank times degree |
| 2.7 | SchemeAndStackFoundations §2.3 | yes | yes | torsors |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| 2.7 | SchemeAndStackFoundations §2.28 | yes | yes | δ-functor isomorphism |
| 2.8 | SchemeAndStackFoundations §2.27 | yes | yes | at most one lift, exactly one over the image |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 2.10 | SchemeAndStackFoundations §2.28 | yes | yes | `etaleGodement_pointSystem` |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | (a)–(f), iterates |
| 3.2 | SchemeAndStackFoundations §0.34 | yes | yes | a section is a surjective closed immersion, nilpotent on noetherian `P` |
| 3.2 | SchemeAndStackFoundations §2.29 | yes | yes | `eulerChar_nilpotentIdeal` |
| 4.1, 4.2 | SchemeAndStackFoundations §0.35 | yes | yes | (b) cartesian squares |
| 5.1 | AlgebraicModuliForArithmeticGeometry §§1.8, 1.9 | yes | yes | tensor rule (c); `i < e` |
| 5.1, 5.2 | SchemeAndStackFoundations §2.29 | yes | yes | layers `M|_D ⊗ O(−jD)` |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes | yes | `e = 1`, `i = 0` on `D` |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | iterate rule |
| 6.2 | SchemeAndStackFoundations §§0.33, 0.35 | yes | yes | projection formula; fibres of Frobenius pushes |
| 6.2 | SchemeAndStackFoundations §2.6 | yes | yes | `ample_serre_vanishing` |
| 6.3 | AlgebraicModuliForArithmeticGeometry §§1.9, 1.10 | yes | yes | 1.10(b), (c) with `e = 2`, `i = 1` |
| 6.3 | SchemeAndStackFoundations §§0.33, 0.35, 2.29 | yes | yes | |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes | yes | |
| 7.2 | SchemeAndStackFoundations §§2.5, 2.29 | yes | yes | vanishing above the dimension; `thickDivisor_filtration` |
| 7.2 | SchemeAndStackFoundations §2.30 | yes | yes | (c): `χ` on an integral curve, top cohomology on the surface |

- Previous findings: the one small correction of the previous report is repaired; D01 is resolved at this head.
- Source locators checked against the text: 62 declarations of OAI26lib in 34 files (all present under the names given; definitions and statements compared for the 15 sampled sections; one file missing from a Locator, C01); 12 locators of OAI26TCD (Definitions 3.2–3.5, 3.7–3.10 and 4.1, Lemmas 4.2–4.4 and 5.3–5.5, display (5.2), Section 3.5.1, with printed pages 19–28 as cited); 6 of LIE08 and 4 Stacks tags present.
- Library declarations opened at the pins: 15 (Mathlib `Scheme.Hom.finrank`, `Scheme.Hom.finrank_of_isPullback`, `Scheme.Hom.finrank_SpecMap_algebraMap`, `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, `Module.Flat.projective_of_finitePresentation`, `UniversallyInjective`, `universallyInjective_eq_diagonal`, `pointSmallEtale`, `Sheaf.H`; Tau Ceti `GeometricPoint.ofPoint`, `LineBundleClass.IsAmple`, `InvertibleSheaf`, `Scheme.Modules.Cohomology`, `brauerCohomologyEquiv`, `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`), each in the file the README names.
- Cross-roadmap citations resolved: every row of the table above, against the suppliers at this head; the supplier additions differ from the text the previous review read only in their section numbers (compared line by line).
- Automatic checks: the dependency check printed `depcheck: 155 roadmaps, 997 edges, 0 problem(s)`; the section check printed `sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no supplier gap. The check on changes outside the folders failed and is R01.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing (the name "sheaf" in the list of declarations is a word of its docstring), so there is no signature to compare and no one-tactic probe to run. Its reasons hold at the pins: Tau Ceti's Godement resolution is on topological spaces only, and it has gerbes but no twisted modules.
- Downstream use: the bridge (§2.7), 5 clauses: cochain rings → §2.1 and SchemeAndStackFoundations §2.28; `Gerb(X)` and generic lines → §2.2; gerbe and class → AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.20; twisted modules of a weight → HeightsRationalPointsAndObstructions §2.6a; `Br(K)` → SchemeAndStackFoundations §2.15 and `TauCeti.brauerCohomologyEquiv`.
- Downstream use: the rank-one threshold (§5.1), 5 clauses: twisted bundles of opposite charges → §2.3; bounds → §2.6 and AlgebraicModuliForArithmeticGeometry §1.8; `dD` and its layers → SchemeAndStackFoundations §2.29; negative vanishing → AlgebraicModuliForArithmeticGeometry §1.9; generic line → §2.2. Regular alphabets (§4.2), 4 clauses: board → §1.3; level → §2.8; batch → §2.9; regularisation → §4.1.
- Filed text: none found.

Overlap check: read RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIV, TwistedBundlesAndHermitianPencilsPartV and TwistedBundlesAndHermitianPencils; nothing shared. Each cites this roadmap for flags, tilts, boards and the cochain model, and no other roadmap defines a flag, a tilt, a twisted bundle of an index, the radicial trade or regularisation. The supplier section ids that other open pull requests also take are the subject of D01 and of the description: the second to merge renumbers its addition and its citations.

Source independence: 21 passages compared with 3 sources (OAI26lib, OAI26TCD, LIE08), none shared; largest share OAI26lib, the Locator paragraph of every one of the 28 sections; contents compared with OAI26lib's folders and OAI26TCD's sections: independent (the layers follow the dependencies, cochain model before bounds before threshold, not the manuscript's Sections 3–5, whose cross of two curves is replaced by one curve).

Research link: Layers 4–7 are the uniform estimates behind the rank gap that OpenAI's 2026 preprint on the Tate conjecture for divisors uses (OAI26TCD Lemmas 5.3–5.5, read); the bridge of §2.7 connects the cochain model to Lieblich's twisted sheaves (Compos. Math. 144 (2008)). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the publisher's record. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report exists for this head, because it conflicts with the branch it merges into (R01) and there is no merge to check. Against the merge base `703fe0c` the repository's own check printed "240 sections of 2 roadmaps change fingerprint … 240 editorial, 0 strengthened, 0 unclassified; 0 problems with the record files"; the kinds were not judged here.
- OAI26lib was read as text and not compiled.
- The bodies of SchemeAndStackFoundations §§0.9, 0.29, 2.3 and 2.15 and of AlgebraicModuliForArithmeticGeometry §§4.1–4.3 were checked by their headings and the declarations the README names, not reread in full; they are on main and unchanged by this pull request.

## Source issues

- none

## For the human reviewers

- none
