# Report: PORT-SimultaneousFeasibilityOfPrices

## Result

- **Branch:** `roadmap/simultaneous-feasibility-of-prices`. **Head commit:** `4f70ccd77` ("SimultaneousFeasibilityOfPrices: roadmap (README, Suggested.lean, metadata)"). Its parent is `76bb5b065`, the commit that applies the supplier addition (ConvexAnalysisAndDuality §1.5). That commit sits on `origin/main` (`eb438f84d`).
- **Files:**
  - `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/README.md` (699 lines)
  - `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/Suggested.lean` (112 lines)
  - `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/metadata.toml` (`topic = "math.NT"`, `core = true`)
  - Outside the folder, only the supplier addition from the parent commit is present: `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` (+55) and `Suggested.lean` (+18).
- **Build:** `lake build TauCetiRoadmap.SimultaneousFeasibilityOfPrices.Suggested`. Outcome line: `Build completed successfully (2060 jobs).` It gives **2 warnings**, both `declaration uses 'sorry'` (lines 86 and 104), and no other message.
- **Gate summary line:** `gate SimultaneousFeasibilityOfPrices: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. The gate added this note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)`.

## Draft pull request body

The source collection proves three results through the same route: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Each of these formal proofs uses a realization theorem, planned as SimultaneousArithmeticRealizationPartV. Its hypothesis is the inventory theorem of SimultaneousFeasibilityOfPricesPartII, which it applies to the wallet bank of a ready expedition built in SimultaneousFeasibilityOfPricesPartIV. This roadmap is the first of the four parts of SimultaneousFeasibilityOfPrices, and it sets up the objects in which both statements are made:
- grids and shapes (finite sets of coloured slots, with signals valued in ℤ/m), with the counting of slots by colour;
- tokens built by forks;
- tables, which are arbitrary real functions on queries carrying the tests of PressureLawsAndTaggedPackets, with their laws and the stitching of tests;
- bundles and their prices, scales, coupons and palettes;
- the inventory contract;
- wallets, with their twelve laws, and wallet banks.

It then proves the first steps toward the inventory theorem:
- the contract reduces to finite books;
- an unsolved book carries a threat: a play whose payoff beats its height debt by its bulk over G², for every quoted table and every capped height function. The threat comes from separating the convex set of excess vectors from the open negative orthant by a probability vector. This separation is a general statement that this pull request adds to ConvexAnalysisAndDuality as §1.5, *Alternatives for convex sets*, together with its strict form for compact sets;
- the price lemmas at a sound wallet, ending in the bound on the discrepancy through an execution.

`Suggested.lean` states the two counting theorems. The other headlines are statements about tables, and they cannot be stated against the pinned libraries, which do not have the tests of PressureLawsAndTaggedPackets.

## Dependencies that are still pull requests

- PressureLawsAndTaggedPackets (§1.6: reads, tests, Can, the order on tests).
- PressureLawsAndTaggedPacketsPartIV (§1.1(o): the calculus of the order on tests).

ConvexAnalysisAndDuality is on main, and §1.5 is added by this branch's parent commit. The Summary names ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, both open pull requests, as end goals; they are not suppliers. No section cites them.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfied the form:
- two headline theorems: `Shape.card_cell_le_of_injective` and `card_colour_le_of_injective`;
- the two simple definitions they need: the structure `Shape` and `colourProj`;
- no sorry'd data, no padding, no `set_option`, no `variable` block.

The module docstring names the three headlines that cannot be stated at the pins (4.14(d), 4.17(d), 5.20(d)) and says what each lacks. The changes are:
- `coord_smul` is broken after its binders (review N02, 102 → 2 lines under 100);
- one docstring line is wrapped below 100 characters;
- the docstring sentence on 4.16 now cites the supplier by its id: "the first headline of ConvexAnalysisAndDuality §1.5 … (`exists_simplex_dotProduct_nonneg` there)".

The imports are unchanged:
- `Mathlib.Algebra.Module.LinearMap.Defs`
- `Mathlib.Algebra.Ring.Pi`
- `Mathlib.Data.ZMod.Defs`
- `Mathlib.SetTheory.Cardinal.Finite`

`#min_imports` reports "Imports are minimal, but can be normalized", meaning `Mathlib.Data.ZMod.Defs` is implied by the others. I kept it because the file uses `ZMod`, and an extra module of this kind is allowed.

**Signature check.** I appended `#check @` for all four declarations to the file temporarily, together with `#min_imports`. I elaborated it once with the build command and then restored the file. Each elaborated type agrees with its README statement:
- `Shape` (1.1(a)): `Fintype` slots, `cell`, `AddCommGroup` and `Module (C → ℤ)` signals, `coord : Sig ≃+ (Slot → ZMod m)`, `coord_smul`.
- `Shape.card_cell_le_of_injective` (1.1(b)): `1 < m`, `f : α.Sig →ₗ[C → ℤ] β.Sig`, injectivity, for every `c`.
- `colourProj` (e_c of 1.1(f)).
- `card_colour_le_of_injective` (1.1(f)): `[DecidableEq C] [Finite S] [Finite S']`, `[∀ c, Zero (A c)] [∀ c, Finite (A c)] [∀ c, Nontrivial (A c)]`, injectivity, commutation with `colourProj`.

No binder is lost. The README states that the type of colours is arbitrary in the Lean. Nothing changed.

## Supplier replacements and duplication removals

- **Supplier replacements:** none. No statement of the package is provided by Mathlib, the pinned Tau Ceti or another roadmap.
  - The library near-match leads (Loogle) return only generic `Nat.card` lemmas; LeanSearch returned HTTP 500.
  - A grep of the pinned Mathlib and Tau Ceti for a colour-wise counting of injective maps finds nothing.
  - Every Mathlib name in the README exists at the pin. I grepped each one, including `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul` (generated by `to_additive` in Mathlib/Algebra/Order/BigOperators/Group/Finset.lean) and `pow_le_pow_right₀` (used under that name across Mathlib).
- **Duplication removals:** none. I swept by object over main and the open roadmap pull requests at their heads, using `roadmaps grep`:
  - Stitching of tests: stated only here (1.21) and in the Layer 0 of SimultaneousFeasibilityOfPricesPartII (0.21). That Layer 0 is later in the merge order, and it says each of its sections belongs here. ActivationOfProjectedProductsPartV only cites stitching, and the hits in RankGapsOnThickCrossesPartII and the others are unrelated uses of the word.
  - The wallet bank and the inventory contract: only the four parts of this family and SimultaneousArithmeticRealizationPartII and PartIV, which cite them.
  - The open negative orthant: only #8496's copy of ConvexAnalysisAndDuality §1.5 (below).
  - `card_cell_le_of_injective`, `colourProj`, `card_colour_le_of_injective`: no match on main or in any open roadmap pull request.
- **Ownership against open pull requests** was checked against the files the brief gives, both the 118 sibling checkouts and `roadmaps grep` over all open heads. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap.

## Review remarks applied (REV-PKG, accepted)

- **C01** (two adders of ConvexAnalysisAndDuality §1.5): no edit asked; see Unresolved.
- **C02** (roadmaps named in the present tense that are only board targets): applied. I rechecked each name:
  - SimultaneousArithmeticRealization (Parts I, III and V), GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, VerticalFluxReductionPartII, SimultaneousNearMinimizers and ActivationOfProjectedProducts are on neither main nor an open pull request. Each has a board package whose filed text names this roadmap.
  - These are now "the planned roadmap …" / "are to use" in the Summary's second sentence, in Downstream consumers, in the stitching paragraph of Scope and ownership, and in the Conventions bullet *Two banks*.
  - SimultaneousArithmeticRealizationPartII and PartIV are open pull requests. Their bullet now says what they use (grids, shapes, scales, rolls and coupons; Part II through Part II's Layer 0), which I checked at their heads.
- **C03** (the `sources.toml` locator omits LEX/Stitch): not applicable to the port. The roadmap folder carries no manifest (no folder on main has a `sources.toml`), and the README's References and Locators already name LEX/Stitch.
- **C04** (`AddCommGroup` binder): already applied in the package (`[∀ c, Zero (A c)]`, README "a finite set with a marked element 0").
- **N01** (4.16 needs line): applied. It now reads `*Needs:* ConvexAnalysisAndDuality §1.5.` The section check resolves it against the applied addition: 0 findings.
- **N02** (line over 100 characters): applied.

## Fixes from the upstream-reviewer read

- **Labels the cited section does not carry.** The README called the two results of ConvexAnalysisAndDuality §1.5 "statement (1)" and "statement (2)". The section as applied gives them no numbers: they are its two bold headlines, *Separation from the open negative orthant* and *Strict separation from the closed negative orthant*. These references now read "the first headline" and "the second headline" with the headline's name, in 4.16 (statement and route), the Layer 4 introduction, Downstream consumers, Scope and ownership, the supplier contract and the Lean docstring.
- **Process narrative.** "A section this roadmap adds (at the end of that roadmap's Layer 1)" would be narrative after the merge. It is now a plain citation of ConvexAnalysisAndDuality §1.5, and the supplier contract calls it "the last section of its Layer 1". 4.16's status now says "the route of ConvexAnalysisAndDuality §1.5 is complete from Mathlib", because "T1" is this roadmap's own status word and the supplier does not use it.
- **Summary.**
  - The second sentence names the planned SimultaneousArithmeticRealizationPartV (C02).
  - "If every book of P is solved" is now "solved for E", since Solved depends on the extra.
  - "G² times the errors" is now "G² times the sum of the errors".
  - The neighbour sentence on ConvexAnalysisAndDuality is now in the supplier direction ("supplies the separation … which produces the threat").
  - The counting bullet was tightened, and the objects paragraph lost one parenthesis.
  - No claim was added. The Summary is 595 words, as in the accepted package. It is above the guide's "about 500", and I kept it because the remaining words are the headline hypotheses.
- No statement, hypothesis, Check, section id or clause letter changed. Parts III and IV cite 1.1(a), 1.5, 1.6(a)–(c), 1.7(c), (d), (h), 2.9(a), 3.11(a)–(d), 3.12(a)–(e), 3.13, 4.17(c) and 5.18(a), (b), (f) at their heads, and all of these stand.

## Unresolved

- **Two adders of ConvexAnalysisAndDuality §1.5.** This branch's parent commit adds `### 1.5 Alternatives for convex sets`. The open pull request of SimultaneousFeasibilityOfPricesPartII (#8496) and its board package add the same id with the same two statements. Whichever merges second renumbers its addition and its citations, or, since the statements coincide, drops its copy and cites the first. `overlaps.md` reads the item as "#8496 must merge first". That does not apply here: 4.16 cites the section this branch adds, and this roadmap (line 551 of the merge order) is earlier than Part II (line 606).
- **Two owners of stitching.** ActivationOfProjectedProducts now stands at line 550 of the merge order, directly above this roadmap. Its accepted design (a board design, not yet a package or a pull request) states stitching in its 2.3(d), for a test at a mode and an exact test, with the stitch inequality for kits. That design's Downstream consumers says this roadmap "is to use … stitching (2.3(d))".
  - This roadmap states stitching itself, for tests on any type, as 1.21. The accepted design moved it down from the filed citation "ActivationOfProjectedProducts Part I §3(d)" because that roadmap was not in the merge order at the time.
  - It cannot be cited now: ActivationOfProjectedProducts has no README on main or in an open pull request, so the section check would refuse the citation.
  - Since that roadmap is now earlier in the order, a maintainer should decide the single owner. One option: when it becomes a pull request, its 2.3(d) states the definition and the closure laws, and 1.21 here cites it, keeping only what that text lacks. The other: it cites this roadmap after reordering.
  - I changed nothing here. A port does not re-plan.
- **Part II's Layer 0** restates 19 sections of this roadmap (0.1–0.21). It says each belongs here, and Scope and ownership here records this roadmap as the owner. When the order settles, that Layer 0 becomes citations of these ids.
- `roadmaps resolve` checked against a newer main (`0df3b57`) than this worktree's `origin/main` (`eb438f84d`). It found no citation and no Lean name found nowhere.

## Checks

**Dependency check** (full output):

    depcheck: 131 roadmaps, 629 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (full output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against eb438f84defd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations resolver:** cross-roadmap citations found nowhere: none. Lean names found nowhere: none.

**Residue scan** of the README (process words, pull-request numbers, `gap:`, "must provide"): no hit. The one match is "an optional *source* key", which is mathematics (an option type).

**The applied addition** in ConvexAnalysisAndDuality is line for line the package's `additions/convex-set-alternatives.md` and `.lean`; I diffed them.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head 4300cfd | yes | ports, reads, tests, determination, Can, ≤ |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can, ≤, pull-backs |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head 9924448 | yes | clause (o): transitivity, 0 ≤ T, sum rule, shifts, exact(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as for 1.1 |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as for 1.1 |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 4.16 | ConvexAnalysisAndDuality §1.5 | yes, in this branch (applied addition) | yes | first headline: ι finite nonempty, s convex, disjoint from the open negative orthant ⇒ probability vector p with p ⬝ᵥ x ≥ 0 on s |

Compared-only pointers, checked at their present text:
- PressureLawsAndTaggedPackets §§1.7 and 1.8 (head 4300cfd);
- EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 (main);
- the section numbered 1.4 that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding (head of #8425);
- SimultaneousFeasibilityOfPricesPartII 2.7(e), 5.17(d) and (e) (head 2c424ca);
- SimultaneousFeasibilityOfPricesPartIII 2.6 and 4.13(c)–(d) (head cd8f9a2);
- SimultaneousFeasibilityOfPricesPartIV 5.20 (head 28c2280).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, a scale exists | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1 | exponents 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080 ≤ 2^30 = 1073741824; 10^6 ≤ J | holds | none |
| Conventions, no scale at J = 10^6 | M ≥ l^65536 ≥ J^65536 | 65536·log₂(10^6) = 1306235.3 > 10^6, so M > 2^J | holds | none |
| Conventions, fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, β = [t = 0], f = indicator of 1 | f(0) + f(1) both sides; 2·(1/3) = 2/3 ≠ 1 | witness and non-example correct | none |
| 1.1(b), `Shape.card_cell_le_of_injective` | m = 2, two slots of colour c into one; m = 1; C infinite | 2² = 4 > 2 signals, so no injection; m = 1: groups of order 1, zero map injective, 2 > 0; indicator of c exists in C → ℤ for any C | holds for m > 1 and any C | none |
| 1.1(f), `card_colour_le_of_injective` | A_c = {0}; identity of ℤ/2 from colour c to c′ ≠ c; F bijective | 1^2 = 1^1 yet 2 > 1; F∘e_c = F ≠ 0 = e_c∘F; F⁻¹(e_c y) = e_c(F⁻¹ y) | hypotheses all needed; bijective clause holds | none |
| 1.2(b), depth and Fits | fork with n = 0; two arguments of depth 1 | children depth 1 + max ∅ = 1, volume 0; depth 2, the variant 1 + Σ gives 3 | Checks correct | none |
| 1.21, depths add | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | non-constant generators have depth ≤ a + b; the property "determines no non-constant map above a + b" passes to sums and to smaller tests | ex(a + b, id) stitched, ex(a + b + 1, id) not | none |
| 1.3, cold scaling at k = 0 | reveals(0) + (t retimed by 0) against reveals(0) | each ≤ the other, so p = 0 by Invariant and the zero law | the scaling law adds nothing at k = 0 | none |
| 1.4, rebate as a flow rebate | LocalCore, B ≥ 0 | p(c, none, 0, ex(B, g)) = B·p(c, none, 0, ex(1, g)) = B·ent(g) by cold scaling | comparison holds | none |
| 1.5, H = R^J | M = J = 2 (exponent check) | T = 4, F = 16, R = 256, R² = 65536 = 2^16 = M^(J^4) | holds | none |
| 1.7, empty set of tickets; idle trade | zero table, h = 0; reset(nil, nil) | zero table blanket iff \|rate(a)\| ≤ 1/M for every slot a; payout 1, payoff −2L·diff(nil, nil), slack(0) = 1/M | Checks correct | none |
| 2.8(d), volumes of trades | good lot of M tokens of volume ≤ M | Σ vol ≤ M·M = M²; split output 2 ≤ M | holds | none |
| 2.10(b), clamp | Clamp(x, a) | reveals(−a, …) ≤ scene(x) since x.s_i ≥ −a; scene(x) ≤ reveals(a, …) since every read has depth ≤ a | holds | none |
| 2.10, unmixing without the second condition | f(u) = u₁, h = id, a > 0 | separating generators have depth ≤ 0 + (−a) < 0; target reads sym_d at 0 | not stitched, as the Check says | none |
| 3.12, loss on additive tables | cold(copies(A, n)) = n·c | (n − 2)c + 2c − nc = 0 | loss 0 | none |
| 3.12, kernel rate | kernel and image at w | (wr − proj) + proj = wr | holds | none |
| 4.14(c) | d = 0; d → d + 1 with n ≤ M arguments; at most T tokens | 1 = (M²)^0; n(M²)^d + 2 ≤ M²(M²)^d since M·X + 2 ≤ M²X at M = 2, X = 1 (4 ≤ 4); T·(M²)^J = T·T² = T³ | holds | none |
| 4.14(d) | s of M tickets | tokens ≤ M·M^5 = M^6 ≤ T = M^J; trades ≤ M + 1 ≤ M² | holds | none |
| 4.15(b) | M = 2 | #atoms ≤ M² + M·M = 8 ≤ M³ = 8 | holds (tight at M = 2) | none |
| 4.16 (CAD §1.5, first headline) | {(−1, 0)}; {(−2, 1), (1, −2)}, grid p₁ = k/1000; ι empty | p = (0, 1) gives 0 and max of −p₁ is 0; no feasible p on the grid (p₂ ≥ 2p₁ ≥ 4p₂); empty sum 0 ≠ 1 | holds; convexity and ι ≠ ∅ needed | none |
| CAD §1.5, second headline | segment (2, −1)–(−1, 2) at 301 points | meets the closed orthant at 0 points; p = (a, 1 − a) strict exactly for a ∈ [101/300, 199/300] on the grid, i.e. 1/3 < a < 2/3 | Check correct | none |
| 4.17(a) bounds | Blanket and Cap | reset ≤ L(2M^20 + 2M^21) ≤ 4M^22; rebate ≤ M·2M^21; cash ≤ M^22 + 2M^21 + M^5; Σ_l h ≤ M·G³M ≤ M³; excess ≥ −M^24 − M³ − 1 − M² | each ≤ the stated power; excess ≥ −M^30 | none |
| 4.17(c) | play, T = M^J | bulk ≥ T/M = M^(J−1) ≥ 1; bulk ≤ 2TM² + 2T ≤ T² since 2M² + 2 ≤ M^J | holds | none |
| 4.17(d)(ii) rounding | (1/3, 2/3), T = 3; (1/2, 1/2), T = 3 | ceilings (1, 2), total 3; (2, 2), total 4 ≤ T + 2; loss per trade < M^30, total < M²·M^30 | holds | none |
| 4.17(d)(iii) margin | M = 2, J = 34; a basket of count M^32 | M^33/2 = 2^32 ≥ M^32; (count/M)(1 − 1/G²) < M^31 < M^32 | count ≥ T needed, as the Check says | none |
| 5.18(c) starts | a = −1, 0, 3 | −r ± ε at a = −1 (error with \|a\|); 0 at a = 0; 3r ± 3ε by cold scaling with k = 3 | holds | none |
| 5.18(d) taps | any real a | 0 = fare(v, 0) ≤ fare(v, tap) ≤ fare(v, 0) + fare(none, tap) | holds for every a | none |
| 5.19(b) lower bound | f constant, a = 1 | 0 ≤ 0 + diff − wr(y) + we(y) | wr(y) − we(y) ≤ diff(x, y) | none |
| 5.20(b) | delta and rebates | 2·diff ≥ wr x + wr y − we x − we y gives delta ≥ 9(we x + we y); rebate(y) − rebate(x) ≤ Σ wt·B·(2diff − wr x − wr y + we x + we y) ≤ l·l·delta | holds | none |
| 5.20(d), Summary headline | G = 4, 5, 11, 12, 10^6 | coefficients (G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G): (8, 18, −2, −32), (15, 25, 5, −35), (99, 109, 89, −11), (120, 130, 110, 0), all positive at 10^6; wr terms cancel exactly | holds for G ≥ 12; every scale has G ≥ 10^6 | none |
| 5.20, Shannon comparison | φ = id, φ = 0; X = Y a fair bit | gives H(X) ≤ H(X − Y) and H(Y) ≤ H(X − Y); H(X − X) = 0 < log 2 | holds; independence needed | none |
| Summary, four headlines | against 4.14(d), 4.17(c)–(d)(iii), 5.20(d), 1.1(b) and (f) | same hypotheses; "solved for E" and "sum of the errors" made explicit | agree | reworded |

**Context:** `Suggested.lean` has no `variable` or `include`. Every binder is in its declaration (see the signature check).

**Generality:** the Lean of 1.1 holds for any type of colours, and the README says so.

**Vacuity:** both theorems are about `Shape` or `colourProj`, and the examples above use every hypothesis.

## Filed text

| Filed section | Where in the roadmap | Outcome |
| --- | --- | --- |
| Scope paragraphs, "Two banks", statuses, "Owned elsewhere", notation | Summary, How to read the build, Conventions, Scope and ownership | reworded; PressureLawsAndTaggedPackets §2(a) is cited as §1.6 and PressureLawsAndTaggedPacketsPartIV §1 as §1.1(o), following those texts to their present ids; "ConvexAnalysisAndDuality §1.4 (addition in §16)" is cited as ConvexAnalysisAndDuality §1.5, the new section placed after §1.4 |
| §1 Grids, shapes, contexts, clocks, tables, catalogues | 1.1(a)–(e) | reworded; (b) also stated in Lean |
| §2 Tokens and forks | 1.2 | reworded |
| §3 Laws on tables | 1.3 | reworded; its citation of ActivationOfProjectedProducts Part I §3(d) for stitching is carried as 1.21, moved down at the design stage (see Unresolved) |
| §4 Blocks and bundles | 1.4 | reworded |
| §5 The tower of scales | 1.5 | reworded |
| §6 Rolls, coupons, palettes | 1.6 | reworded |
| §7 The inventory contract | 1.7 | reworded |
| §8 Slot lists, bags and sums | 2.8 | reworded |
| §9 Same blocks, piles, reindexings | 2.9 | reworded |
| §10 Tapes, scenes, clamps, data processing | 2.10 | reworded; the stitching citation is 1.21 |
| §11 Stamps, ports, wallets, availability, moves | 3.11 | reworded |
| §12 Production, execution, the wallet laws, wallet banks | 3.12 | reworded |
| §13 The inventory theorem, recalled | 3.13 | reworded; recalled without a status, as filed |
| §14 Cabinets, books, reduction to books | 4.14 | reworded |
| §15 Probes and atoms | 4.15 | reworded |
| §16 Separation from the open negative orthant, with its addition | 4.16; the addition as ConvexAnalysisAndDuality §1.5 | same statement; cited: ConvexAnalysisAndDuality §1.5, first headline. The cited statement is the filed one with "s ⊆ ℝ^ι" as a subset of `ι → ℝ` and "no point all of whose coordinates are < 0" as disjointness from `{x | ∀ i, x i < 0}`. The addition carries both filed statements, both routes and the filed Check; the port now cites it by id and calls the statements headlines, as the supplier does |
| §17 Excess, blending, the threat of an unsolved book | 4.17 | reworded |
| §18 Subadditivity, starts, rates, marginal bounds | 5.18 | reworded |
| §19 Substitution | 5.19 | reworded |
| §20 Discrepancy and risk | 5.20 | reworded |
| Why it matters (end goal) | Summary, first two sentences; draft pull request body | reworded; the three end goals with their roadmaps, reached through the planned SimultaneousArithmeticRealizationPartV, the inventory theorem of SimultaneousFeasibilityOfPricesPartII and the bank of SimultaneousFeasibilityOfPricesPartIV |

No `corrected:` row exists in the package's reports, and no filed statement is NOT CARRIED.

## Beyond the filed text

- The "planned" qualifiers on the board-only roadmaps (C02). The present-tense description of SimultaneousArithmeticRealizationPartII and PartIV, checked at their heads.
- "Solved for E" and "the sum of the errors" in the Summary's headlines (wording only).
- From the package, unchanged in substance:
  - 1.1(f) and its Lean statement;
  - `Shape`, `colourProj`, `Shape.card_cell_le_of_injective`;
  - the Checks the design and package added;
  - the Shannon route in 5.20 with the Tao10 citations;
  - `## How to read the build` and the Conventions bullet *Formal statements*;
  - the supplier unit's extra Checks (ι nonempty, the strict form on a segment, compactness).

## Doubts about the filed text

- No new doubt. Two notes carried from the package reports:
  - "Proved in the collection's Lean development" rests on reading OAI26lib at commit 25d68c0 as text; I did not open it again for the port.
  - Filed §17(c)'s "its pools have ≤ 2T trades" is stated for each of the three slot lists. That is the meaning of the source's bound, and it was settled at FIX-RT round 2.
- The filed citation of stitching (ActivationOfProjectedProducts Part I §3(d)) now points at a roadmap that stands just above this one in the merge order but has no citable text yet (Unresolved).

## Suspicious passages

None found in the inputs.


Pull request: #8975 (roadmap/simultaneous-feasibility-of-prices at 4f70ccd)
