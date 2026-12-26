<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8096551425 -->
Review (claude) of 2be6069

Verdict: accepted

**Source independence:** 22 passages compared with 2 sources (the 15 sampled sections with their library files, five items of 4.22 with the manuscript, the Summary and the module docstring), and a scan of the README and the Lean file for runs of six to eight words shared with the manuscript: none shared beyond the manuscript's title, two of its headings quoted as names and the formula of Definition 8.8 (OAI26TSF line 8407). Largest share OAI26lib, 33 of the 40 locators (files against manuscript items). Contents compared with OAI26lib: it has folders and an import order, no table of contents; the four layers are those of the filed text, and their order is forced by the needs lines (1.7 needs 1.3–1.6; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 4.19–4.21 need 4.16): independent.

**Research link:** the stock, the ready gates and the stakes are the inputs of the veto of ObstructionToMixingPartIII, the collection's form of Theorem 12.9 of OpenAI's 2026 preprint on Tate–Shafarevich groups, which its assemblies use for the zeros of elliptic L-functions and for rank against order of vanishing; this rests on the README's Summary and on OAI26TSF pp. 338–345, which I read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline is carried by the OpenAI collection's Lean files (openai/math at commit 25d68c0, read) and its 2026 preprint, neither refereed. The field is mathematics: finite combinatorial constructions and real inequalities. The lowest rung uses Mathlib's finite sums and partial equivalences.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of round 2 (the unsigned citations of ObstructionToMixing) is repaired, as are its two small corrections and two format notes, and I found no new finding in the repaired passages, in the fifteen sampled sections or in the comparison with the filed text. The Lean file elaborates with no output, and it states no theorem because no headline is statable at the pins. There is one small correction (a sentence of 1.1 describes the veto of ObstructionToMixingPartIII more narrowly than that roadmap defines it) and one format note, neither blocking.

## Findings of round 2

- **F01 (P2), the citations of ObstructionToMixing without a section sign: repaired.** Every needs line and every Dependencies paragraph of Layers 2–4 now reads, for instance, "*Needs:* 2.8; 3.13; ObstructionToMixing §1.1; ObstructionToMixing §1.5; ObstructionToMixing §1.6; …" (4.16). No `ObstructionToMixing <id>` without a sign remains anywhere in the README (searched). The Conventions item now reads "The sections of every other roadmap, ObstructionToMixing among them, carry the section sign on those lines too (`ObstructionToMixing §5.26`)", which is true of every needs line. The section check now reads ObstructionToMixing at its open head, with 0 findings (output below). The pattern in the rest of the package: the citations of SimultaneousArithmeticRealization and of the HyperfiniteLengthCategories family keep the name and a bare id, one per item. I tested a copy with those signed: the section check then reports 43 unresolved citations ("no roadmap has that name"), because none of the four is on main or in an open roadmap pull request. So the form the README has is the only one that passes today, as round 2 said.
- **C01, the tolerance 1/L in 1.1: applied, and it leaves the small correction C01 below.** The sentence after the needs line now reads "quantifies over actions of the internal stock of an internal stage p, with L the real of p", and the Check "Gates may vanish" reads "assumes of the internal stock of an internal stage p (L the real of p, as above)".
- **C02, rows in the Check of 1.7: repaired.** The Check now reads "A valid block with nonempty columns and lanes also has rows, by the row clause of ActivationOfProjectedProductsPartII §4.14(c), whose left side (1 − q)·#I·(1 + t)^(#axes)·(…) is then positive (0 < q < 1 and 0 < t)". I read §4.14(c) at its open head: the clause is "if J is nonempty, (1 − q)·#I·(1 + t)^(#axes)·(1 + (R_y/R_x)^(d+2)/t^(d+1)) ≤ #R", with R_x, R_y > 0 and 0 < t ≤ P in the same list, so the left side is positive and #R ≥ 1.
- **N01, the forward use of 3.15: repaired.** The Check ends "3.15, a later section, is used by this Check only, and 1.1 does not need it."
- **N02, the manifest: repaired.** The locator of OAI26lib ends "and Geo/Relative (relative) with Production (production), for the headline of ObstructionToMixingPartIII named under Downstream consumers", and `cited_for` has "Downstream consumers".
- **F01 of round 1 (P1), the sections of SimultaneousArithmeticRealization: settled, not raised again.** The repair of round 1 answered "not actionable in this package" because the supplier states every cited section in its design submissions. The reason still holds: I read Layer 1 of that design at two of its submitted heads (they differ in the sign of one citation), and the table below records what each cited section states.

## C01 — The sentence of 1.1 on the veto says that it quantifies over actions of the internal stock of an internal stage, but ObstructionToMixingPartIII defines activity and the veto for every internal stock and a hyperreal L

A reader who goes from 1.1 to the veto finds another quantification than the one announced. In 1.1, after the needs line (line 84), the README says "The veto of ObstructionToMixingPartIII quantifies over actions of the internal stock of an internal stage p, with L the real of p". The accepted design of ObstructionToMixingPartIII, §6.21(a)–(b), defines Active(L, ρ) and Veto(L, e, S) for L a hyperreal, e an internal environment and S any internal stock with e's number d, and its Conventions say that this L "is never a stage's L, which is written L_p". The stage enters in two other places: a console (§4.11 there) is an action of the internal stock of an internal stage p with injectivity at the tables ready at 1/L_p, and the route of §6.21 takes S to be that stock with ★L_p = L. The filed sentence (board issue 41707, §1) was the general one, "quantify over actions".

The smallest change: "The veto of ObstructionToMixingPartIII quantifies over actions of an internal stock S and, for a hyperreal L, asks of them that the gate of every internal table g with ★Ready(1/L, g) have kernel ⊥; in its route S is the internal stock of an internal stage p and L its real." The Check "Gates may vanish" speaks of the stock of a stage and of the walk, which is right for consoles, and needs no change beyond "as above" following the new sentence. No statement of this roadmap changes.

## N01 — Two words defined here are also defined, for other objects, in open roadmaps, and the list "Words with other meanings" does not name them

A *switch* is a two-element subset in ControlledPermutationNetworks, and *baskets* are sets of trades in SimultaneousFeasibilityOfPrices and its Part II. One clause each in the Conventions list would complete it.

## Verified sound

**What was read.** All of `packages/ObstructionToMixingPartII/README.md` (22 sections, every Check, the Conventions, Scope and ownership, the contracts), `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` (no addition), the filed text of board issue 41707 whole, the review of round 2 and its repair report, and the difference between the two heads (the README's needs lines and Dependencies paragraphs, three passages of 1.1 and 1.7, one Conventions item, and two fields of the manifest).

**Sources (step 2).** The manifest flags no locator as unverified. For the fifteen sampled sections I opened the library files at commit 25d68c0 in the sources cache. Four of them were not in the sample of round 2 and were read whole; for the others I reopened the declarations that carry the statement.

| section | file and declarations opened | result |
| --- | --- | --- |
| 1.1 | Housing/Action.lean, `Action` | twelve fields; `mul`, `post`, `pre` ask ★Scalar and ★Gate of their arguments; `add_scalar` and `add_gate` ask the sum to be a scalar or a signed cell table; `missing` and `square` as stated |
| 1.2 | Housing/Closure.lean, whole (`edge_mul`, `edge_post`, `edge_pre`, `place`, `row_zero`, `col_zero`, `mul_left`, `mul_right`, `post_apply`, `pre_apply`, `Scalar.mul`, `neg`, `zero`, `identity`, `Gate.zero`, `neg`, `post`, `pre`) | (a)–(d) as stated; `post` uses place(z) = place(i), `pre` place(i) = place(x), as the route says |
| 1.3 | Housing/Panel.lean, `Valid` | all clauses: `t_lo` s ≤ t, `t_hi` t ≤ 10, `cols` with `s^21000`, `rows` with `(1 − s²)` and the eighth power, `room` at the margin, the three covers, `score_eq`, `select` |
| 1.4 | Housing/Weight.lean, whole | `weight_const` is `Nat.card X * c`; positivity and monotonicity are under Fits and Valid; `weight_cover` asks a finite index type |
| 1.7 | Housing/Activate.lean, Housing/Cert.lean (as in round 2) | hypotheses `s ≤ tol`, the Up on the weights, `1 ≤ N` and the cap on `#D·N` |
| 2.8 | Geo/Tower.lean and Geo/Population.lean, whole | `height = ⌈16·L⌉₊`, `copies = ⌈zmin⌉₊`, `echo = (4^8)^j`, `gridN`, `shares`, the Close at `s^480`; the six counts `zmin`, `zmin^10`, `zmin^20`, `zmin^400`, `zmin^450`, `zmin^500`; `Slot` is the sum of fork × share and batch × node |
| 2.10, 3.11–3.14 | Geo/Inventory, Bobbin, Drum, Limits, Yards, Routes, Pad (names found in each file) | as recorded in round 2; statements recomputed below |
| 4.17 | Geo/Switch.lean, whole | `Switch` extends `PartialEquiv` and keeps the cell; `op`, `rev`, `mask`, `pre`, `post`, `mul_left`, `mul_right`, `undo`, `redo`, the laws of `diag`, `onGate_eval`, `gate_fix`: the filed statement, on stock(p) |
| 4.18, 4.19, 4.21 | Geo/Basket.lean, Faces.lean, Balance.lean (names found) | as recorded in round 2; statements recomputed below |

For 4.22 I read OAI26TSF at its locators: Definitions 8.5 and 8.6 on the page whose running head is 169, Definitions 8.7–8.9 on 170 (`m/l = (1 + t)^(g+2)` up to fine error is in 8.8), Theorem 12.9 on 338, §12.4.2 on 341 (⌈e_8⌉ layers, Q doubling) and "Lengths of repeated copies" on 345 (the discrepancy doubles modulo the total count).

**Adversarial pass (step 3).** Values computed in this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | slots 0, 1; a = E₁₀, b = diag({0}) | mul(a, b)(z, x) = a(z, 0)·b(0, x) = a; mul(b, a)(z, x) = b(z, 1)·a(1, x) = 0; transposed model: E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0 | the witness separates the two laws | none |
| 1.1, API and Checks | a = b = 0; V = 0; dim V = 1 | scalar(0) = 2·scalar(0) gives 0; on V = 0, ker 0 = ⊤ = ⊥; on dim 1, ker 0 = 0⁻¹(⊥) = ⊤ ≠ ⊥ | true | C01 (the sentence beside it) |
| 1.2(a)–(d) | identity + identity; u = identity, v between two colours | entry 2 > 1, not a scalar; on no slot the sum is 0; mul(identity, v) = v joins two colours | closure holds, sums and the colour clause are needed | none |
| 1.3(d) | empty family; I = ∅ | union empty, table 0; (cols) gives #{j} ≤ 0, so J = ∅ and P_x = ∅ | holds | none |
| 1.4 | X = Y₁ = Y₂ = {x}; no slot | c < 2c; weight(all) = 0 without Fits | cover bound is an inequality; Fits is needed | none |
| 1.7(b)–(c), headline | s = 10^(−6); tol large; the zero table | δ = ε·s^20 ≤ s²·ε·s^10; s^498 + s² ≤ s/4; 10^4·s² ≤ s/100; (1 − 10^4s²)(1 − 3tol/4) ≥ 1 − tol for every tol ≥ 0 since the cross term is ≥ 0; θ^200·#lanes·N ≤ s^990·#I; for the table 0 every valid certificate claims 0 < (1 − tol)·log 2·mass(h) | holds; the weight hypothesis is needed | none |
| 2.8 | L = 1/32; j < 17L; counts | ⌈1/2⌉ = 1 > 17/32; 4^(17L) ≤ e^(34L) ≤ e^(40L); (s^480/2)·(3/5)·s^(−500) = 0.3·s^(−20) ≥ 1; (s^480/2)·zmin/1526 ≥ 1; forks ≤ zmin·zmin^320; slots ≤ zmin^420 + zmin^460 | holds; L ≥ 1 is needed and a stage has it | none |
| 2.10(a)–(c), headline | bounds | side·K = band·h/(1 + t) ≥ (1/4)/1.01, so span ≥ 1/(404·d·K) and target ≤ 40400·K; aim = o − knot_grits(spark, ϑ); pitches ≤ 2zmin·2zmin·zmin·zmin; plug(x, x, a) has σ_a = 0 and width 0 | Fits holds; the dummy is needed | none |
| 3.11(a)–(c) | jump ∈ [1/4, 10]; sl(X) = ∅ | widths in [κz/8, 20κz], 20·κ·zmin^50 = 20·s^500·zmin^(−51); (1 − s²) ≤ (1 − s^10) ≤ e^(−s^10); rz = (c(Z), (1 + jump)·w(X)) and e^(2s^480)·(1 − s^100) ≤ 1; Close(a, 0, y) forces y = 0 | holds | none |
| 3.12, headline | H ≥ 16L | echo_j·4^(jd)·4^(−j(d+8)) = 1; H ≤ (1 + 1/(2L))(H − 1) iff H − 1 ≥ 2L; s = exp(−n^40) ≤ e^(−n) ≤ 1/L | holds | none |
| 3.13(b)–(d) | P ∈ [3/2, 5/2] | jumps P − 1 ∈ [1/2, 3/2], 4/P − 1 ∈ [3/5, 5/3], 3; κ·Q_j = W_j·mesh; zmin/(2·(5/2)^8) = zmin/3052 ≥ s^(−21000) | the three Sends hold | none |
| 3.14, 3.15, headline | each kind of slot at an open layer; X = Z = ∅ | hub with u ∈ Z in over(j), else down(j, u); stage with u ∈ X in star, else up(j, u); cables decoded by their input slot; with empty masks only down and up have edges | split, packed, ready; the walk joins a hub and a stage slot of one node | none |
| 4.16(c), headline | constants | scale·price = lanes·half·(B/(mesh·P))^d·(copies/P^8)/(2·#shares); (d + 1)·s^480 ≤ s^450; coin ≥ 1/(4A²) | holds | none |
| 4.17 | f_π and its inverse at the pin | `toMatrix f i j = if j ∈ f i then 1 else 0`, so op(π)(z, x) = toMatrix(f_π)(x, z), the matrix of the inverse; `toMatrix_mul_apply` at the inverse gives u(π⁻¹(z), x); `self_trans_symm` gives `ofSet` of the domain, so mul(op rev π, op π) = diag(src); swap of two slots squares to the identity on them | the identities are Mathlib's | none |
| 4.18 | four shares | b = {1, 2, 3}, c = {2, 3}: #cᶜ = 2 < 3, v = {1, 2}, a = {3}, #a = 3 + 2 − 4 | holds | none |
| 4.19 | N = 2^40 | 2·10^7 ≤ N; 2/N ≤ (log 2)³ ≈ 0.333; coin/N^56 ≤ coin·(log 2)³/(2N^41); the full-fog identity expands to the same four terms; 4/N² ≤ (log 2)³ | holds | none |
| 4.20(a)–(c) | k = n, k = 0 | full clip gives factor 1, empty clip 0; stake(input) ≤ (1/2)(2/rows); 2s^450 + A^(−38) ≤ A^(−35) | holds | none |
| 4.21(a)–(d), headline | regular suite at ν(s) | (3/5)s^(−500) ≥ s^(−450); (1/2)·1·A^(−120) ≤ A^(−100); main terms scale·price(s)·(C/I)·retained·α on both sides after price(t) = price(s)·2α/(1 + t)^8 and the target size 2I; 2s^450 + s^500 + 2s^300 ≤ s^10; passes number bypass ≥ 1 | holds | none |

**Duplication and ownership (step 4).** A search of the pinned Tau Ceti and Mathlib by object (stocks, panels, bobbins, readiness, activation problems, length categories, environments) found nothing of this roadmap's. The 27 Mathlib names of the contracts all elaborate at the pin (a file of `#check @name` lines), with the types 4.17 reads them with; `PEquiv.toMatrix_mul_apply` is in `Mathlib/Data/Matrix/PEquiv.lean`. A search of the open roadmaps and of main for the defining phrases of actions, packs, packed pieces, bobbins, baskets, switches, stakes, drum panels and padded pieces found only other objects under the same words (N01, and the packs the Conventions already name). No open pull request changes this roadmap or drops an id it cites. ObstructionToMixing, at its open head, leaves "panel activation and stakes" to this roadmap and lists among its consumers the sections cited here; the design of ObstructionToMixingPartIII cites this roadmap's sections by the ids they have (for instance §§2.8, 2.10, 3.13 and 4.17).

Overlap check: read ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII; nothing shared.

**Supplier order (step 5).** The dependency check:

```text
depcheck: 150 roadmaps, 774 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 9924448); ActivationOfProjectedProductsPartII (pull request 8982 at 63c359e); ObstructionToMixing (pull request 9253 at f5caab5)
sections: 0 finding(s) against f01c10d0dbb2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The citations of the needs lines, each resolved in this round. "Open head" is the head of the open roadmap pull request that adds the roadmap; "board design" is the accepted design `packages/<Name>/design/README.md`; SimultaneousArithmeticRealization was read at two of its submitted design heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8, 2.9, 2.10, 3.12, 4.16 | ObstructionToMixing §1.1 | open head | yes | 2^40 ≤ n, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; envelope; (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) valid; (c) (s^(−10000))^d ≤ zmin |
| 2.8, 2.9 | ObstructionToMixing §1.2 | open head | yes | shapes, n_i ≤ full_i ≤ spec |
| 2.8, 2.9, 3.13, 4.21 | ObstructionToMixing §1.3 | open head | yes | dials; (c) P, B ∈ [3/2, 5/2] |
| 4.16 | ObstructionToMixing §1.5 | open head | yes | lanes = 2^(bits + 4cat), price = lanes·B^d/P^(d+8) |
| 4.16, 4.19 | ObstructionToMixing §1.6 | open head | yes | signal = (log 2)³/(2·N^40); (a) Close(N^(−58)) fog-free and Close(10^6·N^(−40)) for all; (c) the bound N^(−43) at full fog |
| 2.8, 4.16, 4.20 | ObstructionToMixing §1.7 | open head | yes | (a) the product formula; (b) the factor 2 for a ≤ 1/2, floors and ceilings when 1 ≤ (a/2)·x |
| 2.8, 2.9 | ObstructionToMixing §2.8 | open head | yes | boards, pending hues, push; (a) a push within capacity is a move |
| 2.8, 2.10, 4.20, 4.21 | ObstructionToMixing §3.13 | open head | yes | (a) 1/(100d) ≤ t, u ≤ 100/d, (1 + t)·P(src) = P(dst), h·B(src) = B(dst), ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.10 | ObstructionToMixing §3.14 | open head | yes | (b) side·K = band·h/(1 + t), target/2 ≤ T ≤ target |
| 2.10, 4.20, 4.21 | ObstructionToMixing §3.15 | open head | yes | Close(s^500, C, R/(1 + t)^8), rows·R ≤ 2I, good ≤ I, Close(A^(−38), (good/I)·price(src), price(dst)) |
| 2.10 | ObstructionToMixing §3.17 | open head | yes | Pass = [0, bypass), YID = [0, T)^d |
| 2.10, 4.20 | ObstructionToMixing §3.18 | open head | yes | cy, keepX, keepZ; (a) the bound (1 − cut)·u/2 |
| 4.20, 4.21 | ObstructionToMixing §4.19 | open head | yes | knots(w, g), fine n ≥ s^(−450); (a) Close(s^300) for both retentions |
| 4.20, 4.21 | ObstructionToMixing §4.20 | open head | yes | suites, Regular; (a) existence for fine n ≤ s^(−10000) |
| 4.20, 4.21 | ObstructionToMixing §4.21 | open head | yes | Good; (a) frequency of points not good ≤ A^(−120) for a regular suite |
| 2.8, 2.9, 2.10, 4.16, 4.20 | ObstructionToMixing §5.24 | open head | yes | blocks, steps with target push(s, i, 1); #boards ≤ A², #steps ≤ A³ |
| 2.8, 2.10, 4.16, 4.20, 4.21 | ObstructionToMixing §5.26 | open head | yes | media, cylinders; (c) source (s, I) and target (t, 2I) with one pool; (d) #Lanes(s) = lanes(s) |
| 4.20 | ObstructionToMixing §5.27 | open head | yes | (c) bypass·I = lanes(s), the chart by pass and digit; (d) every medium |
| 1.7, 2.9, 2.10, 4.20 | ActivationOfProjectedProductsPartII §4.14 | open head | yes | (a) problems and range; (c) blocks valid at M with the row clause, claims; (e) knots with bound, cover and spacing |
| 1.5, 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | density c·‖dir x‖^(−(d+2)); (b) 0 < mass(K) ≤ 1 |
| 1.1, 1.3, 1.4, 1.5, 1.6, 2.9, 2.10, 3.11, 4.17 | SimultaneousArithmeticRealization 1.1 | design submissions | yes | (a) Valid: 1000 ≤ d, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1; (c), (d) Good for cells and bricks with the widths in [1/M, s^1000]; (e) stocks on finite types, Fits |
| 1.1, 1.2, 1.3, 1.5, 1.7, 4.17 | SimultaneousArithmeticRealization 1.2 | design submissions | yes | (a) tables read (z, x, y), scalars, mul, post, pre; (b) Missing; (c) Square; (e) activation, mass, Ready with D, h, N; the closure API |
| 1.3, 1.4, 1.5, 1.7, 2.8, 3.11, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | SimultaneousArithmeticRealization 1.3 | design submissions | yes | Up, Close, clauses (i)–(v), finite sums and the passage to absolute bounds |
| 1.4, 1.5, 1.6, 1.7 | SimultaneousArithmeticRealization 1.4 | design submissions | yes | (a), (d) cones of the sectors; (b) positive payload, x^h good for \|h\| ≤ 1 |
| 1.5, 1.7 | SimultaneousArithmeticRealization 1.5 | design submissions | yes | (a) at z ≥ s^50·zmin; (b) the factor identity; (c) Close(s^498, mass, factor·payload) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | design submissions | yes | (g) q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ] at a nonzero entry, under Fits |
| 1.1 | HyperfiniteLengthCategories 2.4, 2.5, 4.9, 4.10 | board design | yes | internal types; transfer and the quotation; legal elements; legality on internal types (headings and openings read) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | "The horizon and the scales" (heading read) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2, 2.4 | board design | yes | signatures; length categories at a scale (definition opening read) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (c) dim U = 0 iff U = ⊥, dim X = dim ⊤ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group; (b) ker f = f⁻¹(⊥) |

There is no supplier addition, no gap and no "must provide" line. Every numbered section has a needs line, and the needs have no cycle.

**Completeness and the Lean file (steps 6 and 7).** `lake env lean` on `packages/ObstructionToMixingPartII/Suggested.lean`, run from the content checkout at the pins, exits 0 with no output. The file has one import (`Mathlib.Data.Matrix.PEquiv`, which exists at the pin), a module docstring, an empty namespace, no declaration, no `sorry` and no `set_option`; the one-tactic probe and the comparison of elaborated types have nothing to run on, and nothing is padding. The headline theorems of the Summary are panel activation (1.7(c)), the fit (2.10(c)), the ready gates (3.12, 3.14, 3.15) and the stakes (4.16(c), 4.21(b), (d)). The docstring names each as not statable with the carriers it lacks, and the reasons hold today: none of SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartIV, ObstructionToMixing or the HyperfiniteLengthCategories family is on main, and the pinned libraries have none of their carriers. The README attributes no backticked name to this roadmap. The README, the Lean file and the manifest hold no pull-request number, date, hand-off word, LaTeX delimiter or machine path (searched). `metadata.toml` has `topic = "math.CO"` and `core = true`.

Downstream use: panel activation (1.7(c)), 6 clauses: valid environment and stock with Fits → SimultaneousArithmeticRealization §1.1(a), (e); packed piece → 1.3(c); Up(tol/2, weight(all slots), weight(P_x)) → 1.4 with SimultaneousArithmeticRealization §1.3; s ≤ tol → the environment's s; Ready over every admissible D, h, N → SimultaneousArithmeticRealization §1.2(e); a certificate valid at N with its claim → ActivationOfProjectedProductsPartII §4.14(c), built in 1.5–1.7(b).

Downstream use: the stock and the ready walk that the consoles of ObstructionToMixingPartIII §4.11 take, 5 clauses: stage and medium → ObstructionToMixing §§1.1 and 5.26; stock(p) with Fits(e(p), stock(p)) → 2.8–2.10(c); an action of the internal stock on V → 1.1 with HyperfiniteLengthCategories §§2.4, 2.5 and HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.12; a table ready at 1/L → 3.15 through 3.12 and 3.14; its entries joining a hub and a stage slot of one node → 3.15.

Downstream use: the lost stake of a regular suite (4.21(b), (d)), 5 clauses: stake as half the share fraction → 4.16 with 3.13; a step with its rise and source cylinder of size I_r → ObstructionToMixing §§3.13, 5.24 and 5.26(c); flags and their stake → 4.20(a) with ObstructionToMixing §§1.7(a) and 5.27(c); ν(s) fine and at most s^(−10000) → 4.21(a) from 2.8; regular suites and the frequency A^(−120) → ObstructionToMixing §§4.20(a) and 4.21(a).

**Fidelity to the filed text (step 9).** I compared the 22 sections of the filed text of board issue 41707 with 1.1–4.22, statement by statement, with their statuses (definition, T1, T2, "T1 given") and their citations. Every statement is carried. Filed §17 is 4.17(b), beside the added general clause (a), its matrix identities being carried as citations of Mathlib's laws of `PEquiv.toMatrix`, which state them; the closure laws of filed §2(c)–(d) that SimultaneousArithmeticRealization §1.2 states are cited there. The filed citations follow the cited texts to the ids they have now (filed "SAR §2(e)" is §1.2(e), filed "Part I §26" is §5.26). The repair of round 3 touched no filed statement; the sentence of C01 is commentary beside the definition of filed §1, whose own last sentence is the general one.

Filed text: 22 sections compared; departures: none.

## Not verifiable

- The full statements of HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10, HyperfiniteLengthCategoriesPartII §1.2 and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4 were read at their headings and openings; 1.1 uses them to name its carriers and no estimate rests on them.
- The formal library was read as text, not built.
- Of the design submissions of SimultaneousArithmeticRealization, I read two; the repair report names four.

Automatic checks set aside as false positives: the citation search lists four citations as found nowhere (SimultaneousArithmeticRealization §1.1, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §2.4). Each resolves in a board design or a design submission, as the table records.

Source independence: 22 passages compared with 2 sources (the 15 sampled sections with their library files, five items of 4.22 with the manuscript, the Summary and the module docstring), and a scan of the README and the Lean file for runs of six to eight words shared with the manuscript: none shared beyond the manuscript's title, two of its headings quoted as names and the formula of Definition 8.8 (OAI26TSF line 8407). Largest share OAI26lib, 33 of the 40 locators (files against manuscript items). Contents compared with OAI26lib: it has folders and an import order, no table of contents; the four layers are those of the filed text, and their order is forced by the needs lines (1.7 needs 1.3–1.6; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 4.19–4.21 need 4.16): independent.

Research link: the stock, the ready gates and the stakes are the inputs of the veto of ObstructionToMixingPartIII, the collection's form of Theorem 12.9 of OpenAI's 2026 preprint on Tate–Shafarevich groups, which its assemblies use for the zeros of elliptic L-functions and for rank against order of vanishing; this rests on the README's Summary and on OAI26TSF pp. 338–345, which I read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline is carried by the OpenAI collection's Lean files (openai/math at commit 25d68c0, read) and its 2026 preprint, neither refereed. The field is mathematics: finite combinatorial constructions and real inequalities. The lowest rung uses Mathlib's finite sums and partial equivalences.

## Source issues

- none

## For the human reviewers

- SimultaneousArithmeticRealization, cited on the needs lines of 1.1–1.7 and of most later sections, exists only as competing design submissions on the board and is not in the merge order; nothing places this package after it until one is accepted.
- The citations of SimultaneousArithmeticRealization and of the HyperfiniteLengthCategories family carry no section sign (Conventions, line 40), because the section check rejects the signed form while those roadmaps are board designs; they need signing when those become roadmap pull requests.
- Environments, Up and Close are stated both by ObstructionToMixing §0.28 (open pull request) and by SimultaneousArithmeticRealization §§1.1(a) and 1.3 (design submissions); this package cites both (Conventions, "Logarithmic comparison").
- Both sources name OpenAI as author; that name does not match the account under which this board's work is filed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2be60691d67efb994374c8398f9d3c0f209bb36a", "job": "REV-PKG-ObstructionToMixingPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
