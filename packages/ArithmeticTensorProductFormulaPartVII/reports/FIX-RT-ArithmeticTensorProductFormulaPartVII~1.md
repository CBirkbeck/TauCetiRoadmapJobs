# FIX-RT-ArithmeticTensorProductFormulaPartVII~1

Repair of red-team round 1 at 906c8ef, passes a and b. Each pass has one finding (F01, P2), and their texts also call it R01. The two findings concern different lines, so each is settled on its own below. Pass a also has three small corrections (C01–C03) and three format notes (N01–N03). Pass b has three small corrections (C01–C03) and two format notes (N01, N02).

## RT-ArithmeticTensorProductFormulaPartVII~1a/F01 (P2) — applied

Old (11.3): "ArithmeticTensorProductFormulaPartIX §2.2(c) states that every ℝ^n carries a flat over ℚ."

New: the same sentence, followed by "(proved in the collection's Lean development, the class API of Spec.lean with its term api in Proof.lean; T2 there)". This is the filed status, with the library locator.

Evidence:
- **Filed text.** Section 11, "What each form gives", reads "(proved in the collection's Lean development; T2 there)".
- **Part IX design.** The ArithmeticTensorProductFormulaPartIX design (board design pull request, merged, head 9ba832f) bears the status out in its §2.2. Locators: Fl/Spec.lean (API), Fl/Proof.lean (api), "proved in the collection's Lean development". Status: "(c) T2 given …".
- **OAI26lib at 25d68c0.**
  - Flats/Spec.lean declares `class API : Prop` with the field `exists_price (k : ℕ) : ∃ p : Price ℚ (EuclideanSpace ℝ (Fin k)), p.d = dist` (OAI26lib Spec.lean lines 15–16).
  - Flats/Proof.lean declares `public theorem api : API` (OAI26lib Proof.lean line 25).
- **The pattern.** Part IX §2.2(c) is stated in this one place. The later "given ArithmeticTensorProductFormulaPartIX §2.2(c)" in the same remark refers back to it.
- **Also changed.** The two files were added to the OAI26lib entry of `## References` and to the `locator` in `sources.toml`.

## RT-ArithmeticTensorProductFormulaPartVII~1b/F01 (P2) — applied

The re-raise names F01 of the review answered in FIX-PKG-ArithmeticTensorProductFormulaPartVII~2. That reason said the § sign on Part V ids is refused while Part V is no roadmap pull request. That reason concerned signing the id. It does not bear on this repair, which deletes the citation. The reviewer is right that 11.2 does not need Part V.

Old → new:
- *Needs* of 11.2 and the Layer 11 Dependencies: "ArithmeticTensorProductFormulaPartV 6.1" is deleted.
- Statement of 11.2: "a mesh (ArithmeticTensorProductFormulaPartV §6.1) … The 𝒞-mesh of …PartVI §6.1 … is the same notion" becomes "a mesh …, that is a 𝒞-mesh of ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞 = 𝒞_ℚ …". Part V's mesh is named in prose as the same notion.

Evidence:
- **Part VI covers the use.** ArithmeticTensorProductFormulaPartVI (open head 29c6cc1) §6.1(a) defines 𝒞-meshes on a nonempty finite set for every pseudometric family. Its §7.1 states (M_𝒞) and (M) with that notion. Its Scope says "𝒞-meshes are defined here, in 6.1".
- **What 11.2 uses.** 11.2 uses meshes only through (M), and its route uses ArithmeticTensorProductFormulaPartVI §7.4.
- **Part V may not be a supplier here.** ArithmeticTensorProductFormulaPartV is not on main, has no roadmap pull request (`roadmaps resolve`, index 2026-12-23T01:47Z), and is not in ORDER.txt.
- **Part V's notion is the same up to numbering.** Its board design (head 749584b) §6.1 has involutions of {1, …, N}, the same connectivity and the same centre property at 3.

The pattern, repaired in every place:
- **Summary.** "…mixers, and ArithmeticTensorProductFormulaPartV the meshes" becomes "…mixers and the meshes of the hypothesis (M)" (from Part VI).
- **11.3, strategy-class bullet.** "meshes, ArithmeticTensorProductFormulaPartV §6.1" becomes "ArithmeticTensorProductFormulaPartVI §6.1".
- **Exact supplier contracts.** The subsection `From TauCetiRoadmap.ArithmeticTensorProductFormulaPartV` is deleted, because nothing is consumed from it. Its note on §§1.3(vi), 2.3(e) and 6.4(e) moves to the Part V line of `## Scope and ownership`, which now names what Part V owns, where this roadmap names it (11.2 and 11.3), and that 11.2 takes meshes and (M) from Part VI §§6.1 and 7.1.
- **Part VI §6.1 contract line.** It no longer points at Part V.

## Small corrections and format notes

Applied:
- **1a/C01, 1b/C02** (the same point). The route of 7.4 now bounds the bank too. A bank is the sum of the scores of the packs over the 2^(h + lo) new lanes (ArithmeticTensorProductFormulaPartVI §2.7). The by-hand chain is:
  - a score is at most 3·p^5·p^4004 < p^4010;
  - 2^(h + lo) ≤ 2^(hi + lo) = H/p^2000;
  - so a bank is at most H·p^2010 ≤ H², since 2010·M·S ≤ 10·S².
- **1a/C03, 1b/C01.**
  - The Conventions ("Family") now say that Parts V and IX are never needs here, are named in prose only, and that each citation of one of their sections names the statement beside the number.
  - 11.3 now names ArithmeticTensorProductFormulaPartIX §2.1(a) as "the induction step on the dimension (that part's §2.2, its Remark (i))". The filed "(Part IX §2, Remarks (i))" is restored there.
  - The other prose citations already named their content.
  - The numbers were checked against the designs: Part IX §§2.1(a), 2.2(c) at 9ba832f, and Part V §§1.3(vi), 2.3(e), 6.1, 6.4(e) at 749584b.
- **1a/N01.** `sources.toml` now reads "named in the Locators lines".
- **1a/N02.** The scope's Part VI list now reads §§1.1–1.5, 2.3, 2.5–2.7, 3.1–3.8, 6.1, 7.1 and 7.4, the same as the contracts.
- **1a/N03.** In 4.1 a ticket's bounds w and b equal a *capacity*, a natural number (in the press, the constant cap), and a seller is honest "at a capacity". 4.3(i) reads "every capacity, in particular cap", and its route is worded the same way. This matches OAI26lib, where `cap` is a parameter of `Key`, `Panel`, `Seller` and `Honest` (Pr/Offer.lean line 168) and the seller exists for every `cap` (Pr/Offer.lean line 174). 7.2 ("honest … at capacity cap") and 6.1 read at the constant, as before.
- **1b/C03 — applied differently.** With `DecisionTreeComplexity §1.5` on the *Needs* lines of 2.1 and 2.2, the section check prints `UNRESOLVED: … DecisionTreeComplexity §1.5: mentioned in the README, never defined` (scratch copy, 2 findings), because the unit is not on main until the worker applies it. The lines now read "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set)". That names the section used, and the check passes with 0 findings. The Layer 2 Dependencies and the contracts keep §1.5.
- **1b/N02.** The six "§… there" citations in the module docstring of `Suggested.lean` now carry the full name ArithmeticTensorProductFormulaPartIV.

## RT-ArithmeticTensorProductFormulaPartVII~1a/C02 — applied differently

The finding asks to list ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e) and 6.4(e) on the *Needs* line of 11.3, or in its Dependencies sentence.

I did neither:
- Both places are read mechanically as needs.
- Part V is not a supplier this roadmap may consume: it is not on main, it has no roadmap pull request, and it is not in the merge order.
- With the § sign, the section check refuses the id (UNRESOLVED: no roadmap has that name). The bare form is the defect settled under 1b/F01.

The remark states no result. Its *Needs* (§§11.1 and 11.2) covers everything it asserts of this roadmap, and it describes the Part V statements in prose. The new sentence in the Conventions says that Parts V and IX are named in prose only, never as needs. That gives the reader the information the correction asked for.

## RT-ArithmeticTensorProductFormulaPartVII~1b/N01 — disputed

The finding is that `Suggested.lean` imports `Mathlib.Analysis.InnerProductSpace.PiL2` and declares nothing. The import stays:
- The worker's gate refuses a `Suggested.lean` with no import line (its no-imports scan).
- The docstring says what the import provides: `EuclideanSpace ℝ (Fin n)`, the space of the flats.
- The brief says that an extra import that looks needed is not a finding.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 11.2: the mesh of (M) is PartVI §6.1's 𝒞_ℚ-mesh | the translation mesh of 𝔽₂^e (PartVI §6.1, first Check), e = 1 and e = 2 | e = 1: M = 2 points, d = 1, max(2, 1)^r = 2^r > 2 for r ≥ 2; e = 2: M = 4, d = 3, 3^r > 4 for r ≥ 2 | fails (M) for r ≥ 2, as PartVI §7.1 says; the statement asks for all r ≥ 1 | none |
| 11.2: "the same notion" as Part V §6.1 | N = 1, d = 0; 25-point path with two involutions | Part V: N = 1 is a mesh for every class (a member on one point vanishes), and PartVI agrees (M = 1, mean 0 ≤ 3); the path: mean distance ≥ 156/25 = 6.24 > 3 under both definitions | agree; N = 0 is excluded by PartVI (nonempty), and (M) asks max(2, d)^r ≥ 2 points anyway | wording "numbered from 1 on" |
| 11.2 without Part V on *Needs* | the inputs of statement and route | (M) from PartVI §7.1 with §6.1; strategies PartVI §7.4; Large_k PartIV §1.2(i); Deploy PartIV §9.4; 9.5, 10.4 | all on the *Needs* line; none from Part V | lines changed |
| 11.3: status of PartIX §2.2(c) | OAI26lib Spec.lean, Proof.lean | `API.exists_price (k : ℕ) : ∃ p : Price ℚ (EuclideanSpace ℝ (Fin k)), p.d = dist`; `theorem api : API` | the status holds at k = 0, 1, 2, … (every k : ℕ) | status added |
| 11.3: §2.1(a) is the induction step | PartIX design §2.1 | (a): given (F), (S), (D), (B), (F_k) ⇒ (F_(k+1)) for k ≥ 2; its route is by contradiction with (F) at k | 11.1 is the (F) used | content named |
| 7.4 route: bank < rad | #D ≤ M, k + 1 ≤ 2^k ≤ M ≤ p, loadCap ≤ p^2002, h ≤ hi | score ≤ 3M·M·M·(M·p^2002)² = 3M^5·p^4004 ≤ 3p^4009 < p^4010; 2^(h+lo) ≤ 2^(dH − 2000·dp) = H/p^2000; bank ≤ H·p^2010; p^2010 ≤ H iff 201·M ≤ S, true as S = 2^dS ≥ dS ≥ g³·M | bank ≤ H² < H⁸ | route completed |
| 7.4 route: degenerate k = 0 | one slot per pack | score at k = 0: (2#D + 1)·1·1·loadCap²; bank ≤ 2^(h+lo)·that, with h = n | same bound holds | none |
| 4.1, 4.3: free capacity | capacity 0; capacity cap = p^2040 | capacity 0: only tiles with N·mass = tax·mass = 0 must get a good panel (the empty tile, the Check of 4.1, with w = b = 0); capacity cap: the instance 7.2 uses | 4.3(i) for every capacity, as in Pr/Offer.lean line 174 | wording |
| Conventions: Parts V, IX never needs | every *Needs* line and Dependencies paragraph | grep: 0 occurrences of PartV or PartIX on them; prose citations at 11.2, 11.3, consumers, scope | true | sentence added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set) | Layer 1 on main ends at §1.4; §1.5 is this package's unit | yes, in the unit | (a) grafting |
| 2.1 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, #8033 at 20ddbb3 | yes | inboxes, processors |
| 2.2 | DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set) | as above | yes, in the unit | (b) count, (c) run |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, #8033 | yes | states {0,1}^(p^4096) |
| 4.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, #8033 | yes | Bal |
| 4.1 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, #8033 | yes | keys with bounds w, b |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, #8020 at 29c6cc1 | yes | shapes |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, #8020 | yes | layouts |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, #8020 | yes | fees, fairness |
| 4.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, #8033 | yes | (ii), (iv), (v) |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, #8033 | yes | tickets |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, #8033 | yes | Offers, sound forms at any bounds |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, #8020 | yes | 𝒞-quotes |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, #8020 | yes | fairness |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, #8020 | yes | frames |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, #8020 | yes | loads, W, potential |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, #8020 | yes | mixedness |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, #8020 | yes | repacking (iv) |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, #8020 | yes | dispersion |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, #8020 | yes | score; bank(μ, b) = Σ_y score over y ∈ 𝔽₂^h × 𝔽₂^l; (v) |
| 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, #8020 | yes | stencils |
| 11.2 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes, #8033 | yes | conjunction, monotonicity |
| 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, #8033 | yes | Deploy at every scale |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes, #8020 | yes | 𝒞-meshes on a nonempty finite set, centre property at 3 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes, #8020 | yes | (M_𝒞), (M) at 𝒞_ℚ, max(2, d)^r points |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes, #8020 | yes | (iv′) strategies under (M) |

11.3's *Needs* line (§§11.1 and 11.2) is unchanged. Its prose names ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c), read at the board design 9ba832f, and ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e) and 6.4(e), read at 749584b. Neither is a need.

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, run from the content checkout, gives exit 0 and no output. The file declares nothing, so there is no `#check @name` to compare. Only the docstring changed. No line of `Suggested.lean` or `additions/*` exceeds 100 characters.
- **Dependency check:**

      depcheck: 86 roadmaps, 345 edges, 0 problem(s)

  No UPWARD or CYCLE line. The deleted bare Part V id was not read as an edge, so the count is unchanged.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
      sections: 0 finding(s) against 5cb86d7f30e5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Signs.** `depgraph.sign_problems` against the README at 906c8ef gives `signs: 0 problem(s)`.
- **Citations (`roadmaps resolve`, index of 2026-12-23T01:47Z).** Two leads remain. Both are prose names of board-only parts, checked at their designs:
  - ArithmeticTensorProductFormulaPartIX §2.2 (line 876);
  - ArithmeticTensorProductFormulaPartV §6.4 (line 878).

  No Lean name is found nowhere.
- **Supplier addition.** `additions.json` and `additions/` are unchanged.

## For the maintainer

- **Part V.** This package now cites ArithmeticTensorProductFormulaPartV in prose only (11.2, the remark 11.3, Scope). No *Needs* line or Dependencies paragraph names it, so no merge-order question about Part V remains for this roadmap. ArithmeticTensorProductFormulaPartIX is likewise named in prose only.
- **Answer to review a's question.** OAI26lib Pr/File.lean defines `fill c f i k = (∑ y, f (i, y) k) % rad c` (line 30), and `summary := fill c x.tell` (Pr/Protocol.lean line 92). So "reduced modulo rad" in 7.3 is the library's map, and `fill_eq` gives equality below rad.
- **Answer to review b's question.** Part V's design states §2.3(e) for every k: k = 0 is trivial and k = 1 is its (g). Its §6.4(e) needs k ≥ 1.
- **Names.** No name or id that another roadmap cites changed, and the heading of 11.2 is unchanged. The board design of ArithmeticTensorProductFormulaPartIX cites "ArithmeticTensorProductFormulaPartVII §11.1(i)", which is unaffected.

## Beyond the filed text

- The library locator of Part IX's status, Spec.lean (API) and Proof.lean (api), in 11.3, in the References and in `sources.toml`.
- The by-hand bank bound in the route of 7.4.
- The Conventions sentence on how Parts V and IX are cited.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 (Needs: "DTC §1.1, with the addition to DTC §1.1") | 2.1, 2.2 *Needs* | reworded: "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set)". The unit is §1.5. The signed §1.5 is refused by the section check until the unit stands in the supplier. |
| §4(a), §4(ii) ("bounds w = b = cap"; "an honest seller exists for every J and cap") | 4.1, 4.3 | reworded: the free capacity is named a capacity, and the constant cap is its instance. The mathematics is as filed. |
| §7 (route of (i): "a score … so the sums are below rad") | 7.4 | reworded: the route bounds the banks as well (a route, not a statement) |
| §11(ii) ("a mesh (Part V §6)") and §11 Needs ("Part V §§1, 2, 6") | 11.2, its *Needs* and the Layer 11 Dependencies | corrected: RT-ArithmeticTensorProductFormulaPartVII~1b/F01. The mesh is the 𝒞_ℚ-mesh of ArithmeticTensorProductFormulaPartVI §6.1, with which the filed "(M) of Part VI §1" is stated. Part V's mesh is named beside it in prose. Part V is not a supplier this roadmap may consume (not on main, no roadmap pull request, not in the merge order), and its signed citation is refused by the section check. |
| §11, "What each form gives" | 11.3 | same: the filed status "(proved in the collection's Lean development; T2 there)" and "(Part IX §2, Remarks (i))" are restored. RT-ArithmeticTensorProductFormulaPartVII~1a/F01. |
