# FIX-PKG-ObstructionToMixing~2: repair of the package review

One review, REV-PKG-ObstructionToMixing (codex, head 9ee11cf): one finding, F01 (P1). It lists no small corrections and no format notes. Files changed: `packages/ObstructionToMixing/README.md` and `packages/ObstructionToMixing/sources.toml` (the OAI26lib locator and its `cited_for`). `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P1) — not actionable in this package: the three length-category suppliers are accepted designs placed before this roadmap in the merge order, and their texts reach the repository through their own packages; restating them here would plan them again

What changed: 2.10(d) now cites HyperfiniteLengthCategoriesPartIII §4.16(d) for the join. A new own section 2.30 makes `advance` legal in n and f as well as in k, which 2.10(b) uses and §5.20(a) does not state. 2.10's Needs and Dependencies, Conventions, Scope, contracts and References follow.

**Where the suppliers are.** The finding says the three roadmaps are found nowhere, "none is recorded in the board's package index". That part is not right:

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are accepted designs on the board.
  - Their texts are `packages/HyperfiniteLengthCategories/design/README.md`, `packages/HyperfiniteLengthCategoriesPartII/design/README.md` and `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`.
  - The board main records "REV-DESIGN-…~2 (accepted)" for each (commits 819abc472, d18f74a74, bd0ad586d) and "Merge order: insert … after its last supplier".
- The merge order lists them at ORDER.txt lines 528, 526 and 529. ObstructionToMixing is at line 597.
- The brief lists all three among the roadmaps "earlier than it in the merge order" that this roadmap may consume.

What the finding says that is right: none of the three has a package, a content pull request or a folder on content main. Read-only checks:
- `gh pr list` on the jobs repository finds only the merged design and target pull requests;
- the open-pull-request list of this job has none of them;
- `roadmaps resolve` reports them as found nowhere.

**Why no edit here can repair that.** The finding offers three repairs.
1. "Restore the named earlier suppliers": that is their own package and content pull request, outside this folder.
2. "Resolve these citations to the actual earlier owners": they already are the owners. The cited sections exist in those designs and state what is used (table below).
3. "Supply them as actual sections under an available owner": that would plan again what those roadmaps plan, which the principles forbid ("What another roadmap plans is imported by name and section, never planned again"). It would also move ownership of the whole length-category foundation away from a roadmap that precedes this one in the order.

So this is a merge-order hold. The citations become readable once the three roadmaps reach a content pull request. The bare form of their ids on the *Needs:* lines (Conventions, "Citing the length-category roadmaps") is unchanged. Re-tested this round, it gives 0 section findings and keeps every edge (depcheck 0 problems, full gate OK). The earlier test of the signed form gave 40 `UNRESOLVED … no roadmap has that name` (FIX-DESIGN~2, PKG report).

**The recheck the finding asks for.** I read every cited id in the three designs at board main. The designs are unchanged since acceptance: `git diff HEAD origin/main` is empty for the three folders. Every id cited exists:
- HyperfiniteLengthCategories: 0.14, 2.4, 2.5, 3.6, 3.7, 4.9–4.11;
- HyperfiniteLengthCategoriesPartII: 1.1, 1.2, 2.6, 2.7, 4.12, 5.14;
- HyperfiniteLengthCategoriesPartIII: 0.21, 1.2, 2.4, 2.7, 2.8, 3.9, 3.12–3.14, 4.15, 4.17, 5.19, 5.20.

The six interfaces the finding names:
- *★Stage*: the standard internal type αˢ of the type of stages (HyperfiniteLengthCategories §2.4(c)), with the quotation ★ (§2.5(e) there). Found.
- *R_G*: HyperfiniteLengthCategoriesPartII §2.6(a)–(b). Found.
- *Sub V*: HyperfiniteLengthCategoriesPartIII §3.9(b), a bounded modular lattice, with dim and D in §3.9(c). Found.
- *Residue sums*: HyperfiniteLengthCategoriesPartII §4.12(b), "Σ_s c = res(card s)·c … The same holds for Σ over a small I". Found.
- *Peeling*: HyperfiniteLengthCategoriesPartIII §5.19(b). Found.
- *advance*: HyperfiniteLengthCategoriesPartIII §5.20(a)–(c). Found, with one shortfall (the second point below).

Two shortfalls came out of that recheck, and both are repaired:
- **2.10(d) used a join it did not cite.** "The join of the U_i lies in D" is HyperfiniteLengthCategoriesPartIII §4.16(d): for legal U, ⋁U ≤ W if and only if every U_i ≤ W. The route now cites it, and 2.10's *Needs:* line and the Layer 2 Dependencies list `HyperfiniteLengthCategoriesPartIII 4.16`.
- **2.10(b) used a legality that §5.20(a) does not state.** 2.10(b) says ride(s, i) is legal in (s, i). Its route also needs the family a_k = ride(push(s, i, k), j) to be legal in k for the second square. Both need `advance` to be legal in n and f.
  - HyperfiniteLengthCategoriesPartIII §5.20(a) fixes V, n and f and gives "a legal family advance(n, f, k) … (k ∈ ℕˢ)". Its Formal statements convention keeps 5.20(a) as an existence statement.
  - The collection proves the joint legality: OAI26lib EllipticRank/HX/Advance.lean, `legal_advance : Legal (@advance G kx C)` (OAI26lib extraction of that file, line 143), from `legal_drive`, `legal_path` and RankCircuits/HX/Factor.lean `legal_inv` (extraction line 161).
  - HyperfiniteLengthCategoriesPartIII has no content pull request, so the statement cannot go there as an addition. Following the brief, it is stated here as section **2.30 Iterated composites, legal in their data**, with a sentence saying that it belongs with HyperfiniteLengthCategoriesPartIII §5.20(a).
  - 2.30 builds advance(n, f, k) = eval_⟨k⟩∘T(n, f)⁻¹∘single_⟨0⟩ by the route of §5.20(a). It proves (a) the recursion, and (b) legality in V, n, f and k together. Its route uses only legality clauses that HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategories state: §§1.2(b), 3.11(a), 3.12(a), 3.13(b), 4.15(b)–(c) and 5.19(d) there, and §§4.9(c) and 4.11(b).
  - 2.10(b) now reads "the iterated composite of HyperfiniteLengthCategoriesPartIII §5.20(a) in the form of 2.30". Its route takes legality from 2.30(b).

Other places changed with these two repairs:
- the Conventions numbering row "—" gains 2.30;
- the status sentence ("and 0.28 and 2.30");
- the locator folders (HX/…, or a full path);
- the layer guide;
- Scope and ownership: the owns bullet, the "belongs with" sentence, and the HyperfiniteLengthCategoriesPartIII bullet, which now says that 2.30 follows its route;
- the contracts:
  - HyperfiniteLengthCategories §§3.6 and 4.9–4.11;
  - HyperfiniteLengthCategoriesPartII §4.12(a);
  - HyperfiniteLengthCategoriesPartIII §§1.2/2.4, 3.11(a), 3.12, 3.13, 4.15, 4.16(d), 5.19(d) and 5.20, the §5.20 bullet stating exactly what is assumed (legal in k) and what 2.30 adds;
- the OAI26lib References entry and the `sources.toml` OAI26lib locator and `cited_for` ("2.30").

The filed cube theorem 2.12(c) and its status are unchanged.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes: transfer and ★, for push and fill on scenes | bare form |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, board design | yes: plots, legal families | bare form |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, board design | yes: legality on internal types | bare form |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, board design | yes: closure rules | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes: (a)–(b) R_G, res; res(★N) positive and infinite through (a)'s comparison of relations with values and (b) x =ₐ val(res x) | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes: (d) G-small types | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes: (b) Σ_s c = res(card s)·c, also over a small I | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes: (b)–(c) Sub V, dim, modular law | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes: (c) rank–nullity | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes: (d) ⋁U ≤ W iff every U_i ≤ W, U legal | added this round |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, board design | yes: (b) with a constant score | bare form |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, board design | (a)–(c) yes for fixed n, f; joint legality from 2.30 | see above |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes, board design | yes: (c) [n] and the value map | |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes, board design | yes: (c) proofs are legal | |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes, board design | yes: (b) definitions by cases on an internal predicate | |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes: (a) [n] small for moderate n | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, board design | yes: (b) Π, eval, single legal as functions of the arity | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, board design | yes: length categories | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, board design | yes: (a) R⁻¹ and S∘R legal | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes: (a) maps coded by graphs, equal when equal at ⊤, group operations and composition legal | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes: (b) inverse of a bijective map, graph (graph f)⁻¹ in its route | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes: (b)–(c) product of the constant family, Πf, eval∘single | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, board design | yes: (d) block-triangular with injective diagonal is bijective | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, board design | yes: (a) the recursion; (b)–(c) use only the recursion and legality in k | |

## Adversarial pass on what changed

Script: scratch `tools/adv230.py` (exact rationals).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.30(a), the recursion | 300 random sequences of 2 × 2 integer matrices, n from 0 to 4 | advance(n, f, 0) = I and advance(n, f, k + 1) = f_k·advance(n, f, k) for every k < n: 0 failures | holds | none |
| 2.30(a), triangularity behind §5.19(d) | the same 300 | the block (i, j) of T is 0 for j ∉ {i, i − 1}; diagonal blocks are I: 0 failures | so eval_i∘T∘single_j = 0 when w(i) ≤ w(j), j ≠ i | none |
| 2.30 Check, order of composition | F₀ = [[0, 1], [0, 0]], F₁ = [[0, 0], [1, 0]], n = 2 | first block column of T⁻¹ = (I, F₀, F₁F₀); advance(2, f, 2) = [[0, 0], [0, 1]] = F₁F₀; F₀F₁ = [[1, 0], [0, 0]] | the wrong order is excluded | none |
| 2.30 Check, n = 0 | Span of one element | T = I, advance(0, f, k) = I for all k; recursion vacuous (no k < 0) | holds | none |
| 2.30(b), legality | each operation of T against its legality clause | Π and eval/single in the arity: III §1.2(b); subtraction, composition: III §3.12(a); case split on "value 0": I §4.11(b); inverse: graph (graph T)⁻¹, III §§3.11(a), 3.13(b); proofs: I §4.9(c) | every step cited; the library proves the same (`legal_drive`, `legal_path`, `legal_inv`, `legal_advance`) | none |
| 2.30, degenerate index | n not G-moderate | Span = [n + 1] is then not small, Π over it is not available: the hypothesis "n G-moderate" is in the statement, as in §5.20 | needed | none |
| 2.10(b), second square | a_k = ride(push(s, i, k), j), f_k = edge(push(s, i, k), i), g_k = edge(push(fill(s, j), i, k), i) | the hypothesis a_(k+1)∘f_k = g_k∘a_k is the first square at push(s, i, k) with i and j exchanged, since fill(push(s, i, k), j) = push(fill(s, j), i, k) (2.8(a)); the conclusion at n = ★full_i is ride(fill(s, i), j)∘ride(s, i) = ride(fill(s, j), i)∘ride(s, j) | holds; needs a legal in k, now from 2.30(b) | route sentence added |
| 2.10(d), the join | constant score, U_i = f_i(H) ≤ D | f legal and H fixed make U legal; III §4.16(d) gives ⋁U ≤ D; §5.19(b) gives Σ r ≤ dim ⋁U ≤ dim D; for #I = 1 it reads dim clip(H) ≤ dim D (the 2.10 Check) | holds | citation added |

## Checks

**Elaboration.** `lake env lean packages/ObstructionToMixing/Suggested.lean`, run from the content checkout, exits 0. It prints exactly 7 warnings `declaration uses 'sorry'`, at lines 50, 185, 209, 237, 429, 436 and 495, and nothing else. The file is byte-identical to the reviewed head, so no `#check @name` pass was needed: no binder changed. The review's own pass over all 82 declarations stands. 2.30 is a Layer 2 statement and is not statable at the pins, like the rest of Layer 2, and the module docstring already says so of the layer's carriers.

**Dependency check.**

    depcheck: 152 roadmaps, 789 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against b32ad6460e3c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Full gate on a scratch clone of content main** (b32ad64, the folder added, `--supplier-gaps add`):

    gate ObstructionToMixing: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The content checkout was left clean (`git status --short`: 0 lines).

**Other checks.**
- `additions.package_problems`: `[]`. The plan's two `gaps` entries keep their own-section records 0.28 and 0.29. 2.30 is not a plan gap, so it has no record.
- `sources check`: 0 problems.
- `roadmaps resolve`: the same four prose leads as before, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategories §0.14, HyperfiniteLengthCategoriesPartIII §2.4 and SimultaneousArithmeticRealization §§1.1. All four are the board-only suppliers. No Lean name is flagged.

**Ownership of 2.30's object.** `roadmaps grep -i --readme-only 'advance\(n, f'` finds nothing on main or at the 524 open heads. On the board, only HyperfiniteLengthCategoriesPartIII §5.20 and this roadmap's design write `advance(n, f, …)`. 2.30 therefore names §5.20(a) as the section it belongs with.

**Sources.** No new source key. 2.30 cites two more files of OAI26lib at the same commit 25d68c0, both already in the worker's cache: lean/OAI/NumberTheory/EllipticRank/HX/Advance.lean and lean/OAI/NumberTheory/RankCircuits/HX/Factor.lean. Neither contains `sorry`, an axiom or `native_decide` (grep). The manifest's `locator` and `cited_for` now name them.

## For the maintainer

- **When HyperfiniteLengthCategoriesPartIII is packaged**, its §5.20(a) could state the family as legal in n and f as well as in k, as the collection's `legal_advance` does. 2.30 could then be replaced by a citation, or moved there as an addition once that roadmap is on main.
- **When the three length-category roadmaps get content pull requests**, sign their ids on the *Needs:* lines and in the Dependencies paragraphs (`HyperfiniteLengthCategoriesPartIII §3.12`), and drop the Conventions item that explains the bare form.
- No name that other roadmaps cite changed. 2.30 is a new id, outside the family's numbering §1–§27.
- If a review raises F01 again, a human decides: the reason above is a merge-order hold that no edit of this folder can lift.

## Beyond the filed text

- Section 2.30, the legality of iterated composites in their length and sequence. It is stated here because the filed §10(b)'s "ride … is legal" needs it and HyperfiniteLengthCategoriesPartIII §5.20(a) states legality in k only.
- The citation of HyperfiniteLengthCategoriesPartIII §4.16(d) in 2.10(d)'s route.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §10 Completions, drops and the joint kernel | 2.10 | reworded: statement (b) as filed, "ride … (HLC-III §20(a)) is legal", is kept, with the citation carried as HyperfiniteLengthCategoriesPartIII §5.20(a) and "in the form of 2.30" added. The route now cites 2.30(b) for the legality and §4.16(d) for the join. No clause changed. |
| Scope paragraph ("Owned elsewhere and not restated", HLC-III §20: iterated composites with their costs) | Scope and ownership; contracts | reworded: §5.20 is still cited for the recursion, squares and costs. 2.30 follows its route only to state the legality in n and f that §5.20(a) does not state, and says that it belongs there. |
