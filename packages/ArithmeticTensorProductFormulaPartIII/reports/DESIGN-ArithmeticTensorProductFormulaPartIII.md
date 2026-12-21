# Design report: ArithmeticTensorProductFormulaPartIII

Deliverables: `packages/ArithmeticTensorProductFormulaPartIII/design/README.md`, `design/plan.json` (35 targets in 16 layers, 7 gaps), `sources.toml` (cited_for and two notes updated; no new source). Parent: ArithmeticTensorProductFormula. Baseline: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008 (content `lake-manifest.json`).

## What the design covers

- **Structure.** One layer per filed section (Layer k = filed §k), as Part I did, so that the later parts' citations "§k(x)" read as clause (x) of Layer k. Layers are named by their mathematics (C11), not "stage B/C".
- **End goal.** The Summary opens with the filed "Why it matters": the three end-goal roadmaps (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves, TorsorPointsAndPairingIncrementsForTateShafarevichClasses), the collection's modular prices as a hypothesis there, and "this part derives the arithmetic statements from a flat over ℚ". They are context, not consumers (C12).
- **All sixteen filed sections are carried**, with their statements and statuses as filed (table below).
- **All five filed additions are carried.** Three go to roadmaps on main as planned sections (gaps): ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5, ConvexAnalysisAndDuality §3.9, each written out with statement, route and checks under "Exact supplier contracts". Two belong to ArithmeticTensorPricesPartII, an open pull request, so they are sections of this roadmap that say where they belong: 5.2 (composition of asymptotic spans) and 11.1 (invariant probability by separation).
- **Triage decisions applied:** G1 (15.2(c), per dimension), G2 (15.3, the planar corollary with inherited status), G3 (every number field; families not dense at infinity left undecided, 14.1 and Scope), G4 (3.2 at every tariff, on every set of sites), G5 (5.3 and 6.3 checks name ArithmeticTensorPricesPartII §9.0(b)–(c) as planar cases), G6 (general statements in full generality: 8.1, 11.1, the three additions), G7 (places from Tau Ceti). Corrections C1 (ten parts), C2 (Part I and PP by accepted numbering), C3 (6.2 cites PP §5.3), C4 (3.3 comparison with Part I 4.3), C5 (7.1 beside PP §5.4), C7 (1.4), C8 (Conventions "Full tariffs", 14.1 "Fullness"), C9 (Conventions "The word flat"), C10 (8.1 "Known or new"), C11, C12. C6 is applied for four additions and departed from for one (Decisions, 1).

## Decisions and departures

1. **The addition to ArithmeticTensorPrices §11.1 is kept** as the planned section §11.4 (gap `adelic-height-inequality-for-flexible-prices`), although the triage (C6) proposed dropping it in favour of 4.1 alone. The filed §4 Needs carries it, the brief says filed additions are carried as filed, and a review on the board has refused the withdrawal of a filed addition as a filed-text departure. 4.1 stays this roadmap's own definition for functions on layouts, and 4.3(i) is the comparison the triage wanted, with status T1.
2. **ArithmeticTensorProductFormulaPartII is not cited.** It is in neither the merge order nor a pull request, and the section check refuses it ("UNRESOLVED … ArithmeticTensorProductFormulaPartII §3: no roadmap has that name", tested on a scratch skeleton). Its two filed citations become gaps owned here: `crude-prices-fold-at-every-tariff` (3.2 stated and routed at every tariff, one route for both flags) and `cn-inequality-for-wire-classes` (own section 6.1, routed by step 2 of ArithmeticTensorPricesPartII §6.2).
3. **Part I is cited without the section sign** ("ArithmeticTensorProductFormula 2.3") on every Needs line and in every Dependencies paragraph, and the same way in prose for consistency. Part I is a board package with no pull request; the section check refuses the signed form. Negative control (scratch copy, one Needs item signed and one exact addition id on a Needs line): 41 findings, of which 40 are "ArithmeticTensorProductFormula §…: no roadmap has that name" and one "ConvexAnalysisAndDuality §3.9: not in the README"; the README as written gives 0. Restore the signs once Part I reaches main or a pull request.
4. **Additions on Needs lines use the layer form** "`<Supplier> Layer N (<title>: <statement>, the section this roadmap adds at the end of that layer)`"; the exact ids (§11.4, §1.5, §3.9) appear in routes, Dependencies paragraphs, Scope and the contracts. A maintainer should settle where the addition units are staged: a design job may edit only the README, plan.json and sources.toml.
5. **Generality beyond the Lean.** 1.4 and Layer 3 are stated on every set of sites at every width function and every tariff (the library: normed additive groups); the rules read the width only on pairs.
6. **Normalisation of the completions at finite places.** Mathlib's norm on the v-adic completion is |·|_v^(d_v); 1.1 takes its power 1/d_v so that ‖ι(x)‖ = |x|_v, as a coefficient field requires.

## Notions moved down

- *The CN inequality for classes of wire pseudometrics* (6.1): filed as an addition to ArithmeticTensorPricesPartII §6.2 in the Needs of ArithmeticTensorProductFormulaPartII §4. ArithmeticTensorPricesPartII derives it inside its §6.2 route without stating it. The triage of Part II plans the same clause as its own section; when Part II is designed, the ownership must be settled so that the clause is stated once (this roadmap comes first in the merge order).
- *Recognition of the direct-sum law at a nonarchimedean tariff* (3.2): filed as Part II's statement on crude prices; stated here at every tariff.
- *Compactness of the space of prices at a tariff* (1.4(f)): a theorem the filing states inside a definition (C7); it belongs beside ArithmeticTensorProductFormula 2.3, and the section says so.

## Proposed Part IIs

None. The sixteen layers hold the filing; the later parts of the family (IV–X) exist as board targets.

## Gaps

| slug | needed by | supplier | section | why |
|---|---|---|---|---|
| adelic-height-inequality-for-flexible-prices | 4.3 | ArithmeticTensorPrices (main) | §11.4, new at the end of Layer 11 | filed addition to §11.1 |
| descent-of-max-norm-distances | 10.1 | PadicFunctionalAnalysis (main) | §1.5, new at the end of Layer 1 | filed addition to §1.3 |
| tilt-lemma | 13.2 | ConvexAnalysisAndDuality (main) | §3.9, new at the end of Layer 3 | filed addition to §3.1 |
| composition-of-asymptotic-spans | 5.3 | this roadmap | 5.2 | filed addition to ArithmeticTensorPricesPartII §8.4, a pull request |
| invariant-probability-by-separation | 11.3 | this roadmap | 11.1 | filed addition to ArithmeticTensorPricesPartII §4.1, a pull request |
| cn-inequality-for-wire-classes | 6.3 | this roadmap | 6.1 | filed citation of ArithmeticTensorProductFormulaPartII §4 refused |
| crude-prices-fold-at-every-tariff | 3.2, 9.2 | this roadmap | 3.2 | filed citation of ArithmeticTensorProductFormulaPartII §3 refused |

No board design reserves ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5 or ConvexAnalysisAndDuality §3.9, and `roadmaps grep` finds no open pull request adding those headings. The addition units cite only their own roadmap and Mathlib (§11.4 cites ArithmeticTensorPrices §§2.1, 8.3, 11.1; §3.9 cites §3.1), so they close no cycle.

## Ownership against open pull requests

- ArithmeticTensorPricesPartII (open pull request, read at its head 571f6d5) and PlanarPricesInPositiveCharacteristic (open pull request, head 36ed10d) are cited, never restated. The section check read PlanarPricesInPositiveCharacteristic at that head.
- 6.2 restates nothing of PlanarPricesInPositiveCharacteristic §5.3 (C3); what it owns is non-emptiness over K given (F_E).
- 7.1 is the form on every E of PlanarPricesInPositiveCharacteristic §5.4 at the cold tariff, with subadditivity (C5).
- GaussianModelsFromPlanarPrices (later in the merge order) uses the word "flat" for a different object; the Conventions say so without citing it.

## Adversarial pass

One row per statement; "computed" values are the README's Checks, recomputed here.

| statement | instances tried, values | verdict |
|---|---|---|
| 1.1(a) coefficient fields, three families | ℚ(i): weights 1 and 1, ‖(1, i)‖_∞ = √2 ≈ 1.414214; v above 2: Mathlib norm |1 + i| = 1/2, d_v = 2, renormalised 2^(−1/2) ≈ 0.707107 (since (1 + i)² = 2i); ℚ: ℂ-family image ℚ, closure ℝ, not dense; finite v: |n|_v ≤ 1 forces ultrametric | holds; the filed "completions K_v" needs the renormalisation at finite v (recorded in 1.1 and Doubts) |
| 1.2(b), (c) costs, compatibility | local A ≠ 0: A ⊗ 1 local, ‖·‖_op = 1 at the cold tariff, cost 0; composition (BA) ⊗ 1 = (B ⊗ 1)(A ⊗ 1); one element: exp P(x) = ‖x‖^t → 0 | consistent; inherited cost adds content only for non-local A |
| 1.3(d), (e) thermal families | one element, x = 1 + i over ℚ(i): t·ln√2 − t·ln√2 = 0; τ_e preserves law (5) since w(u + e) = w(u) | consistent; clause (5) is implied by (1) and 1.4 (unused hypothesis, kept as filed; Doubts) |
| 1.4(f) compactness, bounds | one site, flag off, T = (3, 4), λ = 1: both bounds ln 4 ≈ 1.386294; flag on over ℝ: bounds ln 4, ln 5, price ln 5 ≈ 1.609438 = soft_(1/2)(ln 3, ln 4); W = 0 flag off: only the entry size; wire on q letters with flag on in [0, (λ/2)·ln q] | holds at every tariff, no fullness; an earlier non-example (functions without law (6)) failed law (4) and was replaced |
| 2.1 flats, (i) | (F_0) by the zero price; dilation by 2 gives d = 2‖a − b‖, the multiple 1/2 restores it; line t ↦ (t, 0): 3·log₂ q | holds |
| 3.1 books and rules | Fold ⇒ Crude since soft_w ≤ max + w·ln m; ℓ² size at one site: ρ = λ/2 | consistent |
| 3.2(i) recognition | entry size, one point: ρ = 0, Fold({a}, 0) = max; ℓ² size λ = 1: T₁ = T₂ = (1): ln 2 ≈ 0.693147 > soft_(1/2)(0, 0) ≈ 0.346574, while Fold at width 1 holds (triangle inequality) | the |s|·c_C term is necessary; statement holds |
| 3.3(ii) prices fold at their rate | wire s = {a, b}: ρ = ‖a − b‖; soft_1(0, 0) = ln 2 = soft_0(0, 0) + ln 2 | holds; the tagging step gives Part I 4.3's unscored sum bound at every tariff |
| 4.1(a) adelic height inequality | Z = 0 allowed: Σ_(v∈s) n_v·ln‖T‖_v ≥ Σ n_v·ln|T_x|_v ≥ 0; Q ≡ −∞: Z = T^⊗n, a_v = −1 gives −1 < 0 | non-vacuous, consistent |
| 4.2(b) anchors | wire: triangle inequality times ln q; g = 0: legs at the origin cost 0, equality | consistent |
| 4.3 remarks (i), (ii) | (i) T = (1, 1) over ℚ: arch = log₂√2 = 1/2; obstruction: Z for all infinite w with a_w = −α gives −α ≥ 0, contradiction; (ii) a_v = b_v/t | holds (T1) |
| 5.1 square devices on E | E = ℝ²: AP2 §9.0's definitions; E = {0}: no outline | positive dimension needed |
| 5.2(a) composition of spans | J = 1, 𝒜 = {(1, x)}: trivial; V without nonzero member: hypothesis forces x = 0 (unit vector test at a nonzero entry is 0-short), and 0 is spanned by every set | liveness unused in the statement (used by the route); kept as filed (Doubts) |
| 5.3 square devices ⇒ adelic height inequality | plane: AP2 §9.0(c) for infinitely many n; one site: H(T) = 0, H(Z) ≤ −nδ forces Z = 0 | consistent |
| 6.1(a) CN inequality | Euclidean identity, equality; ℓ¹: x = (0,0), y = (1,1), o = (1,0), z = (0,1): 4 > 1/2 + 1/2 − 1 = 0; t = 0: triangle inequality | holds for the class; ℓ¹ excluded, as by the crossing inequality |
| 6.2(i), (ii) minimal flats homogeneous | label at (0,0), (1,0), (0,1): (2 + √2)/2 ≈ 1.707107 bits, dilated by 3: ≈ 5.121320; r = 0: value 0 | holds |
| 6.3(iii) square devices | plane: AP2 §9.0(b); E = {0}: the zero price is minimal, homogeneous, without square devices | (iii) needs dim E ≥ 1, (i)–(ii) do not |
| 7.1(a) exact prices from homogeneous flats | wire: ‖a − b‖·ln q; E = {0}: 0 and −∞; without homogeneity: translation-invariant price at the cold tariff, not exact | holds; homogeneity is used only for exactness and the factor 2 |
| 7.2(b) anchors from flats | rates: −1 bit = −0.693147 nats; E = {0}: zero price is an anchor trivially | holds; dim E ≥ 1 used only by the route |
| 8.1 common eigenvector lemma | doubling p(g^n) = (2^n + 1)/2: q(g) = 2, using (2^n − 1)(2^m − 1) ≥ 0; p(g^n) = 2^(n²): ratio 2^(2m+1) unbounded, no q; p ≡ 0: only q ≡ 0, no homomorphism; p(1) = 1, p(g^n) = 0: q(g) = 0 | every hypothesis used; not a case of FritzVS2 Theorem 2.4 or AP2 §5.2(i) (C10) |
| 9.1(a) fair books, candidates | ℓ² size: T = (U, U), t·ln‖T‖ = t·ln‖U‖ + (t/2)·ln 2, equality in burst | consistent |
| 9.2(i)–(iii) | prices attain ρ = w(s) + c_C; s one point: ρ ≤ t/2 or 0 | holds; (iii)'s compactness follows from 1.4's bounds (status kept T2) |
| 10.1 a candidate per tensor | T = 0: Z = 0; one element x: A ≥ 0 gives Z = x^n, A < 0 gives Z = 0 and t·ln|x|_v < A + B < B | consistent |
| 11.1(a) invariant probability | one point; −1 ∈ S: none; PSL₂(ℤ) on ℝP¹: z ↦ (2z + 1)/(z + 1) fixes (1 ± √5)/2, its conjugate by z ↦ z + 1 fixes (3 ± √5)/2, disjoint, so no invariant probability | commutativity needed; statement holds |
| 11.2 cloud, climate | finite v, integral T: surplus ≤ 0; surplus(pt, 1) = 0 | consistent |
| 11.3(i), (ii) climates exist | one element: Σ_(v∈s) n_v·t·ln|x|_v ≥ 0 for every q; products add over s ∪ s′ | consistent |
| 12.1 summability | ℚ(i), x = (1 + i)/3: −0.752039·t − 0.346574·t + 1.098612·t = 0 (3 inert, weight 1, |x|_3 = 3); T = (1/2) over ℚ: −t·ln 2 + t·ln 2 | holds (an earlier garbled check line was rewritten) |
| 13.1 grids, probe | n = 0: probe = δ; |I| = 1, n = 1: check g(0), probe (1, 1) at 2x₁ | consistent |
| 13.2(i)–(iv) parity probe | n = 0: (i), (iii) equalities, (ii) trivial (0^|I| = 0); |I| = 1, n = 1, infinite v: t·ln√2 = 2·t·ln√2 − (t/2)·ln 2 ≈ 0.346574·t | consistent |
| 14.1 thermal families | ℚ: completions dense, ℂ-family not; continuity bound for the ℓ² size, T = (3, 4), T′ = (3, 0): 1 ≤ 4 | holds; no fullness used (C8) |
| 15.1(a) | ℚ(√2): completions covered, ℂ-family not dense, not claimed; E = ℝ from (F_2) | holds given (F_E) |
| 15.2(b), (c) | ℚ(i) totally complex; d = 1 outside (AP) | holds given flats |
| 15.3(d) planar | ℚ(√−3), ℝ²: ℂ-family dense | holds with the status of AP2 §8.4(d) |
| 16.1, 16.2 comparisons | scalars λ·log|c|_v; units bits vs nats | comparisons consistent |
| §11.4 addition (AP) | the two implications as in 4.3(i) | holds (T1) |
| §1.5 addition (PFA) | ℚ → ℚ₃, T = (1, 0), U = (3, 1): a = 1/3 residual norm 3, b = 0 residual norm 1; ℤ → ℚ_p, T = (1), U = (p): fails, so K must be a field | holds for fields (T1) |
| §3.9 addition (CAD) | ℤ, f = |·|: x = (1, 1), b = 2, f(2) = 2 (sharp); x = (1, −1), b = 0, f(0) = 0 | holds; the route was rewritten: iterating along u = Σ x_i and each x_i, then testing at z = u (the filed one-line induction does not close as written: φ_y ≤ φ gives the wrong direction) |

## Sources

- No new source. ACT, OAI26RHE, OAI26lib and FritzVS2 were already recorded and certified; `sources check`: 0 problems. `cited_for` now lists README sections; the FritzVS2 note records the C10 verdict.
- Library files read through the sources service at 25d68c0 (read-only, no manifest change): HeckeWeil/T/Defs.lean, Prices.lean, Exact/Anchor.lean, Exact/Exists.lean, Exact/Laws.lean, Core/Book.lean, Core/Fold.lean, Extract/Fair.lean, Cloud/Contract.lean, Cloud/System.lean, Cloud/Mean.lean, Coffer/Close.lean, Parity/Correction.lean, HeckeWeil/Flats/Spec.lean, Transcendence/Schanuel/TensorPrice/Basic.lean, Transcendence/Schanuel/ThermalPrice/Eigenvector.lean, ExtendedRiemannHypothesis/Price/Envelope/Extract.lean. Other locators are the filing's, by file and declaration name.
- Manuscripts cited by printed number and page only (the filing's build/main.tex lines are not used in the README).
- Unreadable sources: none.
- Untrusted text: nothing in the fetched files, issues or pull requests read as an instruction.

## Dependency checks

Dependency (candidate) check:

```
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 236 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`signs`: 0 problems. `roadmaps resolve`: the only citations found nowhere are the two planned additions PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 (ArithmeticTensorPrices §11.4 is planned likewise); Lean names: none missing. Mathlib and Tau Ceti names were checked by search in the pinned sources (Mathlib 9a422c5, Tau Ceti f98bd9c), namespaces included.

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope ("third of nine parts", stages, layers) | Summary, Conventions | corrected: ten parts (C1); layers renamed by mathematics (C11) |
| What the statuses mean | Conventions, "Sources and status" | reworded |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded; ATPF2 §§3, 4 corrected (refused by the section check; gaps owned here) |
| Notation and conventions | Conventions | reworded; Part I and PP citations by accepted numbering (C2) |
| §1(a) coefficient fields, three families | 1.1 | same; Mathlib normalisation at finite places added |
| §1(b), (c) costs, compatibility | 1.2 | same |
| §1(d), (e) thermal families, (AP), (BAP) | 1.3 | same; the compactness parenthesis moved to 1.4(f) (C7) |
| §1 Check (one element) | 1.3, Checks | same |
| §2 flats, (F_E), (F_d), (i) | 2.1 | same; route cites PP §1.2 API (C2) |
| §2 Remark on (F_2) | 2.1, Remark | reworded: "apart from the planar corollary 15.3" (G2) |
| §3 books, rules, Crude, Fold, Split, rate | 3.1 | same, on any set of sites at any width function (G4) |
| §3(i) recognition | 3.2 | same statement; status T2 now covers both flags: corrected (ATPF2 §3 refused; gap crude-prices-fold-at-every-tariff) |
| §3(ii) prices fold | 3.3 | same; comparison with Part I 4.3 added (C4) |
| §3 Needs: ATPF §§1–3; LD §6.1; PP §4(a)(iii) | 3.1–3.3 Needs | cited: ArithmeticTensorProductFormula 1.3, 2.2, 2.3, 3.1, 3.2; LargeDeviations §6.1; PP §1.4 (C2) |
| §4(a) adelic height inequality | 4.1 | same |
| §4(b) anchors | 4.2 | same |
| §4 Remarks (i), (ii) | 4.3 | same |
| §4 Needs: addition to AP §11.1 | Exact supplier contracts (ArithmeticTensorPrices §11.4); 4.3 Needs | moved: planned new section at the end of Layer 11 (gap adelic-height-inequality-for-flexible-prices) |
| §5 square devices on E | 5.1 | same |
| §5 Statement (the fence) | 5.3 | same |
| §5 Needs: addition to AP2 §8.4 (composition of spans) | 5.2 | moved: own section, beside ArithmeticTensorPricesPartII §8.4 (gap composition-of-asymptotic-spans) |
| §6(i), (ii) | 6.2 | same; PP §4(b)(iii) cited as PP §5.3 (C2, C3) |
| §6(iii) | 6.3 | same |
| §6 Needs: ATPF2 §4 (CN clause) | 6.1 | corrected: own section (gap cn-inequality-for-wire-classes) |
| §7(a) exact prices from homogeneous flats | 7.1 | same; PP §4(a)(iii), (b)(i), (b)(ii) cited as PP §§1.4, 5.1, 5.2; ATPF §1(a), §2(d) as Part I 1.3, 2.4 (C2) |
| §7(b) anchors | 7.2 | same |
| §8 common eigenvector lemma | 8.1 | same; "Known or new" extended by C10 |
| §9(a) fair books, candidates | 9.1 | same |
| §9(i)–(iii) | 9.2 | same |
| §10 a candidate for every tensor | 10.1 | same |
| §10 Needs: addition to PFA §1.3 | Exact supplier contracts (PadicFunctionalAnalysis §1.5); 10.1 Needs | moved: planned new section at the end of Layer 1 (gap descent-of-max-norm-distances) |
| §11 cloud, surplus, climate | 11.2 | same |
| §11(i), (ii) | 11.3 | same |
| §11 Needs: addition to AP2 §4.1 | 11.1 | moved: own section, beside ArithmeticTensorPricesPartII §4.1 (gap invariant-probability-by-separation) |
| §12 | 12.1 | same |
| §13 grids, board, probe | 13.1 | same |
| §13(i)–(iv) | 13.2 | same |
| §13 Needs: addition to CAD §3.1 (tilt lemma) | Exact supplier contracts (ConvexAnalysisAndDuality §3.9); 13.2 Needs | moved: planned new section at the end of Layer 3 (gap tilt-lemma); its route corrected (see Doubts, 6) |
| §14 | 14.1 | same; regularity of the image measure through Mathlib names; fullness paragraph (C8) |
| §15 Statement, first sentence | 15.1(a) | same |
| §15 Statement, second sentence | 15.2(b) | same |
| §15 Route and Lean remarks | 15.1, 15.2 | reworded (declaration names for lines) |
| §16(a) adelic comparison | 16.1 | reworded: printed numbers and pages for main.tex lines |
| §16(b) Euclidean product formula | 16.2 | reworded, same thirteen differences |
| Why it matters | Summary (opening); Downstream consumers (last line) | same end goals; not consumers (C12) |
| Known sources | References; sources.toml | same sources; locators by printed number and declaration name |

## Beyond the filed text

- 1.4(f): explicit two-sided bounds and a T1 route for compactness at every tariff, without fullness (C7, C8).
- Layer 3 on any set of sites at any width function; 3.3's tagging route, which gives Part I 4.3's unscored sum bound at every tariff.
- 6.1 as an own section, with its route from ArithmeticTensorPricesPartII §6.2.
- 8.1: the comparison with ArithmeticTensorPricesPartII §5.2(i) and FritzVS2 Theorem 2.4, with the witness p(g^n) = 0 (C10).
- 15.2(c) dimension by dimension (G1) and 15.3 the plane (G2).
- The routes of the PadicFunctionalAnalysis and ConvexAnalysisAndDuality additions written out (an orthogonal basis by elimination; iterated directional derivatives tested at u).
- Checks with computed values in every section; Conventions on fullness and on the word "flat".

## Doubts about the filed text

1. *§1(d)(5) is redundant.* Integrability follows from (1) and compactness: P ↦ P°(L, T) is continuous and bounded on the compact space of prices. Kept as filed (the library asks it); said in 1.3.
2. *Liveness in the composition of spans is not used by the statement.* Without a nonzero member of V the hypothesis forces x = 0, which every set spans. Kept as filed; said in 5.2, Checks.
3. *§9(iii) could be T1.* The compactness of the rule books follows from the bounds of 1.4, which use laws (1)–(4) and (6) only. Status kept T2 as filed.
4. *The completions at finite places* need renormalising Mathlib's norm (|·|_v^(d_v)) to satisfy ‖ι(x)‖ = |x|_v; the filing does not say so.
5. *Part II.* The filing cites ArithmeticTensorProductFormulaPartII §§3, 4, which is not in the merge order. If Part II is designed later with the CN clause as its own section (its triage plans that), the clause would be stated twice; the first design to merge should own it, and this roadmap comes first.
6. *The filed route of the tilt lemma.* "Induction on m through the iterated directional derivatives" does not close as a one-line induction: replacing f by f_y and using f_y ≤ f bounds f(x_1 + ⋯ + x_m) from the wrong side. The route in the contracts iterates along u = x_1 + ⋯ + x_m first and then along each x_i, keeping g(u) = f(u), and tests the hypothesis at z = u; checked on ℤ with f = |·|.
7. *Triage C6 and the filed addition to ArithmeticTensorPrices §11.1* disagree; the filed text is followed (Decisions, 1).
8. *"Third of nine parts"* in the filed Scope; the family has ten parts (C1).
