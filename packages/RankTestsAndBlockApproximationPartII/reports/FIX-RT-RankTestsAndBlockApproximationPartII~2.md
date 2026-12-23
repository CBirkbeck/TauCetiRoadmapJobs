# FIX-RT-RankTestsAndBlockApproximationPartII~2: red-team round 2 repaired

Both passes raise one finding, and it is the same finding. It is settled once below. Every small correction and format note of the two passes is applied, one of them differently (listed after the finding). Only `packages/RankTestsAndBlockApproximationPartII/README.md` changed. `Suggested.lean`, `additions.json`, `additions/`, `sources.toml`, `metadata.toml` and `design/plan.json` are untouched.

## RT-RankTestsAndBlockApproximationPartII~2a/F01, RT-RankTestsAndBlockApproximationPartII~2b/F01 (P2) — applied

1.1, Check "The bound is not sharp": "not the union of #K or fewer proper subspaces. Indeed, take a cover … in which no member is redundant" → "not the union of n proper subspaces when n is finite and n ≤ #K. Indeed, a finite cover … contains one in which no member is redundant … at least #K + 1 members, more than n", plus the control "for K infinite, K² is the union of its #K lines".

The witness holds. ℚ² is the union of its lines through 0, and there are ℵ₀ = #ℚ of them. For every infinite K the lines through 0 in K² number #P¹(K) = #K + 1 = #K. The old sentence was therefore false for every infinite field. The corrected sentence asks the cover to be finite, which is all that 1.1 needs, since its I is finite.

The same pattern, repaired elsewhere: under `## Exact supplier contracts`, `### From Mathlib`, the line for `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` read "not the union of fewer than #K proper subspaces". That is also false for infinite families: ℝ^(ℕ) is the union of the ℵ₀ < #ℝ proper subspaces ℝ^n. The pinned lemma (`Mathlib/Algebra/Module/Submodule/Union.lean`, line 33) takes a `Finset` `s` with `s.card < ENat.card K`, and the line now reads "not the union of finitely many proper subspaces, fewer than #K in number". The other mentions (the Summary, the route of 1.1, the Layer 1 Dependencies, Scope and ownership) already said "finitely many" or "#I < #K" with I finite, and need no change.

## Small corrections and format notes

All applied; none is disputed.

- **~2a/C01** (the Summary leaves out the field hypothesis): "This roadmap proves that a good code determines …" → "This roadmap proves that, over a field with at least 2d elements, a good code determines …". This agrees with 5.3 and 6.4.
- **~2a/N01** (5.5 and 5.6 do not list 5.3): 5.3 is added to both needs lines and to the Layer 5 Dependencies paragraph. 5.3 needs 1.1, 5.1 and 5.2 only, so this makes no cycle.
- **~2a/N02** (second Check of 2.3): it now opens "For mB > 0, …". For m = 0 the product of r ≥ 1 copies is the zero corner, and the classes of the r unit vectors are 0, not a basis.
- **~2b/C01** (t^I ≅ t for a one-point I is not stated anywhere):
  - 6.1, first item: added "and t^I ≅ t when I is a point".
  - Route of 6.1: added Mathlib `LinearEquiv.funUnique` (`Mathlib/LinearAlgebra/Pi.lean`, line 538: `(ι → M) ≃ₗ[R] M` for `[Unique ι]`, evaluation at the point). Copies are `Tuple.pi fun _ => t`, with operators acting coordinatewise, so evaluation intertwines them.
  - 6.1, Locator: added that this isomorphism is not in the library. OAI26lib `Iter.desc` (Extraction/Proof.lean) takes the product over `Unit` as it comes.
  - Also added in: the 6.1 needs line, the Mathlib contract, and the Conventions list of forms with no counterpart in the library. The sentence on why the other items are stated here now reads "because 6.2 and 6.3 use them".
  - The pattern was repaired where the isomorphism is used:
    - the route of 6.2(c) now reads "Let u ≅ v and take I a point. Then v^I × x ≅ v × x ≅ u × x (6.1), and approximability passes to isomorphic tuples";
    - the route of 6.3, first rule: "isomorphic to the product over a point of the tuple of F, hence to the tuple of F (6.1)". 6.1 is added to the 6.3 needs line and to the Layer 6 Dependencies;
    - the Check "One summand" of 5.7 says the same in words, citing nothing later than Layer 5.
  - RankTestsAndBlockApproximation §1.1 at its open head has (t^J)^I ≅ t^K and the compatibility of ≅ with products, but not this isomorphism. So the Scope sentence "which, of these, states only the compatibility of ≅ with products" stays true.
- **~2b/C02** (comparison table, row "Comparison of tuples"): "with errors on a common subspace" → "with errors that are zero on a common subspace of codimension O(Nd³/P)". This matches Definition 11.5, p. 55 (OAI26TCD lines 2758–2761) and the filed §14(3).
- **~2b/N01** (the Check "One copy" of 3.5 uses 4.4): applied differently. The note asks to list 4.4 on the needs line of 3.5. That would make a Layer 3 section need a Layer 4 section, only for a Check. Instead the Check now states its hypothesis: "When D is known to be good of rank r as well, (agree) gives the same through nearness …". It needs nothing beyond 3.4 and RankTestsAndBlockApproximation §§1.2–1.3, which are already on the line.

## Checks

- **Elaboration.** `lake env lean packages/RankTestsAndBlockApproximationPartII/Suggested.lean`, run from the content checkout: exit 0. There are 11 warnings "declaration uses `sorry`" (lines 55, 142, 153, 164, 467, 473, 479, 485, 495, 505, 513) and no error. The file is unchanged this round.
- **Signatures.** I put `#check @name` for every named declaration (48 names; the 6 instances are anonymous) after a copy of the file in one scratch file, and elaborated it once: exit 0. The eleven theorem types agree with their README statements:
  - 1.1: `Fintype I`, finite-dimensional targets of one `finrank n`, surjective maps, and `↑(Fintype.card I) < ENat.card K`.
  - 2.3(a) and 2.4: `Laws`, `Size` and `0 < m * B`.
  - 4.2: `D.Laws q`.
  - 6.4: `↑(2 * d) ≤ ENat.card k`.
  - 6.5(a): both codes good of rank r.
  - 6.5(c), second claim: `[Fintype I] [Nonempty I]`.

  No binder is missing and nothing changed. The transcript supplied in the scratch folder had failed on its own namespacing; this run does not.
- **Dependency check:**

```
depcheck: 92 roadmaps, 383 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

- **Section check:**

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 45d1ff1f76847fbc39ff80559f86b4490611a4d2 for 'TauCetiRoadmap/DefectOfValuedFields/Suggested.lean'
error: invalid object 100644 45d1ff1f76847fbc39ff80559f86b4490611a4d2 for); nothing was checked, and this is not a finding against the roadmap
```

The check is unavailable: it failed before checking anything. I wrote no check of my own. The new edges inside the roadmap (5.5 → 5.3, 5.6 → 5.3, 6.3 → 6.1) all point to earlier sections whose own needs lines do not reach back (5.3 needs 1.1, 5.1 and 5.2; 6.1 needs only RankTestsAndBlockApproximation and Mathlib).

## Gate failures

- **section-check=1** ("no copy of the content checkout to check in: error: invalid object 100644 45d1ff1f… for 'TauCetiRoadmap/DefectOfValuedFields/Suggested.lean'"). Nothing in the roadmap was changed for it, as its rule says. I re-ran the section check after my edits and it failed in the same way (output above). The object is present in the content checkout itself: `git cat-file -t 45d1ff1f…` gives `blob`, and `git ls-tree HEAD` lists it at that path. The failure is therefore in the copy of the checkout that the check makes, which is the worker's to repair.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check, finite covers: n proper subspaces, n finite, n ≤ #K, do not cover | 𝔽₂² with 2 lines; 𝔽₃² with 3 lines; n = 0; n = 1; V = 0 | 2 lines hold 1 + 2·1 = 3 of 4 vectors, and the count needs ≥ 3 = #K + 1 > 2 members; 3 lines hold 1 + 3·2 = 7 of 9; the empty family covers ∅ ≠ {0}; one proper subspace misses a vector; 0 has no proper subspace | holds | the Check now says it |
| 1.1 Check, the bound #K + 1 | 𝔽₂² with its 3 lines; 𝔽₃² with its 4 lines | 3 = #K + 1 lines cover 1 + 3·1 = 4; 4 lines cover 1 + 4·2 = 9 | the count is sharp | none |
| 1.1 Check, finiteness needed (new control) | ℚ²; K infinite, K² | lines through 0: ℵ₀ = #ℚ; #P¹(K) = #K + 1 = #K, and every nonzero vector lies on its line | the infinite union covers | added as a control |
| 1.1 itself, with #I ≤ #K | I = 3 lines of 𝔽₂² (#I = 3 > 2); I = 2 lines of 𝔽₂² | no complement; the third line is a complement, and the 2 preimages of the route do not cover by the finite count | consistent with the Check | none |
| Mathlib contract of `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` | ℝ^(ℕ) = ⋃ ℝ^n; the lemma's `Finset` form | ℵ₀ < #ℝ proper subspaces cover, so the old line was false; the lemma has `s.card < ENat.card K` with `s` finite | the new wording matches the pin | corrected |
| Summary sentence with #k ≥ 2d | d = 2 over 𝔽₃ and 𝔽₄ | 3 < 4: no claim; 4 ≥ 4: 6.4 applies | agrees with 5.3 and 6.4 | corrected |
| 2.3, second Check, mB > 0 | A_(2,2)^r; r = 0; m = 0 | dim 4r = rmB and head k^r with the standard basis; the zero corner with the empty basis; for m = 0 and r ≥ 1 the unit vectors are 0 in J/𝔪J = 0 | holds for mB > 0 only | hypothesis added |
| 3.5 Check "One copy" | n = 1, φ : A → D an isomorphism, D good of rank r | (descent): E(A) approximable with e + 1/N; (agree), with the inverse isomorphism D → A site-injective (or by symmetry of nearness, Part I §1.2): E(D) is (1/N)-near E(A), and the near rule gives e + 1/N | the two agree | conditional stated |
| 6.1, t^I ≅ t for I a point | t on k² with op = J_2, I = {∗}; I = ∅; I of two points | funUnique(op^I w) = op(w(∗)) = op(funUnique w); dim 0 ≠ 2 (∅ excluded); dim 4 ≠ 2 (two points excluded) | holds exactly for a point | added |
| 6.1, Check "Dimensions" at a point | I = {∗}, J = ∅ | dim t^(I ⊔ J) = 1·dim t = dim(t^I × t^∅) = dim t + 0 | agrees with the new item | none |
| 6.2(c), route | u ≅ v, I = {∗}, any x | v^{∗} × x ≅ v × x (new item and product compatibility, Part I §1.1) ≅ u × x; Part I §1.3 "approximability passes to isomorphic tuples" | complete | route written out |
| 6.3, first rule | n = 1, F a frame of A, A ≅ D | 5.7(b) over I = {∗} gives Π_{∗} tuple(F) ≅ tuple(G); with the new item, tuple(G) ≅ tuple(F); then 6.2(c) | complete | route step added |
| 5.7 Check "One summand" | one isomorphism A → D | product over a point ≅ its factor, by evaluation | holds | reworded |
| comparison row, Definition 11.5 | OAI26TCD lines 2758–2761 | "additive errors vanishing on a common subspace of codimension at most C₀Nd³/P" | the row now says the errors are zero there | corrected |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes, at its open head | yes: maps of tuples | unchanged citation |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: δ-nearness through a map and a subspace | unchanged citation |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: "Products of termwise isomorphic families are isomorphic"; "Isomorphic tuples are 0-near"; composition of nearness | the new item is this roadmap's; §1.1 has (t^J)^I ≅ t^K only |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: "approximability passes to isomorphic tuples, to larger errors and to copies"; the splitting and descent rules | unchanged citation |

## For the maintainer

- No Lean name and no section id changed, and `Suggested.lean` is untouched. The consumers' citations (TwistedBundlesAndHermitianPencilsPartIV and PartV cite 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5) are unaffected.
- The needs lines of 5.5, 5.6 and 6.3 gained edges inside the roadmap (to 5.3, 5.3 and 6.1).
- The new item of 6.1 belongs with RankTestsAndBlockApproximation §1.1, like the other items of 6.1. That roadmap is still a pull request, so the item is stated here, and 6.1 already says where it belongs.
- The section check could not run (see Gate failures); the worker's copy of the content checkout needs repair.
- The notes for the human reviewers (scope and licence) are untouched.

## Beyond the filed text

- 6.1: the isomorphism t^I ≅ t for I a point, with Mathlib `LinearEquiv.funUnique`. The route of 6.2(c) is written out with it.
- 1.1, Check "The bound is not sharp": the control "for K infinite, K² is the union of its #K lines".

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §10(a) | 1.1, its Check "The bound is not sharp" | same: the statement is untouched; the Check now speaks of finite covers |
| §2(b) | 2.3, its second Check | same (Check wording only) |
| §6(a) | 3.5, its Check "One copy" | same (Check wording only) |
| §10(e), §11 | 5.5 and 5.6, their needs lines | same |
| §12(b) | 5.7, its Check "One summand" | same (Check wording only) |
| §13(a)–(b), with their route ("Part I §1, Facts"; "§12(b) with one summand gives a frame of D whose tuple is isomorphic to that of F") | 6.1, 6.2(c), 6.3 | same: the step through t^I ≅ t for I a point, implicit in the filed route, is stated in 6.1 and cited in 6.2(c) and 6.3 |
| §14(3) | Scope and ownership, comparison table, row "Comparison of tuples" | reworded: "errors that are zero on a common subspace", as the filed "errors vanishing on a common subspace" says |
