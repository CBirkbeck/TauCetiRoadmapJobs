# FIX-RT-RestrictionSpacesOfStationsPartII~1

This round repairs the package `packages/RestrictionSpacesOfStationsPartII/` after red-team round 1, passes a and b, both of fc9e974. Neither pass raises a finding (P1 or P2). Pass a has four small corrections (C01–C04) and two format notes (N01, N02). Pass b has three small corrections (C01–C03), two format notes (N01, N02) and one question for the author. Two pairs overlap: a/C01 with b/C01, and a/C04 with b/C02. Each pair is settled once below.

Files changed: `README.md`, `Suggested.lean` and `sources.toml`. `metadata.toml`, `additions.json` and `design/plan.json` are unchanged, and no unit is added.

## RT-RestrictionSpacesOfStationsPartII~1a/C01, RT-RestrictionSpacesOfStationsPartII~1b/C01 (small correction) — applied

Old → new: `Suggested.lean` stated `IsTensorUnitAt.mul` (4.21(b)) and defined `IsTensorUnitAt` → both deleted. The module docstring now states 4.21(a) only, and says that 4.21(b) follows from the definitions by `Subring.mul_mem`, `map_mul` and `norm_mul`. In the README, the names leave 4.21, 4.21(b), "Formal statements" and "Words with other meanings"; the statement stays.

Evidence: a scratch copy of the file with the term `⟨fun S hS => S.mul_mem (hf.1 S hS) (hg.1 S hS), fun σ v => by simp [map_mul, norm_mul, hf.2 σ v, hg.2 σ v]⟩` for the product elaborated with no error at the pins. So the theorem asks an implementer for nothing.

Pattern: with the theorem gone, no headline uses `IsTensorUnitAt`, and the brief allows only the definitions a headline needs. So it goes too, and the tensor units are defined in prose in 4.18(a) and 4.21 as before. `IsTensorLiftAt.norm_le_one` stays: it must build the subring of integral maps.

## RT-RestrictionSpacesOfStationsPartII~1a/C02 (small correction) — applied differently

Old → new: "RestrictionSpacesOfStationsPartV … uses widths, matrices, …, the section, cold and flight pages, the pages, tensor units, the gauge law, plus slots and the air page" → it uses 1.1, 1.2, 1.6, 2.7, 3.10 and 4.18, each named by subject. For the other three families: "prove"/"use" → "are to prove"/"is to use". The Scope line on lands, volumes and berths is unchanged.

**Why "differently".** The review is right about InterpolationAtRetainedPlaces and its Parts II–V, RestrictionToSynchronizedIntervals and its Parts II–VIII, and InternalWeakCurvesPartII. Each is a board folder with only `filed.md`, `target.md`, `sources.toml` and `reports/`. None is on main, in `roadmaps list`, or in the merge order. Their lines now say what those roadmaps are to do, in the form that RestrictionSpacesOfStationsPartIV uses of this roadmap.

The review is wrong about RestrictionSpacesOfStationsPartV. It is an open roadmap pull request (`roadmaps list`; `open-pull-requests.md`). Its head titles it "lands, volumes and berths", and its Scope owns them. So "leaves lands, volumes and berths to RestrictionSpacesOfStationsPartV" stays as it is.

Our PartV line was still wrong, though. PartV's `### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII` lists only §1.1, §1.2, §1.6, §2.7 (the permit and Pairing), §3.10 (coherent families, sepBill, ratioBill) and §4.18 (tensor units, universal orders, spin). Its *Needs:* lines cite the same ids and no other. It uses none of the section, cold, plus or air pages and not the gauge law. The line now lists what it uses.

Pattern: the Parts III and VI lines were compared with their open heads' supplier contracts, and they hold. The Summary sentence "RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV and RestrictionSpacesOfStationsPartVI consume the plates and the pages" stays: PartV uses 2.7 and 3.10.

## RT-RestrictionSpacesOfStationsPartII~1a/C03 (small correction) — applied

Old → new: "For the standard stamp with band (1, 2), thickness 1 and n = 4, of order 4" → "The notch of (c) is the transfer of the notch of standard stamps at a standard n, so its formula can be tested at a standard n = 4, which is not the n of a station. For the standard stamp with band (1, 2) and thickness 1, of order ⌈4·1⌉ = 4". The layer's Examples say "a standard stamp of order 4 at a standard n = 4".

Pattern: no other Check or example of the README gives n a standard value (grep for `n = <digit>`). The witness "ord(notch(s, 0)) = 1" in the Conventions holds at the station's n, since s.t > 0 gives ⌈n·s.t⌉ ≥ 1.

## RT-RestrictionSpacesOfStationsPartII~1a/C04, RT-RestrictionSpacesOfStationsPartII~1b/C02 (small correction) — applied

Old → new (4.21): "This section belongs in RestrictionSpacesOfStationsPartIV Layer 0, beside the tensor lifts and tensor units of its §0.23" → "This section belongs beside the tensor lifts and tensor units, which RestrictionSpacesOfStationsPartIV states in its Layer 0 (§0.23)". Scope: "which belong with the tensor lifts of …§0.23" → "which belong beside the tensor lifts and tensor units that RestrictionSpacesOfStationsPartIV states in its §0.23".

The sentence still names the roadmap and layer, as the brief asks of a statement whose supplier is still a pull request. It no longer says that PartIV owns 4.21. PartIV §0.23 says, at its current head b1f4b7f, that its definitions belong in this roadmap. b/C02's "that roadmap cannot take an addition yet" is not used: it is narrative that dates the text.

## RT-RestrictionSpacesOfStationsPartII~1a/N01 (format note) — applied

Old → new (`sources.toml`, OAI26TSF `locator`): "Definitions 16.1–16.2 (p. 437); 16.1.3 …; Definitions 16.4–16.6 …; 16.1.5, … 16.1.6" → "Definition 16.1 (p. 437); Definition 16.2 (pp. 437–438); §16.1.3 …; Definitions 16.4 and 16.6 …; §16.1.5, … §16.1.6". This matches README `## References`.

Evidence: Definition 16.2 begins on p. 437 and runs onto p. 438 (OAI26TSF lines 21834 and 21839). Definition 16.5 (line 21910) is cited nowhere in the README.

## RT-RestrictionSpacesOfStationsPartII~1a/N02 (format note) — applied

Old → new: "Words with other meanings" gains one sentence. "h alone is the scale of z (u < r < h < G, as in 3.16(a)); in 3.11(19)–(20) and 3.14(12)–(13) h is an element of ℝˢ moderate at G, in 5.19(c)(1) an element of ℝˢ with 0 ≤ h ≤ bar, and in 4.18 the exponent of a universal order, in ℕ or ℕˢ."

Evidence: every `h` of the README was listed by grep, and each use falls under one of these clauses. The scale appears in the Summary, the Standing notation, 1.2(d) and 3.16(a). 5.19(c)(1) has "0 ≤ h ≤ bar". 4.18(a) has h ∈ ℕ, and 4.18(b)–(c) and the Checks have h ∈ ℕˢ.

## RT-RestrictionSpacesOfStationsPartII~1b/C03 (small correction) — applied

Old → new (Conventions, "Junk values"): "and the hot object Y(s, p, m) of a slot s that is not live is the window Vy(μ_s, p) (3.11(18))" → "and, for plates satisfying the hot page, the hot object Y(s, p, m) …".

Evidence: Y is a free operation of a printing (2.7(a)). Its value off the live slots is fixed only by clause 3.11(18) of HotPage. The other four junk values come from definitions.

## RT-RestrictionSpacesOfStationsPartII~1b/N01 (format note) — not actionable in this package: the section signs can come back only when HyperfiniteLengthCategories and its Parts II and III reach main or an open pull request

No change. The note asks for none in this round ("a note for the port, nothing to repair now").

The three roadmaps are still board designs only: they are not in `roadmaps list` or on main, and `citations.md` lists them as found nowhere. Signing their ids on the *Needs:* lines gave 65 `UNRESOLVED … no roadmap has that name` lines in the previous round (FIX-PKG~3, probe A). The brief counts such lines as defects of the README. The edges are the same in either form, per the clone test recorded there.

## RT-RestrictionSpacesOfStationsPartII~1b/N02 (format note) — applied

Old → new: 3.8's *Needs:* line and its sentence in the Layer 3 Dependencies end "…PartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13" → "…PartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14".

Evidence: 3.8(8) restricts vy₂ to the films and composes with the projections onto the windows. That is "f from U to V when f(U) ≤ V" and the quotient projections of HyperfiniteLengthCategoriesPartIII §3.14(a), read in its board design.

Pattern: 2.7(a) declares pour(s, p, j, m) : tray(s, p, j, m) → Y(s, p, m), with the subobject tray used as an object. That is again §3.14(a) ("U is the object (num U, den den_X)"). So 2.7's *Needs:* line and its Dependencies sentence gain `HyperfiniteLengthCategoriesPartIII 3.14` too. The other sections that restrict maps, or use subobjects as objects or quotients (1.4, 1.5, 3.12, 3.13, 5.19, 5.20), already cite it.

## The question of pass b (second Check of 3.16)

Pass b asks which gauge makes the zero model of the second Check of 3.16 exist. RestrictionSpacesOfStations §5.17's Checks give only the trivial gauge, with labels ∅, while a motor needs labels the menu and depth 2B > 0. So no Check of that roadmap supplies a motor.

The Check needs no particular one. The unit of a motor is an arbitrary element of R (1.4(a)), so every chassis with its unit set to 0 is a chassis. Every clause of the zero model then holds on it, whatever its gauge: red₂(p, ⊥) = ⊥ by RestrictionSpacesOfStations §5.18(a), and ht(⊥) = 0 by its §5.19(a).

The Check now reads "Take any chassis with unit = 0 (the unit of a motor is any element of R, 1.4(a), so every chassis gives one)". It concludes "on every chassis" and adds the witness "at the width 1, dim V(1) = 0 while res 1 = 1". Its conclusion therefore no longer presupposes that a chassis exists.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `IsTensorLiftAt.norm_le_one` (unchanged; the file around it changed) | ℚ at 3, f = 6, f = 1/3; 𝔽₃ at 3 | ‖6‖₃ = 1/3 ≤ 1; 1/3 is not a lift (‖1/3‖₃ = 3); 𝔽₃ has no ring map to ℂ_3, so the claim is vacuous | true at the README's generality | none |
| deleted `IsTensorUnitAt.mul` follows from the definitions | scratch elaboration of the proof term | exit 0, no error at the term | padding, deleted | deleted with `IsTensorUnitAt` |
| 4.21(b), kept in the README | ℚ at 3: 2·5, 2·3 | ‖10‖₃ = 1, a unit; ‖6‖₃ = 1/3, not a unit, so both factors must be units | holds | code font removed |
| 1.6 Check, standard n = 4 | s = band (1, 2), t = 1; i = 2, 0, 4 | ord(s) = ⌈4⌉ = 4; notch(s, 2): t = min(1, 2/4) = 1/2, ord ⌈2⌉ = 2 = min(4, 2); notch(s, 0): t = 1/4, ord 1 = min(4, 1); notch(s, 4): t = min(1, 1) = 1 = s.t; the variant min(t, i/n) at i = 0 gives t = 0, not a stamp | holds | label reworded |
| Junk value Y off the live slots | plates with HotPage; plates without it | with HotPage, 3.11(18) gives Y(s, p, m) = Vy(μ_s, p); without it, 2.7(a) leaves Y free (the zero printing of 3.16 sets Y(s, p, m) = Vy(μ_s, p) by choice) | holds only under HotPage | hypothesis added |
| h in "Words with other meanings" | every occurrence (grep) | scale: Summary, Standing notation, 1.2(d), 3.16(a) (RestrictionSpacesOfStations §1.7(c): r < h < G); "h moderate at G": 3.11(19), (20), 3.14(12), (13); 5.19(c)(1): 0 ≤ h ≤ bar; 4.18(a) h ∈ ℕ, 4.18(b), (c) h ∈ ℕˢ | every use classified | sentence added |
| 3.16 second Check on any chassis | unit = 0, v = ⊥; width 1 | V(x) = (W, ⊥, ⊥), dim 0 (HyperfiniteLengthCategoriesPartIII §3.9(c)); 3.8(2): 0 = 0·res x; 3.8(3): 0 ≤ 0·B; at x = 1, res 1 = 1 (HyperfiniteLengthCategoriesPartII §2.6(b)) ≠ 0 = dim V(1) | holds on every chassis | quantifier and witness added |
| 2.7 and 3.8 need HyperfiniteLengthCategoriesPartIII 3.14 | pour from tray; vy₂ restricted to films; proj | §3.14(a) gives subobjects as objects, "f from U to V when f(U) ≤ V" and projections onto quotients; HLC III is earlier in the merge order, so no cycle; depcheck 0 problems | holds | Needs and Dependencies extended |
| PartV consumer line | the open head's supplier contract and Needs lines | ids used: 1.1, 1.2, 1.6, 2.7, 3.10, 4.18 (counted by grep: 12 + 22 + 14 + 6 + 6 + 2 Needs citations, plus signed prose citations); 3.8, 3.9, 3.16, 5.19 and 4.18(c) cited 0 times | the old line over-claimed; the new one matches | rewritten |
| OAI26TSF locator | page markers of the extraction | Def. 16.1 line 21810 (p. 437); 16.2 lines 21834–21839+ (pp. 437–438); 16.3 line 21862 (p. 438); 16.4 line 21899, 16.6 line 21918, Ex. 16.7 line 21928 (p. 439); 16.8 line 21941 (p. 440); 16.9 line 21989 (p. 441) | agrees with References | manifest corrected |

## Supplier citations of the changed sections

The worker's citation-table check names 1.6, 2.7, 3.8, 3.16 and 4.21 as changed sections that cite another roadmap. Every citation of their *Needs:* lines is listed. RestrictionSpacesOfStations was read at its open head 6d21986 and RestrictionSpacesOfStationsPartIV at its open head b1f4b7f, which has moved since the review (e5203eb). The three HyperfiniteLengthCategories roadmaps were read in their board designs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes (shape ∈ {0, 1, 2}, shift ∈ ℤ), recalled in 1.6(a) |
| 1.6 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps, slots and their order, used in 1.6(c) |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | n > 0 and the settings (c), the n of the notch |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer; the reworded Check rests on it |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | tiny elements, for res μ of the first notch |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | res is 0 on tiny elements |
| 2.7 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, embeddings at an internal prime |
| 2.7 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | radial views |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and predicates (permit) |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | legal families |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects and subobjects |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) a subobject as an object, the domain of pour (added this round) |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | the height of a gauge, for height(v(x)) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | ≈ in (9) |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | res in (2) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | (a) descending arrows, (6)–(7) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, copair in (9) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | bijective in (9) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) restriction to the films and the projections, (8) (added this round) |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | gauges, rate δ |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, open head 6d21986 | yes | (a) red_p(0) = 0, used by the second Check |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, open head 6d21986 | yes | (a) ht(0) = 0, used by the second Check |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | ≺ in the rate condition |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | res; (b) res 1 = 1 for the Check's witness |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) dim V(x) = dim v(x) − dim den |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | T_p(K), tensor lifts and units; (a) the subring, closed under products |

## Checks

- `lake env lean packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, run from the content checkout: exit 0 in about 7 s. The only diagnostic is `declaration uses sorry` at line 64 (`IsTensorLiftAt.norm_le_one`). No Tau Ceti module is imported, so nothing had to be built.
- `#check @` of the three remaining declarations, in a scratch copy: exit 0. The elaborated types of `tensorLiftGenerators`, `IsTensorLiftAt` and `IsTensorLiftAt.norm_le_one` are those recorded in `signatures.md`, apart from the namespace prefix. `[Fact (Nat.Prime p)]` and `[Field K]` are in each signature, and σ and v : K →+* ℂ_[p] are in the theorem, as README 4.21(a) has them. Nothing was lost.
- The same `#check` file shows that `Subring.mul_mem`, `map_mul`, `norm_mul`, `Subring.mem_closure` and `PadicComplex.isNonarchimedean` exist at the pin. These are the names the docstring and the README cite.
- Dependency check. There is no UPWARD, CYCLE or moved line:

      depcheck: 152 roadmaps, 789 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)
      sections: 0 finding(s) against 58e2ab7c9f9c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- The worker's own checks, run read-only with the worker's Python:
  - `depgraph.sign_problems` on the README: 0.
  - `additions.package_problems`: 0.
  - `board.file_problems` on the three changed files: 0 each.
  - Every `gates.scan_*` on the README and on `Suggested.lean` is clean. On the README, `scan_no_imports` reports the absence of import lines, which is a Lean-file scan.
- No gate failures were listed for this round.

## For the maintainer

- **Lean names.** `IsTensorUnitAt` and `IsTensorUnitAt.mul` are no longer declared. No other roadmap cites them: `roadmaps grep IsTensorUnitAt --fixed` finds no match on main or in any open roadmap pull request, and no board package names them. No section id, heading or citation target changed.
- **RestrictionSpacesOfStationsPartIV moved.** Its head is now b1f4b7f; the reviews read e5203eb. §0.23 there states the same definitions and clause (a). It still opens with "This section belongs in RestrictionSpacesOfStationsPartII". 4.21 no longer says the reverse, so the two texts no longer send each other's statements across.
- **When HyperfiniteLengthCategories and its Parts II and III get content pull requests,** sign their ids on the *Needs:* lines and in the Dependencies (b/N01).
- **Untrusted text.** Nothing in the reviews, the supplier READMEs or the filed texts read here asks for anything outside the job.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §6 | 1.6 | same; one Check's wording (standard n = 4) |
| §7 | 2.7 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartIII 3.14 |
| §8 | 3.8 | same; the *Needs:* line gains HyperfiniteLengthCategoriesPartIII 3.14 |
| §16 | 3.16 | same; the second Check holds on every chassis |

## Beyond the filed text

- The "h" sentence of "Words with other meanings" is new.
- The hot-page qualifier on a junk value is new.
- The corrected consumer lines are new.
- The narrowed `Suggested.lean` is new: 4.21(a) only.
- Section 4.21 and clause 5.20(c) stay as listed in the earlier reports.
