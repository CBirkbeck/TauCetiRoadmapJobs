<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45608#issuecomment-8076322323 -->
Red team round 1 pass b (claude) of 78b75b0

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources (11 of OAI26TSF at the locators above; 8 docstrings of OAI26lib beside the README's statements of the same objects: the cue, cash, the menu's uniformity, the transfer theorem, the gates, the return of a ray, the merge, the seed ray), none shared beyond the names of objects; largest share OAI26lib, 19 Locator lines naming 380 declarations against 24 page locators of OAI26TSF; contents compared with the file list of OAI26lib's folder SAM (36 files, unordered) and with OAI26TSF §§11.1.1–11.1.5: independent, the 19 sections regroup the files one to four at a time in the order their *Needs:* lines force, and the layers do not follow the manuscript's five subsections, whose method for one row and for many rows is another (4.19, differences (vi) and (vii)).

**Research link:** The sampling theorem 4.19(b) is the formal library's form of Theorem 11.6 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (preprint, 2026, not refereed), and the hypothesis of one step of that collection's formal proofs on elliptic L-functions and Ш; rests on the README Summary and OAI26TSF §11.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the OpenAI collection's Lean files carry every headline (SAM/Sampling.lean `sampling`, SAM/Twist.lean, SAM/Phase.lean, SAM/Transfer.lean, read at commit 25d68c0); no refereed source. Field: mathematics (linear algebra in length categories, expanding permutation nets).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and three format notes, none blocking. Every one of the 19 sections was compared with the filed text, with the formal library's declarations at commit 25d68c0, and with the supplier sections it cites; no statement, hypothesis, constant or quantifier order differs. One fact for the people who approve stands outside the verdict: all six suppliers exist only as designs on the board, and the two mechanical checks see none of the 139 supplier citations (last section).

## C01 — The rule "the family's §n is the section k.n with the same minor number n" does not single out a section of HyperfiniteLengthCategoriesPartII

In the Conventions, "The other parts" (line 20), the sentence "In each of them the family's short number §n is the section k.n with the same minor number n" is offered as the way to translate a family citation. In the design of HyperfiniteLengthCategoriesPartII two sections share each minor number from 5 to 13: its Layer 0 has sections 0.5 to 0.13 (transfer, internal maps, hyper arithmetic, …, saturation) and its Layers 2 to 4 have 2.5, 2.6, 2.7, 3.8, 3.9 and 4.10 to 4.13. A reader who applies the rule to "Part II §6" finds both 0.6 (internal maps) and 2.6 (the residue field). No citation of this README is affected, since each is written with its full id k.n and I checked each one; only the sentence is. Say "in SamplingFromExpandingNets, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI" (where the minor numbers are unique, as the examples that follow in the same bullet show), or add "outside Layer 0 of HyperfiniteLengthCategoriesPartII".

## C02 — The list "Letters reused locally" leaves out several reuses and says that T is a draw from 2.9 on

In the Conventions, "Letters" (line 24), the list reads as complete, and a reader relies on it to know what p, P and T denote in a formula. Three entries do not agree with the text: (i) p "a flag in 1.2" and "the laser's fraction elsewhere", but p is also a flag in 1.5 (the opposite pair (p, m) of the twist inequality, line 184) and a mask of columns in 3.14(a)–(b) (lines 467, 469); (ii) P is not listed, while it is a painted flag in 1.2(g), 1.4(d) and 3.14(d) (lines 90, 159, 481) and the laser's bound elsewhere; (iii) "T is a draw from 2.9 on", but in 3.15, 3.16 and 4.19(a) T is an internal map from a testable nonempty type A to choirs (lines 495, 529, 606), which is weaker than a draw (a draw has a slim domain), and the difference matters in 3.15(b), where T∘g is formed for a balanced g. Add the three entries, and write "T is a draw or an internal family of choirs from 2.9 on".

## C03 — The note of a column, M − (j + 1), is a truncated difference, and 3.14 does not say so although three of its claims are stated for every small [k]

In 3.14(b) (line 469) the note is note_j = M − (j + 1) "in ℕˢ", and the hypothesis k < M enters only in the third sentence of (b). The claims before it (moment(F, board(p)) ≤ moment(strum F, board(p)), cost ≥ 0), the packed beats of (c) and the tremolo inequality of (d) are stated for every k with [k] G-small, where a column j ≥ M has no note unless the difference is truncated at 0. The library's definition is the truncated one (SAM/Strum.lean, `note` and `delay`, natural-number subtraction; SAM/Tremolo.lean, `tremolo_fill`, has no hypothesis k < M), and with it the three claims are true as stated: for j ≥ M the note is 0, the slot of column j has delay 0 and the seeing condition of the route of (d) still holds. The README already writes "(truncated subtraction)" in the route of 1.4(d) for the same reason. Add the two words to the definition of note_j in 3.14(b), or "(0 for j ≥ M)"; the convention witness "Notes" (line 31) and the Check "The notes" are for j < M and stay.

## C04 — The Checks of 2.7 and 2.9 hold for every variant of the statements they test

The Check of 2.7 (line 280) takes F = 0, where both sides of (c) and (d) reduce to 0 ≤ h and 0 ≤ h + ε; the Check of 2.9 (line 333) takes the zero ray, where (b) reads fill ≤ₐ fill. Neither can tell the stated inequality from one with another constant, another sign of the phase, or fee and work exchanged. One that has content, for 2.7: F = const_1. Then tr F = dim X; fill_(bare e)(const_1) = dim X − dim ker(bare e) = rank(bare e) (as in the Check of 1.3); every fee vanishes, since fee_i(const_1) = −pair(const_1, warm_i) − pair(const_1, cold_i) = −tr(warm_i + cold_i) = −tr 0 = 0 (pairing with a constant is the trace, the trace is additive, and warm_i + cold_i = 0); and every work vanishes, since ret const_1 = const_1 (1.2(b)). So (c) reads res(p)·dim X − avg_e rank(bare e) ≤ h and (d) the same with h + ε: the loss of the laser bounds the mean rank deficit of the bare maps. For a rig with good and every θ_e full (p = 1) the loss clause gives dim ker(bare e) ≤ h for every e, which is that inequality. The two present Checks may stay as boundary cases beside it.

## N01 — The *Needs:* line of 2.7 omits §1.2, and its Check cites 4.18(a), a later section

The route of 2.7(d) uses 1.2(d) (line 271), and the statement of 2.7 uses width and energy through fee and work; the *Needs:* line (line 273) and the Dependencies paragraph of Layer 2 list §§1.3, 1.4 and 2.6 only. Add §1.2 to both. The Check of 2.7 takes h ≥ 0 from 4.18(a), which needs 2.12 and so 2.7; the same fact is in the definition of a laser (the loss is a sum of two dimensions; the Checks of SamplingFromExpandingNets §1.4 state it), so cite that, or mark 4.18(a) as used by the Check only.

## N02 — The supplier ids on the *Needs:* lines carry no section sign

The Conventions (line 20) say why, and the form is read correctly: on a copy of the README in which one item was given its sign, the section check listed all 63 items of SamplingFromExpandingNets on the *Needs:* lines, those whose id equals an id of this roadmap (1.1 to 1.5, 2.8 to 2.11, 4.19) included. Once the suppliers exist in the repository the ids can take the sign the rest of the text uses; until then the check passes because it does not know the six names, not because the citations resolve.

## N03 — The definition of a cue in 3.15 does not say that [m] is G-small

cue(r, k, T, p, b) (line 495) uses run_k of choirs of m rows and cool(p, m, i), and the ticketed bound uses res(m); 3.17 states "[q], [qm] and [m] G-small" and 3.13(c) "m G-moderate", and the library's `Cue` carries the smallness of [m]. One clause "with [m] G-small" in 3.15 (and in 4.19(a)) makes the three sections agree.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (its docstring read whole); 19 README sections with 60 lettered clauses and 5 displayed theorems read; 380 declaration names of the Locator lines looked up in the 36 files of OAI26lib they name (all present; the files contain neither `sorry` nor `axiom`); the statements of all 19 sections compared with the library's signatures; 11 locators of OAI26TSF verified at their printed pages; 34 Checks and 5 convention witnesses recomputed; 139 supplier citations on *Needs:* lines (115 distinct section-and-clause citations in the whole README) resolved; 13 citations of roadmaps on main or at open heads resolved.

- **Headline theorems and `Suggested.lean`.** Headlines: the sampling theorem 4.19(b), the twist inequality 1.5, the one-row theorem 2.12(c), the transfer theorem 2.11(b), marches 3.17 with rows by induction 4.18(c), cash 4.19(a). None is statable at the pins: each is about flags of objects of a length category at a scale, and neither the pinned Mathlib (its `Hyperreal` is `Germ (hyperfilter ℕ) ℝ`, Mathlib/Analysis/Real/Hyperreal.lean) nor the pinned Tau Ceti has internal types, scales, residue fields, length categories or flags. The docstring names every headline and what each lacks; nothing is stated in their place; no declaration, so no padding, no sorry'd data, no `set_option`. The finite bound 3.13(b) is statable but is a step of a route; leaving it to the README is right.
- **Statements against the formal library** (OAI26lib, read at the commit the manifest records). Each compared with the declaration named: 1.1 `Screen.cover`, `Screen.Paint` (grain, internal weight, cut clause with ≤), `Paint.add/shift/scale/axis`, `Paint.rise/fall` (0 ≤ u, u moderate, [n] small); 1.2 `ringBack` = (X + p) + m, `Axis.rebate/energy_le/width_le/improves/weak`, `slope_bound`, `bend` (i ≤ n + 1, step for i ≤ n), `width_scale`; 1.3 `fill`, `fill_mid`, `fill_lip` (2 + 2 dim V), `moment_lip` (1 + dim V), `pay_marker`; 1.4 `overlap`, `packing`, `blackouts`, `toll_split/comp`, `terminal`, `price_toll` (n, k, u moderate); 1.5 `Sees`, `Good.twist` (k moderate, 0 ≤ e ≺_q 1, both seeing clauses, dim X ≼_d 1, oak); 2.6 `Pose`, `Room`, `OK`, `seedRay` (offsets 2P and P), `resolution`; 2.7 `laser_fee`, `headFactor`, `dawn`; 2.8 `overlay`, `bigger` = q·S·(n + 1)·B, `Enough`, `fee_cap`, `temper`; 2.9 `reverb`, `Rig.Laser.pay`, `Elastic` (no legality clause), `push`; 2.10 `Hinge.cost` (weights 2, 1, 1), `residual`, `hinge`, `mild`, `fixed_vertex`, `Pivot.hit`, `keep`; 2.11 `factor` = 32·res(rate^L) with rate = 1 − 1/2000000, `Mix.free`, `transfer`; 2.12 `Level`, `Level.next`, `phase`; 3.13 `Cool.Std.tail`, `cool_end`; 3.14 `band_bound`, `band_last`, `band_key`, `cost_low`, `finds`, `tremolo_eval`, `tremolo_fill`; 3.15 `Cue`, `Ticketed`, `tip_lip` (3 + 3 dim), `Cue.tip`, `Cue.base`, `tip_covers`; 3.16 `stack` (through `finProdFinEquiv`, index t + m·j, Mathlib/Logic/Equiv/Fin/Basic.lean), `tally`; 3.17 `Site.March` (g = inverse of the walk of length t), `Site.March.cue`; 4.18 `error_nonneg`, `first_row`, `Can.step`, `Can.run`; 4.19 `Cue.cash`, `Sampling`, `Menu.Solves`, `Port`, `sampling`. No difference in hypotheses, constants or quantifier order; in 4.19(b) the menu precedes k, X, Z, the rig, p, h, f and b, as in `Menu.Solves`.
- **Comparison citations.** MetricPoincareInequalities §§2.5(c), 2.6(b), 2.6(f), 2.7(d), 3.8(b)–(d) at its open head: the constant (96K + 16) and the chain (12K + 2)(2a + 2b) + 8K·D ≤ (24K + 4)(2a + b + D) are there, and at K = 100 give 1202, 800, 2404 and 9,616. MatroidOptimization §§4.2 and 4.4 on main: value f(S) − f(∅) at an indicator, positive homogeneity, convex iff submodular. CATZeroSpaces §1.1 on main: the CN inequality. ContinuousRankLatticesAndFiltrationsPartII §4.5 at its open head: opposite pairs x ⊞ x′ = 0 and cancellation sets. ApproximateNashEquilibria §3.1 and SamplingAndDiscreteFourierAnalysis §6.3 on main: the two homonymous sampling theorems.
- **OAI26TSF.** §11.1 and §11.1.1 (p. 294), Definition 11.3 and (11.1) (p. 295), the rank hypothesis and Theorem 11.6 (p. 296), Definitions 11.11 and 11.12 (p. 301), 11.13 (p. 302), 11.14 and 11.15 (p. 305), Lemma 11.16 (p. 307), Definition 11.19 (p. 309), 11.20 (p. 312), 11.21 (p. 313): each on the page given, the printed page read from the running head; the seven differences (i)–(vii) of 4.19 are each borne out by the text (seed of H fair bits and the bound h + d^(−a); the threshold test; the tiled law; a graph for each length with K², K ≥ 10; |X| ≤ 10; signed bins in a tree; stages with codes and Pauli rotations).
- **Policy.** The pull request changes only the package folder (README.md, Suggested.lean, additions.json, metadata.toml, its report); additions.json is empty and the plan declared no gap; no gap wording, no pull-request number, no process narrative, no machine path, no `lemma`, no `set_option`; every section has a Locator line, a *Needs:* line and a Status line; the Dependencies paragraphs repeat the *Needs:* lines item for item (19 of 19).
- **Ownership.** No section restates a supplier's statement; the comparisons with roadmaps on main and at open heads are comparisons, and none is used by a route. Ownership against the open pull requests was checked through the search of their heads for the objects (twist inequality, decrement chain, tremolo, opposite pairs, price of a toll, fill of a map, one-row theorem, painted flags), not by reading each: only homonyms were found (opposite pairs elsewhere, "painted" in TwistedBundlesAndHermitianPencilsPartIII).
- **Fidelity to the filed text.** 27 sections compared (the 19 numbered sections and the fields Scope, statuses, Owned elsewhere, the manuscript, Why it matters, Known sources, Suggested name, Licence class); no departure. The filed *Needs* entries for MetricPoincareInequalities (board issue 41559, §§10, 11 and 17) and for the two additions to MatroidOptimization and SamplingAndDiscreteFourierAnalysis (§§3 and 5) are carried by name and section in the Comparison paragraphs and under "Compared, not used", which is what the filed Classification lines say of them ("not an instance", "the Lean argues by the pairing"). Added hypotheses that the filed text has elsewhere or that hold automatically: "[q^a] G-small" in 4.18(c) (filed in §19(b); automatic for a fast clock), "G-moderate a" in 1.2(b).
- **Beyond the filed text.** Reviewed like the rest and found true: the Checks and the five convention witnesses; the comparisons with ContinuousRankLatticesAndFiltrationsPartII §4.5 and MatroidOptimization §§4.2 and 4.4; the four Mathlib names; the list of homonyms; the Downstream consumers (each of the six consumers named cites §19(b) in its own filed text); the id maps of the Conventions (C01 on one sentence of them).

### Adversarial pass

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| Conventions, return adds p first | plane, lines u, v, w; P = 1_u, M = shift(1_v, −1) | 1_w + 1_u: cut ⊤ on (0, 1], w ⊓ u = ⊥ on (1, 2], so const_1; const_1 + M = shift(M, 1) = 1_v; 1_w + (P + M) = 1_w + 0 = 1_w | holds; 1_v ≠ 1_w | none |
| 1.1(b), cuts with ≤ | x = indicator of p; the wrong variant t < x | ≤: ⊤ for t ≤ 0, s(p) on (0, 1], ⊥ after = 1_(s(p)); <: s(p) at t = 0 where a grain through 0 asks ⊤ | Check separates the variants | none |
| 1.1(d) | x = indicator of p, u = n = 1, both signs | pair(F, 1_(s(p))) = moment(F, s(p)); −x paints shift(1_(s(¬p)), −1) and the formula gives moment(F, s(¬p)) − tr F = pair(F, 1_(s(¬p))) − tr F | holds | none |
| 1.2(c), (d), (b) | plane witness X = 1_w | pair(1_w, P) = 0, pair(1_w, M) = 0 − 1 = −1, width = 1; energy = 1 + 1 − 0 = 2 = 2·width; (c): 0 − 0 ≤ pair(1_v, M) = 1 − 1 = 0; ‖P‖² = 1, ‖M‖² = 0 − (1 − 2) = 1 | (c), (d) with equality; (b) holds | none |
| 1.2, opposite needed | p = m = const_1 | ret 0 = const_2, not 0 when dim V > 0 | hypothesis needed | none |
| 1.3 | f = 0; f injective; rank 1 on a plane with kernel ℓ | 0; tr X; fill(1_ℓ) = 1 − 1 = 0, fill(1_w) = 1 − 0 = 1, fill(const_1) = 2 − 1 = 1; with a complement in place of the kernel: 1 for 1_ℓ | holds; Check excludes the complement | none |
| 1.3 Comparison | U ↦ dim f(U) | dim f(a ⊔ b) + dim f(a ⊓ b) ≤ dim(f a ⊔ f b) + dim(f a ⊓ f b) = dim f a + dim f b; mid = scale(X + Y, 1/2) = seg(X, Y, 1/2) | submodular; midpoint convexity is the reversed case | none |
| 1.4(b) | all e_i = p, \|I\|ₕ = b; b = 1; b = 0 | res(b)·mass(p) both sides; blackouts 0 ≤ 0; avg mass(p ∩ ¬e_i) ≤ mass(p) | holds, attained | none |
| 1.4(c) | plane, F = 1_w and F = 1_u, y = id | F = 1_w: masses 0, 0, total 1, toll 1, crossing 1; F = 1_u: masses 1, 0, toll 0, crossing 0 | holds | none |
| 1.4(d) route | sliding sum, f(t) = 0 for t > n | k terms f(0), then Σ_(1≤s≤n) f(s) − Σ_(1≤t≤n) f(t) = 0: total res(k)·f(0) | holds | none |
| 1.4 Comparison | monotone supermodular f, f(∅) = 0 | L concave (−f submodular), homogeneous, so superadditive: Σ f(e_i) ≤ L(Σ 1_(e_i)) ≤ L(b·1_p) = b·f(p) | holds | none |
| 1.5 | zero pairs, k = η = 0, F = 1_U; one tap at delay 0 | sees: f_i(⊤) ≤ ⊤, f_i(⊥) = ⊥; ret = id; both sides dim f(U) | holds with equality | none |
| 2.6(d) | P = 2; offsets (P, P) instead of (2P, P) | readings ≤ 6P²M = 24M ≤ 40M; law error ≤ 2P + 2 = 6 ≤ 40; wrong offsets: difference ≈ −2P²M = −8M against 40 | holds; Check excludes the wrong offsets | none |
| 2.6(d) resolution | w₁(x) ≤ w₁(y) + M | 2PM(x_i − y_i) ≤ M + 1 ≤ 2M, so x_i − y_i ≤ 1/P | holds | none |
| 2.7(c), (d) | F = 0; F = const_1 | F = 0: 0 ≤ h; const_1: fees 0, works 0, fill = rank(bare e), so res(p)·dim X − avg rank ≤ h | holds; the F = 0 case tests nothing | C04 |
| 2.7(d) absorption | a = yΛρ | a ≤ ε + a²/ε, the difference being (a − ε/2)²/ε + 3ε/4; bracket: ‖warm‖ + ‖F‖ ≤ res(10P²)²res(P) + res(P) + 1/2 ≤ Λ | holds | none |
| 2.8(a) | q = 2, slot 1 | merge(W, (b₀, t)) has coefficients (b₀ + 1, t + 1) = test(W, b, 1, t + 1); meters differ by S·W_(1,1) | holds | none |
| 2.9(b) | zero ray | Pose(c, P, 1), Room(c, 1); spin = id, reverb = id; fill ≤ₐ fill | holds trivially | C04 |
| 2.10(a) | weights; K = 100 | 4·(1/2, 1/4, 1/4) = (2, 1, 1); 200(6V₁ + 4D) + 2V₁ = 1202V₁ + 800D ≤ 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge | holds, 9,616 ≤ 1,000,000 | none |
| 2.10(c) | L = 2, b = (1, 0); L = 1 | target 2; pivot(0) = 1 < 2, pivot(1) = 2 not < 2; L = 1: pivot(0) = 0, target = b₀ | holds in both directions | none |
| 2.11 factor | ρ = 1 − 1/2,000,000 | ρ ≥ 1/2 gives factor ≥ 32/d; ρ^(2·10⁶) ≤ e^(−1) < 1/2 gives q < (2/ρ^L)^(2·10⁶) = (64/factor)^(2·10⁶) ≤ (1/factor)^(4·10⁶) once factor ≤ 1/64 | holds | none |
| 2.12(c) | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≤ h + ε; −avg rank ≤ 0; mean rank ≥ dim X − ε up to a negligible error | holds | none |
| 3.13(b) | i ≥ n (no clipping); i = 0; the one-step inequality | E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; 0 ≤ n; with y = max(x − p, 0): (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p) | holds; false without + n when 0 < p < 1, i ≥ n ≥ 1 | none |
| 3.13(c) | k = p·m, b = √(res m) | max(k − pm, 0) = 0, E j² ≤ m, (E res j)² ≤ res m ≤ b² | holds | none |
| 3.14(a) | k = 2; band(i, i) | dim left(1) = dim X; band(1, 2) = range key_1, dim 2dim X − dim X; ⊥ | holds | none |
| 3.14(b) | wall(note, M − j); note_j = M − j instead; j ≥ M | {c : M − j ≤ M − c − 1} = {c < j}; the variant gives {c ≤ j}; j ≥ M: no note unless truncated | holds for j < M; truncation unstated | C03 |
| 3.14(b) route | sum of costs over the walls | res(S)·Σ cost = −pair(F, up) − pair(strum F, down) ≤ (‖F‖² − ‖strum F‖²)/2 ≤ dim X^k/2 | holds | none |
| 3.15 | m = 1, i ≥ 1; i = 0 | (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U); 0 | holds | none |
| 3.16 | q = 0; q = 2, m = 3 | dim(band(i, i) ⊓ U) − 0 = 0 ≤ₐ 0; index 4 = 1 + 3·1 is row 1 of Λ_1 | holds | none |
| 3.16(b) route | v(j + 1) − v(j); ends | semigroup at (q − j − 1)m + m; E dim(band ⊓ U) − avg dim run ≤ (stock(i) − E stock) − (stock(i) − avg stock_pool(i)) = v(q) − v(0) | holds | none |
| 4.18(b) | i = 0; i = j + 1 | 0 − avg ≤ 0 ≤ h + ε; res(p)·dim(band(j, j + 1) ⊓ U) ≤ res(p)·dim W | holds | none |
| 4.19(b) | a = 0; k = 0; k = p·m, p = 1 | k ≤ p ≤ 1 (a laser has p ≤ 1), b ≥ 1, dim ker ≤ dim X ≤ b·dim X; dim X⁰ = 0; bound h + √(res m)·dim X against res(m)·dim X | holds | none |
| Summary | quantifier order; "not negligible" | menu before k, the rig and b; 1 ≼_d ε is the negation of ε ≺_d 1 for ε > 0 | agrees with 4.19(b) | none |

### Supplier citations of the *Needs:* lines

"Found" means: the section heading and the clause exist in the supplier's design on the board, read in the form it had on the day of this review. None of the six suppliers is on main, in an open pull request of the roadmap repository or in the merge order (see the last section).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its design on the board | yes | (c)–(e): telescoping over internal subsets and over [n] |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, in its design on the board | yes | (c): U ≤ V with dim V ≤ dim U gives U = V |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.1 | yes, in its design on the board | yes | grains |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, in its design on the board | yes | flags, within [a, b], boxes, const_a; (c) |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, in its design on the board | yes | cutwise operations and indicators |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, in its design on the board | yes | (d): the cut criterion of X + Y, shift, scale, monotonicity of + |
| 1.1 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, in its design on the board | yes | (e) pulses and stairs, (f) the levelwise comparison |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its design on the board | yes | (a) tr additive; (b) lifts of sub- and supermodular functions; (c) moment, pair, supermodularity, superadditivity |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in its design on the board | yes | (a) cone identities; (c) bounds for boxed flags; (d) passing through a map |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 1.2 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, in its design on the board | yes | (d): the cut criterion of X + Y, shift, scale, monotonicity of + |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.9 | yes, in its design on the board | yes | (b): X + 0 = X |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its design on the board | yes | (a) tr additive; (b) lifts of sub- and supermodular functions; (c) moment, pair, supermodularity, superadditivity |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in its design on the board | yes | (a) cone identities; (c) bounds for boxed flags; (d) passing through a map |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, in its design on the board | yes | identities of the pairing and the norm; (c) π(X, c(a)) = a·tr X |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in its design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 1.2 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, in its design on the board | yes | fine points; (b) d² through pair |
| 1.2 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in its design on the board | yes | (a) pseudometric; (b) mid, the CN inequality, the midpoint pairing |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes | (c): dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.3 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, in its design on the board | yes | cutwise operations and indicators |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, in its design on the board | yes | lift and its linearity; (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, in its design on the board | yes | tr, over, leak_f and its subadditivity; (c)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its design on the board | yes | (a) tr additive; (b) lifts of sub- and supermodular functions; (c) moment, pair, supermodularity, superadditivity |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in its design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 1.3 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, in its design on the board | yes | fine points; (b) d² through pair |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in its design on the board | yes | (a) pseudometric; (b) mid, the CN inequality, the midpoint pairing |
| 1.4 | HyperfiniteLengthCategories 4.10 | yes, in its design on the board | yes | (c): a legal family on a testable type is internal |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.7 | yes, in its design on the board | yes | (d): small types (internally finite, moderate cardinality) |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its design on the board | yes | (c)–(e): telescoping over internal subsets and over [n] |
| 1.4 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its design on the board | yes | (a) tr additive; (b) lifts of sub- and supermodular functions; (c) moment, pair, supermodularity, superadditivity |
| 1.5 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 1.5 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 1.5 | SamplingFromExpandingNets 4.19 | yes, in its design on the board | yes | Time = [N] |
| 1.5 | SamplingFromExpandingNets 4.20 | yes, in its design on the board | yes | T = N − M², conv, tuned(z), good data; (a) the Fourier bound; (c) the lost-lanes bound |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its design on the board | yes | (c)–(e): telescoping over internal subsets and over [n] |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes | (c): dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in its design on the board | yes | (c)–(d): maps into products, products and meets of subobjects |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in its design on the board | yes | (d): joins, U_i ≤ ⋁U, the map out of a product |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, in its design on the board | yes | (d): dim Π = Σ dim |
| 1.5 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, in its design on the board | yes | tr, over, leak_f and its subadditivity; (c)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in its design on the board | yes | (a) cone identities; (c) bounds for boxed flags; (d) passing through a map |
| 1.5 | HyperfiniteLengthCategoriesPartVI 4.11 | yes, in its design on the board | yes | pi of a legal family of flags, with cuts Π(x_i)_t |
| 2.6 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 2.6 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 2.6 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its design on the board | yes | laws of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in its design on the board | yes | R_G and res, monotone and multiplicative on moderate elements |
| 2.6 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in its design on the board | yes | (a) cone identities; (c) bounds for boxed flags; (d) passing through a map |
| 2.7 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 2.7 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 2.7 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its design on the board | yes | laws of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 2.8 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 2.8 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 2.8 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its design on the board | yes | laws of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 2.8 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in its design on the board | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds |
| 2.9 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 2.9 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 2.9 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 2.9 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 2.9 | SamplingFromExpandingNets 1.5 | yes, in its design on the board | yes | plays, choirs, eval, X^k, run_k, menus, solving |
| 2.9 | SamplingFromExpandingNets 2.8 | yes, in its design on the board | yes | d(X,Z)² ≤ 2d(X,Y)² + 2d(Y,Z)²; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.9 | SamplingFromExpandingNets 4.19 | yes, in its design on the board | yes | Time = [N] |
| 2.9 | SamplingFromExpandingNets 4.20 | yes, in its design on the board | yes | T = N − M², conv, tuned(z), good data; (a) the Fourier bound; (c) the lost-lanes bound |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in its design on the board | yes | (e): legal families on nonempty testable types attain their maximum |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in its design on the board | yes | (e): Dirac, bind, exchange and Cauchy–Schwarz for residue expectations |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 2.9 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, in its design on the board | yes | (c): telescoping a legal family of maps over internal predicates |
| 2.9 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in its design on the board | yes | (a) cone identities; (c) bounds for boxed flags; (d) passing through a map |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in its design on the board | yes | (a) pseudometric; (b) mid, the CN inequality, the midpoint pairing |
| 2.10 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 2.10 | SamplingFromExpandingNets 1.6 | yes, in its design on the board | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 2.10 | SamplingFromExpandingNets 2.8 | yes, in its design on the board | yes | d(X,Z)² ≤ 2d(X,Y)² + 2d(Y,Z)²; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.10 | SamplingFromExpandingNets 2.9 | yes, in its design on the board | yes | trails over J × Bit and walk(p, x, s) |
| 2.10 | SamplingFromExpandingNets 2.15 | yes, in its design on the board | yes | (a) drivers and gossip runs; (b) mild nets, ρ, contraction; (c) monotone costs; (d) consensus |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, in its design on the board | yes | transfer of finite statements |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 2.11 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 2.11 | SamplingFromExpandingNets 1.6 | yes, in its design on the board | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 2.11 | SamplingFromExpandingNets 2.8 | yes, in its design on the board | yes | d(X,Z)² ≤ 2d(X,Y)² + 2d(Y,Z)²; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b); (d) |
| 2.11 | SamplingFromExpandingNets 2.10 | yes, in its design on the board | yes | (b): res(a^L) ≺ 1 and d ≼_(1/res(a^L)) 1 for standard 0 < a < 1 |
| 2.11 | SamplingFromExpandingNets 2.14 | yes, in its design on the board | yes | held flags; (a) traces start ≺_(res S) 1 from the family at length L; (b) casts are held |
| 2.11 | SamplingFromExpandingNets 2.15 | yes, in its design on the board | yes | (a) drivers and gossip runs; (b) mild nets, ρ, contraction; (c) monotone costs; (d) consensus |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its design on the board | yes | laws of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 2.12 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 2.12 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 2.12 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 2.12 | SamplingFromExpandingNets 1.5 | yes, in its design on the board | yes | plays, choirs, eval, X^k, run_k, menus, solving |
| 2.12 | SamplingFromExpandingNets 2.9 | yes, in its design on the board | yes | trails over J × Bit and walk(p, x, s) |
| 2.12 | SamplingFromExpandingNets 2.11 | yes, in its design on the board | yes | (a): embeddings; expansion passes to objects that embed |
| 2.12 | SamplingFromExpandingNets 3.18 | yes, in its design on the board | yes | (e): sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, in its design on the board | yes | transfer of finite statements |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in its design on the board | yes | R_G and res, monotone and multiplicative on moderate elements |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in its design on the board | yes | (e): Dirac, bind, exchange and Cauchy–Schwarz for residue expectations |
| 3.14 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 3.14 | SamplingFromExpandingNets 1.3 | yes, in its design on the board | yes | (a) beats, locking, u-stable; (b) screens; (c) readers |
| 3.14 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 3.14 | SamplingFromExpandingNets 1.5 | yes, in its design on the board | yes | plays, choirs, eval, X^k, run_k, menus, solving |
| 3.14 | SamplingFromExpandingNets 4.19 | yes, in its design on the board | yes | Time = [N] |
| 3.14 | SamplingFromExpandingNets 4.20 | yes, in its design on the board | yes | T = N − M², conv, tuned(z), good data; (a) the Fourier bound; (c) the lost-lanes bound |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in its design on the board | yes | (c)–(d): maps into products, products and meets of subobjects |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in its design on the board | yes | (d): joins, U_i ≤ ⋁U, the map out of a product |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, in its design on the board | yes | (d): dim Π = Σ dim |
| 3.14 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its design on the board | yes | (a) tr additive; (b) lifts of sub- and supermodular functions; (c) moment, pair, supermodularity, superadditivity |
| 3.15 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 3.15 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in its design on the board | yes | (e): legal families on nonempty testable types attain their maximum |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in its design on the board | yes | (e): Dirac, bind, exchange and Cauchy–Schwarz for residue expectations |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, in its design on the board | yes | (e) pulses and stairs, (f) the levelwise comparison |
| 3.16 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in its design on the board | yes | (e): legal families on nonempty testable types attain their maximum |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in its design on the board | yes | (e): Dirac, bind, exchange and Cauchy–Schwarz for residue expectations |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its design on the board | yes | (b)–(d): residue sums, reindexing, iterated sums, averages |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its design on the board | yes | (c)–(e): telescoping over internal subsets and over [n] |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes | (c): dim(U ⊓ ker f) + dim f(U) = dim U |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in its design on the board | yes | (c)–(d): maps into products, products and meets of subobjects |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in its design on the board | yes | (d): joins, U_i ≤ ⋁U, the map out of a product |
| 3.17 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 3.17 | SamplingFromExpandingNets 2.9 | yes, in its design on the board | yes | trails over J × Bit and walk(p, x, s) |
| 3.17 | SamplingFromExpandingNets 2.11 | yes, in its design on the board | yes | (a): embeddings; expansion passes to objects that embed |
| 3.17 | SamplingFromExpandingNets 2.14 | yes, in its design on the board | yes | held flags; (a) traces start ≺_(res S) 1 from the family at length L; (b) casts are held |
| 3.17 | SamplingFromExpandingNets 2.15 | yes, in its design on the board | yes | (a) drivers and gossip runs; (b) mild nets, ρ, contraction; (c) monotone costs; (d) consensus |
| 3.17 | SamplingFromExpandingNets 3.18 | yes, in its design on the board | yes | (e): sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.18 | SamplingFromExpandingNets 1.2 | yes, in its design on the board | yes | (a) balanced maps, (b) decks and refresh, (c) slim and tiny types |
| 4.18 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 4.18 | SamplingFromExpandingNets 2.11 | yes, in its design on the board | yes | (a): embeddings; expansion passes to objects that embed |
| 4.18 | SamplingFromExpandingNets 3.18 | yes, in its design on the board | yes | (e): sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.19 | SamplingFromExpandingNets 1.1 | yes, in its design on the board | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain |
| 4.19 | SamplingFromExpandingNets 1.4 | yes, in its design on the board | yes | rigs with the lock, plus, phase and momentum laws, bare maps; lasers (P, p, h) with 0 ≤ p ≤ 1 |
| 4.19 | SamplingFromExpandingNets 1.5 | yes, in its design on the board | yes | plays, choirs, eval, X^k, run_k, menus, solving |
| 4.19 | SamplingFromExpandingNets 1.6 | yes, in its design on the board | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 4.19 | SamplingFromExpandingNets 1.7 | yes, in its design on the board | yes | (a): Sampling(c, V), with the same quantifiers as 4.19(b) |
| 4.19 | SamplingFromExpandingNets 3.18 | yes, in its design on the board | yes | (e): sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes | (c): dim(U ⊓ ker f) + dim f(U) = dim U |

### Output of the two checks

Dependency check:

```
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 3a190ea520ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. Both results say nothing about the six suppliers: the checks do not know their names (N02).

Filed text: 27 sections compared; departures: none

## Not verifiable

- **The suppliers at a fixed version.** SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI are designs on the board; the head under review holds only their filed texts. I read each design in the form it had on the day of this review and resolved every citation against it, but a design is not an accepted text: its ids and clauses can still move (the review of the design of HyperfiniteLengthCategoriesPartIV on the board asks for changes), and the citation table above then has to be made again.
- **The homonym in ExtractionOfGaussianFlagsPartV.** Its filed text has rays, spins, waves and opposed pairs; whether its objects are "ensembles" as line 25 says could not be read from a design.
- **Elaboration.** No Lean was run in this pass. The file has no declaration, so the comparison of elaborated signatures has no object.
- **The library beyond the files named.** The Status sentence (line 32) says the named files contain no `sorry` or `axiom`; that was checked in those 36 files, not in the files they import.

## Source issues

- none

## Copyright, licences and scope

Source independence: 19 passages compared with 2 sources (11 of OAI26TSF at the locators above; 8 docstrings of OAI26lib beside the README's statements of the same objects: the cue, cash, the menu's uniformity, the transfer theorem, the gates, the return of a ray, the merge, the seed ray), none shared beyond the names of objects; largest share OAI26lib, 19 Locator lines naming 380 declarations against 24 page locators of OAI26TSF; contents compared with the file list of OAI26lib's folder SAM (36 files, unordered) and with OAI26TSF §§11.1.1–11.1.5: independent, the 19 sections regroup the files one to four at a time in the order their *Needs:* lines force, and the layers do not follow the manuscript's five subsections, whose method for one row and for many rows is another (4.19, differences (vi) and (vii)).

Research link: The sampling theorem 4.19(b) is the formal library's form of Theorem 11.6 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (preprint, 2026, not refereed), and the hypothesis of one step of that collection's formal proofs on elliptic L-functions and Ш; rests on the README Summary and OAI26TSF §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the OpenAI collection's Lean files carry every headline (SAM/Sampling.lean `sampling`, SAM/Twist.lean, SAM/Phase.lean, SAM/Transfer.lean, read at commit 25d68c0); no refereed source. Field: mathematics (linear algebra in length categories, expanding permutation nets).

## For the human reviewers

- Suppliers: SamplingFromExpandingNets and HyperfiniteLengthCategories with Parts II, III, IV, VI are board designs, absent from main, the open pull requests and merge-order/ORDER.txt; the two checks do not see the README's 139 citations of them.
- Licence: both sources are files of the public repository openai/math (Apache-2.0 LICENSE, copyright placeholder unfilled according to the filed text); sources.toml classes them `author-page`; the README's Locator lines list 380 declaration names of that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "78b75b01ded57230ad49c4a3e2092e424faf9c2a", "job": "RT-SamplingFromExpandingNetsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
