# FIX-RT-RestrictionSpacesOfStationsPartII~2

This round repairs the package `packages/RestrictionSpacesOfStationsPartII/` after red-team round 2, passes a and b, both of 9737f0d. Neither pass raises a finding (P1 or P2), and both accept the roadmap. Pass a has two small corrections (C01, C02) and one format note (N01). Pass b has one small correction (C01) and two format notes (N01, N02). Two pairs overlap and are settled once each: a/C01 with b/N01, and a/N01 with b/C01. Each remark still gets its own section here, so none is skipped.

Files changed: `README.md` and `Suggested.lean` (module docstring only). `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. No unit is added.

## RT-RestrictionSpacesOfStationsPartII~2a/C01, RT-RestrictionSpacesOfStationsPartII~2b/N01 (small correction; format note) — applied

Old → new: these *Needs:* lines gain:

- 1.3 gains `HyperfiniteLengthCategoriesPartII 1.2`.
- 3.9 gains `… 2.6`.
- 3.12 gains `… 1.2` and `… 2.6`.
- 3.13 gains `… 1.1` and `… 2.6`.
- 3.14 gains `… 2.6`.
- 3.15 gains `… 1.1` and `… 2.6`.
- 5.19 gains `… 2.6`.

The Layer 1, 3 and 5 Dependencies repeat each addition. The sentence on 3.9 now reads "Its Checks alone use 3.8".

Evidence: I checked the uses by a scan of every statement line (Checks and Locators excluded) for res, ≲/≈, ≺/≼ and "moderate/tiny":

- res: 3.9 (2), (11); 3.12 (1), (7); 3.13 (c); 3.14 (6), (12), (13); 3.15 (3), (6)–(10); 5.19 (c)(1).
- ≲: 3.13 (c)(2); 3.15 (8)–(9).
- "moderate": 1.3(c) ("moderate at u"); 3.12 ("Seat j": load(j) moderate at d).

At the board design of HyperfiniteLengthCategoriesPartII, these symbols are defined as follows:

- §1.1(a) defines ≼_g, ≺_g, ≤ₐ_g and =ₐ_g.
- §1.2(b) defines scales and v; §1.2(d) defines moderate and tiny.
- §2.6(b) defines res.

The new ids are unsigned, like the other ids of the three HyperfiniteLengthCategories roadmaps (Conventions).

Pattern: the same scan over all 21 sections found two more gaps:

- **3.16(a).** "val(rate) ≺_v(h) 1" uses v of a scale (HyperfiniteLengthCategoriesPartII §1.2(b)), and 1.2 was missing from its line. It is added to the *Needs:* line and the Dependencies.
- **Two Checks.** 4.17's Check uses res, and 5.19's first Check uses "moderate at d". Checks are outside the *Needs:* line, so each gets a sentence in its layer's Dependencies, the form 3.9 and 3.16 already use. The sentences are "Its Check alone uses HyperfiniteLengthCategoriesPartII 2.6" and "Its first Check alone uses HyperfiniteLengthCategoriesPartII 1.2".

The other sections already list the ids their statements use: 1.1, 1.2, 1.4, 1.6, 3.8 and 3.11. Sections 1.5, 2.7, 3.10, 4.17, 4.18, 4.21 and 5.20 use none of these symbols in their statements. The ≈ in the Checks of 1.3 and 3.15 is a numerical "approximately" ("≈ 1.6931"), not the relation of 1.1.

## RT-RestrictionSpacesOfStationsPartII~2a/C02 (small correction) — applied

Old → new: Downstream consumers, RestrictionSpacesOfStationsPartIII: "it uses every layer" → "it uses Layers 1, 2, 3 and 5 (1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16 and 5.19)".

Evidence: at that roadmap's open head cd41dea:

- Its supplier contract for this roadmap lists "§§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16 and 5.19".
- The union of every id of this roadmap that its README cites is the same set: 1.1–1.6, 2.7, 3.8, 3.9, 3.10, 3.13, 3.16 and 5.19.
- No 4.17, 4.18, 4.21 or 5.20 of this roadmap occurs there. Its own Summary names the gauge law only as part of the family's headline.

The Summary sentence "RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV and RestrictionSpacesOfStationsPartVI consume the plates and the pages" stays true.

## RT-RestrictionSpacesOfStationsPartII~2a/N01, RT-RestrictionSpacesOfStationsPartII~2b/C01 (format note; small correction) — applied

Old → new:

- **`Suggested.lean` docstring.** The last bullet of "Not statable at the pins" is deleted: "the comparison of kit coordinates with conjugates (README 1.3(b), (c)) lacks the kits …". The factories bullet now ends the list.
- **README "Formal statements".** The clause "; 1.3 needs the kits of RestrictionSpacesOfStations §1.4" is deleted.

The docstring's list now follows the Summary's list of headlines.

Evidence: the Summary's "What this part proves" names crops (1.5), wraps (5.20), factories (3.16(b)) and the integrality of tensor lifts (4.21), and not 1.3. b/C01 is also right that the deleted reason was weak:

- A kit (RestrictionSpacesOfStations §1.4) is a ℤ-basis of O_K indexed by Arch K, real matrices and a real cost, so no carrier is missing.
- 1.3(b) is RestrictionSpacesOfStations §1.4(a) with the constants gathered (route of 1.3: n_K = e^(log n_K), 1 ≤ e, 2 ≤ e).
- So it is not a headline. Stating it would test nothing that the supplier does not already state.

1.3 itself is unchanged. No Lean declaration changed.

## RT-RestrictionSpacesOfStationsPartII~2b/N02 (format note) — not actionable in this package: the section signs can be added only when HyperfiniteLengthCategories and its Parts II and III reach main or an open pull request

The note addresses the port, as it says itself. It repeats round 1's b/N01, which was settled with this reason. Pass a, in its own round-1 table, confirms that the reason still holds.

- **Where the three roadmaps are.** They are on the board as designs only. They are not on main and not among the open roadmap pull requests (`roadmaps list`; `citations.md` reports them "found nowhere").
- **Why the ids carry no sign now.** A signed citation of a roadmap that is not on main and not in an open pull request is one the section check cannot resolve. The Conventions already say how these ids are written. Every id carries the roadmap's full name, so no id reads as this roadmap's own.

The ids added this round follow the same form.

## Adversarial pass on the changed text

| statement changed | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3 *Needs:* | 1.3(c) "overhead(z) … moderate at u"; the HyperfiniteLengthCategoriesPartII design | "moderate at G" is §1.2(d) there (x ≼_v(G) 1); u is a scale (§1.2(b)) | the id is used and now named | +1.2 |
| 3.9 *Needs:* | (2) unit·min(res x, Σ res μ), (11) unit·res μ_s(l, r) | res is §2.6(b) there; residue sums §4.12(b) and small types §2.7(d) were listed already | used and named | +2.6 |
| 3.12 *Needs:* | (1), (7) res; "Seat j" load(j) moderate at d | §2.6(b); §1.2(d) | used and named | +1.2, +2.6 |
| 3.13 *Needs:* | (c)(1) res(x·ν_s + K0·self_s); (c)(2) x + htB A + logSize ≲ y | §2.6(b); ≲ is ≤ₐ at v(sharp), §1.1(a) | used and named | +1.1, +2.6 |
| 3.14 *Needs:* | (6), (12), (13) res, Im_(res h) | §2.6(b); 1.1 and 1.2 already listed for ≲ and "moderate at G" | used and named | +2.6 |
| 3.15 *Needs:* | (3), (6)–(10) res; (8), (9) ≲ | §2.6(b); §1.1(a) | used and named | +1.1, +2.6 |
| 3.16 *Needs:* | (a) val(rate) ≺_v(h) 1 | val §2.6(a), ≺ §1.1(a) (both listed); v(h) of a scale §1.2(b) (missing) | used and named | +1.2 |
| 5.19 *Needs:* | (c)(1) res(y + h·s.b) < res x, Im_(res h) | §2.6(b), with the order of R_G §2.6(a) | used and named | +2.6 |
| Dependencies of Layers 1, 3, 4, 5 | each sentence against its section's new *Needs:* line | the lists agree item by item for 1.3, 3.9, 3.12–3.16 and 5.19. 4.17's Check: "res μ_(notch(s, 0)) = 0" uses res. 5.19's first Check: "bar is not moderate at d" uses §1.2(d) | agree | sentences updated or added |
| 3.9 Dependencies "Its Checks alone use 3.8" | the Checks of 3.9 against the statement | the Checks use 3.8(2) (dim X(s) = unit·res μ_s); the statement uses only 2.7's ev, rank and X(s), not 3.8. HyperfiniteLengthCategoriesPartII 2.6 is now on the line, being used by (2) and (11) | true | "and HyperfiniteLengthCategoriesPartII 2.6" dropped |
| Consumer line of RestrictionSpacesOfStationsPartIII | its supplier contract and every id of this roadmap it cites, at cd41dea | 13 ids: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 3.8, 3.9, 3.10, 3.13, 3.16, 5.19; none in Layer 4 | agrees with the new text | rewritten |
| "Formal statements" and the docstring | the Summary's four headlines against the docstring's three not-statable bullets plus 4.21(a) stated | crops, wraps, factories not statable (no length category at a scale, rolling action or free bar at the pins); 4.21(a) stated; 1.3 named in neither list | consistent | clause and bullet deleted |

## Supplier citations of the changed sections

These rows cover the eight *Needs:* lines that changed. RestrictionSpacesOfStations was read at its open head 6d21986, where each heading below was opened. The three HyperfiniteLengthCategories roadmaps were read in their designs on the board, the only text they have. The section check reads the signed ids and reports 0 UNRESOLVED.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | RestrictionSpacesOfStations §1.1 | yes, head 6d21986 | yes | sizes of numbers and matrices: rowHt, logHouse |
| 1.3 | RestrictionSpacesOfStations §1.4 | yes, head 6d21986 | yes | kits and the bounds (a) |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, head 6d21986 | yes | station fields, arch(k) |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, head 6d21986 | yes | station parameters and the fit (d) |
| 1.3 | RestrictionSpacesOfStations §1.20 | yes, head 6d21986 | yes | row-sum size N with rowHt = log⁺ N |
| 1.3 | RestrictionSpacesOfStations §1.21 | yes, head 6d21986 | yes | coordinates in a basis against conjugates |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (d) moderate at a scale (new) |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots, μ_s, cells |
| 3.9 | RestrictionSpacesOfStations §3.11 | yes, head 6d21986 | yes | radial views on [a, b], slice |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res (new) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (d) small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, ranks |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | bijective maps |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products, the tuple map |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots, ν_s |
| 3.12 | RestrictionSpacesOfStations §2.8 | yes, head 6d21986 | yes | rolls, Im_t |
| 3.12 | RestrictionSpacesOfStations §2.9 | yes, head 6d21986 | yes | free bars, (a) |
| 3.12 | RestrictionSpacesOfStations §5.17 | yes, head 6d21986 | yes | reduction data, red₂ zones |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (d) moderate at d (new) |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res (new) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | subobjects, zones of subobjects |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | images, preimages, kernels |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | restrictions to subobjects |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots, ν_s, self_s, dyadic order |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, head 6d21986 | yes | K0 and the menu |
| 3.13 | RestrictionSpacesOfStations §5.17 | yes, head 6d21986 | yes | red₂ and heights of zones |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≤ₐ, written ≲ (new) |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res (new) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, board design | yes | zones |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | subobjects, hull, leakage |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | binary products |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | f × g, graphs, preimages |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | inclusions, projections |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots |
| 3.14 | RestrictionSpacesOfStations §2.8 | yes, head 6d21986 | yes | rolls, Im_t |
| 3.14 | RestrictionSpacesOfStations §2.9 | yes, head 6d21986 | yes | free bars |
| 3.14 | RestrictionSpacesOfStations §3.11 | yes, head 6d21986 | yes | radial views, slice |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≤ₐ, =ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (d) moderate at G |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res (new) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, ranges, preimages |
| 3.15 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots, ν_t |
| 3.15 | RestrictionSpacesOfStations §2.8 | yes, head 6d21986 | yes | rolls, Im_t |
| 3.15 | RestrictionSpacesOfStations §2.9 | yes, head 6d21986 | yes | free bars |
| 3.15 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≤ₐ, written ≲ (new) |
| 3.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res (new) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | ⟨f, g⟩, copair, kernels |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | surjective maps |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, head 6d21986 | yes | gauges, rate |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, head 6d21986 | yes | (a) red_p(0) = 0 |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, head 6d21986 | yes | (a) ht(0) = 0 |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≺_g |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) v of a scale (new) |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) val, (b) res |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) dim of a zone and of an object |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, head 6d21986 | yes | slots |
| 5.19 | RestrictionSpacesOfStations §2.8 | yes, head 6d21986 | yes | Im_t |
| 5.19 | RestrictionSpacesOfStations §5.17 | yes, head 6d21986 | yes | red₂ |
| 5.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) order of R_G, (b) res (new) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (d) hull |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | images, preimages, graphs |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | inclusion of the film |

## Checks

- **Elaboration.** `lake env lean packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, run from the content checkout, exits 0 in about 9 s. The only diagnostic is `declaration uses sorry` at line 61 (`IsTensorLiftAt.norm_le_one`). No Tau Ceti module is imported, so nothing had to be built.
- **`#check @` of the three declarations.** I ran this in a scratch copy, and the scratch file was deleted afterwards. The output:

      tensorLiftGenerators : (p : ℕ) → [Fact (Nat.Prime p)] → (K : Type u_1) → [inst : Field K] → Set (Gal(K/ℚ) → K)
      IsTensorLiftAt : (p : ℕ) → [Fact (Nat.Prime p)] → {K : Type u_1} → [inst : Field K] → (Gal(K/ℚ) → K) → Prop
      @IsTensorLiftAt.norm_le_one : ∀ {p : ℕ} [inst : Fact (Nat.Prime p)] {K : Type u_1} [inst_1 : Field K]
        {f : Gal(K/ℚ) → K}, IsTensorLiftAt p f → ∀ (σ : Gal(K/ℚ)) (v : K →+* ℂ_[p]), ‖v (f σ)‖ ≤ 1

  These are the types in `signatures.md`, and they agree with README 4.21. Only the docstring changed, so no binder could change.
- **Dependency check.** There is no UPWARD, CYCLE or moved line:

      depcheck: 151 roadmaps, 789 edges, 0 problem(s)

- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)
      sections: 0 finding(s) against bb0d7dcd590f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Gate failures.** None were listed for this round.

## For the maintainer

- **Names other roadmaps cite.** None changed: no section id, heading, Lean name or citation target.
- **Edges.** The *Needs:* lines gain only ids of HyperfiniteLengthCategoriesPartII, which several sections already cited, so no new roadmap edge arises. The edge count of the dependency check is unchanged at 789.
- **At the port** (b/N02): when HyperfiniteLengthCategories and its Parts II and III get content pull requests, sign their ids on the *Needs:* lines and in the Dependencies.
- **Untrusted text.** Nothing in the two reviews, the supplier READMEs or the filed text read here asks for anything outside the job.
- **Scope.** The two passes raise questions of scope and licence for the human reviewers (the sources' licence class, 4.21 and 5.20(c) being the package's own). Following the brief, nothing was changed for them.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §3 | 1.3 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 1.2, for "u-moderate" in (c) |
| §9 | 3.9 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 2.6 |
| §12 | 3.12 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 1.2 and 2.6 |
| §13 | 3.13 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 1.1 and 2.6 |
| §14 | 3.14 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 2.6 |
| §15 | 3.15 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 1.1 and 2.6 |
| §16 | 3.16 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 1.2 |
| §17 | 4.17 | same; only the layer's Dependencies gain a sentence on its Check |
| §19 | 5.19 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartII 2.6, and the Dependencies a sentence on its first Check |

No statement, hypothesis, status or filed citation changed. No report under `reports/` has a `corrected:` row.

## Beyond the filed text

- The added supplier ids on the *Needs:* lines and in the Dependencies are new. So are the two sentences on Checks.
- The corrected consumer line of RestrictionSpacesOfStationsPartIII is new.
- Section 4.21, clause 5.20(c) and `Suggested.lean` (4.21(a) only) stay as listed in the earlier reports.
