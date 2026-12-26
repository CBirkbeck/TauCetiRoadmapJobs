# FIX-RT-ObstructionToMixing~2: repair of red-team round 2 (passes a and b)

Both passes accept the roadmap. Neither raises a finding (no F, R or S id). Between them they make four small corrections and three format notes, two of which both passes raise. Each gets a section below. All are applied. Review b's C01 is applied differently: the Check it corrects now names both ends of the range, for the reason given in its section. `Suggested.lean` is unchanged.

## RT-ObstructionToMixing~2a/C01 (small correction) — applied

Change (Downstream consumers, the ObstructionToMixingPartIII entry, last sentence): "ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis" → "The collection's formal assemblies toward the results of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis."

Evidence. The filed "Why it matters" (`packages/ObstructionToMixing/filed.md`) says "Their formal assemblies use this obstruction", and the filed Scope says only "other roadmaps take the goal as a hypothesis". The Summary already says it in this form ("those assemblies take that conclusion as a hypothesis"), and both passes found the Summary accurate. Pattern: those three names appear in only two places, the Summary and this sentence. No other sentence of the README or of `Suggested.lean` says that a named roadmap takes something as a hypothesis.

## RT-ObstructionToMixing~2a/C02, RT-ObstructionToMixing~2b/C02 (small correction) — applied

Change: the *Needs:* line of 3.18 "3.14; 3.16; 3.17; …" → "3.13; 3.14; 3.16; 3.17; …". The *Needs:* line of 4.22 "1.1; 3.14; …" → "1.1; 3.13; 3.14; …". In the Dependencies of Layer 3, "3.18 uses 3.14, 3.16 and 3.17" → "3.18 uses 3.13, 3.14, 3.16 and 3.17". In the Dependencies of Layer 4, "4.22 uses 1.1, 3.14 and 3.16–3.18" → "4.22 uses 1.1, 3.13, 3.14 and 3.16–3.18".

Evidence. 3.18(a) is stated with h and u ("|shift(σ)_i| + zone/2 ≤ h/2", "field/2 ≤ (1 − cut)·u/2"), and its route uses h + u = 1. The route of 4.22(b) uses "T ≤ u/span", "t ≥ 1/(100d)", "du ≤ 100", and side ≥ 1/(4.04·K), which needs h ≥ 1/2. All of these are 3.13 and 3.13(a). The corrected Check of 4.22 (b/C01 below) also uses h ≤ 1 from 3.13(a). 3.13 is earlier than both sections, so no cycle arises.

Pattern. A scan (scratch tool) looked in every section for the notions of 3.13: t, u, h, α, I, width(·) and t/u. Every section of Layers 3–5 that uses them now lists 3.13. The hits in 1.6, 1.7 and 2.10 are other uses of the same letters, in sections that come before 3.13. The stage's constants (N, A, d, s, w, marker, spec, cat) are the standing constants of the Conventions item "The stage and its constants", so sections do not cite 1.1 for them. 1.1 is cited where a clause of 1.1 or margin is used (3.13, 4.22), and both passes accepted that practice.

## RT-ObstructionToMixing~2a/C03 (small correction) — applied

Change. In Downstream consumers:
- ObstructionToMixingPartII "builds on" → "is planned to build on";
- ObstructionToMixingPartIII "builds a cube … and applies 2.12(c) to it, and uses" → "is planned to build a cube …, to apply 2.12(c) to it and to use";
- "Its headline" → "Its planned headline".

In Scope and ownership: "which are ObstructionToMixingPartIII's" → "which ObstructionToMixingPartIII plans", and "which are ObstructionToMixingPartII's" → "which ObstructionToMixingPartII plans".

Evidence. Both Parts are targets on the board, with no design, package or pull request; neither is in `merge-order/ORDER.txt`. 0.28 already uses this form for SimultaneousArithmeticRealization. The clause lists stay as they were, because the reviewer checked them against the filed targets of the two Parts.

Pattern. Two other sentences name the Parts:
- The Summary's "It serves them through ObstructionToMixingPartII and ObstructionToMixingPartIII" names the roadmaps that stand between this part and its end goal, as the shape of a supplier Summary requires. It does not say that their text exists.
- The homonym note "not a packed piece of ObstructionToMixingPartII" compares a term of that Part's filed text.

Both stay. The depcheck still reports 0 problems after the Scope rewording.

## RT-ObstructionToMixing~2b/C01 (small correction) — applied differently

Change (4.22, the second Check): the old reason, "any b between the right end of the last cell with send ≤ τ and the left end of the next one is a separator", is replaced. The new text:
- the z-cells abut, so b is forced when some but not all k have send ≤ τ;
- the freedom lies at both ends: [−1, zmid(σ, i, 0) − row/2] when no k has send ≤ τ, and [zmid(σ, i, K − 1) + row/2, 1] when every k has (always at τ = T − 1);
- both intervals have positive length, by 3.18(a) and 3.13(a).

The closing clause on (d) stays.

Evidence. The finding holds. zmid(σ, i, k) = shift(σ)_i + knot_K(zone, k). Consecutive knots differ by zone/K = row (3.14; ActivationOfProjectedProductsPartII §4.14(e): knot_i − knot_j = (i − j)·w/n), and a z-cell has width row. So the right end of the cell of k, zmid(k) + row/2, equals zmid(k + 1) − row/2. send is monotone in k (3.16(c)), so the k with send ≤ τ form an initial segment [0, k₀). For 0 < k₀ < K, the two inequalities give zmid(k₀ − 1) + row/2 ≤ b ≤ zmid(k₀) − row/2, which forces b to that value.

Why the reviewer's replacement was not taken word for word: it places the freedom at τ = T − 1 only. There every tone [τ < send(i, m, k)] vanishes, because send ≤ T − 1, so the value of the separator at τ = T − 1 enters no score. The freedom that (d) is about is also at the other end. When no k has send ≤ τ, every z-tone at τ is z − b, so the choice of b changes the scores. This happens for large m, since separators are defined for every m ∈ ℕ. It also happens for live m when rate < 1 and divby ≤ m < width(i), with τ = 0, since then send(i, m, 0) = 1. The Check therefore names both ends.

Worked case: K = 2, zone = 1, shift = 0. The knots are ±1/4, row = 1/2, and the cells are [−1/2, 0] and [0, 1/2]. A separator b is forced to 0 when send(0) ≤ τ < send(1). It ranges over [−1, −1/2] when neither k has send ≤ τ, and over [1/2, 1] when both have.

## RT-ObstructionToMixing~2a/N01, RT-ObstructionToMixing~2b/N01 (format note) — applied

Change (`sources.toml`, locator of OAI26TSF): "§11.3.1 (p. 317)" → "§11.3.1 (pp. 316–317)". This now matches the References. The Locators line of 3.16 keeps "(§11.3.1, p. 317)", because it locates the sentence on p. 317. The heading is on p. 316 (OAI26TSF line 15770) and the sentence on p. 317 (OAI26TSF line 15776).

## RT-ObstructionToMixing~2a/N02, RT-ObstructionToMixing~2b/N02 (format note) — applied

Change (Conventions, "The stage and its constants"): after the clause on s and e, a clause now says that n also names:
- the number of indices in 0.29;
- the number of cells or the grid size in the Knots item, 1.7(c) and 4.19–4.21, whose estimates write the stage's natural as N;
- the length in 2.30.

It also says that w names the width of a grid in the Knots item, 1.7(c) and 4.19, and the score in the route of 2.30. The sentence then reads "each such use is named where it is introduced".

Evidence. Each use was checked at its place:
- 0.29: "ι a finite type with n elements";
- Knots: "n ≥ 1, w ∈ ℝ";
- 1.7(c): "n ∈ ℕ", "w > 0";
- 4.19: "a grid size n ≥ 1, w ∈ ℝ";
- 4.20: "a grid size n";
- 4.21: "for fine n";
- 2.30: "a G-moderate n ∈ ℕˢ", and the route's "score w(i)".

Every lower-case n in 4.19–4.22 is a grid size. Their estimates write the stage's natural as N ("10^4·d·N^40", "8·A^901·N^200", "N^500400").

## RT-ObstructionToMixing~2a/N03 (format note) — applied

Change (route of 2.12(d)): "(a) with ι the 4096 glyphs" → "(a) for the object Book V, with ι the 4096 glyphs". 2.12(a) is stated for subobjects of an arbitrary object, and in (d) D = pages(S), X_x and Y_x are subobjects of Book V.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.22, second Check: cells abut | K = 2, zone = 1, shift = 0; general K | knots −1/4, 1/4; row = 1/2; cells [−1/2, 0], [0, 1/2]; zmid(k + 1) − zmid(k) = zone/K = row in general, so zmid(k) + row/2 = zmid(k + 1) − row/2 | true | Check rewritten |
| 4.22, second Check: b forced in the middle | k₀ = 1 of K = 2 | b ≥ zmid(0) + row/2 = 0 and b ≤ zmid(1) − row/2 = 0, so b = 0 | true | — |
| 4.22, second Check: the two ends | no k; every k; τ = T − 1 | no k: b ≤ zmid(k) − row/2 for all k, binding at k = 0: [−1, −1/2] in the example; every k: [1/2, 1]; at τ = T − 1, send ≤ T − 1 for every k, so every k counts; lengths: zmid(0) − row/2 ≥ −h/2 ≥ −1/2 > −1 and zmid(K − 1) + row/2 ≤ h/2 ≤ 1/2 < 1 | true | — |
| 4.22, second Check: the end that matters | τ = T − 1; τ = 0 with send(i, m, 0) = 1 | at τ = T − 1, [τ < send] = 0 for all k, so b enters no tone; at τ = 0 with divby ≤ m < width(i) and rate < 1, m/divby ∈ [1, 1/rate), send(i, m, 0) = 1 > 0, so no k has send ≤ 0 and every z-tone is z − b | the lower end is the one the scores see | both ends named |
| 3.18, 4.22 *Needs:* + 3.13 | the uses | 3.18(a): h/2, (1 − cut)·u/2, h + u = 1; 4.22(b): T ≤ u/span, t ≥ 1/(100d), du ≤ 100, h ≥ 1/2 in side ≥ 1/(4.04·K): band·h/(K(1 + t)) ≥ (1/2)(1/2)/(K·1.01) = 1/(4.04·K) | uses confirmed; 3.13 earlier, no cycle | added |
| Conventions: n and w | each listed use | see N02 above; no lower-case n in 4.19–4.21 is the stage's | true | clause added |
| Downstream, last sentence | Summary; filed "Why it matters" | same claim, "formal assemblies … take … as a hypothesis" | consistent | reworded |
| Downstream, Scope: "planned" | ORDER.txt; board | neither Part in ORDER.txt; no design or pull request | true | reworded |
| 2.12(d) route: (a) for Book V | (a) for an arbitrary object | D = pages(S) ≤ Book V; X_x = encode(x)(P_x) ≤ Book V; Y_x = decode(x)⁻¹(Q_x) ≤ Book V | true | reworded |
| `sources.toml` locator | heading and cited sentence | p. 316 and p. 317 | true | reworded |

## Supplier citations of the changed sections

The *Needs:* lines of 3.18 and 4.22 changed (own id 3.13 added). Their citations of other roadmaps are unchanged, and each was opened again:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | knots (i + 1/2)w/n − w/2, bound \|knot_i\| + w/(2n) ≤ w/2, cover, spacing w/n, uniqueness under strict/non-strict bounds |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | the same; the spacing (knot_i − knot_j = (i − j)w/n) is what makes consecutive z-cells abut in the corrected Check |

## Checks

- Elaboration: `lake env lean packages/ObstructionToMixing/Suggested.lean`, run from the content checkout, exits 0. Its only messages are seven "declaration uses `sorry`" warnings, at lines 50, 185, 209, 237, 416, 423 and 482, one for each of the seven theorems.
- `Suggested.lean` was not changed in this round (`git diff` lists only `README.md` and `sources.toml`). No `#check @name` comparison was rerun: the elaborated types are the 80 entries of the worker's signature list, with no lost binder, and they agree with the README statements, none of which changed here.
- Dependency check:

      depcheck: 154 roadmaps, 800 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
      sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## For the maintainer

No Lean name, section id or layer id changed, and no supplier addition changed (`additions.json` and the plan are as they were). Nothing that another roadmap cites has moved. Ownership against open pull requests needed no new search, because no construction was added. The four questions the reviews raise for the human reviewers (licence, and suppliers that exist only as board designs) are not findings, and nothing was changed for them.

## Beyond the filed text

- The corrected second Check of 4.22 (a Check, beyond the filed text as before; it now says where separators are and are not unique).
- The Conventions clause on the letters n and w.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope ("other roadmaps take the goal as a hypothesis"; Parts II and III) | Downstream consumers; Scope and ownership | reworded: the assemblies toward the three named results take the goal as a hypothesis, as the filed "Why it matters" says; the two Parts are described as planned |
| §12 | 2.12 | same statement; the route of (d) says (a) is applied to the object Book V |
| §18 | 3.18 | same statement; *Needs:* gains 3.13 |
| §22 | 4.22 | same statement; *Needs:* gains 3.13; the second Check gives the correct reason why separators are not unique |
| Notation | Conventions | unchanged in content; a clause on the second uses of n and w is added |
| Known sources (OAI26TSF locators) | `sources.toml` | §11.3.1 located at pp. 316–317, as in the References |
