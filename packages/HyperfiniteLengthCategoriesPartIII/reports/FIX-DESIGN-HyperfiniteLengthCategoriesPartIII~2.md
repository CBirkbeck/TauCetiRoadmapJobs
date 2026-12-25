# FIX-DESIGN-HyperfiniteLengthCategoriesPartIII~2

Repair of the design `packages/HyperfiniteLengthCategoriesPartIII/design/` after the review REV-DESIGN-HyperfiniteLengthCategoriesPartIII (verdict needs_changes; one finding, F01, plus four small corrections and three format notes). The review's "Possibly out of scope" box and its section for the human reviewers list no finding, so nothing was changed because of them.

Files changed: `design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied

Old (1.1, first Check): "With the relation reversed, val s.u ≺ val x, no element would vanish at any precision, 0 included, and (D) would fail at U = V." New: "…the element 0 would vanish at no precision, since 0 > v(s.q)^n·val s.u fails for every standard n, and (D) would fail at U = V."

Verification. HyperfiniteLengthCategoriesPartII's filed §1(a) defines x ≺_g y as "not y ≼_g x", that is, |y| > g^n·|x| for every standard n. The reversed reading of vanishing is therefore |val x| > v(s.q)^n·val s.u for every n. The reviewer's instance checks out:
- Take G ≠ ⊥ and s = (⊥, 1). This is a precision because ⊥ ≤ G, and v(⊥) = 2 (filed §2(b)).
- ⊥ < G means 1 ≺_2 v(G) (filed §2(c)), so v(G) > 2^(n+1) for every n.
- x = res v(G) has |val x − v(G)| < 1 (filed §6(b)), so val x > 2^n·1 for every n.

So x "vanishes" under the reversed relation, and the old sentence was false. The new sentence is true at every precision: v(s.q) ≥ 2 and s.u > 0 make the right-hand side positive, so 0 > (positive) fails. The (D) clause still holds: at U = V, V ⊆ U at s is true, while "0 vanishes" is false.

Pattern: the plan carried the same false claim in the test of 1.1 ("the reversed relation would make nothing vanish"). It is corrected in the same words. No other text claims anything of the reversed relation; the "reversed score −w" Check of 5.19 is another object and is true.

## C01 (small correction) — applied

Old (Conventions, "The first two parts"): "their short reference §k(x) is their section L.k(x), L being the layer that holds their filed section k". New: "a citation L.k(x) of either means its short reference §k(x), the numbering the family uses for it, L being the layer this roadmap expects to hold section k". A closing sentence was added: "Those two roadmaps fix their own ids: where they number section k otherwise, a citation L.k(x) here means their section k, read from the second number of the id, and follows the id that section takes there."

Verified. Neither part has a design: `packages/HyperfiniteLengthCategories/` and `packages/HyperfiniteLengthCategoriesPartII/` hold only filed.md, target.md, sources.toml and reports. Part II's triage (item G1) asks its design for `k.n` ids with k the filed section number, so `4.13` there could name a subsection of filed §4.

Because k is always the second number of the id, the map back from L.k to §k is unambiguous. Five citations were re-checked against the layer table:
- Part II 2.6 → §6;
- Part II 4.13 → §13;
- Part II 5.14 → §14;
- Part I 3.8 → §8;
- Part I 4.12 → §12.

The section signs the reviewer mentions as a note for the intake are covered under the maintainer notes below.

## C02 (small correction) — applied

Old: "The companion Lean file states the headline theorems against the pinned Mathlib and Tau Ceti and the companion files of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII. The signature is an explicit parameter there…", ending "The stated sections are 2.7(c)–(d), …, 5.20(a) and (c)." New wording:
- the file imports only modules of the pinned Mathlib and Tau Ceti;
- it states 3.23 against Mathlib alone, for the algebraic length categories of 2.22(a);
- its module docstring names the forms at a scale of 2.7(c)–(d) and 3.12(c)–(d), and 4.16(a), 4.17(b) and (d), 5.19(c)–(d) and 5.20(a) and (c), as not statable at the pins, with the carriers they lack;
- the remark on explicit signatures and existence statements is kept, now about any formalisation of the sections at a scale.

Verified: the gate refuses another roadmap's module as an import. The carriers are missing at the pins:
- a grep of the pinned Tau Ceti for Hyperreal, hyperfinite or ultrapower finds only unrelated files (Forcing, TraceFunctional);
- Mathlib has `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean), but no internal types, transfer, legality, scales or residue fields R_G.

3.23(a) covers 2.7 and 3.12(a)–(e), so the algebraic forms of 2.7(c)–(d) and 3.12(c)–(d) remain statable.

## C03 (small correction) — applied differently

Old (2.4, second Check): "The subspaces of K², with len ≡ 0 and one precision, satisfy (E), (M), (Z) and (RN)…; With len the dimension, (D) holds (2.22(c))." New: "For a field K, take the finite-dimensional K-vector spaces as wires, the linear maps as arrows, … the subspaces as zones …, but with len ≡ 0. … (D) fails for the zones U = 0 ⊆ V = K² of the wire K² … With len the dimension, (D) holds, a subspace of V of the dimension of V being V; that is the instance 2.22(c) below."

The correction is right: a single wire K² cannot carry the product zones of (Z). It is applied with the vector-space system written out rather than cited as "of 2.22(c)". Citing 2.22(c) would make the Check use 2.22, and 2.22 needs 2.4, so marking that use on 2.4's Needs line would cycle (N02). The plan's test detectNotRedundant now says the same.

## C04 (small correction) — applied

Old (3.12, Locators): "RC/HX/Hom.lean (maps, their graphs, composition and the group of maps)". New: "RC/HX/Hom.lean (Hom with its graph, Hom.graph_inj, Hom.apply, Hom.ext, Obj.Sub.toHom, Hom.comp, Hom.pair, Descends.hom, Descends.hom_view, Hom.id, Hom.fst, Hom.snd, Hom.inl, Hom.inr, Hom.swap, Hom.plus, the AddCommGroup instance, Hom.prod, Hom.copair, Hom.id_comp, Hom.comp_id, Hom.comp_assoc)".

Verified: the sources service returned Hom.lean at commit 25d68c0 (230 lines; fetched into a scratch manifest, same work, key OAI26lib kept). Witness lines:
- structure Hom: line 26;
- graph_inj: 41;
- apply: 56;
- ext: 69;
- Obj.Sub.toHom: 84;
- comp and pair: 96, 100;
- Descends.hom and hom_view: 121, 131;
- id, fst, snd, inl, inr, swap: 138–143;
- plus: 161;
- the AddCommGroup instance: 188;
- prod and copair: 208, 211;
- id_comp, comp_id, comp_assoc: 223–226.

These cover 3.12(a), including "associative and unital" and "f = g iff they agree on X_⊤". The OAI26lib version_note in `sources.toml` now lists Hom among the files read and says that 3.12 names its declarations. The plan's 3.12 locator matches.

## N01 (format note) — applied

Changes:
- Numbering bullet: "the short references §1–§20 of its filed text" → "short references §1–§20".
- "The first two parts": "their filed section k" goes with C01.
- 0.21 Locators: "the filed text of §8 writes this reading as an addition to the Conventions of …" → "written here, as the reading in Γ of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, with the route above".

The plan's 0.21 locator says the same. No "filed" remains in the README.

## N02 (format note) — applied differently

The note says that no cycle arises. For two of the four Checks it would.

**1.2 and 2.4: Checks rewritten.** 1.3 needs 1.2, and 2.22 needs 2.4, so marking 1.3 on 1.2's Needs line, or 2.22 on 2.4's, closes a cycle. A scratch copy with "1.3 (for the second Check only)" on 1.2's Needs line gave `CYCLE: …1.2 -> …1.3 -> …1.2`. Each Check now carries its own example:
- 1.2: knobs on abelian groups with A = ℤ, I = [2], coordinate eval_i, single_i and subtotal_p(x) = Σ_(j∈p) x_j;
- 2.4: the vector-space system, as under C03.

**2.6, 2.7, 3.9, 3.11, 3.13: Needs lines marked.** These sections now list "2.22 (for the second Check only)" or "2.22 (for the Checks only)". The Dependencies paragraphs say the same; in Layer 3 this is a sentence of its own.

**2.22's own Check rewritten.** Its first Check used D (2.7) and ⊆[c] (2.6(c)), which it did not list; listing them would cycle with the new edges 2.6 → 2.22 and 2.7 → 2.22. It now derives the same fact from (D) of 2.4: len U − len ⊥ = (0, 1) ∈ N_c, so U and ⊥ have the same elements at c. A scratch copy adding 2.7 to 2.22's Needs gave `CYCLE: …2.7 -> …2.22 -> …2.7`, which confirms that the section check reads the new edges.

**Pattern.** 2.4's definition takes "by default the ordinary signature of 1.3" (filed §4: "default: the ordinary signature"). Its Needs line and the plan now list 1.3 for the default signature.

**Mentions left as pointers.** The first Check of 1.1 mentions "(D) of 2.4", and the first Check of 4.16 mentions "4.17(e)". Their values do not depend on those sections, so each now says "below".

**Left unmarked.** The Checks of 2.8, 3.10, 3.12 and 3.14 compute with subspaces and the dimension but cite no section; their values follow from linear algebra alone.

## N03 (format note) — applied

The plan's `gaps` was `[]`. It now holds one entry:
- slug `relative-ranks-in-ordered-groups`, supplier HyperfiniteLengthCategoriesPartIII;
- section "0.21 (a section of its own; belongs with the Conventions of ContinuousRankLatticesAndFiltrationsPartIII)";
- neededBy 0.21, 2.7, 2.8, 3.23, with `needs` and `detail` stating the reading in Γ.

`gap:relative-ranks-in-ordered-groups` is a prerequisite of 0.21, the section that states it. This follows the shape of the board designs that plan a statement in their own roadmap (for example ArakelovDegreesOnArithmeticGaussianGeometries). ContinuousRankLatticesAndFiltrationsPartIII is still an open pull request (#7443 at 941929c, not on main), so the statement stays in this roadmap. The README already says where it belongs: 0.21, Scope, and the supplier contracts' "the package adds no section to that roadmap". The worker's `validate_plan` returns no problems. Its summary is now "6 layers, 23 targets, 52 tests, 1 gap (1 for suppliers)"; the count includes this entry with this roadmap as its supplier.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, reversed relation (F01) | x = 0 at any s; G = ⊥, s = ⊤; G ≠ ⊥, s = (⊥, 1), x = res v(G) | 0 > v(s.q)^n·val s.u with v(s.q) ≥ 2 and s.u > 0: false for every n; at U = V, V ⊆ U at s holds and "0 vanishes" fails; res v(G): val x > 2^(n+1) − 1 ≥ 2^n | new sentence true; it makes no claim about res v(G) | F01 |
| 1.2 Check, subtotal rule | A = ℤ, I = [2], p = {0}, i = 1 | subtotal_p(x) = x_0; subtotal_(p+1)(x) = x_1 + x_0 = codiag x; wrong rule: subtotal_I = subtotal_∅ = 0, so codiag∘single_0 = 0 ≠ id on ℤ | holds; wrong rule excluded | self-contained |
| 2.4 Check, (D) independent | f.d. K-spaces, len ≡ 0, zones 0 ⊆ K² of K²; len = dim, U ≤ V | (RN) 0 + 0 = 0; len K² − len 0 = 0 ∈ N_⊤ = {0} but K² ⊄ 0; with dim: dim V − dim U = 0 iff U = V | (D) fails with len ≡ 0, holds with dim | C03, N02 |
| 2.22 Check, coarse precision | wire (0, K), U = (0, K), ⊥ | ⊥ ⊆ U at ⊤; len U − len ⊥ = (0,1) − (0,0) = (0,1) ∈ {0} × ℤ; elements at c: U_E = 0 = ⊥_E; at ⊤: 0 × K ≠ 0 × 0 | U ≠ ⊥ with the same elements at c | self-contained |
| Conventions, L.k ↔ §k (C01) | Part II 2.6, 4.13, 5.14; Part I 3.8, 4.12 | layer tables give §6 in Layer 2 (§§5–7), §13 in Layer 4 (§§10–13), §14 in Layer 5, §8 in Layer 3 (§§6–8), §12 in Layer 4 (§§9–13) | second number = k in all five | C01 |
| Formal statements (C02) | pinned Tau Ceti grep; Mathlib Hyperreal; 3.23(a) clause list | Tau Ceti: 4 files, none a nonstandard framework; Mathlib: ultrapower ℝ* only; 3.23(a) lists 2.7 and 3.12(a)–(e) | algebraic forms statable; forms at a scale not | C02 |
| 2.4 needs 1.3 | Needs of 1.3 ("1.2; HyperfiniteLengthCategories 2.4; …") | section check on the final README: 0 findings, no cycle through the bare "HyperfiniteLengthCategories 2.4" | no cycle | added |
| Gap entry 0.21 (N03) | validate_plan; design_summary | [] ; "1 gap (1 for suppliers)" | accepted | N03 |

## Checks

Dependency check (as the brief gives it):

```
candidate: HyperfiniteLengthCategoriesPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 668 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (as the brief gives it):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Negative controls on scratch copies, deleted afterwards:
- 2.7 added to 2.22's Needs → `CYCLE: …2.7 -> …2.22 -> …2.7`, 1 finding;
- "1.3 (for the second Check only)" on 1.2's Needs → `CYCLE: …1.2 -> …1.3 -> …1.2`, 1 finding.

Other checks:
- The worker's README scans (latex, tex residue, PR numbers, process residue, private paths, layer ids, target ids, long fences) give 0 hits before and after.
- `manifest_text_problems` on `sources.toml` gives [] (longest string 802 characters).
- `validate_plan` gives [].
- No Lean file exists at the design stage, so nothing was elaborated.
- The citation table is owed only by reviews and pull-request repairs. Every changed Needs line keeps its cross-roadmap items word for word and adds only own ids.

## For the maintainer

- **Edges to Parts I and II.** The design still cites HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII without a section sign (`HyperfiniteLengthCategoriesPartII 4.13`). The dependency check therefore reads no edge to them and places this roadmap after ContinuousRankLatticesAndFiltrationsPartIII. The roadmap belongs after both parts. Neither part has a design, pull request or merge-order line, so signing the citations now would only produce UNRESOLVED "no roadmap has that name" lines (52, by the review's count). The package stage should sign them once the two designs exist, and make every citation follow the ids those designs give. Part II's triage plans `k.n` ids, which differ from the L.k expected here; the Conventions now say that the citations follow the ids those roadmaps fix.
- **0.21's gap entry.** The new `gaps` entry gives the package stage its record for 0.21: an `additions.json` record with this roadmap as supplier and id 0.21, and no unit file.
- **Names.** No section id or Lean name that other roadmaps cite changed.
- **Ownership.** The repair adds no construction, so ownership against open pull requests was not checked again.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| §1 Precisions | 1.1 | same (only a Check sentence changed, F01) |
| §2 Signatures | 1.2 | same (a Check made self-contained) |
| §4 Length categories at a scale | 2.4 | same (Needs lists 1.3 for the default signature that §4 names; a Check rewritten) |
| §6 Zones and their lattice | 2.6 | same (Check-only need marked) |
| §7 Detection, length, rank–nullity and modularity | 2.7 | same (Check-only need marked) |
| §8 Leakage of zones, and its addition to ContinuousRankLatticesAndFiltrationsPartIII | 2.8; addition as 0.21 | same (0.21's locator reworded; plan gains the entry for 0.21) |
| §9 Objects, elements and subobjects | 3.9 | same (Check-only need marked) |
| §11 Additive relations and graphs | 3.11 | same (Check-only need marked) |
| §12 Maps, images and kernels | 3.12 | same (locator names the declarations of Hom.lean) |
| §13 Injective and surjective maps; isomorphisms | 3.13 | same (Check-only need marked) |
| §16 Codiagonal, hyperfinite sums and joins | 4.16 | same (a Check's pointer says "below") |

No filed statement, status or citation changed.

## Beyond the filed text

- One `gaps` entry in the plan, for 0.21, planned in this roadmap.
- The rewritten Checks of 1.2, 2.4 and 2.22 compute what they computed before, without the later sections.

## Doubts about the filed text

None.
