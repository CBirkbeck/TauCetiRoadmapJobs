# Review of MotivesAndAlgebraicCyclesPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. It is accepted. The two changed lines, the `*Needs:*` line of §9.1 and one paragraph of the supplier contracts, now cite AdicCoefficientsAndComparisons §L5.1 in place of the whole Layer L5. §L5.1 is the section this pull request numbers in that supplier, its subject is unchanged, and it states the smooth alteration pair with hypotheses that cover what Scholze's proof of Proposition 10.1 uses over the algebraically closed residue field. There is one small correction and no format notes, none blocking: the eleven supplier gaps inherited from `main` (untouched text), one of which can now be closed by citing KTheoryFiniteLocalFields §6.15. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps inherited from `main` are still declared, and one of them is now stated by its supplier

Readers can trip over these gaps in the `*Needs:*` lines and routes of §§1.5, 2.1, 3.3, 4.1, 4.7, 5.4, 6.1, 6.3, 7.1, 7.3, 7.4, 7.6 and 7.7, and in the eleven "must provide" paragraphs of `## Exact supplier contracts` (lines 1490–1498, 1508–1514, 1520–1522). An implementer of those sections works against contracts that no roadmap states. This pull request does not touch them, so the remark is for a separate pull request.

One of the eleven can be closed by a citation alone. KTheoryFiniteLocalFields §6.15 on `main` proves that restriction `K(F; ℤ/n) → K(E; ℤ/n)` is an equivalence for separably closed fields `F ⊂ E` with `n` invertible in `F`. That contains the `suslin-rigidity` contract (line 1520) used in §7.6 (line 866), so cite §6.15 there. For each of the other ten, the repair is to state it in its supplier as a new section at the end of the layer the contract names and cite it, or, where the statement is special to this roadmap, to state it here. They are:

- for EnhancedDerivedSheaves: `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution`, `augmentation-ideal-filtration` and `einfty-fracture-square`;
- for SchemeKTheoryOperations: `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent` and `valuation-ring-k-regularity`;
- for KTheoryFiniteLocalFields: `padic-k-integers-oc` (its §6.5 treats only local fields, not `O_C`).

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 `*Needs:*` (line 968) | AdicCoefficientsAndComparisons §L5.1 | yes, at this head (supplier line 1638); on `main` the same unit, without an id (line 1637) | yes: for any field, an alteration with a smooth projective compactification and strict normal-crossing boundary over a finite extension | over the algebraically closed residue field `k` the extension is `k` itself |
| §9.1 `*Needs:*` | EnhancedDerivedSheaves §E5:presentability.4 | yes (line 1733) | yes: `IsRigid`, a compact unit over `Sp` | citation unchanged |
| §9.1 `*Needs:*` | TropicalAndBerkovichArithmetic §1.1 | yes (line 765) | yes: Gauss points, discs, annuli | citation unchanged |
| §9.1 `*Needs:*` | TropicalAndBerkovichArithmetic §1.2 | yes (line 790) | yes: the four types of points over an algebraically closed complete field | citation unchanged |
| Supplier contracts (line 1534) | AdicCoefficientsAndComparisons §L5.1 | yes | yes: `smoothAlterationPair` is its target name (supplier line 1670) | the only change in the line |
| Supplier contracts (line 1534) | the other 24 sections of the line (MotivesAndAlgebraicCycles §§4.1–4.6, 4.9, 4.11, 4.15–4.18; MotivicEtaleKTheory §2.2; ProfiniteCohomology §§9.6, 10.2, Layer 11; SchemeAndStackFoundations §2.16; EtaleCohomologyFoundations §§F.2.1, F.2.3, F.3.0; RepresentationTheory/LieGroups Layer 8; ComplexComparisonPartII §C5.1; CharacteristicClasses §C5; MorseNovikov §6.5) | all, at this head | yes, as described; the line's text for them is unchanged | none of those folders is changed by this pull request |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §9.1 using §L5.1 | `F = k` algebraically closed, `X = Spec R̄_i` smooth affine integral, `Z = ∅` | §L5.1: finite `F'/k`, so `F' = k`; `X̄₁` smooth projective over `k`, strict normal-crossing boundary | Scholze, proof of Prop. 10.1 (lines 2242–2243): an alteration giving a smooth projective compactification with normal-crossing boundary | covered |
| §L5.1, dimension 0 | `X = Spec k` | identity alteration, `X̄₁ = Spec k`, `D = ∅` | the empty divisor is strict normal crossing | holds (base of the induction) |
| §L5.1, dimension 1 | `X = G_m,k`, `Z = ∅` | `X̄₁ = ℙ¹_k`, `D = {0, ∞}` | two disjoint smooth components of codimension 1; no double intersections | holds (the annulus case of the route) |
| §L5.1, the `F'` clause | `F = 𝔽_p(a)`, `X = 𝔸¹`, `Z = V(T^p − a)` | over `F' = F(a^{1/p})`, `Z_red` is one `F'`-point and `D = {a^{1/p}, ∞}` | over `F`, `Z = Spec F(a^{1/p})` is regular, not smooth | holds; `F' ≠ F` only off perfect fields, unused in §9.1 |
| Layer-level citations left as they are | lines 1066, 1146, 1182, 1443: "AdicCoefficientsAndComparisons Layer L5" | at this head Layer L5 is §§L5.1–L5.3 | each still reaches §L5.1 | resolve |
| Scholze locators of §9.1 | Prop. 10.1 and proof, p. 53; Thm 1.12, p. 6 | as cited | Scholze line 2215 under printed page 53 (running head line 2209); line 245 under printed page 6 (head line 213) | hold |
| Hypotheses of §9.1 | discrete versus nondiscrete `C` | nondiscrete, with the discrete case in §10.3 | Scholze §10 opens with a non-discrete `C` (line 2213); the discrete case is Thm 11.1 | agree |

- Source locators checked against the text: 3 (Scholze, Proposition 10.1 and the use of alterations in its proof, p. 53; Theorem 1.12, p. 6). None of the fifteen seeded targets lies in a changed or affected passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 28 in the two changed lines (the first table), plus the four untouched citations of AdicCoefficientsAndComparisons Layer L5 (lines 1066, 1146, 1182, 1443), which still resolve. No library declaration is cited by the change.
- Record: the merge base and this head both have 13 layers, none removed, retitled or added. No heading and no Lean declaration is removed, and `Suggested.lean` is unchanged.
- Duplication: the change adds no object. The smooth-pair alteration has one owner, AdicCoefficientsAndComparisons §L5.1, which refines SchemeAndStackFoundations §4.19.
- Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD or CYCLE line. No supplier is added or dropped: AdicCoefficientsAndComparisons, on `main` and earlier in the merge order, already was one.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file states nothing, and its docstring names each headline with the carrier it lacks, so there was nothing to probe for padding or to compare by `#check`.
- Worker's checks: all passed. The inherited gaps are C01; the `import Mathlib` note is about form only and is raised nowhere. Previous AI review (round 6, of another pull request on this folder): its C01 (inherited gaps) is not repaired and stays untouched text (C01 here); its C02 concerned that pull request's description and does not apply here.
- Description: read against this head. Its sentence on citations that name a single section's object now naming that section covers this folder's change, and "87 READMEs" is right (87). Open pull request #5417 leaves this README as it is on `main`, so there is no conflict.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`; the open heads under #5417 are the same roadmaps), with EnhancedDerivedSheaves and AnalyticStacks. Nothing is shared: RationalAnalyticPrismatization consumes this roadmap's Layer 0, while AnalyticStacks and EnhancedDerivedSheaves supply it (the six-functor construction; §§E2.9 and E5:presentability.4). The change adds no object; the alteration it cites is owned by AdicCoefficientsAndComparisons §L5.1.

Source independence: changed passages only. The 2 changed lines (README lines 968 and 1534), which change only a section id, and the route of §9.1 around them were compared with 1 source (Scholze, proof of Proposition 10.1). No run is shared beyond forced terms (topological transcendence degree, normal-crossing boundary, smooth projective compactification). The largest share is Scholze, about 106 of 126 locators. No layer was added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024): cancellation, motivic K-theory, rigidity at geometric points (§9.1, Proposition 10.1), the comparison with Cisinski–Déglise's étale motives (2013) and the monodromy equivalence. The changed §9.1 takes de Jong's alterations through AdicCoefficientsAndComparisons §L5.1. Rests on the README Summary and Scholze pp. 6, 53.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
