# Review of RelativeFarguesFontaine (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `84083f4`: six README lines (three Needs lines, two statements and one supplier paragraph in 6.14, 6.14a, 7.0) now cite units of PadicHodgeTheory and AInfCohomology by title instead of by undeclared labels, and the generated progress and status files came in with the merge of `main`. Every retitled citation lands on a unit of that title that states what is used, and no statement changes. There are no findings. Of the previous review's two small corrections one is repaired (the description now has an entry for this roadmap) and one is partly repaired: one small correction remains, no format notes. Nothing is left for a human to decide.

## C01 — Two untouched lines of 6.14a and 6.15 still cite AInfCohomology units by backticked names that are declared nowhere

The repair replaced the labels on the Needs line of 6.14a and in the supplier paragraph, but the statement of 6.14a (line 2268) still reads "consume AInfCohomology §AI.2.3, `AInf.integral_robba_frobenius_descent`" and "the boundary-neighbourhood contract `AInf.Yan`", and the lattice-comparison paragraph of 6.15 (line 2292) still consumes `BKF.reconstruct_pair`, `BKF.reconstruct_morphism`, `BKF.reconstruct_tensor` and `BKF.reconstruct_modification`. None of these names occurs in the README or `Suggested.lean` of AInfCohomology or in the pinned Tau Ceti, so a reader who searches for them finds nothing, and 6.14a now cites the same two units in two forms eight lines apart. The content is there: §AI.2.3 has the units *Boundary neighbourhoods and section rings of Y^an*, *Integral Robba Frobenius descent and no-leg shtukas* and *Analytic reconstruction of a finite free BKF module*, whose four API bullets (realisation of the pair, morphisms, tensor products, the recovered lattice equal to `Ξ`) are what the four `BKF.` names stand for.

The smallest repair is the one already made on the neighbouring lines: in line 2268 write "§AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas*" and "the boundary neighbourhoods of *Boundary neighbourhoods and section rings of Y^an*"; in line 2292 write "Consume the pair, morphism, tensor and modification comparisons of *Analytic reconstruction of a finite free BKF module* (AInfCohomology §AI.2.3)".

## Previous findings

The previous review had no findings; its two small corrections are accounted for here.

- C01 (previous) — repaired: the description now has an entry "RelativeFarguesFontaine: no layer is divided. Its citations of the global-generation and GAGA, integral Frobenius and integral group-torsor units … name §3.1, §6.5 and §6.7. Its other citations of that roadmap are unchanged".
- C02 (previous) — partly repaired: lines 2254, 2264, 2280, 2362, 2375 and 2698 now cite the units by title or in words; lines 2268 and 2292 keep `AInf.Yan`, `AInf.integral_robba_frobenius_descent` and the four `BKF.reconstruct_…` names. Written again as C01 above.

## Verified sound

| statement | instances tried | README side (computed) | source / supplier side (computed) | result | change |
|---|---|---|---|---|---|
| 7.0 torsor–tensor dictionary, retitled citation of PadicHodgeTheory §5.5 | G=𝔾_m over E, R an E-algebra, η with η(χ)=L a line | torsor is Isom(R, L), a 𝔾_m-torsor, right action s·g=s∘g; η recovered as χⁿ↦L^{⊗n} | *Finite-type tensor-torsor comparison*: any field F, any F-algebra R, both actions, inverse tensor descent; no smoothness needed | covered | none |
| 6.14 relative B-pairs, citation in words | rank 0; φ(t)=pt | zero triple ↔ zero bundle; φ(1/t)=p⁻¹/t≠1/t so 1/t∉B_e | PadicHodgeTheory §7.5: finite projective B_e and B_dR⁺ modules glued over B_dR, with tensor and dual | covered | none |
| 6.14a normalized tail comparison, retitled Needs items | unit shtuka; u∈ℤ_p^×, u≠1 | W(C♭)^{φ=1}=ℤ_p; scaling by u moves 1 to u≠1, so normalisation fixes the comparison | AInfCohomology §AI.2.3: three-way equivalence Robba / W(C♭) / ℤ_p and no-leg shtukas on Y_[0,∞); boundary rings at x_{C♭} | covered | none |
| supplier paragraph, lattice recovery | pair (T, Ξ) | completed comparison must give Ξ itself, not an isomorphic free module | *Analytic reconstruction of a finite free BKF module*, fourth API bullet: reconstructed lattice equals Ξ element by element | covered | none |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.14 | PadicHodgeTheory §7.5 (relative `B`-pairs) | yes, on main | yes: relative B-pairs, patching, exact tensor equivalence | label dropped |
| 6.14 | VectorBundlesAndIsocrystals §3.1, “GAGA for the relative schematic curve” | yes, at this head | yes | unchanged item |
| 6.14a | AInfCohomology §AI.2.3, *Boundary neighbourhoods and section rings of Y^an* | yes, at this head | yes: Y_[0,r], its section rings, the stalk at x_{C♭} | title replaces label |
| 6.14a | AInfCohomology §AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas* | yes | yes: no-leg shtukas = integral Robba φ-modules = finite free ℤ_p-modules | title replaces label |
| 6.14a | VectorBundlesAndIsocrystals §6.5, “Integral Frobenius and local-system comparison” | yes | yes | unchanged item |
| 6.14a | AdicSpacesPartIII R3.5 | yes | yes | unchanged item |
| 7.0 | PadicHodgeTheory §5.5, *Finite-type tensor-torsor comparison* | yes, on main | yes: tensor-isomorphism torsor over a field, two actions, inverse descent | title replaces label |
| 7.0 | ReductiveGroups Layer 1; SchemeAndStackFoundations §§1.15, 2.3; VectorBundlesAndIsocrystals §6.7; DiamondsAndVStacks §D2.9; PerfectoidSpaces P3.17a.1–P3.17a.4 | yes | yes | unchanged items, as in the previous review |
| supplier paragraph | AInfCohomology §AI.2.3, *Analytic reconstruction of a finite free BKF module* | yes | yes: recovered lattice equals Ξ | title replaces label |

- Source locators checked against the text: none new; the diff changes no locator and no statement, and no target of the seeded sample falls in a changed passage.
- Supplier text opened at this head: AInfCohomology §AI.2.3 (three units by title), PadicHodgeTheory §5.5 and §7.5; all five titles or objects are present with the content cited.
- Cross-roadmap citations resolved: 9 rows above; no id this README cites is dropped or defined only by another open revision; the other open pull request touching the folder merges cleanly with this head.
- Record check: 0 headings removed or retitled, 0 Lean declarations changed against the merge base; the folder's change against `main` is 22 README lines. The progress and status files changed only through the merge of `main`.
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) exits 0 with 14 warnings, all `declaration uses sorry`; no `set_option`.
- Pull request text: the entry for this roadmap matches the head (sections 5.3, 6.11, 6.12, 6.14, 6.14a, 7.0, one scope paragraph, two supplier contracts; three AInfCohomology units cited by title). Every file the pull request changes lies in one of its own roadmap folders.

Overlap check: read FarguesFontaineDiamonds, AInfCohomology, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals; the changed lines touch no-leg descent and BKF reconstruction (owner AInfCohomology §AI.2.3; this roadmap owns only the normalized tail comparison of 6.14a), relative B-pairs and the field tensor torsor (owner PadicHodgeTheory §§7.5, 5.5; the O_E extension is 7.0 here). Nothing else shared.

Source independence: changed passages only; 6 changed lines compared with 3 sources (SW, KL, Deligne–Milne), none shared: the change replaces labels by supplier titles and adds no source wording; largest share FS, 43 of the 100 source lines that open with a source key; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze, Geometrization of the local Langlands correspondence, and restate Scholze–Weinstein (2020) Lectures 12 and 19 and Kedlaya–Liu (2015) §8.9 in relative form; rests on the README's sources and SW pp. 103–105, 178–180.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
