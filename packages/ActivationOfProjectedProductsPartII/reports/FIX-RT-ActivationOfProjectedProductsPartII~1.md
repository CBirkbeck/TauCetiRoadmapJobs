# FIX-RT-ActivationOfProjectedProductsPartII~1

Repair of red-team round 1 (passes a and b) on `packages/ActivationOfProjectedProductsPartII`. There is one finding, RT-ActivationOfProjectedProductsPartII~1b/F01 (P2). The other items are small corrections and format notes. One of them (~1a/C01) is disputed and one (~1a/N01 = ~1b/N02) cannot be acted on here.

## RT-ActivationOfProjectedProductsPartII~1b/F01 (P2) — applied

Verified. 2.6(b) makes types monotone in K, and x∘π is typed on exactly the sectors x is. So an origin chosen signal by signal can give origin(x) = [0, 1] and origin(x∘π) = [−1, 1]. With J = [0, 1], the left side of 3.13(d) is then x∘π and the right side is L(x∘π), and no statement makes these equal on Ω_E.

Change:
- 3.12(b): origin is now chosen "as a function of the set {K : Typed(K, x)} alone", so all non-colorful signals share one origin and origin(x∘π) = origin(x) by 2.6(b).
- Conventions, Choices: "every choice" → "every such choice", with that rule.
- 3.13 route (d): "origin is invariant" → "origin(x∘π) = origin(x) (3.12(b))".

3.13(d) itself is unchanged and stays as filed. Pattern search: "origin" appears elsewhere only in the 3.12 Checks, which assume origin(x) = K. Every admissible choice function can take that value at the set of sectors of x, so they still hold. 3.12(e) also still holds, since it covers every type sector. ActivationOfProjectedProductsPartV (route of 2.7(b) there) uses "the origin sector" only as a sector on which the signal is typed, which is unaffected.

## RT-ActivationOfProjectedProductsPartII~1a/C01 (small correction) — disputed

The suggested lines `ConvexAnalysisAndDuality §1.5` (3.10) and `§1.6` (3.11) were tried on a scratch copy of the README. The section check, which blocks on these lines, then reports:

    UNRESOLVED: …/README.md:363: ConvexAnalysisAndDuality §1.5: not in the README
    UNRESOLVED: …/README.md:392: ConvexAnalysisAndDuality §1.6: not in the README
    sections: 2 finding(s) … (CYCLE, UNRESOLVED and HELD … block)

The two units are not applied to ConvexAnalysisAndDuality until the port. Main and the open heads have no §1.6. The only §1.5 at an open head is SimultaneousFeasibilityOfPricesPartII's different addition (alternatives for convex sets), so `§1.5` would also make a false edge to that pull request.

The README's current form, "ConvexAnalysisAndDuality Layer 1 (its section on …)", passes the check (0 findings). The exact ids already stand in the Layer 3 Dependencies paragraph, in the routes and in the supplier contracts, where the reviewer read them. The worker makes the citations follow the ids when it applies the units. No edit.

## RT-ActivationOfProjectedProductsPartII~1a/C02, RT-ActivationOfProjectedProductsPartII~1b/C01 (small correction) — applied

Verified at the Tau Ceti pin. `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq` (`TauCeti/Analysis/Convex/Polyhedron/Projection.lean`) takes `[TopologicalSpace V]` and rows `V →ᴬ[ℝ] ℝ`. `TauCeti.exists_nonneg_mul_le_iff` (`TauCeti/Analysis/Convex/FourierMotzkin.lean`, line 74) is the scalar step over any linearly ordered field and needs no topology.

Change:
- Unit `additions/fourier-motzkin-elimination.md`: the route applies `TauCeti.exists_nonneg_mul_le_iff` pointwise to the rows `aᵢ * t ≤ dᵢ`, and names the continuous presentation as the same step for continuous rows. Its `*Needs:*` line now cites `TauCeti.exists_nonneg_mul_le_iff`.
- Pattern: README "From Tau Ceti" said the unit's route "applies them" (the continuous lemmas). It now names the scalar step it applies.

The README's 3.10 Known line and its Scope paragraph describe the continuous lemmas correctly, so they are unchanged.

## RT-ActivationOfProjectedProductsPartII~1a/C03 (small correction) — applied

Verified. In PressureLawsAndTaggedPacketsPartIV at the open head, §2.2 never uses the word "rig" (0 occurrences in the README). It defines the setup of a kit, where a context's cost is the lab's price of the product of the reels of its desks, and its API says products of ready reels are ready.

Change:
- Conventions: §2.2 is credited with "kits, the setup of a kit and heights". The rig is now defined as this roadmap's name for that product at starts 0, ready and hence a station by that API clause (DT/Kit.lean, Kit.rig_ready, as filed).
- Pattern: the same false credit, "rigs" attributed to §2.2, was repaired in Scope and ownership and in "From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV".

## RT-ActivationOfProjectedProductsPartII~1a/N01, RT-ActivationOfProjectedProductsPartII~1b/N02 (format note) — not actionable in this package: a renumbering at merge time

Both notes are true. SimultaneousFeasibilityOfPricesPartII adds a different §1.5 to ConvexAnalysisAndDuality, both in its open pull request and in its board package. The rule is that whichever addition merges second renumbers itself and its citations. Whether that is this package depends on the merge order, not on any edit here. No edit.

## RT-ActivationOfProjectedProductsPartII~1a/N02 (format note) — applied

Unit `additions/cuts-of-convex-bodies-by-hyperplanes.md`: `IsConvexPolyhedron` → `TauCeti.IsConvexPolyhedron` in the second bullet and on the `*Needs:*` line. Checked at the pin: `def IsConvexPolyhedron` is at `TauCeti/Analysis/Convex/Polyhedron/Basic.lean` line 63, inside `namespace TauCeti`.

## RT-ActivationOfProjectedProductsPartII~1b/N01 (format note) — applied

The Check of 4.15 now says that only this Check uses 4.16(a), (c), and that those clauses take from 4.15 only the definitions of its clause (a). This restores the filed §15 sentence ("the Check also uses §16(a), (c), which take from this section only the definitions of (a)"). The `*Needs:*` line of 4.15 still does not name 4.16, so there is no cycle.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.12(b) origin rule | x typed on [0, 1], hence on every sector containing it; x∘π | S(x) = {K : Typed(K, x)} = S(x∘π) by 2.6(b), so Φ(S(x)) = Φ(S(x∘π)); a non-colorful x has S(x) = ∅ and origin Φ(∅), one sector for all such x | origin(x∘π) = origin(x); such a Φ exists by choice on sets of sectors | stated |
| 3.13(d) under the rule | d = 1, J = [0, 1] (faces −m₁, m₁ − m_∗, −e_∗); Φ(S(x)) = [0, 1]; Φ(S(x)) = [−1, 1] | first case: every face of J is all on [0, 1], both sides x∘π. Second case: −m₁ splits [−1, 1] into [0, 1] and [−1, 0], the others are all, so the sides are L(x)∘π and L(x∘π), equal because split pads commute with π (ActivationOfProjectedProducts §5.12(a)) | equality holds in both cases; the instance of F01 can no longer occur | route (d) |
| 3.12 Checks with origin(x) = K | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1] | K ∈ S(x) in both cases, so some admissible Φ has Φ(S(x)) = K. Values unchanged: trim 0 (face m_∗/2 − m₁ gives 1/2 − s ≥ 1 on K); L(x) | still true | none |
| 3.12(e) | K, K′ ∈ S(x), any list t | the paths along t from x to trim(t, K, x) and to trim(t, K′, x), with 3.12(a), give agreement | independent of the restriction | none |
| Conventions, rig ready | context with two desks x₁, x₂ (stations, so ready) | product reel on Ω₁ × Ω₂ (finite, nonempty), ready by PressureLawsAndTaggedPacketsPartIV §2.2 API (products of ready reels); port Ω₁ × Ω₂ → Ω_c; price at starts 0 = kit's cost of c (§2.2, setup of a kit, s_i = 0) | a station, matching the filed Notation | reworded |
| Unit 1.5 route, scalar step | A = B = ℝ, b = 1, F₁ = y − x, F₂ = −y | along b: a = (1, −1), d = (x − y, y). The lemma keeps F₁ (a₁ ≥ 0) and adds the resultant F₁ + F₂ = −x (pair a₂ < 0 < a₁: a₂d₁ ≤ a₁d₂ ⇔ −x ≤ 0). Along −b: rows F₁ (value −1 at (0, −1)) and −x (value 0); keep −x, drop F₁ (no partner) | projection {x ≥ 0}, as the unit's Check says | route |
| Unit 1.5 route, degenerate | n = 0; all aᵢ = 0 | no rows: the lemma's conditions are empty and t = 0 works, both sides A; aᵢ = 0: the rows are kept unchanged | true | none |
| 4.15 Check | problem without edges | left ≤ 0 (factor ≥ 0, c ≤ 0); right ≥ 0 since H(f, g) ≤ xCap + yCap (4.16(a), (c)) | unchanged mathematics | sentence added |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (rig) | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head of that roadmap) | yes: the setup of a kit (a context's cost is the lab's price of the product of the reels of its desks, the i-th placed at s_i) and the API clause "Products of ready reels are ready" | the word "rig" is this roadmap's |
| 3.12(b) | 2.6(b) (own) | yes | yes: Typed(K, f∘π) iff Typed(K, f) | |
| 3.13 route (d) | ActivationOfProjectedProducts §5.12(a); 3.12(b) | Part I unreadable (settled earlier as not actionable here); 3.12(b) yes | 3.12(b) yes | Part I citation unchanged |
| unit 1.5 | Tau Ceti `TauCeti.exists_nonneg_mul_le_iff` | yes, `TauCeti/Analysis/Convex/FourierMotzkin.lean` line 74 | yes: ∃ t ≥ 0, ∀ i, a i * t ≤ b i ⇔ (∀ i, 0 ≤ a i → 0 ≤ b i) ∧ (∀ i j, a i < 0 → 0 < a j → a i * b j ≤ a j * b i), with `[Finite ι]` | |
| unit 1.6 | Tau Ceti `TauCeti.IsConvexPolyhedron` | yes, `TauCeti/Analysis/Convex/Polyhedron/Basic.lean` line 63 | yes | name qualified only |

## Checks

- `lake env lean packages/ActivationOfProjectedProductsPartII/Suggested.lean` (from the content checkout): elaborates. The only output is `51:8: warning: declaration uses sorry` (`polyhedralCone_sandwich`). `Suggested.lean` was not changed.
- `#check @TauCetiRoadmap.ActivationOfProjectedProductsPartII.polyhedralCone_sandwich` in a scratch copy, compared with README 3.10(e). The type has `[FiniteDimensional ℝ V]`, three `PointedCone.DualFG LinearMap.id` hypotheses, positivity of ℓ on the nonzero points of X and of Y, the level-1 hypothesis, and the conclusion f ≤ a on X, f ≤ b on Y, c ≤ f on Z. It agrees with the README; nothing changed.
- Dependency check:

      depcheck: 131 roadmaps, 627 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
      sections: 0 finding(s) against fd9dd0abba54 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` lists the same three leads as before the repair, each explained: ActivationOfProjectedProducts §1.1 (Part I has no README anywhere), ConvexAnalysisAndDuality §1.6 (this package's unit), ActivationOfProjectedProductsPartIV §1.1 (board package only). No Lean name is reported missing.

## Notes for the maintainer

- No Lean name, section id, unit id or `additions.json` record changed. `design/plan.json`, `metadata.toml` and `sources.toml` are untouched.
- 3.12(b) now restricts how origin is chosen. Consumers that cite 3.12(b) (ActivationOfProjectedProductsPartV) are unaffected: every statement holds for every admissible choice, and Part V uses origin only as a sector on which the signal is typed.
- The two units still read as written for ConvexAnalysisAndDuality Layer 1, ids 1.5 and 1.6. Whether this package or SimultaneousFeasibilityOfPricesPartII renumbers its §1.5 depends on which merges second (~1a/N01, ~1b/N02).
- Ownership against open pull requests was checked through the listed sibling heads (PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV) for the changed text only. No new object was introduced.

## Beyond the filed text

- 3.12(b): the requirement that origin depend only on the set of sectors on which the signal is typed (a correction, see below).
- Conventions: the citation of the PressureLawsAndTaggedPacketsPartIV §2.2 API clause (products of ready reels) for the readiness of the rig. The filed text gives only the library locator.
- Unit 1.5: the scalar Tau Ceti step `TauCeti.exists_nonneg_mul_le_iff` in its route and on its needs line, and the same in the README's "From Tau Ceti" contract.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Treatment |
| --- | --- | --- |
| Notation (the rig of a context) | Conventions, Stations and prices | reworded: the rig is defined as the filed Notation defines it (product of the reels of the desks, port to Ω_c, price = the kit's cost at starts 0, ready hence a station), now credited as this roadmap's name rather than to PressureLawsAndTaggedPacketsPartIV §2.2 |
| §12(b) | 3.12(b); Conventions, Choices | corrected: RT-ActivationOfProjectedProductsPartII~1b/F01. Filed: "origin(x) is a fixed choice of a sector on which x is typed when one exists (an arbitrary sector otherwise)". Now: the same, made as a function of {K : Typed(K, x)} alone, so origin(x∘π) = origin(x) |
| §13(d) | 3.13(d) | same (statement as filed); route sentence made explicit |
| §15 (Check) | 4.15, Checks | reworded: the filed clause that the Check alone uses §16(a), (c) is restored |
| §10 Needs (addition to CAD, elimination) | ConvexAnalysisAndDuality §1.5 (unit) | same statement; route now names the scalar Tau Ceti step |
| §10 Needs (second addition to CAD, cuts) | ConvexAnalysisAndDuality §1.6 (unit) | same; a library name qualified |
