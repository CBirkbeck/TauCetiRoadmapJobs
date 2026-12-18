# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 453ffe3)

**Verdict:** accepted

**Summary.** An incremental re-review of 133 changed lines since `e8feaff`. All 133 lines are `main`'s own text, brought in by merging `main` (§§7.10.6, 8.4 and 9.12 with their list lines, and five corrected *Needs:* lines); the pull request's own change to this folder is still the 66 inserted README lines the previous reviews accepted (§§7.10.4–7.10.5), unchanged. The merged passages were checked against their sources and the pins and hold. No finding and no small correction; two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — README.md, §7.10.5, *Needs:* line and the Layer 7 Dependencies: the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N02 — Some ModularCurves and GroebnerGeometry sections still go by two labels

The supplier contracts keep "(§0G)" for the relative Grassmannian where the layers write ModularCurves §0.7, and keep GroebnerGeometry "G4" beside "Layers 2 and 4". Both suppliers keep a table of former labels, so nothing is broken; this is `main`'s text and could take the new ids when it is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (the range §§1.17–1.23) — not repaired; untouched, carried as N01.
- N02 (two labels for the same supplier sections) — not repaired; untouched, carried as N02.

## Verified sound

The folder differs from `origin/main` at this head by the same 66 inserted README lines as at `e8feaff` (two headings added, none removed; `Suggested.lean` identical to `main`'s). The rows are the statements the merge brought in.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.6: for `g : X′→X` surjective, proper over integral `S`, `Pic_X→Pic_X′` is representable by quasi-affine finite-type maps over a nonempty open | `S=Spec k` (then `V=S`); `g` a `k`-point of `P¹` (not surjective); normalization of nodal and cuspidal cubic | Point of `P¹`: `ℤ→0`, fibre the constant scheme `ℤ`, not quasi-compact. Node: kernel `(k×·k×)/k× = G_m`; cusp: `G_a`; both affine of finite type | Holds; equals Kleiman, Theorem 4.18.5, printed p. 35 (`kleiman_picard` line 1672); field corollary by `T=P′`; none |
| §8.4: `Hilb_{X/B}` algebraic space for `f` separated of finite presentation; tangent space at `[C]` is `Hom(I_C, O_C)` | point of `P¹`; line in `P²`; integral curve with `C²<0` | `Hom(O(−1), k(C))`: dim 1 = dim `P¹`. `H⁰(O_C(1))`: dim 2 = dim of dual plane. `H⁰(O_C(C))=0`, degree `<0` | Holds; Stacks Quot, Proposition 9.4 (0D01) and Remark 7.10 (0CZV) (`stacks_quot` lines 1177, 969); none |
| §9.12 `globalDivisionByGenerators`: `ℓ ≥ min(m+k−1, n+k)`, `A−ℓD` nef and big | `P¹`, `J=O`, `m=2`, `k=1`, `ℓ=2`, `deg A=a`; `J=I_P`, `m=k=ℓ=1`; reduced points, `m=n`, `ℓ=n+k−1` | `a≥3`: forms of degree `a−2` are `x·h_1+y·h_2`; `a=2`: `1` not in the image of `H⁰(O(−1))=0`. `I_1=I_P`, `I_0=O`. `I_ℓ=f_*O((n−1−ℓ)F)=I_Z^{ℓ+1−n}` | Holds; equals Ein–Lazarsfeld, Proposition 1.2 (ii) (`ein_lazarsfeld_nullstellensatz` line 473); none |
| §9.12 route: Koszul term in degree `p` and the induction on `k` | `p=ℓ` (exponent 0); `p≥n+2`; step `k−1` | Degree `p`: `K_Y+f^*(A−ℓD)+(ℓ−p)N`, from `−ℓF=ℓ(N−f^*D)`. `ℓ−1 ≥ min(m+k−2, n+k−1)`; `(A−D)−(ℓ−1)D=A−ℓD`; `H^{p−1}=0` for `p−1>n` | Holds; none |
| §9.10, nef sentence: degree of `c_1(L|_C)∩[C]` nonnegative on integral closed curves; equals the pinned `LineBundleClass.IsNef` | `O(−1)` on `P¹` | Pinned definition: `0 ≤ intersectionNumber k i a` over integral closed curves of dimension 1, with `intersectionNumber = eulerDegree` of the pullback; `χ(O(−1))−χ(O)=−1<0` on both sides | Agree; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `e8feaff`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes | yes | unchanged since `e8feaff` |
| §7.10.5 | SchemeAndStackFoundations §0.8, §1.14a, §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N01) | unchanged since `e8feaff` |
| §5.1 (*Needs:* gloss) | SchemeAndStackFoundations §§1.1, 1.14, 1.15 | yes | yes: §1.14 is "Groupoids in algebraic spaces and stabilizers" | `main`'s text |
| §8.4 | SchemeAndStackFoundations §0.9, §§1.9–1.11, §1.14a; EnhancedDerivedSheaves §E1.9 | yes | yes: §E1.9 states *spaceProperSupport_coherent* | `main`'s text |
| §9.10 | SchemeAndStackFoundations §2.6, §2.18, §2.20, §5.3 | yes | yes: `projectionFormula` is in §2.18; §5.3 has `c1_degree_curve` and the Check `χ(L)−χ(O_C)` | `main`'s text |
| §9.10 | CrystallineCohomology §CR.5:log-algebra.4, §CR.5.1 | yes | yes: §CR.5:log-algebra.4 has *Divisorial log structures* (regular Noetherian `X`, SNC `D`); §CR.5.1 has *Logarithmic differentials*, *Log de Rham complexes* and *Logarithmic Cartier isomorphism* | `main`'s text; not touched by the diff |
| §9.10 | StableReduction Layer 2 | yes | yes: its §2.1 states coherent pushforward under proper morphisms over locally Noetherian bases, cohomology and base change, Grauert and semicontinuity, as the spreading-out step of `logHodgeDegeneration` uses | `main`'s text; not touched by the diff |
| §9.12 | SchemeAndStackFoundations §2.18 | yes | yes | `main`'s text |

- **Changed passages.** `git diff e8feaff 453ffe3` on the folder: 116 insertions, 17 deletions, all from the merge of `main` (the one commit of `main` touching the folder in that range). No conflict marker in the README; §7.10.6 stands after §7.10.5, ids ascending, and `main`'s text names §§7.10.4–7.10.5 nowhere else. No layer or item removed, retitled or renumbered against `main`.
- **Source locators read:** 5 (Kleiman 4.18.5; Stacks Quot 9.4 and 7.10; Ein–Lazarsfeld 1.1 (ii) and 1.2 (ii); Ein–Lazarsfeld–Smith, proof of Theorem 2.2), all agreeing with the README.
- **Library declarations opened at the pins:** 4 (`AlgebraicGeometry.Scheme.IsQuasiAffine`, `Mathlib/AlgebraicGeometry/QuasiAffine.lean`; `TauCeti.koszulComplex` and `TauCeti.koszulComplex.smul_homology_eq_zero`, `TauCeti/RingTheory/KoszulComplex/Basic.lean`; `TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`, `TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Basic.lean`); all exist as cited.
- **Internal names resolved:** `hilbertFunctorAsQuot` (§2.1), `artin_space_criterion` (§7.1), `cohStackFiniteTypeModel`, `coherentModuleHom`, `coherentModuleIsom` (§7.3), `properSpaceCompletionEquivalence` (§7.8), `relativePicardSheaf` (§7.6.1), `bigLineBundle` (§1.6), §9.4. AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5 and 4.7 exist and cite §7.10.6 and §8.4.
- **Seeded sample.** Of the sampled targets only §9.10 falls in a changed passage (the nef sentence and three *Needs:* lines), checked in the rows above. The README flags no locator as unverified.
- **The pull request's text** (the quoted description, to its cut). The sentences on this folder (gap rational-stack-presentation becoming a citation of §7.10.5; the statement and route of §§7.10.4–7.10.5) match the head; "51 README files and fourteen Lean files": 51 and 14 counted against `origin/main`; no file outside `TauCetiRoadmap/` differs from `origin/main`.
- **Overlaps.** No id cited here is dropped by an open pull request, none this pull request drops, and none of the ids two pull requests add lies in this folder. #5417 merges cleanly; #3027 conflicts in this README.
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 43 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 51, 76, 90, 122, 134) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared.

Source independence: changed passages only; 5 passages compared with 4 sources (`kleiman_picard`, `stacks_quot`, `ein_lazarsfeld_nullstellensatz`, `els_symbolic_powers`), none shared (the route of §9.12 for `k ≥ 2` is an induction, not the source's); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

Scope: mainstream mathematics — the pull request adds two units of algebraic geometry to a roadmap on main: §7.10.4 is Stacks Project, Decent Algebraic Spaces, Lemmas 5.1, 11.1, 11.4 (read in the cached chapter); §7.10.5 is the chart step of Kisin–Zhou, arXiv 2103.09945 (preprint; journal not verified). No cited source is the pull request author's.

## Not verifiable

- The description after the cut of its quoted text was not read. The previous review found there a sentence that #3027 and #6706 each add §7.10.6 and conflict with this head; #6706 is now on `main` and merged into this branch, so that sentence, if it still stands, names a conflict that is gone.
- Lazarsfeld, *Positivity in Algebraic Geometry II* (Springer, 2004), §9.6, cited beside Ein–Lazarsfeld in §9.12: paywalled, cited by its locator, not read.
- Raynaud's exposé ([Ra71], Theorem 1.1), which §7.10.6 names as holding the proof, was not read; §7.10.6 cites Kleiman's statement, which was.
- Kisin–Zhou, Corollary 5.2.7, and the Stacks locators of §7.10.4 were not reopened: the text citing them is unchanged since the reviews that read them.

## Source issues

- none

## For the human reviewers

- none
