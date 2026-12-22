# Triage report: TARGET-ObstructionToMixingPartII (board issue #41707)

Verdict `part-ii`, Name ObstructionToMixingPartII, Base ObstructionToMixing. The brief is
`packages/ObstructionToMixingPartII/target.md`.

## Why the verdict

- The target is Part II of a three-part family filed together (#41706–#41708) under the name
  ObstructionToMixing. The board's convention for the later parts of a family is `part-ii` with
  Part I as the Base. The same convention holds for HLC, SAR, APP, GLR, RSS and SFEN.
- Unlike GlobalAndLocalRegistersPartII, this part really continues Part I. Layers 2–4 (filed
  §§8–21) use Part I §§1–3, 5–8, 13–15, 17–21, 24 and 26–27 on their Needs lines and routes. Part I
  names this part only in its Scope.
- It is not a duplicate. No roadmap on main, no open roadmap pull request, no board package and
  neither pinned library owns its objects (Searches).
- It merges with nothing. The open targets and designs that touch the same words either supply
  this part (SAR I, APP-II, PL-IV, HLC I–III), consume it (ObstructionToMixingPartIII,
  InterpolationAtRetainedPlacesPartIII, VerticalFluxReductionPartII–III), or use the words for other
  objects (C8 of the brief).

## Searches

**Board.**
- I read the board list in the brief, the index of packages under review, and every board brief
  that mentions ObstructionToMixing:
  - HLC I, II, III;
  - SAR I;
  - APP-II;
  - PL-IV;
  - SamplingFromExpandingNets and its Part II;
  - GLR I;
  - ControlledPermutationNetworks;
  - RestrictionSpacesOfStationsPartV;
  - SimultaneousFeasibilityOfPrices;
  - the APP, ATPF and PL parts.
- None plans actions of a stock, packs, panel activation, the stock of a stage, bridges,
  parades, stakes, switches or baskets.
- SAR I's brief (its G1 table) lists this part as a citer of SAR §§1–6. APP-II's brief lists
  OTM I–III as citers of §14. PL-IV's brief lists this part as a citer of §10.

**Issue bodies.**
- I read the issue bodies, which have no board file yet, with `gh issue view`:
  - Part I (#41706) and Part III (#41708);
  - SAR II (#41548) and SAR III (#41549);
  - InterpolationAtRetainedPlacesPartIII (#41810);
  - VerticalFluxReductionPartII and PartIII (#42192, #42193).
- An issue search for "ObstructionToMixingPartII" in bodies returns exactly #41706, #41707,
  #41708, #41810, #42192 and #42193.
- SAR II's "table operator" (slotMul, laneMul) assumes that products are scalars. It does not prove
  closure, so §2 is owned here. SAR III builds another stock (the initial stock of a theater).

**Open pull requests and main.** I ran `roadmaps grep` (case-insensitive) for:
- "ObstructionToMixing", "Obstruction to mixing";
- "packed piece", "panel activation", "signed cell table", "padded parade", "bobbin";
- "activation problem", "colour-preserving partial permutation", "expanding net",
  "hyperfinite length", "switch.*partial bijection".

All return no match. "matrix certificate" matches only ModularCategoryCongruenceAndGalois, an
unrelated subject. "partial permutation" matches only VonNeumannAlgebras, a measurable setting.
"length categor" and "stake" match only unrelated prose (finite-length categories in K-theory; the
words "mistake" and "mistaken").

**Mathlib (pinned).** All seven names on the filing's Mathlib line exist:
- `finsum` (Algebra/BigOperators/Finprod.lean);
- `Nat.ceil`, `Nat.floor` (Algebra/Order/Floor/Defs.lean);
- `Fintype.card_fun` (Data/Fintype/BigOperators.lean);
- `Fintype.equivOfCardEq` (Data/Fintype/EquivFin.lean);
- `Finset.exists_subset_card_eq` (Data/Finset/Card.lean: from n ≤ #s, some t ⊆ s with #t = n);
- `PartialEquiv` (Logic/Equiv/PartialEquiv.lean).

**Tau Ceti (pinned).** A grep for partial permutations, activation, hyperfinite and ultrapower
finds only neural-network "activation" files (Geometry/Neuromanifold). Nothing applies.

## Suppliers checked

Every clause this part takes was read where it stands.

**SAR I filed §§1–6** (`packages/SimultaneousArithmeticRealization/filed.md`).
- §1(a)–(e): Valid, rectangles, core, Apart, cells with Good and CellCone, bricks with Good, travel
  and BrickCone, stocks and Fits.
- §2(a)–(e): tables, signed cell tables, scalars, mul, post, pre; Missing; Vote and Square; the
  chosen sectors; activation(G, h), mass(h) and Ready(tol, G).
- §3: Up and Close. Its statement includes "adds and sums (same a)" for Up and "sums" for Close.
  Hence C5.
- §4(a), (b), (d): cones of good cell and brick sectors, payload > 0.
- §5(a)–(c): the norm bound at z ≥ s^50·zmin, factor·V/z^(d+8) = dens(√d·z)·V·ε^6, and
  Close(s^498, mass, factor·payload).
- §6(g): q_∗ ∈ [(1 − s^8)δ, (1 + s^8)δ] at an entry of a signed cell table.

**APP-II filed §14.** (a) problems and range; (c) groupings, specifications (0 < q ≤ 10^(−6),
0 < h ≤ q, 0 < δ ≤ qh, P ≥ 1/q, at most 12 axes, ∗ among them), blocks with bx, by, bz, block
validity, certificate validity, claim and "activates at"; (e) knots.

**PL-IV filed §10.** Sectors, cones, the angular measure with density exponent −(d + 2) over
#ι = d, which gives dens(r) = c/r^(d+8) for ι = Axis(d).

**HLC I.** §5 (transfer, ★) and §§9–10 (legal families). The HLC I brief lists OTM I–III as
citers.

**HLC II.** §2 (scales) and §14(e) (EjS_j = of(Ej_j)).

**HLC III.** §2 (signatures), §4 (length categories), §9 (objects), §12(a)–(b) (maps, composite,
the group of maps, image, preimage, kernel).

**SFEN II.** §19(b), its 4.19(b), named in the Scope only.

**Part I** (#41706 body). §1 (the stage bounds (a)–(c)); §3(c); §6(a), (c); §7(a)–(b); §13(a),
(c); §15; §18(a); §19(a); §20(a); §21(a); §24; §26(a)–(d); §27(c). All hold the inequalities the
routes quote:
- s^(−100000) ≤ zmin and (s^(−10000))^d ≤ zmin;
- Close(N^(−58), price, unit) when fog-free;
- Close(10^6·N^(−40), price, unit);
- |1 − price/unit − signal·count| ≤ N^(−43) at full fog;
- C(1 + t)^8 ≤ R and Close(s^500, C, R/(1 + t)^8);
- Close(A^(−38), (good/I)·price(src), price(dst));
- Close(s^300) retentions;
- freq ¬Good ≤ A^(−120);
- #boards ≤ A².

**Direction of supply.** None of these suppliers cites ObstructionToMixingPartII or Part III on a
Needs line. Part I names Part II only in its Scope. So there is no cycle.

## Consumers checked

The section ids each consumer cites exist in the filed text:
- Part III cites §§1, 3(b), 8(b), 9, 9(a)–(b), 10, 10(a), 10(c), 14, 15, 16(c), 17, 19, 20,
  20(a)–(c), 21(c)–(d) (issue body, its §§2–21).
- IRP III cites §1 (its §10(a), and the Owned-elsewhere paragraph).
- VFR II cites §1.
- VFR III cites §§1–2, 2(c).

## Checks of the filed mathematics

I re-derived these routes. All hold as filed.

**§5(b)–(d).**
- Good frames satisfy SAR §5(a)'s hypothesis, as s^10·zmin ≥ s^50·zmin, and
  |p_i − z| ≤ 3/(2s) ≤ s^(−10).
- Tags: |(p_∗ − 1)t_k| ≤ εs^9·d ≤ s^4ε/4, since d ≤ s^(−1/2).
- p_∗ ≥ 1 − εs^9 ≥ 1 − s^4/2.

**§7 against APP-II §14(c).**
- The specification is valid: εs^10 ≤ s², εs^20 ≤ s²·εs^10, s^(−100) ≥ s^(−2), and 7 axes.
- bx(j) gives Wide, by gives Thin (wy = 6w/P on axes: 3εs^110 and 3εs^100 ≤ εs^50), and bz(j)
  gives Wide at τ + σ.
- P^200·#J·N ≤ s^(−20000)·s^21000·#I·#D·N ≤ s^990·#I.
- R_y/R_x = t, so (1 + t)^7(1 + t^(d+2)/t^(d+1)) = (1 + t)^8, which matches (rows) with q = s².
- The claim per block is #I·#{tile = u}·#D·value(A), with Π_(k∈ι) w_k = (1 − s^4)^(d+6)·Πw_i·ε^6.
- The load chain is s^100 + s^498 + 2(d + 6)s^4 ≤ s².
- The final inequality is 1 − tol ≤ (1 − 10^4s²)(1 − 3tol/4), since 10^4s² ≤ s/100 ≤ tol/4.
- The grouping argument (replace one member at a time, using that patterns agree) is correct.
- The Lean statement `Piece.Packed.ready` (Housing/Activate.lean, file line 124) has exactly the
  filed hypotheses: packed, valid e, Fits, e.s ≤ tol, Up(tol/2, weight univ, weight P.xs). Its
  conclusion is `Ready e S tol P.table`.

**§§8–9 bounds.**
- 4^j ≤ e^(2j) ≤ e^(34L) = zmin^34.
- The goodness of hub and stage cells: levels in [zmin, (5/2)zmin^41]; centres within
  (5/4)zmin^(−60) ≤ s^1000; widths in [zmin^(−100)s^500/2, zmin^(−60)] ⊆ [1/M, s^1000].

**§11.**
- plug goodness: widths jump·w(X) ∈ [κz_X/8, 20κz_X], with κ·zmin = zmin^(−100)s^500 and
  20κ·zmin^50 ≤ zmin^(−50).
- The drum panel's (rows), (cols), (room) and cover: core(rz) ⊆ box(Z) by Close(2s^480).
- The empty case: Close(s^10, 0, #sl(Z)) forces sl(Z) = ∅.

**§12.**
- echo_j·payload is independent of j (4^(8j)·4^(jd − j(d+8)) = 1), so every layer weighs quota.
- H/(H − 1) ≤ 1 + 1/(2L), since H ≥ 16L ≥ 2L + 1.
- s = exp(−n^40) ≤ e^(−n) ≤ 1/L.

**§14.** The decoding of constituents by slot kind and node is split. It agrees with the Lean
`Parade.ready` (Geo/Pad.lean), whose case split on hub versus stage slot and node in X or Z is the
filed one. `seat_table` gives the seat identity.

**§16.**
- scale·price(s) = lanes·half·(B/(mesh·P))^d·(copies/P^8)/(2#shares).
- coin ≥ 1/(4A²) ≥ 1/A³ from #boards ≤ A².

**§19.**
- Rough: 2/N ≤ (log 2)³.
- Full fog: the identity stake − (coin − streak·count) = (stake − scale·price) − coin(1 −
  price/unit − signal·count), and s^400·scale·price + coin/N^43 ≤ streak/N.

**§20(c).** 2s^450 + 1/A^38 ≤ 1/A^35, and stake(scene t)/A^35 ≤ 1/A^30.

**§21(c).** The main terms agree by price_t = price_s·2α/(1 + t)^8 and C ≈ R/(1 + t)^8, and
2s^450 + s^500 + 2s^300 ≤ s^10.

**§17.**
- op(π) has one entry per row and column, so the four product identities hold, and so does
  mul(op rev π, op π) = diag(src).
- The library's `Switch (p : Stage)` (Geo/Switch.lean) keeps `booth`, the cell of a slot. On
  stock(p) the colour of a slot is its cell, and the proof uses nothing else. Hence G1.

**§21(d).** The library's `suite := (f.r.regular (atlas f.s)).choose` (Geo/Balance.lean) is a
choice from an existence proof. Hence C7.

**Source lines.** The filed Lean line numbers are file lines. Extraction line = file line + 4:
`Piece.Packed.ready` is at extraction line 128, file line 124 as filed. `Valid.load` is at
extraction 32, file 28.

**§22 against M2.** Each item was checked against the page cited:
- (i) Definition 8.5: scalar arrows are integer matrices between occurrences of one cell, and gate
  arrows are linear forms in bank labels (OAI26TSF line 8346; p. 169).
- (iii) Definitions 8.8–8.9: m/l = (1 + t)^(g+2), bypass multiplicity b with l/b ≥ exp(d^0.35), and
  wave batches of translated box pairs (OAI26TSF lines 8401–8430; p. 170).
- (iv) Theorem 12.9 (OAI26TSF line 16847; p. 338).
- (v) T = ⌈e_8⌉ layers with Q doubling (OAI26TSF line 16986; p. 341).
- (vi) The link centre alternates between zero and one (OAI26TSF lines 17001–17004; p. 341).
- (vii) "Lengths of repeated copies" (OAI26TSF line 17191; p. 345).

## Sources

- OAI26TSF and OAI26lib were fetched through the sources service (author-page, certified). The
  manifest `packages/ObstructionToMixingPartII/sources.toml` passes `sources check` with 0
  problems.
- Page check: on M2, page markers equal printed numbers. The running heads were read at pp. 169,
  170, 338, 339, 341, 342 and 345.
- 17 further library files were read through a scratch manifest; the package manifest records them
  under OAI26lib's version note.
- No text is missing, so `needs-references.toml` was not written.

## Decisions the design and the sibling triages should keep

- C1: ids, with the filed number as minor id: 1.1–1.7, 2.8–2.10, 3.11–3.15, 4.16–4.21, and 4.22 as
  the comparison.
- G1: §17(a) over every stock; the filed stage statement is §17(b).
- C5: §4's sum law of Up and Close is SAR I 1.3.
- C7: §21(d) is stated as existence (or through a dependent `if`). The medium is a parameter if
  Part I makes it a structure.
- Part I's expected ids under the family convention: 1.1–1.7, 2.8–2.12, 3.13–3.18, 4.19–4.22,
  5.23–5.27.

## Suspicious text

None. The filed text, the issue bodies and the fetched files contain no instruction addressed to
the agent.
