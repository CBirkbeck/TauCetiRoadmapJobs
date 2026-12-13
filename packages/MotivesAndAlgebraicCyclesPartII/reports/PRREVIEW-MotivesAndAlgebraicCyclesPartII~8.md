# Review of MotivesAndAlgebraicCyclesPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. It is accepted. The two changed lines, the `*Needs:*` line of §9.1 and one paragraph of the supplier contracts, cite AdicCoefficientsAndComparisons §L5.1 in place of the whole Layer L5; §L5.1 exists at this head, is the section whose target is `smoothAlterationPair`, and its hypotheses cover what Scholze's proof of Proposition 10.1 takes from alterations over the algebraically closed residue field. There is one small correction and no format note, none blocking: the eleven supplier gaps inherited from `main` (untouched text), one of which can be closed by citing KTheoryFiniteLocalFields §6.15. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps inherited from `main` are still declared, and one of them is already stated by its supplier

An implementer of the sections of Layers 1–7 whose `*Needs:*` lines name these gaps works against contracts that no roadmap states: the eleven "must provide" paragraphs of `## Exact supplier contracts` (README lines 1490–1498, 1508–1514, 1520–1522). This pull request does not touch them, so the remark is for a separate pull request.

One of the eleven needs only a citation. KTheoryFiniteLocalFields §6.15 on `main` proves that restriction `K(F; ℤ/n) → K(E; ℤ/n)` is an equivalence for separably closed fields `F ⊂ E` and `n` invertible in `F`, says that every extension of algebraically closed fields is included, and its consumer list already names §7.6 of this roadmap. That is the `suslin-rigidity` contract (line 1520) used in §7.6 (line 866): cite §6.15 there. For each of the other ten the repair is to state it in its supplier as a new section at the end of the layer the contract names and cite it, or, where the statement is special to this roadmap, to state it here:

- EnhancedDerivedSheaves: `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution`, `augmentation-ideal-filtration`, `einfty-fracture-square` (its README, on `main` and at this head, has no unit on Breen–Deligne resolutions, the augmentation-ideal filtration or the fracture square);
- SchemeKTheoryOperations: `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent`, `valuation-ring-k-regularity` (no heading of it on `main` concerns `KH`);
- KTheoryFiniteLocalFields: `padic-k-integers-oc` (its §6.5 treats the valuation ring of a local field, not `O_C`).

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 `*Needs:*` (line 968) | AdicCoefficientsAndComparisons §L5.1 | yes, at this head (supplier line 1638); on `main` the same unit without an id | yes: for any field, an alteration with smooth projective compactification and strict normal-crossing boundary over a finite extension | over algebraically closed `k` the extension is `k` |
| §9.1 `*Needs:*` | EnhancedDerivedSheaves §E5:presentability.4 | yes (line 1733 at this head) | yes: dualizable, compactly assembled and rigid categories (`IsRigid`) | citation unchanged |
| §9.1 `*Needs:*` | TropicalAndBerkovichArithmetic §1.1 | yes (`main`, line 765) | yes: Gauss points, discs | citation unchanged |
| §9.1 `*Needs:*` | TropicalAndBerkovichArithmetic §1.2 | yes (`main`, line 790) | yes: the four types of points | citation unchanged |
| Supplier contracts (line 1534) | AdicCoefficientsAndComparisons §L5.1 | yes | yes: `smoothAlterationPair` is its target name (supplier line 1670) | the only change in the line |
| Supplier contracts (line 1534) | the other sections of the line (MotivesAndAlgebraicCycles, MotivicEtaleKTheory, ProfiniteCohomology, SchemeAndStackFoundations, EtaleCohomologyFoundations, RepresentationTheory/LieGroups, ComplexComparisonPartII, CharacteristicClasses, MorseNovikov) | text identical to `main`; no citation of them reported unresolved | unchanged from the accepted text | none of those folders is changed by this pull request |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §9.1 using §L5.1 | `F = k` algebraically closed, `X = Spec R̄_i` smooth affine integral, `Z = ∅` | §L5.1: finite `F'/k` forces `F' = k`; `X̄₁` smooth projective over `k`, boundary strict normal crossing | Scholze, proof of Prop. 10.1 (Scholze lines 2242–2243): alterations give a smooth projective compactification with normal-crossing boundary | covered |
| §L5.1, dimension 0 | `X = Spec k`, `Z = ∅` | identity alteration, `X̄₁ = Spec k`, `D = ∅` | empty divisor is strict normal crossing; 0 components | holds (base of the induction) |
| §L5.1, dimension 1 | `X = 𝔾_m` over `k`, `Z = ∅` | `X̄₁ = ℙ¹_k`, `D = {0, ∞}` | 2 disjoint smooth points of codimension 1; pairwise intersection empty | holds (the annulus case) |
| §L5.1, the `F'` clause | `F = 𝔽_p(a)`, `X = 𝔸¹`, `Z = V(T^p − a)` | over `F' = F(a^{1/p})`: `Z_red` one `F'`-point, `D = {a^{1/p}, ∞}` | over `F`: `Z = Spec F(a^{1/p})`, regular, `Ω_{Z/F}` of rank 1 ≠ 0, not smooth | holds; `F' ≠ F` only off perfect fields, unused in §9.1 |
| Layer citations left as they are | README lines 1066, 1146, 1182, 1443: "AdicCoefficientsAndComparisons Layer L5" | Layer L5 at this head = §§L5.1–L5.3, title "Alterations and normal-crossing boundaries" | each still contains §L5.1; line 1443 names the layer's own subject | resolve |
| Scholze locators of §9.1 | Prop. 10.1 with proof, p. 53; Thm 1.12, p. 6 | as cited | Scholze line 2215 under running head "53" (line 2209); line 245 under running head "6" (line 213) | hold |
| Hypotheses of §9.1 | discrete versus nondiscrete `C`; equal versus mixed characteristic | nondiscrete; generators only in equal characteristic with a splitting `k → C` | Scholze §10 opens with nondiscrete `C` (line 2213); generators under the same two hypotheses (lines 2216–2218) | agree |

- Source locators checked against the text: 3 (Scholze, Proposition 10.1; the use of alterations in its proof, p. 53; Theorem 1.12, p. 6). None of the fifteen seeded targets lies in a changed or affected passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved: the 4 of §9.1's `*Needs:*` line and §L5.1 in the contracts line, at this head or on `main`; the four untouched citations of Layer L5 still resolve. No library declaration is cited by the change.
- Record: merge base and head both have 13 layers; no heading and no Lean declaration removed, added or retitled; `Suggested.lean` unchanged.
- Duplication: the change adds no object. The smooth-pair alteration has one owner, AdicCoefficientsAndComparisons §L5.1, which refines SchemeAndStackFoundations §4.19.
- Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier added or dropped.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file (52 lines) states nothing and its docstring names each headline with the carrier it lacks, so there was nothing to probe for padding or to compare by `#check`.
- Automatic checks: all passed. The inherited gaps are C01; the note on `import Mathlib` is about form and raised nowhere. Previous AI review (round 7, same change): its only remark, C01 on the inherited gaps, is not repaired and lies in untouched text; it is C01 here.
- Description: read against this head. "Citations elsewhere that name a single section's title or object now name that section" covers this folder's change (it has no entry of its own and needs none), and "against `main` it changes 87 READMEs" is right (87 files, all READMEs). The other open pull request changing this folder's neighbourhood (the marking of core roadmaps) merges cleanly with this one.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`), with EnhancedDerivedSheaves and AnalyticStacks; nothing shared. The change adds no object, and the alteration it cites is owned by AdicCoefficientsAndComparisons §L5.1.

Source independence: changed passages only. The 2 changed lines (README lines 968 and 1534), which change one section id each, and the route of §9.1 around them were compared with 1 source (Scholze, proof of Proposition 10.1); nothing shared beyond forced terms (topological transcendence degree, normal-crossing boundary). Largest share Scholze, about 106 of 126 locators. No layer added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024): cancellation, motivic K-theory, rigidity at geometric points (§9.1, Proposition 10.1), the comparison with Cisinski–Déglise's étale motives (2013) and the monodromy equivalence. §9.1 takes de Jong's alterations through AdicCoefficientsAndComparisons §L5.1. Rests on the README Summary and Scholze pp. 6, 53.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
