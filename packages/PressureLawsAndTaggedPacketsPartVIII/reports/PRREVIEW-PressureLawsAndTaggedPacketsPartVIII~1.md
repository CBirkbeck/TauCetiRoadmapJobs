# Review of PressureLawsAndTaggedPacketsPartVIII (pull request #8441 at 1ff870e)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, on wording rather than mathematics: a comparison sentence in the locators of 2.4 restates the manuscript's own sentence on its two-axis construction clause by clause. The mathematics held up: every statement, Check, constant and budget inequality was recomputed and holds, the locators of all eight sections were confirmed in the formal library, the manuscript and Treil, and every citation of Parts V and VI states what is used. There is one small correction (the description's dependency paragraph), no format notes, and one licence fact for the human reviewers.

## R01 (P2) — The comparison sentence in the locators of 2.4 restates the manuscript's description of its two-axis construction clause by clause

The project licenses the roadmap as its own text, so no sentence may reproduce a source's expression, and that includes a close paraphrase. In the Locators paragraph of 2.4 (line 200) the sentence beginning "The manuscript uses two axes for each slot: on the first it gives the other two slots slopes of strictly opposite signs, records their octaves and puts the slot itself in a unit bin, …" follows the manuscript's paragraph "Three slots" (OAI26RHE, p. 252, OAI26RHE lines 12902–12905). Both run through the same five clauses in the same order: two axes per slot; opposite signs on the first axis; octaves recorded; a unit bin for the slot; a strictly negative slope on the second axis. Only the variable names x, y, z are swapped for words. The longest verbatim run is five words ("slopes of strictly opposite signs"). The other comparison sentences (2.5, 3.6, 3.7, 3.8) summarise or restate a definition and are fine.

The smallest repair is to rewrite that sentence in the roadmap's own words, for example: "In the manuscript every slot is isolated with two axes of its own, by splitting according to the sign of slopes and recording the bins of their sizes (OAI26RHE, the paragraph "Three slots", pp. 252–253); the library's rows work on one axis instead, …", with the rest of the sentence unchanged.

## C01 — The description's dependency paragraph names no supplier, and its last clause is false

The paragraph opens "Dependencies (the roadmaps the README cites by name and section, …)" but lists nothing. It ends "everything else named in the README is a consumer, not a prerequisite". The README also names roadmaps that are not consumers: PressureLawsAndTaggedPacketsPartVII (a boundary), and NoPatchRuleByDiagonalization, ActivationOfProjectedProductsPartIV and ObstructionToMixing (named only to tell their terms apart from this roadmap's). The two suppliers, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, appear only inside the 27-entry merge-order list. Suggested text: "Dependencies: PressureLawsAndTaggedPacketsPartV §§2.3–2.4 and PressureLawsAndTaggedPacketsPartVI §§1.2–1.6, 2.7, 3.9 and 3.13, both open and in the merge order below. The other roadmaps the README names are consumers or end goals (PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartX, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), a boundary (PressureLawsAndTaggedPacketsPartVII) or named for comparison and disambiguation only."

## Verified sound

| statement | instances tried | values computed (README / recomputed) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b) triform, shift, difference formula | X = (a, b, c); shift₁; telescoping X → Y | shift₁ permutes the three select terms; three slot differences sum to tri(X) − tri(Y) / same | holds | none |
| 1.1(c) grading, ink | Ge, Le, Mark off spindle, track with M = ℕ × ℝ; hue h | form property with P = B(d_i), Q = B(d_j + d_k); ink via P = V = h, Q = A / same | holds | none |
| 1.1(d) signs (headline) | x = 1; positive x with x² = 1 | s_p(x) − 3s_p(x) = −2s_p(x); at x = 1 gives 0 = −2·s_p(1), s_p(1) = 0 / same | holds | none |
| 1.1(e) exclusion and shape | rates (0.96, 0.02, 0.02)·r_p; threshold c = 0.9 | first select = product (0.96 > 0.91), others 0 (0.02 < 0.89), tri = 0; c = 0.9 inadmissible as 0.91 ≮ 0.9 | holds | none |
| 1.1(g) every knife | κ = (0.5, 0.1), c = 0.7; c ≥ 1 | d₀ > 0.7r > 0.6r = hi; d₁ < 0.3r < 0.4r = lo; max(t+η, 1−t+η) < 1 / same | holds | none |
| 1.1(f) at a watch | finite J, J′; sums over c, b, a | slot 2, 1, 0 additivity gives tri_w(X) / matches library Watch.tri_sum | holds | none |
| 1.2(a) Near laws | keep with a = 0, ε = 1, ε′ = 2; clip with a < b | high(l, −2) fixes (−2 < −1), high(l, 2) kills (1 < 2), box = x; −(b+ε) < −(a+ε) | holds | none |
| 1.2(b) meshes | (1, 1); (0.4, 1); variant N = ⌈H/δ⌉ | N = 2, labels −2…1, λ₂ = 2; N = 4, 8 ≤ 15 labels; variant λ₁ = 1 = H breaks H < λ_N | holds | none |
| 1.2(c)–(d) binning, cover | bins of PartVI §3.9(d) with a = −N, b = N | 2N ≤ e^g; t_(−N) < −H, H < t_N; telescoping high(l, λ_(−N)) − high(l, λ_N) = x − 0 | holds | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); coarse ≤ 6e^(16384) < e^(19200); 3e^(8192)+4 ≤ Θ | holds | none |
| 2.3(d) preparation budgets | ρ = 32 | 2ρ+2 = 66 ≤ 3ρ−8 = 88; 900ρ+2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 42 lines ≤ e⁸ ≈ 2981 | holds | none |
| 2.4 orientation | a = b = 1, λ = −1, μ = 0.5 | u = true, shelves 1−γ, −0.5−γ, sum 0.5−2γ ≥ −2γ; other orientation −0.5−2γ < −2γ | holds | none |
| 2.4(b) separation counts | ρ = 32, q ≥ 10¹⁰ρ | fences ≤ 2e^(38400) ≤ e^(64000); rows ≤ e^(64000+9.6·10¹¹) ≤ e^(3.2·10¹²); e^(2000ρ) ≤ e^(2q−1) | holds | none |
| 2.5(a) Δ | e₀, e₁; expansion | Δ(e₀, e₁) = 1, Δ(e₁, e₀) = −1; six terms equal det of rows (1,1,1), s, t | holds | none |
| 2.5(b) second direction | γ = ½, s = (1,0,0); γ = 1, s = (1,2,0), (2,1,0); γ = −1, s = 0 | Δ = t₁−t₂ ≥ ½ ≥ ¼; Δ ≥ 2; Δ ≤ −2; Δ = 0 < 1 = γ² (γ > 0 needed) | holds | none |
| 2.5(d) decomposition (headline) | budgets and sizes | ρ+3 ≤ 2ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ−ρ−3); 10¹⁷ρ ≤ 10¹⁸ρ; 10²⁴ρ ≤ 10²⁵ρ; words 2+2 = 4, cut 6 | holds | none |
| 3.6(b) closeness (headline, Lean) | s = (1,0,0), t = (0,1,0), u = (.5,.3,.2), v = (.4,.4,.2) | ζ₀Δ = 0.1, ζ₁Δ = −0.1 match ζ; swapped variant −0.1; margin 192 ≤ e^((10⁹−10⁷−513)ρ) | holds | none |
| 3.6(b) negative control | s = t = 0 (Δ = 0), λ = μ = 0 | (⅓,⅓,⅓) and (0.9, 0.05, 0.05) both compatible, differ by 0.567 > e^(−32): Δ hypothesis needed | holds | none |
| 3.6(c) labels of a sliced triform | v·s < λ−4ε; v·s > λ+4ε | v·s+2ε < λ: both cuts kill; λ+ε < v·s−2ε: both fix; cover −8Θ ≤ −3Θ−2ε | holds | none |
| 3.7(c) Funded | prec = 0; prec = ρ at (⅓,⅓,⅓) | every coordinate ≤ 0.95 ≤ e⁰ forces m = 0, so k = 0; at prec ρ any m with Σm = k | holds | none |
| 3.8(a) pages | ρ = 32 | e^(6.4·10¹²)·e^(6.4·10¹¹) = e^(7.04·10¹²) ≤ e^(3.2·10¹³) | holds | none |
| 3.8(c)–(d) reference folio (headline) | char 0, 2, 3; constant 2 | char 2: v = 1, s_p(1) = 0, (−2)⁻¹ = 0, 0 = 0; char 3: (−2)⁻¹ = 1; 2 is a sign iff 3 = 0 | holds | none |
| Suggested.lean `Compatible.close` | one-tactic probes; `#check @` | simp_all, positivity, nlinarith fail; all six hypotheses kept; `labelDet ![1,0,0] ![0,1,0] = 1` by simp | not padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, Tot laws, ports, points, hues |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches for 1.1(f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ is All, ideal ports scalar (1.2(b)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge/Le products, one rate, s_p(1) = 0 |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | linear maps, Hardy, forms, location of an input with 0 ≤ a ≤ r |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks with T(j,a)·T(k,b) ⊆ T(j+k, a+b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector form, rate r_p, regimes, unit; every knife |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | high-cut laws at a rate (1.3(e)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | Slope monotone, boxes, matched box slopes |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | bins on [a, b) with b − a ≤ e^g, size 65g |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Mark, Slope |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | compact move e^(32g), batch rule |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | marker laws |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | two matched cuts give a matched box |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | sizes, one cut 32g, scatter 32g |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | words over j commute with high, box on axis i |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | lines, Slope |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | forks of meet and away |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | scatter on turn(l, u) at 0 |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | reads chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Mark safe for compatible lines |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get rules |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | compatible lines (1.3(e)) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | box lands in Mark(l, a·r) ∩ Mark(−l, −b·r) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | size monotone (3.9(a)) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | reads keep slopes on other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | rooted, Mark |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watch values positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | high cuts at a rate |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | slope at a slice of rate r ≥ 0 |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | axis-1 word commutes with axis-0 box |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like gives s_p x − s_p y ∈ χ; T(0,0) = A |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | words keep All ports |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | lies on, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get, watches |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ideal port scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | s_p(1) = 0 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like is "lies on"; tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | sign of size 0 has size ρ |

Downstream use: reference folio 3.8(c)–(d) (consumed by PressureLawsAndTaggedPacketsPartIX §1.3(b)), 7 clauses: field K / char 0 → Mathlib `CharZero`; live game → PressureLawsAndTaggedPacketsPartV §2.4(b); resolution → 2.3(a); sign → 3.8(a); folio and pages → 3.8(a), 2.5(d), 3.6(a), 3.7(a); Sound → 3.8(a), 2.5(a), 3.7(a), 1.1(a), PressureLawsAndTaggedPacketsPartVI §§1.4, 2.7, 3.13; (−2)⁻¹ → Mathlib inverse.
Downstream use: decomposition 2.5(d), 6 clauses: live game → PressureLawsAndTaggedPacketsPartV §2.4(b); integer signal of size ρ → PressureLawsAndTaggedPacketsPartV §2.4(a); tiles → 2.5(a); tile index → 2.4(b), 2.5(d); Total → 2.4(a), 1.1(f); Sound of a tile → 2.5(a).
Downstream use: closeness 3.6(b), 6 clauses: label triples with |s_j| ≤ 3Θ → 2.3(a), 2.4(a); Δ ≥ γ² → 2.5(a), 2.3(a); compatible → 3.6(a); interior → 1.1(a); ε → 2.3(a); weighted mean → Mathlib `dotProduct`. Stated in Lean as `Compatible.close`; the statement written against these definitions needed no extra hypothesis.

- Source locators checked against the text: all eight OAI26lib file locators (about 150 declaration names, every one present at commit 25d68c0, no `sorry`, `Game.folio` carries `[CharZero K]` and inverts −2 only); OAI26RHE Lemma 3.122 (p. 251), Definition 3.123 and the paragraph after it (p. 252), "Three slots" (pp. 252–253) and Definition 3.124 with its claim (p. 253), printed numbers read from the running heads; Tre17 Chapter 3, Theorem 5.2 (pp. 92–93), Corollary 5.3 (p. 93) and §5.2 (pp. 93–94).
- Library declarations opened at the pin: `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two` (Mathlib/LinearAlgebra/Matrix/Adjugate.lean), `Matrix.det_fin_two` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `dotProduct` in the root namespace (Mathlib/Data/Matrix/Mul.lean), `Fintype.sum_prod_type` (Mathlib/Data/Fintype/BigOperators.lean); the pinned Tau Ceti has no stage, triform or folio (its "folio" hits are portfolios in finance).
- Cross-roadmap citations resolved: 44 *Needs* citations (table above) at PressureLawsAndTaggedPacketsPartV aa68aba and PressureLawsAndTaggedPacketsPartVI 513bead; boundary and consumer citations PressureLawsAndTaggedPacketsPartVII §§1.1(a), 2.7; PressureLawsAndTaggedPacketsPartIX §§1.1–1.3, 1.3(b), 3.8; PressureLawsAndTaggedPacketsPartV §4.8(b); PressureLawsAndTaggedPacketsPartVI §2.8(b); RankAndOrderOfVanishing §4.1; DispersiveHarmonicAnalysis §2.2: all found as described. Regular maps are defined here and Part VI has no such notion, so stating them here is the right repair of the filed citation.
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 109 roadmaps, 499 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s) against 5417c4d6ebdd". No supplier gap and no fingerprint change.
- Elaboration: `lake env lean` on Suggested.lean gives only the `sorry` warning (line 93); a probe copy with `#check @Compatible.close` shows every binder kept and matching 3.6(b); the README's generality equals the Lean's.
- Filed text: 8 sections compared (board issue 40984, §§1–8, with its end goal); departures: none. Additions beyond it, reviewed and true: regular maps stated in 1.1(a); 1.1(g); 2.5(b) for every γ > 0; 3.6(b) for arbitrary label triples and reals λ, μ; 3.8(d).
- Overlap check: read PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartIV; nothing shared (Part IX cites the shares, tiles, patches and folios from here; Part VII's tie, Near(r, a) and Row are other objects; Part IV's meshes are meshes of a shell).
- metadata.toml: topic math.NT with `core = true`, which is right for what the roadmap builds.

Source independence: 20 passages compared with 3 sources (the 8 sampled sections against their OAI26lib files, 5 manuscript passages, 2 in Tre17, and 5 further prose passages: the Conventions on the corner knife, the routes of 1.1(d), 2.5(b) and 3.6(b), and the docstring of `Compatible.close`); one close paraphrase (R01), otherwise none shared. Largest share is OAI26lib, 8 of 18 locators (OAI26RHE 8, Tre17 2). Contents compared with OAI26lib's Gate files: the sections match its seven files one to one (Patch.lean split into 3.7 and 3.8), in an order the *Needs* lines force (2.3 ← 1.2; 2.4 ← 1.1, 1.2, 2.3; 2.5 ← 2.4; 3.6 ← 2.5; 3.7 ← 3.6; 3.8 ← 3.7), as filed; the layers are the roadmap's own grouping, and the manuscript's order is not followed.

Research link: the layers restate the ternary step (Lemma 3.122, Definitions 3.123–3.124 and the paragraph "Three slots") of OpenAI's unrefereed 2026 manuscript on the Riemann hypothesis for elliptic curves over ℚ. PressureLawsAndTaggedPacketsPartIX uses it toward the gate step. No refereed source found; this rests on the README's Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published and personal mathematics and fit: the central notions and headlines are OAI26lib declarations (tri.sign, decompose, Compatible.close, Game.folio); 3.8(d) and the other general forms only drop a library hypothesis, with the derivation written. Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Sections 1.1–3.8 restate, file by file, OAI26lib's Gate/Triform, Binning, Preparation, Separation, Triangle, Simplex and Patch.lean (openai/math at 25d68c0, Apache-2.0), with the routes adapted from its proofs. `Interior` and `Compatible.close` in Suggested.lean share their names with that library's declarations.
