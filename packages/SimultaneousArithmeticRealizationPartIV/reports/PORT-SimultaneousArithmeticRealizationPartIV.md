# PORT-SimultaneousArithmeticRealizationPartIV

- Branch: `roadmap/simultaneous-arithmetic-realization-part-iv`, from `22435a3`.
- Head commit: `b5c0a8c` ("SimultaneousArithmeticRealizationPartIV: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/SimultaneousArithmeticRealizationPartIV/README.md`, `Suggested.lean` and `metadata.toml` (721 lines added). Nothing outside the folder changed, and no supplier addition was made (`additions.json` is `{"additions": []}`).

## Build

`lake build TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV.Suggested`:

    Build completed successfully (1666 jobs).

Warnings: 0. The file declares nothing, so there is no `sorry` warning either.

## Gate

    gate SimultaneousArithmeticRealizationPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Draft pull request body

This roadmap is the fourth of five parts of SimultaneousArithmeticRealization. That family's realization theorem, which SimultaneousArithmeticRealizationPartV proves through Parts II, III and this part, is one step of the source collection's formal assemblies of three results: every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

This part builds *receipts*, which are entropy tests on the piles of a theater, together with their scores, and their *awards*, the optimal scores over all lifts to larger shards. It grades a packet into an image and a kernel, halves flat entries along compatible pairs of parts, and adds products of receipts, bills, invoices and pads. From these it proves:
- **The tensorization of optimal scores.** If the theater rolls, every entry of a product of at most H receipts of a series scores at most the sum of their awards and fees. The proof splits along a balanced tree; its combinatorics is a dyadic splitting lemma for real functions on finite sets.
- **The ledger** of a supplier that honors coupons.
- **Plays on a common shard.**
- **The cap e(x) ≤ vol(a)** for every pile, which makes "the theater rolls" equivalent to "its kit has traffic".

Two statements are written here: the dyadic splitting lemma and rolling-as-traffic. Every other statement is proved in the collection's Lean development (machine-written and unrefereed), which the README cites by file and declaration. `Suggested.lean` states nothing. The headline theorems rest on theaters, kits, decks, grids and coupons, and neither pinned library has these carriers; the module docstring says so for each headline.

## Roadmaps this one depends on that are still pull requests

- On `*Needs:*` lines:
  - PressureLawsAndTaggedPackets (§§1.6, 1.7, 1.8 and 2.1);
  - PressureLawsAndTaggedPacketsPartIV (§§2.2 and 2.3);
  - PressureLawsAndTaggedPacketsPartV (§§1.1 and 1.2);
  - SimultaneousFeasibilityOfPricesPartIII (§4.13).
- In the supplier contracts and the prose: PressureLawsAndTaggedPacketsPartIII (§3.7, and §4.9(d), which says that WAPI holds).
- Named in prose only, and not suppliers:
  - PressureLawsAndTaggedPacketsPartXI (§§2.6 and 3.10 and Layer 2, under "Words with other meanings");
  - SimultaneousFeasibilityOfPricesPartII (§5.17(e), in the chain under Scope and ownership).

Suppliers with no roadmap text on main or in an open pull request (see Unresolved):
- **Board designs in the merge order, earlier than this roadmap:** SimultaneousFeasibilityOfPricesPartIV (line 549) and SimultaneousArithmeticRealizationPartII (line 601).
- **Not in the merge order at all:** ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII. These are at the design stage on the board.

## What moved from the Lean to the README

Nothing moved in this port. The package's `Suggested.lean` already declares nothing: the red-team round moved the dyadic splitting lemma out of it, and 3.8(f) of the README keeps it as a target with its Checks. The file is kept as the package has it, with:
- its one import `Mathlib.Basic.Real.Basic`, which exists at the pin (`Mathlib/Basic/Real/Basic.lean`);
- its docstring, which names the three headlines that are not statable (3.8(e); 3.10(d); 4.13(a) with (g)) and what each lacks, and says why 3.8(f) is not stated.

I checked it against the rules for a file that states nothing:
- **Not statable at the pins.** Neither pinned library has a theater, kit, deck, shard, pile or receipt.
- **3.8(f) is not a headline.** It is a lemma on an arbitrary real function on the finite subsets of an arbitrary type, and names no object of the roadmap. This agrees with both red-team passes and the accepted review (N01, already applied in the package: the Summary calls it the combinatorial core of the tensorization).

**`#check` comparison.** The file has no declaration and so no binder to compare. Instead, I checked the eleven Mathlib names that the README cites, all of which elaborate at the pin:
- **Method:** I added `#check @name` lines to `Suggested.lean` for one build and then restored it (the restored file is identical to the package's).
- **Names:** `csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup`, `csInf_le`, `exists_lt_of_csInf_lt`, `Real.sSup_of_not_bddAbove`, `Finset.expect`, `Fintype.sum_sigma`, `Finset.exists_subset_card_eq`, `Fintype.sum_subtype_add_sum_subtype` and `Finset.le_sum_of_subadditive`.
- **Files:** each lies in the file the README's "From Mathlib" names (`Order/ConditionallyCompleteLattice/Basic.lean`, `Algebra/Order/Archimedean/Real/Basic.lean`, `Algebra/BigOperators/Expect.lean`, `Data/Fintype/BigOperators.lean`, `Data/Finset/Card.lean`, `Algebra/BigOperators/Group/Finset/Basic.lean` and `Algebra/Order/BigOperators/Group/Finset.lean`).
- **Hypotheses:** `Finset.le_sum_of_subadditive` asks `f 0 ≤ 0`, as the README's comparison in 3.8 says.

## Supplier replacements and duplication removals

None.

**Duplication sweep, by object.** I searched main and the open roadmap pull requests (`roadmaps grep`) for every object of this roadmap and found no second owner of any of them. Terms searched: tensorization of optimal scores, optimal score, near-winner, dyadic splitting, F(S) ≤ F(T), balanced tree, halving, invoice, mask supply, fountain, Rolling(t), covering signal, pair roster, Display, Matched.
- The only hits are unrelated uses: "dyadic split" of places in automorphic roadmaps, and "invoice" and "halving" in unrelated roadmaps.
- No roadmap states the dyadic splitting lemma. Mathlib's `Finset.le_sum_of_subadditive` is its case c = 0, compared in 3.8.

**The closest roadmaps by vocabulary** (overlaps report):
- SimultaneousFeasibilityOfPricesPartIII owns the trace-level triangle (§4.13(c)). This roadmap cites it, and that roadmap names this part's 1.1(e) as its instance.
- ActivationOfProjectedProductsPartV owns activation problems, crowds and calls.
- PressureLawsAndTaggedPacketsPartIV owns kits, traffic and Grading, which are cited here.
- SimultaneousFeasibilityOfPricesPartII owns tapes and their fares. Its §0.10 data processing is about fares of tapes, another object.
- PressureLawsAndTaggedPacketsPartXII owns plans, masks and absorption on desks.

On main, FairDivision is the closest roadmap, and it has nothing in common with this one.

**Board packages of the family.** I checked the board designs of SimultaneousArithmeticRealizationPartII and SimultaneousFeasibilityOfPricesPartIV, and the target of SimultaneousNearMinimizers, a different subject. None states a receipt, award, series, ledger, play, display, share or the cap of piles.

## Fixes made as an upstream reviewer

- **The Summary named six neighbouring roadmaps and ran to 575 words.** The brief allows two to five neighbours and about 500 words. I made two changes:
  - I deleted the sentence "SimultaneousArithmeticRealizationPartV consumes the whole part." The first paragraph already names that roadmap and what it spends.
  - I compressed the dyadic splitting lemma in the tensorization bullet to its hypotheses and conclusion, with the same content.

  It now has five neighbours and about 460 plain words.
- **The Check "Score and merit sandwich the award" of 2.3** quoted 2.3(d) without its hypothesis. It now reads "Under Rolling(t) and for vol(src) ≤ H², …".
- **The Check "f = 0" of 2.4** said that (b) gives a kernel packet, but (b) needs traffic. It now reads "(b), when k has traffic, a kernel packet with the entropy of x".

No statement, section id, clause letter, Needs line or Lean name changed.

## Review remarks applied or carried

- **REV-PKG C01 (small correction): the Needs lines write seven suppliers without the section sign.** This is carried as the package has it, and it stays unresolved (see below). The suppliers are:
  - ActivationOfProjectedProducts and its Part II;
  - SimultaneousFeasibilityOfPrices and its Part IV;
  - SimultaneousArithmeticRealization and its Parts II and III.

  The review asks the port to restore the sign once these suppliers are on main or in open pull requests. On 2026-12-25 none of them is: `roadmaps list` shows no pull request for any of the seven, and `roadmaps resolve` finds all of them nowhere on main `b8a75ae` or at the 498 open heads. Restoring the sign now would turn every such citation into an `UNRESOLVED` line, which the section check makes a defect: FIX-RT~1 measured 81 findings for the fully signed form and 34 for the two that are in the merge order.

  SimultaneousFeasibilityOfPricesPartIII has had a pull request since the package stage, and its citations already carry the sign.
- **REV-PKG N01 (format note: call 3.8(f) the lemma behind the tensorization).** This was already applied in the package and is kept.

## Unresolved

1. **Seven suppliers that no tool can read.** They have no roadmap text on main or in an open pull request; the seven are listed under C01 above.
   - Five of them are in no merge order: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII. The brief allows a supplier only if it is on main or earlier in the merge order, so these five are not yet admissible.
   - The README cites all seven in the bare form, which the Conventions explain, so the dependency and section checks read none of them. A clean check therefore says nothing about these seven.
   - **For the worker:** keep the pull request a draft until the five design-stage suppliers are inserted in the merge order before this roadmap and the seven gain content pull requests; then sign their citations and drop the Conventions sentence.
   - I could not open the design heads of the five that are in no merge order. The accepted review read them on board branches.
2. **SimultaneousFeasibilityOfPrices and its Layer 0 copies (for humans).** Each SimultaneousFeasibilityOfPrices §1.x cited here has a copy as SimultaneousFeasibilityOfPricesPartII §0.x in the open pull request of that Part (§§0.1, 0.4, 0.5 and 0.6). The filed text cites "SFP I". Re-pointing to the Part II copies would be a citation re-pointed to a different roadmap, which the brief forbids, so the citations stay on SimultaneousFeasibilityOfPrices. Which roadmap owns those sections is the maintainers' decision.
3. **The EntropyAndSourceCoding section that PressureLawsAndTaggedPacketsPartV adds.** It is "§1.4 Entropy of products of independent labels in groups" at that pull request's head (`aa68aba`), but EntropyProfilesAndGaussianModels also adds a §1.4 there. The README keeps citing the section by its subject, without an id, in 1.1, 2.5 and Scope and ownership, as FIX-RT~1 settled. This is a comparison only, not a Needs item.

## Supplier citations checked at the heads

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 4.12, 4.13 | PressureLawsAndTaggedPackets §1.6 | open head (4300cfd) | yes | reads, tests, determination; S ≤ T |
| 2.3, 2.4, 2.5, 4.12 | PressureLawsAndTaggedPackets §1.7 | open head | yes | flows, contexts, ent_c |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | open head | yes | the flow laws |
| 3.9, 3.10, 3.11 | PressureLawsAndTaggedPackets §2.1 | open head | yes | the world rules |
| 2.3, 2.4, 2.6, 3.9, 4.12, 4.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head (9924448) | yes | kits, ready reels, stations, residual and flight, the credit cap, traffic, the desk of a ready reel (API) |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | open head (9924448) | yes | (a): the setup of every kit with traffic has Grading |
| 1.2, 2.3–2.7, 3.10, 4.12, 4.13 | PressureLawsAndTaggedPacketsPartV §1.1 | open head (aa68aba) | yes | (a) mk, push, prod, point; (c) map(x, 0) = 0, prod(x, y) = map(x, inl) + map(y, inr) |
| 1.2, 2.3–2.7, 3.10, 4.12, 4.13 | PressureLawsAndTaggedPacketsPartV §1.2 | open head (aa68aba) | yes | (a) ent(mk(c, s, f)) = ent_c(f); (b) StartsGE rank bound, pushes, pairs, injective maps; (c) last bullet, data processing for Full y; (d) triangular law, ent(map) ≤ ent; (f) defect and fusion with 3w·δ(x) |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | open head (cd8f9a2) | yes | (c) H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)), A@0 = A, τ good for A + z, x, x′ live at A |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | board design | yes | (c) data processing along a homomorphism, G@0 ≤ A + x ≤ G@0, Bid_τ(A + x@(−1) + (φ∘x)@0; p) |
| 1.2, 2.3–2.7, 3.8–3.11, 4.12, 4.13 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.9, 4.10, 4.12, 6.18 | board design | ids exist | every cited id has its heading in the design (1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.9, 4.10, 4.12, 6.18); the clauses were read by the accepted review |
| 1.1, 2.4, 2.6, 3.9, 3.10, 3.11, 4.12, 4.13 | ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII | not readable here | not checked in this port | design submissions on board branches; checked by the accepted review (rows D2 and F there) |

Prose citations, checked at the same heads or on main:
- PressureLawsAndTaggedPackets §§2.3 ("Grading") and 2.12 ("Packet estimates", Packets);
- PressureLawsAndTaggedPacketsPartIII §3.7 (PrismAPI, the prism statement) and §4.9(d) ("WAPI holds");
- PressureLawsAndTaggedPacketsPartXI §2.6 ("Receipts, refundable mail and tickets"), §3.10 ("Wings, flights, slim rigs and stains") and Layer 2 ("the ledger");
- SimultaneousFeasibilityOfPricesPartIII §5.14 (cuts, receipts between wallets);
- SimultaneousFeasibilityOfPricesPartII §5.17(e) (the inventory theorem);
- SimultaneousFeasibilityOfPricesPartIV §5.20 (design);
- ChannelCoding §1.4 on main ("Memoryless use and tensorization", `channelCapacity_productChannel`, C(Wⁿ) = n·C(W)).

The Downstream-consumers bullets hold:
- SimultaneousFeasibilityOfPricesPartIII names this part's triangle as the instance τ = start(s ∪ t), A = ρ(t, 0) of its §4.13(c), in its classification and its Downstream consumers.
- The SimultaneousArithmeticRealizationPartII design names "SimultaneousArithmeticRealizationPartIV §3.11" and "§§3.8(e) and 3.10(d)" in its chain.

## Dependency check

    depcheck: 127 roadmaps, 595 edges, 0 problem(s)

No UPWARD, CYCLE or moved line for this roadmap.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 22435a3b0732 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

This covers the four suppliers it lists; the seven bare-form suppliers are not read (Unresolved 1).

## Ownership against open pull requests

I checked ownership against the open roadmap pull requests whose heads the brief lists, using `roadmaps grep` and `roadmaps show`, and against the family's board packages. This roadmap is the only owner of receipts, awards, series and their tensorization, the dyadic splitting lemma, entries of an item and their competition, scopes, social theaters, the ledger, mask supplies and plays, pair rosters, displays and shares, and players, the cap of piles, fountains and the twin, matched tracks, runs, screens and pages:
- the filed text assigns them to this part;
- no roadmap on main, at an open head or in a board design states any of them.

`Suggested.lean` declares no name, so it cannot collide with a declaration of another roadmap.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scale (S1)–(S3) | least scale: L = l^32, G = L^32, M_I = G^64 with J = l | G ≥ J^1024, M_I ≥ J^65536; M_I ≤ 2^J needs 65536·log₂J ≤ J: fails at J = 2^20 (1 310 720 > 1 048 576), holds at J = 2^21 (1 376 256 ≤ 2 097 152). So scales exist only for J ≳ 1.34·10^6; 2L ≤ L² ≤ G^(1/16); 4L ≤ M_I; #Λ ≤ H ≤ (2^J)^(J^4) = 2^(J^5); dust² ≤ 10^(−6)·dust ≤ dust/2 | hold; the Checks evaluated at 10^6 use only lower bounds and stay true | none (the scale is SimultaneousFeasibilityOfPrices §1.5's) |
| Dial (D1)–(D3) | N ≥ G^10000, n ≥ N^10000, M ≥ 4 | 10N ≤ N² ≤ n; G³ ≤ N; 4N² ≤ 4M² ≤ M³ ≤ 1/ε gives ε·N ≤ 1/(4N); at ε = 10^(−6), 2ε^7 = 2·10^(−42) | hold | none |
| 1.1(b) | s = {ρ}, e(ρ) = log 2, d = −1, 0, 1 | p = −0.693147, 0, 0.693147 = H₀ | consistent with (c) and (e) | none |
| 1.1(d) | f = id; f = 0 | both sides H₀(s ∪ t, x + y); left 0, right H₀(s ∪ t, x + y) − H₀(s, x) ≥ 0 | holds (the Check) | none |
| 1.1(d) route | SimultaneousFeasibilityOfPricesPartIV §2.4(c) at (x, −y), A = roots(t, 0), G = A + tap(x, 0) | φ∘x − φ∘(−y) = f∘(x + y); x − (−y) = x + y; p = −H₀(s, x) + H₀(s, f∘x) | gives (d) exactly | none |
| 1.1(e) | x = y = 0 | left 0; right H₀(s ∪ t, z) + H₀(s ∪ t, z) − H₀(s, z) = Σ_(ρ∈s) e(ρ) ≥ 0 | holds | none |
| 1.1(e) Shannon comparison | (X, Y, Z) = (−x, z, y) in H(Y) + H(X − Z) ≤ H(X − Y) + H(Y − Z) | H(z) + H(−x − y) ≤ H(−x − z) + H(z − y), i.e. H(x + y) ≤ H(z + x) + H(z − y) − H(z) | is (e) | none |
| 1.2(a) | i = 0, i = 2N − 1 | rise = 10N, 5; ramp ≤ 10N·n·ent/(n·E(r)) = 10N·e | holds; equality at the null pile (0 = 0) | none |
| 1.2(b) | one-point shard r | E(r) = 2nN·W, E(dbl r) = 4nN·W; e(stretch x) = e(x)/2 | holds | none |
| 1.2(c) | G = 2 (worst ratio) | 2G² = 8 = G³ | holds for every G ≥ 2 | none |
| 2.3(c), junk value | merits unbounded above | sSup = 0 (`Real.sSup_of_not_bddAbove`); a member > −δ exists (`exists_lt_of_lt_csSup`, nonempty only) | (c) holds without a bound | none |
| 2.3(d) | vol(src) ≤ H², 10N ≤ H | dust^8·10N·H² ≤ dust^8·H³ = dust^5 | holds under Rolling(t) | Check now names Rolling(t) |
| 2.4(d) | f = g = 0, D ≠ 0; f injective, g = 0 | both decks ≤ 0, so the identity forces ent(deck x) = 0; with f injective, ent(map(κ, f)) = 0 forces ent(κ) = 0 and ent(left) = #b·ent(deck x) | injectivity needed; the second case is consistent | Check "f = 0" now names traffic for (b) |
| 2.5(a) | c((p₁, p₂), β) = (p₁, p₂ − β) | c∘((f, g), g) = (f, 0) = inl∘f; c∘inl = id | route closes | none |
| 2.5(b) | a = b = 0, f = g = id, κ = 0 | ent(0) + ent(x) ≤ ent(map(x, diag)) + δ(x) = ent(x) + δ(x) | holds with slack δ(x) ≥ 0 | none |
| 2.6(d) | H = 10^6, v = 0 | G·H·(3dust^5 + dust^64 + 2L·dust^4) ≤ 3/H³ + 1/H^62 + 2/H = 2.000000000003·10^(−6) ≤ 1; 2L·v/G^100 ≤ v/G^65 as 2L ≤ G^35 | holds | none |
| 2.6(e) | identity part | G·H·(dust^5 + dust^64) ≤ 2/H³ = 2·10^(−18) ≤ 1 | holds | none |
| 2.7(d) | fair roll {0, 1}; roll {0, 1, 2} with bit 1 at 0 only | toll = e/2, score = −ht ≤ 0; toll = e/3, score = −ht + L·e/3 > 0 at ht = 0, e > 0 | fairness needed | none |
| 3.8(c) | Λ = ∅ | fee(0)/G = dust/G > 0 against the empty sum 0 | "nonempty" needed | none |
| 3.8(d) | #Λ = 2^d + 1 at depth d + 1 | split into min(2^d, #Λ) = 2^d and 1 members; the fee count rises from d + 1 to d + 2 | induction closes | none |
| 3.8(e) | Λ = ∅; J = 2^21 | score ≤ L·0 − ht ≤ 0; (J^5 + 1)/G ≤ 2^106/2^21504 ≤ 1/2 | holds | none |
| 3.8(f) | Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4) | split: 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 4 ≤ 0 + 4 + 2; singletons 1 ≤ 1; bound at d = 1 is 4, attained; depth factor 1 gives 2 | true and sharp | none |
| 3.8(f) | S = {λ}, T = ∅ | F({λ}) ≤ F(∅) + F({λ}) + c_λ forces c_λ ≥ −F(∅) ≥ 0 | Check true | none |
| 3.8(f) against Mathlib | F(S) = f(Σ_(i∈S) g_i), c = 0 | hypotheses reduce to f(0) ≤ 0 and subadditivity, the hypotheses of `Finset.le_sum_of_subadditive` at the pin | agreement | none |
| 3.9(c) | starter with N = 10^6 | loss ≤ 1/(4N) + 1/(4N) + ε·N ≤ 3/(4N) = 7.5·10^(−7); plus ε^16 ≤ 1/(4N) gives ≤ 1/N | holds | none |
| 3.9(e) | e(x_q) > e(x_p) + ε^8 | loss(q) − loss(p) < ε^16 − ε^9 and ≥ −ε^16, so 1 < 2ε^7 = 2·10^(−42) at ε = 10^(−6): contradiction | holds; uses e(x_q) ≤ G³ ≤ N | none |
| 3.10(b) | #Λ = H, each size M_I | H·M_I ≤ H² | scope H² | none |
| 3.10(d) | Λ a point; Λ empty | score ≤ award + dust^5 ≤ S(d) + fee(v); score ≤ 0 = S(empty product) + 0 | agrees with 2.3(d) | none |
| 3.10(e) | M_I = G^64, L ≤ G^(1/32) | toll(nil) ≤ #I·M_I ≤ M_I²; 2L·M_I² ≤ M_I³/2 as 4L ≤ M_I; ht ≤ L·M_I + M_I³ + dust^64 ≤ M_I⁴ | holds | none |
| 3.11(d) | J = ∅ | a play is a mask supply; lift one(r) | holds | none |
| 4.12(b) | one seat, D/Z = 1, rate log 3 | H₀ = ent(deck) = 1.098612 | consistent | none |
| 4.13(a), (g) | the null pile; the fountain | e = 0 ≤ vol(a); e(fountain a) = vol(a), so the cap is attained. Rolling ⇒ traffic (first conjunct); traffic ⇒ Rolling by the cap, which holds for every theater (SimultaneousArithmeticRealizationPartII §6.18(a) carries no rolling hypothesis) | iff in both directions, no cycle | none |
| 4.13(b) | twin(r) against fountain(Pair r) | e(twin r) = vol S(r) = vol Pair(r)/2; e(fountain(Pair r)) = vol Pair(r) | the twin does not qualify in 3.11(c) | none |
| 4.13(f) | slots of Pair(r) at one row label | 2·#(stock slots)·#D on both sides | true | none |

No row changed a statement. The two changes are the Check hypotheses listed under "Fixes".

## Filed text

| filed section | here | status |
| --- | --- | --- |
| Opening: Scope | Summary; Conventions ("Sources and status", "The family and the numbering of its suppliers"); Scope and ownership (the chain) | reworded, as in the package. The filed family ids follow the texts to the ids they have now: PL-I §2(a) → PressureLawsAndTaggedPackets §1.6, PL-I §4 → §2.1; PressureLawsAndTaggedPacketsPartIII §7 → §3.7 and §9(d) → §4.9(d); PL-IV §§2–3 → §§2.2, 2.3; PL-V §§1–2 → §§1.1, 1.2; SimultaneousFeasibilityOfPricesPartIV §20 → §5.20; Parts I–III and V by the family's numbers as minor ids. The port shortened the Summary's dyadic sentence and dropped one redundant sentence; no claim changed |
| Opening: Deep terms and hypotheses | Conventions "What carries depth" | same |
| Opening: What the statuses mean | Conventions "Sources and status" | same |
| Opening: Owned elsewhere | Scope and ownership "It leaves"; Exact supplier contracts | reworded, ids as above |
| Opening: Notation and conventions | Conventions ("Scales", "Notation", "Letters with several uses", "Words with other meanings") | reworded |
| §1 | 1.1 | reworded (letters). The statuses are carried: (b)–(c) T2, and the library's route of (d) T2, beside the added T1 route through SimultaneousFeasibilityOfPricesPartIV §2.4(c) |
| §2 | 1.2 | reworded |
| §3 | 2.3 | reworded (seeds θ); the port gave one Check its hypothesis Rolling(t) |
| §4 | 2.4 | reworded; the port gave one Check its hypothesis (traffic) |
| §5 | 2.5 | reworded (flows cited to PressureLawsAndTaggedPackets §§1.7 and 1.8) |
| §6 | 2.6 | reworded (slack η) |
| §7 | 2.7 | reworded |
| §8 | 3.8(a)–(e) | reworded; (f) added beside it |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 | 4.12 | reworded |
| §13 | 4.13(a)–(f) | reworded (heading "…screens and pages"); (g) added |
| §14 | Comparison with the manuscript | reworded, items 1–6 |
| Why it matters (end goal) | Summary, first two sentences; first paragraph of the pull request body | reworded |
| Known sources | References; `sources.toml` (package) | same keys; the EntropyAndSourceCoding addition is cited by its subject, without an id |

## Beyond the filed text

- 3.8(f), the dyadic splitting lemma.
- 4.13(g), rolling is traffic.
- The routes of 1.1(d) and (e) through SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c).
- The citations of flows and the flow laws (PressureLawsAndTaggedPackets §§1.7 and 1.8), of earnings (ActivationOfProjectedProducts 3.6) and of the supplier subsection for PressureLawsAndTaggedPacketsPartIII.
- The Checks and the Examples.
- The "Formal statements" convention.
- This port adds no statement. Its changes are the Summary trim and the two hypotheses named in Checks.

## Doubts about the filed text

None. No filed statement of §§1–13 is false at the instances computed above. One observation that is not a doubt about this roadmap: the scale of SimultaneousFeasibilityOfPrices §1.5 is nonempty only for J ≳ 1.34·10^6 (M_I ≥ J^65536 and M_I ≤ 2^J). The filed bounds such as 10^6 ≤ J are lower bounds and stay true. I could not open the collection's Lean development in this port; the filed status "proved in the collection's Lean development" is carried as filed, and the accepted review read the 242 declaration names at commit 25d68c0.

## Suspicious text

None found in the package, the reports, the overlap and citation files, or the heads read.


Pull request: #8832 (roadmap/simultaneous-arithmetic-realization-part-iv at b5c0a8c)
