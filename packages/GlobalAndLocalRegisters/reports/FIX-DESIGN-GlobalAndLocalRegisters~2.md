# FIX-DESIGN-GlobalAndLocalRegisters~2: repair report

Files changed: `packages/GlobalAndLocalRegisters/design/README.md` and `packages/GlobalAndLocalRegisters/design/plan.json`. `sources.toml` is unchanged (no new source is cited). One review: REV-DESIGN-GlobalAndLocalRegisters. It lists three findings (its tables call F02 and F03 "R02" and "R03"; they are the same items), three small corrections and one format note. All are verified and applied.

## F01 (P2) — applied

SimultaneousFeasibilityOfPrices is now the open pull request #8975, which adds the roadmap folder, so its ids can be resolved. Every bare `SimultaneousFeasibilityOfPrices 1.k` on the `*Needs:*` lines of 1.2, 1.3, 1.4, 2.5, 2.6, 3.7, 3.9 and 5.13 and in the Dependencies paragraphs of Layers 1, 2, 3 and 5 now has its sign. For example, `SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.3` becomes `SimultaneousFeasibilityOfPrices §§1.1 and 1.3`. That is 12 lines.

Evidence: at the head of #8975 (`roadmaps show SimultaneousFeasibilityOfPrices`) I read §§1.1–1.7, and each states what the design uses:
- §1.1(a): masses ≥ 0 and vol = Σ mass.
- §1.3(b)–(d): Invariant, LocalCore and Local.
- §1.5(a): J ≤ l, l^32 ≤ L, G^64 ≤ M and 1 ≤ B ≤ l.
- §1.6(a)–(c): rolls, coupons and palettes.
- §1.7(b), (f), (h): Blanket, Cap and the contract.

The prose citations §1.1(e), §1.7(h) and §4.14 also exist there.

The other bare suppliers are HyperfiniteLengthCategories and its Parts II, III and V, and RestrictionSpacesOfStations. They are still board designs with no roadmap pull request (`roadmaps resolve` finds none), so they stay bare, as the review says.

In `plan.json`, the supplier entry of SimultaneousFeasibilityOfPrices said "board design" and now says "open pull request". Its prerequisites were already signed.

## F02 (P2) — applied

The review is right. When num = den, Sub V = {⊥} (HyperfiniteLengthCategoriesPartIII §3.9(b)). Then "⊤ if c, else ⊥" is the legal constant ⊥.

The Check now assumes ⊤ ≠ ⊥ and says why the family p ↦ (⊤ if p is standard, else ⊥) is not legal:
- Its dimension is legal (zone dim, HyperfiniteLengthCategoriesPartIII §2.6(e), with subtraction in R_G).
- That dimension is dim V > 0 at the standard p and 0 at the others (HyperfiniteLengthCategoriesPartIII §3.9(c)).
- On the testable [horizonN], a moderate internal g with res∘g equal to that dimension exists (HyperfiniteLengthCategoriesPartII §2.7(b)). Then g > val(dim V)/2 holds exactly at the standard numbers, which contradicts overspill (HyperfiniteLengthCategories §4.13(c)).

So the selector is not a program. The Check also adds the case ⊤ = ⊥ as a negative control.

I did not use the review's argument. It takes "c(p) = ⊤" to be a legal predicate, but no supplier makes equality on Sub V legal, and HyperfiniteLengthCategoriesPartII §2.7 (Check "Equality is not legal") shows that equality on R_G is not.

HyperfiniteLengthCategories §4.13 is now listed in the supplier contracts as used in a Check of 4.11 only. The plan's test for this Check is updated to match.

## F03 (P2) — applied

The review is right. Masses are ≥ 0 and vol = Σ mass (SimultaneousFeasibilityOfPrices §1.1(a)). If m is not moderate at G, then m > v(G), so N = 1 and the shape has volume m, which is not a register. If every colour of positive mass is of that kind, every register of z has volume 0, and up never fails.

The Check now asks for "a colour of positive mass m that is moderate at G". It shows v(G) ≤ N·m < v(G) + m, which is moderate at G (HyperfiniteLengthCategoriesPartII §1.2(d)), and N·m is not moderate at G′ because v(G) is not (§1.2(c), with convexity). It adds the case of masses that are not moderate as a negative control. The plan's test is updated to match.

## Small corrections and the format note

All applied, none disputed:
- **C01.** The 3.8 Locators now read p. 280, not p. 281. The review is right: OAI26TSF line 13966 is on page 280, and page 281 begins at line 13995. The same slip appeared twice more, and both are fixed:
  - 5.13 Locators: "Subobjects of registers and their quotients" was cited as pp. 280–281 and now reads p. 280 (lines 13965–13970).
  - "Relation to the manuscript": the supermodularity, Base-to-Full and scalar paragraphs were cited as pp. 280–281 and now read p. 280 (lines 13980–13994).

  Two other p. 281 citations are correct and stay: "five levels" (line 14008) and Definition 10.15 (line 14020).
- **C02.** Clause (v) of the planned DeligneWeightsAndPurity section now states the filed metric inequality #Y ≤ (#D)^ℵ₀, and #Y ≤ 𝔠 when #D ≤ 𝔠, beside the first-countable Hausdorff form. The change is in the README and in the plan's `gaps` detail.
- **C03.** The filed pointers into the later Parts are restored in the family's numbering, in prose and never on a `*Needs:*` line:
  - 5.15 and Scope: Part V §16(d) (the delivery); Part II §§14 and 16 (the model of a motor and its rolls); Part IV §10(b)–(c) (the market and the motor of a frame).
  - Conventions, "Words with other meanings": the eye of a layout is Part II §4(b), and the filed remark that a ticket of a wire (Part II §10(b)) is a card is restored.

  The Summary keeps no locators, as the README shape asks.
- **N01.** Both phrases are paraphrased: in 3.8, and in 4.12 ("the length of a legal family is represented by an internal family"). The same wording also appeared in "Relation to the manuscript" and is paraphrased there too.

## Adversarial pass on the changed statements

| Statement | Instances | Values | Result | Change |
| --- | --- | --- | --- | --- |
| 4.11 Check (selector, illegal c) | V with num = den; V = (K³, P, ℓ) of HyperfiniteLengthCategoriesPartIII §3.9 Checks (dim 1); c ≡ true | num = den: Sub V = {⊥}, the selector = const ⊥, a program. dim 1: the selector's dimension is 1 at standard p and 0 elsewhere; g > val(1)/2 exactly at standard i in [horizonN], an internal set, against overspill. c ≡ true: the selector = const ⊤, legal | holds with ⊤ ≠ ⊥ | hypothesis added; ⊤ = ⊥ case added |
| 5.15 Check "Zooms go up" | G′ < G with m = 1; m = 1/v(G); m = Γ; all positive masses non-moderate; G = ⊥ | m = 1: N = ⌈v(G)⌉, vol ∈ [v(G), v(G)+1), moderate at G and not at G′. m = 1/v(G): N = ⌈v(G)²⌉, vol ∈ [v(G), v(G)+1/v(G)). m = Γ: N = 1, vol = Γ, not a register. All non-moderate: every register has vol 0. G = ⊥: no G′ < ⊥, vacuous | holds with m moderate at G | hypothesis added; negative case added |
| (v) metric clause | ℝ ⊇ ℚ; Y = D = ∅; a point; discrete Y with #Y = 2^𝔠 | 𝔠 ≤ ℵ₀^ℵ₀ = 𝔠; 0 ≤ 0^ℵ₀ = 0; 1 ≤ 1; D = Y, so 2^𝔠 ≤ (2^𝔠)^ℵ₀ = 2^𝔠; #D ≤ 𝔠 gives 𝔠^ℵ₀ = 𝔠 | holds | wording only |
| Re-signed citations | §§1.1–1.7 at #8975 | each exists with the content listed under F01 | resolved | none |

There is no `Suggested.lean` at the design stage, so nothing was elaborated and there were no `#check` comparisons to make.

## Checks

Dependency check:

```
candidate: GlobalAndLocalRegisters is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
note: supplier SimultaneousFeasibilityOfPrices of GlobalAndLocalRegisters is not in the merge order; it must be inserted before GlobalAndLocalRegisters
depcheck: 138 roadmaps, 681 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against f35d762b5549 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

SimultaneousFeasibilityOfPrices is now among the roadmaps the check reads, which is what F01 asked for.

## For the maintainer

- The intake must insert SimultaneousFeasibilityOfPrices (open pull request #8975) before this roadmap in the merge order. The dependency check notes this, and no edit of this package can do it.
- The other unsigned suppliers (HyperfiniteLengthCategories and its Parts II, III and V, and RestrictionSpacesOfStations) should take the sign once each has a roadmap pull request.
- No name or id that another roadmap cites has changed. The planned addition `dwp-cardinality-embeddings-fixed-fields` has the same supplier, layer and clauses; only the wording of (v) changed.
- Ownership: no new construction was added, so there was nothing new to check against open pull requests. The suppliers were read on the board's main (HyperfiniteLengthCategories and its Parts II and III) and at #8975.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Notation and conventions ("words with another meaning") | Conventions, "Words with other meanings" | reworded; the filed eye(A) of a layout (Part II §4(b)) and the card remark (Part II §10(b)) are restored with their numbers (C03) |
| Scope (Part II §§14, 16; Part IV §10(b)–(c); Part V §16(d)) | Scope and ownership; 5.15 | reworded; the filed section pointers are restored in the family's numbering (C03) |
| §1, the addition to DeligneWeightsAndPurity §0.5, clause (v) | Exact supplier contracts, the planned section; `plan.json` gaps | reworded; the filed metric statement #Y ≤ (#D)^ℵ₀, with #Y ≤ 𝔠 when #D ≤ 𝔠, now stands beside the first-countable Hausdorff form (C02) |
| §§2–7, 9, 13 (`*Needs:*` lines) | 1.2–2.6, 3.7, 3.9, 5.13 and the Dependencies | same; only the sign of the SimultaneousFeasibilityOfPrices citations changed (F01) |
| §8 | 3.8 Locators | same; the page is corrected to p. 280 (C01) and a phrase paraphrased (N01) |
| §11 | 4.11 | same; only a design-added Check changed (F02); the filed statement is untouched |
| §12 | 4.12 Locators | same; a phrase paraphrased (N01) |
| §13 | 5.13 Locators | same; the page is corrected to p. 280 (C01 pattern) |
| §15 | 5.15 | same; only a design-added Check changed (F03), plus the C03 pointer |
| §16 | "Relation to the manuscript" | same; the page is corrected to p. 280 and a phrase paraphrased (C01, N01 pattern) |

## Beyond the filed text

- The ⊤ = ⊥ negative control in the 4.11 Check, and the non-moderate-mass negative control in the 5.15 Check.
- HyperfiniteLengthCategories §4.13 in the supplier contracts, used in a Check only.
