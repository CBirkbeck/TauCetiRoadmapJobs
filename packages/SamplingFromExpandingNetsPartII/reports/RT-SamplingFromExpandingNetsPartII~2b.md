<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45608#issuecomment-8077634906 -->
Red team round 2 pass b (claude) of ba607a7

Verdict: accepted

**Source independence:** 21 passages of OAI26TSF (its 13 locators and 8 further: the setup of §11.1.1, the label laws of Definition 11.3, the rank hypothesis before Theorem 11.6, the bodies of Definitions 11.14, 11.15, 11.19, 11.20 and 11.21) and 30 statements of OAI26lib (signatures in 16 SAM files) compared with the README, 2 sources, none shared beyond titles of at most four words and formulas; largest share OAI26lib, 19 Locator lines naming 39 files and 377 declarations against 13 locators of OAI26TSF; contents compared with OAI26TSF §§11.1.1–11.1.5: independent (Layers 2 and 3 use other methods than its §§11.1.4 and 11.1.5); OAI26lib is a folder of Lean files with no table of contents, each README section restates one to four of them, and the order of the sections is forced by their own needs lines (1.4 needs 1.1–1.3, 1.5 needs 1.2 and 1.3, 2.12 needs 2.6–2.11, 3.15 needs 3.13 and 3.14, 3.17 needs 3.14–3.16, 4.18 needs 2.12 and 3.13–3.17, 4.19 needs 4.18).

**Research link:** The headline is the sampling theorem of the formal library that accompanies OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26lib, SAM/Sampling.lean, `sampling`; OAI26TSF Theorem 11.6 is its manuscript counterpart); the collection's assemblies for that result and for two statements on elliptic L-functions use it as a hypothesis. Rests on the README's Summary and on both texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the sampling theorem, the twist inequality and the one-row theorem are `sampling`, `Good.twist` and `phase` in openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; no refereed source exists. Field: mathematics (linear algebra in length categories, nonstandard methods). Authors: OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); two small corrections and three format notes, none blocking. Every finding of round 1 is repaired at this head and no repair introduced an error; the two Checks the repair added were recomputed and hold. In this round the statements were recomputed again, every supplier citation was reopened in the six supplier designs as accepted on the board, 30 statements were set beside the signatures of the formal library's files, and all 377 declaration names of the Locator lines were found in the files they name.

Source independence: 21 passages of OAI26TSF (its 13 locators and 8 further: the setup of §11.1.1, the label laws of Definition 11.3, the rank hypothesis before Theorem 11.6, the bodies of Definitions 11.14, 11.15, 11.19, 11.20 and 11.21) and 30 statements of OAI26lib (signatures in 16 SAM files) compared with the README, 2 sources, none shared beyond titles of at most four words and formulas; largest share OAI26lib, 19 Locator lines naming 39 files and 377 declarations against 13 locators of OAI26TSF; contents compared with OAI26TSF §§11.1.1–11.1.5: independent (Layers 2 and 3 use other methods than its §§11.1.4 and 11.1.5); OAI26lib is a folder of Lean files with no table of contents, each README section restates one to four of them, and the order of the sections is forced by their own needs lines (1.4 needs 1.1–1.3, 1.5 needs 1.2 and 1.3, 2.12 needs 2.6–2.11, 3.15 needs 3.13 and 3.14, 3.17 needs 3.14–3.16, 4.18 needs 2.12 and 3.13–3.17, 4.19 needs 4.18).

Research link: The headline is the sampling theorem of the formal library that accompanies OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26lib, SAM/Sampling.lean, `sampling`; OAI26TSF Theorem 11.6 is its manuscript counterpart); the collection's assemblies for that result and for two statements on elliptic L-functions use it as a hypothesis. Rests on the README's Summary and on both texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the sampling theorem, the twist inequality and the one-row theorem are `sampling`, `Good.twist` and `phase` in openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; no refereed source exists. Field: mathematics (linear algebra in length categories, nonstandard methods). Authors: OpenAI; no match with the pull request's author.

## The findings of round 1, one by one

- **Pass a, C01** (scales, internal laws, signatures and length categories cited nowhere): repaired. "The framework" now reads "HyperfiniteLengthCategoriesPartII §§1.1, 1.2 (scales in (b), G-moderate elements in (d)), 2.6, 2.7, 3.8 and 4.11–4.13; internal laws … are HyperfiniteLengthCategoriesPartII §4.10. Signatures kx at G and length categories C at G with signature kx are HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4"; 3.13 and 4.19 list the sections on their needs lines, and the supplier contracts have them. Opened in the designs: Part II §1.2(b) defines scales and (d) moderate and tiny elements; §4.10(b) internal probabilities with Dirac and bind; Part III §1.2(c) a signature at G; §2.4 length categories.
- **Pass a, C02, with pass b, N01** (needs lines of 2.7, 2.12 and 3.15): repaired. The lines read "§§1.2–1.4 and 2.6", "§§1.2, 1.3 and 2.6–2.11" and "§§1.3, 2.9, 3.13 and 3.14; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.11; …". I compared every needs line with its Dependencies sentence by a script: the 19 pairs agree, and every own section a needs line names is earlier than the section. The zero-flag Check of 2.7 now takes h ≥ 0 from "SamplingFromExpandingNets §1.4(b) and its Checks", which state it for nonempty D.
- **Pass a, C03** (the sentence on sorry and axiom): repaired in the manifest, whose version note now says how the files were searched. I searched the 39 files the Locator lines name (36 of the proof, with Spec, Rig and Port) for the words sorry, admit and axiom: no occurrence.
- **Pass a, N01, with pass b, C02** (Letters): repaired. Each entry was checked against its section: p a mask in 1.1, 1.4, 3.14, a flag in 1.2 and 1.5, a net in 2.10–2.11; q a mask in 1.1 and 1.4; M and P flags in 1.2(g) and 1.4(d), P also in the route of 3.14(d); e in 1.4(b), 2.10(a), 2.8(b), 4.19(b); t the clock's in the route of 2.8(b) and in 3.17; T an internal family in 3.15, 3.16 and 4.19(a). Two places the list still misses are N02 below.
- **Pass b, C01** (the minor-number rule): repaired. The rule now holds "outside Layer 0 of HyperfiniteLengthCategoriesPartII: the sections 0.3–0.13 of that layer lie outside the family's numbering of that roadmap, except that the family's Part II §3 is its section 0.13", which is what that design's own Conventions say (its Layer 0 has 0.3–0.13 and its Layer 1 has 1.1, 1.2 and 1.4).
- **Pass b, C03** (the truncated note): repaired. 3.14(b) reads "note_j = M − (j + 1), a truncated subtraction in ℕˢ, so that note_j = 0 for j ≥ M". Recomputed for a column j ≥ M: the note is 0, the slot has delay 0 ≤ M², and the seeing condition of the route of (d) holds for the pair painted by ±S·note (the column lies in the mask {κ·note ≥ t} exactly when t ≤ 0).
- **Pass b, C04** (Checks that test nothing): repaired by the Check of 2.7 at F = const_1, recomputed in the table below; no error in it.
- **Pass b, N02** (no section sign on the supplier ids of the needs lines): settled in round 1 as not actionable, and the reason still holds: none of the six suppliers is on main or in an open pull request of the roadmap repository. Not raised again. What changed since: the board's merge order now lists all six before this roadmap, and the dependency check run with that order reads six more edges than with the order of this branch (output below), so the bare form does carry the edges.
- **Pass b, N03** ([m] G-small in the cue): repaired. 3.15 reads "k and m with [k] and [m] G-small" and "For [m] G-small, a draw T of choirs of m rows is *ticketed*", 4.19(a) "If [m] is G-small", 4.18(c) "For [m] and [qm] G-small". These are the instance arguments of `Cue`, `Ticketed`, `Can.step` and `Cue.cash` in SAM/Cue.lean and SAM/Sampling.lean (OAI26lib lines 21, 32 and 69 of the latter). The Check "Why [m] is G-small" of 4.19 was recomputed (table below).

## C01 — Three Checks cite a supplier section that the needs line of their section does not list

An implementer who collects what a section rests on from its needs line misses a section the Check uses; none creates a cycle. In the Check "Walls with one step" of 1.1 (line 68) the pairing with an indicator is taken from "the Checks of HyperfiniteLengthCategoriesPartIV §2.6", and the needs of 1.1 (line 60) list 2.5 of that roadmap, not 2.6. The Check at F = const_1 of 2.7 (line 281), added by the last repair, uses HyperfiniteLengthCategoriesPartIV §3.10(a) and (c) (the pairing with a constant, the additivity of the trace), and the needs of 2.7 (line 273) list no section of that roadmap. The Check "Why [m] is G-small" of 4.19 (line 629), also added by the repair, uses HyperfiniteLengthCategoriesPartII §2.6(b), and the needs of 4.19 (line 619) list 1.2 of that roadmap only. The three sections exist and state what the Checks use (I opened them). Add the three items to the needs lines and the Dependencies paragraphs, or mark them as used by the Check only.

## C02 — "The framework" sends the reader to §§2.5, 3.6–3.8 and 4.9–4.12 of HyperfiniteLengthCategories for internal types, which that roadmap defines in its §2.4

The first sentence of "The framework" (line 21) lists "Internal types, transfer, …" and cites HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12. In that roadmap's design the section 2.5 is "Transfer and the quotation"; internal types are built in 2.4, "Germs at bounded support; internal types", and its Conventions say "Internal types and their elements follow §2.4(c)". The filed text has the same range (its H.I §§5–12), so this is the filed pointer made exact, not a change of what is cited: add §2.4 to the list (and to the docstring's first bullet in `Suggested.lean`, which repeats the range).

## N01 — "Hyperfinite" for a type is the suppliers' "internally finite"

The Summary, 1.4(b), 2.7 and 4.19(b) speak of hyperfinite internal types; SamplingFromExpandingNets §1.7(a), which 4.19(b) restates, and HyperfiniteLengthCategories §3.6 say "internally finite", and keep "hyperfinite" for internal finite subsets and for products. One clause in "The framework" saying that the two words mean the same would do.

## N02 — Two reuses of letters the list of "Letters" does not have

In 3.17 (line 552) T is an internal family s.I →ᵢ choirs, as in 3.15 and 3.16, and the list names 3.15, 3.16 and 4.19(a) only. In 4.19(b) (line 609) p is the net of the port inside the recalled definition and the laser's fraction a few lines later, in one statement; another letter for the net there (the list gives 2.10–2.11 for p as a net) would remove the clash.

## N03 — The examples of the short form in "The other parts" are written as citations

"SamplingFromExpandingNets §§1–7, 8–15, 16–18 and 19–21 are its sections 1.1–1.7, …" and "HyperfiniteLengthCategoriesPartVI §§5–7, 8–10 and 11–16" (line 20) put the family's short numbers after the roadmaps' full names with a section sign, the form of a citation; those roadmaps have no sections 1 to 21. Writing them as the family does ("Part I §§1–7", in quotation marks, as the bullet already does for "Part IV §10") keeps the sentence from reading as a citation of sections that do not exist.

## The adversarial pass

Headline theorems (README): the sampling theorem 4.19(b); the twist inequality 1.5; the one-row theorem 2.12(c); with the transfer theorem 2.11(b), marches 3.17, rows by induction 4.18(c) and cash 4.19(a) leading to them. None is statable at the pins: `Suggested.lean` declares nothing (an empty namespace after the module docstring, which names each headline and the carriers it lacks), so there is no declaration to tabulate, no elaborated signature to compare and nothing to probe for padding. Its one import, `Mathlib.Analysis.Real.Hyperreal`, exists at the pin, and the docstring's sentence on `Hyperreal` (the germs of ℝ along `hyperfilter ℕ`) is what the file defines.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(b), (d) painted flags and walls | x the indicator of p, u = 1, n = 1; the weight −x; t < x in place of t ≤ x | cuts ⊤, s(p), ⊥ give 1_(s(p)); (d): pair(F, 1_(s(p))) = moment(F, s(p)); −x paints shift(1_(s(¬p)), −1) and (d) gives moment(F, s(¬p)) − tr F, the shift rule; with t < x the cut at 0 is s(p) ≠ ⊤ | true; the Check separates ≤ from < | none |
| 1.2(a)–(f) | plane with lines u, v, w; P = 1_u, M = shift(1_v, −1); p = m = const_1 | 1_w + 1_u = const_1 (cut w ⊔ u = ⊤ on (0, 1], w ⊓ u = ⊥ on (1, 2]); ret 1_w = 1_v; width = 0 + 1 = 1; energy = 1 + 1 − 0 = 2 = 2·width; (c): 0 ≤ pair(1_v, M) = 1 − 1 = 0; ‖M‖² = 0 − (1 − 2) = 1 = ‖P‖²; (d) second half: 1 ≤ √2·(1 + 1); not opposite: ret 0 = const_2 | true, (c) and (d) with equality | none |
| 1.2(g) slope and bend | the algebra of the route | slope: pair(F, Z) ≤ pair(Y, Z), (c), superadditivity sum to the claim plus ‖Y‖²/2 ≥ 0; bend: width(ret_(i+1) F) ≤ ‖F‖² + r_(i+1) − r_i with indices up to i + 2 ≤ n + 1; telescoped r_n − r_0 ≤ width_(U,D)(F) | true | none |
| 1.3 fill | f = 0; f injective; rank-one map of a plane with kernel ℓ | 0; tr X; fill(1_ℓ) = 1 − 1 = 0, fill(1_w) = 1 − 0 = 1, fill(const_1) = 2 − 1 = 1; with a complement in place of the kernel fill(1_ℓ) would be 1; ‖1_U‖ ≤ ‖1_U‖² + 1/4 ≤ dim V + 1 | true | none |
| 1.4(a)–(c) | plane witness, F = 1_w and F = 1_u, y the identity; b = 0, 1 in blackouts; every e_i = p | masses 0, 0, 1: toll = 1, crossing({a}) = 1; for 1_u: 1, 0, 1: toll 0, crossing 0; blackouts: 0 ≤ 0 and avg ≤ mass(p); overlap attained res(b)·mass(p) | true | none |
| 1.4(d) price of a toll | the sliding sum; t < k (truncated) | Σ_(1≤t≤n+k) f(t ∸ k) = k·f(0) + Σ_(s≤n) f(s), minus Σ_(t≤n) f(t), gives res(k)·toll_y(p); on q_t ∩ ¬wall(x, t) the values of x differ by less than k, so the toll is 0 | true; the hypothesis is `price_toll`'s (SAM/Traverse.lean) | none |
| 1.5 twist inequality | zero pairs, k = η = 0, F = 1_U; one tap at delay 0; step 1 by hand | reads dim (Σf)(U) ≤ₐ avg_z dim tuned(z)(U), both sides dim f(U) for one tap; cum∘(ray_r − ray_(r+1)) has coordinate z equal to Σ_i f_i·[z = r + δ_i] = ray_r; r + 1 + δ_i < T + M² = N; step 5: f_i(p_(b−kr+η)) ≤ p′_(b−k(r+δ_i)) from the seeing condition at t = b − kr + η; step 6: x = Δ − φ ≼_d 1 | true; hypotheses equal those of `Good.twist` (SAM/Twist.lean) | none |
| 2.6 seed rays | P = 2; offsets P, P in place of 2P, P | readings ≤ 6P²M = 24M ≤ 40M; law error ≤ 2P + 2 = 6 ≤ 40; with equal offsets the difference is about −2P²M = −8M; resolution: 2PM(x_i − y_i) ≤ M + 1 ≤ 2M | true | none |
| 2.7(a)–(d) first payout | F = 0; F = const_1 with good and θ_e full, and in general; the square in (d) | F = 0: 0 ≤ h; const_1: tr = dim X, fill = rank, fee = −tr(warm + cold) = 0, work = 0, so (c) reads res(p)·dim X − avg rank ≤ h; from the laser: dim ker ≤ dim(W ⊓ ker) + dim X − dim W, avg dim W_e ≥ res(p)(dim X − κ), total h − (1 − res p)·κ ≤ h; (a): res(unit)·res(M) = 1; (d): t ≤ ε + t²/ε as (t − ε/2)²/ε + 3ε/4 ≥ 0 | true; the new Check is correct | none |
| 2.8 merge and temper | q = 2 slots; the bound of (d) | merge(W, (b_0, t)) has coefficients (b_0 + 1, t + 1) = test(W, b, 1, t + 1); average ≤ res(P)/res(S) + 2res(B)res(P)/res(n), both negligible; n = S^(j+1) has t(j + 1) ≤ (j + 1)L² bits | true | none |
| 2.9(b), (d) | the zero ray; the two seeing conditions | reverb(a, 0, z) = a; warm: unit·w₂(z) ≥ t − unit·i − unit·B from the pose law; cold: −unit·w₂(z) ≥ t + unit·i − unit·B; slack unit·B ≺_q 1; delays i ≤ M² | true | none |
| 2.10(a) hinge moves | weights of the tickets; the constant | 1/2, 1/4, 1/4 times 4 give 2, 1, 1; 200(6V₁ + 4D) + 2V₁ = 1202V₁ + 800D ≤ 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9,616·edge ≤ 1,000,000·edge; 96·100 + 16 = 9,616 | true; MetricPoincareInequalities §3.8(d) has (96K + 16) and (12K + 2)(2a + 2b) + 8K·D | none |
| 2.10(b), (c) gates and bisection | L = 2, b = (1, 0); L = 1; the keep rule | target 2, pivot(0) = 1 < 2, pivot(1) = 2 not < 2; L = 1: pivot(0) = 0, b_0 = 1 iff 0 < b_0; β₁ = 0 keeps s ≤ k, β₁ = 1 keeps s ≥ k + 1: the condition "β₁ = 1 iff k < s" of `fixed_vertex` | true | none |
| 2.11 factor and transfer | the two growth bounds; the hypotheses against `transfer` | ρ^L ≥ 2^(−L) gives factor ≥ 32/d; ρ^(2,000,000) ≤ 1/e < 1/2, q < 2^(2,000,000(r+1)) ≤ (64/factor)^(2,000,000) ≤ (1/factor)^(4,000,000); avg f(F) ≤ₐ b + 8K·res(ρ^L)·4·avg d(o, F_z)² | true; the 15 hypotheses of the Lean statement are those of (b) | none |
| 2.12 levels, one row | U = ⊥; p = 0; h = 0, p = 1, U = ⊤; the iteration | 0 ≤ h + ε; −avg dim ≤ 0; mean rank ≥ dim X − ε; effort_(R′)(F) = avg_z d(F, spin_(w z) F)²; factor^n·K·res P ≤ ε/2 for n = 4,000,000·m when K·res(P)/ε ≤ d^m | true; `phase` has the hypotheses of (c), c fast included | none |
| 3.13 decrement chain | i ≥ n unclipped; stop 0; the one-step inequality at x = 1/2, p = 1/2; k = p·m | E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; point mass at 0; 0.125 ≤ 1; (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p); (E res j)² ≤ res(m) ≤ b² | true | none |
| 3.14 keyboard, strum, tremolo | k = 2; the wall at height M − j for j < M and j = 0; note_j = M − j instead | dim left(1) = dim X, band(1, 2) = range key_1 of dimension dim X, band(1, 1) = ⊥; {c : M − j ≤ M − c − 1} = {c < j}; wall(note, M) = ∅; res(S)·Σ cost = −pair(F, up) − pair(strum F, down) ≤ dim X^k/2; with M − j the wall gains column j | true; `cost_low`, `finds`, `tremolo_fill` carry k < M and dim X^k ≼_d 1 where the README does | none |
| 3.15 cue, heat inequality | m = 1; j ≤ i and j > i in the route of (c) | res(p)·dim(band(i − 1, i) ⊓ U); moment(1_(Pt), left(j)) = stock_U(min(i, j)): equality for j ≤ i, and for j > i the left side is ≤ 0 and the right side 0 | true | none |
| 3.16 tally | q = 0; q = 2, m = 3; the telescoped sum | 0 ≤ₐ 0; index 4 = 1 + 3·1 is row 1 of Λ_1 (Mathlib `finProdFinEquiv` sends x to x.2 + n·x.1); v(j + 1) − v(j) ≤ₐ b by the semigroup law at the stop i′; E dim(band ⊓ U) − avg dim run ≤ v(q) − v(0) | true; equals `tally` | none |
| 3.17 marches | the hypotheses against `March.cue`; rows | [q], [qm], [m] small, c fast, 0 ≤ p ≤ 1, k < M, dim V ≼_d 1, X^k embeds in V; res(q)·res(m) = res(qm) | true | none |
| 4.18 rows by induction | m = 1 at i = 0 and i = j + 1 | 0 ≤ h + ε; res(p)·dim(band(j, j + 1) ⊓ U) − avg dim run ≤ res(p)·dim W − avg dim eval(T_a)(W) with W = key_j⁻¹(U) | true; equals `Can.step`, `Can.run`, `first_row` | none |
| 4.19(a) cash | U = ⊤, i = k; k = m, p = 1, b = √(res m) | avg dim ker − b·dim X ≤ E dim band − avg dim run ≤ₐ h; bound h + √(res m)·dim X against res(m)·dim X | true; equals `Cue.cash` | none |
| 4.19(b) sampling theorem | a = 0; k = 0; m not G-moderate, p = 1/m, k = 1, b = 0 (the new Check); "not negligible" in the Summary | k ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b·dim X ≤ right side; kernel 0 ≤ right side as h ≥ 0 for nonempty D; res m = 0 = b², no decrement with probability (1 − 1/m)^m, whose residue is 1/e > 0 = b; "ε not negligible" and 1 ≼_d ε are equivalent in the ordered field (ε ≥ d^(−n) for some n against ε ≤ d^(−n) for all n) | true; the statement, the quantifier order and the proof steps are those of `sampling` (OAI26lib lines 90–110) | none |

Dependency check, with the merge order of this branch and then with the board's current merge order, which lists the six suppliers:

```
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
depcheck: 138 roadmaps, 683 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The section check could not be run: it reported that the check itself failed for want of a usable copy of the content checkout, that nothing was checked, and that this is not a finding against the roadmap (run twice, same answer). In its place I compared the needs lines by hand and by script: 19 sections, each with a needs line; 146 supplier citations, each resolved in the table below; no section needs a later one.

## Supplier citations of the needs lines

Every section is new, so every citation of another roadmap on a needs line has a row. "Found" means: opened in the supplier's design as accepted on the board (none of the six is on main or in an open pull request of the roadmap repository yet).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (c) non-increasing set functions; (d) the cost form; (e) telescoping on [n] |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim; (c) U ≤ V with dim V ≤ dim U gives U = V |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.1 | yes, accepted design on the board | yes | grains, image grains |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, accepted design on the board | yes | flags, within, boxes, const; (c) within [a, b] iff const_a ≤ X ≤ const_b |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, accepted design on the board | yes | indicators 1_u and their cuts |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (d) the cut criterion of +, shift, scale, monotonicity; Checks: + is not associative |
| 1.1 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, accepted design on the board | yes | (e) pulses and stairs; (f) the levelwise comparison |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (a) tr additive, shift and scale of lifts; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, slope |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (a) cone identities; (c) |pair| ≤ res(c)²·dim V, over under a shift; (d) passing, leak subadditive |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 1.2 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (d) the cut criterion of +, shift, scale, monotonicity; Checks: + is not associative |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.9 | yes, accepted design on the board | yes | (b) X + 0 = X |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (a) tr additive, shift and scale of lifts; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, slope |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (a) cone identities; (c) |pair| ≤ res(c)²·dim V, over under a shift; (d) passing, leak subadditive |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, accepted design on the board | yes | identities of the pairing |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, accepted design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 1.2 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | fine points; (b) d² = pair + pair − 2pair, d(X, 0) = norm X |
| 1.2 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 1.3 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, accepted design on the board | yes | indicators 1_u and their cuts |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, accepted design on the board | yes | lifts; (b) linearity; Checks: lift of an indicator |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, accepted design on the board | yes | tr, over, leak_f; (c) the leak triangle inequality |
| 1.3 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (a) tr additive, shift and scale of lifts; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, slope |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, accepted design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 1.3 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | fine points; (b) d² = pair + pair − 2pair, d(X, 0) = norm X |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 1.4 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | (c) legal maps on testable types are internal |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small types are testable |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (c) non-increasing set functions; (d) the cost form; (e) telescoping on [n] |
| 1.4 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (a) tr additive, shift and scale of lifts; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, slope |
| 1.5 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 1.5 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 1.5 | SamplingFromExpandingNets 4.19 | yes, accepted design on the board | yes | Time = [N] |
| 1.5 | SamplingFromExpandingNets 4.20 | yes, accepted design on the board | yes | lanes, ray, conv, tuned, good data; (a) Fourier bound; (c) lost lanes |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (c) non-increasing set functions; (d) the cost form; (e) telescoping on [n] |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (c) Πf, blocks; (d) products and meets of subobjects |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) sums of maps; (d) joins, ΠU = ⋁ single_i(U_i) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (d) dim Π = Σ dim |
| 1.5 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, accepted design on the board | yes | tr, over, leak_f; (c) the leak triangle inequality |
| 1.5 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (a) cone identities; (c) |pair| ≤ res(c)²·dim V, over under a shift; (d) passing, leak subadditive |
| 1.5 | HyperfiniteLengthCategoriesPartVI 4.11 | yes, accepted design on the board | yes | pi of a legal family of flags |
| 2.6 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 2.6 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 2.6 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G, res; (b) res is 0 off the moderate elements |
| 2.6 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (a) cone identities; (c) |pair| ≤ res(c)²·dim V, over under a shift; (d) passing, leak subadditive |
| 2.7 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 2.7 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 2.7 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 2.8 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 2.8 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 2.8 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 2.8 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, accepted design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 2.9 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 2.9 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 2.9 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 2.9 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 2.9 | SamplingFromExpandingNets 1.5 | yes, accepted design on the board | yes | (a) plays, choirs, eval, X^k, run_k for small [k], [m]; (b) menus; (c) solving |
| 2.9 | SamplingFromExpandingNets 2.8 | yes, accepted design on the board | yes | the two distance inequalities; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.9 | SamplingFromExpandingNets 4.19 | yes, accepted design on the board | yes | Time = [N] |
| 2.9 | SamplingFromExpandingNets 4.20 | yes, accepted design on the board | yes | lanes, ray, conv, tuned, good data; (a) Fourier bound; (c) lost lanes |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) maxima of legal families on nonempty testable types are attained |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes | (e) Dirac, bind, exchange, Cauchy–Schwarz for residue expectations |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 2.9 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted design on the board | yes | (c) telescoping maps over internal subsets |
| 2.9 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (a) cone identities; (c) |pair| ≤ res(c)²·dim V, over under a shift; (d) passing, leak subadditive |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 2.10 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 2.10 | SamplingFromExpandingNets 1.6 | yes, accepted design on the board | yes | (a) nets, variance, edge; (b) expansion; (c) Port |
| 2.10 | SamplingFromExpandingNets 2.8 | yes, accepted design on the board | yes | the two distance inequalities; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.10 | SamplingFromExpandingNets 2.9 | yes, accepted design on the board | yes | trails, walk(p, x, s) |
| 2.10 | SamplingFromExpandingNets 2.15 | yes, accepted design on the board | yes | (a) drivers, gossip runs; (b) mild, ρ, contraction; (c) monotone costs; (d) consensus |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 2.11 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 2.11 | SamplingFromExpandingNets 1.6 | yes, accepted design on the board | yes | (a) nets, variance, edge; (b) expansion; (c) Port |
| 2.11 | SamplingFromExpandingNets 2.8 | yes, accepted design on the board | yes | the two distance inequalities; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.11 | SamplingFromExpandingNets 2.10 | yes, accepted design on the board | yes | (b) res(a^L) ≺ 1, d ≼_(1/res(a^L)) 1, 1 ≼_d res(a^m) for m ≼ L |
| 2.11 | SamplingFromExpandingNets 2.14 | yes, accepted design on the board | yes | held flags; (a) start within ≺_(res S) 1 at length L; (b) casts held, within [0, 1] |
| 2.11 | SamplingFromExpandingNets 2.15 | yes, accepted design on the board | yes | (a) drivers, gossip runs; (b) mild, ρ, contraction; (c) monotone costs; (d) consensus |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 2.12 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 2.12 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 2.12 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 2.12 | SamplingFromExpandingNets 1.5 | yes, accepted design on the board | yes | (a) plays, choirs, eval, X^k, run_k for small [k], [m]; (b) menus; (c) solving |
| 2.12 | SamplingFromExpandingNets 2.9 | yes, accepted design on the board | yes | trails, walk(p, x, s) |
| 2.12 | SamplingFromExpandingNets 2.11 | yes, accepted design on the board | yes | (a) embeddings, expansion on embedded objects |
| 2.12 | SamplingFromExpandingNets 3.18 | yes, accepted design on the board | yes | (e) sites, Supply, Port gives Supply (c fast, dim V ≼_d 1) |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G, res; (b) res is 0 off the moderate elements |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes | (b) internal probabilities, Dirac, bind |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes | (e) Dirac, bind, exchange, Cauchy–Schwarz for residue expectations |
| 3.14 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 3.14 | SamplingFromExpandingNets 1.3 | yes, accepted design on the board | yes | (a) beats, locking, stability; (b) screens; (c) readers |
| 3.14 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 3.14 | SamplingFromExpandingNets 1.5 | yes, accepted design on the board | yes | (a) plays, choirs, eval, X^k, run_k for small [k], [m]; (b) menus; (c) solving |
| 3.14 | SamplingFromExpandingNets 4.19 | yes, accepted design on the board | yes | Time = [N] |
| 3.14 | SamplingFromExpandingNets 4.20 | yes, accepted design on the board | yes | lanes, ray, conv, tuned, good data; (a) Fourier bound; (c) lost lanes |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (c) Πf, blocks; (d) products and meets of subobjects |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) sums of maps; (d) joins, ΠU = ⋁ single_i(U_i) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (d) dim Π = Σ dim |
| 3.14 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (a) tr additive, shift and scale of lifts; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, slope |
| 3.15 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 3.15 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 3.15 | SamplingFromExpandingNets 1.5 | yes, accepted design on the board | yes | (a) plays, choirs, eval, X^k, run_k for small [k], [m]; (b) menus; (c) solving |
| 3.15 | SamplingFromExpandingNets 2.11 | yes, accepted design on the board | yes | (a) embeddings, expansion on embedded objects |
| 3.15 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) maxima of legal families on nonempty testable types are attained |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes | (e) Dirac, bind, exchange, Cauchy–Schwarz for residue expectations |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, accepted design on the board | yes | (e) pulses and stairs; (f) the levelwise comparison |
| 3.16 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) maxima of legal families on nonempty testable types are attained |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes | (e) Dirac, bind, exchange, Cauchy–Schwarz for residue expectations |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums; (c) reindexing and iterated sums; (d) averages |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (c) non-increasing set functions; (d) the cost form; (e) telescoping on [n] |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (c) Πf, blocks; (d) products and meets of subobjects |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) sums of maps; (d) joins, ΠU = ⋁ single_i(U_i) |
| 3.17 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 3.17 | SamplingFromExpandingNets 2.9 | yes, accepted design on the board | yes | trails, walk(p, x, s) |
| 3.17 | SamplingFromExpandingNets 2.11 | yes, accepted design on the board | yes | (a) embeddings, expansion on embedded objects |
| 3.17 | SamplingFromExpandingNets 2.14 | yes, accepted design on the board | yes | held flags; (a) start within ≺_(res S) 1 at length L; (b) casts held, within [0, 1] |
| 3.17 | SamplingFromExpandingNets 2.15 | yes, accepted design on the board | yes | (a) drivers, gossip runs; (b) mild, ρ, contraction; (c) monotone costs; (d) consensus |
| 3.17 | SamplingFromExpandingNets 3.18 | yes, accepted design on the board | yes | (e) sites, Supply, Port gives Supply (c fast, dim V ≼_d 1) |
| 4.18 | SamplingFromExpandingNets 1.2 | yes, accepted design on the board | yes | (a) balanced maps; (b) decks, refresh; (c) slim, tiny, testability |
| 4.18 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 4.18 | SamplingFromExpandingNets 2.11 | yes, accepted design on the board | yes | (a) embeddings, expansion on embedded objects |
| 4.18 | SamplingFromExpandingNets 3.18 | yes, accepted design on the board | yes | (e) sites, Supply, Port gives Supply (c fast, dim V ≼_d 1) |
| 4.19 | SamplingFromExpandingNets 1.1 | yes, accepted design on the board | yes | clocks, q, S, M, N, d, fast; (a) growth chain |
| 4.19 | SamplingFromExpandingNets 1.4 | yes, accepted design on the board | yes | (a) rigs, bare maps, the four laws; (b) lasers; Checks: h ≥ 0 for nonempty D |
| 4.19 | SamplingFromExpandingNets 1.5 | yes, accepted design on the board | yes | (a) plays, choirs, eval, X^k, run_k for small [k], [m]; (b) menus; (c) solving |
| 4.19 | SamplingFromExpandingNets 1.6 | yes, accepted design on the board | yes | (a) nets, variance, edge; (b) expansion; (c) Port |
| 4.19 | SamplingFromExpandingNets 1.7 | yes, accepted design on the board | yes | (a) Sampling(c, V), same quantifier order as 4.19(b) |
| 4.19 | SamplingFromExpandingNets 3.18 | yes, accepted design on the board | yes | (e) sites, Supply, Port gives Supply (c fast, dim V ≼_d 1) |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales; (d) moderate and tiny elements |
| 4.19 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted design on the board | yes | (c) a signature at G |
| 4.19 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted design on the board | yes | length categories at G with a signature |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |

The Mathlib items of the needs lines (`Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin` in 2.10; `finProdFinEquiv` in 3.16) exist at the pin, in Mathlib/Algebra/Group/Units/Equiv.lean (the additive forms of `Equiv.mulLeft` and `Equiv.mulRight`), Mathlib/Data/Fintype/EquivFin.lean and Mathlib/Logic/Equiv/Fin/Basic.lean.

## Verified sound

- Declarations read: 0 (the Lean file declares none; its docstring was read against the README and the pins). Targets read: 19 sections, all clauses and routes. Checks tested: 36, all recomputed, none false, none vacuous after the repair (the zero-flag and zero-ray Checks stand beside the Check at const_1 as boundary cases). Convention witnesses recomputed: 5.
- Supplier citations checked: 146 on the needs lines (table above) and every clause letter cited in the routes, the Conventions, the list of words with other meanings and the supplier contracts, against the six designs; all exist and state what is used. The two sections that suppliers add to roadmaps on main and that this README compares (the Lovász extension along chains of a lattice, at the end of MatroidOptimization Layer 4; convolutions with operator coefficients, at the end of SamplingAndDiscreteFourierAnalysis Layer 2) are written in the designs of HyperfiniteLengthCategoriesPartIV and SamplingFromExpandingNets as the README says.
- Other roadmaps cited as comparisons, opened on main or at their open heads: MetricPoincareInequalities §§2.5(c), 2.6(b), 2.6(f), 2.7(d), 3.8(b)–(d) (open head; the constant 96K + 16 is in its §3.8(d)); CATZeroSpaces §1.1; ContinuousRankLatticesAndFiltrationsPartII §4.5 (open head, "Opposite pairs and their cancellation sets"); MatroidOptimization §§4.2 and 4.4; SamplingAndDiscreteFourierAnalysis §6.3; ApproximateNashEquilibria §3.1. None is used as a supplier.
- Library statements: 30 statements set beside the signatures in SAM/Sampling, Cue, March, Scorecard, Twist, Transfer, Phase, Rise, Temper, Dawn, Traverse, Strum, Tremolo, Cool, Hinge and Barrier; hypotheses, constants and quantifier order agree. Locator names: 377 declaration names in 19 Locator lines, each found in the file it is listed under.
- Source locators verified: 13 of OAI26TSF, each on the printed page the README gives (pages 294–313; the printed number read from the running heads of pages 296 and 313): §11.1.1 and |X| ≤ 10 (p. 294), the graph inequality (11.1) and K ≥ 10 (pp. 294–295), Theorem 11.6 and the rank hypothesis before it (p. 296), Definitions 11.11 and 11.12 (p. 301), 11.13 (p. 302), 11.14 and 11.15 (p. 305), Lemma 11.16 (p. 307), Definition 11.19 (p. 309), 11.20 (p. 312), 11.21 (p. 313). The seven differences (i)–(vii) of 4.19 describe the manuscript correctly.
- Ownership: no roadmap on main and none of the 97 open heads I was given states painted flags, the twist inequality, the decrement chain, tremolos or the one-row theorem (searched by these objects), and none declares a Lean name in this roadmap's namespace; MetricPoincareInequalities names this roadmap as a reader of its arguments, which agrees with "Compared, not used".
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap in the README or the Lean file; every section has a Locator line and a needs line; the change is confined to the package folder (README, Lean file, manifest, reports, an empty list of additions).
- Filed text: 23 sections compared (the four opening paragraphs and §§1–19 of board issue 41559); departures: none. The three citations that the filed text writes on needs lines for arguments it calls "not an instance" or "the Lean argues by the pairing" (MetricPoincareInequalities, and the two sections added to MatroidOptimization and SamplingAndDiscreteFourierAnalysis) are carried in the Comparison paragraphs and under "Compared, not used", as the package's report records; the hypotheses the repair wrote out ([m] G-small in 3.15, 4.18(c) and 4.19(a); the truncated note of 3.14(b)) are those the cited definitions and the library carry.

## Not verifiable

- The section check, which did not run in this checkout (above).
- That the supplier sections will keep their ids when the six suppliers are written as packages: the citations were resolved in designs, which a package may still renumber.
- The consumer lines for ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartV, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares: these exist on the board as filed targets only; their filed texts name this roadmap's §19(b) as the README says, but no design fixes their section numbers yet.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Suppliers: all six (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV, VI) are accepted board designs, earlier in the board's merge order, with no text in the roadmap repository yet; README needs lines cite them without section signs.
- Licence: both sources are in the repository openai/math (Apache License 2.0 per its LICENSE file, as the filed text of board issue 41559 describes); the manifest records them as author pages. The Lean file declares nothing taken from that library.
- Not tested: the section check did not run in this checkout, so the needs of the sections were compared by hand only (report, after the adversarial table).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ba607a77ce796a3dc4624cf6b163bb6af5aebf27", "job": "RT-SamplingFromExpandingNetsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
