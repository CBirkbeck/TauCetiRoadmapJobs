<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8097236588 -->
Red team round 1 pass b (claude) of 2be6069

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (7 of OAI26TSF at the locators of 4.22, 7 docstrings of OAI26lib), none shared beyond three forced words ("half share fraction"); largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26TSF (its §8.1 and §12.4): independent; OAI26lib is a library with a file list and no table of contents, and the order of the sections that follows its files is the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8–2.9; 3.12 needs 1.7 and 2.8–2.10; 3.14 needs 3.11–3.13; 4.21 needs 4.16 and 4.20).

**Research link:** the headlines are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026) and restate, in that library's form, the activation tests and the layered box construction of Definitions 8.5–8.9, Theorem 12.9 and §12.4.2 of its Tate–Shafarevich manuscript (OpenAI, 2026); rests on README 4.22 and on both sources as I read them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all four headlines are declarations of openai/math (Housing/Activate, Geo/Inventory, Pad, Stake, Balance opened), unrefereed; no cited author matches the pull request's author. The field is mathematics: finite combinatorics and real inequalities.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. Every statement of 1.1–4.21 was recomputed from the cited supplier sections and found consistent, every Check was evaluated, the filed text is carried without departure, and `Suggested.lean` correctly states nothing. One matter for the maintainers stands outside the verdict: the supplier cited most, SimultaneousArithmeticRealization, has no accepted text yet.

Source independence: 14 passages compared with 2 sources (7 of OAI26TSF at the locators of 4.22, 7 docstrings of OAI26lib), none shared beyond three forced words ("half share fraction"); largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26TSF (its §8.1 and §12.4): independent; OAI26lib is a library with a file list and no table of contents, and the order of the sections that follows its files is the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8–2.9; 3.12 needs 1.7 and 2.8–2.10; 3.14 needs 3.11–3.13; 4.21 needs 4.16 and 4.20).

Research link: the headlines are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026) and restate, in that library's form, the activation tests and the layered box construction of Definitions 8.5–8.9, Theorem 12.9 and §12.4.2 of its Tate–Shafarevich manuscript (OpenAI, 2026); rests on README 4.22 and on both sources as I read them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all four headlines are declarations of openai/math (Housing/Activate, Geo/Inventory, Pad, Stake, Balance opened), unrefereed; no cited author matches the pull request's author. The field is mathematics: finite combinatorics and real inequalities.

## C01 — The routes of 3.11, 3.13 and 4.19 use the bounds of a stage, but their needs lines do not list ObstructionToMixing §1.1

An implementer who collects the inputs of these three sections from their needs lines will miss the stage bounds that the written routes use. In 3.11 (route of (a), line 383) the inclusion of the plug's widths in [1/M, s^1000] needs zmin^(−100)·s^500/8 ≥ 1/M and zmin^(−50) ≤ s^1000, which a valid environment alone does not give (it gives only zmin ≥ s^(−1000) and M ≥ zmin); they are ObstructionToMixing §1.1(a). In 3.13 (route of (a), line 424) zmin/(2·(5/2)^8) ≥ s^(−21000) needs zmin ≥ s^(−100000), again §1.1(a). In 4.19 (line 557) the inequalities 2/N ≤ (log 2)^3 and s^400 ≤ (log 2)^3/(4·A^3·N^41) use n ≥ 2^40 and s = exp(−n^40) of §1.1. The filed needs lines have the same omission, so adding the item is an addition, not a departure. The smallest change: add `ObstructionToMixing §1.1` to the needs lines of 3.11, 3.13 and 4.19 and to their sentences in the Dependencies paragraphs (3.12 and 4.16 already list it).

## N01 — The docstring of `Suggested.lean` opens by saying the file states the headline theorems with `sorry` and their definitions, and its next sentence says none is statable

The file declares nothing, as the README says. Would read better as "This file would state … ; none of them is statable at the pins, for the reasons below."

## N02 — The Check "The full clip" of 4.20 (line 590) uses On(u, x), which this README introduces nowhere

It is the predicate of ObstructionToMixing §5.26; say so at its use, or add On to the list of that roadmap's notions in the Conventions.

## N03 — The Junk values item (line 42) derives radius(0) = 0 from "division by zero gives 0"

radius(0) = (1 + s^500)·√d·0 is an ordinary product; only dens(0) is a junk value.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 0 (the file has a module docstring, one import and an empty namespace). README targets read: 22 sections (1.1–4.22), with the Conventions, the consumers, the scope and the contracts, every line. Locators verified: 7 of 7 of OAI26TSF (Definitions 8.5–8.9 on pp. 169–170, Theorem 12.9 on p. 338 with its requirements and "Repeating the matrices" on p. 339, §12.4.2 with its layers and link tag on p. 341, "Lengths of repeated copies" on p. 345; OAI26TSF lines 8346–8437, 16847–16885, 16979–17004, 17191); 11 of 33 files of OAI26lib with every declaration name the README lists for them (Housing/Action, Panel, Activate; Geo/Tower, Inventory, Pad, Stake, Switch, Basket, Expose, Balance). Checks tested: 51 of 51. Supplier citations checked: 96 needs-line items (table below) and the Mathlib names of 4.17, 4.18 and the contracts, found at the pin (`PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` in `Mathlib/Data/Matrix/PEquiv.lean`; `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self`, `PEquiv.ofSet_univ` in `Mathlib/Basic/PEquiv.lean`; `Finset.exists_subset_card_eq`, `Finset.card_compl`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, `finsum_eq_sum_of_fintype`, `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one`).

**Headline theorems and padding.** The headlines are panel activation 1.7(c), the fit 2.10(c), the ready gates 3.12, 3.14, 3.15, and the stakes 4.16(c), 4.21(b), (d). Each is named in the module docstring with the carrier it lacks. I tested whether any is statable with a few simple definitions: the fit is the nearest (environments, cells, bricks, stocks and Fits are plain structures), but stock(p) needs stages, shapes, the dials, rises, span, T, R, C, y-tiles with cy, boards with glyphs, media and knots, some forty definitions that ObstructionToMixing declares in its own file, which cannot be imported; the stakes need the same; readiness needs sectors, the angular measure and matrix certificates. None is statable, nothing stands in for one, and nothing in the file is padding.

**Filed text.** Filed text: 22 sections compared (with Scope, Notation, the statuses and the end goal); departures: none. Additions beyond it (the general clause 4.17(a) beside the filed 4.17(b), the medium as a parameter, the API of 1.1, the Checks, the written-out numerical routes of 2.8 and 2.10) are true by the computations below; the matrix identities of the filed §17 are carried as citations of Mathlib's `PEquiv.toMatrix` laws, which I matched entry by entry (op(π) is the matrix of the inverse of f_π: both are 1 at (z, x) exactly when π(x) = z).

**Dependency check.** Output: `depcheck: 157 roadmaps, 817 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. **Section check.** Output: `sections: 0 finding(s)`; citations of ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartIV and ObstructionToMixing were read at their open heads.

**Ownership.** Searched by object in the roadmaps on main and the open heads: actions of a stock, packed pieces, panels, bobbins, stakes, switches and baskets are stated by no other roadmap; Up and Close and environments are cited, not restated (both SimultaneousArithmeticRealization 1.3 and ObstructionToMixing §0.28 state them, which the Conventions say). No declaration name is shared, the file declaring none.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | a = E₁₀, b = diag{0} on two slots | mul(a, b)(1, 0) = a(1, 0)·b(0, 0) = 1, so mul(a, b) = a; mul(b, a)(z, x) = b(z, 0)·a(0, x) = 0; transposes E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0 | witness true | none |
| 1.1 laws and API | V = 0; gate ≡ 0; scalar ≡ id; a = b = 0 | scalar(0) = 2·scalar(0) forces 0; on V = 0, 0 = id; ker of the zero map is ⊤, with dim ⊤ = 1 ≠ 0 on length 1 | Checks true; fields match the library's Action (mul as scalar(a) after scalar(b)) | none |
| 1.2(a)–(d) | identity + identity; u = identity, v = E₁₀ across colours; empty stock | entry 2 > 1; mul(identity, v) = v joins two colours; only matrix 0 | true | none |
| 1.3(d) | empty pack; two pieces sharing an input; panel with I = ∅ | (cols) gives #{tile = u} ≤ s^21000·0 = 0, so J = ∅ and (full) gives P_x = ∅; (rows) reads 0 ≤ #R | true | none |
| 1.4 | X = Y₁ = Y₂ = {x}; empty stock | c < 2c; weight = 0 | true | none |
| 1.5(a)–(e) | d = 1000, s = 10^(−6); z = 0; t_a = p_a = 2 | (d + 8)·s^500 = 1008·10^(−3000) ≤ 10^(−2988); dens(0) = 0 on both sides; in (c) (1 − s^4)w/2 + s^4·w/4 = (1 − s^4/2)·w/2 ≤ (1 − s^4/4)(1 − s^100)·w/2, with 8εM² ≤ 8·M^(−8) ≤ s^15; in (e) εs^50·(1 + δ) ≤ εs^30/2 and \|2·2 − 1\| = 3 | true | none |
| 1.6(a)–(d) | t = 10; t = s | rz at 11z ≤ 11M ≤ M/s^10; widths t·w ≥ s/M ≥ s^10/M, (1 + t)w ≤ 11 ≤ 1/s; with σ₀ = 0 the tags of place(z)^H are τ^H + σ | true | none |
| 1.7(a)–(c) against ActivationOfProjectedProductsPartII §4.14(c) | s = 10^(−6); t = 1/2; D = ∅; table 0 | q = 10^(−12), h_e = ε·10^(−60) ≤ q, δ = ε·10^(−120) ≤ q·h_e = ε·10^(−72), θ = 10^600 ≥ 10^12, 7 ≤ 12 axes; by-box half-widths 3εs^110 at ∗ and 3εs^100 at tags, both ≤ εs^50 ≤ s²δ = εs^22; θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·s^(−10) = s^990·#I; row clause (3/2)^7·(3/2) = (3/2)^8 ≈ 25.63; block claim Π w = (1 − s^4)^(d+6)·Π w_i·ε^6 = value/dens; chain (1 − 10^4s²)(1 − 3tol/4) ≥ 1 − tol, also for tol > 4/3; with table 0 no block with I, J ≠ ∅ is valid, claim 0 < (1 − tol)·log 2·mass | true; the statement is that of the library's Piece.Packed.ready | none |
| 2.8 | L = 1/32; j = 1; the counts | ⌈1/2⌉ = 1 > 17/32; echo₁ = 65536 = 4^8; 4^(17L) ≤ e^(34L) = zmin^34; (s^480/2)·(3/5)·s^(−500) ≥ 1; nodes ≤ zmin·zmin³·… ≤ zmin^10, forks ≤ zmin^321, batches ≤ zmin^323, slots ≤ zmin^500 | true | none |
| 2.9 | base shape; layer 3; step along blue | paint = (0, 1, w, 0, 0, 0); paint₃ = (0, 0, 1, 0, 0, 0); (0, 1, w, 1, 0, 0); widths in [zmin^(−100)s^500/2, 5·zmin^(−60)s^500]; knots width(s, j) apart, which is Apart | true | none |
| 2.10(a)–(c) | cable from a slot to itself; dummy with active tag 0 | widths (1 − 1)·w = 0 and σ_a = 0, not good; \|aim − hop\| + grain/2 ≤ total·(\|cy\| + span/2) ≤ (1 − cut)·bite/2; span ≥ 1/(404dK) from side·K ≥ 1/4.04 and t ≥ 1/(100d); labels ≤ 6·zmin^1000 + zmin^500 ≤ M | true | none |
| 3.11(a)–(c) | sl(X) = ∅; \|τ_a(Z) − τ_a(X)\| = 0 | Close(a, 0, y) forces y = 0; plug then has σ_a = 0; drum panel: (cols) 1 ≤ s^21000·#sl(X), (rows) from Close(s^10) as (1 − s^10)x ≤ y, (room) with equality, rz = (c(Z), (1 + jump)w(X)) and (1 − s^100)·e^(2s^480) ≤ 1 | true | none |
| 3.12 | weights by layer | echo_j·(W_j mesh)^d/Q_j^(d+8) = 4^(8j)·4^(jd)·4^(−j(d+8))·(dust·mesh)^d/zmin^(d+8); H/(H − 1) ≤ 1 + 1/(2L) iff H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L | true | none |
| 3.13(a)–(d) | the three jumps | P ∈ [3/2, 5/2]; 4/P ∈ [8/5, 8/3]; 4; counts echo_j·shares·P^8 against echo_j·copies, echo_j·copies·(4/P)^8 against 4^8·echo_j·shares, 4^8·echo_j·sh(Z) against 4^8·echo_j·sh(X) | true | none |
| 3.14, 3.15 | X = Z = ∅; a star using a cable of down(j, u) | the four kinds of inputs and outputs and the labels are decoded to one constituent each; every slot of an open layer is an input; hub outputs of layer 0 are in no output set; the walk has only hub-to-stage and stage-to-hub entries at one node | true; matches the library's Parade and its seat_table | none |
| 4.16(a)–(c) | normalisation sh/#shares | 1/2 against 1; scale·price = lanes·half·(B/(mesh·P))^d·(copies/P^8)/(2·#shares) with price = lanes·B^d/P^(d+8); (d + 1)·s^480 ≤ s^450; s^450 + 10^6/N^40 ≤ 10^7/N^40; coin ≥ 1/(4A²) | true | none |
| 4.17(a), (b) and the matrix identities | swap of two slots; empty switch; two colours | op(π)·op(π) = identity on {1, 2}; 0 = diag(∅); (op rev π · op π)(z, x) = 1 iff x ∈ src and z = x | true at the pin's statements | none |
| 4.18 | four shares, b = {1, 2}, c = {3}; b = {1, 2, 3}, c = {2, 3} | a = {1, 2, 3}, #a = 3; a = {3}, #a = 3 + 2 − 4 = 1 | true | none |
| 4.19 | N = 2^40 | signal = (log 2)^3/(2N^40); 2·10^7 ≤ 1.1·10^12; (log 2)^3 ≈ 0.333 ≥ 2/N; identity: (stake − scale·price) − coin·(1 − price/unit − signal·count) = stake − coin + streak·count | true | none |
| 4.20(a)–(c) | k = n, k = 0; the input bound | 1·1 and 0; (1/2)·(2/rows) = 1/rows ≤ A/rows; 2s^450 + A^(−38) ≤ A^(−35) | true | none |
| 4.21(a)–(d) | atlas range; main terms of (c) | (3/5)s^(−500) ≥ s^(−450); (1/2)·A^(−120) ≤ A^(−100); price(t)·R/(2I)·retained = price(s)·α·(R/(1 + t)^8)/I·retained against price(s)·(C/I)·retained·α, with ν(t) fine by (a) at t | true | none |
| 4.22 | the seven lines against the manuscript | each read at its locator | true, in the roadmap's own words | none |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 1.1 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategories 4.10 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, in its design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes |  |
| 1.2 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 1.3 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 1.3 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 1.3 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 1.4 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 1.4 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 1.4 | SimultaneousArithmeticRealization 1.4 | yes, in its design submission (not an accepted text) | yes | cones of sectors of good cells and bricks; positive payload |
| 1.5 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 1.5 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 1.5 | SimultaneousArithmeticRealization 1.4 | yes, in its design submission (not an accepted text) | yes | cones of sectors of good cells and bricks; positive payload |
| 1.5 | SimultaneousArithmeticRealization 1.5 | yes, in its design submission (not an accepted text) | yes | the norm bound (a), the factor identity (b), the mass comparison (c) |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | sectors, cones, angular density, positive mass (b) |
| 1.6 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 1.6 | SimultaneousArithmeticRealization 1.4 | yes, in its design submission (not an accepted text) | yes | cones of sectors of good cells and bricks; positive payload |
| 1.7 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 1.7 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 1.7 | SimultaneousArithmeticRealization 1.4 | yes, in its design submission (not an accepted text) | yes | cones of sectors of good cells and bricks; positive payload |
| 1.7 | SimultaneousArithmeticRealization 1.5 | yes, in its design submission (not an accepted text) | yes | the norm bound (a), the factor identity (b), the mass comparison (c) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | yes, in its design submission (not an accepted text) | yes | the range (g) |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | problems (a), certificates (c), knots (e) |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | sectors, cones, angular density, positive mass (b) |
| 2.8 | ObstructionToMixing §1.1 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §1.2 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §1.3 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §1.7 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §2.8 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §3.13 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §5.24 | yes, at its open head | yes |  |
| 2.8 | ObstructionToMixing §5.26 | yes, at its open head | yes |  |
| 2.8 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 2.9 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | problems (a), certificates (c), knots (e) |
| 2.9 | ObstructionToMixing §1.1 | yes, at its open head | yes |  |
| 2.9 | ObstructionToMixing §1.2 | yes, at its open head | yes |  |
| 2.9 | ObstructionToMixing §1.3 | yes, at its open head | yes |  |
| 2.9 | ObstructionToMixing §2.8 | yes, at its open head | yes |  |
| 2.9 | ObstructionToMixing §5.24 | yes, at its open head | yes |  |
| 2.10 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | problems (a), certificates (c), knots (e) |
| 2.10 | ObstructionToMixing §1.1 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §3.13 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §3.14 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §3.15 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §3.17 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §3.18 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §5.24 | yes, at its open head | yes |  |
| 2.10 | ObstructionToMixing §5.26 | yes, at its open head | yes |  |
| 3.11 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 3.11 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 3.12 | ObstructionToMixing §1.1 | yes, at its open head | yes |  |
| 3.12 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 3.13 | ObstructionToMixing §1.3 | yes, at its open head | yes |  |
| 3.13 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 4.16 | ObstructionToMixing §1.1 | yes, at its open head | yes |  |
| 4.16 | ObstructionToMixing §1.5 | yes, at its open head | yes |  |
| 4.16 | ObstructionToMixing §1.6 | yes, at its open head | yes |  |
| 4.16 | ObstructionToMixing §1.7 | yes, at its open head | yes |  |
| 4.16 | ObstructionToMixing §5.24 | yes, at its open head | yes |  |
| 4.16 | ObstructionToMixing §5.26 | yes, at its open head | yes |  |
| 4.16 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 4.17 | SimultaneousArithmeticRealization 1.1 | yes, in its design submission (not an accepted text) | yes | environments, Valid, cells, bricks, stocks, Fits |
| 4.17 | SimultaneousArithmeticRealization 1.2 | yes, in its design submission (not an accepted text) | yes | tables, scalars, mul, post, pre, Missing, Square, Ready |
| 4.19 | ObstructionToMixing §1.6 | yes, at its open head | yes |  |
| 4.19 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 4.20 | ObstructionToMixing §1.7 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §3.13 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §3.15 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §3.18 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §4.19 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §4.20 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §4.21 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §5.24 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §5.26 | yes, at its open head | yes |  |
| 4.20 | ObstructionToMixing §5.27 | yes, at its open head | yes |  |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | problems (a), certificates (c), knots (e) |
| 4.20 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |
| 4.21 | ObstructionToMixing §1.3 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §3.13 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §3.15 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §4.19 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §4.20 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §4.21 | yes, at its open head | yes |  |
| 4.21 | ObstructionToMixing §5.26 | yes, at its open head | yes |  |
| 4.21 | SimultaneousArithmeticRealization 1.3 | yes, in its design submission (not an accepted text) | yes | Up and Close, clauses (i)–(v) |

## Not verifiable

- SimultaneousArithmeticRealization has no accepted text. I read its Layer 1 (1.1–1.6) in one of its three design submissions on the board (head d96a925), where every cited clause is stated as this README uses it; I did not compare the other two submissions, and a later accepted design may renumber or change them.
- The three HyperfiniteLengthCategories roadmaps were read in their designs on the board, not in an accepted roadmap text. For HyperfiniteLengthCategories 2.5, 4.9, 4.10, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartIII 1.2 and 2.4 I read the headings and opening clauses only.
- That the library's composition `(scalar a).comp (scalar b)` is "scalar(a) after scalar(b)", as 1.1 and the filed text say: the library's definition of composition of maps was not opened.
- 22 of the 33 files of OAI26lib named in the locators were not opened (among them Geo/Limits for 3.12 and Geo/Walk for 3.15); their declaration names are unchecked.
- The forward pointers of the Downstream consumers (what ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII and PartIII use) were checked only for the existence of those roadmaps on the board and of SamplingFromExpandingNetsPartII §4.19(b), which states the sampling theorem.

## Source issues

- none

## For the human reviewers

- Merge order: SimultaneousArithmeticRealization, cited on 34 needs-line items in 18 sections, is on the board at the design stage only (two reviews asking for changes) and is absent from the merge order; an earlier repair recorded this as the intake's decision.
- Licence: both sources are files of the repository openai/math (Apache-2.0 by its LICENSE file, copyright line unfilled), machine-written and unrefereed; the manifest records them as `author-page`. The README restates the library's statements in prose and copies no line.
- Not tested: OAI26lib, the source with the largest share of locators, has no table of contents; the arrangement was compared with its file list as the README names it, and with the manuscript's contents.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2be60691d67efb994374c8398f9d3c0f209bb36a", "job": "RT-ObstructionToMixingPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
