# Review of RestrictionSpacesOfStationsPartII (pull request #9230 at c369113)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one changed line, the witness "A positive shift shrinks" of the Conventions, now carries the hypotheses of the clause it cites and is true as written, and the description now names the three HyperfiniteLengthCategories roadmaps as suppliers that must reach main first; both small corrections of the previous review are repaired, and the title and description agree with this head. One format note is carried, not blocking; two facts are left to the human reviewers.

## N01 — The route of 4.21(a) builds by hand a subring that Mathlib's ring of integers of ℂ_p gives.

The functions f with |v(f(σ))| ≤ 1 for all σ and v are the intersection, over σ and v, of the preimages of Mathlib's `PadicComplexInt` (Mathlib.NumberTheory.Padics.Complex) under f ↦ v(f(σ)). The route and "Already in the library" could name it; the README does not mention the declaration.

## Previous findings

- C01 — repaired: the description now says the three HyperfiniteLengthCategories roadmaps "supply the internal types, the scales, the residue field R_G and the length categories", are cited 78 times, and "must reach main first".
- C02 — repaired: "≤ 0 for e ∈ ℕˢ with load(e) moderate at d, live s and p in the menu (3.11(21)–(22), with unit ≥ 0 by 3.8(1))" (Conventions, line 41). No new problem.
- N01 — not repaired: the README still does not name `PadicComplexInt`; written again above as a format note.

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| Conventions, "A positive shift shrinks" (changed), against 3.11(21)–(22), 3.8(1) and the first Check of 3.11 | band (1, 2), t = 1, p = 2: e = n; e = 1; unit = −1; e with load not moderate at d | ν_s = 1/2; e = n: fare log 2, cost −0.3466·unit ≤ 0; e = 1: fare·ν tiny, cost 0; unit −1 gives +0.3466, so 3.8(1) is needed | 3.11(22) at m = canon (valid, 1.6(b)) with (21): cost = 0 − unit·res(fare·ν_s); twist(canon, e) valid iff load(e) moderate at d (1.6(a)); off the valid modes the page fixes nothing | true with the stated hypotheses | none |
| 4.21(a) `IsTensorLiftAt.norm_le_one` (N01) | elaboration at this head | binders p, Fact, K, Field, f, hf, σ, v in its own signature | `PadicComplexInt` at Mathlib/NumberTheory/Padics/Complex.lean exists at the pin | true; unchanged | none |

The rows for the untouched statements stand as in the previous review, of `8a7fff1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (changed bullet) | no other roadmap; 3.11(21)–(22) and 3.8(1) of this roadmap | this head | yes | 3.8(1) is unit ≥ 0; 3.11(22) has "load(e) moderate at d" |

- Change since `8a7fff1`: one line of the README (Conventions); no section, target, source, layer or Lean statement added or changed; nothing outside the folder.
- Sign of the witness: fare(p, e) = e·log p/n ≥ 0 for e ∈ ℕˢ (1.2(a)), ν_s = s.t·(1/s.a − 1/s.b) ≥ 0, res monotone, unit ≥ 0 by 3.8(1); the second half of the bullet agrees with the first Check of 3.11.
- Description against the head: 78 citations of the three HyperfiniteLengthCategories roadmaps counted on the *Needs:* lines, in every section but 3.10 and 4.21; they stand before this roadmap in the merge order, and are neither on main nor in an open pull request; twenty-seven operations (2.7(a)), wraps of length at least 2B (5.20(c)), three Lean declarations, folder of three files, all as the description says. No sentence contradicted, no change left unstated.
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 151 roadmaps, 789 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)". `metadata.toml` has `core = true` under math.NT.
- Elaboration: `Suggested.lean` gives one warning, "declaration uses `sorry`"; no `set_option`, no sorried data, specific imports; the file is unchanged since `8a7fff1`.
- Fingerprints: the roadmap is new, no unit changes fingerprint.
- Filed text: one paragraph compared (the changed Conventions bullet, against §11 of board issue 41561, which states clause (22) with the same hypothesis); departures: none.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartV and GlobalAndLocalRegisters (no roadmap on main is listed); the change adds no object. As in the previous review: lattice modes, T_p(K), tensor lifts, tensor units and universal orders are owned by RestrictionSpacesOfStationsPartIV §0.23 and recalled here; printings, plates and the pages are owned by this roadmap. Nothing else shared.

Source independence: changed passages only; 1 passage compared with 1 source (OAI26lib, Rect/HotPage.lean), none shared beyond the formula; largest share OAI26lib, 37 of 73 locators; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 1–5 state, in the library's form, the hypotheses on restriction spaces of OpenAI (2026), OAI26TSF §16.1 and OAI26BSD §3.4.1; the family's headline, which rests on them, is one step of that collection's proofs of finiteness of Ш and of rank equal to order of vanishing. Rests on the README's Summary and both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. §§1.1–5.20 restate openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Rebase); 4.21 applies the ring property of ℂ_p's unit ball (Mathlib `PadicComplexInt`) to its tensor lifts. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII have no text on main or in a pull request; their 78 citations stand as read in the previous review, against their texts on the board, whose ids can still change.
- The LICENSE file of openai/math was not opened; the licence is as the filed text gives it.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are on the board with no pull request. The README cites them 78 times without the section sign, so the dependency and section checks do not see these edges and nothing holds this pull request behind them.
- `IsTensorLiftAt` (`Suggested.lean`) has the statement of openai/math `TensorLift` (lean/OAI/NumberTheory/RankCircuits/Rectangle/TensorLift.lean), restated for every field under another name, with the generators as a set. The repository's licence was not opened.
