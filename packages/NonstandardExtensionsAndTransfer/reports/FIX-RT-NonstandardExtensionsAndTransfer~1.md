# FIX-RT-NonstandardExtensionsAndTransfer~1

Repair of red-team round 1, passes a (`RT-NonstandardExtensionsAndTransfer~1a`) and b
(`RT-NonstandardExtensionsAndTransfer~1b`), both of head 942c40e and both with the verdict
"accepted".

Neither review raises a finding (no R or F item). Review a lists four small corrections (C01–C04)
and two format notes (N01–N02); review b lists two small corrections (C01–C02) and one format note
(N01). a/C04 and b/C02 are the same remark and are settled once. Every correction and note was
checked against the sources, the board's filed texts and the pinned libraries, and all are
applied. One (a/C04 = b/C02) is applied in the second of the two forms the reviews offer (keep the
hypotheses and say why in the docstrings), because the filed text carries them. None is disputed.
Each item has its own section below; the table after them gives the evidence checked for each.

## RT-NonstandardExtensionsAndTransfer~1a/C01 (small correction) — applied

Downstream consumers: "HyperfiniteLengthCategories (Parts I–VI), … cite" → "The planned roadmaps
HyperfiniteLengthCategories (Parts I–III, V and VI), SimultaneousNearMinimizers and
VerticalFluxReductionPartII cite". The filed text and triage of Part IV never name this roadmap;
those of the others do.

## RT-NonstandardExtensionsAndTransfer~1a/C02 (small correction) — applied

Layer 0 opening and Scope and ownership: "belong to the valuation theory of ordered fields, with
its convex valuation rings" → "… in the roadmap ValuationsOfOrderedFields and its layer on convex
valuation rings" (its filed Scope, Layer 2). The reviewer's "not yet in the tree" clause is left
out as process narrative. Dependency-check counts unchanged.

## RT-NonstandardExtensionsAndTransfer~1a/C03 (small correction) — applied

§1.14(d): the clause restating the definition of proper → "in particular they are nonstandard
extensions. Properness is not inherited: the diagonal image of a proper ultrapower is an
elementary substructure that is not proper". Same pattern in §5.15(d): "is proper as soon as …" →
"which need not be proper: d(𝔉) is the trivial extension".

## RT-NonstandardExtensionsAndTransfer~1a/C04, RT-NonstandardExtensionsAndTransfer~1b/C02 (small correction) — applied

Applied in the "keep, and explain" form, since filed §§8 and 11 carry κ infinite and X nonempty.
The docstrings of `nonempty_iInter_of_isGood`, `stdPart_hsum_linear` and `residue_hsum_le_of_null`
now say the hypothesis is the README's setting and why the conclusion holds without it (X = ∅:
every sum is 0; finite K: `hfip Finset.univ`). No signature changed.

## RT-NonstandardExtensionsAndTransfer~1a/N01 (format note) — applied

§3.4 source sentence: "(a)–(d) are DGL, Propositions 2.66 and 2.67, p. 19, and GN, Theorems
8.24–8.27" → "(a) and (b) are DGL, Propositions 2.66(2)–(3) and 2.67, p. 19; (c) and (d) are GN,
Theorems 8.24–8.27, pp. 53–54", each GN theorem matched to its clause (checked at GN lines
2247–2271, DGL lines 1111–1124).

## RT-NonstandardExtensionsAndTransfer~1a/N02 (format note) — applied

Conventions, Sources: "Hull.lean, declaration sequence_bound" → "declaration
Stage.sequence_bound", the name Saturation.lean calls (OAI26lib line 27); the same change in the
`sources.toml` version note.

## RT-NonstandardExtensionsAndTransfer~1b/C01 (small correction) — applied

§4.7 source paragraph: "DGL, Definition 2.73, p. 20; the route is this roadmap's" → DGL Definitions
2.71 and 2.73, p. 20, and Theorem 2.78, p. 21 (countable saturation along non-principal
ultrafilters on ℕ, extended there to countably incomplete ones); the route for arbitrary countably
incomplete U stays this roadmap's. References and `sources.toml` locator updated.

## RT-NonstandardExtensionsAndTransfer~1b/N01 (format note) — applied

5.15 *Needs:* and the Layer 5 Dependencies: "0.13, 1.14, 2.3, …" → "0.13, 1.1, 1.2, 1.14, 2.3, …",
since §5.15(d) and its route cite §1.1(d) and §1.2(d). The section check finds no cycle.

## Evidence for the small corrections and format notes

| item | verified against | change (old → new) |
|---|---|---|
| RT-NonstandardExtensionsAndTransfer~1a/C01 | `packages/HyperfiniteLengthCategoriesPartIV/filed.md` and `target.md` do not name this roadmap; Parts I–III, V, VI, SimultaneousNearMinimizers and VerticalFluxReductionPartII do. Each exists only as a filed target on the board. | Downstream consumers: "HyperfiniteLengthCategories (Parts I–VI), … cite" → "The planned roadmaps HyperfiniteLengthCategories (Parts I–III, V and VI), SimultaneousNearMinimizers and VerticalFluxReductionPartII cite". |
| RT-NonstandardExtensionsAndTransfer~1a/C02 | `packages/ValuationsOfOrderedFields/filed.md`, Scope: "Layer 2 (§§3–5): convex subrings are valuation rings, and the order they induce on residue fields". | Layer 0 opening and Scope and ownership: "belong to the valuation theory of ordered fields, with its convex valuation rings" → "… of ordered fields, in the roadmap ValuationsOfOrderedFields and its layer on convex valuation rings". The reviewer's clause "states it meanwhile because that one is not yet in the tree" is left out: it narrates process and would go stale. The layer is named by its subject, not by its number, because the filed text's numbering may change in that roadmap's README. In three paired runs the dependency check gave the same counts with and without the mention (112 roadmaps, 508 edges, 0 problems), so it creates no edge. |
| RT-NonstandardExtensionsAndTransfer~1a/C03 | §1.14 defines "proper" as *ℕ ≠ e(ℕ), so the clause restated the definition. | §1.14(d): "…, proper exactly when its sort ℕ has an element outside e(ℕ)" → "…; in particular [the §1.1(d) substructures] are nonstandard extensions. Properness is not inherited: the diagonal image of a proper ultrapower is an elementary substructure that is not proper (Examples below)". One route sentence added (§1.1(b), §1.2(d), both already on its *Needs:* line). Same pattern in §5.15(d): "is proper as soon as its sort ℕ has an element outside d(ℕ)" → "which need not be proper: the diagonal image d(𝔉) is the trivial extension". |
| RT-NonstandardExtensionsAndTransfer~1a/C04, RT-NonstandardExtensionsAndTransfer~1b/C02 | Recomputed below: for X = ∅ every `hsum` is 0 and all five conclusions hold; for finite K the conclusion is `hfip Finset.univ`. Filed §11 says "X a nonempty hyperfinite set" and filed §8 says "for an infinite cardinal κ". | Applied in the "keep, with a word in the docstring" form. Dropping `hX` or `[Infinite K]` would make the Lean more general than the README, and the README carries the filed setting, which a repair departs from only to correct a false statement. Docstrings of `nonempty_iInter_of_isGood`, `stdPart_hsum_linear` (covering `stdPart_hsum_mono` and `stdPart_hsum_sq_le`) and `residue_hsum_le_of_null` (covering `exists_null_of_hsum_mem_nonunits`) now say the hypothesis is the README's setting and why the conclusion also holds without it. No signature changed. |
| RT-NonstandardExtensionsAndTransfer~1a/N01 | GN line 2247 (Thm 8.24, overflow in *ℝ), 2254 (8.25, underflow), 2260 (8.26, internal induction), 2271 (8.27, prolongation; printed pp. 53–54). DGL lines 1111–1124: Props 2.66(2)–(3) and 2.67(1)–(2), printed p. 19. | §3.4 source sentence: "(a)–(d) are DGL, Propositions 2.66 and 2.67, p. 19, and GN, Theorems 8.24–8.27" → "(a) and (b) are DGL, Propositions 2.66(2)–(3) and 2.67, p. 19; (c) and (d) are GN, Theorems 8.24–8.27, pp. 53–54 (internal induction 8.26, overflow and underflow in *ℝ 8.24–8.25, infinitesimal prolongation 8.27)". |
| RT-NonstandardExtensionsAndTransfer~1a/N02 | OAI26lib (Saturation.lean) line 27 calls `Stage.sequence_bound`. | Conventions, Sources: "Hull.lean, declaration sequence_bound" → "declaration Stage.sequence_bound"; same name in the `sources.toml` version note. |
| RT-NonstandardExtensionsAndTransfer~1b/C01 | DGL line 1156 (Definition 2.71, printed p. 20), line 1197 (Theorem 2.78: countable saturation of the ultrapower model along every non-principal ultrafilter on ℕ, printed p. 21, under the running head of §8), proof lines 1199–1209 (a diagonal choice τ(n) ∈ T_1(n) ∩ … ∩ T_n(n)), and line 1210 (the result extends to every countably incomplete ultrafilter on any I). | §4.7 source paragraph: "DGL, Definition 2.73, p. 20; the route is this roadmap's" → "DGL, Definitions 2.71 and 2.73, p. 20. For an ultrafilter on ℕ that is not principal, (a) is DGL, Theorem 2.78, p. 21, proved there by a diagonal choice of the same kind, with the remark after its proof that it extends to every countably incomplete ultrafilter; the route for an arbitrary countably incomplete U is this roadmap's". Definition 2.71 and Theorem 2.78 added to the DGL entry of References and to the `sources.toml` locator. |
| RT-NonstandardExtensionsAndTransfer~1b/N01 | §5.15(d) and its route cite §1.1(d) and §1.2(d). | 5.15 *Needs:* and the Layer 5 Dependencies: "0.13, 1.14, 2.3, …" → "0.13, 1.1, 1.2, 1.14, 2.3, …". The section check finds no cycle. |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.14(d), properness not inherited | U on ℕ not principal, 𝔐 = *𝔉, N = d(𝔉); 𝔐 the trivial extension | *𝔉 is proper: [i ↦ i] ∉ d(ℕ) (§1.2(d)). d(𝔉) is elementary in *𝔉 by §1.1(b); its sort ℕ is d(ℕ) = e(ℕ), so it is not proper. For the trivial 𝔐, N = 𝔐 and neither is proper. | true | new text |
| §1.14(d), first claim (unchanged) | N = 𝔐; N = d(𝔉) | the composite e followed by the inclusion is e, or d itself; both elementary | true | none |
| §5.15(d), last sentence | same instances | d(𝔉) with e = d is isomorphic to the identity of 𝔉, which is not proper; *𝔉 with U countably incomplete is proper | true | new text |
| §3.4 citation split | GN 8.24 (A ⊆ *ℝ internal, a > n for every n gives an infinite a); 8.25 (A ⊆ (*ℝ)_{>0}, a < every infinite n gives a finite element); 8.26; 8.27. DGL 2.66(2) B ∩ ℕ infinite; 2.66(3) ℕ ⊆ B gives [1, α] ⊆ B; 2.67(1), (2) | 8.24, 8.25 are the first two sentences of (d); 8.26 is (c); 8.27 is the prolongation of (d). 2.66(2)–(3) is (a), whose second claim has {0, …, N} where DGL has [1, α]. 2.67 is (b). DGL 2.66(1) (A ⊆ ℕ standard) is not used. | citation now exact | new text |
| §4.7, DGL Theorem 2.78 | U on ℕ not principal; U principal | DGL's theorem covers the first; the second is countably complete, where (b) shows (a) fails, and DGL assumes non-principal | consistent with (a), (b) | new text |
| `stdPart_hsum_linear`, docstring remark (X = ∅) | `hyperfiniteSet U S = ∅` | Then S i = ∅ for U-most i: otherwise choose x i ∈ S i on a member of U, and [x] lies in the set. So every `hsum U S _` is 0. Conclusions: \|0\| ≤ C·0 = 0, and st 0 = 0 = st a·0 + st b·0. | true | docstring only |
| `stdPart_hsum_mono`, `stdPart_hsum_sq_le` (X = ∅) | same | 0 ≤ 0; 0² = 0 ≤ 0·0 | true | none |
| `residue_hsum_le_of_null` (X = ∅) | same | conclusion 0 ≤ 0, first disjunct | true | docstring only |
| `exists_null_of_hsum_mem_nonunits` (X = ∅) | same, ν = germ of ∅ | `internalSet U ν = ∅ ⊆ ∅`; the weighted sum is 0, and 0 ∈ `A.nonunits` (valuation 0 < 1); the last clause is vacuous | true | none |
| `nonempty_iInter_of_isGood`, docstring remark (finite K) | K finite; K empty | `hfip Finset.univ` gives `(⋂ α ∈ univ, X α).Nonempty`, which is `(⋂ α, X α).Nonempty`. For K empty, `hfip ∅` says the germ type is nonempty, and ⋂ over K is all of it. | true | docstring only |
| Downstream consumers | the filed texts of the eight named packages | Part IV: 0 mentions of this roadmap in `filed.md` and in `target.md`; the others: 2–4 in `filed.md` | corrected list true | new text |

Every Check and Example that uses the objects changed was recomputed. The Layer 1 Example "the image of the diagonal … not proper" agrees with the new §1.14(d). The §5.15 Check "Properness cannot be dropped in (b)" is unaffected. The §4.7 Checks are unaffected, since no statement changed.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at the head of its open pull request (heading "5.1 A diagonal choice") | yes: any filter l, n → ∞ along l, nonempty X_i, P_m(i) decreasing and nonempty for l-most i; a family in P_m(i) for l-most i, for every m | route of (a); citation unchanged |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of its open pull request | yes: a map I → ℕ tending to infinity along a countably incomplete ultrafilter | unchanged |
| 4.7 | SaturationAndQuantifierElimination §0.4 | yes, on main ("0.4 Ultraproducts") | comparison only | unchanged |
| 4.7 | MetricUltraproductsOfNormedRings §5.3 | yes ("5.3 Countable saturation for norm conditions") | comparison only | unchanged |
| 5.15 | none (new needs are §§1.1 and 1.2 of this roadmap) | — | — | — |

## Checks

Elaboration (`lake env lean` on `packages/NonstandardExtensionsAndTransfer/Suggested.lean`, run from
the content checkout): no errors. There are exactly ten warnings `declaration uses 'sorry'`, at the
ten theorems (lines 50, 60, 94, 113, 132, 147, 165, 181, 202, 221).

`#check @` of all 16 declarations in one scratch copy: every elaborated type is as before. Only
docstrings changed, and each type matches its README statement binder for binder.
`nonempty_iInter_of_isGood` keeps `[Infinite K]`, and the five Layer 5 theorems keep
`(hyperfiniteSet U S).Nonempty`, as the docstrings now explain. No section `variable` exists, so no
binder can be lost.

Dependency check:

```
depcheck: 112 roadmaps, 508 edges, 0 problem(s)
```

The final run on the repaired README gave `depcheck: 111 roadmaps, 506 edges, 0 problem(s)`. The
counts drift between runs for the same file (111–112 roadmaps, 505–508 edges, always 0 problems):
the open pull-request heads the check reads vary. In three paired runs, the README as it was before
this repair and the repaired README both gave 112 roadmaps, 508 edges, 0 problems. No UPWARD,
CYCLE or `moved:` line appeared in any run.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 23bfa2adb9a6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## For the maintainer

- No Lean name changed and no section id changed. Nothing other roadmaps cite is affected.
- `additions.json`, `design/plan.json` and `metadata.toml` are unchanged. The one planned statement
  stays section 0.13 of this roadmap, whose text now names ValuationsOfOrderedFields (a filed target
  on the board, not on main and not in the merge order) as the roadmap it belongs to. When that
  roadmap is placed, one of the two must cite the other (review b raises the same point for the
  human reviewers).
- The "For the human reviewers" sections of both reviews (scope, licence) were not acted on, as
  the brief requires.
- No source was fetched. The two new DGL locators are in the cached copy that `sources.toml`
  already records. `needs-references.toml` was not written.

## Beyond the filed text

- DGL, Definition 2.71 and Theorem 2.78 cited in §4.7 (opened: DGL extraction lines 1156 and 1197–1211).
- §1.14(d) and §5.15(d), both sections beyond the filed text: the clause restating the definition
  of proper is replaced by the remark that properness is not inherited, with the diagonal witness.
- Docstring remarks in `Suggested.lean` on the hypotheses `hX` and `[Infinite K]`.
- The name ValuationsOfOrderedFields and its layer on convex valuation rings in Layer 0 and in
  Scope and ownership.

## Filed text

| Filed | Where in the roadmap | Status |
|---|---|---|
| §4 | 3.4 | same statement. Only the source sentence changed (which clauses DGL and GN state). |
| §7 | 4.7 | same statement. Source paragraph gains DGL Definition 2.71 and Theorem 2.78. |
| §8 | 4.8 | same: κ infinite kept, as filed; the Lean docstring of `nonempty_iInter_of_isGood` says so. |
| §11 | 5.11 | same: "X a nonempty hyperfinite set" kept, as filed; the Lean docstrings say so. |
| Neighbours (ValuationsOfOrderedFields citations) | Layer 0 opening, Scope and ownership | reworded: the facts carried as 0.13 are now said to belong in ValuationsOfOrderedFields, in its layer on convex valuation rings, the roadmap the filed text names. |
