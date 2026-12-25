# FIX-RT-ActivationOfProjectedProductsPartII~2

Both reviews of red-team round 2 accept the roadmap and raise no finding (no R or F item). Between them they raise three small corrections and five format notes, two of which (RT-ActivationOfProjectedProductsPartII~2a/N03 and RT-ActivationOfProjectedProductsPartII~2b/N01) are the same remark. Each item is settled below under its own heading. The edits touch `packages/ActivationOfProjectedProductsPartII/README.md` only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two units under `additions/` are unchanged.

## RT-ActivationOfProjectedProductsPartII~2b/C01 (small correction) — applied

3.13(c): "is *apart* if distinct members have disjoint interiors" → "is *apart* if R_i and R_j have disjoint interiors whenever i ≠ j".

Evidence: the library's definition indexes the condition (OAI26lib, `ANG/Crossing.lean`, `Apart`: for i, h in S with i ≠ h the interiors of R i and R h are disjoint; worker's extraction of that file, lines 27–29). The route of (c) ("one term remains, the others transparent by disjoint interiors") uses disjointness for every pair of distinct indices. The reviewer's instance checks out. With R₁ = R₂ = K = [−1, 1] and x typed on K, the cover condition holds and proj_K(x) ≡ x (3.12(d)), so the first clause would give x ≡ 2x, that is, x transparent. Under the new wording that family is not apart.

Pattern: no other text defines apartness or speaks of distinct members ("distinct" now appears only in the new Check and in 4.14(e), where it is about knots). The Summary's "apart family" and the module docstring's "apart family" take the definition from 3.13(c) and need no change. The library's `Apart` already has this form, so `Suggested.lean` is unaffected. The route of 3.13(e) uses the one-member family {J}, which is apart under either reading.

## RT-ActivationOfProjectedProductsPartII~2b/C02 (small correction) — applied

1.1 `*Needs:*`: "PressureLawsAndTaggedPackets §1.6" → "PressureLawsAndTaggedPackets §§1.1, 1.6 and 1.9". The same change is made in the Layer 1 Dependencies paragraph.

Evidence: 1.1 opens with "S a scene (PressureLawsAndTaggedPackets §1.1)". Its booths and tests are "at the ports of a mode v", and the Conventions take a mode's ports from PressureLawsAndTaggedPackets §1.9. At the head that adds PressureLawsAndTaggedPackets, §1.1 defines scenes and §1.9 defines setups over a number field and a scene, with costs at none and at the finite places. The setup's flow has the finite places, and §1.7 gives a flow ports at each place. PressureLawsAndTaggedPacketsPartIV §2.2 itself writes "S a scene (PressureLawsAndTaggedPackets §1.1)" and "the ports of PressureLawsAndTaggedPackets §1.9 at v".

Pattern: three other sections use the same supplier definitions in their statements without citing them, and each now cites them on its `*Needs:*` line and in its layer's Dependencies paragraph:
- 1.18 ("S a scene, C costs over (S, F)") gains PressureLawsAndTaggedPackets §1.1 and PressureLawsAndTaggedPacketsPartII §1.3;
- 2.6(a) (a studio has "a scene S") gains PressureLawsAndTaggedPackets §1.1;
- 2.7(b) ("every test T at the ports of v") gains PressureLawsAndTaggedPackets §1.9.

No new supplier roadmap enters: PressureLawsAndTaggedPackets and its Part II were already suppliers. The dependency check and the section check are clean after the change (below).

## RT-ActivationOfProjectedProductsPartII~2b/C03 (small correction) — applied

2.6(b): after "…is typed on K", the filed remark is restored with its reason: "(for a root with no condition: a root lies in all large sound charts, since the chart of a root is sound and so is a union of sound charts, ActivationOfProjectedProducts §1.2(i))".

Evidence: the filed §6(b) ends this clause with "(for a root with no condition)" (filed text, §6(b)). Part I's filed §2, statement (i), says that charts of roots are sound and that unions of sound charts are sound. For a root r and any sound c₀, the chart c₀ ∪ {r} is sound and every sound chart containing it contains r, so r lies in all large sound charts. A declaration need not: c₀ ∪ {a} is sound only for a legal a whose argument uses c₀. The supplier contract for ActivationOfProjectedProducts §1.2 now names its clause (i). The Layer 2 Dependencies paragraph already lists ActivationOfProjectedProducts §1.2 whole for 2.6.

## RT-ActivationOfProjectedProductsPartII~2a/N01 (format note) — applied

Conventions, Sectors: "their faces (the forms that cut them out, with −e_∗)" → "their faces (the forms that cut them out other than 0, with −e_∗)".

Evidence: PressureLawsAndTaggedPacketsPartIV §5.10, at the head that adds it: "The *faces* of K are the members of A other than 0, together with p ↦ −p_∗", and its route of (h): "For a sector the faces are the nonzero members of A and −p_∗". Witness: K = [−1, 1] cut out by {m₁ − m_∗, −m₁ − m_∗, 0}. If 0 counted as a face, the chamber {q : g(q) < 0 for every face g} would be empty and mass(K) would be 0 instead of 1/√2 ≈ 0.707107. Pattern: no other place recalls the faces of a sector. The route of 3.13(a) and the Check of 1.18 on redundant forms already treat faces as nonzero.

## RT-ActivationOfProjectedProductsPartII~2a/N02 (format note) — applied

Conventions, Sources and status: "No theorem here takes a deep term: all hold for any costs, any kit and any number field." → "No theorem here takes a hypothesis on the costs, the kit or the number field, such as the world rules or an estate: all hold for any costs, any kit and any number field."

The new wording agrees with the Summary ("none assumes an estate, the world rules or a restriction on primes") and with Scope and ownership, Boundaries ("No theorem here takes the world rules, the prism statement or an estate"). The phrase came from the filed preamble, which is not a numbered statement.

## RT-ActivationOfProjectedProductsPartII~2a/N03, RT-ActivationOfProjectedProductsPartII~2b/N01 (format note) — not actionable in this package: the collision is resolved when the second change merges, not by an edit here

Two changes add a section 1.5 to ConvexAnalysisAndDuality: the open pull request carrying SimultaneousFeasibilityOfPricesPartII (with its board package) adds "1.5 Alternatives for convex sets", and this package adds 1.5 (elimination) and 1.6 (cuts). ConvexAnalysisAndDuality Layer 1 on main ends at §1.4 and names neither 1.5 nor 1.6. So 1.5 is the next free id there, and the worker's check accepts no other for this package's unit. The overlap listing records the collision with its rule: the second to merge renumbers its addition and its citations. The worker applies that renumbering at the port, and it decides nothing else. Both reviews recorded the note without a request. The citations of `ConvexAnalysisAndDuality §1.5` (3.10 route and Dependencies, Scope and ownership, the From Tau Ceti and From ConvexAnalysisAndDuality contracts, the docstring of `polyhedralCone_sandwich`) will follow the id the unit finally takes.

## RT-ActivationOfProjectedProductsPartII~2b/N02 (format note) — applied

In the Check of 1.2, "(1.3(d), 1.18)" → "(1.3(d) and 1.18, which this Check alone uses)". In the Check of 1.5, "the fresh sector station of 1.18 on [−1, 1]" → "the fresh sector station of 1.18, which this Check alone uses, on [−1, 1]".

Pattern: I listed every section id cited inside a Check bullet and compared it with the bullet's own section. One more forward pointer turned up: the Check "A tilted face" of 1.3 cites the bound of 1.4(a). It now ends "…of 1.4(a), which this Check alone uses". The Check of 4.15 already carried the clause. Every other id a Check cites is an earlier section of this roadmap, or a section of another roadmap (PressureLawsAndTaggedPackets §2.3 in 1.18, ActivationOfProjectedProducts §3.8 in 2.9).

## RT-ActivationOfProjectedProductsPartII~2b/N03 (format note) — applied

A Check is added to 3.13 after "A two-piece partition". *A repeated index*: the family R₁ = R₂ = K indexed by {1, 2} has one member but is not apart, since the two members share a nonempty interior. Its cones cover cone(K), so the first clause of (c) would give x ≡ proj_K(x) + proj_K(x) ≡ 2x by 3.12(d). That would make every x typed on K transparent. Apartness is therefore asked of distinct indices.

Verification: x − 2x = −x, and transparent signals are closed under functions (2.8), so x ≡ 2x holds exactly when x is transparent. For m = 2 the sum is 0, and the clause would read x ≡ 0.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.13(c), apart by index | R₁ = [−1, 0], R₂ = [0, 1]; R₁ = R₂ = [−1, 1]; S with one index {J}; S = ∅ with K = [−1, 1] | interiors (−1, 0) and (0, 1) disjoint: apart; (−1, 1) ∩ (−1, 1) = (−1, 1) nonempty: not apart (the member reading would accept it); one index: vacuously apart; S = ∅: apart, but the cover fails since cone(K) has interior points at level 1, so no claim x ≡ 0 | the index reading excludes the repeated family and keeps every use in the routes | C01 |
| 3.13 Check, a repeated index | x typed on K = [−1, 1], m = 2 and m = 3 | proj_K(x) ≡ x (3.12(d), x typed on K); sum 2x; x − 2x = −x; m = 2: 2x = 0, x ≡ 0; m = 3: x ≡ 2x = −x | the would-be clause makes x transparent; the Check is true as worded | N03 |
| Conventions, faces other than 0 | K = [−1, 1] cut out by {m₁ − m_∗, −m₁ − m_∗} and by the same set with 0 added | faces m₁ − m_∗, −m₁ − m_∗, −e_∗ in both cases; with 0 as a face the chamber {g < 0 for every face} is empty, mass 0 instead of 0.707107 | agrees with PressureLawsAndTaggedPacketsPartIV §5.10 (b), (h) | N01 |
| 2.6(b), a root needs no condition | a root r and sound c₀; a declaration a with argument outside c₀ | c₀ ∪ {r} sound (union of the sound charts c₀ and {r}); every sound c ⊇ c₀ ∪ {r} contains r; c₀ ∪ {a} need not be sound | true for roots, and false for spots in general, so the condition stays in the clause | C03 |
| 1.1, 1.18, 2.6, 2.7 Needs | each use in the statements: "S a scene" (1.1, 1.18, 2.6(a)), "C costs over (S, F)" (1.18), "at the ports of a mode v" (1.1, 2.7(b)) | PressureLawsAndTaggedPackets §1.1 defines scenes; PressureLawsAndTaggedPacketsPartII §1.3 the cost class; PressureLawsAndTaggedPackets §1.9 the setup's costs at none and at the finite places | every definition a statement uses is now on its line; no new supplier roadmap | C02 |
| Conventions, no hypothesis on costs, kit or field | 2.7(b) (hypothesis on booths only); 1.18 (any costs, chart, sector); 4.15(c) (a definition) | none takes the world rules, WAPI or an estate | consistent with the Summary and Boundaries | N02 (2a) |
| Checks of 1.2, 1.3, 1.5, wording only | values recomputed | (1/√2)·log 2 = 0.707107·0.693147 = 0.490129; (1 − 0.707107)/2 = 0.146447 ≤ 2 | unchanged values | N02 (2b) |

## Supplier citations of the changed sections

The sections changed by this round that cite another roadmap on their `*Needs:*` lines are 1.1, 1.18, 2.6 and 2.7 (Needs lines) and 1.2 and 1.3 (Check wording). Every citation of these sections was opened at the head of the open pull request that adds the cited roadmap: PressureLawsAndTaggedPackets at 4300cfd, PressureLawsAndTaggedPacketsPartII at b8bf580, PressureLawsAndTaggedPacketsPartIV at 9924448, ArithmeticTensorProductFormula at ad5954d, ArithmeticTensorProductFormulaPartX at 79e6dc6.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes: scenes with their apartments | added (C02) |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes: ports as labels, reads, tests, exact reads | |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes: setups over a number field and a scene, costs at none and at the finite places, the setup's flow with the finite places | added (C02) |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes: sites, core, steps, mixes; configurations, record, holding, scale_t, Mix_t; costs with flavours cold and fin(v) | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: reels, prices as limits along the horizon, stations, labs and their laws, cold price 0 under 0, fin ≤ cold, push and homogeneity of stocks; charts in 5.10(f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes | yes: sites of a scene, core, site maps, steps and mixes, recalled from PressureLawsAndTaggedPacketsPartII §1.1 | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: the setup of a kit; products of ready reels are ready | Check wording only |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: the law copy at the nonarchimedean flavours, cold among them, for s ⊆ r finite with s nonempty | Check wording only |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: the desk of a ready reel; 5.10(e), the width limit | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes | yes: w(S) = √(2π)·∫ max over S of ⟨g, x⟩ dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c of a context; H_x and e_x of a desk | |
| 1.18 | PressureLawsAndTaggedPackets §1.1 | yes | yes: scenes | added (C02 pattern) |
| 1.18 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: costs C over (S, F) | added (C02 pattern) |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ready reels and stations, heights; 5.10(f) weight(normals K) = mass(K); 5.11 the fresh sector reel promoted to a ready reel, and its desk form | |
| 2.6 | PressureLawsAndTaggedPackets §1.1 | yes | yes: scenes, in the definition of a studio | added (C02 pattern) |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: costs over (S, K) | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: kits and the setup, ht_nonneg, ht_prod; mass; fresh sector stations | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes: exact tests; contexts and Q_c; the flow laws | |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes: the ports of a mode of the setup's flow, at none and at the finite places | added (C02 pattern) |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) Q(v, s + x, t shifted by x) = Q(v, s, t); the kit's cost of a context as the lab's price of the product of the reels of its desks; 2.3(a) the flow of the setup of every kit satisfies the flow laws | |

## Checks

**Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartII/Suggested.lean`, run from the content checkout, gave exit 0 with one message, `51:8: warning: declaration uses 'sorry'` (the headline `polyhedralCone_sandwich`), in 4.3 s. The file is unchanged this round.

**Binders.** I built a scratch copy with `#check @polyhedralCone_sandwich` before the closing `end` and elaborated it once. The type printed is identical to the worker's record: `[FiniteDimensional ℝ V]`, three `PointedCone.DualFG LinearMap.id` hypotheses, the two positivity hypotheses for ℓ, the level-1 inequality, and the three conclusions. It matches README 3.10(e). Nothing changed.

**Dependency check:**

    depcheck: 128 roadmaps, 616 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 0 finding(s) against ec20baae1c12 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Gate failures.** None were listed for this round.

## For the maintainer

- No Lean name changed, and no section id of this roadmap changed. Its consumers (ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartIV and the others under Downstream consumers) cite nothing that moved.
- 3.13(c) now defines apartness by indices. A consumer that cites the resolution over an apart family reads the hypothesis the library's `Apart` has.
- The Needs lines of 1.1, 1.18, 2.6 and 2.7 gain sections of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartII. Both roadmaps were already suppliers through other sections, so the merge-order constraints are unchanged.
- The §1.5 collision in ConvexAnalysisAndDuality with SimultaneousFeasibilityOfPricesPartII stands; whichever merges second renumbers its addition and its citations.
- Ownership against open pull requests was checked for the definitions this round cites: PressureLawsAndTaggedPackets §§1.1 and 1.9, PressureLawsAndTaggedPacketsPartII §1.3 and ActivationOfProjectedProducts §1.2(i), the last from Part I's filed text on the board, since Part I has no README yet. This round adds no new construction to own.

## Beyond the filed text

- The `*Needs:*` lines of 1.1 (PressureLawsAndTaggedPackets §§1.1 and 1.9), 1.18 (PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §1.3), 2.6 (PressureLawsAndTaggedPackets §1.1) and 2.7 (PressureLawsAndTaggedPackets §1.9), with their Dependencies paragraphs, cite more supplier sections than the filed Needs lines do. These are the definitions the statements use.
- The reason given after the restored remark of 2.6(b), citing ActivationOfProjectedProducts §1.2(i), and the clause (i) added to the contract for that section.
- The Check "A repeated index" of 3.13, and the clause "which this Check alone uses" in the Checks of 1.2, 1.3 and 1.5.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | state |
| --- | --- | --- |
| §1 | 1.1 | same; its Needs line gains PressureLawsAndTaggedPackets §§1.1 and 1.9 (RT-ActivationOfProjectedProductsPartII~2b/C02); statement untouched |
| §2 | 1.2 | same; Check wording only |
| §3 | 1.3 | same; Check wording only |
| §5 | 1.5 | same; Check wording only |
| §6 | 2.6, with the first sentence of §6(c) as 1.18 | same: the filed remark "(for a root with no condition)" of §6(b) is restored, with its reason (RT-ActivationOfProjectedProductsPartII~2b/C03); the Needs lines of 2.6 and 1.18 gain supplier sections (C02 pattern) |
| §7 | 2.7 | same; its Needs line gains PressureLawsAndTaggedPackets §1.9 (C02 pattern) |
| §13 | 3.13 | reworded: (c) "apart if distinct members have disjoint interiors" → "apart if R_i and R_j have disjoint interiors whenever i ≠ j" (RT-ActivationOfProjectedProductsPartII~2b/C01). This is the reading of the filed source line's `Apart`, and the filed content is kept; a Check is added |

The filed preamble's "No theorem of this part takes a deep term" is reworded in the Conventions (RT-ActivationOfProjectedProductsPartII~2a/N02). Its content is kept: no theorem takes a hypothesis on the costs, the kit or the field.
