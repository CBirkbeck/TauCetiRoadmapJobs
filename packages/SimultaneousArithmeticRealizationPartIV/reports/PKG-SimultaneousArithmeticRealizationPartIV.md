# PKG-SimultaneousArithmeticRealizationPartIV

The accepted design (`packages/SimultaneousArithmeticRealizationPartIV/design/README.md`, accepted by REV-DESIGN~2 with 0 findings) is written out as `packages/SimultaneousArithmeticRealizationPartIV/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as the family's packages), `sources.toml` (unchanged: both entries verified) and `additions.json` (`{"additions": []}`). The plan's `gaps` is empty and no statement was found missing from a supplier at this stage, so there is no unit under `additions/` and `design/plan.json` is unchanged. Every target, Check and worked example of the design stays; sections, ids and statuses are the design's.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Tensorization of optimal scores: for a rolling theater, a series P and at most H receipts of P, every entry of the product receipt scores at most Σ_λ (award(q_λ) + fee(vol src_λ)) | 3.8(e) | not statable: lacks theaters, shards, lifts, piles and rolling (SimultaneousArithmeticRealization §§2.7–2.9, SimultaneousArithmeticRealizationPartII §§2.3, 2.5), built on kits and their desks (PressureLawsAndTaggedPacketsPartIV §2.2), decks of a flow (PressureLawsAndTaggedPacketsPartV §§1.1–1.2) and the grids, scales and rolls of SimultaneousFeasibilityOfPrices; neither pinned library has a flow, a kit or such a grid |
| Dyadic splitting for real functions on finite subsets | 3.8(f) | **stated**: `TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV.le_sum_of_dyadic_split` |
| The ledger: under WAPI, rolling and social, a supplier honoring ≤ H coupons gives every entry of the product invoice score ≤ Σ S(d_λ) + Σ fee | 3.10(d) | not statable: besides the above, lacks WAPI (PressureLawsAndTaggedPackets §2.1), catalogs, bundles, coupons (SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.6), costumes (SimultaneousArithmeticRealizationPartIII §2.7) |
| Piles are capped by volume; rolling is traffic | 4.13(a), (g) | not statable: lacks piles, kits with traffic, seats and rosters (ActivationOfProjectedProducts §§5.12–5.13), frames and tracks (SimultaneousArithmeticRealizationPartII §6.18) |

The module docstring of `Suggested.lean` names the three that are not statable and what each lacks; nothing is stated in their place.

## What the README could not support

Nothing of the design was dropped. The README states every target; three of the four headlines are README-only for the carriers named above.

## Notions moved down from later roadmaps

None. The only later roadmap named is SimultaneousArithmeticRealizationPartV (consumer), in prose only (Downstream consumers, Scope and ownership, Comparison).

## Duplication sweep

No removals. Searched by object, with `roadmaps grep` over main and the 495 open roadmap pull requests at their heads: near-winners, optimal scores, dyadic splitting / depth factor, halving, covering signals, the pair register, admissible origins, mask supplies, matched tracks, the width knob. The only hits are other objects: rank-test "optimal scores" (MathematicalStatisticsAsymptotic, MathematicalStatisticsNonparametric), "dyadic split" places and dyadic splitting of sums (QuasiRiemannHypothesis, PotentialModularityAndCompatibleSystems, ThetaKernelsForUnitaryDualPairs, EulerSystemsCyclotomicMainConjecture), the receipts, stains and ledger of PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10 (other objects, as "Words with other meanings" says). Mathlib at the pin: no lemma with a depth factor on set functions; `Finset.le_sum_of_subadditive` (`Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`) is the case c = 0 of 3.8(f), recorded as a comparison and a Check. Tau Ceti at the pin: no receipt, award, shard, theater, deck or kit; the README says it uses no Tau Ceti declaration.

## Corrections made to the design

Non-blocking notes of REV-DESIGN~2, applied:
- **C01** (family numbering): the family bullet now says the minor-id rule holds for every family supplier "except PressureLawsAndTaggedPackets, ChannelCoding and EntropyAndSourceCoding, which are cited by the ids of their own sections".
- **C02** (EntropyAndSourceCoding §1.4): two open pull requests (#7099, #8425) still add different sections 1.4 to EntropyAndSourceCoding. Every mention (1.1, 2.5, Scope "Compared only") now names the section by its subject and owner, "the section on entropy inequalities for products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1", with no id, as SimultaneousArithmeticRealizationPartII and SimultaneousFeasibilityOfPricesPartIV do. So no open revision becomes a dependency. I checked the mapping at #8425's head: (d) is the second statement with B trivial (Y = x, X = y); (e) is the triangle form H(Y) + H(X − Z) ≤ H(X − Y) + H(Y − Z) with (X, Y, Z) = (−x, z, y).
- **N01** (letters): "Letters with several uses" now lists J (scale / set of demands in 3.11), q (receipt / additive map in 2.5(c) and route of 2.6(b)), d (depth / natural in 3.8(d), (f) / coupon in 2.7(c), 3.10 / dial dimension in (D3)), m (noises / supplier / mask supply / modulus), and t as a script in 3.11. In 4.12 the contexts are renamed c, c′, so d is only a depth there. The Check "Units of a doubled shard" says "at a one-point shard r", not "r = one".
- **N02**: the Check "A bill with no piles" (3.10) now says "the route of (e) gives award(receipt b) ≥ −dust^5".
- **Question for the author** (family ids): I resolved every supplier citation against the supplier texts (table below). All eight family suppliers keep the family's numbers as minor ids, and every cited id and clause exists with the content used.

Small corrections of my own:
- **Needs lines and Dependencies paragraphs, bare form for board-only suppliers.** The design's signed citations gave 74 `UNRESOLVED: … no roadmap has that name` lines. Eight suppliers are neither on main nor in an open roadmap pull request: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIII. On all 13 Needs lines and 4 Dependencies paragraphs they are now written bare, the full name before every id (`ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.7`), as SimultaneousArithmeticRealization's own design does. Prose keeps the signs, and the clause-level notes ("clause (d) alone uses …") moved into the Dependencies paragraphs in the same form. Evidence that no edge is lost: a scratch clone of the content repository with the supplier design READMEs (and the PressureLawsAndTaggedPackets parts from their PR heads) gave `gen_goals.Closure(...).stated_edges` of 125 edges for the bare README and 125 for the same README with signs restored, identical edge lists, `unresolved: []`. The 24 internal edges are exactly the own ids on the Needs lines, with no false own edge (for instance no 1.1 → 1.1 from `ActivationOfProjectedProducts 1.1`). PressureLawsAndTaggedPackets and its Parts III, IV and V are open pull requests and keep their signs.
- **Needs completed.** I added items each statement names but its Needs line lacked:
  - PressureLawsAndTaggedPackets §2.1 (WAPI) to 3.9, 3.10 and 3.11, whose statements take WAPI;
  - SimultaneousArithmeticRealization 2.7, 2.8 and 2.9 (ε, Pair(r), sites, the frame chart) to 3.9;
  - SimultaneousFeasibilityOfPrices 1.5 (M_I, H) to 3.10;
  - ActivationOfProjectedProducts 3.6 (earnings of a trace, used by the height clause of a share) and 3.7 (feet) to 4.12;
  - SimultaneousArithmeticRealization 3.12 (Pe, Ph) and PressureLawsAndTaggedPacketsPartIV §2.2 (traffic, in 4.13(g)) to 4.13.

  The supplier contracts are updated to match.
- **Downstream consumers.** The design said SimultaneousArithmeticRealizationPartIII names 3.8(e), 3.10(d) and 3.11 in its chain. Its design names this part only as the owner of receipts, awards and tensorization (its Scope), so the line now says that.
- **3.8(f) generality.** It is stated for a real function on the finite subsets of any set Λ (the design: all subsets of a finite Λ), to match the Lean signature on `Finset ι`. The case 3.8(d) uses, Λ finite, is the design's statement. I added the Lean name and one Check: the split hypothesis at S = {λ}, T = ∅ forces c_λ ≥ −F(∅) ≥ 0. The Summary headline follows the same wording.
- **Conventions.** A bullet "Formal statements" says what `Suggested.lean` states. The Tau Ceti contract now reads "This roadmap uses no declaration of the pinned Tau Ceti", a claim about this roadmap only. `Finset.le_sum_of_subadditive` is listed with its file.

## Supplier citations resolved

The supplier texts read:
- SimultaneousArithmeticRealization: design, board branch `chris-x65/DESIGN-SimultaneousArithmeticRealization` at 2fb681d.
- SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPricesPartIII and SimultaneousFeasibilityOfPricesPartIV: accepted designs in this board checkout.
- SimultaneousArithmeticRealizationPartIII: fork branch `chris-x23/DESIGN-…PartIII` at 1063d8b.
- ActivationOfProjectedProducts: fork branch `chris-x64/DESIGN-…` at 103f10e.
- ActivationOfProjectedProductsPartII: fork branch `chris-x23/DESIGN-…PartII` at e5e36a7.
- SimultaneousFeasibilityOfPrices: fix-round head ccc271d.
- PressureLawsAndTaggedPackets (#7656), its Parts III (#8415), IV (#8422), V (#8425) and XI (#8338), and SimultaneousFeasibilityOfPricesPartII (#8496): at their PR heads.
- ChannelCoding and EntropyAndSourceCoding: on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9, 4.11 | yes | yes: environments; feet, p_τ; bids, known/live, (d)–(e); roots(s, d) foot of value d·Σe (4.9(b)), liveness (c), addition (d); H at a foot, (a)–(d) incl. the third clause of (b) | |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | yes | yes: (a) pairs of reads, (c) H₀, Hw, enlarging, equal entropies at feet known from each other | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads, tests, S ≤ T | |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII 4.13 | yes | yes: (c) the triangle for A@0 = A, τ good for A + z, x, x′ live at A | its Downstream consumers names this instance |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | yes | yes: (c) data processing along a homomorphism, G@0 ≤ A + x ≤ G@0, y live at A, a bid of A + x@(−1) + (φ∘x)@0 | its Downstream consumers names this instance |
| 1.2 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9 | yes | yes: dial inequalities (G^10000 ≤ N, N^10000 ≤ n ≤ H, …), stages, g(r), S(r) with vol = ρ·width, Pair(r), E(r) = n·#(r × rows)·W, Z = n·E | |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.3, 2.5, 3.9 | yes | yes: FullAt(p̄, 0) (1.1(c)); products, blocks, ranks (1.2(c)–(d)); lifts, glue, copies (2.3); piles (2.5); vol S(r) ≤ G² (3.9(d)) | |
| 1.2 | PressureLawsAndTaggedPacketsPartV §§1.1, 1.2 | yes | yes: prod = map(·, inl) + map(·, inr) (1.1(c)); StartsGE rank bound, injective maps (1.2(b)) | |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | yes | yes: vol of products adds (1.1(a)) | |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.5 | yes | yes: preorder and monotone ent (1.1(b)); copies additive, monotone, commuting with maps, ent(copy) = size·ent (2.3(c)); deck(copy) ≤ copy(deck), e kept, ht not raised (2.5(c)) | |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5, 1.6 | yes | yes: H, dust, fee; rolls with a fair bit | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3 | yes | yes: residual, flight, credit cap, traffic, desk of a ready reel; 2.3(a) Grading from traffic with image, kernel, block from the factory | |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes: subadditivity, injective maps (1.2(b)) | |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | yes | yes: solo prices, ≥ 0 by (b) | |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.4 | yes | yes: cold-price comparisons for flights and factory outputs (2.4(c)) | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §§1.1, 1.2; SimultaneousArithmeticRealizationPartII 1.1 | yes | yes: map(x, 0) = 0; triangular law (1.2(d)); data processing for Full decks (1.2(c), last clause); defect (1.2(f)); 0 ≤ x and monotonicity | |
| 2.6 | SimultaneousArithmeticRealization 3.13 | yes | yes: tone (3.13(b)) | |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.4, 2.5; PressureLawsAndTaggedPacketsPartV §1.2; ActivationOfProjectedProductsPartII 1.1 | yes | yes | |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2, 2.3, 2.4, 2.5 | yes | yes: Π of decks as Σ of plants (1.2(c)); the family identity of merged desks (2.4(a)) | |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.6 | yes | yes: Hom, catalogs (1.1(e)); bundles with coords (1.4(b)); coupons, products with S summed, pads (1.6(b)) | |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | yes | yes: fee, H = M^(J^4), M ≤ 2^J | |
| 3.9 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9, 3.12, 3.13 | yes | yes: items with h, e (3.12(b)); lines, lift, tone, tuned (3.13(a)–(b)) | |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4, 2.5 | yes | yes: carry law under traffic (2.4(b)); copies (2.5(c)) | |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7, 3.13 | yes | yes: costumes monotone, passing along Carries under WAPI for a Galois field (2.7(c)); starters with ht ≤ h + 1/(4N), e ≥ e_A − 1/(4N), costumes (N^10/4, s^5/4) (3.13(a)); room ≤ N^10 for b ≤ 1, trim ≤ s^5 (3.13(b)) | |
| 3.9–3.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes: world rules (WAPI) | |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 | yes | yes | |
| 3.11 | SimultaneousArithmeticRealization 3.12 | yes | yes: demands with vol ≤ M_I and ≤ M_I noise keys in U ⊔ {none} (3.12(c)); scripts (3.12(d)) | |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3, 2.5 | yes | yes: common lifts (2.3(a)) | |
| 4.12 | ActivationOfProjectedProducts 1.1, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | yes | yes: traces with earnings (3.6(b)); seats, codes, fresh batches (5.12(c)–(d)); roster feet and H of f∘vec = ent_c(f)·D/Z (5.13(b)), one-desk rosters (5.13(c)) | |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1, 3.6 | yes | yes: roots(roots x, d) ≤ vec_x@d (3.6(e)) | |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | yes | yes: realizing stations with rate, tariff, spectator, height (a); onto the range (b); the bounds of (d) | |
| 4.12 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1, 1.2 | yes | yes: ent(mk(c, 0, p)) = ent_c(p) (1.2(a)) | |
| 4.13 | SimultaneousArithmeticRealization 2.8, 2.9, 3.12, 3.13 | yes | yes: lanes D ⊔ D and lines (3.13(a)); Pe, Ph (3.12(b)); lab(r), D/Z = 1/E(r) (2.9) | |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5, 3.6, 4.10, 4.12, 6.18 | yes | yes: tuned signals closed under products (4.10(b)); spring(a) open at vol a (4.12(a)); frames, tracks, H(x) ≤ vol a (6.18(a)); rolling (2.5(d)) | "open at κ" is rate κ and height 0 (ActivationOfProjectedProductsPartII §4.16(c)) |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4, 2.12 | yes | yes: types along cold descent (2.12(a)) | |
| 4.13 | ActivationOfProjectedProducts 5.12, 5.13; ActivationOfProjectedProductsPartII 2.6 | yes | yes: a function of type K on a station gives a typed signal at its seats (2.6(b)) | |
| 4.13 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: traffic | |

Prose-only citations also checked:
- PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(d).
- PressureLawsAndTaggedPackets §§2.3, 2.12.
- PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10.
- SimultaneousFeasibilityOfPrices §§3.12, 3.13, 4.17.
- SimultaneousFeasibilityOfPricesPartII §5.17.
- SimultaneousFeasibilityOfPricesPartIII §5.14, SimultaneousFeasibilityOfPricesPartIV §5.20.
- SimultaneousArithmeticRealization §§1.1(e), 3.13(c), 3.15(d).
- SimultaneousArithmeticRealizationPartII §§4.13, 5.14–5.17.
- SimultaneousArithmeticRealizationPartIII §3.16(b).
- ChannelCoding §1.4 (on main: "Memoryless use and tensorization").

SimultaneousArithmeticRealizationPartV has only a filed target; its ids (1.1–1.7, …, 5.24) are those of its triage, cited in prose only.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1)–(S3) | J = 10^6 as lower bound | G ≥ L^32 ≥ l^1024 ≥ J^1024; L ≤ G^(1/32) gives L² ≤ G^(1/16); 4L ≤ 2L² ≤ G ≤ M_I; H ≤ (2^J)^(J^4) = 2^(J^5); dust ≤ 1/G^64 ≤ 10^(−6), dust^k ≤ dust·10^(−6) ≤ dust/2 | true | none |
| (D1)–(D3) against SimultaneousArithmeticRealization §2.7 | its dial clauses | N ≤ n ≤ H ≤ H^10000 ≤ 1/s ≤ s^(−1000) ≤ zmin ≤ M; M ≥ 10^6 ≥ 4, so 4M² ≤ M³ ≤ M^(100000d) ≤ 1/ε; ε·N ≤ 1/(4N) ⇔ 4N²ε ≤ 1 | true | none |
| 1.1(d) | f = id; f = 0 | both sides H₀(s ∪ t, x + y); 0 ≤ H₀(s ∪ t, x + y) − H₀(s, x) + 0 | true | none |
| 1.1(d) via SimultaneousFeasibilityOfPricesPartIV §2.4(c) | (x, y) there = (x, −y), G = roots(t, 0) + tap(x, 0) | φ∘x − φ∘(−y) = f∘(x + y); x − (−y) = x + y; G@0 = G = A + x | gives (d) | none |
| 1.1(e) via SimultaneousFeasibilityOfPricesPartIII §4.13(c) | (x, x′, z) there = (−x, y, z) | x − x′ = −x − y; z − x = z + x; z − x′ = z − y; p(A + z@(−1)) = 0 − Σe = −H₀(s, z) | gives (e) | none |
| 1.1 Shannon comparison (changed wording) | ESC §1.4 at #8425 | second statement, B trivial, Y = x, X = y: H(f(x + y)) ≤ H(x + y) − H(x) + H(f(x)); triangle with (X, Y, Z) = (−x, z, y): H(x + y) ≤ H(z + x) + H(z − y) − H(z) | matches (d), (e) | id dropped (C02) |
| 1.1 Check, triangle at x = y = 0 | — | 0 ≤ 2·H₀(s, z) − H₀(s, z) = Σ_(ρ∈s) e(ρ) | true | none |
| 1.2(a), ends of a ramp | i = 0, 2N − 1 | rise = 10N, 5; reads of depth 10N·n and 5n | true for every N | none |
| 1.2(b) Check, units (changed wording) | one-point shard r | E(r) = n·2N·W, E(dbl r) = n·4N·W; e(stretch) = e/2 | true | "r = one" → "a one-point shard r" (N01) |
| 1.2(c) | G = 2, 10^6 | 2·4 = 8 = 2³; 2·10^12 ≤ 10^18 | 2G² ≤ G³ iff G ≥ 2 | none |
| 2.3(c), junk | scores unbounded above | sSup = 0 (`Real.sSup_of_not_bddAbove`); an unbounded set has a member > −δ | (c) holds without Rolling | none |
| 2.3(d) | vol src = H², 10N ≤ H | dust^8·10N·H² ≤ dust^8·H³ = dust^5 | true | none |
| 2.4(d), injectivity | f = g = 0, D ≠ 0 | deck left ≤ 0, deck right ≤ 0 force ent(deck x) = 0 | needed | none |
| 2.5(a) | c((p₁, p₂), β) = (p₁, p₂ − β) | c∘((f, g), g) = (f, 0) = inl∘f; c∘inl = id | true | none |
| 2.5 Checks | g = 0, κ = x; a = b = 0, f = g = id, κ = 0 | prod(a, b) + map(x, (f, 0)) = prod(a + map(x, f), b), slack δ(x) ≥ 0; ent(x) ≤ ent(x) + δ(x) | true | none |
| 2.6(d) arithmetic | H = 10^6 | 3dust^5 + dust^64 + 2L(dust^4 + v/G^100) ≤ dust/G + v/G^65: v-terms by 2L ≤ G^35; rest times GH: 3G/H^4 + G/H^63 + 2LG/H³ ≤ 3·10^(−18) + 10^(−372) + 2·10^(−6) ≤ 1 | true | none |
| 2.6(e) | — | GH·(dust^5 + dust^64) = G/H^4 + G/H^63 ≤ 2/H³ ≤ 1 | true | none |
| 2.7(d), pads | fair roll; roll {0, 1, 2} with bit 1 only at 0 | toll = (e + 0)/2, score = −ht ≤ 0; toll = e/3, score = −ht + L·e/3 > 0 for ht = 0 < e | fairness needed | none |
| 3.8(c), fees | Λ = ∅; #Λ = 1, 3 | fee(0)/G = dust/G > 0 = empty sum; dust + Σv/G^64 ≤ #Λ·dust + Σv/G^64 for #Λ ≥ 1 | "nonempty" needed | none |
| 3.8(f) (headline, changed generality) | d = 0 (S = ∅, {i}); step with T = S; Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4); infinite Λ | F(∅) ≤ 0 = empty sum; F({i}) ≤ a + c; Σ_T + Σ_(S∖T) + Σ_S c = Σ_S(a + (d + 2)c); 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 1 ≤ 1 + 0 + 1; at d = 1: 4 ≤ 4, depth factor 1 gives 2 < 4; for infinite Λ only finite S enter, same induction | true, sharp | finite subsets of any Λ |
| 3.8(f), sign of c (new Check) | S = {λ}, T = ∅ and T = S | F({λ}) ≤ F(∅) + F({λ}) + c_λ ⇔ c_λ ≥ −F(∅) ≥ 0 | c ≥ 0 forced | Check added |
| 3.8(f) against Mathlib | F(S) = f(Σ_S g), c = 0 | split: f(Σ_S g) ≤ f(Σ_T g) + f(Σ_(S∖T) g); singleton a = f(g_λ) | `Finset.le_sum_of_subadditive` | none |
| 3.8(e) (headline) | Λ = ∅; Λ nonempty | score ≤ −ht ≤ 0; (J^5 + 1)/G ≤ 2J^5/J^1024 ≤ 1/2, so (J^5 + 1)fee/G + dust^5 ≤ dust/2 + v/(2G^64) + dust/2 ≤ fee(v) | true | none |
| 3.9(c), starter | N = 10^6 | 1/(4N) + 1/(4N) + εN ≤ 3/(4N) = 7.5·10^(−7); + ε^16 ≤ 1/N; b_p + ε^16 ≤ 1/N + ε^16 ≤ 1 | true | none |
| 3.9(e) | e(x_q) > e(x_p) + ε^8 | e(x_q) ≤ vol Pair ≤ G³ ≤ N; loss(q) − loss(p) < ε^16 − ε^9, top gives ≥ −ε^16, so 1 < 2ε^7 ≤ 2·10^(−42) | contradiction | none |
| 3.10(e) | scope of size M_I | toll(nil) ≤ #I·M_I ≤ M_I²; 2L·M_I² ≤ M_I³/2; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴ | true | none |
| 3.10 Check, bill with no piles (changed wording) | I = ∅ | toll(nil) = 0, so the route of (e) gives award ≥ −dust^5; also merit(nil) = 0 gives award ≥ 0 | true | N02 |
| 3.10(d) (headline) | Λ a point | score ≤ award + dust^5 ≤ S(d) + fee(v), dust^5 ≤ fee(v) | agrees with 2.3(d) | none |
| 3.11(a) | bill of a demand | vol src, vol dst ≤ M_I, ≤ M_I noise keys, vol Pair(r) ≤ G³ ≤ M_I | in scope | none |
| 4.12 (contexts renamed) | — | c × c′ in (a); d only a depth in (a) | letters only | N01 |
| 4.12(b) Check | one seat, D/Z = 1, rate log 3 | H₀ = ent(deck) = e = log 3 ≈ 1.098612 (rate = e·D/Z, ActivationOfProjectedProductsPartII §4.16(c)) | true | none |
| 4.13(a), (g) (headline) | Rolling = traffic ∧ cap (SimultaneousArithmeticRealizationPartII §2.5(d)); cap from tracks H ≤ vol (its §6.18(a)) | the cap holds for every theater, so Rolling ⇔ traffic | true | Needs gains PressureLawsAndTaggedPacketsPartIV §2.2 |
| 4.13(b), (f) Checks | fountain, twin; pages | e(twin) = vol S = vol Pair/2; #slots(Pair) = 2·#stock slots·#D = #stock slots·#(D ⊔ D) | true | none |
| Needs additions | 3.9–3.11 statements | WAPI occurs in 3.9(a), 3.10(a), (c), (d), 3.11(b)–(d); Pe, Ph in 4.13(a); traffic in 4.13(g) | each item named by its statement | added |

Context and generality of the Lean statement: `#check @TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV.le_sum_of_dyadic_split` in a scratch file elaborates to `∀ {ι : Type u_1} [DecidableEq ι] (F : Finset ι → ℝ) (a c : ι → ℝ), F ∅ ≤ 0 → (∀ i, F {i} ≤ a i + c i) → (∀ S, S.Nonempty → ∀ T ⊆ S, F S ≤ F T + F (S \ T) + ∑ i ∈ S, c i) → ∀ (d : ℕ) (S : Finset ι), S.card ≤ 2 ^ d → F S ≤ ∑ i ∈ S, (a i + (↑d + 1) * c i)`. This is the README's 3.8(f) with every hypothesis. There is no section `variable`, and `DecidableEq` is needed for `S \ T` and `{i}`. The check required no change.

## Suggested.lean: elaboration

Command: `lake env lean <Suggested.lean>` from the content checkout. The first run, with `import Mathlib.Data.Real.Basic`, warned that the module is deprecated in favour of `Mathlib.Basic.Real.Basic`. I replaced the import, took the header from `#min_imports` (`Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Basic.Real.Basic`, `Mathlib.Data.Finset.Card`), removed that line and re-elaborated. Final outcome: exactly **1** warning, `declaration uses 'sorry'` (line 57), and no other message. The file has no `set_option`, no sorry'd data and no Tau Ceti import. The worker's folder scans (`gates.scan_folder`: set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids) all give 0.

## Dependency check

```
depcheck: 122 roadmaps, 549 edges, 0 problem(s)
```

That is the final run on the finished README. An earlier run on the same Needs lines gave `119 roadmaps, 552 edges, 0 problem(s)`; the counts moved because the content tree and the open pull requests changed between the runs. No UPWARD or CYCLE line in either. Against the tree of that earlier run, the design README with signed citations gave `124 roadmaps, 568 edges, 0 problem(s)`. The difference is five suppliers that are in no merge order and not on main: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII. In the signed form the check counted them as nodes it cannot place; in the bare form it does not read them. Neither form lets it check their placement. The clone test above shows that the content repository's own reader gives identical edges for both forms.

**For the intake (merge order).** Those five suppliers come before this roadmap in the family's chain but are absent from `merge-order/ORDER.txt`. This roadmap sits at line 602, after SimultaneousArithmeticRealizationPartII. When their designs are accepted, they must be inserted before it. The same holds for SimultaneousArithmeticRealizationPartII and SimultaneousFeasibilityOfPricesPartIII, whose accepted designs cite the same parts. The README cannot repair this.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 1eaf83df7f8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

For comparison, the design README gave 74 `UNRESOLVED` lines, all of the form "no roadmap has that name", for the eight board-only suppliers.

`roadmaps resolve` on the new README lists nine leads. All are board-only suppliers (the eight above, plus SimultaneousArithmeticRealizationPartV in prose), and each is resolved in the table above. No Lean name was found missing.

## Ownership against open pull requests and overlaps

The open roadmap pull requests were searched by object (Duplication sweep). The overlaps of `scratch/overlaps.md`:
- no other open pull request changes this roadmap, and none drops an id it cites;
- the two open revisions defining EntropyAndSourceCoding §1.4 differently are no longer a dependency, because the id is no longer cited (C02);
- the closest open roadmaps (ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartII, PressureLawsAndTaggedPacketsPartIV, PartXI and PartXII) own other objects: scores of facets, the inventory theorem, kits and Grading, other receipts and stains, the gate.

`Suggested.lean`'s declaration name is not a name of OAI26lib, whose induction is `Receipt.Series.depth`, nor of any roadmap I could read.

## Sources

`sources.toml` is unchanged. I checked OAI26TSF against its cached extraction: §9.1 and Definitions 9.1–9.3 on p. 227 (OAI26TSF line 11304, after the page-227 marker at 11290); Definition 9.4, Example 9.5 and Theorem 9.6 on p. 228 (lines 11341, 11353, 11361); the two passages on p. 230 (lines 11431, 11466); Lemma 9.7 on p. 231 (line 11498); the proof of Theorem 9.6 from p. 233 (line 11621); Theorem 9.27 on p. 260 (line 12961). The running head "Finiteness of Tate–Shafarevich groups 227" matches the marker. No new source was fetched, and `needs-references.toml` is not written. The only references are the manuscript and its formal library (both machine-written). Every statement of 1.1–4.13 is the collection's own notion and new with it, except 3.8(f) and 4.13(g), which are written here, and the Mathlib facts cited by name. No classical theorem is cited to them alone: the Shannon counterparts are comparisons with roadmaps, and the fair-bit and supremum facts are Mathlib's or SimultaneousFeasibilityOfPrices'.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (opening) | Summary; Conventions "Sources and status", "The family…"; Scope and ownership (the chain) | reworded. Filed family ids follow the texts to their ids: PL-I §2(a) → PressureLawsAndTaggedPackets §1.6, PL-I §4 → §2.1, PressureLawsAndTaggedPacketsPartIII §7 → §3.7 and §9(d) → §4.9(d), PL-IV §§2–3 → §§2.2, 2.3, PL-V §§1–2 → §§1.1, 1.2, SimultaneousFeasibilityOfPricesPartIV §20 → §5.20, SimultaneousFeasibilityOfPrices §§12(e), 13 → §§3.12(e), 3.13, Parts I–III and V by the family's numbers as minor ids |
| Deep terms and hypotheses | Conventions "What carries depth" | same: WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)); Rolling and Social open; K Galois |
| What the statuses mean | Conventions "Sources and status" | same (T1, T2; every statement of §§1–13 has a closed-term declaration) |
| Owned elsewhere | Scope and ownership "It leaves"; Exact supplier contracts | reworded, ids as above |
| Notation and conventions | Conventions "Scales", "Notation", "Letters", "Words with other meanings" | reworded (seeds θ for i, η for the slack; letters listed, N01) |
| §1 | 1.1 | reworded (letters only) |
| §2 | 1.2 | reworded |
| §3 | 2.3 | reworded (seeds θ) |
| §4 | 2.4 | reworded |
| §5 | 2.5 | same |
| §6 | 2.6 | reworded (slack η) |
| §7 | 2.7 | reworded |
| §8 | 3.8(a)–(e) | reworded; (f) added beside it, (d) said to follow from (f) |
| §9 | 3.9 | reworded (the Lean's unused Rolling in (c) noted at the Locators) |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded (J the set of demands, as SimultaneousArithmeticRealization §3.12(d)) |
| §12 | 4.12 | reworded (contexts c, c′) |
| §13 | 4.13(a)–(f) | reworded; (g) added |
| §14 | Comparison with the manuscript | reworded, one line each, items 1–6 |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | same keys; EntropyAndSourceCoding is cited by the subject of its section, without an id (C02) |

## Beyond the filed text

- 3.8(f), dyadic splitting, written here, and its Lean statement.
- 4.13(g), rolling is traffic.
- The routes of 1.1(d) and (e) through SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c).
- The supplier subsection for PressureLawsAndTaggedPacketsPartIII.
- PressureLawsAndTaggedPackets §2.1 on the Needs of 3.9–3.11, and the other completed Needs items.
- The Checks and worked examples, among them the new Check on the sign of c in 3.8.
- The "Formal statements" convention.

## Doubts about the filed text

None. I found no filed statement false or unstatable in the README's terms. The filed library locators are the collection's (read by the design and its reviews at commit 25d68c0). This package changed no statement of §§1–13.
