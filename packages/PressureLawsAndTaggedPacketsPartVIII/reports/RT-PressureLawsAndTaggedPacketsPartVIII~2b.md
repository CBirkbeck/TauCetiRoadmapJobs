<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44518#issuecomment-8025547144 -->
Red team round 2 pass b (claude) of ec48a05

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (the seven comparison sentences of the Locators against OAI26RHE pp. 251–253; the definitions of shares, Funded, compatibility, stencils and triangles and the docstring of `Compatible.close` against the library's declarations and docstrings; the Cramer step against Tre17 pp. 92–93), none shared beyond formulas and runs of at most five words; largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib (a folder of files with an import chain, no table of contents): sections one to one with its seven files in the order the needs lines force (2.3 needs 1.2; 2.4 needs 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7), layers and general forms the roadmap's own: independent.

**Research link:** The triform, tiles and folios are the ternary step of the gate calculus in the OpenAI Math Release preprint on the Riemann hypothesis for elliptic curves over ℚ (OpenAI, 2026; Lemma 3.122, Definitions 3.123–3.124), whose formal assemblies the README's Summary names as the end goals; rests on the README and on OAI26RHE pp. 251–253.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection (openai/math, read at commit 25d68c0), which carries all four headlines (tri.sign, decompose, Compatible.close, Game.folio); neither source is refereed. Field: mathematics. No author matches the pull request's. Lowest rung far above the pinned libraries (stages are in neither).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Every remark of round 1 is repaired at this head and no repair introduced an error. The full pass was run again: all 422 lines of `packages/PressureLawsAndTaggedPacketsPartVIII/README.md` and all 100 lines of `Suggested.lean` were read, every statement, route inequality and Check was recomputed (table below), every supplier clause was read again in PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI at the heads of their open pull requests, and the definitions and main statements were set beside the formal library's files. No finding (P1 or P2) survived.

## Round 1: the earlier remarks at this head

Round 1 raised no finding; its small corrections and format notes are each checked here.

| round-1 remark | state at ec48a05 | repaired passage | witness |
| --- | --- | --- | --- |
| pass a C01 and pass b C01: Theorem 5.2 of Treil's Chapter 3 is stated on p. 92 | repaired | route of 3.6(b), line 267: "Chapter 3, Theorem 5.2, pp. 92–93, and Corollary 5.3, p. 93, with the 2 × 2 case in its §5.2, pp. 93–94"; References, line 422: "Theorem 5.2 (pp. 92–93) and Corollary 5.3 (p. 93) … §5.2 (pp. 93–94)"; the `locator` of `Tre17` in `sources.toml` reads the same | Tre17 line 4746 (running head 92), line 4788 (statement of Theorem 5.2), line 4793 (running head 93, the proof), line 4815 (Corollary 5.3), line 4820 (§5.2), line 4834 (running head 94) |
| pass a C02: the Summary said that PressureLawsAndTaggedPacketsPartX proves the gate step | repaired | Summary, line 3: "whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX is planned to prove" | on the board that roadmap is a filed target with no design and no README, and it is not in `merge-order/ORDER.txt` |
| pass a C03: the definition of regular maps did not say where the notion belongs | repaired | 1.1(a), line 54: "The notion belongs with the maps linear for a stage in PressureLawsAndTaggedPacketsPartVI §1.5 and is stated here." | PressureLawsAndTaggedPacketsPartVI §1.5 at its head defines a map linear for R as additive, K-homogeneous and keeping admissible sums, and has no notion called regular; so the sentence is true and regularity is the third clause of that definition |
| pass b C02: the sentence on the manuscript in the Locators of 2.4 | repaired | line 200: "The manuscript uses two axes for each slot: on the first it gives the other two slots slopes of strictly opposite signs, records their octaves and puts the slot itself in a unit bin, and on the second it gives the slot a strictly negative slope" | OAI26RHE lines 12902–12905 (printed p. 252) say exactly this. The clause on the library added with it ("at least γ below the mean … weighted by (a, b) when a + b > 0") is Spec: at a = b = 1, s = (1, 0.5, x) it reads 2(x + γ) ≤ 1.5, that is x ≤ 0.75 − γ; at a = b = 0 it reads 0 ≤ 0 |
| pass a N01 and pass b N01: "its n.m" for sections of other parts | repaired | Conventions, lines 31 and 34, and Downstream consumers, line 358, now carry the roadmap's name and a section sign; the module docstring of `Suggested.lean` (lines 29–38) names PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI before each id | every id resolves: PressureLawsAndTaggedPacketsPartV §§2.3, 2.4; PressureLawsAndTaggedPacketsPartVI §§1.2–1.6, 2.7, 3.9, 3.13, 1.5(f), 2.7(e); PressureLawsAndTaggedPacketsPartIX §§1.1–1.3 (1.3(b) is its correction theorem) and §3.8 (the token lemma) |
| pass a N02: the Check on signs holds on a nonempty Ω | repaired | Checks of 3.8, line 343: "On a nonempty Ω, the constant signal 0 …" and "On a nonempty Ω, the constant signal 2 is a sign exactly when K has characteristic 3" | recomputed: char 3 gives 2 = −1 and 4 = 1; in char 0, 2 = 1 gives 1 = 0 and 2 = −1 gives 3 = 0; in char 2, 2 = 0 ∉ {1, −1}; in char 5, 2 ∉ {1, 4}; on Ω = ∅ every signal is a sign, so the qualifier is needed in both sentences |

New errors introduced by the repairs: none. The Lean file changed in its docstring only, and its seven elaborated types at this head are those of round 1.

## C01 — The Check "Funded at a vanishing share" in 3.7 holds for prec above log 3, and does not say at which prec it is read

The second sentence of that Check (line 310) says that at the share (1/3, 1/3, 1/3) "any m with sum k is allowed by the vanishing clause". Funded(prec, …) of 3.7(a) is defined for every real prec, and its vanishing clause forces m_j = 0 whenever s_j ≤ e^(−prec). At prec = 0 this reads 1/3 ≤ 1, so m = (0, 0, 0) is the only triple allowed and Funded can hold only for k = 0; the sentence is true exactly when e^(−prec) < 1/3, that is prec > log 3 ≈ 1.0986. The roadmap uses Funded only at prec = ρ ≥ 32 (3.7(c), 3.8(b)), where e^(−32) < 1/3, and the Check beside it writes Spare(ρ, v, x) with its parameter. Writing "At prec = ρ, at (1/3, 1/3, 1/3) any m with sum k …" makes the sentence exact. The first sentence of the Check (s_2 = 0 forces m_2 = 0) holds for every prec. No stated result uses the Check.

## N01 — The letter q is declared a size parameter and then used for a point

The Conventions (Letters, line 37) reserve q for the size parameter of 2.4(b); the definition of Funded (3.7(a), line 292) and the routes of 3.7(b) and (c) (lines 299–300) write q for a point. Adding "and, in 3.7, a point" to the Letters would do.

## N02 — The needs lines of 2.4 and 2.5 do not list PressureLawsAndTaggedPacketsPartV §2.3

Stencils are lines on an axis and Total quantifies over points (2.4(a)); triangles are lines on the axes 0 and 1 (2.5(a)). Lines and points are PressureLawsAndTaggedPacketsPartV §2.3(c) and (e), which the other six sections list and these two (lines 198 and 229) do not. No edge between roadmaps is affected, since both lines cite PressureLawsAndTaggedPacketsPartV §2.4.

## Dependency check

```
depcheck: 109 roadmaps, 499 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the sections

Read at the heads the section check names (PressureLawsAndTaggedPacketsPartV at aa68aba, PressureLawsAndTaggedPacketsPartVI at 513bead). The roadmap's name is abbreviated to its part in the last column only.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (d) Tot unique, additive, kept by products; slices idempotent with Tot((s_i x)_i, x); (e) ports, Ge, Le, rate, positive = Ge(0), point = (i, r) with r > 0 and slice i at rate r, hues = All ideal ports |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) a watch is a K-algebra map with positive, rooted values; used in (f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) ⊤ = A is All and an ideal |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (a) Ge, Le All with products for all c, d; (b) at most one rate, slices keep rates; (d) s_p(1) = 0; (e) Mark products |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | linear for R = additive, K-homogeneous, keeps admissible sums; (a) closure, All ⇒ Hardy, Mark Hardy off the spindle; form property; (c) location of an input with 0 ≤ a ≤ r; (f) seven axes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks: All, scalar, T(0, 0) = A, product law |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives 0 < η < t, t + η < 1; (b) form, values of rate r_p; (c) x of rate a: s_p(xy) if a > hi(r), 0 if a < lo(r); (d) select(x, 1) = s_p x for positive x; (e) seven axes; all for every knife |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get, integer signals, live games |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) Mark safe for compatible lines; for x of rate r: x ∈ Mark(l, a), t·r < a ⇒ high(l, t)x = x; x ∈ Mark(−l, b), −b < t·r ⇒ high(l, t)x = 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) monotone Slope, the two cut laws at a point with strict inequalities; (c) a port safe for l is closed under box(l, a, b); (d) matched box with a ≤ b gives Slope(l, a) and Slope(−l, −b) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (d) bins: g ≥ 1, size g, monotone t, integers a < b with b − a ≤ e^g, size 65g, for all s, r with t_a < s and −r < t_b; met with a = −N, b = N, s = r = −H |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, Mark, lines |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (b) compact clause: g ≥ 1, size g, slope −e^(32g); (c) bind with c + 1 ≤ a, both with c + 1 ≤ a, b, batch with n ≤ e^(a−b), weakening |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | markers behind After and Small |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | Matches is s_p y = f(s_p x); (d) two matched high cuts give the matched box of y − z |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a ⇒ size b ≥ a, difference of size a + 1; (b) one cut at any real t, size 32g; (c) scatter: Take_w(turn(l, u), 0, x, f_u), Slope_w(turn(l, u), e^(−32g), f_u), size 32g |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) a word over α maps Mark(l, a) into itself and commutes with high and box for l on another axis |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, Slope_w, rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (a) l forks meet(l, u), away(l, u) forks −meet(l, u); (b) Slope passes along forks |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (c) scatter on other(turn(l, u)), whose turn by v is away(turn(l, u), v) |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | cut words, length, "over the axis", Reads_w, reads chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (c) rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) Mark(l, a) safe for lines of another axis |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (c) x of rate r ≥ 0 and a ≤ b: box(l, a, b)x ∈ Mark(l, a·r) ∩ Mark(−l, −b·r) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a ⇒ size b ≥ a |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) words keep rates; reads chain; a read through a word over α keeps Slope_w on lines of other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports, Mark, points |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) values of a watch positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the two cut laws at a rate; Mark(l, b) ⊆ Mark(l, a) for a ≤ b |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) rooted x with Slope(l, a, x) and slice i at a rate r ≥ 0: s_i x ∈ Mark(l, a·r) |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) act(u) linear; a word over axis 1 commutes with boxes on axis 0 |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | (a) Like gives s_p x − s_p y ∈ χ at every point; T(0, 0) = A; tracks All |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) act(u) linear for R and keeps every All port |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues, "lies on" |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, Get |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) an ideal port is scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) s_p(1) = 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like_χ(x, y) is "x − y lies on χ"; tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size 0 ⇒ size ρ |

Outside the needs lines: PressureLawsAndTaggedPacketsPartV §4.8(b) (admissible in focus(σ) means x ∈ O_K[1/2]: found); PressureLawsAndTaggedPacketsPartVI §2.8(b) (recipes realise the selector: found); PressureLawsAndTaggedPacketsPartVII §§1.1(a) and 2.7 (the tie s_p(xy) − select(x, y) − select(y, x), and "The power lemma at 2": found in that roadmap's accepted design on the board, which is in the merge order before this roadmap); DispersiveHarmonicAnalysis §2.2 (on main, "Bilinear Fourier multipliers and the Coifman–Meyer theorem": found); RankAndOrderOfVanishing §4.1 (open: found); PressureLawsAndTaggedPacketsPartIX §§1.1–1.3 and 3.8 (open: found, and its contract list for this roadmap names only clauses that exist here: 1.1(a), (b), (d), (f), 2.3(a), 2.5(a), (c), 3.6(a), 3.7(a), 3.8(a)–(c)).

## The adversarial pass

Declarations of `Suggested.lean`: seven, no `variable`, no instance context, every binder explicit. README targets: 8 sections, 32 lettered clauses.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `Interior` (1.1(a)) | (1/3, 1/3, 1/3); (0.95, 0.05, 0); (0.96, 0.04, 0); (0.5, 0.5, 0.1) | in; in; out (0.96 > 0.95); out (sum 1.1); Lean body is (∀ j, 0 ≤ t j ∧ t j ≤ 0.95) ∧ t 0 + t 1 + t 2 = 1 | equals the README | none |
| `gap`, `radius`, `accuracy` (2.3(a)) | ρ = 32 | e^(−8192), e^(3.2·10⁸), e^(−3.2·10¹⁰); ε ≤ γ ≤ 1; 3e^(8192) + 4 ≤ 7e^(8192) ≤ e^(3.2·10⁸) | agree | none |
| mesh counts (2.3(a)) | ρ = 32 | coarse 6e^(512ρ) = 6e^(16384) ≤ e^(19200); fine 6e^(1.01·10⁹ρ), out 48e^(1.01·10⁹ρ), both ≤ e^(10¹⁰ρ) | true | none |
| `labelDet` (2.5(a)) | ((1, 0, 0), (0, 1, 0)); swapped; expansion | 1; −1; both sides equal s_0t_1 − s_0t_2 − s_2t_1 − s_1t_0 + s_1t_2 + s_2t_0, the determinant with rows (1, 1, 1), s, t | true | none |
| `Compatible`, `Compatible.close` (3.6(a), (b)) | s = (1, 0, 0), t = (0, 1, 0), u = (0.5, 0.3, 0.2), v = (0.4, 0.4, 0.2); the general bound; ρ = 32 | ζ = (0.1, −0.1, 0), σ′ = 0.1, τ = −0.1; ζ_0Δ = 0.1·1 − (−0.1)·0 = 0.1, ζ_1Δ = −0.1·1 − 0.1·0 = −0.1; abs(ζ_0)·γ² ≤ 2·8ε·6Θ = 96εΘ, and 192εΘ ≤ e^(−ρ)γ² iff log 192 ≈ 5.26 ≤ (10⁹ − 10⁷ − 513)ρ; abs(ζ_2) ≤ abs(ζ_0) + abs(ζ_1) | true as typed: `hΔ` is γ² ≤ abs(Δ), bounds 3Θ, tolerance 4ε, conclusion e^(−ρ) | none |
| Lines witness (Conventions) | l = (0; 0, 1) | other = (0; 1, 2); away = (0; 1, 2), (0; 2, 1); meet = (0; 0, 1), (0; 0, 2); −meet = (0; 1, 0), (0; 2, 0); 7·3·2 = 42 | true, and the same as the Check of PressureLawsAndTaggedPacketsPartVI §1.4 | none |
| 1.1(b) shift, slots, difference, rate | shift_1(a, b, c) = (b, c, a); telescoping through (Y_0, X_1, X_2), (Y_0, Y_1, X_2) | the three selects are permuted; the six middle terms cancel in pairs; s_p y and select values have rate r_p | true | none |
| 1.1(c) grading and ink | Ge and Le (M = ℝ), Mark off the spindle, tracks (M = ℕ × ℝ); ink with (P, Q, V) = (h, A, h) and (A, h, h) | product in B(d_0 + (d_1 + d_2)); select term in B(d_i + (d_j + d_k)); h·A ⊆ h and A·h ⊆ h; each port Hardy (All, or Mark off the spindle) | true | none |
| 1.1(d) signs | x = 1; x = −1; A = 0 | x³ = x; s_p x − 3s_p x = −2s_p x; at x = 1 both sides are 0 since s_p(1) = 0 | true | none |
| 1.1(e), (g) exclusion and shape | rates (0.96, 0.02, 0.02)r_p; κ = (0.5, 0.1), c = 0.7; c = 0.9 at the corner knife; c ≥ 1; X_0 = 0 | 0.96 > 0.91 and 0.02 < 0.05 < 0.89 give s_p(∏) − s_p(∏) − 0 − 0 = 0; 0.6 < 0.7 and 0.3 < 0.4; 0.905 lies in [0.89, 0.91]; max(t + η, 1 − t + η) < 1 for every knife; tri = 0 by linearity | true | none |
| 1.1(f) | J = ∅; third family depending on (a, b) | X_0 = 0 and both sides 0; sum over J × J × J′ iterated | true | none |
| 1.1 Check on the product term | no s_p on the product, at (1, 1, 1) | 1 − 3·s_p(1) = 1, of rate 0 ≠ r_p | the Check separates the two definitions | none |
| 1.2(a) laws | keep with ε < ε′; flip; clip with a < b; transport with a > b | a − ε′ < a − ε and a + ε < a + ε′; Near(−l, ε, −a) = Slope(−l, −a − ε) ∧ Slope(l, a − ε); b − ε ≤ b and −(b + ε) < −(a + ε); closure under boxes needs no order of a, b | true | none |
| 1.2(b) meshes | (1, 1); (0.4, 1); δ = H; N without + 1 | N = 2, labels −2, …, 1, λ_2 = 2 ∈ (1, 3]; N = 4, eight labels ≤ 15, λ_4 = 1.6; 2N < 2y + 4 ≤ 6y iff y ≥ 1; Nδ < H + 2δ ≤ 3H; N = 1 gives λ_1 = H | true | none |
| 1.2(c) binning | a = −N, b = N, s = r = −H | 2N ≤ e^g; t_(−N) < −H; H < t_N | hypotheses of the supplier's bins met | none |
| 1.2(d) cover | r > 0 | telescopes to high(l, λ_(−N))x − high(l, λ_N)x; λ_(−N)·r < −Hr gives x; Hr < λ_N·r gives 0 | true; r > 0 is used | none |
| 2.3(c) transport | Matches(f, x, y); word over j ≠ i, the three clauses | s_p y = f(s_p x), so After iff Slope; f(s_p y) = act(u)(f(s_p x)), Mark kept | true | none |
| 2.3(d) preparation | every budget at ρ ≥ 32 | 63 ≤ e⁸ ≈ 2981; 32·10⁵ρ = 3.2·10⁶ρ ≤ 10⁷ρ; 5·10⁴ρ ≤ 10⁵ρ − 8; 4·32ρ = 128ρ; 2e^(−256ρ) ≤ e^(−128ρ); 32000ρ + 1 ≤ 10⁵ρ; 900ρ + 2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 2ρ + 2 ≤ 3ρ − 8 iff ρ ≥ 10; 2ρ + 1 ≤ 10ρ | Get(2ρ) follows by the rules of the supplier | none |
| 2.4(a) composition of Total | J or J′ empty | both sides tri of a triple with a zero slot, 0 | true | none |
| 2.4(b) separation | a = b = 1, λ = −1, μ = 0.5; a = b = 0; budgets; counts at ρ = 32 | u = true, shelves 1 − γ and −0.5 − γ, sum 0.5 − 2γ ≥ −2γ, the other orientation −0.5 − 2γ; Spec is 0 ≤ 0; 65·4q = 260q, 32·4q = 128q, 65·1000q = 65000q ≤ 10⁶q; 3 ≤ e^(997q); e^(2000ρ) ≤ e^(2q − 1); 2e^(38400) ≤ e^(64000); e^(64000 + 9.6·10¹¹) ≤ e^(3.2·10¹²) | Get(q) follows | none |
| 2.4(b) refinement | labels max, max, min; third slot | (a + b)(min(κ_2, s_2) + γ) ≤ (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1 ≤ a·max + b·max; clip on −l at max(−κ_2, −s_2) = −min(κ_2, s_2) | true | none |
| 2.5(b) second direction | the three cases expanded; γ = 1/2, s = (1, 0, 0); γ = 1, s = (1, 2, 0), (2, 1, 0); j = 0 for (2, 1, 0); γ = −1, s = 0 | case 2: Δ((s_1, s_2, s_0), t) = (s_1 − s_0)(t_1 − t_2) + (s_0 − s_2)(t_0 − t_2); case 3: Δ((s_2, s_0, s_1), t) = −(s_1 − s_2)(t_1 − t_2) − (s_0 − s_1)(t_0 − t_2); values t_1 − t_2 ≥ 1/2; ≥ 2; ≤ −2; Δ(s, (2x, x, 0)) = 0; 0 < 1 | true for every γ > 0; both negative controls hold | none |
| 2.5(c), (d) | budgets and sizes | ρ + 3 ≤ 2ρ; 10⁶·10¹¹ρ = 10¹⁷ρ ≤ 10¹⁸ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ − ρ − 3); 10⁶·10¹⁸ρ = 10²⁴ρ ≤ 10²⁵ρ; raw length 2 + 2, cut length 6; L box then R box, Mark(±L.l) kept by the R box | Get(ρ + 1) follows | none |
| 3.6(c), (d) | v·s < λ − 4ε; v·s > λ + 4ε; cover; order of boxes | (v·s + 2ε)r_p < λr_p: both cuts kill; (λ + ε)r_p < (v·s − 2ε)r_p: both fix; −8Θ ≤ −3Θ − 2ε; boxR ∘ boxL = boxL ∘ boxR on axes 1 and 0 | true | none |
| 3.7(b), (c) | v_j = 0; v_j > 0 | σ_j ≤ abs(σ_j − v_j) ≤ e^(−ρ), so Z_j = Z′_j = x^tile_j and m_j = 0, T(0, 0) = A; q = (i_j, v_j·r_p) is a point with r_q/r_p = v_j within e^(−ρ) of σ_j | true | none |
| 3.7 Checks | Spare(ρ, ·) at (1/3, 1/3, 1/3) and (0.95, 0.05, 0); Funded at prec = ρ and at prec = 0 | 1/3 > e^(−32), 0.05 > e^(−32), 0 ≤ e^(−ρ); at prec = 0, 1/3 ≤ 1 forces m = 0 | Spare true; Funded true for prec > log 3 only | C01 |
| 3.8(a)–(d) | ρ = 32; characteristic 0, 3, 2; signals 0, 1, 2; Ω = ∅ | e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ), 7.04·10¹² ≤ 3.2·10¹³; Σ_π value = tri_w(v, v, v) = −2·s_p(e v); char 3: −2 = 1; char 2: v = 1, s_p(1) = 0 and (−2)⁻¹ = 0, both sides 0 | (d) true over every field; (c) is its case | none |

## Verified sound

- Declarations read: 7 of 7 in `Suggested.lean` (6 definitions with real bodies on native carriers, 1 theorem with `sorry`). The elaborated types at this head were set beside 1.1(a), 2.3(a), 2.5(a), 3.6(a) and 3.6(b): same binders and constants, no section variable in play. No `lemma`, `set_option`, `#check`, `True`, sorry'd data or import of all of Mathlib; the two imported modules exist at the pin.
- Headline theorems (Summary, lines 8–11): signs 1.1(d), decomposition 2.5(d), closeness 3.6(b), reference folio 3.8(c)–(d). 3.6(b) is stated as `Compatible.close`; the other three need stages, watches, games and cut words, which the pinned Mathlib and the pinned Tau Ceti lack (the only `Stage` structures of the pinned Tau Ceti are private stages of inductive constructions and the stages of a CW tower; no triform, watch or folio), and the module docstring names each with the carriers it lacks. Nothing is padding: `Compatible.close` needs the two Cramer identities and an estimate of exponentials, and the six definitions are those its statement uses.
- Targets read: 8 sections, 32 clauses, every route line.
- Checks tested: 25 Checks and 3 witnesses of the Conventions; 24 true as written, one (C01) true at the prec the roadmap uses and unstated otherwise; none vacuous or a restatement.
- Locators verified: OAI26RHE at Lemma 3.122 (line 12806, running head 251), Definition 3.123 and the paragraph after it (lines 12881–12893, p. 252), "Three slots" (lines 12898–12931, pp. 252–253), Definition 3.124 with its claim (lines 12932–12951, p. 253); Tre17 at Theorem 5.2, Corollary 5.3 and §5.2 (round-1 table); OAI26lib: Patch.lean, Simplex.lean and Triangle.lean read whole and Separation.lean to the fence lemma, every definition and statement of 2.4(a), 2.5, 3.6, 3.7 and 3.8 compared (constants 3Θ, 4ε, 2ε, γ², 10²⁵ρ, lengths 4, 6 and 2, counts e^(2·10¹⁰ρ), e^(2·10¹¹ρ), e^(10¹²ρ), the order of quantifiers in Eval, `CharZero` on the folio theorem and its single use to invert −2, the gap's positivity alone in the second-direction lemma). They agree with the README.
- Mathlib at the pin: `Matrix.adjugate_mul` (adjugate A * A = A.det • 1), `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `Fintype.sum_prod_type`, `dotProduct`, `Int.ceil`, `Real.exp`, `Filter.atTop`.
- Sibling citations checked: 42 rows of needs lines and 7 citations outside them.
- Ownership: the triform, slope bins, tiles, patches and folios are stated in no roadmap on main, open pull request or board package other than this one; PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartVI name them as this roadmap's. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (PressureLawsAndTaggedPacketsPartIX declares a `radius` in its own namespace). No supplier addition is made and none is needed; the text holds no gap. The pull request changes only this package's folder.
- Policy: no machine path, pull-request number, process narrative or source line number in the README, the Lean file or the manifest.
- Beyond the filed text and checked as the rest: 1.1(g), 2.5(b) for every γ > 0 (the filed case at the gap stays in the clause), the label form of 3.6(a)–(b) (the filed form for a triangle stays), 3.8(d), the Checks, [Tre17].

Filed text: 8 sections compared (and the five preamble paragraphs of board issue 40984); departures: none

Source independence: 14 passages compared with 3 sources (the seven comparison sentences of the Locators against OAI26RHE pp. 251–253; the definitions of shares, Funded, compatibility, stencils and triangles and the docstring of `Compatible.close` against the library's declarations and docstrings; the Cramer step against Tre17 pp. 92–93), none shared beyond formulas and runs of at most five words; largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib (a folder of files with an import chain, no table of contents): sections one to one with its seven files in the order the needs lines force (2.3 needs 1.2; 2.4 needs 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7), layers and general forms the roadmap's own: independent.

Research link: The triform, tiles and folios are the ternary step of the gate calculus in the OpenAI Math Release preprint on the Riemann hypothesis for elliptic curves over ℚ (OpenAI, 2026; Lemma 3.122, Definitions 3.123–3.124), whose formal assemblies the README's Summary names as the end goals; rests on the README and on OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection (openai/math, read at commit 25d68c0), which carries all four headlines (tri.sign, decompose, Compatible.close, Game.folio); neither source is refereed. Field: mathematics. No author matches the pull request's. Lowest rung far above the pinned libraries (stages are in neither).

## Not verifiable

- The formal library was read as text, not built: that `Game.folio` has a closed term (the status of 3.8(c)) is what Patch.lean shows (lines 190–206), not a check by Lean.
- Triform.lean, Binning.lean and Preparation.lean were not reread line by line in this round; their statements were recomputed from the README and the supplier clauses, and round 1 compared their declarations.
- PressureLawsAndTaggedPacketsPartVII is an accepted design on the board, not yet a package: its 1.1(a) and 2.7 exist under those ids, which may change before it is packaged. Both citations stand in the Boundaries only.
- PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartIV and ObstructionToMixing are filed targets without a README: the sentences of "Words with other meanings" about their tiles, Funded, stencils, fences and folios were checked against the filed texts only.

## Source issues

- none

## For the human reviewers

- Licence: `Interior`, `Compatible` and `Compatible.close` of `Suggested.lean` bear the names of declarations in openai/math, `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate/Triform.lean` and `Simplex.lean` (Apache-2.0 per the filed text); the statement is re-formed on bare label triples, binders differ.
- Arrangement: the eight sections match the seven library files one to one, as the filed text prescribes; the order is the dependency chain of the needs lines.
- Scope: 1.1(g), 2.5(b) for every γ > 0 and 3.8(d) over every field generalise what the library states (corner knife, the gap, characteristic 0); the README derives each by the library's route. The Summary states the folio headline in the form of 3.8(d).
- Sequencing: the suppliers PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are open pull requests; every section citation was resolved at their heads aa68aba and 513bead.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec48a05c2fd37c60d5bfa500949636bcb4d2e109", "job": "RT-PressureLawsAndTaggedPacketsPartVIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
