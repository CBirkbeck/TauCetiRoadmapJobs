# FIX-RT-ResolutionInPositiveCharacteristicPartV~2

Both reviews of red-team round 2 (RT-ResolutionInPositiveCharacteristicPartV~2a and ~2b) accept the roadmap and raise no finding (no R, F, S, P1 or P2 item). Between them they give two small corrections, four format notes (one raised by both) and one question for the author. All are applied below, and none is disputed. Each one has a section, in the form the earlier repair reports used.

## RT-ResolutionInPositiveCharacteristicPartV~2a/C01 (small correction) — applied

Verified. The filed text of ResolutionInPositiveCharacteristicPartIII (board package, filed.md, the paragraph "Not in this entry") keeps the stable subspace of its §11(i) for itself. Our consumer line also said Part III uses Part V's "valuation families", but Part III's refinement uses families of valuations indexed by a set, not the marked-algebra `ValuationFamily` of 2.3. What it does output is common-maximum formulas (2.2) and orthogonal Cartier frames (2.1).

Old: "uses, in its simultaneous refinement, the C_e-stable finite-dimensional subspace of 3.1(c), together with Cartier frames and valuation families (Layer 2)." New: "its simultaneous refinement needs Cartier frames, which 2.1 states, common-maximum formulas, which 2.2 states, and a C_e-stable finite-dimensional subspace, which 3.1(c) states." The line no longer says how Part III will cite these.

## RT-ResolutionInPositiveCharacteristicPartV~2b/C01 (small correction) — applied

Verified in OAI26lib at commit 25d68c0:
- RingTheory/LogValuation/Center.lean, `exists_infinitesimal_of_subring` (lines 39–54), shows the value group is countable from its finite rational rank (lines 44–48). It then applies `ValueField.exists_infinitesimal_embedding` (line 49).
- `exists_dominating` (line 95) goes through it.
- RingTheory/ValueField/Embedding.lean has `realizes_countable_cut` (line 46, countable saturation) and `exists_infinitesimal_embedding` (line 230).

The README's Hahn-embedding route is therefore its own. In the status line of 1.3, after "(b) and (c) T1." I added: "OAI26lib proves (c) another way (LV/Center.lean: exists_infinitesimal_of_subring, exists_dominating): the value group, countable by its finite rational rank, embeds into the library's own value field by countable saturation (VF/Embedding.lean: realizes_countable_cut, exists_infinitesimal_embedding). The route above replaces that embedding by Mathlib's Hahn embedding into ℝ*." The status stays T1, as filed. No statement changed.

## RT-ResolutionInPositiveCharacteristicPartV~2a/N01, RT-ResolutionInPositiveCharacteristicPartV~2b/N01 (format note) — applied

In the Check "Beside the cone complex" of 4.6, "as in §3.2 there" → "as in ConeComplexesAndSubdivisions §3.2". On main, ConeComplexesAndSubdivisions §3.2 ("The index formula") states the index a_j·mult(σ), and its Check computes ⟨(1,1),(1,2)⟩.

I applied the same fix wherever the pattern recurs: "its §3.2" and "its §3.3" in the Conventions bullet *The language of ResolutionInPositiveCharacteristic* and in the *Formal statements* bullet, and "its §§3.1–3.3" in the Scope bullet *ResolutionInPositiveCharacteristic*. Each now names ResolutionInPositiveCharacteristic in full. The module docstring of `Suggested.lean`, which carries the same sentence as the *Formal statements* bullet, was changed the same way (docstring only).

## RT-ResolutionInPositiveCharacteristicPartV~2a/N02 (format note) — applied

- 2.3: the *Needs:* line goes from "1.1, 1.3, 1.4, 2.1, 2.2" to "1.1, 1.2, 1.3, 1.4, 2.1, 2.2", and the Layer 2 Dependencies sentence "2.3 uses 1.1, 1.2, 1.3, 1.4, 2.1 and 2.2" matches it.
- 5.5: the *Needs:* line goes from "4.2, 4.7, 5.1, 5.2" to "4.2, 4.5, 4.7, 5.1, 5.2", and the Layer 5 Dependencies sentence matches it.

Both added sections come earlier and were already reached through the listed ones, so no order changes. The section check is clean (below).

## RT-ResolutionInPositiveCharacteristicPartV~2a/N03 (format note) — applied

`sources.toml`, the locator of OAI26lib: "cited by file and declaration in each section of the design" → "… of the roadmap". The files newly cited in the 1.3 status (LogValuation/Center, ValueField/Embedding) were already among the files the locator names, so the count of files in `version_note` stays right.

## RT-ResolutionInPositiveCharacteristicPartV~2b/N02 (format note) — applied

The short name VF (Conventions) is now used, in the new status sentence of 1.3 ("VF/Embedding.lean"), as the note suggests. The definition stays.

## RT-ResolutionInPositiveCharacteristicPartV~2a, question for the author (5.4, the axes) — applied

This is not a finding, but it can be settled from the source. OAI26lib, Graded/ValuationFamily/ScalarPresentation.lean, indexes the axes by `Option (Z.elems ⊕ Z.elems)` (line 46). That gives one axis for the mark list and one for each of b_f and b′_f per f ∈ Z, with characters `unit (some (.inr z)) - unit (some (.inl z))` (line 52). So there is one axis per role.

- Route step 2 of 5.4 now reads "The axes are the lists M, b_f and b′_f, one per role: one for M and two for each f ∈ Z, kept apart even when two of these lists are equal."
- The Check "The line" now reads "There are five axes, M, b_t, b′_t, b_1 and b′_1, although M and b_t are the same list. The radii are depth(x) on M and b_t, and 0 on the three axes whose list is {1}."

Recomputed: Z = {1, t} gives 1 + 2·2 = 5 axes. The character e_(b′_t) − e_(b_t) of t needs b_t and b′_t to be distinct axes, which they are. M = {t} and b_t = {t} both have radius −r_x(t)/1 = depth(x), and the three {1} axes have radius 0.

## Checks run

Elaboration of `Suggested.lean`, from the content checkout: `lake env lean packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`, exit 0 in 8 s. Output: 8 warnings "declaration uses `sorry`" (lines 252, 402, 430, 533, 633, 644, 664, 679: the 8 headline theorems) and no error.

The only change to `Suggested.lean` is a sentence of the module docstring. No declaration, binder or type changed, so the 62 elaborated types recorded in the worker's signatures file still hold, and `#check @name` was not rerun.

Dependency check:

```text
depcheck: 72 roadmaps, 251 edges, 0 problem(s)
```

No UPWARD or CYCLE line for this roadmap.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
sections: 0 finding(s) against 84f9f722394b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failure was listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 status: OAI26lib's route for (c) | the source lines | Center.lean 44–48: `countable_range_value (rationalRank_lt_top hk)` gives `Countable (Additive R.ValueGroupˣ)`; line 49: `exists_infinitesimal_embedding`; Embedding.lean 46 and 230 as named. A torsion-free group of rational rank r embeds in ℚ^r, hence is countable | the sentence is true | added |
| Consumer line, Part III | Part III filed Scope (line 11) and §11(i) route; Part V 2.1, 2.2, 3.1(c) | output: orthogonal Cartier frames (2.1), values by common-maximum formulas (2.2); §11(i): a finite-dimensional W stable under every C_e (3.1(c): S_0 ⊇ s with C_e(S_0) ⊆ S_0); no marked algebra in Part III's refinement | true as reworded; "valuation families" dropped as not used there | reworded |
| 4.6 Check, index | ConeComplexesAndSubdivisions §3.2 on main | ⟨(1,1),(1,2)⟩ in ⟨(1,0),(1,2)⟩: a = (½, ½), index ½·2 = 1, as that section's Check computes | agrees | wording |
| Conventions, Formal statements, Scope: ResolutionInPositiveCharacteristic §§3.1–3.3 | the reviews' citation tables (the open head of ResolutionInPositiveCharacteristic) | §3.2 defines localisations and domination; §3.3 "smooth off", blow-up points, "resolves" | same claims, full name | wording |
| 2.3 Needs + 1.2 | "Fix a marked algebra" | 1.2 needs 1.1 and suppliers only, so no cycle; the section check reports 0 findings | holds | added 1.2 |
| 5.5 Needs + 4.5 | "an ample monomial of degree θ" | 4.5 needs 4.3, Layer 4 only, so no cycle | holds | added 4.5 |
| 5.4 axes, one per role | Z = {1, t}; Z = ∅ | five axes M, b_t, b′_t, b_1, b′_1, with radii depth, depth, 0, 0, 0; for Z = ∅ the one axis M with radius depth(x), matching the smaller frame of 5.1, Checks | holds; agrees with `T := Option (Z ⊕ Z)` | clarified |

## Ownership and overlaps

The overlaps file lists no other open pull request that changes this roadmap and no dropped id. The dependency on ResolutionInPositiveCharacteristic's open head for LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 is unchanged. No ownership changed in this round: the consumer line now describes what Part III needs without assigning an owner.

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered.
- The two supplier additions (`additions/`, `additions.json`) and `design/plan.json` are unchanged.
- `metadata.toml` is unchanged.
- The two "For the human reviewers" sections (licence of the OAI26lib-shaped definitions, the `author-page` class of the raw GitHub copy, the source not built) list no finding and were not acted on.

## Beyond the filed text

- The 1.3 status sentence on OAI26lib's own proof of (c) (countable saturation), from files opened at commit 25d68c0.
- The 5.4 route and Check clarification: one axis per role.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Disposition |
|---|---|---|
| Scope (Parts III and IV named) | `## Downstream consumers`, ResolutionInPositiveCharacteristicPartIII | reworded: what Part III's refinement needs from 2.1, 2.2 and 3.1(c) |
| Conventions (after Part I §5) | Conventions, *The language of ResolutionInPositiveCharacteristic*; *Formal statements*; Scope | same: citations spelled with the roadmap's name |
| §1 Needs: Part II §§1(a), 2, 3, 8 (statuses as Part II gives them) | 1.3 status; 2.3 Needs | same: status T1 kept, with a sentence on OAI26lib's route; 2.3 Needs adds 1.2 |
| §3 | 4.6, Check | same (wording of a citation) |
| §2(c) | 5.4, route step 2 and Check | same: the axes made explicit |
| §3(a) rays, subdivisions | 4.3 (untouched) | corrected: F03 (as before) |
| §4(b)–(c) | 5.5 (only Needs touched) | corrected: F05 (as before); Needs adds 4.5 |
