# Review of PressureLawsAndTaggedPacketsPartVIII (pull request #8441 at a22628c)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (a comparison sentence in the locators of 2.4 that followed the manuscript clause by clause) is repaired, and so is its small correction on the description's dependency paragraph. The whole roadmap was read again: every statement, Check, constant and budget inequality was recomputed and holds, the locators of all eight sections were confirmed in the formal library, the manuscript and Treil, and every citation of Parts V and VI states what is used. There is one small correction (one verb in the description) and no format note; one licence fact is left for the human reviewers.

## C01 — The description says PressureLawsAndTaggedPacketsPartX "proves" a step that the README says it is planned to prove

In the description's paragraph **Why Tau Ceti wants it.**, the clause on PressureLawsAndTaggedPacketsPartX says that it "proves" the step of the argument which PressureLawsAndTaggedPacketsPartV states. The README's Summary says that PressureLawsAndTaggedPacketsPartX "is planned to prove" it, and that roadmap is neither on main nor an open pull request. A reader of the description alone would take that step for a proved theorem of an existing roadmap. Text that would be right: replace "which proves" in that clause by "which is planned to prove", leaving the rest of the clause as it is.

## Verified sound

Earlier findings at this head:

- R01 of the previous review (the sentence in the locators of 2.4): repaired. The sentence now reads "In the manuscript each slot is isolated from the other two on a pair of axes reserved for it, by sorting slopes according to their sign and binning them by size". Set beside OAI26RHE lines 12902–12905 it is a one-clause summary: the manuscript's five clauses (two axes per slot, opposite signs, octaves, a unit bin, a negative slope on the second axis) are no longer followed in order, no run of three consecutive words is shared, and what it says is true of the passage (six axes, two per slot; signs, octaves and unit bins).
- C01 of the previous review (the description's dependency paragraph): repaired. The paragraph now names PressureLawsAndTaggedPacketsPartV §§2.3–2.4 and PressureLawsAndTaggedPacketsPartVI §§1.2–1.6, 2.7, 3.9 and 3.13 and sorts the other roadmaps into consumers, end goals, a boundary and names used for disambiguation, which is what the README shows.

| statement | instances tried | values computed (README / recomputed) | result | change |
| --- | --- | --- | --- | --- |
| Conventions, lines witness | l = (0; 0, 1) | other (0;1,2); meet false (0;0,1), true (0;0,2); away (0;1,2), (0;2,1) fork (0;1,0), (0;2,0) / same | holds | none |
| 1.1(a)–(b) triform, shift, difference | X = (a, b, c), shift₁ = (b, c, a) | select terms permuted; three slot differences telescope to tri(X) − tri(Y) / same | holds | none |
| 1.1(c) grading and ink | Ge, Le, Mark off spindle, tracks M = ℕ × ℝ | sel(X_i, X_jX_k) ∈ B(Σd) with P = B(d_i), Q = B(d_j + d_k); ink with P = V = h, Q = A | holds | none |
| 1.1(d) signs (headline) | x = 1; x positive, x² = 1 | x³ = x, sel(x, 1) = s_p x, s_p x − 3s_p x = −2s_p x; x = 1: 0 = −2·0 | holds | none |
| 1.1(e) exclusion and shape | rates (0.96, 0.02, 0.02)r_p | 0.96 > 0.91 first select = product; 0.02 < 0.89 others 0; tri = 0; t_j ≤ 0.95 by exclusion on shift_j | holds | none |
| 1.1(g) every knife | κ = (0.5, 0.1), c = 0.7; corner, c = 0.9 | c > 0.6 and 1 − c < 0.4; max(t+η, 1−t+η) < 1; 0.905 lies in [0.89, 0.91] so c = 0.9 fails | holds | none |
| 1.1 Check, product term uncut | (1, 1, 1) | 1 − 3s_p(1) = 1, rate 0 ≠ r_p | holds | none |
| 1.2(a) Near laws | keep, flip, clip with a < b | a − ε′ < a − ε fixes, a + ε < a + ε′ kills; flip swaps clauses; −(b+ε) < −(a+ε) | holds | none |
| 1.2(b) meshes | (1, 1); (0.4, 1); N without + 1 | N = 2, labels −2…1, λ₂ = 2 ∈ (1, 3]; N = 4, 8 ≤ 15, λ₄ = 1.6; variant λ₁ = 1 = H | holds | none |
| 1.2(c)–(d) binning, cover | ticks kδ on [−N, N), s = s′ = −H | 2N ≤ e^g; t_(−N) < −H, H < t_N; telescopes to x − 0 | holds | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); coarse ≤ 6e^(16384) < e^(19200); 7e^(256ρ) ≤ Θ | holds | none |
| 2.3(d) preparation | budgets at ρ = 32 | 2γ ≤ e^(−128ρ); 3ρ+1 ≤ 4ρ; 900ρ+2 ≤ 1000ρ; 32000ρ+1 ≤ 10⁵ρ; 66 ≤ 88 ≤ 120; 42 ≤ 63 ≤ e⁸ | holds | none |
| 2.4 orientation | a = b = 1, λ = −1, μ = 0.5 | u = true; shelves 1 − γ, −0.5 − γ; sum 0.5 − 2γ ≥ −2γ; other orientation −0.5 − 2γ < −2γ | holds | none |
| 2.4(b) separation | third slot, clip, counts | scatter slope e^(−128q) < 2γ, so 2γ comes from Prepared (as the route says); min via flip-clip-flip; 2e^(1200ρ)·e^(3·10¹⁰ρ) ≤ e^(10¹¹ρ) | holds | none |
| 2.5(a) Δ | e₀, e₁; expansion | Δ(e₀, e₁) = 1, Δ(e₁, e₀) = −1; six terms equal det of rows (1,1,1), s, t | holds | none |
| 2.5(b) second direction | γ = ½, s = (1,0,0); γ = 1, s = (1,2,0), (2,1,0); γ = −1, s = 0 | Δ = t₁ − t₂ ≥ ½; Δ ≥ 2; Δ ≤ −2; j = 0 fails at t = (2x, x, 0); Δ = 0 < 1 | holds | none |
| 2.5(d) decomposition (headline) | budgets, sizes | ρ+3 ≤ 2ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ−ρ−3); 10⁶·10¹¹ρ = 10¹⁷ρ ≤ 10¹⁸ρ; 10²⁴ρ ≤ 10²⁵ρ; 2+2 = 4, 4+2 = 6 | holds | none |
| 3.6(b) closeness (headline, Lean) | s = e₀, t = e₁, u = (.5,.3,.2), v = (.4,.4,.2) | ζ₀Δ = 0.1, ζ₁Δ = −0.1; swapped variant −0.1; 96εΘ/γ² ≤ e^(−ρ)/2 iff ln 192 ≤ (10⁹−10⁷−513)ρ | holds | none |
| 3.6(b) without the Δ hypothesis | s = t = 0, λ = μ = 0 | (⅓,⅓,⅓) and (0.9, 0.05, 0.05) both compatible, differ by 0.567 > e^(−32) | hypothesis needed | none |
| 3.6(c) labels | v·s < λ − 4ε; v·s > λ + 4ε | v·s + 2ε < λ: both cuts kill; λ + ε < v·s − 2ε: both fix; −8Θ ≤ −3Θ − 2ε | holds | none |
| 3.7(b)–(c) hue and track laws | v_j = 0; v_j > 0 | σ_j ≤ e^(−ρ) gives Z_j = x^tile_j, m_j = 0, T(0,0) = A; r_q/r_p = v_j within e^(−ρ) of σ_j | holds | none |
| 3.7 Checks | prec = 0; share (0.95, 0.05, 0) | 0.95 ≤ e⁰ forces m = 0, k = 0; only third coordinate ≤ e^(−ρ) | holds | none |
| 3.8(a) pages | ρ = 32 | e^(6.4·10¹²)·e^(6.4·10¹¹) = e^(7.04·10¹²) ≤ e^(3.2·10¹³) | holds | none |
| 3.8(c)–(d) reference folio (headline) | char 0, 2, 3; constants 0 and 2 | char 2: v = 1, s_p(1) = 0, (−2)⁻¹ = 0, 0 = 0; char 3: (−2)⁻¹ = 1; 2 is a sign iff 3 = 0 | holds | none |
| `Compatible.close` in Lean | `simp_all`, `exact?`, `nlinarith`, `positivity`; `#check @` | none closes it; six hypotheses kept, type equals 3.6(b); `labelDet ![1,0,0] ![0,1,0] = 1` by `simp` | not padding | none |
| description, Part X (C01) | README Summary; main; open heads | README "is planned to prove"; Part X on no branch read | small correction | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, Tot, ports, points, hues (d), (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches (a), for 1.1(f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ is All; ideal ports scalar (b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge, Le products (a); one rate (b); s_p(1) = 0 (d); Mark products (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | linear maps, Hardy, form property, location of an input with 0 ≤ a ≤ r |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, T(j,a)·T(k,b) ⊆ T(j+k, a+b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | form with values of rate r_p (b), regimes (c), unit (d), seven axes (e); any knife |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | high cut at a rate (e) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | Slope monotone (b), boxes (c), matched box slopes (d) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | bins (d): b − a ≤ e^g, size 65g, t_a < s, −r < t_b |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Mark, Slope |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | compact move e^(32g) (b); bind, both, batches (c) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | marker laws |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | two matched cuts give a matched box (d) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | difference of size a + 1 (a); cut 32g (b); scatter 32g, slope e^(−32g) (c) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | word over another axis keeps Mark, commutes with high and box |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | lines, Slope |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | forks of meet and away (a); passage along forks (b) |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | scatter with Take on turn(l, u) at 0 |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | reads chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | compatible lines (c) |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Mark safe for compatible lines (e) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | box at rate r ≥ 0, a ≤ b lands in Mark(l, a·r) ∩ Mark(−l, −b·r) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | size a gives size b ≥ a |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | reads keep slopes on lines of other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | rooted, Mark |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | values of a watch positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | high cuts at a rate (e) |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | slope at a slice of rate r ≥ 0 for a rooted element (b) |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | axis-1 word commutes with axis-0 box |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like gives s_p x − s_p y ∈ χ; T(0, 0) = A |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | words keep All ports |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | lies on, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get, watches |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ideal port scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | s_p(1) = 0 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like is "x − y lies on χ"; tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | size 0 gives size ρ |

Downstream use: reference folio 3.8(c)–(d) (taken by PressureLawsAndTaggedPacketsPartIX §§1.3(b), 3.8), 7 clauses: field K, characteristic 0 in (c) → Mathlib; live game → PressureLawsAndTaggedPacketsPartV §2.4(b); resolution → 2.3(a); sign → 3.8(a); folio, pages, patches → 3.8(a), 3.7(a), 3.6(a), 2.5(a), (d); Sound → 3.8(a) with value from 3.7(a), 1.1(a), PressureLawsAndTaggedPacketsPartVI §§1.4, 2.7, 3.13; (−2)⁻¹ → Mathlib's inverse with 0⁻¹ = 0.
Downstream use: decomposition 2.5(d), 6 clauses: live game → PressureLawsAndTaggedPacketsPartV §2.4(b); integer signal of size ρ → PressureLawsAndTaggedPacketsPartV §2.4(a); tiles → 2.5(a); index → 2.4(b), 2.5(d); Total → 2.4(a) with 1.1(f); Sound of a tile → 2.5(a).
Downstream use: closeness 3.6(b), 6 clauses: label triples bounded by 3Θ → 2.3(a), 2.4(a); abs Δ ≥ γ² → 2.5(a); compatible → 3.6(a); interior → 1.1(a); ε → 2.3(a); weighted mean → Mathlib `dotProduct`. It is `Compatible.close` in `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean`, which elaborates with no hypothesis beyond the README's. The other three headlines are named in the module docstring as not statable, and their carriers (stages, watches, games, the selector, cut words) are in no pinned library and in no roadmap on main.

- Source locators checked against the text: the seven OAI26lib files at commit 25d68c0, read through the sources service (153 declaration names in the eight Locators lines, each present; no `sorry`; statements of `tri`, `sign`, `exclude`, `shape`, `Mesh`, `mesh`, `cover`, `Prepared`, `prepare`, `Spec`, `Fence`, `separate`, `pick`, `Tile`, `decompose`, `Compatible`, `close`, `anchor`, `Patch`, `Funded`, `Folio.Sound`, `Folio.Eval` and `Game.folio` compared with 1.1–3.8; `Game.folio` carries `[CharZero K]`); OAI26RHE Lemma 3.122 (p. 251, line 12806), Definition 3.123 with the display after it (p. 252, lines 12881–12893), "Three slots" (pp. 252–253, lines 12898–12931), Definition 3.124 and its claim (p. 253, lines 12932–12951); Tre17 Theorem 5.2 (pp. 92–93), Corollary 5.3 (p. 93), §5.2 (pp. 93–94).
- Library declarations opened at the pin: `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two` (Mathlib/LinearAlgebra/Matrix/Adjugate.lean), `Matrix.det_fin_two` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean), `dotProduct` (Mathlib/Data/Matrix/Mul.lean), `Fintype.sum_prod_type` (Mathlib/Data/Fintype/BigOperators.lean), `Int.ceil` (Mathlib/Algebra/Order/Floor/Defs.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean). The pinned Tau Ceti has no triform, stage or folio of this kind (its only hits for "folio" are portfolios in its finance files).
- Cross-roadmap citations resolved: the 44 *Needs* citations above, at the open heads of PressureLawsAndTaggedPacketsPartV (aa68aba) and PressureLawsAndTaggedPacketsPartVI (513bead); also PressureLawsAndTaggedPacketsPartV §4.8(b), PressureLawsAndTaggedPacketsPartVII §§1.1 and 2.7 with its Near(r, a), PressureLawsAndTaggedPacketsPartIX §§1.1–1.3 and 3.8, RankAndOrderOfVanishing §4.1 (the statement P(σ)), DispersiveHarmonicAnalysis §2.2 (on main), TateShafarevichFiniteness (on main). Part VI defines no regular maps, so 1.1(a) stating them with the sentence on where they belong is the right form.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 112 roadmaps, 506 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 5417c4d6ebdd`. No supplier gap, no fingerprint change, no change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean gives one warning, the `sorry` of `Compatible.close`; no `set_option`, no sorry'd data, imports are two Mathlib modules.
- Filed text: 8 sections compared (board issue 40984, §§1–8, with its statuses, citations and end goal); departures: none. Beyond the filed text, reviewed and true: regular maps stated in 1.1(a); 1.1(g); 2.5(b) for every γ > 0; 3.6(b) for arbitrary label triples and reals λ, μ; 3.8(d); the Checks.
- Overlap check: read PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIV; nothing shared (Parts V, VI and VII each leave the triform to this roadmap in their scope sections; Part IX cites the triform, resolutions, tiles, shares, patches and folios from here; Part VII's tie and Near(r, a) are other objects; Part IV names meshes only as objects of the library that it does not state).
- `metadata.toml`: `topic = "math.NT"` with `core = true`, right for what the roadmap builds.

Source independence: 18 passages compared with 3 sources (the repaired sentence of 2.4 and five other manuscript comparisons, two passages of Tre17, the doc comments of the seven OAI26lib files, and three further prose passages: the route of 2.5(b), the route of 3.6(b), the docstring of `Compatible.close`), none shared; largest share OAI26lib, 8 of 18 locators (OAI26RHE 8, Tre17 2); contents compared with OAI26lib's Gate folder: the sections match its seven files (Patch.lean split into 3.7 and 3.8), as filed, in the order its imports and the *Needs* lines both force (2.3 ← 1.2; 2.4 ← 2.3; 2.5 ← 2.4; 3.6 ← 2.5; 3.7 ← 3.6; 3.8 ← 3.7); the three layers are the roadmap's own and the manuscript's order is not followed.

Research link: the layers are the ternary step (Lemma 3.122, Definitions 3.123–3.124, the paragraph "Three slots") of OpenAI's unrefereed 2026 manuscript on the Riemann hypothesis for elliptic curves over ℚ, in the form of its Lean library; PressureLawsAndTaggedPacketsPartIX uses it toward the gate step. No refereed source found. Rests on the README's Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and fit: the central notions and headlines are OAI26lib declarations (tri.sign, decompose, Compatible.close, Game.folio); 3.8(d) and the other general forms drop a library hypothesis, with the derivation written. Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- The Conventions' remarks that tiles and Funded here differ from those planned in PressureLawsAndTaggedPacketsPartX, stencils and fences from those of ActivationOfProjectedProductsPartIV, and folios from those of ObstructionToMixing: these three are planned on the board with no README to read. The remarks state no result.

## Source issues

- none

## For the human reviewers

- Sections 1.1–3.8 restate, file by file, OAI26lib's Gate/Triform, Binning, Preparation, Separation, Triangle, Simplex and Patch.lean (openai/math at 25d68c0, Apache-2.0), with routes adapted from its proofs; `Interior` and `Compatible.close` in Suggested.lean share their names with that library's declarations.
