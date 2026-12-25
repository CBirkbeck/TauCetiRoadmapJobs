<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45183#issuecomment-8064320942 -->
Red team round 1 pass b (claude) of a8148fb

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (OAI26TSF Definitions 9.8, 9.11, 9.17, 9.18, 9.21, 9.23, Theorem 9.9, Q6, H3–H5; the docstrings of OAI26lib Scale, Laws, Stitch, Bank, Sep, Shape; Tao10 (12) and Lemma 2.1), none shared beyond four consecutive words; largest share OAI26lib, 61 of 83 locators; contents compared with OAI26lib's file tree: 16 sections each correspond to one to three files, in the order of the library's import chain, which the *Needs:* lines force (each section needs earlier ones) and the filed text fixes; independent.

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI, 2026, used there toward finiteness of Tate–Shafarevich groups; 5.20 compares the discrepancy with the Ruzsa distance of Tao, 2010; 4.16 is a Gordan-type alternative. Rests on the README and on OAI26TSF Section 9.2–9.3 and Tao10, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met by it for OAI26TSF and OAI26lib (openai/math, unrefereed, read). Field: mathematics. No cited author matches the pull request's author. 1.1(f) and the separation of 4.16 are elementary statements proved from Mathlib in the text, carried by neither development.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and three format notes, none blocking. Every line of `packages/SimultaneousFeasibilityOfPrices/README.md` (699 lines), of `Suggested.lean` (110 lines) and of the supplier unit `additions/convex-set-alternatives.md` with its `.lean` was read. No Lean was run in this pass: the elaborated types of the four declarations were read from the worker's signature listing and compared with the README by hand.

## C01 — The *Needs:* line of 4.16 cites a whole layer of ConvexAnalysisAndDuality, while every other mention cites §1.5

A reader who follows the *Needs:* line of 4.16 (line 495) is sent to "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds)", whereas the Layer 4 introduction (line 441), the route and status of 4.16 (lines 493, 499), the Dependencies paragraph (line 545), Scope (line 659) and the supplier contract (line 688) all say `ConvexAnalysisAndDuality §1.5`. One section is used, and the unit carries the id 1.5 (`additions.json`; the supplier's Layer 1 on main ends with `### 1.4 Linear alternatives`, and no bare `§1.5` occurs in the supplier's README). Once the unit is applied to the supplier, the line should read `*Needs:* ConvexAnalysisAndDuality §1.5.`, as the Dependencies paragraph already does.

## C02 — In 1.1(f) the group structure of the alphabets is never used: a finite set with a marked point and at least two elements suffices

The statement asks that each A_c be "a finite abelian group with at least two elements" (line 70; `[∀ c, AddCommGroup (A c)]` in `card_colour_le_of_injective`), but the colour projection e_c needs only a zero (`colourProj` asks `[∀ c, Zero (A c)]`), and the route (line 77) counts the images of e_c, |A_c|^a ≤ |A_c|^b, without adding two signals; the statement itself says "no additivity is asked". An implementer is told a hypothesis that nothing consumes. Would the author either weaken the hypothesis to a zero element (README and Lean together), or add half a sentence saying that the group structure is kept only so that (b) is literally the case A_c = ℤ/m. The statement is true as it stands; nothing else changes.

## C03 — The padding Check of 1.6 says "for every t" and "half the time" in one clause

In the Check *Padding* (line 216), "For pad(α) and every t, test_t is the identity of α half the time on average and 0 otherwise" cannot be read literally: for a fixed t the map test_t is one map, the first projection of α × (empty shape) when β(t) = 1 and 0 when β(t) = 0 (1.6(b), line 204). What the Check means is the consequence of fairness: 2·E_t f(test_t) = f(first projection) + f(0) for every real function f of the map. Saying that in place of the clause makes the Check a computation.

## N01 — Two packages and one open pull request add the id 1.5 to ConvexAnalysisAndDuality

The open pull request of SimultaneousFeasibilityOfPricesPartII and its board package add `### 1.5 Alternatives for convex sets` to the same layer, with the same two statements (read at that head: its copy has no Lean declaration; the Checks differ). The second to merge renumbers its addition and its citations.

## N02 — The *Needs:* lines of 3.11 and 3.12 omit sections their statements use directly

3.11 uses tokens and the token catalog (1.2) and dust (1.5); 3.12 uses Invariant and LocalCore (1.3) and G, fee, H, M, L, B (1.5). Both are reached through 1.7, so no edge is missing from the order; listing them would let a reader see the direct uses.

## N03 — The Check of 1.4 uses 2.9(d) and 5.19(b), which stand later

The Check *Two occurrences in diff* (line 180) cites both inline; a word such as "(used by this Check only)" would mark the forward references as such. No cycle arises: neither 2.9 nor 5.19 uses the Check.

## Verified sound

**Declarations of `Suggested.lean` (4 read) and of the supplier unit (2 read).**

| Declaration | Context | README statement | Elaborated type agrees? | Truth as typed |
| --- | --- | --- | --- | --- |
| `Shape` (structure) | no `variable`; `C : Type*`, `m : ℕ`; fields `Slot`, `Fintype Slot`, `cell`, `Sig`, `AddCommGroup Sig`, `Module (C → ℤ) Sig`, `coord : Sig ≃+ (Slot → ZMod m)`, `coord_smul` | 1.1(a), without masses and Rep (the README says so, line 60) | yes | real body; the wrong model "r acts by r(c₀) for a fixed c₀" is excluded by `coord_smul` on a shape with two colours |
| `Shape.card_cell_le_of_injective` | `hm : 1 < m`, `f : α.Sig →ₗ[C → ℤ] β.Sig`, `hf`, `c` all in the signature | 1.1(b) | yes; C arbitrary in both | true: indicator of c fixes input(x), so an injection (ℤ/m)^a → (ℤ/m)^b, m^a ≤ m^b, a ≤ b |
| `colourProj` | `[DecidableEq C]`, `[∀ c, Zero (A c)]` in the signature | e_c of 1.1(f) | yes | real body |
| `card_colour_le_of_injective` | `Finite S`, `Finite S'`, `AddCommGroup`, `Finite`, `Nontrivial` of each `A c`, `hF`, `hcomm` in the signature | 1.1(f) | yes | true: F maps im e_c (|A_c|^a points) injectively into im e_c (|A_c|^b points) |
| `exists_simplex_dotProduct_nonneg` (unit) | `[Fintype ι] [Nonempty ι]`, `Convex ℝ s`, `Disjoint s {x | ∀ i, x i < 0}` | unit headline 1; README 4.16 | yes | true (route recomputed below) |
| `exists_simplex_dotProduct_pos` (unit) | `IsCompact K`, `Convex ℝ K`, `Disjoint K {x | ∀ i, x i ≤ 0}` | unit headline 2 | yes | true |

No `set_option`, no `lemma`, no sorry'd data, no `variable` block, imports are four Mathlib modules. Padding probe: neither theorem follows by one tactic or one library lemma (each needs the construction of an injection between function spaces and `Nat.card_fun`); `colourProj` is needed to state 1.1(f).

**Headline theorems (4).** Reduction to books (4.14(d)), the threat of an unsolved book (4.17(d)), discrepancy through an execution (5.20(d)): not statable at the pins, each named in the module docstring with what it lacks (tests and the order on tests of PressureLawsAndTaggedPackets §1.6; neither pinned library has them). Counting (1.1(b), 1.1(f)): stated. The separation of 4.16 is stated in the supplier unit. No stand-in, no absent statable headline.

**Adversarial pass (values computed in this pass).**

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) | m = 2, slots 2 → 1 of one colour; m = 1; colour with no slot | 4 > 2, no injection; m = 1: groups of order 1, zero map injective, 2 > 0; 0 ≤ b | holds for m > 1; Check "(b) needs m > 1" correct | none |
| 1.1(f) | A_c trivial, 2 → 1; ℤ/2 from colour c to c′; A_c a 2-point pointed set without group law | unique map injective, 2 > 1; F∘e_c = F ≠ 0 = e_c∘F; 2^a ≤ 2^b still forces a ≤ b | holds; Nontrivial and commutation needed; group law not needed | C02 |
| 1.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | X determines a non-constant map only at depth ≤ a, Y only at ≤ b; generators with non-constant map have depth ≤ a + b; a member is ≤ a finite sum of generators | ex(a + b + 1, id) not stitched; ex(a + b, id) stitched by (d) | none |
| 1.21(c) | generator (d₀ + e₀, ℓ, f) shifted by d + e | (d₀ + d) + (e₀ + e) = (d₀ + e₀) + (d + e) | closure under shift holds | none |
| 1.3 Check, k = 0 | t cold, retimed by 0 | reads at depth 0 only; reveals(0) + t′ and reveals(0) each ≤ the other; value 0 = 0·p | consistent with the zero law | none |
| 1.5 witness | J = l = 2^30; J = 10^6 | 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080 ≤ 1073741824; 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6 | scale exists; none at J = 10^6 | none |
| 1.5, H = R^J | M = 2, J = 2 | T = 4, F = 16, R = 256, R² = 65536 = 2^16, J⁴ = 16 | equal | none |
| 1.6 fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, β = 1 at 0 only, f = indicator of 1 | f(0) + f(1) both sides; 2/3 against 1 | fair; not fair | none |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff every \|rate(a)\| ≤ 1/M; payout 1, volume 0, honest iff −2L·diff(nil, nil) ≤ 1/M | as stated | none |
| 2.9 Check | one slot, alphabet {0, 1} | ex(1, sym) has no read at depth ≥ 2, so it does not determine sym at depth 2 | not Same | none |
| 2.10 Check (unmixing) | f(u) = u₁, h = id, a > 0 | a generator separating points with equal u₁ needs depth ≤ 0 on the left and ≤ −a on the right, total ≤ −a < 0; target reads sym_d at depth 0 | does not stitch; with the second condition the four reads of the route give the target | none |
| 2.10(b), Clamp with probe reads | a tape at a place with one probe read of depth ≤ a | Can contains every read, probe or exact, whose map the test determines at its depth (OAI26lib RankCircuits/Flow/Test.lean, constructor `determined`), and reveals(a, …, a) determines every map at depth a | scene(x) ≤ scene(step a) holds with probes | none |
| 4.14(c) | d = 0; d → d + 1 with n ≤ M; M = 2, X = 1 | 1 = (M²)⁰; n·X + 2 ≤ M·X + 2 ≤ M²·X since M(M − 1)X ≥ 2; 2·1 + 2 = 4 = 4·1 | bound holds, tight at M = 2 | none |
| 4.14(d) | counts | M tickets × M⁵ tokens = M⁶ ≤ M^J = T; T·(M²)^J = T³; M + 1 ≤ M² trades | holds | none |
| 4.15 | atoms | M² + M·M = 2M² ≤ M³ for M ≥ 2 | holds | none |
| 4.16 and unit (1) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; s = ∅; ι = ∅ | p = (0, 1) gives 0, max of −p₁ is 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0, midpoint (−1/2, −1/2); any p; empty sum 0 ≠ 1 | holds; convexity and ι ≠ ∅ needed | none |
| unit route (1) | chain of reals | 0 ≤ u at 0; g_i < 0 gives a = (u + 1)/g_i < 0 and value u + 1 > u; all g_i = 0 gives 0 < u ≤ 0 | sound | none |
| unit (2) and its Checks | segment (2, −1)–(−1, 2); {x₁ > 0} ∪ {(0, x₂) : x₂ ≥ 1} | (2 − 3t, −1 + 3t): x₁ ≤ 0 iff t ≥ 2/3, x₂ ≤ 0 iff t ≤ 1/3; end values 3a − 1 and 2 − 3a, positive iff 1/3 < a < 2/3; second set convex, needs a < 1 at (0, 1) and a = 1 along (1, x₂), x₂ → −∞ | holds; compactness needed | none |
| unit route (2) | chain of reals | v < f(0) = 0, u < v < 0, h = −f > −u > 0 on K; h(tx) < −v for all t > 0 gives h ≤ 0 on Q; h(e_i) = −h(−e_i) ≥ 0 | sound | none |
| unit, Gordan remark | p·(Ax) ≥ 0 at x and −x | p·(Ax) = 0 for all x, so Aᵀp = 0; this is the contrapositive of one direction of `TauCeti.exists_forall_dual_pos_iff` for the rows of A | correct | none |
| 4.17(a) | bounds | ent, rkey, diff, ask ≤ 1·M²⁰; rebate reads ≤ B·M²⁰ ≤ M²¹, difference ≤ 2M²¹, times l ≤ M: ≤ 2M²² ≤ M²⁴; reset ≤ L(2M²⁰ + 2M²¹) ≤ 4M²² ≤ M²⁴; h ≤ G³M ≤ M², Σ_l h ≤ M³ ≤ M⁴; excess ≥ −M²⁴ − M³ − 1/M − M²/G ≥ −M³⁰ | holds | none |
| 4.17(c) | bulk | T/M = M^(J−1) ≥ 1; 2T·M² + 2T ≤ T² since T ≥ 4M² ≥ 2M² + 2 | holds | none |
| 4.17(d)(ii)–(iii) | weights (1/3, 2/3) and (1/2, 1/2), T = 3 | (1, 2) total 3; (2, 2) total 4 ≤ T + 2 ≤ 2T; loss ≤ #trades·M³⁰ ≤ M³²; (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M³² as J − 1 ≥ 33 | holds | none |
| 5.18(c) | a = −1, one slot (r, ε) | upper −r + ε; lower from step(a), step(−a) stitching to step(0): ≥ −r − ε | holds; error enters with \|a\| | none |
| 5.20(b) | delta | 2·diff ≥ wr x + wr y − we x − we y, so delta ≥ 9(we x + we y); delta − (diff − wr y + we y) = diff − wr x + 10 we x + 9 we y ≥ 9(we x + we y) | holds | none |
| 5.20(b) rebates | per place | cold: ≤ B(diff − wr x + we x); hot: ≤ B(diff − wr y + we y); sum ≤ B·delta; times Σ wt ≤ l, B ≤ l | ≤ l²·delta | none |
| 5.20(d) | coefficients of RHS − LHS | we a: G² − 2G; we b: G² − 2G + 10; we k, we i: G² − 2G − 10; fee: G² − 12G; at G = 11: 99, 109, 89, −11; G = 12: 120, 130, 110, 0; G = 5: third is 5 | holds for G ≥ 12; every scale has G ≥ 10⁶ | none |
| 5.20 Shannon comparison | φ = id, φ = 0; X = Y a fair bit | H(X − Y) ≥ H(φX) + H(Y) − H(φY): chain rule and conditional independence of X, −Y given (φX, φY); gives H(X − Y) ≥ H(X) and ≥ H(Y); dependent case 0 < log 2 | holds for independent variables; independence needed | none |
| Summary headlines against 4.14(d), 4.17(d)(iii), 5.20(d), 1.1(b), (f) | wording | same quantifiers and constants | agree | none |

**Checks tested: 38** (1.1: 5; 1.2: 2; 1.21: 1; 1.3: 2; 1.4: 1; 1.5: 2; 1.6: 2; 1.7: 2; 2.8: 1; 2.9: 1; 2.10: 1; 3.11: 2; 3.12: 2; 4.14: 2; 4.15: 1; 4.16: 2; 4.17: 3; 5.18: 2; 5.19: 1; 5.20: 3). None false, none vacuous; C03 concerns the wording of one.

**Targets read: 21 sections** (1.1–1.7, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.17, 5.18–5.20) and the unit ConvexAnalysisAndDuality §1.5.

**Supplier citations checked (8), against the heads of the open pull requests of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV and against main for ConvexAnalysisAndDuality.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, retiming, shifting, determination, Can, ≤ |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can (which contains every read the test determines at its depth), ≤, pull-backs preserve ≤ |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): transitivity, 0 ≤ T, sum rule, shifts preserve ≤, exact(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds) | the unit of this package, id 1.5 | yes | statement (1); the citation form is C01 |

Compared only, and found: PressureLawsAndTaggedPackets §1.7 (contexts of a flow, ent, rebates of requests: the comparisons of 1.1 and 1.4 are correct) and §1.8; EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 on main.

**The supplier unit.** It goes after `### 1.4 Linear alternatives`, the last unit of "Layer 1: convex sets and cones" on main, as a `###` heading in that layer's form (bold headlines with Lean names, *Proof route.*, *Needs:*, **Checks.**); the id 1.5 is free and no old citation reads as it; no source line, no record line, no gap wording. Its generality is the supplier's (a convex subset of ι → ℝ). Not already stated: the pinned Tau Ceti has Gordan, Tucker and Stiemke for finite families and subspaces (TauCeti/Geometry/Convex/Cone/Alternative.lean), Mathlib has `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` (Mathlib/Analysis/LocallyConvex/Separation.lean) with the hypotheses the route uses, and no roadmap on main states either form. The `gaps` entry of the plan is written as this unit; no `gap:` token or "must provide" line remains in the package.

**Library names (22; the 16 lemma and definition names grepped at the pin, the 6 basic carriers known there).** `Nat.card_fun`, `Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map`, `pow_le_pow_right₀`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.expect`, `Finset.abs_expect_le`, `Finset.expect_product`, `Finset.sum_range_sub`, `convexHull`, `Convex.sum_mem`, `Nat.ceil`, `Nat.ceil_lt_add_one`, `Finset.card_biUnion_le`, `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`, `ZMod`, `LinearMap`, `Nat.card`, `Multiset`, `Quotient`: all exist, the four file paths the README gives are right.

**Source locators verified.** OAI26TSF: all 18 page locators (Definition 8.3 p. 168; Section 9.2 and Definition 9.8 p. 237; Theorem 9.9 and Definition 9.11 p. 238; Q1–Q7 and H1–H5 pp. 238–239; successive tests p. 240; score bound p. 241; Definitions 9.17–9.18 pp. 242–243; 9.20–9.21 with (9.1) p. 246; (9.2), 9.22 p. 247; 9.23 and the proof of (9.2) p. 248), each with the claim made about it (OAI26TSF lines 8296, 11795–11818, 11824–11840, 11863–11915, 11984, 12055–12091, 12227–12265, 12284–12301, 12333–12366). Tao10: (12) p. 4, Theorem 1.10 with (16) p. 5, Lemma 2.1 p. 8, proof of (16) pp. 8–9 (Tao10 lines 179, 218–221, 361–380). OAI26lib: all 61 file locators opened; every one of the 416 declaration names listed is declared in its file; the definitions of Scale, Invariant, LocalCore, Local, Stitch with its six laws, Production, Execution, Sound, Bank and `frequencies` were compared clause by clause with 1.5, 1.3, 1.21, 3.12 and 4.16 and agree.

**Sibling statements checked.** SimultaneousFeasibilityOfPricesPartII at its head: Layer 0 has 0.1–0.12, 0.14, 0.15, 0.17–0.21 and no 0.13 or 0.16; its 2.7(e) gives a seal of every wallet bank, its 5.17 the inventory theorem and the comparison with DiscreteTimeFinance §1.4; it cites ConvexAnalysisAndDuality §1.5. SimultaneousFeasibilityOfPricesPartIII: 2.6 readiness, 4.13 the triangle. SimultaneousFeasibilityOfPricesPartIV: 5.20 the wallet bank of a ready expedition. PressureLawsAndTaggedPacketsPartV adds `### 1.4` to EntropyAndSourceCoding Layer 1 at its head. All as the README says.

**Ownership.** `Shape`, `colourProj` and both theorem names occur in no `Suggested.lean` on main or at an open head. The objects of Layers 1–5 are stated elsewhere only in Part II's Layer 0, which is later in the merge order and says they belong here. Stitching (1.21) is stated here because the roadmap the filed text names for it, ActivationOfProjectedProducts, is neither on main, nor in the merge order, nor an open roadmap pull request.

**Dependency check, in full.**

    depcheck: 131 roadmaps, 623 edges, 0 problem(s)

**Section check, in full.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 8ed3c5746fdf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, the two unit files, `metadata.toml`, the package report). No pull-request number, machine path, `lemma` or `set_option` in the README, the Lean file or the unit.

Filed text: 20 sections compared; departures: none

The opening paragraphs of the filed text (scope, two banks, statuses, owned elsewhere, notation) were compared as well. The citations of PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to §1.6 and §1.1(o); the filed addition "to ConvexAnalysisAndDuality §1.4" is the new section 1.5 after it, with both statements, both routes, the filed Check and the classification; the filed citation of ActivationOfProjectedProducts Part I §3(d) is carried as 1.21 with the filed definition word for word in content (moved down; that roadmap is not in the merge order); §13 is recalled without a status, as filed; every "proved in the collection's Lean development" is kept. Beyond the filed text and found true: 1.1(f), the closure laws 1.21(a)–(f), the Checks, the Shannon route of 5.20 with Tao10, the Lean declarations.

Source independence: 14 passages compared with 3 sources (OAI26TSF Definitions 9.8, 9.11, 9.17, 9.18, 9.21, 9.23, Theorem 9.9, Q6, H3–H5; the docstrings of OAI26lib Scale, Laws, Stitch, Bank, Sep, Shape; Tao10 (12) and Lemma 2.1), none shared beyond four consecutive words; largest share OAI26lib, 61 of 83 locators; contents compared with OAI26lib's file tree: 16 sections each correspond to one to three files, in the order of the library's import chain, which the *Needs:* lines force (each section needs earlier ones) and the filed text fixes; independent.

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI, 2026, used there toward finiteness of Tate–Shafarevich groups; 5.20 compares the discrepancy with the Ruzsa distance of Tao, 2010; 4.16 is a Gordan-type alternative. Rests on the README and on OAI26TSF Section 9.2–9.3 and Tao10, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met by it for OAI26TSF and OAI26lib (openai/math, unrefereed, read). Field: mathematics. No cited author matches the pull request's author. 1.1(f) and the separation of 4.16 are elementary statements proved from Mathlib in the text, carried by neither development.

## Not verifiable

- That the consumers named under *Registers, retained places and flux* and *Separation* (GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, VerticalFluxReductionPartII, SimultaneousNearMinimizers, SimultaneousArithmeticRealization and its Part V) use what the README says: they are filed targets on the board with no README yet; their filed texts name this roadmap, and nothing more could be compared.
- "Proved in the collection's Lean development": the declarations exist with proof terms in the files read; nothing was built.
- That `Suggested.lean` and the unit's declarations elaborate: taken from the worker's elaborated signatures; this pass ran no Lean.
- The stitching design of ActivationOfProjectedProducts (a board package at the design stage on another pull request) was not readable from this checkout.

## Source issues

- none

## For the human reviewers

- **Licence.** `Shape` in `packages/SimultaneousFeasibilityOfPrices/Suggested.lean` has the name and the fields `cell`, `Sig`, `coord`, `coord_smul` of `Shape` in openai/math, lean/OAI/NumberTheory/EllipticRank/Gems/Shape.lean (Apache-2.0; its colours are `g.C` of a `Grid`).
- **Licence.** Both main sources are files of the repository openai/math, recorded as `author-page`; the filed text reports an Apache-2.0 licence whose copyright placeholder is not filled in.
- **Ownership.** Stitching of tests is stated here (1.21) and, by the package report, in the board design of ActivationOfProjectedProducts; Part II's Layer 0 restates 19 sections of this roadmap. Which text cites which is decided when those are reviewed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8148fb615925215359d14bb8752ee55a4a22a31", "job": "RT-SimultaneousFeasibilityOfPrices~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
