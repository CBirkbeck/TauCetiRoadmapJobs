# FIX-RT-ExtractionOfGaussianFlags~2

Both red-team passes of round 2 (RT-ExtractionOfGaussianFlags~2a and ~2b, of head 357a3af) accepted the package and raised no finding (no F, P1 or P2). Pass a raised one format note. Pass b raised three small corrections and one format note. Each item has its own section below; none is disputed. b/C01 and b/N01 concern the same Check of 1.1, and one rewrite settles both.

Files changed: `packages/ExtractionOfGaussianFlags/README.md` only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the units under `additions/` and `design/plan.json` are unchanged.

## RT-ExtractionOfGaussianFlags~2a/N01 (format note) — applied

Summary, guide to the layers: "Layer 2 states the definitions and the two headlines" → "Layer 2 states the definitions, the extraction theorem and the stackable test". Heading of Layer 2: "… ray certificates and the two headlines" → "… ray certificates, the extraction theorem and the stackable test". The layer id and subject are unchanged.

The Summary's three headline theorems stay as they are: two are Layer 2's (2.8 and 2.9(e)), and the Gaussian hinge moments are 1.2 in Layer 1. No other "two headlines" remains in the README. No README, design or Lean file of the board or of the content repository links to the old heading's anchor (grep for `the-two-headlines` and `layer-2-the-statements`). This roadmap is not on main, so no old anchor needs to be kept.

## RT-ExtractionOfGaussianFlags~2b/C01 (small correction) — applied differently

1.1, Check "Order of the entries": the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22 are gone. The Check now computes inside C, with an object X with dim X > 0 (so id_X ≠ 0 by HyperfiniteLengthCategoriesPartIII §3.9(c)) and f = [[0, id], [0, 0]], g = [[0, 0], [id, 0]]. The 1.1 Dependencies drop §2.22.

**Why the reviewer is right.** HyperfiniteLengthCategoriesPartIII §2.22(a) gives an algebraic length category binary products only, "and no index types". Its §3.23(a) carries the calculus there only through §3.14, so matrix and entry of 1.1(b) are not defined in that setting.

**Why it was applied differently.** The reviewer proposed restating the Check as the ordinary 2 × 2 matrices of linear maps (Mathlib's finite biproducts). The computation can instead be made in the roadmap's own setting. Matrices whose entries are 0 and id_X on any object X of positive dimension tell the right order from the wrong one, just as scalar matrices did. The Check therefore tests 1.1(b) itself, not an analogue of it.

**Recomputed.** entry(g∘f)(k, i) = Σ_j n(k, j)∘m(j, i) is nonzero only at (k, j, i) = (2, 1, 2), which gives [[0, 0], [0, id]]. The rule with f and g exchanged, Σ_j m(k, j)∘n(j, i), is nonzero only at (1, 2, 1), which gives [[id, 0], [0, 0]], the entries of f∘g. The reversed factors, Σ_j m(j, i)∘n(k, j), are nonzero only at (k, i) = (2, 2) and give [[0, 0], [0, id]] again. The two results differ exactly when id_X ≠ 0, that is when dim X > 0. At dim X = 0 every map is 0, and the Check would test nothing.

**The Check of 2.5 and the related lines.** As the reviewer suggested, the Check of 2.5 now names §2.22(c) and §3.23(a): sums of maps and injectivity are §3.12(a) and §3.13, which §3.23(a) carries into every algebraic length category. Its Dependencies entry reads "in a Check only, HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23". Scope ("in a Check of 2.5: HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23") and the contracts (§2.22 "used in the Check of 2.5 only"; a new line for §3.23) follow.

## RT-ExtractionOfGaussianFlags~2b/N01 (format note) — applied

In the rewritten Check of 1.1 (b/C01 above) no field appears. The only letters left are the row index k ∈ K and the index types I, J, K, which are those of the opening of 1.1 ("I, J, K internal types small at G"). The field k and the "all objects k" clause are gone.

## RT-ExtractionOfGaussianFlags~2b/C02 (small correction) — applied

2.6, Check "The zero family is no certificate" gains "on a nonempty index set", and its (box) clause the condition r ≥ 0. New sentence: for I empty, (law) is asked only at v = w = 0, and F ≡ 0 is a certificate whenever r ≥ 0, dim V > 0 and f ≤ G.

**Checked.** For I = ∅ the only temperature is the empty map 0, and σ(0, 0) = 0. (cov), (keep+) and (keep−) compare 0 with 0 (the only permutation is the identity, and 1_∅ = 1_∅^(−1) = 0), so d = 0. (law) is the diagonal case of the preceding Check, which holds exactly when dim V > 0 and f ≤ G.

**Pattern: the box.** The zero flag const_0 is within [0, 0]. So it has box r if and only if r ≥ 0 (HyperfiniteLengthCategoriesPartIV §1.2: within [−r, r]); for r < 0 and dim V > 0, no flag has box r. The old Check said that F ≡ 0 satisfies (box) with no condition on r, which is now corrected. The Examples of Layer 2 now read "the zero family as a non-certificate on a nonempty index set". No other text of the README calls the zero family a non-certificate.

## RT-ExtractionOfGaussianFlags~2b/C03 (small correction) — applied

The 3.10 Dependencies entry gains HyperfiniteLengthCategories §§2.4, 2.5, 3.7, 3.8 and 4.9, HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 2.7, and HyperfiniteLengthCategoriesPartIII §3.9. The 3.10 *Needs:* line now names HyperfiniteLengthCategoriesPartIII in its closing clause.

What each section gives 3.10:
- HyperfiniteLengthCategories §2.4: the cells form an internal type.
- HyperfiniteLengthCategories §2.5: transfer in route (a).
- HyperfiniteLengthCategories §3.7(c): ⌈·⌉ and ℕˢ in (d).
- HyperfiniteLengthCategories §3.8: testable index of the picks in (c).
- HyperfiniteLengthCategories §4.9: legal families.
- HyperfiniteLengthCategoriesPartII §1.2: G-moderate.
- HyperfiniteLengthCategoriesPartII §2.6: res and R_G in mass(i).
- HyperfiniteLengthCategoriesPartII §2.7: legal maps f and h of R_G, (c); small at G, (d).
- HyperfiniteLengthCategoriesPartIII §3.9: the legal family v of subobjects in (b).

**Pattern repaired elsewhere.** The reviewer's criterion is a section whose own needs inside this roadmap do not bring in the owner of a notion its statement or route uses. The sections with no own needs are 1.1, 1.2, 2.3 and 3.10. Each was checked notion by notion against the owners that the Conventions ("Notation from the suppliers") assign. For the other sections, the check used the entries of the sections they need.
- 1.1 gains HyperfiniteLengthCategories §3.8 (the route's uniform G-tiny bound on a testable type) and HyperfiniteLengthCategoriesPartIII §3.9 (Sub X in 1.1(a), and dim U = 0 only for ⊥, used in the new Check). It also gains HyperfiniteLengthCategoriesPartIII §3.10 (the binary products X × Y of 1.1(d)). §3.10 joins the Conventions' notation list, Scope and a new contract line.
- 2.6 gains HyperfiniteLengthCategories §4.9 (a certificate is a legal family of flags). 1.2, the only section 2.6 needs, lists no legality section.
- 1.2 and 2.3 were complete. Sections 2.4, 2.5, 2.7–2.9 and 3.11–3.14 receive every notion through the sections they need (for instance, 3.11 receives testable types, [n] and lanes through 2.6).

All the added supplier sections are already cited elsewhere in the README, all are earlier in the merge order, and the gates report no cycle (below).

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, order of the entries | dim X = 1; dim X = 0; m(1, 2) = n(2, 1) = id_X | at dim X = 1, g∘f = [[0, 0], [0, id]], exchanged rule [[id, 0], [0, 0]], reversed factors [[0, 0], [0, id]]; at dim X = 0, id_X = 0, so every matrix is 0 and all three agree | the Check separates the rule from its exchange exactly when dim X > 0, which it assumes | rewritten in C |
| 1.1 Check, id_X ≠ 0 | X with dim X > 0 | range id_X = ⊤ and range 0 = ⊥; dim ⊤ = dim X > 0 = dim ⊥ (HyperfiniteLengthCategoriesPartIII §3.9(c)) | id_X ≠ 0 | none |
| 2.5 Check, id + id | 𝔽₂¹; 𝔽₂²; the zero space | (id + id)(1) = 0, so the kernel is 𝔽₂¹; kernel 𝔽₂²; kernel 0 | injective only on the zero object; sums and injectivity are §§3.12(a) and 3.13 of HyperfiniteLengthCategoriesPartIII, carried by its §3.23(a) | citation |
| 2.6 Check, zero family, I = {1} | v = 1_({1}), w = 0, a = 0 | left side avg tail(0, 0, 0)²/dim V = 0; σ² = log 2 = 0.693147; right side σ²/2 = 0.34657 | not a certificate | "nonempty" |
| 2.6 Check, zero family, I = ∅ | v = w = 0; a = 1, 0, −1; dim V = 1, f ≤ G | left side val max(res a, 0)²: 1, 0, 0; right side htail(0, a)² = max(a, 0)²: 1, 0, 0 | certificate; with dim V = 0 the left side is 0 against 1 at a = 1, and with f > G an a that is not G-moderate has res a = 0 | new sentence |
| 2.6 Check, (box) of 0 | r = 0, 1, −1 | const_0 within [0, 0], [−1, 1]; within [1, −1] needs ⊤ at t = 0 (t ≤ 1) and ⊥ at t = 0 (t > −1) | box r holds iff r ≥ 0 (when dim V > 0) | "For r ≥ 0" |
| Layer 2 heading and guide | the headlines of Layer 2 | 2.8 (extraction theorem) and 2.9(e) (stackable test) are in Layer 2; 1.2 (hinge moments) in Layer 1 | three headlines in total, two of them in Layer 2 | wording |
| 3.10 needs | its statement and route, clause by clause | (a) cells: internal type, small at G, G-moderate ends, res; (b) legal f, h into R_G, legal family of subobjects; (c) picks over a testable index; (d) ⌈(b − a)/d⌉ ∈ ℕˢ | every owner is now in the entry | entry and *Needs:* |

The Dependencies, Scope and contract additions state nothing new; each cited section was opened in its accepted design on board main (table below).

## Checks

**Elaboration.** `lake env lean packages/ExtractionOfGaussianFlags/Suggested.lean`, run from the content checkout, exits 0. It prints six warnings `declaration uses 'sorry'` (lines 68, 75, 83, 91, 95 and 103, one per theorem) and no other message. The file is unchanged in this round.

**Signatures.** A scratch copy of the file with `#check @name` for all eight declarations was elaborated once. The elaborated types are those of `signatures.md` and agree with 1.2(d). `0 ≤ t` (`gaussHinge_homogeneous`) and `0 < b` (`gaussTail_neg_le`) are explicit binders, and there is no `variable`. Nothing changed.

**Dependency check.**

```text
depcheck: 158 roadmaps, 827 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The reviews counted 157 roadmaps and 819 edges. The merge order has gained a roadmap since then, and the new citations are of roadmaps the README already cited.

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` lists the same six leads as before the edit:
- five are the HyperfiniteLengthCategories family, board designs with no folder;
- the sixth is StochasticOrders §4.6, this package's unit.

It finds no Lean name missing.

**Gate failures.** None were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes (accepted design on board main) | yes | (b) testable types; the route's uniform bound is over a testable type |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (accepted design on board main) | yes | (b) subobjects Sub X; (c) dim U = 0 if and only if U = ⊥, used for id_X ≠ 0 in the Check |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes (accepted design on board main) | yes | (b) X × Y with fst, snd and pairing, dim(X × Y) = dim X + dim Y; used in 1.1(d) |
| 2.5 | HyperfiniteLengthCategoriesPartIII §2.22 | yes (accepted design on board main) | yes | (c) finite-dimensional vector spaces over a field; Check only |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.23 | yes (accepted design on board main) | yes | (a) 3.12(a)–(e) and 3.13 of that roadmap hold in every algebraic length category; Check only |
| 2.6 | HyperfiniteLengthCategories §4.9 | yes (accepted design on board main) | yes | spaces, laws, plots and legal elements: the legal family F(v, l) |
| 3.10 | HyperfiniteLengthCategories §2.4 | yes (accepted design on board main) | yes | internal types: the cells of a grain |
| 3.10 | HyperfiniteLengthCategories §2.5 | yes (accepted design on board main) | yes | transfer, route of (a) |
| 3.10 | HyperfiniteLengthCategories §3.7 | yes (accepted design on board main) | yes | (c) ⌈·⌉ on ℝˢ with values in ℕˢ, for mesh(a, b, d) in (d) |
| 3.10 | HyperfiniteLengthCategories §3.8 | yes (accepted design on board main) | yes | testable types: the index of the family of grains in (c) |
| 3.10 | HyperfiniteLengthCategories §4.9 | yes (accepted design on board main) | yes | legal elements and families: cellAt, mass, picks, steps |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted design on board main) | yes | G-moderate ends, widths and meshes |
| 3.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted design on board main) | yes | (a)–(b) R_G and res in mass(i) = res right(i) − res left(i) |
| 3.10 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted design on board main) | yes | (c) legal maps f and h into R_G; (d) small at G for the cells |
| 3.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (accepted design on board main) | yes | (b) Sub V: the legal family v of subobjects of steps(s, v) |

The other citations of these sections are unchanged and were verified in both reviews' tables.

## Maintainer notes

- No name of this roadmap changed, no Lean declaration was added, removed or retyped, and no section id changed. Only the words of the Layer 2 heading changed; its id and subject did not. No other roadmap links to its anchor.
- Ownership against open pull requests: this round adds no construction. Every new citation is of a supplier the README already cited (HyperfiniteLengthCategories and its Parts II and III, accepted designs on board main).
- Sources: no source was added or fetched, `sources.toml` is unchanged, and there is no `needs-references.toml` request.
- Untrusted text: the two reviews contain no instruction beyond their remarks, and nothing suspicious.

## Beyond the filed text

- 1.1: the Check "Order of the entries", now computed in C with the entries 0 and id_X.
- 2.6: the zero-family Check, with its condition r ≥ 0 and the case of an empty index set.
- 2.5: the Check's citation of HyperfiniteLengthCategoriesPartIII §3.23.
- New Dependencies entries:
  - 1.1: HyperfiniteLengthCategories §3.8 and HyperfiniteLengthCategoriesPartIII §§3.9 and 3.10;
  - 2.6: HyperfiniteLengthCategories §4.9;
  - 3.10: the nine sections listed under b/C03.
- The contracts of HyperfiniteLengthCategoriesPartIII §§3.10 and 3.23.

## Doubts about the filed text

None.

## Filed text

| Filed section | Here | Outcome |
| --- | --- | --- |
| §1 | 1.1 | same: statement unchanged; only a Check and the Dependencies entry changed |
| §5 | 2.5 | same: statement unchanged; only a Check's citation and the Dependencies entry changed |
| §6 | 2.6 | same: statement unchanged; only a Check and the Dependencies entry changed |
| §10 | 3.10 | same: statement unchanged; only the Dependencies entry and the closing clause of the *Needs:* line changed |
