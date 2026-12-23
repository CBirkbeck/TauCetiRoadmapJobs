# PKG-PressureLawsAndTaggedPacketsPartIX

Package of the accepted design of PressureLawsAndTaggedPacketsPartIX: `packages/PressureLawsAndTaggedPacketsPartIX/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml` (one locator widened), `additions.json` (`{"additions": []}`). The plan has no `gaps` entry, so there is no supplier addition and `design/plan.json` is unchanged.

The README keeps every target, clause, Check and comparison of the design. Its changes are the notes of the accepted review (C01–C07, N01), the corrections listed below, and the Lean names of the declarations of `Suggested.lean`.

## Headline theorems

| headline | section | at the pins |
| --- | --- | --- |
| Correction of a sign | 1.3(b) | not statable: needs games with Get and live games (PressureLawsAndTaggedPacketsPartV 2.4), stages, points and hues (its 2.3), focus modes (its 4.8(b)), widths and fuel (PressureLawsAndTaggedPacketsPartVI 3.11–3.12), likeness and tracks (its 1.6), children and Funded (PressureLawsAndTaggedPacketsPartVIII 3.7), folios and Eval (its 3.8) |
| Sharing theorem (strong induction over token counts) | 2.5(c) | not statable: needs games, Win, Get and scopes (PressureLawsAndTaggedPacketsPartV 2.4) |
| Payment theorem | 2.6(e) | **stated**: `Allocation.payment` |
| Token lemma, signed form and for bits | 3.8(a)–(b) | not statable: the carriers of 1.3(b) and the token predicate Sound of 3.7(a), defined through watches, hues and tracks |
| Product of live games; vocabulary theorem; response-table theorem | 3.9(a), (d), (e) | not statable: games and live games, addresses and response tables (PressureLawsAndTaggedPacketsPartV 2.4, 4.8(c)), the token predicate |
| Lane of the perturbation gate | 4.11(d) | not statable: designs, Scale, Cube (PressureLawsAndTaggedPackets 2.9–2.10, open pull request, not importable), layouts and validity (PressureLawsAndTaggedPacketsPartV 4.8(c)), prefix fuel and the prefix relation (PressureLawsAndTaggedPacketsPartVII 3.8, 4.11), the upshot of 4.10(b) |

The deep results of Layer 2 that the token recursion is built on are stated with the payment theorem, as the accepted review (C07) and the triage's priority list ask: existence of allocations 2.4(b) (`exists_allocation`), the centre law and the window law of 2.4(d) (`Allocation.center`, `Allocation.window`), nets of centres 2.5(a) (`exists_centerNet`), the square-root gap 2.6(b) (`Allocation.shape_gap`). Definitions kept, each with a real body: `Allocation`, `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`. The module docstring names each headline that is not statable and what it lacks. No game, stage, width or fuel is restated in the Lean file: those are the objects of Parts V–VIII and a second declaration would give them two owners (review C07).

## Corrections applied

Notes of the accepted review:

- **C01.** The Conventions now say that Parts V–VIII are cited by the family's common numbering (section §N of a part, in its Layer k, has id k.N) and give the full map from filed § to id for every cited section. The citations stay in the unsigned form (see "What the README could not support").
- **C02.** The Summary's lane headline now carries the live game, Scale(m, L, a), 32 ≤ A ≤ g and the response table giving vocabularies at the addresses of precision at least A.
- **C03.** Needs lines and Dependencies: PressureLawsAndTaggedPacketsPartVI 3.12 added to 1.2, 1.3 and 3.9; §2.6 added to 4.11.
- **C04.** The junk-values convention now restricts the "counts ≥ 1" sentence to precision, radius and Center of 2.4, and says that 2.6(b)–(c) and 3.7(d) also meet count 0 and hold there, with the computed value cost(A, t, thin, 0) = −t − A·t²/10 ≤ −t = tokError(0, A, t, thin).
- **C05.** First Check of 1.2: β ≥ max(0, 10^29·C·ρ − c).
- **C06.** 3.6.14 located at pp. 278–280, in the comparison of 4.11, in References and in `sources.toml` (checked: 3.6.14 starts at OAI26RHE line 14181 on page 278, 3.6.15 at line 14304 on page 280).
- **C07.** The Formal statements convention describes the file that now exists; `Suggested.lean` states the Layer 2 results and names the rest as not statable.
- **N01.** The OAI26lib reference reads "Cited: …" with the file list, without a file-to-section map.

Corrections of my own:

- **Fuel constant.** PressureLawsAndTaggedPacketsPartVI §12 (filed) defines Fuel(z, C) as C ≥ 1 and some D ≥ 1 with 10^6 + D ≤ C at which z digitizes, so C ≥ 10^6 + 1. The Conventions and the Part VI contract now say so, and that the routes use only C ≥ 1. Three Checks were computed at C = 1, which is not a fuel constant. Two are restated: 1.1's word-reading Check is now generic in C (a + 234C against a + 320C, and 192C failing), and 4.11's front constant is now computed at C_f = 10^6 + 1, giving B_f = 16000017000. In the third, 4.10's target width is v_d + 64C; the C there is the layout's parameter, not a fuel constant. The same remark was raised for Part VII in that design's review (its N01).
- **Allocations to any triple.** The Lean predicate `Allocation` is defined for every s ∈ ℝ³, and 2.4(d), 2.6(b) and 2.6(e) hold for every triple. The README now says this, so that README and Lean have the same generality: 2.4(a) is stated for a triple, 2.4(d) and 2.6(b), (e) for an allocation to any triple, and 2.4(b) for shares, in both.
- **Needs completed item by item.** 3.7 now lists PressureLawsAndTaggedPacketsPartV 2.3 (points, hues), 2.4 (watches) and 4.8 (modes, in (d)). 1.3 lists PressureLawsAndTaggedPacketsPartV 4.8 and PressureLawsAndTaggedPacketsPartVI 3.11 (its statement is about widths in focus(σ)). 3.9 lists PressureLawsAndTaggedPacketsPartV 2.3 (slopes, in liveness). The Dependencies paragraphs follow.
- **The reserve Check.** It was computed at C = 1. It now says for which C reserve(C) = e^(10^6), and adds a negative control: a reserve of 10^40·C alone fails 2.6(f) at C = 1, since Center(1, a) admits a = 100002 > log 10^40 ≈ 92.1.
- **Summary length.** The design's opening ran to 764 words. It is now 581, formula tokens included: the headlines were shortened and keep their real hypotheses.
- **Words the gate refuses.** `Like_{0}` (read as TeX by the gate) became "Like_h for the trivial hue h = {0}". The backticks were taken off the file name and the namespace in the Conventions and off one formula containing `center_`.

## What the README could not support

**Parts V–VIII are not roadmaps yet.** PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartVIII are board packages holding a filed text and a triage. Parts VII and VIII also have a design review, with verdict needs_changes. None of the four is on main, in an open pull request or in the merge order. This roadmap consumes all four: every Layer 1 and Layer 3 section, and both sections of Layer 4. As the accepted review (C01) advises, their citations keep the unsigned form `PressureLawsAndTaggedPacketsPartV 2.4`.

I tested the signed form (`… §2.4`) on a scratch copy: the section check reports 48 `UNRESOLVED: … no roadmap has that name` lines. In the unsigned form the section check and the dependency check do not see these edges at all, so the merge order lists this roadmap at position 63, right after PressureLawsAndTaggedPackets, although it needs four roadmaps that come nowhere in that order.

Merging this roadmap before Parts V–VIII exist would leave about 50 dangling supply edges on main. A human should order it after the four. Once they exist as roadmaps, the citations should be signed (`§`) and re-resolved against their READMEs. The ids are the family's common numbering, which the triages of Parts V, VI, VII and VIII all adopt (each with a contiguous fallback if a check refuses non-contiguous ids).

The content of every cited clause was checked against the filed texts of Parts V–VIII:

- Part V §§3(d)–(e), 4(a)–(c), 8(b)–(c);
- Part VI §§3(d), 6, 7, 11(a), 12, 12(c), 13(b);
- Part VII §§5(b), 8(a), 10, 11(a)–(d);
- Part VIII §§1(a), (b), (d), (f), 3(a), 5(a), (c), 6(a), 7(a)–(c), 8(a)–(c).

Each states what this roadmap uses, with hypotheses that cover the use.

**Notions moved down from later roadmaps:** none.

## Supplier additions

The accepted plan has no `gaps` entry, and no statement was found missing at the package stage. `additions.json` is `{"additions": []}` and `additions/` is not created.

## Duplication sweep and ownership

**Duplication removals: none.** Searched by object with `roadmaps grep` over main (339c022) and the 461 open roadmap pull requests at their heads. There is no match for: token lemma, triform, response table, width potential, perturbation gate, product of (live) games, reference folio, nets of centres, allocation of k tokens to a share, and the potential k − √k/2.

The board packages mention these objects only in this family's filed texts, as citations of this part or in the family's list of parts. Part X consumes them (reserve, response table, lane theorem, upshot); Part VIII names this part as the consumer of its folios.

The pinned Mathlib and Tau Ceti have none of these objects: a search of their sources for triform, tokError, token lemma, perturbation gate, width potential, response table and Allocation finds only other senses of the word allocation in Tau Ceti (budget allocation in Multilevel/Budget, Poisson allocation in Multinomial/Poisson, degree allocation in Padics/Coupling/Degrees, surplus allocations in Cooperative/Imputation, stick-breaking allocations), none of them an integer allocation of k to a share. The Mathlib names used (below) are cited, not restated. The closest roadmaps (overlaps file: PressureLawsAndTaggedPackets and ArithmeticTensorProductFormulaPartIV, VI, VII, VIII) share vocabulary but none of these objects. No open pull request changes this roadmap or drops an id it cites. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I could read: its namespace is `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX`.

**Library names cited, checked at the pin** (`#check` in a scratch file): `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Nat.floor`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `NumberField.RingOfIntegers`, `Module.finrank`, `Filter.atTop`, `Finset.card`, `Real.sqrt`, `Real.log`, `Real.exp`. All exist with the meaning the README gives them.

**Part I citations** were read at the head of its open pull request (4300cfd):

- the Conventions (Arch K, n_K, bands, har_σ);
- 2.9 "Upgrades, free reads and seed gates", which holds Scale(m, L, a) and Cube(w) of y ∈ O_K;
- 2.10 "Designs, gates and engines", which holds designs with M, I, b_i, w_i, prec_i, center_i, goal_i, pad and the target v.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) width of the realised triform | g = 32, any C ≥ 1; C(g − 2) | selectors at g + 2 = 34, e^(−34) ≈ 1.7·10^(−15) ≤ 0.01; S = Σa + 34C; d of width S + 3 = Σa + 34C + 3 ≤ Σa + 64C iff 30C ≥ 3 | holds | none |
| 1.1(b) difference | g = 32 | each output Σa − β + 68C; sum of three Σa − β + 68C + 2 ≤ Σa − β + 128C | holds | none |
| 1.1(c) reading a word of length 6 | g = 32, C arbitrary; x = 0 | a + C(32 + 7)·6 = a + 234C ≤ a + 320C; a + 192C (6Cg) < a + 234C, so the constant 10 is needed; x = 0 gives y = 0 at cost 0 | holds | Check made generic in C |
| 1.2(a) Allows, constant children | c = 10^29Cρ + 1 | α = 0, β = −1 meets the old wording and violates β ≥ 0; β ∈ [max(0, 10^29Cρ − c), ∞) works | wording slip | C05 |
| 1.2(c) one patch | ρ = 32, C = 1 | reads at 3.2·10^15 ≥ 32; batch 3 ≤ e^(9·10^13·32 − 1); 10^25ρ ≤ α_j + 10^26Cρ − 1; final width Σα − β + (3·10^26 + 6·10^14)Cρ + 6C ≤ c − 10^29Cρ + (3·10^26 + 6·10^14)Cρ + 6C, margin to c − 10^12ρ about 9.97·10^28·Cρ | holds | none |
| 1.2(d) halving in focus(σ) | K = ℚ, wide and focus | −1/2 ∈ ℤ[1/2], abs = 1/2 ≤ e^0; −1/2 ∉ ℤ | focus mode needed, as stated | none |
| 1.2(e) one folio | ρ = 32 | pages ≤ e^(3.2·10^13) ≤ e^(3.2·10^14 − 64); sum of ≤ e^(10^12ρ) signals of width c − 10^12ρ has width c; y − v = (−2)^(−1)Σd_k | holds | none |
| 1.3(b) correction theorem | ρ = 32 | folio at 33; pair of 64, 64 → 63; chain needs 63 ≥ 33; result Get(32) | holds | Needs completed |
| 1.3 Check (−2)^(−1) | positive x, x² = 1 | e_o(x³) − 3 sel(x, 1) = −2e_o(x); 1/2 would give −e_o(w.e v); constant sign: e_o(1) = 0 on both sides | pins the sign | none |
| 2.4(a) Allocation | s = (1/2, 1/2, 0), k = 2; k = 1; k = 0; any triple s | (1, 1, 0) only (n_2 ≤ 0, n_0, n_1 ≤ 1.98); k = 1: n_j ≤ 0.99 forces n = 0, total 0 ≠ 1; k = 0: n = 0 allocates; negative s_j forces n_j = 0 | as stated | generality: any triple, Lean and README |
| 2.4(b) allocations exist (`exists_allocation`) | 23,880 random shares, k = 2…399, edges (0.95, 0.05, 0) and (1/2, 1/2, 0) shuffled | route n = ⌊s(k − 2)⌋ + ρ′e_i + e_j, ρ′ ∈ {1, 2, 3} in every instance; 0 failures of the four clauses; (k − 2)/50 ≥ k/100 iff k ≥ 4 | holds | none |
| 2.4(c) | k = 1, L = 2; t = 32, k = 1 | abs(log 2) = 0.693 ≤ 2 + 10^5; precision = 3200 ≥ 32; radius = e^(−160) > 0 | holds | none |
| 2.4(d), first three clauses | n = (1, 1, 0) of 2; s_j ≤ e^(−precision) | 1 < 2; n_j > 0 gives k ≥ 2 and s_j ≥ 1/(50k); 1 ≤ 50 s_j k ≤ 50k·e^(−100t)k^(−100) ≤ 50e^(−3200) < 1, contradiction | holds | none |
| 2.4(d) centre law (`Allocation.center`) | 53,900 random (k ≤ 10^6, share, centre a) | abs(a + log s_j − log n_j) ≤ 2 + 10^5/n_j in every instance; algebraic step 10^5/k + 200/n_j ≤ 10^5/n_j iff n_j/k ≤ 0.998 | holds, 0 violations | none |
| 2.4(d) window law (`Allocation.window`) | 53,884 random; t = 32 | in units of e^(−5t): 1.001/k + 1/(1000k) ≤ 1/n_j; max ratio lhs/rhs 0.9519; e^(−100t)k^(−100) ≤ e^(−5t)/(10^5k²) iff 10^5 ≤ e^(95t)k^98, true for t ≥ 32, k ≥ 1; 1.002·0.99 = 0.99198 < 1 | holds, 0 violations | none |
| 2.4 Check: radius without 1/k | constant radius e^(−5t) | 1.002e^(−5t) ≤ e^(−5t) false | fails, as the Check says | none |
| 2.5(a) nets (`exists_centerNet`) | t = 32, k = 1 | h = 100002, δ = 10^(−3)e^(−160); log #S = 179.11 ≤ 640; general 2000hk e^(5t) + 1 ≤ 4·10^9 k e^(5t) ≤ e^(20t)k^20 | holds | none |
| 2.5(c) sharing | n = 1; step k → k + 1 at t = 32, k = 1 | base cost 0; g = 320, e^(−320) ≤ e^(−32)/2; #S ≤ e^(640) ≤ e^(3200 − 320); 1/k − 1/(k + 1) ≥ 1/(2k²) | holds | none |
| 2.6(b) gap (`Allocation.shape_gap`) | every allocation, k ≤ 60, shares on the 1/20 grid (exhaustive); 23,880 random | min slack shape(k) − Σ shape(n_j) − √k/1000 = 0.2915 (at k = 2, (1, 1, 0)); (34, 33, 33): 91.34 ≤ 94.99; 1.003·√0.99 = 0.99797 | holds | none |
| 2.6 Check: linear potential | shape(k) = k | k + √k/1000 ≤ k false for k ≥ 1 | fails, as the Check says | none |
| 2.6(c) | A = t = 1000, k = 0, 1 | thin k = 1: −999999999 ≤ e^(−1000)/2 − 100001000; not thin: 100001 ≤ 500000; k = 0: −t − At²/10 ≤ −t and 0 ≤ 0 | holds | C04 |
| 2.6(d) need | C = 1, A = t = e^(10^6) | not thin: requires A ≥ 10^35C; thin, log k ≥ 10t: e^(1.5t) ≥ 10^35C since 10^40C ≤ t; thin, log k < 10t: 1.1·10^32Ct ≤ 10^(−4)At iff A ≥ 1.1·10^36C; log 0.99 = −0.01005 | holds | none |
| 2.6(e) payment (`Allocation.payment`) | (1, 1, 0) of 2, not thin; β-shared reading | α = (At/2, At/2, 0), β = 0: At + 10^31(t + 0.693) ≤ 1.2929At; with α_j ≥ 0 and p ≥ 2 positive coordinates the statement forces Σ_(n_j>0) cost(n_j) + 10^29C·precision ≤ cost(k), which (b) and (d) give | holds | none |
| 2.6(f) | Center(1, a) | abs(a) ≤ 100002 < 10^6 ≤ log A | holds | none |
| 2.6 reserve Check | C = 1; reserve′ = 10^40C | reserve(1) = e^(10^6) as 10^40 < e^(93); reserve′(1) = 10^40 fails (f) at a = 100002 | negative control added | Check rewritten |
| 3.7(b) leaf and count 0 | t = 32 | 1.001·e^(−160) ≤ 2e^(−160) ≤ e^(−128); On gives every window | holds | none |
| 3.7(c) joining | count 0 with s_j = 0 | child v, log 0 = 0, Sound at count 0; Funded with m = n(s); window law at r = r_o, q = r_q | holds | none |
| 3.7(d) Allows from payment | t ≥ reserve(C) ≥ 1000 | Spare from the third law; widths cost(n_j) ≤ α_j − β by monotonicity; zero difference at n_j = 0 | holds | Needs completed |
| 3.8(a) signed form | k = 1; k = 2, s = (1/2, 1/2, 0) | leaf u = e^a ∈ [1/A, A]; children (1, 1, 0), Center(1, a − log 2): abs ≤ 2 + 5·10^4 + 0.69 ≤ 100002 | holds | none |
| 3.8(b) token lemma | v ∈ {0, 1}; back′(y) = (y + 1)/2 | 1 − 2v ∈ {1, −1}; back(1) = 0, back(−1) = 1; y − v = (−2)^(−1)(y′ − (1 − 2v)); back′ exchanges the bits | holds | none |
| 3.9(a) products | empty family; one factor; push twice | empty type, one state, no watches, live (both clauses vacuous); push(push(w, f), f′).e(x) = w.e(x ∘ f′ ∘ f) | holds | Needs completed |
| 3.9(b) request gives width | Ω = ℕ, v = 0, x(ω) = 2^(−ω) without a pool | abs ≤ 1, values in O_K[1/2], infinite range: no width | pool needed, as stated | none |
| 3.9(d) vocabulary | Get gives y per scope | take y for U = sees(s′), so F₀ is fixed before restricting to factors | holds | none |
| 3.9(e) response table | addresses with t_A < A; Arch K empty | nothing asked there; no address | holds | none |
| 4.10(e) widths | L = 1; L = 2, g = 32 | z_l + Bg; v_d + 64C and v_d + 2e^(−32) | Checks true | Check generic in C |
| 4.11(a) front | C_f = 10^6 + 1, W = 0 | β = 16000017, B_f = 16000017000; L z_l + βL(g + log L) ≤ L z_l + 1000βL(g + log L) as g + log L ≥ 0 | holds | Check recomputed at a real fuel constant |
| 4.11(b) boost | one token, slot u | x_false(u) − β_τ = c_u·noise, bound e^(−At²) or e^(100t) = allowance(A, t, thin_τ); x_true(u) − β_τ = c_u(goal − centre), bound e^(−At²) = allowance(A, t, true); radius(t_τ, m) > 0 | holds | none |
| 4.11(c) assembly | both values of special | r(msg ω) + Σ c_τ(y_τ − β_τ)(ω) = Σ c_τ y_τ(ω) since Σ c_τ bit_τ = r | holds | none |
| 4.11(d) lane theorem | n_K = L = 1 | e^(−g−1) + e^(−g)/2 = 0.868e^(−g) ≤ 0.9e^(−g); general 0.368 + 0.5 ≤ 0.9 | holds | §2.6 added to Needs |
| 4.11 Check multipliers | m = 1, L = 2 | tint = (1, ϖ), n = (0, 0); ϖ on lane 0 asks ϖ^(n+1) = 1 | holds | none |
| Conventions: signs and bits | v = 0, 1 | 1 − 2v = 1, −1; back(1) = 0, back(−1) = 1 | holds | none |
| Conventions: Fuel | Part VI §12 (filed) | C ≥ 10^6 + D ≥ 10^6 + 1 | the design's "C ≥ 1" true but weak | stated, Checks adjusted |
| Lean context | all six theorems, all definitions | no `variable` block; every binder in each signature; `#check @name` of all 15 declarations matches the README statements (hypotheses and conclusions) | holds | `public import` and `@[expose] public section`, so that the definitions are not private |

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartIX/Suggested.lean`, run from the content checkout, ended with exit code 0 and six warnings `declaration uses 'sorry'` (lines 73, 79, 87, 97, 122, 130), one for each theorem. There were no other messages.

The import header was taken from `#min_imports` (`Mathlib.Analysis.SpecialFunctions.Log.Basic`), and the file elaborates with it. It has no `set_option`, no sorry'd data and no `example`.

The `#check @name` comparison was run in a scratch copy with all 15 declarations. Each elaborated type agrees with its README statement. The one change it led to: under a bare `module` header the definitions elaborated as `private def`, so the file now uses `public import` and `@[expose] public section`, the form of the `Suggested.lean` files on main.

## Dependency check

```
depcheck: 92 roadmaps, 385 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 1b3a0e375dc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check sees the edges to Parts V–VIII (see "What the README could not support").

The full gate was also run on a throwaway shared clone of the content checkout with the folder placed under `TauCetiRoadmap/`. Its result on the final files:

```
gate PressureLawsAndTaggedPacketsPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

An earlier run reported `tex: line 311` for `Like_{0}`, which was then rewritten.

## Sources

No new source was fetched and `needs-references.toml` was not written.

The manuscript locators were checked in the cached extraction of OAI26RHE:

- Lemma 3.138 on page 276 (line 14097);
- 3.6.14 from page 278 (line 14181) to page 280;
- Definition 3.139 on page 278 (line 14213) and Definition 3.140 on page 279 (line 14235);
- 3.6.15 on page 280 (line 14304) and 3.6.16 on page 282 (line 14374).

The library text read is OAI26lib (Gate/Tokens.lean, lines 23–40 for Sound, 103–146 for the signed form, 201–238 for allowance, cost_forward, cost_back and Game.grow).

The References hold only the collection, manuscript and formal library. The statements I take to be new with it are those of §§1–11 as the filed Classification says: the realised triforms with widths, Allows, Correct and the correction theorem, allocations with the centre and window laws, nets of centres and the sharing theorem, the width potential and the payment theorem, the token predicate and the token lemma at 2, products of games and vocabularies, and the lane of the perturbation gate. The facts they use that the collection did not originate are elementary: log u ≤ u − 1, x + 1 ≤ e^x, integer parts and √k ≤ k. They are cited to the Mathlib declarations above. The finiteness of algebraic integers of bounded house enters only through PressureLawsAndTaggedPacketsPartVII 4.11(c), which cites Mathlib for it.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 Realised triforms | 1.1 | reworded (the signals x, y, t renamed x_0, x_1, x_2; the saving s renamed β) |
| §2 Allowances and the correction of one patch | 1.2 | reworded (the resolution p renamed ρ, the patch a renamed π) |
| §3 The correction theorem | 1.3 | reworded |
| §4 Allocations, precisions and centres | 2.4 | reworded; the definition of an allocation is stated for every triple s (it reads the same on shares) |
| §5 Nets of centres and the strong induction | 2.5 | reworded |
| §6 The width potential and the reserve | 2.6 | reworded; tokError: cited: PressureLawsAndTaggedPacketsPartV 4.8(c) (Part V's definition, not restated) |
| §7 Slots and soundness | 3.7 | reworded |
| §8 The token lemma | 3.8 | reworded |
| §9 Products of games and finite vocabularies | 3.9 | reworded (the element j of Ω renamed ω) |
| §10 Supplies, upshots and the pieces of a lane | 4.10 | reworded (tokens indexed by τ, the flag value h renamed i) |
| §11 The lane transaction | 4.11 | reworded (the flag t renamed special); "proved in the collection's Lean development" kept for (d) |

The filed citations of other parts follow their texts to the ids they now have, as in the accepted design:

- Part I "Notation and conventions" and "§8" are PressureLawsAndTaggedPackets Conventions, §2.9 and §2.10, at the head of its open pull request;
- Parts V–VIII §N are cited as k.N, the family's common numbering.

The accepted design and its triage corrected two pointers as plain slips: "Bound of Part VII (R5)" becomes PressureLawsAndTaggedPacketsPartVI 3.11(a), and "Part V §9" for tint becomes PressureLawsAndTaggedPacketsPartV 4.8(c). The end goal of "Why it matters for the library" opens the Summary, with the central line Re s = 1 as filed. No repair report exists, so no row is `corrected:`.

## Beyond the filed text

- The Checks of every section; the companion `Suggested.lean` with its 9 definitions and 6 theorems.
- The remark that a fuel constant is at least 10^6 + 1.
- The definition of an allocation for every triple s.
- The negative control for the reserve, and the sentence on counts 0 in 2.6(b)–(c) and 3.7(d).
- The needs items PressureLawsAndTaggedPacketsPartVI 2.7 (from the design) and those added here: PartV 2.3, 2.4 and 4.8 on 3.7; PartV 4.8 and PartVI 3.11, 3.12 on 1.3; PartVI 3.12 on 1.2 and 3.9; PartV 2.3 on 3.9; §2.6 on 4.11.
- From the design: the sentence that an embedding forces characteristic 0, the universe remark for products, and "a Witt vector" among what no section uses.

## Doubts about the filed text

- §11(d) has the status "proved in the collection's Lean development (GT/Perturb.lean:261)". This lane did not open Perturb.lean, since the worker's cache holds Tokens.lean only. The design review states that it read Perturb.lean at commit 25d68c0 and found no `sorry`, `admit` or `axiom`. Tokens.lean, which I read, has Game.grow (lines 221–238) with a closed term. The status stays as filed.
- No filed statement was found false, and no plain slip needed correcting beyond the pointers the accepted design already re-pointed.

## Not checked

- Ownership against open pull requests: checked with `roadmaps grep` over all 461 open roadmap pull requests at their heads and over main (by object). Their files were not read one by one.
- The pinned Tau Ceti was searched by the words above, not module by module; no Tau Ceti module is imported or needed.
