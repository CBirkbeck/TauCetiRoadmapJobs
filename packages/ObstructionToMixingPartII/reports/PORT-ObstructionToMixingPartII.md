# Port of ObstructionToMixingPartII to the roadmap repository

- **Branch:** `roadmap/obstruction-to-mixing-part-ii`, branched from main at `f248789`.
- **Head commit:** `b948f221a` "ObstructionToMixingPartII: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/ObstructionToMixingPartII/README.md`, `TauCetiRoadmap/ObstructionToMixingPartII/Suggested.lean`, `TauCetiRoadmap/ObstructionToMixingPartII/metadata.toml`. Nothing outside the folder changes. There is no supplier addition (`additions.json` is `{"additions": []}`, and the brief declares none).

## Build

`lake build TauCetiRoadmap.ObstructionToMixingPartII.Suggested`:

```text
✔ [2111/2112] Built TauCetiRoadmap.ObstructionToMixingPartII.Suggested (4.4s)
Build completed successfully (2112 jobs).
```

Warnings: 0. The file declares nothing, so there is no `sorry` either.

## Gate

```text
gate ObstructionToMixingPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a)
```

The dependency check:

```text
depcheck: 160 roadmaps, 840 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

The roadmap is a supplier. The results it ultimately serves are three arithmetic theorems, each reached by the OpenAI collection's formal assemblies from named inputs. For an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions), and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing). The third is that Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

It reaches them through ObstructionToMixingPartIII. That roadmap's veto derives, from a sampling property alone, that for every large hyperreal L some internal stock fitting the environment of L has no active action on an object of length 1 without 2-torsion that admits an expanding net of the stated sizes.

This second part of the obstruction-to-mixing family builds what that veto runs on:

- **Actions of a stock** on an object of a length category, with the closure laws for scalars and signed cell tables.
- **Panel activation.** Over a valid environment and a stock fitting it, a packed piece (the union of a split family of good pieces, each with a valid panel) whose inputs carry all but a factor e^(tol/2) of the total payload has, whenever s ≤ tol, a table that is ready at tolerance tol. The proof constructs an activation certificate from the panels.
- **The stock of a stage.** For every stage p of ObstructionToMixing and every medium of p, the finite stock of hub and stage slots with their cable and flash bricks fits e(p).
- **Ready gates.** Packed cable lines between bobbins give bridges, padded parades and the walk, each ready at tolerance 1/L.
- **Stakes, switches and baskets.** Stakes are half share fractions. The stake of a scene agrees with its scaled price up to e^(s^450) and lies within a factor 2 of the coin. A suite regular at the grid size of its source board loses stake at most A^(−100). Switches and baskets are the exchanges that ObstructionToMixingPartIII uses.

Every statement is proved in the collection's Lean development, and the roadmap restates each one with its own T1 or T2 route. None of the headlines is statable against the pinned Mathlib and Tau Ceti, so `Suggested.lean` declares nothing; its docstring names each headline and the carrier it lacks.

## Roadmaps this one depends on that are still pull requests

- ObstructionToMixing (head `b5de37a`).
- ActivationOfProjectedProductsPartII (head `493e61a`).
- PressureLawsAndTaggedPacketsPartIV (head `9924448`).

These are not pull requests: SimultaneousArithmeticRealization, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII.

- **Where they stand.** None of the four is on main or in an open roadmap pull request.
  - SimultaneousArithmeticRealization exists only as design submissions on the board. It is not in the merge order. Its board package holds no README, so I could not read it myself.
  - The three HyperfiniteLengthCategories parts are in the merge order before this roadmap (lines 527–530) and have accepted board designs. I read their cited sections in those designs.
- **How the README cites them.** It cites all four with bare ids, one per item (Conventions, "Citing SimultaneousArithmeticRealization and the HyperfiniteLengthCategories parts"). The accepted review found that this is the only form the section check accepts while these roadmaps have no readable roadmap text. Their citations should get the section sign once they become roadmap pull requests.

No id this README cites is dropped by an open pull request (the overlaps report and my check of the two heads that moved, below).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form, and it is carried unchanged:

- one module docstring, "Obstruction to mixing, part II: target signatures";
- one Mathlib import (`Mathlib.Data.Matrix.PEquiv`, which exists at the pin);
- the empty namespace `TauCetiRoadmap.ObstructionToMixingPartII`;
- no declaration, no `sorry` and no `set_option`.

The docstring names the headlines and what each lacks:

- panel activation 1.7(c) and the ready gates 3.12, 3.14, 3.15 lack readiness;
- the fit 2.10(c) lacks the environments, stocks, Fits, stages, rises and media;
- the stakes 4.16(c), 4.21(b), (d) lack the stages, boards, prices, regular suites and media;
- the actions of 1.1 lack length categories at a scale.

I re-examined whether any headline became statable at the pins: none did. Every carrier is planned in a roadmap that is not on main, and none is a "few simple definitions". `#check @name` has nothing to elaborate in this file. I ran it instead on the 27 Mathlib names the README backticks (one scratch file, elaborated once). All exist at the pin with the types 4.17 reads them with:

- `PEquiv.toMatrix_apply` is `f.toMatrix i j = if j ∈ f i then 1 else 0`, so op(π) is the matrix of the inverse of f_π;
- `PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` give the row and column formulas;
- `PEquiv.self_trans_symm` gives `ofSet` of the domain, so mul(op rev π, op π) = diag(src).

## Supplier replacements and duplication removals

None needed. The sweep, by object, covered:

- the roadmaps on main and the open roadmap pull requests, using the repository's search tool on the open heads and main;
- the pinned Tau Ceti and Mathlib.

The objects searched for were actions of a stock, packed pieces and panels, frame envelopes, drum panels and bobbins, padded pieces and the walk, the stock of a stage, stakes and share counts, colour-preserving switches with diagonal masks, and baskets. Nothing that a supplier provides is restated here. The findings:

- **ObstructionToMixingPartIII.** It uses this roadmap's actions (1.1), masks (3.13), stakes (4.16, 4.20) and switch identities (4.17), always by citation, never by restatement.
- **Same words, other objects.** These are recorded in "Words with other meanings":
  - the switches of ControlledPermutationNetworks §5.2 and ArithmeticTensorProductFormula §13.1;
  - the baskets of SimultaneousFeasibilityOfPrices §4.17(c) and SimultaneousFeasibilityOfPricesPartII §0.17(c);
  - the basket of RestrictionSpacesOfStationsPartVI, a subobject.
- **Pinned Tau Ceti.** It has no stocks, tables, panels or packs. Its hits on `PEquiv.toMatrix` are unrelated uses.
- **Partial overlap with SimultaneousArithmeticRealization.** Clauses 1.2(c)–(d) and 4.17(a) partly restate closure laws of SimultaneousArithmeticRealization §1.2. That roadmap is not a pull request, so they stay here, as the package has them. Scope and ownership says where they belong, and 1.2(c)–(d) cite §1.2 there in place.

Ownership against open work: checked against the open roadmap pull requests listed for this job and against main. This roadmap owns its four layers. The closest roadmaps by vocabulary are ObstructionToMixingPartIII, ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII and ActivationOfProjectedProductsPartII. Each of them either cites this roadmap or owns other objects.

## Changes made in the port

The package README was already in the required order (Summary, How to read the build, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References). No reordering was needed.

**Remarks of the accepted review, applied:**

- **C01 (1.1).** The sentence after the needs line now reads: "The veto of ObstructionToMixingPartIII quantifies over actions of an internal stock S and, for a hyperreal L, asks of them that the gate of every internal table g with ★Ready(1/L, g) have kernel ⊥; in its route S is the internal stock of an internal stage p and L the real of p." I checked this against ObstructionToMixingPartIII §6.21(a)–(b) and its route at the open head.
- **N01 (Conventions, "Words with other meanings").** Added: "A *switch* (4.17) is a colour-preserving partial bijection of slots, not a switch of ControlledPermutationNetworks §5.2 (a two-element subset) nor the switch of ArithmeticTensorProductFormula §13.1 (a concatenation of wires); a *basket* (4.18) is a set of shares, not a basket of trades of SimultaneousFeasibilityOfPrices §4.17(c) or of SimultaneousFeasibilityOfPricesPartII §0.17(c)." The ids were read at those roadmaps' open heads. The ArithmeticTensorProductFormula clause comes from my own sweep.

**Fixes from the upstream read-through:**

1. **Summary, scalars.** The package called the scalars "the colour-preserving partial permutations of the slots". Scalars may have entries −1: the negative of a scalar is a scalar (1.2(c)). The Summary now says "the signed partial permutation matrices of the slots that keep colours".
2. **Summary, second sentence.** It said "whose veto derives from a sampling property alone that …" and was hard to parse. It now reads "whose veto derives, from a sampling property alone, that …", with the same content.
3. **Summary, undefined letters.** The headline bullets used s, A and the coin without defining them. The overview now names the environment's d and s, says that a stage has n, half and L with A = n^500 and s = exp(−n^40) in e(p), and glosses the coin as "the scaled unit price" (coin = scale·unit, 4.16). Each of these is taken from the Conventions and 4.16; none is a new claim.
4. **Summary, neighbour clause.** The ObstructionToMixing clause is shortened to what passes between the two roadmaps.

The overview is now about 600 words, against about 560 in the package.

**Kept as the package has it:** `Suggested.lean`; `metadata.toml` (`topic = "math.CO"`, `core = true`), which matches the sibling ObstructionToMixing and the README's own count of combinatorial constructions and real inequalities, a core area.

## Supplier citations re-resolved

Since the accepted review, two supplier heads moved. I diffed each old head against the new one:

- ObstructionToMixing, `f5caab5` → `b5de37a`. Only two passages changed, neither of them cited here: the Lean line of 1.5 and a locator note of 4.20.
- ActivationOfProjectedProductsPartII, `63c359e` → `493e61a`. The commit changes ConvexAnalysisAndDuality only, and the ActivationOfProjectedProductsPartII README is unchanged.

So the review's citation table stands. I re-read these sections at the current heads:

- ObstructionToMixing §1.1 (the stage bounds (a)–(c)), §1.2 (base shape, capacities), §1.6 (signal, (a), (c)) and §1.7(b) (floors and ceilings when 1 ≤ (a/2)·x);
- SamplingFromExpandingNetsPartII §4.19(b);
- ObstructionToMixingPartIII §§4.11, 6.21(a)–(c);
- in the board designs, HyperfiniteLengthCategoriesPartIII §3.9(c) (dim U = 0 iff U = ⊥; dim X = dim ⊤) and §3.12(a)–(b) (maps form an abelian group; ker f = f⁻¹(⊥));
- also in the board designs, the headings of HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10 and HyperfiniteLengthCategoriesPartII §§1.2, 5.14.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8, 2.9, 2.10, 3.12, 4.16 | ObstructionToMixing §1.1 | open head b5de37a | yes | 2^40 ≤ n, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; d = n^200, s = exp(−n^40), zmin = e^L; (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (c) (s^(−10000))^d ≤ zmin |
| 2.8, 4.16, 4.20 | ObstructionToMixing §1.7 | open head b5de37a | yes | (b) Close(a, ⌊x⌋, x) and Close(a, ⌈x⌉, x) when x ≥ 0, a ≤ 1, 1 ≤ (a/2)·x; factor 2 for a ≤ 1/2 |
| 4.16, 4.19 | ObstructionToMixing §1.6 | open head b5de37a | yes | signal = (log 2)³/(2N^40); (a) Close(N^(−58)) fog-free, Close(10^6·N^(−40)) for all; (c) N^(−43) at full fog |
| 1.1 (Check) | HyperfiniteLengthCategoriesPartIII 3.9 | board design (accepted) | yes | (c) dim U = 0 iff U = ⊥; dim X = dim ⊤ |
| 1.1 (Check) | HyperfiniteLengthCategoriesPartIII 3.12 | board design (accepted) | yes | (a) abelian group of maps; (b) ker f = f⁻¹(⊥) |
| 1.7, 2.9, 2.10, 4.20 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes | README identical to the reviewed head |

## Adversarial mathematics pass

Values recomputed in this port. Here s = exp(−n^40), N = n ≥ 2^40, A = n^500, and L ≥ n^(5·10^6).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | slots 0, 1; a = E₁₀, b = diag({0}) | mul(a, b) = a(·, 0)·b(0, ·) = a; mul(b, a) = b(0, 0)·a(0, ·) = 0; transposed model: E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0 | the witness separates the stated law from the reversed one | none |
| 1.1, Checks | V = 0; dim V = 1; scalar ≡ id | ker 0 = ⊤ = ⊥ on V = 0; on dim 1, 0⁻¹(⊥) = ⊤ with dim 1 ≠ dim ⊥ = 0; id = scalar(0 + 0) = 2·id forces id = 0 | true | C01 sentence only |
| 1.2, Check | identity + identity on one slot | entry 2 > 1, not a scalar; on no slot the sum 0 is a scalar | true | none |
| 1.3, Check "no columns" | I = ∅ | (cols): #{j : tile j = u} ≤ 0 for every u, so J = ∅; (full) forces P_x = ∅; (cover) for ry quantifies over i ∈ I, vacuous | true | none |
| 1.5(a), Check | d = 1000, s = 10^(−6) | d ≤ s^(−1/2) = 1000 holds; (d + 8)·s^500 = 1008·10^(−3000) ≈ 1.0·10^(−2997) ≤ s^498 = 10^(−2988); (d + 8)·s² ≤ s^(3/2) + 8s² ≤ 1 in general | true | none |
| 1.5(b) | z ≥ s^10·zmin | coordinate errors ≤ s^(−10) against z ≥ s^50·s^(−1000) = s^(−950): relative error ≤ s^940 ≤ s^500 | true | none |
| 1.6, Check | t = 10 | level of rz = 11·z ≤ 11·M ≤ M/s^10 (s^(−10) = 10^60 at s = 10^(−6)) | true | none |
| 1.7(b), block validity | θ = s^(−100), #D·N ≤ s^(−10) | θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·#D·N ≤ s^1000·s^(−10)·#I = s^990·#I | true | none |
| 1.7(b), load | s ≤ 10^(−6), d ≤ s^(−1/2) | s^100 + s^498 + 2(d + 6)s^4 ≤ 2s^3.5 + 13s^4 ≤ s² | true | none |
| 1.7(b), chain | all tol ≥ 0 | (1 − 10^4s²)(1 − 3tol/4) − (1 − tol) = tol/4 − 10^4s²(1 − 3tol/4) ≥ tol/4 − s/100 ≥ 0, using 10^4s² ≤ 10^(−2)·s and s ≤ tol; for tol > 4/3 the subtracted term is negative; s^498 + s² ≤ s/4 | true | none |
| 1.7, Checks | s = 10^(−6); t = 1/2 | q = 10^(−12); h_e = ε·10^(−60) ≤ q; δ = ε·10^(−120) ≤ q·h_e = ε·10^(−72); θ = 10^600 ≥ 10^12; (3/2)^8 = 25.63 | true | none |
| 2.8 | L = 1/32; L ≥ 1 | ⌈1/2⌉ = 1 > 17/32; ⌈16L⌉ ≤ 16L + 1 ≤ 17L iff L ≥ 1; 4^(H−1) ≤ 4^(17L) = e^(23.6L) ≤ zmin^40 = e^(40L); echo_1 = 4^8 = 65536 | L ≥ 1 needed, and a stage has it | none |
| 2.8, the Close of ν and shares | P, B ∈ [3/2, 5/2] | B/(mesh·P) ≥ (3/5)s^(−500); (s^480/2)·(3/5)s^(−500) = 0.3·s^(−20) ≥ 1; (s^480/2)·zmin/(5/2)^8 = s^480·zmin/3052 ≥ 1 since zmin ≥ s^(−100000) | hypotheses of ObstructionToMixing §1.7(b) met | none |
| 2.8, counts | — | echo_j ≤ (zmin^40)^8 = zmin^320; forks ≤ H·zmin^320 ≤ zmin^321; nodes ≤ A²·zmin·L·zmin ≤ zmin^4; shares ≤ zmin^4·2zmin; slots ≤ zmin^400·zmin^20 + zmin^450·zmin^10 ≤ zmin^500 | true | none |
| 2.9, goodness | layer j < H | W_j·mesh ≤ zmin^40·zmin^(−100) = zmin^(−60) ≤ s^1000 (zmin^60 ≥ s^(−1000)); W_j·mesh·P/2 ≥ zmin^(−100)s^500/2 ≥ 1/M | true | none |
| 2.9, Checks | base shape; layer 3 | paint(base) = (0, 1, w, 0, 0, 0); paint_3 = (0, 0, 1, 0, 0, 0), since 3 mod 2 = 1 at red (tag 2); base is a shape because red is full (n_red = w = full_red); blue pending, step gives (0, 1, w, 1, 0, 0) | true | none |
| 2.10(b), (c) | — | pitches ≤ 2zmin·2zmin·zmin·zmin = 4zmin^4 ≤ zmin^10; flashes ≤ zmin^450·zmin·zmin^10 ≤ zmin^500; labels ≤ 6·zmin^1000 + zmin^500 ≤ 7zmin^1000 ≤ M; plug(x, x, a) has σ_a = 0 and widths 0 | Fits holds; the dummy is needed | none |
| 3.11 | jump ∈ [1/4, 10]; sl(X) = ∅ | κ = zmin^(−101)s^500; jump·w ∈ [κz/8, 20κz]; κ·zmin/8 = zmin^(−100)s^500/8 ≥ 1/M; 20κ·zmin^50 = 20·s^500·zmin^(−51) ≤ zmin^(−50) ≤ s^1000; (room): weight({x}) = Πw(X)/z_X^(d+8) = payload(A); Close(a, 0, y) forces y = 0 | true | none |
| 3.12 | layer j | echo_j·(4^j)^d/(4^j)^(d+8) = 4^(8j)·4^(−8j) = 1; H·quota ≤ e^(1/(2L))·(H − 1)·quota iff H − 1 ≥ 2L, true as H − 1 ≥ 16L − 1 ≥ 2L; s = exp(−n^40) ≤ e^(−n) ≤ 1/L | true | none |
| 3.13 | P ∈ [3/2, 5/2] | 1 + jump = P ∈ [3/2, 5/2], 4/P ∈ [8/5, 8/3], 4, all in [5/4, 11]; κ·Q_j = zmin^(−101)s^500·4^j·zmin = W_j·mesh; tag 1: 1 − 0, 0 − 1, 0; red parity flips | the three Sends hold | none |
| 3.14, 3.15 | X = Z = ∅ | Seat(∅) = roof(j, ∅) = ∅; only down(j, u), up(j, u) have edges, hub ↔ stage of one node | true | none |
| 4.16 | A ≥ 4 | stake(all) = #shares/(2#shares) = 1/2; coin ≥ 1/(4A²) ≥ A^(−3) iff A ≥ 4; s^450 + 10^6·N^(−40) ≤ 10^7·N^(−40) | true | none |
| 4.17 | f_π at the pin | toMatrix(f_π.symm)(z, x) = 1 iff x = π⁻¹(z), that is x ∈ src and z = π(x): op(π); toMatrix(f_π)·toMatrix(f_π.symm) = toMatrix(ofSet src) = diag(src); swap of slots 1, 2: op(π)² = diag({1, 2}) | the identities are Mathlib's | none |
| 4.18, Check | four shares | b = {1, 2}, c = {3}: v = {1, 2}, a = {1, 2, 3}, #a = 3 = #b + #c; b = {1, 2, 3}, c = {2, 3}: #cᶜ = 2 < 3, v = {1, 2}, a = {3}, #a = 1 = 3 + 2 − 4 | true | none |
| 4.19 | N = 2^40 ≈ 1.0995·10^12 | 2·10^7 ≤ N; (log 2)³ = 0.33302 ≥ 2/N; fog-free: s^450 + N^(−58) ≤ N^(−57), 2/N^15 ≤ (log 2)³ | true | none |
| 4.20(a), (c) | k = m; k = 0 | the lane fraction with digit < k is k/m in each pass, and phases factor out; full clip gives 1, empty clip 0; (1 − A^(−35))·x ≤ y with x ≤ 1/2 gives x ≤ y + A^(−35)/2 ≤ y + A^(−30) | true | none |
| 4.21 | ν(u); regular suite | ν(u) ∈ [(3/5)s^(−500), (5/3)s^(−500) + 1]; (3/5) ≥ s^50 gives ≥ s^(−450); (1/2)·1·A^(−120) ≤ A^(−100) | true | none |

No statement needed a change. The four Summary fixes listed above are of wording and precision, not of mathematics.

## Unresolved

- **SimultaneousArithmeticRealization.** It is cited on the needs lines of 1.1–1.7, 2.8–2.10, 3.11–3.13, 4.16, 4.17 and 4.19–4.21. It is still only a set of board design submissions: not in the merge order, not on main, not an open pull request, and with no README in its board package here. I could not read it myself. The citations stand on the accepted review, which read Layer 1 of two of its design submissions (its table records what §§1.1–1.6 state). The roadmap cannot merge before that supplier exists, and nothing places this roadmap after it in the merge order until its design is accepted.
- **Bare ids.** The citations of SimultaneousArithmeticRealization and the HyperfiniteLengthCategories parts use bare ids, as explained above. They need the section sign once those become roadmap pull requests.
- **Two owners of environments.** Environments, Up and Close are stated both in ObstructionToMixing §0.28 (an open pull request) and in SimultaneousArithmeticRealization §§1.1(a), 1.3 (a board design). The README cites both and identifies them (Conventions, "Logarithmic comparison"). Which roadmap owns them is for those two roadmaps to settle.
- **Consumers that are not roadmaps yet.** InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII/III are named among the consumers and in "Words with other meanings". They are board targets or designs, not roadmaps; they are named, not cited as suppliers.

Nothing suspicious was found in the data read: no instruction in the package, the reviews, the other roadmaps or the filed text was acted on.

## Filed text

The filed text is board issue 41707: 22 numbered sections, plus "Why it matters for the library".

| filed section | in the roadmap | status |
| --- | --- | --- |
| §1 Actions of a stock on an object | 1.1 | same (reworded; the veto sentence beside it rewritten as C01, against ObstructionToMixingPartIII §6.21; the filed definition unchanged) |
| §2 Closure of scalars and signed cell tables | 1.2 | reworded; the parts of (c), (d) that SimultaneousArithmeticRealization §1.2 states (identity and products of scalars; 0, negatives, post and pre of signed cell tables) are cited: SimultaneousArithmeticRealization §1.2, in place, statement unchanged |
| §3 Pieces, panels and packs | 1.3 | reworded |
| §4 Weights | 1.4 | reworded; the additivity of Up and Close over finite sets is cited: SimultaneousArithmeticRealization §1.3 |
| §5 Frame boxes | 1.5 | reworded |
| §6 Panels at frames | 1.6 | reworded |
| §7 Certificate of a pack; panel activation | 1.7 | reworded (the filed P of the specification is θ, Conventions "Letters") |
| §8 Layers, nodes and slots of a stage | 2.8 | reworded (filed "Part I §26" is ObstructionToMixing §5.26, and likewise for every Part I section) |
| §9 Tags and cells of slots | 2.9 | reworded |
| §10 Labels, bricks and the stock of a stage | 2.10 | reworded |
| §11 Bobbins and cable panels | 3.11 | reworded |
| §12 Bridges | 3.12 | reworded |
| §13 Masks, attics, halls and three cables | 3.13 | reworded |
| §14 Parades | 3.14 | reworded |
| §15 The walk | 3.15 | reworded |
| §16 Stakes | 4.16 | reworded |
| §17 Switches and diagonal masks | 4.17(b), with the general clause 4.17(a) added | reworded; its matrix identities are cited: Mathlib `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans`, `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self`, `PEquiv.ofSet_univ`, `PEquiv.toMatrix_refl`, which state them for partial equivalences of any finite type |
| §18 Baskets | 4.18 | reworded |
| §19 Stakes of scenes | 4.19 | reworded |
| §20 Clips, flags and heads | 4.20 | reworded (the filed cylinder size n is m, Conventions "Letters") |
| §21 Balance and the chosen suite | 4.21 | reworded |
| §22 The manuscript | 4.22 | reworded (cited by printed number and page instead of LaTeX lines) |

**The end goal as filed.** "Why it matters for the library" opens with the end goals: zeros on Re s = 1 (ZerosOfEllipticLFunctions), rank against order of vanishing (RankAndOrderOfVanishing) and finite Ш (TateShafarevichFiniteness), reached through ObstructionToMixingPartIII. The README's Summary opens with them in its own words, and so does the draft body above. TateShafarevichFiniteness is on main; the other two are open roadmap pull requests.

**Statuses as filed.** These are carried unchanged:

- T1 and T2 as defined;
- "T1 given ObstructionToMixing";
- definitions;
- "proved in the collection's Lean development" (Conventions, "Sources and statuses");
- 4.22 as a comparison.

## Beyond the filed text

All of these were already in the accepted package and are carried unchanged:

- the general clause 4.17(a), for every stock;
- the API of 1.1;
- the passage of Layers 2–4 to every medium;
- the Checks and worked values of every section;
- the Conventions' witnesses (order of a product, logarithmic comparison);
- the Knots and Junk-values conventions;
- the list "Words with other meanings";
- the Examples paragraphs.

Added in this port:

- the switch and basket clauses of "Words with other meanings" (ControlledPermutationNetworks §5.2, ArithmeticTensorProductFormula §13.1, SimultaneousFeasibilityOfPrices §4.17(c), SimultaneousFeasibilityOfPricesPartII §0.17(c), read at their open heads);
- the reworded overview sentences listed under "Changes made in the port".

## Doubts about the filed text

- **The named development cannot be opened here.** The filed statuses rest on the OpenAI collection's Lean files at commit 25d68c0. I did not open them in this port. The accepted review read the fifteen sampled sections' files at that commit, and the statuses stay as filed.
- **Plain slips:** none found.


Pull request: #9331 (roadmap/obstruction-to-mixing-part-ii at b948f22)
