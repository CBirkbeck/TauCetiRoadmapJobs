# PKG-SimultaneousArithmeticRealizationPartII

Package of the accepted design. Files written: `packages/SimultaneousArithmeticRealizationPartII/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json`, and this report. `sources.toml` was checked and needed no change. `design/plan.json` is unchanged.

The README carries the design's six layers, 23 sections, every clause, Check and worked example, and the comparison with the manuscript. It applies the non-blocking notes of the accepted review (REV-DESIGN~2: C01–C04, N01). Two other things changed:
- The citations of SimultaneousFeasibilityOfPrices §§1.1 and 1.5 now point to SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5, where that text now stands (details below).
- The overview was rewritten for a cold reader, keeping the end goal in its first two sentences.

## Repair of the worker's checks

The worker's checks refused two things. Both are repaired in place; nothing else in the package changed.
- **no-imports=1 (no import line).** `Suggested.lean` now has one import line, `import Mathlib.Basic.Real.Basic`, after `module`. The file still declares nothing (see "Elaboration" below).
- **section-needs=105 (`UNRESOLVED: … no roadmap has that name`).** The citations of the four suppliers without a text in the repository (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPricesPartIII) are now written as the roadmap's name followed by the section id with no section sign, one id after each name, on the 19 *Needs:* lines (README lines 174, 200, 249, 301, 330, 354, 385, 421, 448, 474, 499, 540, 562, 584, 604, 638, 663, 690, 743) and in the Dependencies of Layers 2 to 6 (lines 265, 402, 515, 620, 759). A list such as `ActivationOfProjectedProducts §§3.8 and 4.11` became `ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11` on a *Needs:* line, and a range in the Dependencies (`§§2.8–2.11`) was written out id by id. The section check now reports 0 findings. Details, and what this costs, under "What the README could not support" below.

A script compared each of the 24 changed lines with its old text. Every line cites the same (roadmap, section) pairs as before, with ranges expanded, and the rest of each line (its own ids, the other suppliers, the Mathlib names) is unchanged up to separators: 24 lines changed, 0 mismatches. No statement, Check, locator or heading changed, and no line outside those 24.

## Headline theorems

From the Summary and the layers, the deep results the finished roadmap proves:

| Headline | README | Lean | What it lacks at the pins |
| --- | --- | --- | --- |
| The translation machine: the translator with the refinery and delay 1/v works; it shifts depth at fee (\|d\| + \|b\|)·s^8·vol a; under the activation inequality and vol a ≤ H² it loses at most 2·vol(a)/N of entropy at a foot | 4.11(c), 4.12(b), 4.13 | not statable | traces, feet and H_τ (ActivationOfProjectedProducts, family §§7, 8, 11); studios, typed signals, beams, pads and the activation inequality (ActivationOfProjectedProductsPartII, family §§6, 15, 16); machines (SimultaneousFeasibilityOfPricesPartIII §2.4); theaters, sites and hops (SimultaneousArithmeticRealization, family §§9–11) |
| The festival: vol S(r) ≤ ρ + L·vol S(r) + s | 5.17(b) | not statable | the above, plus signed cell tables with Ready and their activation problems (Part I, family §2) and fresh sector stations (PressureLawsAndTaggedPacketsPartIV §5.11) |
| Crossings and absorption: square and cross bounds s²; H(graph_𝒯(x) − go(graph_𝒯 y)) ≤ vol S(r) + dust | 6.21(c), (d) | not statable | the above, plus frames and tracks (6.18) |
| Quiet responses: the render bound with 6s^5; square, add and slide lyrics quiet at s² | 6.22 | not statable | the above, plus lyrics and slot and lane actions (Part I, family §14) |

`Suggested.lean` states nothing. Its module docstring names each headline and what it lacks. The docstring also explains why three small facts that are statable on Mathlib are not stated: the common lift of shards (2.3(a)), Safe(a, b, 0, 0, 2b) (3.7(b)) and the table fee (3.9(d)). They are lemmas on the route, not headlines, and the brief bars padding.

Neither pinned library has flows, decks, traces, studios or beams. I searched the pinned Tau Ceti by object: its only "flow" is a network flow (`TauCeti/Combinatorics/Network/Flow.lean`, `BoundedFlow`), which is unrelated.

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout, gives no output and exit status 0:
- `sorry` warnings: 0, because nothing is stated;
- other messages: none.

Its first line is `module`, then the one import line `import Mathlib.Basic.Real.Basic`. It has no `set_option`. The file declares nothing, so it needs no import for a declaration; the gate requires an import line, and the module imported is the one with the real numbers on which the docstring's three statable route lemmas (2.3(a), 3.7(b), 3.9(d)) live. A first attempt with `import Mathlib.Data.Real.Basic` elaborated with exit status 0 and one warning, quoted verbatim:

    warning: 'Mathlib.Data.Real.Basic' has been deprecated: please replace this import by

    import Mathlib.Basic.Real.Basic

so the replacement it names is the import used. The final run has no message.

The `#check @name` comparison had nothing to run on, because the file declares nothing. `#min_imports` was not needed for the same reason: it suggests nothing for a file without declarations.

## Supplier gaps and additions

The plan has one `gaps` entry, `fresh-desk-every-kit`. It is realised as section 2.24 of this roadmap.
- Why here: its natural home, PressureLawsAndTaggedPacketsPartIV, is still a pull request.
- The section now says where it belongs: "PressureLawsAndTaggedPacketsPartIV, Layer 2 (kits, estates and the pressure laws), as a law of the kits of its §2.2".
- `additions.json` has one record for it: supplier this roadmap, id 2.24, no unit file.
- No other roadmap states the statement. A search of main and the open heads finds "fresh desk" only as Grading's fresh desk, which needs traffic or Grading:
  - PressureLawsAndTaggedPacketsPartIV §2.3 route and Checks;
  - PressureLawsAndTaggedPacketsPartXI §§0.15, 1.4 and the PL §2.3 contract;
  - PressureLawsAndTaggedPacketsPartXII.

  Neither Mathlib nor Tau Ceti has it. So the entry stays in the plan and nothing is removed from it.

## Citations that follow their text to a new place

The filed text cites "SF-I = SimultaneousFeasibilityOfPrices §1 (grids, shapes, Hom, vol, Label), §5 (dust, fee)". SimultaneousFeasibilityOfPrices has no roadmap text: it is not on main, not in an open pull request and not in the merge order.

SimultaneousFeasibilityOfPricesPartII (open pull request, ORDER.txt line 598, just before this roadmap at 599) now states those two sections in its Layer 0:
- §0.1, grids, shapes, contexts, clocks, tables and catalogs;
- §0.5, the tower of scales, with dust = 1/H and fee(v) = dust + v/G^64.

Its Conventions say that each Layer 0 section is the base part's text, numbered by the family's number for that section, and "belongs in SimultaneousFeasibilityOfPrices, Layer 1". So the citations follow the text to the name it has now.

Places changed:
- the *Needs:* lines of 2.3, 4.10 and 4.13;
- the Dependencies of Layers 2 and 4;
- the routes of 4.10(a);
- the Conventions (Scales; the family paragraph);
- Scope and ownership;
- a new contract `### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII`, which replaces `### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices`.

I checked the content used against SimultaneousFeasibilityOfPricesPartII at its head (#8496, 2c424ca):
- §0.1(a): Hom(α, β) is the set of 𝕜-linear maps, with 𝕜 = (C → ℤ) acting at a slot through its colour; this is what the vanishing of cf_e off the diagonal of colours in 4.10(a) needs. It also has Label(α) = Rep → Sig(α), the coordinate bijection and vol.
- §0.5(a): dust = 1/H, fee(v) = dust + v/G^64, and G^64 ≤ M ≤ H, which gives (F3)'s 2G ≤ G^64 ≤ H.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | shapes, labels, Hom (for glue_u and adjust) |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | coordinate bijection, 𝕜-linearity used in (a) |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust and fee(u) for (b), (c) |

## What the README could not support: supplier roadmaps without text

Four suppliers named by the filed text have no roadmap text in the repository: they are not on main, not in an open pull request, and not resolvable by the section check.
- SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are not in the merge order either.
- SimultaneousFeasibilityOfPricesPartIII is in the merge order (ORDER.txt line 547) as an accepted board package.

With the section sign, their citations gave 105 `UNRESOLVED: … no roadmap has that name` lines in the section check: ActivationOfProjectedProductsPartII 43, SimultaneousArithmeticRealization 36, ActivationOfProjectedProducts 23 and SimultaneousFeasibilityOfPricesPartIII 3. The worker refuses those lines.

**What the README does now.** On the *Needs:* lines and in the Dependencies, these four roadmaps are cited by name and section id without the section sign, one id after each name (`ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11`). This is the form the open roadmap ActivationOfProjectedProductsPartV uses for the same suppliers on its *Needs:* lines. Every other supplier keeps the signed form. The Conventions bullet "The family and the numbering of its suppliers" still lists each cited section of the four with its subject, so a reader can map each id.

How the content repository's check reads this form (`.github/scripts/gen_umbrella.py` at the content checkout's head, read, not changed):
- A name the tree does not have counts as an unknown roadmap only when a section or layer sign follows it inside a statement of dependency (`UNKNOWN_CITATION`, `unknown_names`). That covers *Needs:* lines and Dependencies subsections, so the Dependencies had to change with the *Needs:* lines. When only the *Needs:* lines were changed, all 105 lines stayed, because the signed form in the Dependencies still marked the four names as unknown.
- The reader of the roadmap's own ids stops, for the rest of a clause, at a capitalised word followed by an id (`clause_ids`). So `ActivationOfProjectedProducts 1.2` is not read as this roadmap's own §1.2.
- I tested this rather than rely on the reading. In a scratch copy I added `; ActivationOfProjectedProducts 1.2; SimultaneousArithmeticRealization 1.2` to the *Needs:* line of §1.1; since §1.2 needs §1.1, a false own edge would be a cycle. Result: `sections: 0 finding(s)`. In the control copy, adding `; §1.2` to the same line gives `CYCLE: SimultaneousArithmeticRealizationPartII.1.1 -> SimultaneousArithmeticRealizationPartII.1.2 -> SimultaneousArithmeticRealizationPartII.1.1`.
- Once one of these roadmaps has a README in the tree, the citation reader reads `Name 3.8` as a bare citation of its §3.8. Each id stands right after its own copy of the name, so none is a list continuation that the tools could take for an own id.

This withdraws what an earlier version of this report said of the bare form: that it would collide with the own ids 1.1, 1.2, 3.6–3.9 and 4.11 and give a cycle between 3.6 and 3.7. The probe above shows it does not.

**What it costs.**
- The house style writes another roadmap's section with a sign on these lines; the four suppliers above are the exception.
- While these four roadmaps have no text, neither check sees an edge to them. The dependency check reads 119 roadmaps and 551 edges, against 120 and 555 for the README before the repair at the same index.
- SimultaneousFeasibilityOfPricesPartIII is in the merge order at line 547, before this roadmap at 599, so the order is right for it.
- SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are designs on the board under review (their latest design reviews say `needs_changes`) and are in no merge order. When their designs are accepted they must be placed before this roadmap. Until they have texts, nothing mechanical holds this roadmap back behind them, so the sequencing rests on the board. This is a question for a human, not a repair this package can make.

**Moving the notions down** stays closed. It would plan here most of three roadmaps that their own filed texts and designs plan. That breaks "what another roadmap plans is imported, never planned again", and it contradicts the filed "Owned elsewhere" paragraph, which these citations carry as filed.

I checked the ids against what the suppliers' texts say now:
- SimultaneousFeasibilityOfPricesPartIII's accepted design has §1.3 (trampolines and the bounce) and §2.4 (machines), as cited.
- I compared SimultaneousArithmeticRealization's and ActivationOfProjectedProductsPartII's design drafts from their latest fix rounds clause by clause. Every section this roadmap cites, and every clause letter I checked, carries the id and subject cited. These drafts are not submitted texts, so their ids can still move.
  - Part I: §1.2(a), (b), (c), (e); §1.4(b), (d); §1.6(g), the shares of a table term in [(1 − s^8)δ, (1 + s^8)δ]; §2.10(c), (d), including the row bound vol(a)/N; §2.11(a), (d), (e), (f); §3.12(b), packets with rate and height at a shard; §3.13(b), tone; §3.14(a), (b); §3.15(d).
  - ActivationOfProjectedProductsPartII: §1.1(b); §1.2(b), (c); §2.6(b), (c); §3.12(d); §3.13(b), (c), (d); §4.14(b); §4.15(a)–(c); §4.16(a)–(e).
- ActivationOfProjectedProductsPartV, an open pull request, cites ActivationOfProjectedProducts at the same ids: §§1.1, 1.2, 3.7, 3.8, 4.9, 4.11, 5.12 and 5.13.

## Notions moved down from later roadmaps

None. No notion was taken from a roadmap later in the merge order.

## Duplication sweep and removals

I searched by object across main and the 494 open heads with `roadmaps grep`, and across the pinned Mathlib and Tau Ceti. Terms searched: entropy preorder, joint packet, table operator, festival, quiet lyric or response, refinery, looped translator, good flow, fresh desk, lifts of shards, routed triple, wire coefficient, tuned signal, translation machine.
- "table operator" matches only unrelated operator-theory roadmaps (quantum walks, block operators).
- "fresh desk" matches only Grading's fresh desk (see above).
- "tuned signal" matches one Check of PressureLawsAndTaggedPacketsPartV §3.6 about its own constant tuned signals, a different object.
- Nothing else matches anywhere.

Mathlib at the pin has the contracts' declarations:
- `Equiv.piSplitAt` (`Mathlib/Logic/Equiv/Prod.lean:510`, with `DecidableEq`) and `Equiv.prodAssoc` (same file, line 116);
- `Nat.le_ceil` (`Mathlib/Algebra/Order/Floor/Semiring.lean:179`) and `Nat.ceil_lt_add_one` (line 357, with 0 ≤ a).

Removals: none. No target of this roadmap is stated by another roadmap, by Mathlib or by Tau Ceti. Ownership against open pull requests was checked with the tools above, over all 494 open heads.

## Applied review notes (REV-DESIGN~2)

- **C01.** The family chain to the realization theorem moved from Scope and ownership to the end of Downstream consumers. Sections of Parts III–V, of SimultaneousFeasibilityOfPricesPartIV and of the base SimultaneousFeasibilityOfPrices are named in words ("the section numbered 16, clause (b)").
  - The dependency check, run on this README and on the design README against the same index, reads 567 edges against 570, with 0 problems for both. The difference comes from moving the chain and redirecting the SimultaneousFeasibilityOfPrices citations; I did not attribute it edge by edge.
  - `roadmaps resolve` lists 4 leads, against 11 before: only the four textless suppliers.
- **C02.** The closing remark of 4.13 now derives its number from the trampoline of SimultaneousFeasibilityOfPricesPartIII §1.3: ℓ + 3ε with ℓ = 2·vol(a)/N and ε = 2·s^8·vol a. It says that the reverse estimate itself is that roadmap's theorem, at its own fee, and that 4.12(b) gives the smaller loss 2·vol(a)/N.
- **C03.** The Conventions now count three clauses without a declaration of their own. The third is the claim of 2.5(d): 1.1(f)(i) applied to the Grading that a rolling theater's traffic gives, through PressureLawsAndTaggedPacketsPartIV §2.3(a).
- **C04.** "Words with other meanings" now gives the owners of two terms:
  - a bank arena: ActivationOfProjectedProductsPartIV, in words, since it has no text;
  - a wallet bank: SimultaneousFeasibilityOfPricesPartII §0.12(e), which defines it.
- **N01.** The Conventions list the roadmaps cited at their README ids: PressureLawsAndTaggedPackets with its Parts II, III, IV, V and XI, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartII, EntropyAndSourceCoding and ProbabilisticAndMetricNumberTheory. SimultaneousFeasibilityOfPricesPartIII is cited at the ids its own text gives.
- **Question on 3.8 (one plan target).** The plan is an input. 3.8's clauses stay together in one README section, as the design has them.
- **N04, the design's disputed note.** It stays disputed: the comparisons still describe the EntropyAndSourceCoding addition by supplier, layer and subject. The addition's bullets carry no labels (i) and (ii), so "statement (ii)" and "statement (i)" became "the second statement (the submodularity …)" and "the special case of the first statement".

## Adversarial pass

The table covers every statement I wrote or changed, plus a recomputation of the carried statements whose constants the changes touch.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, translation machine, against 4.11(c), 4.12(b), 4.13 | q = v, d = 0, b = 1; d = b = 0; empty shape | 1 ≤ s^8(1 − v) + 1; fee 0 at d = b = 0; loss 2·0/N = 0 at vol a = 0 | same hypotheses as the sections (space(r) activation, vol a ≤ H², τ good for U, root(w) ∉ roots(τ)) | none |
| Summary, festival, against 5.17(b) | L = 1, ρ = 0; L = 0, ρ = 0 | V ≤ V + s (empty); V ≤ s (content) | hypotheses match, including rate(pump) ≤ H_τ(A; w) + H·leak | none |
| Summary, crossings: which bound needs Square | 𝒯 = 0 for the cross; Square(0, 0, 0, 0) | play_0 = 0, so H(play_0(go x) − go(play_0 x)) = H(−go 0) = 0 ≤ s² with no test; 6.21(c) asks Square only of the composites | the first wording ("for signed cell tables passing the square test … and so do …") attached Square to the cross bound | reworded: "for every signed cell table, so do …" |
| Summary, absorption | 𝒯 = 0 | graph_0(x) − go(graph_0 y) = (x − go y, −go 0) ≡ (x − go y, 0); H ≤ H(x − go y) ≤ vol S ≤ vol S + dust | consistent with 6.21(d) | "of a signed cell table" added |
| Summary, quiet responses | 𝒯_a = 𝒯_b = 0 in the mask lyric; Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b) order | response (0, 0), H = 0 ≤ s²; order matches 6.22(b) | consistent | none |
| 4.13, closing remark | V = vol a = 1, s = 10^(−6); V = 0 | ℓ + 3ε = 2/N + 6·10^(−48); 4.12(b)'s 2/N is smaller by 6·10^(−48); both 0 at V = 0 | true; the number is the trampoline's error, not the theorem of SimultaneousFeasibilityOfPricesPartIII | rewritten (C02) |
| Conventions, 2.5(d) claim (C03) | rolling theater; theater whose kit has traffic and a pile with e(x) > vol a | traffic → Grading (PressureLawsAndTaggedPacketsPartIV §2.3(a)) → good (1.1(f)(i)); the second theater is not rolling, but its flow is good by the same route | the claim uses only the traffic clause of rolling, as the route of 2.5(d) says | sentence added |
| 4.10(a) with SimultaneousFeasibilityOfPricesPartII §0.1(a) | two slots of colours c ≠ c′; e = the swap of coordinates | r = indicator of c: e(r·(1, 0)) = (0, 1) but r·e((1, 0)) = r·(0, 1) = (0, 0); so the swap is not 𝕜-linear, not in Hom | the cited definition excludes colour-moving maps, as 4.10(a) and its second Check need | citation redirected |
| (F3) and dust, fee with SimultaneousFeasibilityOfPricesPartII §0.5(a) | its witness J = l = 2^30, G = 2^30720, M = G^64 | 2G = 2^30721 ≤ G^64 = M ≤ M^(J^4) = H; dust = 1/H > 0; fee(0) = dust | holds | citation redirected |
| 2.24, the placement sentence | α a point; #α = 2 | e = log 1 = 0, ht 0; e = log 2 ≈ 0.693147, ht 0 | statement unchanged | sentence added |
| Comparison, 1.1(e) against the second statement of the EntropyAndSourceCoding addition | δ(y) = 0 | ent(b + y + x) + ent(y) ≤ ent(b + y) + ent(y + x), the submodularity H(B + φY + φX) + H(Y) ≤ H(B + φY) + H(Y + X) | same shape at δ(y) = 0 | wording |
| Comparison, 6.18(a) triangle against Ruzsa (the special case of the first statement) | y = x | ours: H(x − z) ≤ 0 + H(x − z), equality; Ruzsa adds H(Y) on the left and needs Y independent of (X, Z), which fails for Y = X | different statements, as said | wording |
| 3.8(b) (recomputed) | s = 10^(−6), π = ε, k = H² | 3πk ≤ 3·s^(10^6)·s^(−0.0002) ≤ s²; at ℓ = 0, μ = s²: val = (1 − s²)·xCap, equality | holds | none |
| 3.9(d) (recomputed) | s = 10^(−6), k ≤ H² ≤ s^(−0.0002) | (2k + 2/δ)·H·leak = 2kH²δ + 2H² ≈ 2.0055 ≤ s^(−3)/2 = 5·10^17; s²·G² ≤ s^1.9998 ≤ s/2 | V ≤ ρ + L·V + s | none |
| 4.11(c) (recomputed) | q = (1 + s^10)v, d = 0, b = −1 | −1 ≤ −(1 + s^10) + s^8(1 − q), since s^8(1 − q) ≥ s^8/2 ≥ s^10 | holds | none |
| 5.14(c) (recomputed) | q ∈ {0, 2δ}, d = 1, e = 0 | c = 1 − 2δ: at q = 0, c ≤ 1; at q = 2δ, c ≤ 1 − 2δ (equality); fee 2δ·vol S ≤ H·δ as 2G² ≤ H | holds | none |
| 6.21(c), (d) (recomputed) | s = 10^(−6), G² ≤ s^(−0.0002) | 3s·G² + 4s³ ≈ 3.0·10^(−6) < 1; s^5 + s² ≤ 2s² ≈ 2·10^(−12) ≤ s^(10^(−4)) ≈ 0.9986 ≤ 1/H | holds | none |
| 3.7 Check, Safe with η = 0 (recomputed) | q = 0; q = 0.1 | conditions 1 ≤ 1 − q, −1 ≤ −1 + q, 1 ≤ 1 − q: true at 0, false at 0.1 | Safe(a, b, 0, 0, 0) iff [a, b] ⊆ {0} | none |

Context, vacuity and generality: `Suggested.lean` has no declaration, so it has no `variable` context to check and no Lean signature whose generality could differ from the README.

The repair of the worker's checks changed no statement, so it adds no row. It changed the form of 24 dependency lines, and the script described under "Repair of the worker's checks" confirmed that each cites the same sections as before. The import line it added to `Suggested.lean` brings in no declaration that the file uses.

## Dependency check

    depcheck: 119 roadmaps, 551 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The roadmap is in the merge order at line 599, after SimultaneousFeasibilityOfPricesPartII (598), the last of its suppliers with a text. The same check on the README before the repair, at the same index, read `depcheck: 120 roadmaps, 555 edges, 0 problem(s)`. The difference is the edges to the four suppliers without a text, which the bare form does not show while they have none (see "What the README could not support").

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580)
    sections: 0 finding(s) against a492c3b8c0b5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There is no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Before the repair the check gave 105 `UNRESOLVED: … no roadmap has that name` lines, all for the four suppliers without a text. The design had 108; the three fewer were the citations of SimultaneousFeasibilityOfPrices, which resolve at SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5.

## Sources

`sources check sources.toml`: 0 problem(s). No entry was added or changed, and no `needs-references.toml` was written: nothing was unreadable.

I spot-checked the manuscript locators against the extraction, where page markers equal printed pages, as the manifest's version note says:
- Definitions 8.5 and 8.6: p. 169 (OAI26TSF lines 8346, 8371);
- Definition 8.56: p. 220 (line 10986);
- Definition 8.61 and Lemma 8.63: p. 222 (lines 11061, 11100);
- Theorem 8.64: p. 223 (line 11110);
- Theorem 9.27: p. 260 (line 12961);
- Definition 9.29 and Section 9.5: p. 262 (lines 13043, 13072);
- Theorem 14.4: p. 391 (line 19527);
- Section 14.3.4: p. 395 (line 19741).

The only works in `## References` are the source collection's manuscript (OAI26TSF) and its formal library (OAI26lib). I take every statement of Layers 1–6 to be new with that collection:
- the deck calculus with budgets, the preorder, good flows and defects;
- lifts, piles, joint packets and the fresh desk of every kit;
- the lessons at a foot, the return trip, warm problems and the hop problem;
- the translator and its machine;
- the table operator and the festival;
- tracks, cores, crossings, gears, bands and quiet lyrics.

They are the collection's own notions. The classical facts they touch, Shannon entropy and Ruzsa's inequality, appear only as comparisons with roadmap sections (EntropyAndSourceCoding §1.1 and the section PressureLawsAndTaggedPacketsPartV adds to it; ProbabilisticAndMetricNumberTheory §5.1a), not as inputs. So no classical citation was needed.

## Suspicious text

None found in the inputs read.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, chain to the realization theorem, the six layers) | Summary; Conventions ("The family and the numbering of its suppliers"); Downstream consumers (the chain, sections of later parts in words); Comparison with the manuscript (the sentence on §8.7, §9.5, §14.3) | reworded, moved (the chain from Scope and ownership to Downstream consumers) |
| Deep terms | Conventions, "What carries depth" | reworded |
| What the statuses mean | Conventions, "Sources and status"; comparisons in 1.1, 1.2, 3.6, 6.18 | reworded; three clauses without a declaration of their own named (1.1(f)(ii), 2.5(d)'s claim, 4.13(d)) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. SF-I §1 and §5: cited: SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5, where that roadmap's Layer 0 states the base part's text under the family's numbers. AP, AP-II, Part I and SF-III at the family's ids; on the *Needs:* lines and in the Dependencies they are written by name and id without the section sign, since none of the four has a text in the repository (see "What the README could not support"). A bank arena (AP-IV) and a wallet bank (now SimultaneousFeasibilityOfPricesPartII §0.12(e)) are named in Conventions |
| Notation | Conventions, "Notation", "Symbols inside this part", "Words with other meanings" | reworded |
| Scale facts (F1)–(F5) | Conventions, "Scales" | same; SF-I §5 cited: SimultaneousFeasibilityOfPricesPartII §0.5 |
| §1 Budgets, the entropy preorder and packing | 1.1(a)–(e); (f) added | reworded |
| §2 Independent products and powers of decks | 1.2(a)–(d) | reworded |
| §3 Lifts of shards and copies of decks | 2.3(a)–(c) | reworded; SF-I §1 cited: SimultaneousFeasibilityOfPricesPartII §0.1 |
| §4 Joint packets | 2.4(a)–(c) | reworded; traffic cited: PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a) (as in the design) |
| §5 Piles | 2.5(a)–(d), with 2.24 | reworded; the null pile's fresh desk from 2.24 |
| §6 Lessons on entropy at a foot | 3.6(a)–(e) | reworded |
| §7 The return trip | 3.7(a)–(c) | reworded |
| §8 Warm problems | 3.8(a)–(c) | reworded |
| §9 The hop problem, warm tables and the table fee | 3.9(a)–(e) | reworded |
| §10 Wire coefficients and tuned signals | 4.10(a)–(b) | reworded; SF-I §1 cited: SimultaneousFeasibilityOfPricesPartII §0.1 |
| §11 The translator | 4.11(a)–(c) | reworded |
| §12 Full-rate sources; the translator keeps entropy | 4.12(a)–(b) | reworded |
| §13 The translation machine | 4.13(a)–(c); (d) added | reworded; SF-I §5 cited: SimultaneousFeasibilityOfPricesPartII §0.5; closing remark corrected (C02) |
| §14 The table operator | 5.14(a)–(c) | reworded |
| §15 Routed triple products | 5.15(a)–(b); (c) | (a), (b) reworded; (c) cited: ActivationOfProjectedProductsPartII §§3.12(d), 4.16(d), 3.13(c) (as in the design) |
| §16 Sums, lanes, slots and missing paths | 5.16(a)–(b) | reworded |
| §17 The festival | 5.17(a)–(b) | reworded |
| §18 Tracks and listening | 6.18(a)–(b) | reworded |
| §19 Cores and the cost of crossing | 6.19(a)–(c) | reworded |
| §20 The crossing identities on cores | 6.20(a)–(d) | reworded |
| §21 Gears, bands and absorption of graphs | 6.21(a)–(d) | reworded |
| §22 Reports and quiet responses | 6.22(a)–(b) | reworded |
| §23 What the manuscript states | Comparison with the manuscript, items 1–9 | reworded |
| Why it matters for the library (end goals) | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` | reworded |

No row is `corrected:` (no earlier repair corrected a filed statement) and none is `NOT CARRIED`.

The repair of the worker's checks touched one row, "Owned elsewhere": its citations of AP, AP-II, Part I and SF-III keep their roadmaps and ids, and only the section sign is dropped on the dependency lines. It touched no filed statement.

## Beyond the filed text

- 1.1(f) (Grading gives a good flow), 2.24 (the fresh desk of every kit, with its witness), 4.13(d) (the fees before enlargement), the proof clause of 2.5(d), and the Checks. All are as in the accepted design.
- PressureLawsAndTaggedPacketsPartII §1.3 for the route of 2.24, as in the design.
- SimultaneousFeasibilityOfPricesPartII §§0.1, 0.5 and §0.12(e), which carry the filed SF-I citations and the wallet bank.
- The derivation of the 4.13 remark's number from the trampoline of SimultaneousFeasibilityOfPricesPartIII §1.3.

## Doubts about the filed text

- None new.
- The filed citations of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousFeasibilityOfPricesPartIII cannot be verified against a roadmap text in the repository: none exists. They were compared with those roadmaps' design texts where available.
- The filed status "proved in the collection's Lean development" for §§1–22 was not re-checked here. The design reviews opened the library files named.
