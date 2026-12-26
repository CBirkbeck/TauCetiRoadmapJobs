<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8094726761 -->
Review (claude) of 9c4a3a7

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources (the 15 sampled sections with their library files, four items of 4.22 with the manuscript, the Summary and the module docstring), and a scan for shared six-word runs over the 34 library files and the manuscript; none shared beyond formulas, declaration names and the manuscript's title, the longest run of prose being six words (OAI26TSF line 8356, in item 1 of 4.22). Largest share OAI26lib, 33 of 40 locators. Contents compared with OAI26lib: it has folders and an import order, no table of contents; Layer 1 draws on its Housing files and Layers 2–4 on its Geo files, in the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8 and 2.9; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 3.15 needs 3.14; 4.19–4.21 need 4.16), and the four layers are those of the filed text: independent.

**Research link:** the stock, the ready gates and the stakes are the inputs of the veto of ObstructionToMixingPartIII, the collection's form of Theorem 12.9 of OpenAI's 2026 preprint on Tate–Shafarevich groups, which its assemblies use for the zeros of elliptic L-functions and for rank against order of vanishing; this rests on the README's Summary and on OAI26TSF pp. 338–345, which I read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline is carried by the OpenAI collection's Lean files (openai/math at commit 25d68c0, read) and its 2026 preprint, neither refereed. The field is mathematics: finite combinatorial constructions and real inequalities. The lowest rung uses Mathlib's finite sums and partial equivalences.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of ObstructionToMixing carry no section sign, so the section check no longer reads them as citations of that roadmap, and 13 of the 18 cited ids are ids of this roadmap's own sections

   The project schedules work section by section from the needs lines. For 2.8, 2.10, 4.16, 4.20 or 4.21 the section check therefore records no dependence on a section of ObstructionToMixing, and an id such as `ObstructionToMixing 2.8` or `ObstructionToMixing 4.20` can be taken for section 2.8 or 4.20 of this roadmap: the Conventions themselves warn that "ObstructionToMixing 2.8 is the section on glyphs and boards there, not 2.8 here".

   How I know. The Conventions (the item "Citing the roadmaps read from their designs", line 40) write the sections of five roadmaps as the name followed by a bare id, and ObstructionToMixing is one of the five. That form was the only one that passed while ObstructionToMixing was a board design. It is now an open roadmap pull request (9253), whose README has every cited heading (1.1–1.3, 1.5–1.7, 2.8, 3.13–3.15, 3.17, 3.18, 4.19–4.21, 5.24, 5.26, 5.27) with the clauses this package uses. On the README as it stands, the section check reports that it read the citations of two roadmaps at open heads, PressureLawsAndTaggedPacketsPartIV and ActivationOfProjectedProductsPartII, and ObstructionToMixing is not among them. On a copy in which only the ObstructionToMixing citations are given a sign, it reports three, the third being ObstructionToMixing at the head f5caab5 of pull request 9253, with 0 findings. So the 47 citations on the needs lines of 2.8–2.10, 3.12, 3.13, 4.16 and 4.19–4.21 are not read today. The ids 1.1, 1.2, 1.3, 1.5, 1.6, 1.7, 2.8, 3.13, 3.14, 3.15, 4.19, 4.20 and 4.21 are headings of both roadmaps. The dependency check between roadmaps is not affected: it reads the edge in both forms.

   The smallest change. Write the ObstructionToMixing citations with a sign on the needs lines (47 places) and in the Dependencies paragraphs of Layers 2, 3 and 4 (47 places), one id per item as now: `ObstructionToMixing §1.1; ObstructionToMixing §1.2; …`. In the Conventions item, take ObstructionToMixing out of the list and replace its two examples by a roadmap that stays in the list. Leave SimultaneousArithmeticRealization, HyperfiniteLengthCategories and its Parts II and III as they are: on a copy with those signed as well, the section check gives 43 unresolved citations (34 and 9), "no roadmap has that name", because none of them is on main or in an open roadmap pull request. With only ObstructionToMixing signed, the section check gives 0 findings and the dependency check 0 problems.

**Summary.** Changes are needed, for one reason: the 94 citations of ObstructionToMixing on the needs lines and in the Dependencies paragraphs carry no section sign, and now that ObstructionToMixing is an open roadmap pull request the section check does not read them as supplier citations, although 13 of the 18 cited ids are also ids of this roadmap's own sections. Of the two findings of round 1, the false sentence on activity is repaired, and the missing supplier was answered as not actionable for a reason that I checked and that holds. The mathematics, the sampled sources, the Lean file and the filed text are sound. There are one finding, two small corrections and two format notes.

## Findings of round 1

- **F01 (P1), the sections of SimultaneousArithmeticRealization: settled, not raised again.** The repair answered "not actionable in this package", because the supplier states every cited section in its design submission. The reason holds. SimultaneousArithmeticRealization has three open design submissions on the board, and I read `packages/SimultaneousArithmeticRealization/design/README.md` at the head of each. Their Layer 1 differs in four lines only: one sentence appended to §1.6(g) and a longer locator list in one, the sign of two citations in another. Every clause this package uses is there: Valid with `1000 ≤ d`, `d²·s ≤ 1`, `s^(−1000) ≤ zmin ≤ M`, `ε·M^10 ≤ 1` (§1.1(a)); Fits with at most M colours, labels and slots (§1.1(e)); Ready with "for every finite D, every h : D → ℝ with |h_j| ≤ 1 for all j and every real N ≥ 1 with #D·N ≤ s^(−10)" (§1.2(e)); the calculus (i)–(v) of §1.3; §1.4(a), (b), (d); §1.5(a)–(c); and the window `q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ]` of §1.6(g). That design names this roadmap among its consumers and none of its needs lines cites it. What remains is for the maintainers (last section).
- **F02 (P2), activity and zero gates: repaired.** The Check of 1.1 now reads: "Activity … does not exclude it on V = 0, where ker 0 = ⊤ = ⊥ and the action of the previous Check is active. It excludes it on an object of length 1, where ⊤ ≠ ⊥ (dim ⊤ = 1 and dim ⊥ = 0, HyperfiniteLengthCategoriesPartIII §3.9(c)), as soon as some internal table g has ★Ready(1/L, g): the zero map gate(g) has kernel 0⁻¹(⊥) = ⊤ (HyperfiniteLengthCategoriesPartIII §3.12(b))." I checked each step: §3.9(c) there has "dim U = 0 if and only if U = ⊥" and dim X = dim ⊤; §3.12(b) has ker f = f⁻¹(⊥), and x ∈ 0⁻¹(⊥) for every x because 0·x = 0 ∈ ⊥. The condition "as soon as some internal table is ready" is needed and is stated: with no ready table activity is vacuous. The same error occurs nowhere else: the Summary, the sentence after the needs line of 1.1, Downstream consumers, Scope and ownership and the module docstring all call activity a hypothesis that this roadmap does not prove.

## C01 — The sentences on activity in 1.1 use the tolerance 1/L where the section's stock is an arbitrary internal stock, which has no L

In 1.1 the stock S is any internal stock with the number d of an internal environment. The sentence after the needs line (line 84) and the Check "Gates may vanish" (line 93) speak of tables with ★Ready(1/L, g). L is the real of a stage, introduced for Layers 2–4, and ObstructionToMixingPartIII §4.11 defines the hypothesis only for the internal stock of a stage p, with 1/L_p. A reader of 1.1 alone cannot tell which L is meant. Say it once, for instance "for the internal stock of an internal stage p, with L the real of p", in the sentence after the needs line; the last sentence of the Check already does so for the walk.

## C02 — The Check "The weight hypothesis cannot be dropped" of 1.7 gives members to the groups of a block with nonempty columns and lanes, but the label and output groups also need a row

The Check (line 271) concludes that every valid certificate of the problem of the zero table claims 0, which is true. Its argument takes members of the three groups x(i, j), y(r, i) and z(r, j) of a block with nonempty columns and lanes; the last two exist only for a row r. The row is there: for nonempty lanes the row clause of ActivationOfProjectedProductsPartII §4.14(c) reads `(1 − q)·#I·(1 + t)^(#axes)·(…) ≤ #R` with a positive left side when I is nonempty, so R is nonempty. Add the clause "and rows, by the row clause" after "with nonempty columns and lanes".

## N01 — The Check of 1.1 rests on 3.15, a later section that the needs line of 1.1 does not list

The repaired Check cites "3.15 and transfer". No cycle arises: 3.15 needs 3.14, which needs 1.3 and 3.11–3.13, and none of these needs 1.1. Either list 3.15 on the needs line or say in the Check that 3.15 is used by this Check only.

## N02 — The manifest's locator for OAI26lib does not name Geo/Relative and Production, which the References and Downstream consumers cite for the headline of ObstructionToMixingPartIII

`sources.toml` lists the files of sections 1.1–4.21. Add the two files to that locator, with `cited_for` naming Downstream consumers.

## Verified sound

**What was read.** All of `README.md` (22 numbered sections, every Check, the Conventions, Scope and ownership, the supplier contracts), `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` (no addition), the filed text of board issue 41707 whole, the round 1 review and its repair report.

**Sources (step 2).** The manifest flags no locator as unverified. Each of the 33 library files named on a Locators line is in the sources cache at commit 25d68c0, and a script found every declaration name of every Locators line in its file (the twelve fields of `Action` by reading the structure). For the 15 sampled sections I compared the statement with the declarations:

| section | file and declarations opened | result |
| --- | --- | --- |
| 1.1 | Housing/Action.lean, `Action` and its fields | the seven laws with the same hypotheses; additivity only when the sum is a scalar or a signed cell table |
| 1.3 | Housing/Panel.lean (`Piece`, `Good`, `union`, `Split`, `Panel`, `Valid`, `Pack`, `Packed`); Housing/Pack.lean | every clause of validity, with `s^21000`, `(1 − s²)`, the eighth power and core at `s^100`; `Packed.union` asks a finite family |
| 1.5 | Housing/Frame.lean (`radius`, `Good`, `Envelope`, `Wide`, `Thin`, `dens`, `Envelope.radius_le`, `Envelope.normal_core`, `Wide.cell`, `Thin.pin`, `Thin.brick`) | constants `s^10`, `1/s`, `(1 − s^4)`, `ε·s^9`, `ε·s^50` agree; `dens` asks `0 ≤ z`, `radius_pos` asks `0 < z` |
| 1.6 | Housing/PanelFrame.lean | `gz` is at level `z + t·z`; `wide_x`, `wide_z`, `thin` ask Fits and H of absolute value at most 1, as the section does |
| 1.7 | Housing/Activate.lean (`value`, `Valid.load`, `load`, `mass`, `claim`, `Piece.Packed.ready`); Housing/Cert.lean (`range`, `cert_valid`) | `ready` has the hypotheses `s ≤ tol` and `Up (tol/2)` on the weights; `cert_valid` asks `1 ≤ N` and the cap on `#U·N` |
| 2.9 | Geo/Paint.lean, Geo/Booth.lean | tags 2, 3, 4, 5; `paint_next` is the absolute difference 1 at the red tag; `booth_cover`, `booth_apart` as stated |
| 2.10 | Geo/Lights.lean, Geo/Inventory.lean (`plug`, `dummy`, `box`, `Stage.stock`, `fits`) | the dummy has active tag 1 and the indicator of tag 1; colours are the cells of slots |
| 3.11 | Geo/Bobbin.lean (`Bobbin`, `Sends`, `line`), Geo/Drum.lean (`drum`, `valid`, `packed`) | `valid` asks a nonempty input set; `packed` does not |
| 3.12 | Geo/Limits.lean (`quota`, `bridge_ready`) | tolerance `L⁻¹`; the quota is the sum the route writes |
| 3.13 | Geo/Yards.lean (`attic`, `hall`), Geo/Routes.lean (`descend`, `ascend`, `forward`) | `forward` sends attic(j, Z) to attic(j + 1, X) under Close(s^10, sh X, sh Z) |
| 3.14 | Geo/Pad.lean (`Parade`, `Key`, `xKey`, `ready`, `seat_table`) | the parade's fields and the decoding by slot kind and mask |
| 4.16 | Geo/Stake.lean | `scale`, `coin`, `streak`, `stake`, `valuation` at `s^450`, `value_near` at `10^7/N^40`, `coin_rule` |
| 4.18 | Geo/Basket.lean (`Adds`, `Advance`, `exists_advance`, `exchange`) | both branches of Advance as stated |
| 4.19 | Geo/Faces.lean | the three bounds with `streak·N²` and `streak/N` |
| 4.21 | Geo/Balance.lean (`atlas`, `close_av`, `lost_stake`, `balanced`, `suite`), Geo/Sample.lean (`Atlas`) | `lost_stake` holds for every regular suite; `close_av` asks a nonempty index type |

For 4.22 I read OAI26TSF at Definitions 8.5–8.9 (printed pp. 169–170, read from the running heads), Theorem 12.9 (p. 338), §12.4.2 (p. 341) and "Lengths of repeated copies" (p. 345): `m/l = (1 + t)^(g+2)` and `l/b ≥ exp(d^.35)` are in Definition 8.8, and the ⌈e_8⌉ layers with Q doubling open §12.4.2.

**Adversarial pass (step 3).** Values computed in this round, on the sampled sections, the headlines and the repaired Check; for the other sections I rely on the rows of round 1, which carry computed values.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, repaired Check | V = 0; dim V = 1; a stock with no ready table | on V = 0, ker 0 = ⊤ and dim ⊤ = 0, so ⊤ = ⊥: active. On dim V = 1, ker 0 = ⊤ with dim 1 ≠ 0 = dim ⊥: not active once a ready g exists. With no ready g the condition is empty | true as repaired | C01, N01 |
| 1.3(d), Checks | I = ∅ | (cols) gives #{j : tile j = u} ≤ 0, so J = ∅; (rows) reads 0 ≤ #R; (full) forces P_x = ∅ | the empty-input piece is packed | none |
| 1.5(a), (c), (e) | d = 1000, s = 10^(−6); t_a = 2 = p_a | (d + 8)·s^500 = 1008·10^(−3000) ≤ 10^(−2988); (1 − s^4) w/2 + s^4 w/4 = (1 − s^4/2) w/2; 2·ε·M/s ≤ s^14/(4M) is 8εM² ≤ s^15; \|2·2 − 1\| = 3 | holds; \|t_a\| = 1 is needed | none |
| 1.6(a) | t = 10 and t = s | rz at level 11z ≤ 11M ≤ M/s^10, centres within 2 ≤ 1/s; ry widths ≥ s/M ≥ s^10/M | good frames | none |
| 1.7(a)–(b) against the supplier's block | spec at q = s²; widths of by; row clause; lanes | 6·h_e/θ = 6ε·s^110 and 6(1 − s^4)ε·s^100, halves ≤ ε·s^50; (1 + t)^7·(1 + t^(k+1)/t^k) = (1 + t)^8; θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·s^(−10) = s^990·#I; (1 − a)(1 − b) ≥ 1 − a − b at a ≤ tol/4, b = 3tol/4 | every clause of validity is met; the claim bound follows | C02 |
| 1.7(c), headline | empty piece, D nonempty, tol < 1 | weight(∅) = 0 < weight(all), so the hypothesis fails; a block with I, J nonempty has R nonempty and members, hence an edge, and the zero table has none: claim 0 < (1 − tol)·log 2·mass(h) | the hypothesis is needed | C02 |
| 2.9(a), Checks | base shape; layer 3 | paint(base) = (0, 1, w, 0, 0, 0); paint_3 = (0, 0, 1, 0, 0, 0); after the blue step (0, 1, w, 1, 0, 0); the base with default glyphs is a board (blue and mark pending with equal glyphs) | holds | none |
| 2.10(a)–(c) | bounds | side·K ≥ (1/2)(1/2)/1.01 = 1/4.04, span ≥ 1/(404·d·K); hop ≤ (100/d)(5/2)zmin^41; pitches ≤ 2zmin·2zmin·zmin·zmin = 4zmin^4; flashes ≤ zmin^450·zmin·zmin^10; labels ≤ 6·zmin^1000 + zmin^500 ≤ M; plug(x, x, a) has σ_a = 0 and width 0 | Fits holds; the dummy is needed | none |
| 3.11(a)–(c) | jump ∈ [1/4, 10]; sl(X) = ∅ | widths in [κz/8, 20κz], 20·κ·zmin^50 = 20·s^500·zmin^(−51); #Pairs = 1 ≤ s^21000·#sl(X); (1 − s²) ≤ (1 − s^10) ≤ e^(−s^10); Close(a, 0, y) forces y = 0 | holds, empty case included | none |
| 3.12, headline | H ≥ 16L, L ≤ e^n | H ≤ (1 + 1/(2L))(H − 1) is H − 1 ≥ 2L; s = exp(−n^40) ≤ exp(−n) ≤ 1/L because a stage has L ≤ e^n; echo_j·4^(jd)·4^(−j(d+8)) = 1 | holds | none |
| 3.13(b)–(d) | P ∈ [3/2, 5/2] | jumps P − 1 ∈ [1/2, 3/2], 4/P − 1 ∈ [3/5, 5/3], 3; row counts echo_j·shares·P^8 against echo_j·copies, and 4^8·echo_j on both sides of (c), (d); zmin/(2·(5/2)^8) = zmin/3052 ≥ s^(−21000) | the three Sends hold | none |
| 3.14, 3.15, headline | hub and stage slots of an open layer; X = Z = ∅ | hub with u ∈ Z in over(j), else down(j, u); stage with u ∈ X in star, else up(j, u), both needing only j open; with empty masks over(j) joins two empty attics | split, packed, ready; walk entries join a hub and a stage slot of one node | none |
| 4.16(c), headline | sums and constants | (d + 1)·s^480 ≤ s^479; s^450 + 10^6/N^40 ≤ 10^7/N^40; A²·2·coin ≥ 1/2 gives coin ≥ 1/(4A²) | holds | none |
| 4.17, matrix convention | f_π and its inverse | `PEquiv.toMatrix f i j = if j ∈ f i then 1 else 0`, so op(π)(z, x) = [x ∈ f_π⁻¹(z)] is the matrix of the inverse; `self_trans_symm` gives ofSet of the domain, so mul(op rev π, op π) = diag(src) | the stated identities are Mathlib's | none |
| 4.18, Check | four shares | b = {1, 2, 3}, c = {2, 3}: v = {1, 2}, a = {3}, a ∪ v = b, #a = 3 + 2 − 4 | holds | none |
| 4.19 | N = 2^40 | coin/N^39 ≤ streak·N² is 2/N ≤ (log 2)³ ≈ 0.333; stake − (coin − streak·count) = (stake − scale·price) − coin(1 − price/unit − signal·count) expands to the same four terms; coin/N^43 ≤ streak/(2N) is 4/N² ≤ (log 2)³ | holds | none |
| 4.21(b)–(d), headline | regular suite at ν(s) | ν(s) ≥ (3/5)s^(−500) ≥ s^(−450), fine; C_r ≤ R_r ≤ 2I_r/rows ≤ I_r; (1/2)·1·A^(−120) ≤ A^(−100); in (c) the main terms are scale·price(s)·(C/I)·retained·α on both sides after price(t) = price(s)·2α/(1 + t)^8 and the target size 2I; 2s^450 + s^500 + 2s^300 ≤ s^10; #Pass = bypass with bypass·I = lanes > 0 | holds | none |

**Duplication and ownership (step 4).** The pinned Tau Ceti has no stock, activation problem, signed cell table, angular measure or length category (a search by object found only unrelated uses of the words "stage" and "piece"), and Mathlib has none either. All 27 Mathlib names of the contracts elaborate at the pin, and the types of `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans`, `PEquiv.self_trans_symm` and `PEquiv.symm_trans_self` are the ones 4.17 reads them with. ObstructionToMixing, at its open head, says in its scope that it leaves "panel activation and stakes" to this roadmap, and its consumer line lists the sections this package cites. No open pull request changes this roadmap or drops an id it cites. Every roadmap the README names exists on main, as an open pull request, as a board design or as a filed target.

Overlap check: read ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII; nothing shared (the packs of ActivationOfProjectedProductsPartV §3.13 and the stocks of PressureLawsAndTaggedPacketsPartIV §2.2 are other objects, as the Conventions say; activation problems, certificates and knots are ActivationOfProjectedProductsPartII §4.14's and are cited).

**Supplier order (step 5).** The dependency check:

```text
depcheck: 155 roadmaps, 806 edges, 0 problem(s)
```

With ObstructionToMixing moved to the end of a test copy of the merge order, the same check prints "moved: ObstructionToMixingPartII moved in the merge order … right after its last supplier ObstructionToMixing", for the README as it stands and for the signed copy alike: the edge between the two roadmaps is read. The section check on the README as it stands:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 9924448); ActivationOfProjectedProductsPartII (pull request 8982 at 63c359e)
sections: 0 finding(s) against 1137a882c13a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It is clean, and R01 is what it does not show. The citations of the needs lines, each resolved now ("board design" is `packages/<Name>/design/README.md`; for SimultaneousArithmeticRealization, the three open design submissions):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.4, 1.5, 1.6, 2.9, 2.10, 3.11, 4.17 | SimultaneousArithmeticRealization 1.1 | board design submission (three open, same Layer 1) | yes | environments, Valid, rectangles, cells, bricks, stocks, Fits |
| 1.1, 1.2, 1.3, 1.5, 1.7, 4.17 | SimultaneousArithmeticRealization 1.2 | board design submission (three open, same Layer 1) | yes | tables, scalars, mul/post/pre, Missing, Square, sectors, activation, Ready with its closure API |
| 1.1 | HyperfiniteLengthCategories 2.4 | board design | heading only | internal types (heading and opening read) |
| 1.1 | HyperfiniteLengthCategories 2.5 | board design | heading only | transfer and the quotation (heading and opening read) |
| 1.1 | HyperfiniteLengthCategories 4.9 | board design | heading only | legal elements (heading and opening read) |
| 1.1 | HyperfiniteLengthCategories 4.10 | board design | heading only | legality on internal types (heading and opening read) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | heading only | scales (heading read) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | heading only | signatures (heading and opening read) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | heading only | length categories at a scale (definition opening read) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = 0 iff U = ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps as an abelian group, (b) ker f = f⁻¹(⊥) |
| 1.3, 1.4, 1.5, 1.7, 2.8, 3.11, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | SimultaneousArithmeticRealization 1.3 | board design submission (three open, same Layer 1) | yes | Up and Close, clauses (i)–(v), finite sums included |
| 1.4, 1.5, 1.6, 1.7 | SimultaneousArithmeticRealization 1.4 | board design submission (three open, same Layer 1) | yes | (a), (b), (d): cones of sectors, positive payload, x^h good |
| 1.5, 1.7 | SimultaneousArithmeticRealization 1.5 | board design submission (three open, same Layer 1) | yes | (a)–(c): norm bound, factor identity, mass against payload |
| 1.5, 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open pull request 8422 | yes | sectors, cones, density c/‖dir x‖^(#ι+2), (b) 0 < mass |
| 1.7 | SimultaneousArithmeticRealization 1.6 | board design submission (three open, same Layer 1) | yes | (g): the window for q_∗ at a nonzero entry |
| 1.7, 2.9, 2.10, 4.20 | ActivationOfProjectedProductsPartII §4.14 | open pull request 8982 | yes | (a), (c), (e): problems, certificates, knots |
| 2.8, 2.9, 2.10, 3.12, 4.16 | ObstructionToMixing 1.1 | open pull request 9253 | yes | stages, L ≤ e^n, envelope, bounds (a)–(c) |
| 2.8, 2.9 | ObstructionToMixing 1.2 | open pull request 9253 | yes | shapes, counts ≤ full, moves |
| 2.8, 2.9, 3.13, 4.21 | ObstructionToMixing 1.3 | open pull request 9253 | yes | dials, (c) P, B ∈ [3/2, 5/2] |
| 2.8, 4.16, 4.20 | ObstructionToMixing 1.7 | open pull request 9253 | yes | (a) product formula, (b) floors, ceilings, factor 2 |
| 2.8, 2.9 | ObstructionToMixing 2.8 | open pull request 9253 | yes | boards, pending hues, push |
| 2.8, 2.10, 4.20, 4.21 | ObstructionToMixing 3.13 | open pull request 9253 | yes | rises; (a) ratios, (c) I ≤ zmin, lanes ≤ zmin |
| 2.8, 2.9, 2.10, 4.16, 4.20 | ObstructionToMixing 5.24 | open pull request 9253 | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 2.8, 2.10, 4.16, 4.20, 4.21 | ObstructionToMixing 5.26 | open pull request 9253 | yes | media, cylinders; (c)–(e) |
| 2.10 | ObstructionToMixing 3.14 | open pull request 9253 | yes | cut, span, side, target, T with (b) |
| 2.10, 4.20, 4.21 | ObstructionToMixing 3.15 | open pull request 9253 | yes | rows, R, C, good and their comparisons |
| 2.10 | ObstructionToMixing 3.17 | open pull request 9253 | yes | Pass, RID, YID |
| 2.10, 4.20 | ObstructionToMixing 3.18 | open pull request 9253 | yes | cy, keepX, keepZ; (a) |
| 4.16 | ObstructionToMixing 1.5 | open pull request 9253 | yes | lanes and price = lanes·B^d/P^(d+8) |
| 4.16, 4.19 | ObstructionToMixing 1.6 | open pull request 9253 | yes | unit, signal, count; (a), (c) |
| 4.20, 4.21 | ObstructionToMixing 4.19 | open pull request 9253 | yes | (a) retention at fine grids |
| 4.20, 4.21 | ObstructionToMixing 4.20 | open pull request 9253 | yes | suites, Regular; (a) existence |
| 4.20, 4.21 | ObstructionToMixing 4.21 | open pull request 9253 | yes | Good; (a) frequency ≤ A^(−120) |
| 4.20 | ObstructionToMixing 5.27 | open pull request 9253 | yes | (c) passes and charts, (d) every medium |

In the changed passage, the Check of 1.1 also cites HyperfiniteLengthCategoriesPartIII §3.9(c) and §3.12(b) and HyperfiniteLengthCategories §2.5; the first two are quoted above, and all three are on the needs line of 1.1. The rows marked "heading only" are sections whose heading and opening I read and whose full statement I did not compare; 1.1 uses them only to name the types in which an action lives. There is no supplier addition, no `gap:` token and no "must provide" line. Every numbered section has a needs line; the needs of the sections have no cycle.

**Completeness and the Lean file (steps 6 and 7).** `lake env lean` on `packages/ObstructionToMixingPartII/Suggested.lean`, run from the content checkout at the pins, exits 0 with no output at all. The file has one import (`Mathlib.Data.Matrix.PEquiv`), a module docstring, an empty namespace, no declaration, no `sorry`, no `set_option`. The one-tactic probe and the comparison of elaborated types therefore have nothing to run on, and nothing is padding.

The headline theorems of the Summary are panel activation (1.7(c)), the fit (2.10(c)), the ready gates (3.12, 3.14, 3.15) and the stakes (4.16(c), 4.21(b), (d)). The docstring names each as not statable and gives the missing carriers; I checked the reasons against the suppliers as they are now. Ready, Fits, stocks and signed cell tables exist only in the design submissions of SimultaneousArithmeticRealization; activation certificates and the angular measure in open pull requests; length categories in board designs. The open ObstructionToMixing pull request now declares its stages and shapes in its own Lean file (`MixingStage`, `CountShape` and others), but a roadmap's module cannot be imported, as the docstring says, and the stake headlines also need boards, media, rises and regular suites. No headline is statable at the pins, and none is forced through a stand-in. The README attributes no backticked name to this roadmap; the names on the Locators lines are the library's, in plain type.

Downstream use: panel activation (1.7(c)), 6 clauses: valid environment and stock with Fits → SimultaneousArithmeticRealization §1.1(a), (e) (design submissions); packed piece → 1.3(c); `Up(tol/2, weight(all slots), weight(P_x))` → 1.4 with SimultaneousArithmeticRealization §1.3; `s ≤ tol` → the environment's s; Ready with every admissible D, h, N → SimultaneousArithmeticRealization §1.2(e); the certificate valid at N with its claim → ActivationOfProjectedProductsPartII §4.14(c), built by 1.5–1.7(b).

Downstream use: the stock and the ready walk that ObstructionToMixingPartIII §4.11 takes for its consoles, 5 clauses: stage and medium → ObstructionToMixing §§1.1 and 5.26; stock(p) with Fits(e(p), stock(p)) → 2.8–2.10(c); an action of the internal stock on V → 1.1 with HyperfiniteLengthCategories §§2.4, 2.5 and HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.12; a table ready at 1/L → 3.15 (through 3.12 and 3.14); its entries joining a hub and a stage slot of one node → 3.15.

Downstream use: the lost stake of a regular suite (4.21(b), (d)), 5 clauses: stake as half the share fraction → 4.16 with 3.13 for share counts; a step with its rise and source cylinder of size I_r → ObstructionToMixing §§3.13, 5.24 and 5.26(c); flags and their stake formula → 4.20(a) with ObstructionToMixing §§1.7(a) and 5.27(c); ν(s) fine and at most `s^(−10000)` → 4.21(a) from 2.8; regular suites and the frequency `A^(−120)` of points that are not good → ObstructionToMixing §§4.20(a) and 4.21(a).

**House style.** No LaTeX delimiters, no pull-request numbers, dates, hand-off words or machine paths in `README.md`, `Suggested.lean` or `sources.toml` (searched). `metadata.toml` has `topic = "math.CO"` and `core = true`, which fits finite combinatorial constructions with real inequalities. The Summary opens with the end goal and the chain to it, as the filed "Why it matters" gives them.

**Fidelity to the filed text (step 9).** I compared the 22 sections of the filed text of board issue 41707 with 1.1–4.22, statement by statement. Every definition, constant, quantifier and status is carried (T1, T2, "T1 given"). Filed §17 is 4.17(b), beside the added general clause (a), with its matrix identities carried as citations of Mathlib's `PEquiv.toMatrix` laws, which state them. The citations of SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartIV, the HyperfiniteLengthCategories family and ObstructionToMixing follow the filed ones to the ids those texts have now (filed "SAR §2(e)" is §1.2(e), filed "Part I §26" is §5.26, and so on, by the table of the Conventions). The repair touched no filed statement.

Filed text: 22 sections compared; departures: none.

## Not verifiable

- The full statements of HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10, HyperfiniteLengthCategoriesPartII §1.2 and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4 were read at their headings and openings only; 1.1 uses them to name its carriers and no estimate rests on them.
- The formal library was read as text, not built. Geo/Relative.lean and Production.lean, cited for the headline of ObstructionToMixingPartIII, were not opened: no statement of this roadmap rests on them.
- The pull request's author was not named to me, so the comparison of the author with the sources' authors was not made; both sources name OpenAI as author.

Automatic checks set aside as false positives: the citation search lists four citations as found nowhere (SimultaneousArithmeticRealization §1.1, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §2.4). Each resolves in a board design or design submission, as the table above records.

Source independence: 21 passages compared with 2 sources (the 15 sampled sections with their library files, four items of 4.22 with the manuscript, the Summary and the module docstring), and a scan for shared six-word runs over the 34 library files and the manuscript; none shared beyond formulas, declaration names and the manuscript's title, the longest run of prose being six words (OAI26TSF line 8356, in item 1 of 4.22). Largest share OAI26lib, 33 of 40 locators. Contents compared with OAI26lib: it has folders and an import order, no table of contents; Layer 1 draws on its Housing files and Layers 2–4 on its Geo files, in the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8 and 2.9; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 3.15 needs 3.14; 4.19–4.21 need 4.16), and the four layers are those of the filed text: independent.

Research link: the stock, the ready gates and the stakes are the inputs of the veto of ObstructionToMixingPartIII, the collection's form of Theorem 12.9 of OpenAI's 2026 preprint on Tate–Shafarevich groups, which its assemblies use for the zeros of elliptic L-functions and for rank against order of vanishing; this rests on the README's Summary and on OAI26TSF pp. 338–345, which I read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline is carried by the OpenAI collection's Lean files (openai/math at commit 25d68c0, read) and its 2026 preprint, neither refereed. The field is mathematics: finite combinatorial constructions and real inequalities. The lowest rung uses Mathlib's finite sums and partial equivalences.

## Source issues

- none

## For the human reviewers

- SimultaneousArithmeticRealization, cited at 34 places on the needs lines, exists as three competing open design submissions on the board and is not in the merge order; nothing places this package after it until one is accepted.
- Environments, Up and Close are stated both by ObstructionToMixing §0.28 (open pull request) and by SimultaneousArithmeticRealization §§1.1(a) and 1.3 (design submissions), in the same words; this package cites both (Conventions, "Logarithmic comparison").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9c4a3a76e45e413a8fa5901b3389e62bfda5b9da", "job": "REV-PKG-ObstructionToMixingPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
