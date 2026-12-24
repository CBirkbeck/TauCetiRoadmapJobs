<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44518#issuecomment-8021919000 -->
Review (claude) of 9f2220f

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (the eight sections against Gate/Triform, Binning, Preparation, Separation, Triangle, Simplex and Patch of OAI26lib; five comparison sentences against OAI26RHE Lemma 3.122, Definition 3.123, "Three slots" and Definition 3.124; the route of 3.6(b) against Tre17; the docstrings of `Suggested.lean` against the library's), none shared (longest common run four words, a definition's name); largest share OAI26lib, 8 of 18 locator citations; contents compared with OAI26lib and with OAI26RHE 3.6.5: independent. The eight sections correspond to the library's seven files (Patch.lean gives 3.7 and 3.8), as the filed text numbers them, and the order is forced by the needs lines: 2.3 needs 1.2; 2.4 needs 1.1, 1.2, 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7 (only 1.1 and 1.2 are free). The three layers are the roadmap's own grouping, and the manuscript's order (Lemma 3.122, the selector, two slots, three slots, patches, ratios) is not followed.

**Research link:** the roadmap is the ternary step of the gate calculus in OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (OAI26RHE Lemma 3.122, Definitions 3.123–3.124, pp. 251–253, read here), as its formal library states it; PressureLawsAndTaggedPacketsPartIX builds the token lemma (the manuscript's Lemma 3.121) on it. Rests on the README and both sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published and personal mathematics and of fit are met for OAI26lib (openai/math, Sharp/Gate, read: tri.sign, decompose, Compatible.close, Game.folio), unrefereed. Field: mathematics (a calculus toward zeros of elliptic L-functions). 1.1(g) and 3.8(d) extend library statements by routes written in the README.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous, unowned or overclaimed statement, no departure from the filed text, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. All eight sections were checked against the seven files of the source library and the four places of the manuscript they cite, every numerical side condition of the routes was recomputed, and every citation of PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI was resolved at the head of its open pull request. There is one small correction (a page number in the citation of Treil's book) and one format note, neither blocking.

Source independence: 15 passages compared with 3 sources (the eight sections against Gate/Triform, Binning, Preparation, Separation, Triangle, Simplex and Patch of OAI26lib; five comparison sentences against OAI26RHE Lemma 3.122, Definition 3.123, "Three slots" and Definition 3.124; the route of 3.6(b) against Tre17; the docstrings of `Suggested.lean` against the library's), none shared (longest common run four words, a definition's name); largest share OAI26lib, 8 of 18 locator citations; contents compared with OAI26lib and with OAI26RHE 3.6.5: independent. The eight sections correspond to the library's seven files (Patch.lean gives 3.7 and 3.8), as the filed text numbers them, and the order is forced by the needs lines: 2.3 needs 1.2; 2.4 needs 1.1, 1.2, 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7 (only 1.1 and 1.2 are free). The three layers are the roadmap's own grouping, and the manuscript's order (Lemma 3.122, the selector, two slots, three slots, patches, ratios) is not followed.

Research link: the roadmap is the ternary step of the gate calculus in OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (OAI26RHE Lemma 3.122, Definitions 3.123–3.124, pp. 251–253, read here), as its formal library states it; PressureLawsAndTaggedPacketsPartIX builds the token lemma (the manuscript's Lemma 3.121) on it. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published and personal mathematics and of fit are met for OAI26lib (openai/math, Sharp/Gate, read: tri.sign, decompose, Compatible.close, Game.folio), unrefereed. Field: mathematics (a calculus toward zeros of elliptic L-functions). 1.1(g) and 3.8(d) extend library statements by routes written in the README.

## C01 — Theorem 5.2 of Treil's book is stated on printed page 92, not 93

A reader who opens the book at the page given finds the proof of the cofactor formula and Cramer's rule, but not the statement of Theorem 5.2, which is at the foot of the page before. In the text of Tre17 the running head "92 3. Determinants" stands above §5.1 and Theorem 5.2 (Tre17 line 4746, with the theorem at lines 4788–4790); page 93 (running head at line 4793) carries its proof, Corollary 5.3 (line 4815) and the start of §5.2, whose 2 × 2 inverse ends on page 94. So the three places that give "Theorem 5.2 and Corollary 5.3 (p. 93)" are right for the corollary and one page late for the theorem: the route of 3.6(b) in the README (line 267), the entry [Tre17] under References (line 422), and the `locator` of Tre17 in `sources.toml`. The smallest change is "Theorem 5.2 (pp. 92–93) and Corollary 5.3 (p. 93)" in each. Nothing in 3.6(b) depends on it: the two Cramer identities are also checked by expansion, and I recomputed them (table below).

## N01 — The Summary says PressureLawsAndTaggedPacketsPartX "proves" the gate step, while the Conventions call that part planned

In the first paragraph of the Summary (line 3) the gate step is one that Part X "proves"; under "Words with other meanings" (line 39) the same part is "planned", and PressureLawsAndTaggedPacketsPartV §4.8 at its head says the proofs of its supplies "are left to" Part X. "whose proof is planned in PressureLawsAndTaggedPacketsPartX" would say the same thing in both places.

## Adversarial table

Values are those I computed; "lib" is the declaration of OAI26lib read at the locator.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) triform, 1.1(d) signs | x = 1; x positive with x² = 1; product term without s_p | x·x·x = x, each select = sel(x, 1) = s_p(x) (Part VI 2.7(d)), so s_p(x) − 3s_p(x) = −2s_p(x); at x = 1 both sides 0 since s_p(1) = 0; without the cut 1 − 3·0 = 1 has rate 0 ≠ r_p | true; the Check excludes the uncut variant | none |
| 1.1(b) difference formula, shift | X, Y arbitrary | additivity slot by slot: (X₀−Y₀, X₁, X₂) + (Y₀, X₁−Y₁, X₂) + (Y₀, Y₁, X₂−Y₂) telescopes to tri X − tri Y; shift permutes the three selects | true (lib tri.diff, tri.shift) | none |
| 1.1(c) grading and ink | B = Ge, Le, Mark(l, ·) off the spindle, tracks with M = ℕ × ℝ; hue h | product in B(d₀+(d₁+d₂)); sel(X_i, X_jX_k) in B(d_i+(d_j+d_k)) by the form property; ink: P = V = h, Q = A and P = A, Q = V = h | true (lib tri.grade, ink1) | none |
| 1.1(e) exclusion and shape | rates (0.96, 0.02, 0.02)·r_p; threshold exactly 0.95 | 0.96 > 0.91 = hi(1): first select is the product term; 0.02 < 0.89 = lo(1): the other two vanish; tri = 0. Shape: Σd = r_p from the two rates of a nonzero element; t_j ≤ 0.95 by exclusion on shift_j | true (lib exclude with 0.95·r < d₀, shape) | none |
| 1.1(g) every knife | κ = (0.5, 0.1), c = 0.7; corner knife with c = 0.9 and c = 0.95; c ≥ 1 | need c > t+η and 1−c < t−η: 0.7 > 0.6, 0.3 < 0.4 holds; corner: 0.9 > 0.91 fails, 0.95 > 0.91 and 0.05 < 0.89 hold; max(t+η, 1−t+η) < 1 for every knife since η < t and t+η < 1 | true; (e) is its case | none |
| 1.2(a) keep, flip, clip | ε < ε′; a < b and b ≤ a in clip | keep: a−ε′ < a−ε fixes, a+ε < a+ε′ kills, box = id − 0; flip exchanges the two clauses exactly; clip for a < b: b−ε ≤ b and −(b+ε) < −(a+ε) | true (lib Near.keep, flip, clip) | none |
| 1.2(b) meshes | (δ, H) = (1, 1), (0.4, 1); N without +1 | (1,1): N = 2, labels −2..1, 4 ≤ 6, λ₂ = 2 ∈ (1, 3]; (0.4,1): N = 4, labels −1.6..1.2, 8 ≤ 15, λ₄ = 1.6; general: λ_(−N) ≤ −H−δ, H+δ ≤ λ_N < H+2δ ≤ 3H, 2N < 2y+4 ≤ 6y for y ≥ 1; N = ⌈H/δ⌉ gives λ₁ = 1 = H, strictness fails | true | none |
| 1.2(c) binning, 1.2(d) cover | ticks kδ on [−N, N), s = s′ = −H | Part VI 3.9(d) needs t_(−N) < s and −s′ < t_N: λ_(−N) < −H and H < λ_N; sizes 65g; cover telescopes to high(λ_(−N))x − high(λ_N)x = x − 0 using λ_(−N)r < −Hr and Hr < λ_N r | true (lib Game.mesh, Mesh.cover) | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); 3e^(256ρ)+4 ≤ 7e^(256ρ) ≤ Θ; coarse count ≤ 6e^(512ρ) ≤ e^(600ρ) as 6 ≤ e^(88ρ); fine and out ≤ 48e^(1.01·10⁹ρ) ≤ e^(10¹⁰ρ) | true (lib room, coarse_size, fine_size, out_size) | none |
| 2.3(c), (d) preparation | budgets of the route | lines: 63 ≤ e⁸ ≈ 2981; slopes: 32·10⁵ρ = 3.2·10⁶ρ ≤ 10⁷ρ, 5·10⁴ρ ≤ 10⁵ρ−8; signs: size 32·4ρ = 128ρ, 2e^(−256ρ) ≤ e^(−128ρ), 3ρ+1 ≤ 4ρ; bins: 32000ρ+1 ≤ 10⁵ρ, 900ρ+2 ≤ 1000ρ, e^(600ρ) ≤ e^(890ρ) gives Get(10ρ); together 2ρ+2 ≤ 3ρ−8, 2ρ+1 ≤ 10ρ | true (lib Game.prepare at 2ρ) | none |
| 2.4(a) Total composes; 2.4(b) separation | a = b = 1, λ = −1, μ = 0.5; counts at ρ = 32 | u = true: shelves 1−γ and −0.5−γ, sum 0.5−2γ ≥ −2γ; u = false: −0.5−2γ < −2γ; general: right side = abs(aλ+bμ) − (a+b)γ; abs(shelf) ≤ 3e^(256ρ)+1 ≤ 3Θ; sizes 65·4q = 260q, 32·4q = 128q ≤ 1000q, 65000q ≤ 10⁶q; budgets 3q+1 ≤ 4q, 2q+1 ≤ 3q, e^(2000ρ) ≤ e^(2q−1); rows ≤ e^(2000ρ)·e^(3·10¹⁰ρ) ≤ e^(10¹¹ρ); clipped Spec: min shrinks the left, max enlarges the right, a, b ≥ 0 | true (lib separate, orient, refine_row) | none |
| 2.5(a) Δ | (1,0,0),(0,1,0); swap; constant s | Δ = 1; swapped −1; expansion equals the 3 × 3 determinant with rows (1,1,1), s, t (six terms matched); constant s gives 0 | true | none |
| 2.5(b) second direction | γ = 1/2, s = (1,0,0); γ = 1, s = (1,2,0); γ = 1, s = (2,1,0); γ = −1, s = 0; j = 0 for s = (2,1,0) | j = 0, (a,b) = (0,1): Δ = t₁−t₂ ≥ 1/2 ≥ 1/4; j = 1, shift = (2,0,1), (1,1): Δ = (t₀−t₂)+(t₁−t₂) ≥ 2; j = 2, shift = (0,2,1): Δ = −((t₀−t₂)+(t₁−t₂)) ≤ −2; γ = −1: Δ = 0 < 1; without rotation Δ(s,(2x,x,0)) = 2x − 2x = 0 | true for γ > 0; false for γ ≤ 0 as the Check says (lib pick, using only gap > 0) | none |
| 2.5(c), (d) tiles (headline) | budgets and sizes | ρ+3 ≤ 2ρ; q = 10¹¹ρ gives Spec(1,0,10¹⁷ρ,2) so s₂+γ ≤ s₀; e^(10¹¹ρ) ≤ e^(10¹⁸ρ−ρ−3); second separation sizes 10⁶·10¹⁸ρ = 10²⁴ρ ≤ 10²⁵ρ; raw length 2+2 = 4, cut length 6; pairs of row indices ≤ e^(2·10¹¹ρ); γ² = e^(−512ρ) | true (lib decompose at ρ+1, Tile.length = 6) | none |
| 3.6(b) closeness (headline, `Compatible.close`) | s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2); ρ = 32; ρ small or negative | ζ = (0.1,−0.1,0), σ′ = 0.1, τ = −0.1: ζ₀Δ = 0.1·1 − (−0.1)·0 = 0.1, ζ₁Δ = −0.1·1 − 0.1·0 = −0.1; swapped signs give −0.1 for ζ₀; bound 2·8ε·6Θ/γ² ≤ e^(−ρ)/2 iff 192 ≤ e^((10⁹−10⁷−513)ρ): at ρ = 32, 5.26 − 3.168·10¹⁰ ≤ −16416; for ρ ≤ 0.05 the claim holds trivially (entries in [0, 0.95], e^(−ρ) ≥ 0.95), so ρ ≥ 32 is the definition of a resolution, not a need of the inequality | true (lib cramer, det_small, Compatible.close) | none |
| 3.6(c), (d) | v·s below λ−4ε, above λ+4ε | below: v·s+2ε < λ ≤ λ+ε, both high cuts kill, box 0; above: λ+ε < v·s−2ε, both fix, box y − y = 0; cover: abs(v·s) ≤ 3Θ and −8Θ ≤ −3Θ−2ε, out mesh radius 8Θ | true (lib Near.label, Near.cover, Fits.sum, Fits.compatible) | none |
| 3.7(a)–(c) patches | shares (1/3,1/3,1/3), (0.95,0.05,0); v_j = 0 and v_j > 0 | e^(−32) < 0.05 < 1/3: Spare fixes only the third child at (0.95,0.05,0); v_j = 0 gives σ_j ≤ e^(−ρ), so Z_j = Z′_j = x^tile_j and m_j = 0 with T(0,0) = A; v_j > 0: q = (i_j, v_j r_p) is a point and abs(r_q/r_p − σ_j) ≤ e^(−ρ) | true (lib Replaces.ink, Replaces.track, Funded) | none |
| 3.8(a) pages, signs | ρ = 32; constants 1, 0, 2; characteristic 2, 3 | e^(2·10¹¹ρ)·e^(2·10¹⁰ρ) = e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ) (7.04·10¹² ≤ 3.2·10¹³); 0 is integer of size 0 with 0² ≠ 1; 2 ∈ {1, −1} iff 3 = 0 | true (lib pages_size, Sign.int, Sign.sq) | none |
| 3.8(c), (d) reference folio (headline) | characteristic 0, 3, 2 | Σ_π value = Σ_t tri_w(E_t.x) = tri_w(v,v,v) = −2·s_p(e v); char 3: (−2)^(−1) = 1; char 2: −1 = 1, v ≡ 1, s_p(1) = 0 and (−2)^(−1) = 0, so 0 = 0 | true; (c) is lib Game.folio under CharZero, (d) follows by the same route with the one case split | none |
| Conventions, lines | l = (0; 0, 1) | other = (0;1,2); meet(l,false) = (0;0,1), meet(l,true) = (0;0,2); away = (0;1,2), (0;2,1), forking (0;1,0), (0;2,0); 7·3·2 = 42 lines | agrees with Part VI 1.4, Checks | none |

## Verified sound

- **Principles.** No route-specific shortcut (1.1(g), 2.5(b) and 3.8(d) are stated in the general form, the filed cases beside them); nothing of Parts V and VI is restated; supply is downward only; no copied passage; no algorithm; no sorry'd data and no `set_option`.
- **Sources (8 sampled sections, all of the roadmap).** Every declaration name on the eight Locators lines exists in the cited file of OAI26lib (Triform 33 names, Binning 16, Preparation 22, Separation 24, Triangle 17, Simplex 16, Patch 13 + 12), and the statements agree with the README's, hypothesis for hypothesis (OAI26lib Triform lines 62–236, Binning 23–149, Preparation 20–176, Separation 23–262, Triangle 20–180, Simplex 21–78, Patch 19–206). OAI26RHE: Lemma 3.122 on printed p. 251, Definition 3.123 and the paragraph after it on p. 252, "Three slots" on pp. 252–253, Definition 3.124 and its claim on p. 253 (OAI26RHE lines 12806, 12881, 12898, 12932, 12944); each comparison sentence describes what is there. Tre17: Corollary 5.3 on p. 93, the 2 × 2 inverse on pp. 93–94 (C01 for Theorem 5.2). The status of 3.8(c): Game.folio is a term under `CharZero`, used only for `(-2 : K) ≠ 0`.
- **Library names at the pin.** `Fintype.sum_prod_type` (Mathlib/Data/Fintype/BigOperators.lean), `Int.ceil` (Mathlib/Algebra/Order/Floor/Defs.lean), `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two` (Mathlib/LinearAlgebra/Matrix/Adjugate.lean), `Matrix.det_fin_two` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `dotProduct` (Mathlib/Data/Matrix/Mul.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean), `Filter.Eventually` (Mathlib/Order/Filter/Defs.lean). The seven backticked names of the README's own (`Interior`, `gap`, `radius`, `accuracy`, `labelDet`, `Compatible`, `Compatible.close`) are all declared in `Suggested.lean`.
- **Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean`: one warning, `declaration uses sorry` at `Compatible.close`; nothing else. The elaborated type of each of the 7 declarations equals its README statement; no section variable is in play.
- **Headline theorems.** Four in the Summary: signs (1.1(d)), decomposition into tiles (2.5(d)), compatible shares are close (3.6(b)), the reference folio (3.8(c)–(d)). The third is stated; the other three are named in the module docstring as not statable, with the missing carriers (stages, points, the selector, watches, live games, cut words, boxes), which only the open roadmaps PressureLawsAndTaggedPacketsPartV and PartVI plan and neither pinned library has (no stage calculus in the pinned Tau Ceti). No stand-in is stated.
- **Padding.** One-tactic probe on a separate copy of the file, for its one sorried theorem: `simp` (no progress), `rfl`, `infer_instance`, `simp_all` with every definition unfolded, and `linarith` each fail. The five definitions are all used by the theorem. Nothing to delete.
- **Duplication.** No roadmap on main or open, and neither pinned library, has a triform, a corner knife, a reference folio, `labelDet` or the closeness statement; the only other occurrences are the citations of this roadmap by PressureLawsAndTaggedPacketsPartIX, PartVI and PartV. Regular maps are defined in 1.1(a) because PartVI at its head has maps linear for R and no separate notion. Cramer's rule and the dot product are cited from Mathlib, not restated.
- Overlap check: read PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartV (and the accepted design of PressureLawsAndTaggedPacketsPartVII); nothing shared: the selector, forms, boxes, tracks and cut words are PartVI's and cited; corrections and tokens are PartIX's; the tie and the power lemma are PartVII's.
- **Dependency check.** `depcheck: 109 roadmaps, 499 edges, 0 problem(s)`; no UPWARD or CYCLE line. PartVII, PartIX and PartX appear only as boundaries, consumers and disclaimers, never on a needs line.
- **Section check.** `sections: 0 finding(s)` (citations of PartV and PartVI read at the heads of the pull requests that add them); every section has a needs line in the full-name-and-sign form.
- **Consumer.** PressureLawsAndTaggedPacketsPartIX at its head cites 1.1(a), (b), (d), (f), 2.3(a), 2.5(a), (c), 3.6(a), 3.7(a), 3.8(a)–(c) of this roadmap; each exists here and states what that part says it takes.
- Downstream use: the reference folio (3.8(c), the statement PartIX consumes), 7 clauses: live game → PartV §2.4(b); Get at budget ρ + 1 → PartV §2.4(a), (c); resolution → 2.3(a); sign → 3.8(a); folio of patches → 3.8(a), 3.7(a), 2.5(a); Sound of a folio → 3.8(a) with value from 3.7(a) and the triform 1.1(a); watch of the scope → PartV §2.4(a). In Lean: not statable, the carriers being in no pinned library; the docstring says so correctly.
- Downstream use: the triform's difference formula and identity on signs (1.1(b), (d)), 4 clauses: stage and point → PartV §2.3(d), (e); selector of the corner knife → PartVI §2.7; positive element → PartV §2.3(e); slice at a point → Conventions. Not statable, same reason.
- Downstream use: closeness of compatible shares (3.6(b)), 5 clauses: interior triples → 1.1(a) `Interior`; label bound 3Θ → 2.3(a) `radius`; Δ ≥ γ² → 2.5(a) `labelDet`, 2.3(a) `gap`; compatibility within 4ε → 3.6(a) `Compatible`, `accuracy`; the weighted mean → Mathlib `dotProduct`. Stated as `Compatible.close`; it elaborates with exactly the README's hypotheses.
- Filed text: 8 sections compared (and the scope, statuses, owned-elsewhere, notation and sources paragraphs of board issue 40984); departures: none. Each of §§1–8 is carried clause by clause with its status (T1 throughout, §8(c) "proved in the collection's Lean development" kept); the general forms 1.1(g), 2.5(b) for every γ > 0, the label form of 3.6(a)–(b) and 3.8(d) stand beside the filed statements, which are said to follow; the filed placement of regular maps in Part VI follows the text to 1.1(a) because Part VI has no such notion; the end goal of the Summary is the filed one.

### Supplier citations

V and VI stand for PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, read at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | V §2.3 | yes | yes | stages, ports, rates, positive, points, hues; product by −1 keeps Tot |
| 1.1 | V §2.4 | yes | yes | watches as K-algebra maps, for (f) |
| 1.1 | VI §1.2 | yes | yes | (b): A is All and an ideal |
| 1.1 | VI §1.3 | yes | yes | (a) products of Ge, Le; (b) one rate; (d) s_p(1) = 0; (e) markers |
| 1.1 | VI §1.5 | yes | yes | (a) linear maps, Hardy; forms; (c) location with 0 ≤ a ≤ r |
| 1.1 | VI §1.6 | yes | yes | tracks, T(j,a)·T(k,b) ⊆ T(j+k,a+b), each All |
| 1.1 | VI §2.7 | yes | yes | (b) form of rate r_p; (c) regimes; (d) unit; every knife |
| 1.2 | V §2.3 | yes | yes | Slope, Mark |
| 1.2 | V §2.4 | yes | yes | live games, Get |
| 1.2 | VI §1.3 | yes | yes | (e) safety for compatible lines, the two cut laws at a rate |
| 1.2 | VI §1.4 | yes | yes | (b) monotone slopes, cuts at a point; (c) boxes; (d) box gives slopes |
| 1.2 | VI §3.9 | yes | yes | (d) bins: b − a ≤ e^g, size 65g, the two slope hypotheses |
| 2.3 | V §2.3 | yes | yes | lines on an axis, Mark at a point |
| 2.3 | V §2.4 | yes | yes | (b) compact clause e^(32g); (c) bind, both, batch |
| 2.3 | VI §1.3 | yes | yes | marker monotonicity |
| 2.3 | VI §1.4 | yes | yes | (d) difference of two takes is a box |
| 2.3 | VI §3.9 | yes | yes | (a) sizes; (b) one cut, 32g; (c) scatter |
| 2.3 | VI §3.13 | yes | yes | (a) words over another axis keep Mark, commute with high and box |
| 2.4 | V §2.4 | yes | yes | rules of Get |
| 2.4 | VI §1.4 | yes | yes | (a) forks of meet and away; (b) slopes along forks |
| 2.4 | VI §3.9 | yes | yes | (c) scatter on other(l), size 32g, slope e^(−32g) |
| 2.4 | VI §3.13 | yes | yes | words, length, Reads, chaining |
| 2.5 | V §2.4 | yes | yes | rules of Get |
| 2.5 | VI §1.3 | yes | yes | (e) compatible lines |
| 2.5 | VI §1.4 | yes | yes | (c) box of a rate lands in the two markers, a ≤ b |
| 2.5 | VI §3.9 | yes | yes | (a) size monotone |
| 2.5 | VI §3.13 | yes | yes | (a) rates kept, slopes kept on other axes |
| 3.6 | V §2.3 | yes | yes | rooted elements, markers |
| 3.6 | V §2.4 | yes | yes | values of a watch positive and rooted |
| 3.6 | VI §1.3 | yes | yes | (e) the two cut laws |
| 3.6 | VI §1.4 | yes | yes | (b) slope at a slice of rate r ≥ 0 |
| 3.6 | VI §3.13 | yes | yes | (a) commuting boxes |
| 3.7 | V §2.3 | yes | yes | hues, points |
| 3.7 | V §2.4 | yes | yes | watches |
| 3.7 | VI §1.6 | yes | yes | (a) Like at a point; T(0,0) = A |
| 3.7 | VI §3.13 | yes | yes | (a) words keep All ports, are linear |
| 3.8 | V §2.3 | yes | yes | hues are ideals |
| 3.8 | V §2.4 | yes | yes | Get; positive values |
| 3.8 | VI §1.2 | yes | yes | (b) ideal ports are scalar |
| 3.8 | VI §1.3 | yes | yes | (d) s_p(1) = 0 |
| 3.8 | VI §1.6 | yes | yes | Like, tracks scalar |
| 3.8 | VI §3.9 | yes | yes | (a) size 0 gives size ρ |

Citations outside needs lines, also resolved: PressureLawsAndTaggedPacketsPartV §4.8(b) (focus modes admit O_K[1/2]); PressureLawsAndTaggedPacketsPartVI §§1.5(f), 2.7(e), 2.8(b); PressureLawsAndTaggedPacketsPartVII §§1.1(a) (the tie, Near(r, a)) and 2.7 (the power lemma at 2), in its accepted design on the board; PressureLawsAndTaggedPacketsPartIX 1.1–1.3, 1.3(b), 3.8; RankAndOrderOfVanishing §4.1 (the statement P(σ)); DispersiveHarmonicAnalysis §2.2 (bilinear Fourier multipliers), on main.

## Not verifiable

- That the source library's Game.folio is free of `sorry` through all its imports: the library was read as text and not built; the README makes the same reservation in its Conventions.
- The near-match search by docstring was not available; the duplication audit rests on searches by object of the pinned libraries and of the roadmaps.
- Automatic checks set aside as false positives: one lead, that PressureLawsAndTaggedPacketsPartVII §1.1 is found nowhere; that part is an accepted design on the board and in the merge order before this roadmap, its §1.1(a) defines the tie, and the README cites it only as a boundary.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` reuses the names `Interior`, `gap`, `radius`, `Compatible` and `Compatible.close` of openai/math (Apache-2.0), files Gate/Triform.lean, Preparation.lean and Simplex.lean; the statements are unbundled (no Resolution or Triangle structure), the two exponential bodies coincide.
- Licence: the eight sections correspond one to one to the seven files of the source library's Gate folder, as the filed text of board issue 40984 numbers them; the order is forced by the needs lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9f2220fd96a928f6abaa139d98becb9a9c485ec7", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
