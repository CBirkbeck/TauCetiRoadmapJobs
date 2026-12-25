# Design report: DESIGN-SimultaneousArithmeticRealizationPartIII

Design of the third part of SimultaneousArithmeticRealization (base: SimultaneousArithmeticRealization). Files: packages/SimultaneousArithmeticRealizationPartIII/design/README.md, design/plan.json, sources.toml (cited_for moved to README ids, locator extended to the DeskTheory files read). No references request: every text needed was readable.

## What the design covers

- **Layer 0, a calculus of reels (new sections 0.18, 0.19).** Scripts, plays, open and scripted reels, extensions with caps monotone along them, the duet bound (0.18); attaching, rebasing, promotion, upgrades, inlets of products, forward worlds of an estate (0.19). This is the fallback of triage G4. PressureLawsAndTaggedPacketsPartIV at the head of its pull request (#8422 at 80c867c) defines reels, residuals, flights and traffic in 2.2 but has no calculus-of-reels clause. So these statements are planned here as an own-section gap (`calculus-of-reels`). Each section says it belongs with PressureLawsAndTaggedPacketsPartIV Layer 2.
- **Layer 1 (filed §§1–4 → 1.1–1.4).** Grafted clocks and multi-scale attachments; screens, blanks, echoes, mirrors; the credit floor in the filed form (a) and in general (f, triage G7); the cash-out script and its mounting with the clauses (i)–(v); realizations of a live signal, with cold descent, casting, tinting and the consequences (d).
- **Layer 2 (filed §§5–12 → 2.5–2.12).** Haze, bare and crisp signals with cut induction, walls give haze, crispness of fresh sector stations, and tags on subcells. The last, 2.5(e), is the triage G5 fallback: PressureLawsAndTaggedPacketsPartIII 4.9 at its head (#8415 at bc161b8) lacks the lemma, so it is planned as the own-section gap `tags-on-subcells` with a "belongs in Layer 4" sentence. Then walls and broadening; lit and washed letters and costumes; grazing, shims, inked letters; shades; short representatives, tilts, the spill fee, peeling, dressing; the dye theorem, with (a) for any nonempty ι and the new (d) without WAPI or PrismAPI (G8); types along stations, minting, seats.
- **Layer 3 (filed §§13–16 → 3.13–3.16, §17 → 3.17).** Starters, room and trim, residues; pallets and sources; flights (Ready, grazing, takeoff, landing); pools and the initial supply, with the new (c) without WAPI or PrismAPI (G8); the comparison with M2.
- **Numbering (triage G1).** Minor id = filed §, clause letters kept, new clauses take the next letter, and new sections get minor ids 18 and 19, as SimultaneousArithmeticRealizationPartII does with 2.24. The Conventions table maps every filed § to its id.
- **Checks run.**
  - `gate --sections`: 0 findings.
  - `gate --candidate` (depcheck): 0 problems.
  - `roadmaps resolve`: nothing unresolved.
  - `validate_plan`: `[]`.
  - `design_summary`: "4 layers, 19 targets, 33 tests, 2 gaps (2 for suppliers)". Both gaps name this roadmap as supplier.
  - The worker's residue scans (`scan_process_residue`, `scan_tex_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_long_fences`, `scan_target_ids`, `scan_layer_ids`) found 0 hits each.
  - `sources check`: 0 problems.

## How the suppliers are cited, and one departure

- **Signed citations.** PressureLawsAndTaggedPackets (#7656), its Parts II (#8410), III (#8415) and IV (#8422) are open content PRs. ConvexAnalysisAndDuality is on main. All five are cited with § and resolve.
- **Bare citations.** ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII exist only on the board: no PR, and none is in ORDER.txt. They are cited bare (`ActivationOfProjectedProducts 4.11`), name repeated per id, on the *Needs:* lines, in the Dependencies paragraphs and in prose. The ids are the family's numbers as minor ids. I checked them against those roadmaps' design drafts (APP I: chris-x64 unsubmitted design; APP II: this worker's unsubmitted design; SAR I: chris-x65 design of 2026-12-24; SAR II: chris-x63 design draft).
- **Why the bare form (a departure from the sign rule, as in the family's other designs).** A probe README in scratch had the bare `ActivationOfProjectedProducts 4.11`, `ActivationOfProjectedProductsPartII 2.6`, `SimultaneousArithmeticRealization 2.9` and `SimultaneousArithmeticRealizationPartII 2.5` on one Needs line, and gave 0 section findings. Adding one signed `SimultaneousArithmeticRealization §3.15` on a Needs line gave 2 `UNRESOLVED … no roadmap has that name`: the signed one, plus the bare 2.9 it made "found".
- **Edges are kept.** The worker's `depgraph.supplier_edges` registers edges from this README to all nine suppliers. ActivationOfProjectedProducts on 13 lines, ActivationOfProjectedProductsPartII 15, SimultaneousArithmeticRealization 12, SimultaneousArithmeticRealizationPartII 6, PressureLawsAndTaggedPacketsPartIV 21, PressureLawsAndTaggedPackets 17, Parts II and III 7 each, ConvexAnalysisAndDuality 4.
- **When to restore the sign.** Once these four get content PRs.
- **Merge order.** The candidate check placed this roadmap after PressureLawsAndTaggedPacketsPartIV, its last supplier in ORDER.txt. When the design is accepted, the intake must also place it after ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII, which ORDER.txt does not list yet.

## Ownership and duplication

- `roadmaps grep -i --readme-only` over main and the 481 open heads, mega-PRs filtered. Searched: "scripted over", "open script", "live signal", "hazy on", "washed by", "dye property", "multi-scale attachment", "realizes f", "cold descent", "spillage", "initial supply", "pallet", "promotion of". The only hits were homonyms ("promotion of" in Straightening, CohomologyComparisonsPartII, FunctionFieldArithmeticPartII, PadicFunctionalAnalysis). The triage's object comparison with the board targets and designs still holds: the SimultaneousArithmeticRealization parts restate disjoint library files.
- **Suppliers read at their heads.**
  - PressureLawsAndTaggedPacketsPartIV 2.2: traffic with inlets, residuals and flights; credits and tightness; "the desk of a ready reel". No promotion, scripts or extensions, so Layer 0 is planned here (G4). Its 2.3(a) states "under WAPI every kit with an estate has traffic", cited for the filed "Part II §4(b)" (G3).
  - PressureLawsAndTaggedPacketsPartIII 4.9: branch kernels, the tag rule and WAPI, but not Tag.subcell, so 2.5(e) is planned here (G5).
  - ActivationOfProjectedProductsPartII 3.10: the sandwich by a face at level 1, which is not the separation of 2.8(b) (G6, Scope).
  - ActivationOfProjectedProductsPartII 1.2(c): types along isomorphisms and products only. Types along cold descent (2.12(a)) stay here (G6).
- **Libraries at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c).
  - `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point`: Mathlib/Analysis/LocallyConvex/Separation.lean lines 198 and 231.
  - `IsClosed.add_left_of_isCompact`: the additive form of `IsClosed.mul_left_of_isCompact`, Topology/Algebra/Group/Pointwise.lean line 233.
  - `ZMod.valMinAbs_spec`: Data/ZMod/ValMinAbs.lean line 82, "x.valMinAbs = y ↔ x = y ∧ y * 2 ∈ Set.Ioc (-n) n".
  - `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean, line 659) and `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean, line 309).
  - `Matrix.exists_nonneg_mulVec_eq_iff`: TauCeti/Geometry/Convex/Cone/Farkas.lean line 251, namespace Matrix; it is ConvexAnalysisAndDuality 1.4.
  - None of the roadmap's own objects (reels' scripts, haze, shades, pallets, and so on) is in Mathlib or Tau Ceti.
- **Ownership against open pull requests** was checked with `roadmaps grep` over the open heads, as above. The tools listed no `scratch/overlaps.md` for this job, and `roadmaps overlaps` has no roadmap of this name to compare, so no overlap list was read.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.18 plays, open scripts, extensions | zero script (0, 0, 0) on any reel; attach script (scale_r T, r·price_c(x, T), 0) | play κ → κ: shot + pull(0), charge + 0; bound price_v(x, T) ≤ price_v(x, T) − 0; attach at r = 0: price ≤ price_v(x, U) | consistent; fee sign fixed by the zero-fee and attach cases | Check added |
| 0.19 promotion, residual | fresh-like stock with e(x) = log 2 | residual along id: H(id) = 0 (Stock.residual_trivial); promotion: slope 0.693147 (Stock.promote_e) | the rebasing by −κ(1) is what keeps the slope | Check added |
| 1.1(a) grafts and horizons | n = 0, 1; predicate κ(1) ≥ κ(0)²; atTop on clocks | graft_0(σ, κ) = κ; graft_1 = (σ(0), κ(0), κ(1), …), drop_1 of it = κ; along a horizon: for each σ, eventually κ(0) ≥ σ(0)², so the predicate holds; along atTop it fails (a cone [a, ∞)^ℕ contains clocks with c(1) = a(1), c(0) huge) | (a) needs tick(h) = h; it holds for every horizon (library proof uses only horizon_cons) | stated for every horizon (G9); Checks added |
| 1.1(b) booking | depth additive for all real r; cue scaling r ≥ 0 | matches LX/Multi.lean Booked (depth_smul for all r, hom for r ≥ 0) | consistent | — |
| 1.2(a), (f) credit floor | ℕ, B = 0, μ = −1, r = 0; trivial monoid {0}; additive B | hypothesis 0 ≤ 0 holds, conclusion 0 ≤ −1 fails, μ not tight (0 < n(−1 + ε) − 1 false for ε < 1); on {0} tightness forces μ(0) ≥ 0, and r ≤ 0 ≤ μ(0); additive B: μ = B, equality | superadditivity and μ ≥ 0 unused (LX/Blank.lean Credit.floor reads le and tight) | (f) added (G7); Checks added |
| 1.2(b) | fresh desk on a point | e = log 1 = 0, ht = 0 | consistent | Check |
| 1.2(e) mirror bounds | c = ∅ | rig of ∅ has a one-point alphabet: ht = 0 by (b), so ht/Z ≤ empty sum = 0; e·D/Z = 0 = empty sum | consistent | — |
| 1.3 cash-out script | sign of back; tap T = exact(1, id); τ = start({r}) with no rows, X = exact(0, sym_r), e(r) = log 2 | back = 2D·w ≥ 0 along far (w → ∞); tariff = H(id)·D/Z = rate ≤ H_τ(X, f); H = 0.693147 = rate(d₀) | consistent with (ii) | Checks added |
| 1.4 realization | constant f; f = sym_r; (g, k) = (id, const) | H = 0, rate 0, height 0 by 1.2(b); rate e(r); rate ≤ H(id)·D/Z + 0 = rate | consistent | Checks added |
| 2.5 haze | constants; zero signal; cut with b = 0 at 0 ∈ U; tag order n = 0 | cells avoiding cone(K) or positive avoid 0, so e_(G, p^j U)(c·1) = 0; cut (r̂, 0) of a cell containing 0 is not a cut (PressureLawsAndTaggedPackets §1.1); branch^0 is the unit ideal | consistent | Checks added; G5 own gap |
| 2.6(a) Farkas | K = [−1, 1], 𝒩 = {e₁ − e_∗, −e₁ − e_∗}, q = −e_∗; 𝒩 = ∅ | q = ½(e₁ − e_∗) + ½(−e₁ − e_∗), λ = (½, ½) ≥ 0; ∅ cuts out Mom, in no cone | consistent; the inclusion ties 𝒩 to K | Check added |
| 2.6(d) broadening fee | u = 1, ι = {1} | (1 − 1/√2)/2 = 0.146447 = 1/(2·1.414214·2.414214); ≤ 1/(4u) = 0.25; total 0.292893 ≤ 2 | consistent, with room | Check added |
| 2.7 lit, washed, costumes | fog 0; stripe band (1, 2), band (1.1, 1.9), trims 0 and log 1.2 | fog 0 has Vanish, so washed gives lit; In at trim 0: 1 < 1.1, 1.9 < 2; at log 1.2: 1.2 > 1.1, not in | monotone in trim as stated (larger trim weaker) | Checks added |
| 2.8 grazing, shims | δ = 1; δ = 0.9, a′ = 1, r = 0, a_j = 6.1; δ = ½; δ = 0 | δ = 1: 0 < a_i < 0 impossible; e^1.8 = 6.049647 < 6.1, a_i < 0.61 and a_i > 1 impossible, (1 − 0.9)e^1.8 = 0.604965 < 1; δ = ½: e/2 = 1.359141 ≥ 1; δ = 0: a wider band | (e) needs δ ≤ ½ | Checks added |
| 2.8(b) separation | the first slice contains 0 | M = max f ≥ f(0) = 0; u = M + v′ − u′ > M, v = u′ − M, u + v = v′ | offsets correct | — |
| 2.9 shades | zero shade; empty sum | (0, 0): side 0, fee 0, H_τ(X, 0) = 0; finite sum over ∅: side 0, fee 0 | consistent | Check added |
| 2.10(a) | m = 2, w = 1; m = 4, η = 2; m = 1 | 1 ≡ −1, distinct; x − ȳ ∈ [−4, 1], six values, log 6 = 1.791759 ≤ 1.886294; m = 1: w < ½ forces x = 0 | 2w < m needed | Checks added |
| 2.10(c) spillage | L = log 2, η = 2 | (2·0.693147 + 8)/2 = 4.693147 | — | Conventions witness |
| 2.10(f) peeling | J = K = L | Peel(J, J, 0); peel_path gives n > 0 since the hull contains a slope outside J | consistent | Check added |
| 2.11(c) constants | d = 10^6; 1/ε ≥ 10^6 | 2#Axis = 2000012 ≤ 3·10^6; 2#Axis·300300 ≤ 900900·d ≤ 10^6·d; 4/ε + 8 ≤ ε^(−2) (4·10^6 + 8 ≤ 10^12); (4/ε + 8)ε^100100 ≤ ε^100098, times (1/ε)² gives ε^100096 ≤ ε^100000; N/2 ≤ 1/ε | the filed chain holds | Check added |
| 2.11 trim 2δ | trim r + ε instead | a band j just above a′e^(r+ε) needs a′e^r < a_i < (1 − ε)a_j, and (1 − ε)e^ε < 1 (derivative −εe^ε) | the factor 2 is needed by 2.8(e) | Check added |
| 2.12 | f = id, y = x; #I = 1, fee 0; I = ∅ | equality; rate(d) ≥ H_τ(X, f); f constant, H = 0 ≤ rate | consistent | Checks added |
| 3.13(b) room and trim | N = 10^6 scale; b = N^10 | room(1, 2N − 1) ≤ 3N^10/4 < N^10; room(N^10, 0) > N^10; N^6 + 16·log(1/ε) ≤ N^6 + 16N ≤ N^8 (log(1/ε) ≤ N^(1/10000)) | b ≤ 1 needed | Check added |
| 3.13(c) residue | k = 2, z = −2 | ZMod.valMinAbs of −2 in ℤ/4 is 2 ≠ −2; 2|z| = 4 is not < 4 | 2|z| < 2^k needed | Check and Conventions witness |
| 3.14(b), (c) | broadening at u = s^(−20) against u = 1 | fee ≤ 2·s^(−1)·s^20·#I·s^(−2)·s^(−1) = 2s^16·#I ≤ s^10·base·#I; at u = 1 the fee 2#Axis·log #Ω is not below s^10·base·#I | the source box's half-width matters | Check added |
| 3.15(b) | (b₀ − a₀)·2k; factor of (xCap − val) | 4s^20ε^6k ≤ 4s^18ε^6 ≤ s^10 for k ≤ s^(−2); g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9 (s ≤ 1/8) | consistent; a range starting at 0 fails Ready (0 < a) | Check added |
| 3.15(c)–(d) fees | λ ≤ 2ε^(−4000), m_J ≤ ε^(−5000) | #r·m_J·λ·ε^100000 ≤ #r·λ·ε^95000 ≤ s^5·#r·λ; log λ ≤ 1 + 4000·N^(1/10000) ≤ N^10/4 − N/2 | consistent | Check added |
| 3.16(a) | one colour, one slot, one lane | Σ unit = (n/ρ)·#r·2N·ω(c) = n·#r·2N·W = E(r) | consistent; without the average over rows E(r) would be 2N times the sum | Check added |
| 2.11(d), 3.16(c) | instantiation of WAPI and PrismAPI | estates and houses are defined under WAPI (PressureLawsAndTaggedPacketsPartIV 2.2, SimultaneousArithmeticRealization 3.15(d)); WAPI and PrismAPI hold (PressureLawsAndTaggedPacketsPartIII 3.8, 4.9(d)) | the unconditional forms read the definitions with the WAPI that holds | stated so |

Context and generality: the design has no Lean file. The Conventions list what the package's Suggested.lean is to state from Mathlib and Tau Ceti alone, among them 1.2(f), the core of 2.6(a), 2.10(a), 2.8(e), 2.6(d), 3.13(b) and the clock identities of 1.1(a). Generality matches the library. Layers 0–1, 2.5(a)–(d), 2.6, 2.9(a), 2.10 and 2.12(a)–(b) hold over every number field. The Galois hypothesis is stated exactly where the tag rule or the clause fine enters (G10). The library's ANG/Dye.lean has `variable [Spectrum.WAPI]` in scope. The dye property (2.11(b)) is stated as a definition with no WAPI hypothesis, as filed; WAPI appears in (c).

## Notions moved down from later roadmaps

None. Layer 0 and 2.5(e) are not moved down: their natural owners (PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartIII) are earlier in the merge order. They are planned here only because those owners are open pull requests (own-section gaps below).

## Gaps

1. `calculus-of-reels` (supplier: this roadmap, Layer 0, sections 0.18 and 0.19). It belongs with PressureLawsAndTaggedPacketsPartIV Layer 2. Request to that roadmap's maintainers: if a revision adds the calculus, it should take these sections over by a move, not state them a second time.
2. `tags-on-subcells` (supplier: this roadmap, Layer 2, clause 2.5(e)). It belongs with PressureLawsAndTaggedPacketsPartIII Layer 4, beside its 4.9; the same request applies.

## Proposed Part IIs

None.

## Sources

- OAI26TSF and OAI26lib, both already in the manifest (one key each), at commit 25d68c0. I read 71 library files through the sources service, without the manifest (the key stays EllipticRank/LEX/Coin.lean); the line ranges filed in the Source lines match their declarations at 25d68c0. M2 locators were checked in the extraction:
  - Section 8.3.4 on p. 191 (OAI26TSF line 9479);
  - Section 8.3.5 on p. 192 (line 9519), its "Using the same representatives" on p. 193 (line 9574);
  - Theorem 8.40 on p. 196 (line 9738), "Realization" on pp. 196–197 (lines 9769–9790);
  - Theorem 9.27 on p. 260 (line 12961);
  - Section 9.5 on p. 262 (line 13072), its passages on p. 263 (line 13104), p. 267 (lines 13301 and 13332) and p. 268 (line 13364).
- Texts I could not read: none.
- **Classical citations.** The References hold only the source collection. Facts not original to it (Farkas' lemma, strict separation, least absolute residues, x + 1 ≤ e^x, log x ≤ x − 1) are cited to ConvexAnalysisAndDuality §1.4, Tau Ceti and Mathlib at the pins, which carry their own classical references. Every other statement of the roadmap is new with the collection: the reel calculus, grafts and attachments, mirrors, the cash-out script and the realization, haze, washing, costumes, grazing, shades, tilts, the dye theorem, minting, pallets, flights, pools, and the credit floor in its general form (a generalization written here).

## Dependency check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
    candidate: SimultaneousArithmeticRealizationPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 499 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Notes for the other parts of the family

- SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII name this part's 3.16(b) in their scope only. ActivationOfProjectedProducts names 1.4 in its scope. These mentions must stay prose (G12).
- SimultaneousArithmeticRealizationPartIV and SimultaneousArithmeticRealizationPartV cite this part by the filed §, which is the minor id here (G1). In SimultaneousArithmeticRealizationPartV's filing, "Part III §§2, 5–7" and "§§7–9" refer to SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartIII, not to this part.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope (the family, the chain to Part V's realization theorem, the three layers) | Summary; the sentence on M2 Theorem 8.40 (2) and "Realization" in 3.17 items 1–2 | reworded |
| Deep terms (WAPI, PrismAPI, estate, traffic, house, Galois) | Conventions, "The field and the hypotheses" | reworded; the filed "Part II §4(b)" (inlets, traffic) follows the text to PressureLawsAndTaggedPacketsPartIV 2.2 and 2.3(a), where the board placed it (triage G3; SimultaneousArithmeticRealizationPartII's design has joint packets at 2.4) |
| What the statuses mean | Conventions, "Sources and status" | same |
| Owned elsewhere and not restated | Conventions, Scope and ownership, Exact supplier contracts | cited: PressureLawsAndTaggedPackets 1.1, 1.3, 1.4, 1.5, 1.9, 2.1, 2.3, 2.4; PressureLawsAndTaggedPacketsPartIII 3.7, 3.8, 4.9; PressureLawsAndTaggedPacketsPartIV 2.2, 2.3(a), 5.10, 5.11; ActivationOfProjectedProducts 1.1–5.13; ActivationOfProjectedProductsPartII 1.1–4.16; SimultaneousArithmeticRealization 1.1, 2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19; SimultaneousArithmeticRealizationPartII 2.3, 2.5, 3.7; Mathlib declarations at the pin |
| Notation | Conventions | reworded; letters renamed as listed under "Letters" (sector Z → J, attachment m → θ, size H → η, faces N → 𝒩, side s → w, costume side w → ℓ, field K → F, stripe c → γ, tray symbol σ → χ, places s → V, problem A → Π, kit L → 𝒦, dial d → 𝒟, frame F → G in Layer 2, flight range a, b → a₀, b₀) |
| Reel vocabulary | Conventions (objects of PressureLawsAndTaggedPacketsPartIV 2.2 cited) and Layer 0 (0.18, 0.19) | moved: the calculus PressureLawsAndTaggedPacketsPartIV does not state is planned in Layer 0 (triage G4 fallback) |
| §1 | 1.1 | reworded; (a) stated for every horizon, the fixed one its case |
| §2 | 1.2 | reworded; (f) added |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded; (e) stated here (G5 fallback, own-section gap) |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded; (a) for a studio on any nonempty ι, the filed studio on Axis(d) its case; (d) added |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded; (c) added |
| §17 | 3.17 | reworded (printed pages for LaTeX lines) |
| Why it matters (end goals) | Summary, first two sentences | reworded |

## Beyond the filed text

- Layer 0: the definitions and facts of the filed reel vocabulary made precise as 0.18 and 0.19, with the library's statements: open-script price bound, budget comparison, attach and rebase stocks, flights ready, upgrade cap, inlets of products, forward worlds of an estate.
- 1.1(a) for every horizon (triage G9); 1.2(f), the credit floor for every μ ≤ B tight for B (G7); 2.11(a) for any nonempty ι; 2.11(d) and 3.16(c) without WAPI and PrismAPI (G8).
- Conventions with computed witnesses (flank fee, tariff of a tap, spillage, least absolute residues), Checks in every section, the two own-section gap records, Downstream consumers, Scope and ownership, and the supplier contracts.

## Doubts about the filed text

- No filed statement was found false; every route checked in the adversarial pass agrees with the library at 25d68c0.
- Plain slip: the header of filed §7 introduces "K, z sectors"; z is never used in §7, so the header names only K.
- Filed §11 sets "E a studio on Axis(d)" for the whole section, while (a) assumes "ι nonempty" and the library's `dyed` is stated for every studio on a nonempty ι. The design states (a) at that generality and keeps the filed studio on Axis(d) as its case.
- The filed "why it matters" says that the tree has no section on traces of this kind or on Witt tags of integer signals. The README does not repeat that claim, following the rule against sweeping claims.

No suspicious instruction was found in the inputs.
