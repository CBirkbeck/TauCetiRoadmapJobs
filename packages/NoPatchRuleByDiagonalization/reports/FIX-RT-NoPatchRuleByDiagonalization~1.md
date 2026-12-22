# FIX-RT-NoPatchRuleByDiagonalization~1

Two red-team reviews, both "accepted":
- RT-NoPatchRuleByDiagonalization_r1a: four small corrections (C01–C04) and one format note (N01).
- RT-NoPatchRuleByDiagonalization_r1b: three small corrections (C01–C03) and one format note (N01).

Neither review raises a numbered finding (F…). Every item was checked against the sources, the supplier heads and the board, and all of them hold. Both C01s cover the same declarations, so they are settled together. Nothing was changed for the `## For the human reviewers` sections (licence and scope questions).

## RT-NoPatchRuleByDiagonalization_r1a/C01, RT-NoPatchRuleByDiagonalization_r1b/C01 (small correction) — applied

Old: `Suggested.lean` stated `PortMap.Realises.unique` and `Host.value_eq_one_add_of_pinCount`. New: both are deleted, and so is `Soup.signedCount`, which only the pin form used. 3.1(a) and 3.3(a)(ii) stay README targets, and their "Lean:" sentences say they are not stated there. The Summary's lead-in now calls Pins and Sockets "two lemmas of the formats", and the Conventions ("Formal statements") and the module docstring were updated to match.

Verification:
- Uniqueness. If G and H realise the records, then for every dart d, sock(r(G.partner d)) = swap(sock(r d)) = sock(r(H.partner d)). Injectivity gives G.partner d = H.partner d. The only other field of `PortMap` is a proof, so G = H. This is OAI26lib D/GrammarSocket.lean `Map.Match.unique`.
- Pin form. A valid μ has −D ≤ e(μ) ≤ 0, so it falls under exactly one i in the regrouping. Then Σ_i ω(−i)([i = 0] + c_i) = ω(0) + S_φ = 1 + S_φ.

Neither is a deep result. `balanced_iff_exists_realises` stays, because its proof needs a matching of darts (r1a allows this).

## RT-NoPatchRuleByDiagonalization_r1a/C02 (small correction) — applied

Old: "two statements that DivisorClassesOnSurfacesOverFiniteFields makes". New: "two statements that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make" (Summary). Downstream consumers now reads "the planar input of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields".

The review says no package of that name is on the board. That is slightly inaccurate: the board has a folder for it, but it holds only a target and design reviews marked needs_changes, with no accepted design. It is not on main, not in an open pull request and not in the merge order. Other roadmaps call it "planned" or "proposed" (TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses). The other end-goal roadmaps exist as open pull requests: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness and ArithmeticTensorProductFormula. They are unchanged.

## RT-NoPatchRuleByDiagonalization_r1a/C03 (small correction) — applied

Verified on the board:
- Parts II and IV–VII are filed targets only (target.md and filed.md, no design).
- Parts III and VIII–X are not on the board.
- No Part is on main or in an open pull request.

Old (Conventions): "Parts II–X are roadmaps of their own … "Part N" names the part that writes a route". New: "Parts II–X are planned roadmaps … the part planned to write a route; the outlines of the routes of the classes and the inputs are those that PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 give …".

AP2 §8.1 gives its inputs with locators only, so only PlanarPricesInPositiveCharacteristic is named for the outlines. The same pattern was repaired elsewhere: "is written by Part N" became "is planned for Part N" in 1.4, 3.5, 4.1 (OL), 4.3 (I1_φ), 5.2 (twice) and Scope. The overview, the Summary paragraph, the Layer 4 introduction and Downstream consumers now say "planned" as well.

## RT-NoPatchRuleByDiagonalization_r1a/C04 (small correction) — applied

Old (Check "The two instances" of 5.1): "modulo m it is the route of PlanarPricesInPositiveCharacteristic §2.5". New: "modulo m it is the second and third steps of the route of PlanarPricesInPositiveCharacteristic §2.5. The first step of the latter, from the patch rule at m to compression by (c_m), belongs to (b)."

Verified at the supplier's head:
- Step 1 of PlanarPricesInPositiveCharacteristic §2.5 uses (c_m).
- Steps 2 and 3 are the two phases and the diagonal.

AP2's step 1 runs from the crossing rule, so the sentence names only §2.5's step 1. One copy of the old wording remains, in `design/plan.json` (a test statement). This brief does not allow editing that file outside `gaps`, so it is unchanged.

## RT-NoPatchRuleByDiagonalization_r1a/N01 (format note) — applied

Old (`Soup.Fast` docstring): "(README 1.4, …)". New: "(README 4.2, as in ArithmeticTensorPricesPartII §8.1; its clauses on keys and charges are read in README 1.4)". README 4.2 is the section whose "Lean:" sentence names `Soup.Fast`.

## RT-NoPatchRuleByDiagonalization_r1b/C02 (small correction) — applied

Old (4.1, (GA)): "In its words, at grade n …", which credited PlanarPricesInPositiveCharacteristic §2.2(f). New: "In the words of OAI26lib (D/SeparatorGraded.lean: Recognize, Access, Query), at grade n …".

Verified:
- The supplier's README at its head never uses "recogni…", "accessib…" or "quer…".
- OAI26lib D/SeparatorGraded.lean (worker extraction lines 37–45) has `Recognize` (fast with width w and cost fuel n), `Access` (length ≤ fuel n and easy) and `Query` (derivable). These are exactly the README's three clauses. "Amounts … of §2.2" stays, since the supplier defines amounts.

## RT-NoPatchRuleByDiagonalization_r1b/C03 (small correction) — applied

Old (Scope, ownership): "the diagonal, the conditional failure and the failure of the patch rule in every reading (Layer 5)". New: "the diagonal and the conditional failure in every reading, and the failure of the patch rule for a reading given as a parameter, with its dyadic instance (Layer 5); its instance modulo m is PlanarPricesInPositiveCharacteristic §2.5, which 5.2 cites."

The §2.5 item of "Stated by other roadmaps" now adds "cited by 5.2 as its instance modulo m". This matches 5.2 ("Modulo m this is … §2.5") and filed §12(b).

## RT-NoPatchRuleByDiagonalization_r1b/N01 (format note) — applied

Old (Summary, guide to the layers): "Layer 3 values in a reading, with sockets and decks". New: "Layer 3 values in a reading: soups and hosts, local rules and the patch rule, sockets, kits and decks, slabs and compression, and looms". This follows the headings and definitions of 3.1–3.5.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.3(a)(ii) "follows at once from distinct sockets" | Check "One realisation" (sockets (a,b),(b,a),(c,c),(d,d)); Check "Coincident keys" (0,0)×3,(1,1) | distinct: partner forced at every dart, 1 realisation = 1 map; coincident: injectivity fails, 4 involutions realise | consistent with both Checks | Lean deleted, README kept |
| 3.1(a) "a regrouping of a finite sum" | pins C = (0,1,0,…), c = (−1,1,0,…) | the hypothesis C_i = [i=0] + c_i holds at i = 0 (0 = 1 − 1) and i = 1 (1 = 0 + 1). Dyadic: F = 2^(−1)·1 = 1/2 and S = 1·(−1) + 2^(−1)·1 = −1/2, so 1 + S = 1/2. Mod 2: F = C_0 = 0, S = c_0 = −1, 1 + S = 0 | equal in both readings | none |
| Summary "two lemmas of the formats" | 3.1(a) on soups/hosts, 3.3(a) on records/maps | neither mentions φ-specific nearness or an input of Layer 4 | true | lead-in |
| Layer 3 guide | headings 3.1–3.5 | soups/hosts 3.1; local rules, patch rule 3.2; sockets, kits, decks 3.3; slabs, compression 3.4; looms 3.5 | all five covered | guide |
| Conventions outlines | PP §2.2 route steps 1–7 = (a)–(g); PP §2.4 outline = (a_m),(c_m),(d_m),(e_m); AP2 §8.1 "(a)–(e) are stated here, with locators only" | 7 classes, 4 inputs each with an outline in PP; none in AP2 | true only for PP, so only PP named | sentence |
| "library proves each class and each input once for both readings" | 4.1: no class involves a reading; 4.3 Locator: Host.stepFlavor, PatchImpliesCompression.stepFlavor, CompressionImpliesPhaseA.stepFlavor, Recut.stepFlavor | 1 term per class, 1 per input | true | none |
| 5.1 Check, instances | AP2 §8.1 steps 2, 3; PP §2.5 steps 2, 3 vs 5.1(a) route | both: threshold scale, F, A (1/4), B (1/4), 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μz\| (μ = 2: z = 1 gives 1; μ = m: z = 0 gives 1) | match 5.1(a) | wording |
| (GA) vocabulary | OAI26lib `Recognize`, `Access`, `Query` | fields: fast(w, fuel n); len ≤ fuel n ∧ easy; Test(w, fuel n) | match README clauses | attribution |
| Scope ownership | 5.2 at φ = dyadic and modulo m | dyadic stated here (AP2 states the crossing failure only); modulo m = PP §2.5 | no double ownership | wording |

## Checks

- `lake env lean packages/NoPatchRuleByDiagonalization/Suggested.lean` (from the content checkout) exits 0. Exactly three warnings "declaration uses `sorry`", at lines 478 (`balanced_iff_exists_realises`), 510 (`not_hostDiagonal_and_phaseA_and_phaseB`) and 516 (`not_patchRule`). The file has 519 lines and 61 declarations; it had 64.
- `#check @name` for all 61 remaining declarations, in one scratch copy, elaborated with no error. The types of the changed neighbourhood were compared with the README: `Soup.value`, `Soup.Fast`, `Host.pinCount`, `Host.value`, `Host.Fast`, `PortMap.Realises`, `balanced_iff_exists_realises` (keeps `[Fintype V]`), and the two Layer 5 theorems. No binder changed. Only docstrings changed and declarations were removed.
- README and Lean agree. Every declared name appears in the README. Every backticked README name that is not declared is a Mathlib, Batteries or Tau Ceti name or a file path. `Soup.signedCount`, `Host.value_eq_one_add_of_pinCount` and `PortMap.Realises.unique` no longer occur in either file.
- Dependency check:

```text
depcheck: 73 roadmaps, 263 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 08823d9dfba7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README finds no unresolved cross-roadmap citation and no unresolved Lean name.
- Sources: OAI26lib D/SeparatorGraded.lean was read through the sources service at commit 25d68c0, without a manifest. `sources.toml` is unchanged, and the work was already recorded under OAI26lib.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 | yes (head of its pull request) | yes | route outlines for (a)–(g) and (a_m)–(e_m) |
| 4.1 (GA) | PlanarPricesInPositiveCharacteristic §2.2(f) | yes | yes | amounts and their arithmetic; vocabulary now credited to OAI26lib |
| 5.1 Check | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.5 | yes; yes | yes | route steps 1–3 of each |
| Scope | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure modulo every m ≥ 2 |

## For the maintainer

- `Suggested.lean` drops three names: `Host.value_eq_one_add_of_pinCount`, `PortMap.Realises.unique` and `Soup.signedCount`. No other roadmap's README or Lean file cites them, because the roadmap is not yet on main. No section id changed.
- `design/plan.json` (outside `gaps`) still has the old wording "modulo m the route of PlanarPricesInPositiveCharacteristic §2.5" in a test statement. This brief forbids that edit.
- DivisorClassesOnSurfacesOverFiniteFields is a board target with design reviews marked needs_changes. Once it is accepted or reaches main, "planned" can go.

## Beyond the filed text

Nothing new is stated. The wording now says the later Parts and DivisorClassesOnSurfacesOverFiniteFields are planned, and credits the (GA) vocabulary to OAI26lib.

## Doubts about the filed text

- none

## Filed text

| filed section | where | status |
|---|---|---|
| Statement or topic (scope: ten parts) | overview, Conventions | same; the parts are now called planned |
| Why it matters (end goals) | Summary, Downstream consumers | same end goals; DivisorClassesOnSurfacesOverFiniteFields is now called planned |
| §5(d) pin lemma | 3.1(a) | same (README target; it was also in Suggested.lean before) |
| §7(a) socket lemma (i), (ii) | 3.3(a) | same; (i) stays in Lean, (ii) is a README target |
| §8 looms | 3.5 | same; "Part IX" is now "planned for" |
| §9, §10(b) classes, grades | 4.1 | same; the vocabulary is credited to OAI26lib, as the filed Source line (D/SeparatorGraded.lean) gives |
| §11 four inputs | 4.3 | same; "Part V" is now "planned for" |
| §12 failure of the patch rule | 5.1, 5.2, Scope | same; the Check wording and the ownership sentence follow §12(b) ("Modulo m this is PP §1(c)", now PlanarPricesInPositiveCharacteristic §2.5) |
