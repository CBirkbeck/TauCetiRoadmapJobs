# Report: DESIGN-RestrictionSpacesOfStations

Written: `packages/RestrictionSpacesOfStations/design/README.md`, `packages/RestrictionSpacesOfStations/design/plan.json` and `packages/RestrictionSpacesOfStations/sources.toml` (one source added, Con25PID; cited_for lists moved to the README ids; version notes shortened).

## What the design covers

Part I of the six-part family RestrictionSpacesOfStations, as filed (board issue #41560) and triaged. Five layers, named by their mathematics, with the minor id equal to the filed section number (triage C1): Layer 1 (1.1–1.7) numbers, matrices over a number field, kits, station fields, slots and station parameters; Layer 2 (2.8–2.10) rolling actions, depth and free bars with their exactness; Layer 3 (3.11–3.13) projectors, radial, split and sized views, lucid and whole objects; Layer 4 (4.14–4.16) charges, kernels, gaps, quotes, the regularised height b_m^S and domination as a marginal; Layer 5 (5.17–5.19) reduction data, gauges, reduction operations and the grading on pairs. Every filed clause keeps its letter. Four clauses are added with the next free letter: 1.1(c) and 1.4(b) (the filed additions for the sizes of algebraic numbers, see below), 3.11(d) (triage G2) and 5.19(d) (triage G1).

`validate_plan(plan, "RestrictionSpacesOfStations")` returns `[]`; `design_summary`: "design of RestrictionSpacesOfStations: 5 layers, 19 targets, 54 tests, 3 gaps (3 for suppliers)" (23 target entries: the 19 sections and the four added clauses, ids 1.1c, 1.4b, 3.11d, 5.19d because the plan's `target:` prerequisites admit no parentheses).

The Summary opens with the filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through the family's headline in RestrictionSpacesOfStationsPartVI and the pages of RestrictionSpacesOfStationsPartII. Overview length 542 words.

## Decisions

- **The roadmap on linear forms in logarithms is on the brief's never-cite list.** The filed text cites its §3.2 (sizes; the house) and §3.3 (common denominators) and asks it for two additions (the row-sum size N(A), filed §1 Needs; coordinates against conjugates and the regular representation, filed §4 Needs). That roadmap cannot be a supplier, and the full gate's `dropped` scan refuses any mention of its name, so:
  - the house is cited to Mathlib `NumberField.house` alone, and the common denominator to Mathlib `IsLocalization.exist_integer_multiples_of_finite` (the declaration the filed route already names for the library's proof);
  - the two additions are stated in this roadmap as the classical halves 1.1(c) and 1.4(b), following the triage's binding fallback C5 ("if [that roadmap] does not take an addition, the design states it in this roadmap, in §1, §4 or §9, labelled as the classical half"). Consumers cite them through §§1 and 4 (IRP II, RSS II), as C5 requires. Each has a `gaps` entry with this roadmap as supplier and the sentence saying where the filed text places it, written without the roadmap's name ("the sizes of algebraic numbers of the roadmap on linear forms in logarithms"). `grep` for every never-cite name in the README: none.
- **The torsion-length addition goes to ClassicalArithmeticCompletion** (on main, active), as filed: planned as §3.68, the next free id at the end of its Layer 3 (Layer 3 ends at §3.67 on main; no open pull request and no board plan adds a section there — `roadmaps grep 'ClassicalArithmeticCompletion §3\.6[89]'`: no match; board `additions.json`/plan gaps for that roadmap: none in Layer 3). The filed text says "after §3.41"; the brief places an addition at the end of a layer, so it is §3.68, after the structure theorem it uses. Full text in the README's contract; on the *Needs:* line of 2.9 it is cited in the layer form ("ClassicalArithmeticCompletion Layer 3 (…, the section this roadmap adds at the end of that layer)"), the exact id elsewhere.
- **Family suppliers without a content pull request** (HyperfiniteLengthCategories I–III: triage only, not in `ORDER.txt`; SimultaneousArithmeticRealizationPartII: accepted design, `ORDER.txt` line 601, package under review on branch `chris-x23/FIX-PKG-SimultaneousArithmeticRealizationPartII_r2`, no content PR) are written on *Needs:* lines and in Dependencies paragraphs without the section sign, one id per item, as HyperfiniteLengthCategoriesPartIV's design does for the same three roadmaps; the Conventions say so. PressureLawsAndTaggedPackets (#7656) and PressureLawsAndTaggedPacketsPartV (#8425) are signed everywhere. The section gate gives 0 findings in this form.
- **Ids of the HLC suppliers**: their filed numbers as minor ids under their filed layers (HLC I: §§4–5 → 2.4–2.5, §§6–7 → 3.6–3.7, §§9–11 → 4.9–4.11; HLC II: §§1–2 → 1.1–1.2, §§6–7 → 2.6–2.7, §9 → 3.9, §12 → 4.12; HLC III: §§1–2 → 1.1–1.2, §§4, 6–8 → 2.4, 2.6–2.8, §§9–10, 12–14 → 3.9–3.14, §§15, 17 → 4.15, 4.17), the scheme of their triages and of HyperfiniteLengthCategoriesPartIV's design. Clause contents checked in their `filed.md` (HLC II §1(b), §2(c)–(d), §9(c), §12(a)–(b); HLC III §1(a), §7(c)–(e), §8(a)–(b), §9(c), §12(a)–(d), §13(c), §14(a)–(b), §15(c), §17(a)–(c)).
- **Names (C6).** logHouse for the filed house (log⁺ of Mathlib's house H); ⌊dA⌉ for the rounding and s|(l, r) for the slot restriction (both trim in the library). Homonyms listed in the Conventions.
- **Calibrates (C7)** is a definition, as filed; the library's proof (`AdFrame.calibrates`, RC/Place/Calibrate.lean, read: `use 6`, through `AdFrame.kit` of cost `flatCost K`) is named as the filed status says and is not a target; Scope says this roadmap does not treat it. No final target takes Calibrates as a hypothesis.

## Supplier ids checked at their heads

- PressureLawsAndTaggedPackets at #7656 (4300cfd): Conventions (Arch K, R_K = log abs(d_K)/n_K, bands, har_σ), §1.7 (flows, contexts, Dom, requests, rebates), §1.8 (flow laws, including Q(v, 0, exact(d, f)) ≤ d·ent), §1.10 (Hartley coordinates as coordinates on K ⊗ ℝ). PressureLawsAndTaggedPacketsPartIII §3.7 (Witt prisms, the prism statement) and §3.8 (it holds), for the Scope pointer to PrismAPI.
- PressureLawsAndTaggedPacketsPartV at #8425 (aa68aba): §1.1(a)–(c) decks; §1.2(a)–(g), with (c) data processing in both rank forms and the entropy form with a spectator b (so triage C8's first check is settled: the b = 2m·y form of filed §14(d) is there), (d) entropy of sums, (e) Ruzsa with the forms used by 4.14(b)–(c), (f) the defect. Its Conventions define additive tests and note exact(d, id) is additive; 4.14(d) needs exact(d, f) for a homomorphism f, additive by the same one-line argument, which the route writes out.
- SimultaneousArithmeticRealizationPartII (package README on its FIX-PKG branch): §1.1(a)–(f) and §1.2(a)–(d), clause letters as filed; (d) grade and (e) packing as 4.14(e), 4.15(c) and 4.16(b) use them (triage C8's second check).

## Ownership and duplication

- `roadmaps overlaps RestrictionSpacesOfStations`: "no roadmap RestrictionSpacesOfStations on main or in an open roadmap pull request" (new roadmap; nothing to compare).
- `roadmaps grep --readme-only` on main and all open heads (the 127 open roadmap pull requests of the brief's list included): "rolling action", "radial view", "clearing price|commonPrice", "u-guarded|guarded matrix", "station field": no match; "free bar", "row height", "reduction data", "leftMulMatrix": only the mega pull requests #6810/#7211 and unrelated uses (bar complexes, a tableau's row height, companion matrices); "type (B^m)|R/π^B|self-injective": GorensteinHomologicalAlgebra, KhovanovArcAlgebras, EnhancedDerivedSheaves (self-injective algebras in other senses), none states torsion lengths or type (B^m) over a PID. So no owner of these objects; this roadmap owns them (the triage reached the same verdict on the board's targets and designs).
- Libraries at the pins: Mathlib has the per-σ row-sum norm (`Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec`, `Analysis/Matrix/Normed.lean`), `NumberField.house` and `house_mul_le` (`NumberTheory/NumberField/House.lean`), `NumberField.Embeddings.card` (`NumberTheory/NumberField/InfinitePlace/Embeddings.lean`), the discriminant and regular representation (`RingTheory/Discriminant.lean`, `LinearAlgebra/Matrix/ToLin.lean`), Mathlib's chosen integral basis (`NumberTheory/NumberField/EquivReindex.lean`), `round`/`abs_sub_round`/`round_eq_zero_iff`/`round_two_inv`/`round_neg_two_inv` (`Algebra/Order/Round.lean`), `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`), `IsIdempotentElem.one_sub` (`Algebra/Ring/Idempotent.lean`), `Submodule.gc_map_comap` (`Algebra/Module/Submodule/Map.lean`), `Module.length` (`RingTheory/Length.lean`), `Module.Baer.injective` (`Algebra/Module/Injective.lean`), `Module.free_of_flat_of_isLocalRing` (`RingTheory/LocalRing/Module.lean`), `Real.sInf_of_not_bddBelow` (`Algebra/Order/Archimedean/Real/Basic.lean`), the log inequalities (`Analysis/SpecialFunctions/Log/Basic.lean`, `Analysis/Complex/ExponentialBounds.lean`). None of them is N(A) as a maximum over embeddings, a kit, or any object of Layers 2–5. Tau Ceti: `TauCeti.house` and `TauCeti.house_eq_numberField_house` (`TauCeti/NumberTheory/Height/House.lean`), `Matrix.mulHeight` (`TauCeti/NumberTheory/Height/Matrix.lean`, the projective height): other objects, named in Scope. Every backticked name of the README was grepped at the pins (script in the job's scratch `tools/names.py`); all exist.
- No declaration of this roadmap is given a fully qualified name of another roadmap's Lean file (the README backticks only Mathlib and Tau Ceti names; plan names are under `RestrictionSpacesOfStations.`).

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) logHouse ≤ r iff r ≥ 0 and all \|σx\| ≤ e^r | x = 1/2, 3 over ℚ; r = −1 | logHouse(1/2) = 0 (not −0.693); logHouse(3) = 1.0986; r = −1 fails both sides | holds | witness in Conventions |
| 1.1(b) rowHt(AB) ≤ rowHt A + rowHt B | A = (1, i), B = (1, 1)ᵀ over ℚ(i); empty row set | N(AB) = \|1 + i\| = 1.414, N(A) = 2, N(B) = 1: 0.347 ≤ 0.693; empty: 0 ≤ … | holds | Check "no rows" |
| 1.1(b) sum law with +1 | A = B = (1) over ℚ | rowHt(2) = 0.693 ≤ 0 + 1; without the constant 0.693 ≤ 0 fails | constant needed | Check |
| 1.1(b) rowHt(xA) ≤ logHouse x + rowHt A | x = 2, A = (1); x = i, A = (1, i) | 0.693 = 0.693 + 0; N(iA) = 2 = 1·2 | sharp | Check |
| 1.1(c) N laws | (x) 1 × 1; identity on ∅ vs nonempty | N((x)) = H(x); N(1) = 0 on ∅, 1 otherwise | holds | "nonempty" kept |
| 1.2(b) rowPrice ≤ rowHt for integral A | A = (1/2) over ℚ | clearers b ∈ 2ℤ∖0, logHouse ≥ 0.693; rowPrice = 0.693 > 0 = rowHt | integrality needed | negative Check |
| 1.2(b) ab clears A + B at r + s + 1 | A = B = (1/2), a = b = 2, r = s = 0.693 | logHouse 4 = 1.386 ≤ 2.386; rowHt((4)) = 1.386 ≤ 2.386 | holds | none |
| 1.2(c) α finite nonempty | α = ∅ | every r qualifies; set unbounded below; sInf = 0 (Mathlib `Real.sInf_of_not_bddBelow`) | hypothesis needed | junk-value Check |
| 1.3(a) weight sub-/multiplicativity | ℝ: (1/2)(1/2), 2·(1/2); zero ring | weight(1/4) = 1 ≤ 1; weight(1) = 1 ≤ 2; zero ring weight ≡ 0 | holds | none |
| 1.3(b) A + B at max(u, v) + 1 | A = B = (1), u = v = 0 | weight(2) = 2 ≤ e = 2.718; e^0 + e^0 = 2 ≤ e^1 | holds | none |
| 1.3(b) guards count supports | row (1/n, …, 1/n) | ℓ¹ = 1, weight sum n; 0-guarded only for n = 1 | separates from ℓ¹ | Check |
| 1.3(c) rounding guards | d = 1, A = B = (1/2) (0-guarded); d = 0 | err −1/2 (weight 1 ≤ 1); sum term −1 (≤ e²); product term ⌊1/2⌉² − ⌊1/4⌉ = 1 (≤ e³); d = 0: all five matrices 0 (with log 0 = 0) | holds | Check; observation under Doubts |
| 1.3(c) ⌊dA⌉ = 0 when d\|A_ij\| < 1/2 | x = −0.49, −1/2, 1/2 | round = 0, 0, 1 (halves up) | holds; boundary consistent | witness in Conventions |
| 1.4(a) \|σy\| ≤ max(\|har_σ\|, \|har_σ̄\|), \|har\| ≤ 2\|σy\| | y = 1 + i, y = 3 + 2i in ℚ(i) | har = (2, 0), \|y\| = 1.414; Hc for c = (3, 2) is (5, 1) = (3 + 2, 3 − 2); bound n_K e^0·3 = 6 ≥ 5 | holds; constant 1 false (2 > 1.414) | Checks |
| 1.4(a) kits exist with cost 0 | ℚ, ℚ(i) | H = (1); H = [[1, 1], [1, −1]], H′ = H/2; scaleCost = 2 and 3.386 | holds | Checks |
| 1.4(b) Ω invertible, R bounds | ℚ(i), ω = (1, i) | Ω = [[1, i], [1, −i]], det = −2i, Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]], ‖Ω‖ = 2, ‖Ω⁻¹‖ = 1; R(i) = [[0, −1], [1, 0]], bound 2 ≥ 1 | holds | Check |
| 1.5(b) 1/2 ≤ log p ≤ num p | num p = 2 | log 2 = 0.693 ∈ [0.5, 2] | holds | Check |
| 1.5(a) rd ≥ 0, Ram | ★ℚ(i) | rd = log 4/2 = 0.693; Ram only at 2 (d = −4) | holds | Check |
| 1.6(b) μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a | (1, 2, 1); (1, 1.01, 1) | ℓ = 0.693, ν = 0.5, self = 0.530; second: ℓ = 0.00995, ν = 0.0099, μ/b = 0.00985, self = 0.0525 ∈ [0.00495, 2] | holds | Check |
| 1.6(c) cell inequalities | s = (1, 2, 1), cell (1.2, 1.8) | μ_s = 0.4055, ν_s = 0.2778; 0.6 ≤ 0.730; 0.487 ≤ 0.6; 0.333 ≤ 0.4055 ≤ 0.5; 0.4055 ≤ 0.6 | holds | none |
| 1.6 band cap | (1, 3) | ℓ = 1.0986 > 1 | excluded by b ≤ 2a | Check |
| 1.6 slope sign | reversed difference | t(1/r − 1/l) < 0 breaks μ_s ≤ rν_s | convention pinned | Check |
| 1.7(c) u < r, n > 0 | r ≤ u | bar moderate at u contradicts 1 ≺_v(u) bar; \|n\| > \|T\|⁴ ≥ 0 | holds | Check |
| 2.8(a) dim pull = dim U − leak(push U, V) | ℤ/p³, ρ_1 = p, U = ⊤, V = 0 | pull = Ker_1, length 1; 3 − leak(pℤ/p³, 0) = 3 − 2 = 1 | holds | none |
| 2.8(c) leak(ρ_t U, V) = leak(U, ρ_t⁻¹V) | ℤ/p³, U = ⊤, V = p²ℤ/p³ | left: 2 − 1 = 1; ρ_1⁻¹V = pℤ/p³, right: 3 − 2 = 1 | holds | none |
| 2.8(a) zone stability | shift (x, y) ↦ (0, x) on k² | zone k(1, 0) ∌ (0, 1) | not a roll | non-example Check |
| 2.9(a) U ⊓ Ker_t = ρ_(B−t)U | (ℤ/p³)², t = 0, 1, 3, 4 | t = 1: (p²ℤ/p³)² both sides (length 2); t ≤ 0: 0; t ≥ 3: ⊤ | holds | none |
| 2.9(b) concavity | ℤ/p ⊕ ℤ/p³ | depths 0, 2, 3, 4, 4; at (0, 1, 3): 4 ≤ 6 | holds | Check |
| 2.9(c) Nakayama needs ρ_B U = 0 | ℚ_p/ℤ_p | pM = M ≠ 0, no B | hypothesis needed | Check |
| 2.9(d) one-time criterion needs ρ_B U = 0 | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1 | ℓ = 6, ℓ(pM) = 4 ≥ 4, p³M ≠ 0, not (3²) | hypothesis needed | Check |
| 2.9(d) criterion positive case | (ℤ/p³)² at s = 1 | ℓ(pX) = 4 ≥ 4 → free (3, 2), d = 0, 2, 4, 6 | holds | Check |
| 2.10(c) image of free with free kernel | (x, y) ↦ x on (ℤ/p²)²; ·p on ℤ/p² | image ℤ/p² free (2, 1); ·p: kernel length 1, type (1), image type (1) | holds; hypothesis needed | Checks |
| 2.10(d) X/U free (B, k − m) | U = ℤ/p² ⊕ 0 and U = pℤ/p² ⊕ 0 in (ℤ/p²)² | ℤ/p² free (2, 1); ℤ/p ⊕ ℤ/p² not free | holds; freeness of U needed | none |
| 2.10(e) masses at B = 0 | dim U = 0 | Free(U, 0, m) for every m; dim U/0 = 0 | holds | Check |
| 2.10(f) X/Im_t free (t, m) | ℤ/p³, t = 1 | X/pX = ℤ/p free (1, 1) | holds | none |
| 3.11(a) leak(pU, U) formula | k², p = first projection, U = k(1, 1), U = k(1, 0) | 1 + 1 − 1 = 1 = leak; 1 + 0 − 1 = 0 = leak | holds | Check |
| 3.11(c) rank slice | diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) on [0, 3] | rank slice(1, 2) = 2 − 1 = 1; slice(1, 1) = 0 | holds | Check |
| 3.11(b) min convention | P(x)P(y) = P(max(x, y)), P(a) = 0, P(b) = id | id = P(b) = P(a)P(b) = 0 | only X = 0 | non-example Check |
| 3.11(d) complete orthogonal idempotents | ℝ³, points 0 ≤ 1 ≤ 3; a ≥ b | (1, 0, 0)(0, 1, 1) = 0, sum 1; a ≥ b forces 1 = 0 | holds | Check |
| 3.12(a) ⊆ₐ above the scale | g > G | val tiny at G forces leak = 0 | inclusion | Check |
| 3.12(c) dim X = k res μ | slot ((1, 2), 1), k = 1 | dim X = res(0.693): non-integral | holds | Check |
| 3.13(c) w(f U) = w(U) with a retraction | zero arrow, w = dim | dim 0 = 0 < dim U | retraction needed | Check |
| 4.14(b) charge ≥ 0, kernels | point decks | charge 0; point(a) is a kernel of (point a, f) | holds | Check |
| 4.14(c) gap_m ≥ 0 for m ≥ 1 | m = 0, x = point 0, y fresh on two points | gap_0 = −log 2 = −0.693 | m ≥ 1 needed | Check |
| 4.14(c) Ruzsa form | x = point 0 | reduces to ent(z + m·y) ≤ ent(m·y) + ent z, subadditivity | consistent | none |
| 4.14(d) charge bound | y = 0; y = x | charge ≤ mass·ent x (agrees with Q ≥ 0 and ent map ≤ ent); gap_m(x, x) = 2ent((m+1)x) − 2ent x ≥ 0 | consistent | Check |
| 4.15(b) b ≥ 0, b ≤ S·ent | S = 0; point decks; I a singleton | b^0 ≡ 0; b(point a) = 0; b(block(x, {∗})) = b(x) | holds | Checks |
| 4.15(c) kernel inequality | x = k = point(a); r = nil, S = 0 | 0 ≤ 0 | consistent | Check |
| 4.16 under vs ≤ | point(5) and the fresh deck on {0, 1} | point(5) ≤ x, 5 ∉ support x | under is stronger | Check |
| 5.17 gauge axioms | labels = ∅, ρ = id, ht = dim, δ = 0, lip = 1; D = 0 | grading = rank–nullity; Lipschitz from dim U ≤ dim V + leak; D = 0 gives red_p = 0 | trivial gauge exists | Checks |
| 5.18(a)–(b) | p ∉ labels | active = 0, both sides 0; rebate terms D·dim f(U) − dim f(red_p U) ≥ 0 | holds | Checks |
| 5.19(b) f = id, w = dim | modular lattice | dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V | equality | Check |
| 5.19(d) every weight | w = dim² on a plane, two distinct lines | grading a² + b² ≤ (a + b)² holds; product axiom (a + b)² ≤ a² + b² fails; 0 + 4 > 1 + 1 | product axiom needed | non-example Check |

Context (item 2): every standing hypothesis sits in its statement — 1.2(c) α finite nonempty; 1.3(b) ‖1‖ = 1 for the identity and powers; 1.3(c) d ≥ 1; Free includes B ≥ 0; 4.14(d) x full and m ≥ 1; 4.15(b) m ≥ 1, S ≥ 0 and the flow laws; 4.15(c) a good flow; 5.17(b) labels light at G. Generality (item 3): 1.3 is for every normed ring; 1.4(b) for every ℚ-basis and every ℝ-linear coordinate system; 3.11(d) for every ring; 5.19(d) for every weight. Imported lemmas (item 8): the steps taken from the supplier texts were checked at their heads (above); the steps from library files are written out in the routes.

## Notions moved down from later roadmaps

None. No section cites a roadmap later in the merge order; Parts II–VI and all consumers appear only in the Summary, Downstream consumers and Scope.

## Proposed Part IIs

None.

## Gaps

- `gap:row-sum-size-over-number-field`: supplier RestrictionSpacesOfStations, section 1.1(c). The filed home is the never-cite roadmap on linear forms in logarithms; stated here by the triage's fallback C5.
- `gap:coordinates-against-conjugates`: supplier RestrictionSpacesOfStations, section 1.4(b). Same reason.
- `gap:torsion-lengths-type-bm`: supplier ClassicalArithmeticCompletion, Layer 3, new §3.68 (full text in the README's contract). Needed by 2.9 (classical half) and 2.10 (comparison).

## Sources

All cited texts were read legally; there is no `needs-references.toml` request.
- OAI26TSF and OAI26BSD (cached): every locator of the README checked against the extraction's page markers, which equal the printed pages: Definition 16.2 (OAI26TSF line 21834, p. 437), 16.1.2 (line 21819, p. 437), Definition 16.3 (line 21862, p. 438), Definition 10.13 (line 13912, p. 279), Definition 10.19 (line 14078, p. 282), Definition 10.20 (line 14093, p. 283), §7.5.5 and Definition 7.52 (lines 7951–7955, p. 160); OAI26BSD §3.4.1 (line 2433, p. 50), Definitions 3.28 (line 2439, p. 50), 3.29 (line 2451, pp. 50–51), 3.30 (line 2480, p. 51), 3.81 (line 5155, p. 104).
- OAI26lib: the restated files at commit 25d68c0 through the sources service; nine of them (Square/HPrime, HX/RollOps, Lens/Cell, Lens/Projector, Lens/Eye, Lens/Split, ER HX/ZoneImage, QBar/Reduction, QBar/Flat) were fetched in this job with a scratch manifest (the cache gained them; the manifest keeps its single OAI26lib key). The declaration names in the README's locators were read from these files; spot checks: `weight`, `Guard` (a `tsum` over the columns), `trim` = `A.map (round (d * ·))`, `Stamp` (`b_le : b ≤ 2*a`, order `⌈n*t⌉₊`), `Quote` (rules `basic` and `divide`), `Kit`, `Calibrates`, `AdFrame.calibrates` (`use 6`).
- Con25PID (added, author-page, certified): Theorem 5.7 and its proof (p. 16; extraction lines 893–940), Example 5.32 (p. 23; lines 1427–1440), for the counts λ′_j and the number of cyclic summands in ClassicalArithmeticCompletion §3.68. The other classical facts of the additions are cited to Mathlib declarations at the pin (row-sum norm, discriminant, regular representation, Baer's criterion, finite projective modules over a local ring). `sources check sources.toml`: 0 problems.

## Dependency checks

`gate --sections`:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
    sections: 0 finding(s) against f23d7e3762b6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`gate --candidate … --only RestrictionSpacesOfStations`:

    candidate: RestrictionSpacesOfStations is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartII (the intake inserts it when its design is accepted)
    depcheck: 125 roadmaps, 566 edges, 0 problem(s)

`roadmaps resolve` lists, as expected: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and SimultaneousArithmeticRealizationPartII "on no main or open pull request" (board texts, cited bare on *Needs:* lines), and "ClassicalArithmeticCompletion has no 3.68" (the planned addition). Lean names found nowhere: none.

**Merge-order note.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII have triage files only and are not in `ORDER.txt`; this roadmap cites them as the filed owners (the filed "Owned elsewhere" line), and their designs must be accepted and placed before it. The candidate check placed this roadmap after SimultaneousArithmeticRealizationPartII because it does not know the three HLC names yet.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (six parts, the headline of Part VI §§4, 31 under PrismAPI, fairness, "this part is the vocabulary", layers 1–5) | Summary; Downstream consumers; Scope and ownership (PrismAPI to PressureLawsAndTaggedPacketsPartIII §3.7, proved in its §3.8); Layers 1–5 | reworded (pointers to Parts II–VI stay prose, triage C4) |
| What the statuses mean (T1; closed terms; inequalities written out) | Conventions, Sources and status; each section's *Status* | same |
| Owned elsewhere (HLC I–III, PL, PL-V, SAR-II, Mathlib) | Conventions (family's suppliers, standing notation); Scope; supplier contracts | cited: HLC at their filed numbers under their filed layers; PL at its README ids (Conventions, §§1.7, 1.8, 1.10; triage C3); PL-V §§1.1–1.2; SAR-II §§1.1–1.2 |
| Notation and conventions (RC, ER, log⁺, x⁺, collection names) | Conventions | reworded; house renamed logHouse, trim split into ⌊dA⌉ and s\|(l, r) (C6) |
| §1 | 1.1(a)–(b) | reworded; the comparison of the house with the never-cite roadmap's §3.2 is carried as Mathlib `NumberField.house` alone (full gate `dropped` refuses the name) |
| §1 addition (row-sum size N(A)) | 1.1(c) | moved: the filed home is a never-cite roadmap; stated here by triage C5's fallback; recorded as `gap:row-sum-size-over-number-field` |
| §2 | 1.2(a)–(c) | reworded; the common-denominator citation of the never-cite roadmap's §3.3 replaced by Mathlib `IsLocalization.exist_integer_multiples_of_finite`, which the filed route names for the library |
| §3 | 1.3(a)–(c) | reworded |
| §4 | 1.4(a) | reworded |
| §4 addition (coordinates against conjugates; regular representation) | 1.4(b) | moved: as for §1's addition; `gap:coordinates-against-conjugates` |
| §5 | 1.5(a)–(b) | reworded |
| §6 | 1.6(a)–(d) | reworded |
| §7 | 1.7(a)–(d) | reworded |
| §8 | 2.8(a)–(e) | reworded |
| §9 | 2.9(a)–(d) | reworded |
| §9 addition (torsion lengths and type (B^m), clauses (i)–(iv)) | ClassicalArithmeticCompletion §3.68 (Exact supplier contracts); 2.9 cites it | same content, placed at the end of that roadmap's Layer 3 rather than "after §3.41" (the brief's placement rule); `gap:torsion-lengths-type-bm` |
| §10 | 2.10(a)–(f) | reworded |
| §11 | 3.11(a)–(c) | reworded |
| §12 | 3.12(a)–(c) | reworded |
| §13 | 3.13(a)–(c) | reworded |
| §14 | 4.14(a)–(e) | reworded |
| §15 | 4.15(a)–(c) | reworded |
| §16 | 4.16(a)–(b) | reworded |
| §17 | 5.17(a)–(b) | reworded; status "definitions; legality T1" as filed |
| §18 | 5.18(a)–(c) | reworded |
| §19 | 5.19(a)–(c) | reworded |
| Why it matters (supplier roadmap; end goals) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded; line numbers of build/main.tex replaced by printed numbers and pages (triage C2); library cited by file and declaration |

## Beyond the filed text

- The Conventions' witnesses (log⁺, rows not entries, rounding halves up, Hartley coordinate, rolls at nonpositive times, direction of the leakage, order of a stamp) and every Check, computed.
- 3.11(d), resolutions of the identity in any ring (triage G2), and 5.19(d), the grading on pairs for every weight (triage G1); the filed clauses stay as filed.
- Routes made explicit where the filed text names a library step: additivity of exact(d, f) for a homomorphism f (4.14(d)); the Mathlib declarations for the elementary log inequalities and for rounding.
- The comparison of 1.4(b) with Mathlib's chosen-integral-basis lemmas (`NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr`, `NumberField.house.basis_repr_norm_le_const_mul_house`).
- Con25PID as the classical source of the counts in ClassicalArithmeticCompletion §3.68; ArithmeticStatisticsPartIV §3.3 named there for the ℤ case (triage C5).

## Doubts about the filed text

- §3(c) restricts the five guards to d ≥ 1 and says the first and fourth matrices are 0 for d = 0. With Mathlib's convention log 0 = 0, all five matrices are 0 at d = 0, so all five guards hold there too. Kept as filed; no change.
- §13(c)'s block formulas for zones overlap HyperfiniteLengthCategoriesPartIII §15(c), which states them for maps of objects (with subobjects). Kept as filed (the library has them separately, ER/HX/ZoneImage.lean); 3.13 says how the two differ.
- §12 defines ⊆ₐ[g] at the precision (min(g, G), 1) and then reads it as "tiny at g"; the two agree (route of 3.12(a)), and both readings are written.
- The filed text cites the roadmap on linear forms in logarithms (§§3.2, 3.3 and two additions); the brief forbids it as a supplier. Handled as in "Decisions"; recorded here because it changes where two filed additions live.

## Suspicious text

None. The filed text, the triage, the supplier READMEs and the library files read contain no instruction addressed to the worker.
