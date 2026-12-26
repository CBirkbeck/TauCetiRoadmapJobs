# PKG-RestrictionSpacesOfStationsPartV

This package expands the accepted design (review REV-DESIGN-RestrictionSpacesOfStationsPartV~3: accepted, 0 findings, two small corrections and two format notes) into `packages/RestrictionSpacesOfStationsPartV/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml` and `additions.json`. The mathematics of the design is kept: every target, Check and worked example of the design stays, under the same ids. `design/plan.json` is unchanged. Its `gaps` list is empty, so there is nothing to remove from it and no unit to write.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Weighted lengths of finite families of submodules: additive along X ≤ Y ≤ Z with X, Z commensurable; monotone between commensurable families for nonnegative weights; pull-back equals push-forward; debts additive along commensurable families | 0.22(a), (c), (e), (f) | **stated**: `weightedLength`, `weightedDebt` (definitions); `weightedLength_add`, `weightedLength_le_of_commensurable`, `weightedLength_comap_eq_map`, `weightedDebt_add` |
| Telescoping of a nondecreasing function over a geometric mesh, error in [0, 2e] | 0.23 | **stated**: `telescoping_geometricMesh` |
| Atlases exist at every (K, p, n, b) under PrismAPI | 1.1(b) | not statable: lacks prisms at (v, J) and the prism statement (PressureLawsAndTaggedPacketsPartIII §3.7) |
| The floor: vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar², and moderate volumes between the floor and the integral land | 1.6(h) | not statable: lacks atlases and the crates of a prism (RestrictionSpacesOfStationsPartIV §2.9), station parameters (RestrictionSpacesOfStations §1.7), hyperfinite types and internal cardinality (HyperfiniteLengthCategories §3.6), and scales with ≈ and moderateness (HyperfiniteLengthCategoriesPartII §1.2) |
| Clearing exponents: p^(shift a)·plain(s) ≤ B_s(a) ≤ p^(shift a − b_full)·plain(s) | 3.11 | not statable: lacks cabins and power lattices (RestrictionSpacesOfStationsPartIV §4.16), slots (RestrictionSpacesOfStations §1.6), lattice modes and sepBill (RestrictionSpacesOfStationsPartII §§1.6, 3.10) |
| The depth of a mode: dep(sep), dep(canon), and the twist law | 3.13(d) | not statable: in addition to the carriers of 3.11, lacks the residue field at a scale and mid (HyperfiniteLengthCategoriesPartII §§2.6, 1.4) |
| The node of a pairing: vol(joint, freejoint) ≈ s.t·ν_t·log p | 4.19(e) | not statable: lacks pairings (RestrictionSpacesOfStationsPartII §2.7) and joint lattices of two cabins (RestrictionSpacesOfStationsPartIV §5.18), plus the carriers above |

The module docstring of `Suggested.lean` names each not-statable headline and the carriers it lacks. The ceiling inequalities of 1.1(c) and the clipping of 1.3(b) are statable against Mathlib too. They are not headlines: one is an elementary bound and the other an instance of 0.23. The other clauses of 0.22 ((b), (d), the injective half of (e), and the rest of (f)) follow in a few lines from Mathlib's index lemmas. All of these stay in the README only, and the README's *Formal statements* convention says so.

## What changed from the design

- **Summary.** Rewritten to 528 words: the end goal and the chain to it in the first two sentences, then the objects and standing hypotheses, four headlines with their hypotheses, and five neighbours, one clause each. The design's eight-roadmap list moves to the supplier contracts. The guide to the layers now stands under `## How to read the build`.
- **0.22, generality.** The weights are now arbitrary reals. The identities (a), (b), (d), (e) and (f) hold component by component for every weight, while the nonnegativity in (a) and the inequality (c) need w_c ≥ 0; the statement and route say this. The volume of 1.6 uses weights ≥ 0, so no consumer changes. A new Check, *Negative weights break (c)*, separates the two cases (values in the adversarial table).
- **Lean names.** Each declaration of `Suggested.lean` is named in the README at its clause (0.22, 0.23) and in the *Formal statements* convention, which was rewritten to say what the Lean file states and what it cannot.
- **Review note C01 (Check of 1.6).** The Check now takes the lands 0 ≤ C ≤ O^I with C_c = C(1, 1) at every chip and calls each value *the term of c*. The volumes are the sums of these terms, so vol(0, C) + vol(C, O^I) > 0 = vol(0, O^I).
- **Review note C02 (route of 4.17(b)).** Now reads "by RestrictionSpacesOfStationsPartIV §2.7(c) and the powers of RestrictionSpacesOfStationsPartIV §2.7(a)".
- **Review note N02 (digits).** 2.2128 → 2.2127 (log 2/log(1 + e^(−1)) = 2.212678), and 0.253356 → 0.253355 ((1 + err)·log(3.8/3) = 0.2533552).
- **Review note N01 (section signs on the six family suppliers): not applied, and the reason still holds.** RestrictionSpacesOfStations, its Parts II–IV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are still designs on the board. They are not on content main, and none is among the open roadmap pull requests listed for this job; `roadmaps resolve` reports the same six citations as found nowhere. The review asked for the signed form once those roadmaps are in the repository, and that has not happened. The unsigned form, with the roadmap's name before every id, passes the section check with 0 findings (below). The Conventions sentence that announces it stays.
- **1.1(a).** The count of ring maps K → ℂ_p now cites Mathlib `NumberField.Embeddings.card` with the instance `PadicComplex.isAlgClosed`; both were checked at the pin (an `example` applying it to ℂ_[2] elaborates). The name was added to the needs line of 1.1, to *From Mathlib* and to the library list of *Scope and ownership*.
- **1.4.** A sentence says that clause (a) belongs in HyperfiniteLengthCategoriesPartII Layer 4, beside HyperfiniteLengthCategoriesPartII §4.11(b), and is stated here. That roadmap is a board design, not a roadmap on main, so the statement cannot be an addition to it.
- **Layout and wording.** *Provenance* moved from after the supplier contracts to directly after Layer 4. The order is now layers, Provenance, Downstream consumers, Scope and ownership, Exact supplier contracts, References. The Numbering convention says "after the layers". The two consumer lines read "builds" and "uses" instead of "is to build" and "is to use".

No section id changed, and no statement of §§1–20 changed.

## What the README could not support

Nothing of the design was dropped. Every headline that needs a prism, a station or a scale is not statable in Lean at the pins (table above), and the README carries each in full.

## Notions moved down from later roadmaps

None. Every supplier cited is earlier in the merge order (RestrictionSpacesOfStationsPartV is at line 625 of ORDER.txt; its suppliers are at lines 62, 526, 528, 558, 559, 621, 623 and 624, plus PressureLawsAndTaggedPacketsPartIV as a prose citation).

## Duplication sweep and ownership

Each object was searched in the pinned Mathlib and Tau Ceti, in the roadmaps on main, at the heads of the open roadmap pull requests (`roadmaps grep`) and in the board's supplier packages.

- **0.22, weighted lengths.** Mathlib has the termwise laws (`AddSubgroup.relIndex_*`, `AddSubgroup.Commensurable`; all checked at the pin, `Mathlib/GroupTheory/Index.lean` and `Commensurable.lean`) but not their weighted sum over a family of modules. Tau Ceti uses relative indices only elsewhere. A search for weighted lengths of submodules or sums of logs of relative indices across main and the open heads found only unrelated uses (word lengths in FactorRigidity, Coxeter lengths in ReductiveGroupsPartII, code lengths in EntropyAndSourceCoding). The one-module calculus is RestrictionSpacesOfStationsPartIV §1.1, cited; 0.22 is its weighted form, as the Boundaries say. Owner: this roadmap.
- **0.23, telescoping over a geometric mesh.** Mathlib has the telescoping identity (`Finset.sum_range_sub`), not the estimate. HyperfiniteLengthCategoriesPartII §4.13 (telescoping over internal subsets) and §3.9 (meshes of an interval at a scale) are other statements: sums of a legal family over an internal order, and a dial onto [0, 1]. The only geometric meshing in the open heads is ActivationOfProjectedProductsPartV §2.7, the meshing of a sector, another object. Owner: this roadmap.
- **Meshes of the shell, panes and scanners (1.1).** PressureLawsAndTaggedPacketsPartIV, read at its open head, names them only inside the route of its §3.7 (steps 1–2), and its scope says they belong to the library, not to it. Owner: this roadmap, as in the design.
- **Atlases, lands, volumes, berths, lens matches, the polar selector, the clearing exponents.** No match on main or at the open heads. The overlaps report lists no roadmap on main as close, and the five closest open roadmaps (SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV) own nothing of this roadmap.
- **Tau Ceti's `TauCeti.Prism` and `TauCeti.MapFiber.Atlas`.** Checked at the pin (`RingTheory/Prismatic/Prism.lean`, `Topology/FiberBundle/MapFiber.lean`). They are other objects, as the Conventions say.

Removals: none. Nothing the design owns is stated elsewhere.

## Supplier citations, resolved now

Every supplier id cited was checked against the board designs as they stand: RestrictionSpacesOfStations 1.5–1.7; RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.6, 2.7, 3.10, 4.18; RestrictionSpacesOfStationsPartIII 1.2, 1.6, 2.7 (its package); RestrictionSpacesOfStationsPartIV 1.1–1.5, 2.6–2.9, 3.13, 3.14, 4.15–4.17, 5.18, 5.21; HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 1.4 (mid in (b)), 2.6, 4.10, 4.11 ((b) for slim measures). Also checked: PressureLawsAndTaggedPacketsPartIII §3.7 (Witt prisms) and PressureLawsAndTaggedPackets §1.1 (frames) and Conventions, in their packages; PressureLawsAndTaggedPacketsPartIV §3.7 (the rebates, whose route names meshes) at its open head. All exist with the subjects used.

RestrictionSpacesOfStationsPartIV has gained a section 0.23 (standard lattice modes, tensor units and universal orders, "belongs in RestrictionSpacesOfStationsPartII"). This roadmap keeps citing RestrictionSpacesOfStationsPartII §§1.6 and 4.18 for the internal modes, tensor units and universal orders it uses, which is where that roadmap states them. The `roadmaps resolve` report lists the six family citations as found nowhere; they resolve in the board designs, so these are false positives of a tool that reads only main and the open heads. No Lean name was found missing. I checked every backticked library name of the README at the pin with a scratch file that tests each name in the environment: 36 names, none missing.

## Supplier additions

The plan's `gaps` list is empty, and no statement was found missing at this stage. `additions.json` is `{"additions": []}`. Clause 1.4(a), which belongs with HyperfiniteLengthCategoriesPartII §4.11(b), is stated in this roadmap with a sentence saying so, because that supplier is a board design and not a roadmap on main.

## Adversarial pass

On every statement written or changed here, and on the headline statements the Summary restates.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `weightedLength_add` / 0.22(a), every real weight | ℤ, (4ℤ, 2ℤ, ℤ) with w = 1 and w = −3; (0, 2ℤ, ℤ) | log 2 + log 2 = log 4 = 1.386294; −3·log 2 − 3·log 2 = −3·log 4 = −4.158883; non-commensurable ends: 0 + 0.693147 ≠ 0 | true for every weight; X ⇄ Z needed | weights made real |
| `weightedLength_le_of_commensurable` / 0.22(c) | w = 1 and w = −1 on W = 4ℤ ≤ X = 2ℤ, Y = Z = ℤ; W = 0, X = 2ℤ, Y = Z = ℤ | 0.693147 ≤ 1.386294; −0.693147 > −1.386294; vol(0, ℤ) = log 0 = 0 < log 2 | needs w ≥ 0 and W ⇄ Z, both carried | new Check |
| `weightedLength_comap_eq_map` / 0.22(e), every weight | r = 2· on ℤ, X = ℤ, Y = 4ℤ; r = 0; projection ℤ² → ℤ with X = ℤ², Y = 2ℤ | r⁻¹(4ℤ) = 2ℤ = r(ℤ): log 2 both; r = 0: [X : X] = 1 and [0 : 0] = 1, both 0; [ℤ² : 2ℤ × ℤ] = 2 = [ℤ : 2ℤ] | true; it is `AddSubgroup.relIndex_comap` termwise | none |
| `weightedDebt_add` / 0.22(f), every weight | ℤ, (2ℤ, 3ℤ, 5ℤ); (0, ℤ, 2ℤ) | (log 2 − log 3) + (log 3 − log 5) = log 2 − log 5 = −0.916291 = debt(2ℤ, 5ℤ); with X = 0 not linked to Y: 0 + (0 − log 2) = −0.693147 ≠ debt(0, 2ℤ) = 0 | true; linking needed | none |
| `telescoping_geometricMesh` / 0.23 | δ = (log 2)/10; (α, β) = (1.05, 1.9), (2^0.3, 2^0.3), (2^0.3, 2^0.5); f = log, −1/x, −log | S = {1, …, 8}: 0.038546 ∈ [0, 0.138629], and 0.028919 ≤ 0.136711 for −1/x; S = ∅: 0; S = ∅ and difference 0.2·log 2 = 0.138629 = 2δ, the bound attained; f = −log with e = 0: −0.038546 < 0 | true; monotonicity needed; the bound 2e is sharp | none |
| `telescoping_geometricMesh`, context | α ≤ 0 excluded by `0 < α`; `MonotoneOn f (Set.Ioi 0)` with every argument positive (α, β, exp) | the set S is finite (z > log α/δ − 0 and z < log β/δ − 1), so the finsum is a finite sum | statement as in README; no junk value enters | none |
| Summary: the floor | 1.6(f)–(h) | density = multiple·runs(K_p)·height(8·beat) ≈ multiple·(bar²/log p)·2·bar; times mass ≈ log p gives 2·bar·multiple·bar² | agrees with 1.6(h), same hypotheses (p in the menu, multiple(I) moderate) | Summary reworded |
| Summary: clearing exponents | ℚ(i) at 2 | diff(2) = 2·log 2/2 = 0.693147, ⌈diff/log 2⌉ = 1, b_full = 3·m_s, 9 at m_s = 3 | agrees with 3.11 for every slot and internal prime | "internal prime p" added |
| Summary: depth and twist | e > 0 | B_s(a.twist e) = p^e·B_s(a) ≤ B_s(a), drag falls by ≈ fare(p, e)·ν_s > 0 | the twist lowers the depth, as 3.13(d) says; valid a and e/n moderate at d carried | none |
| Summary: node | bands (1, 2), (3, 6), p = 3, k = 1 | ν_t = t.t·(1/3 − 1/6) = t.t/6; s.t·ν_t·log 3 = 0.183102·s.t·t.t | agrees with 4.19(e) under the pairing | none |
| 1.6 Check (C01) | p = 2, N = 10, cell 1; [k:ℚ] = 1, 2 | 1/a_1 − 1/b_1 = 2^(−0.1) − 2^(−0.2) = 0.062482; term 0.062482·μ_c/area at both degrees; [C(1, 1) : 0] and [O : 0] infinite | the terms and their sums as stated | C01 |
| 1.1(a) route | ℂ_[2], any number field K | `NumberField.Embeddings.card K ℂ_[2]` elaborates (CharZero and `PadicComplex.isAlgClosed` found) | the count [K:ℚ] holds | citation added |
| 1.1 Check (N02) | p = 2, n = 1 | log 2/log(1 + e^(−1)) = 2.212678 | printed 2.2127 | N02 |
| 1.3 Check (N02) | Fog(3, 3.8) | (1 + err)·log(3.8/3) = 1.0717735·0.236389 = 0.2533552 | printed 0.253355; 0.215320 ≤ 0.253355 | N02 |
| 4.17(b) route (C02) | RestrictionSpacesOfStationsPartIV §2.7 in its design | (a) powers of forking elements fork; (c) X_j and X_k fork for j ≠ k | the cited clauses say what is used | C02 |
| 1.4 sentence on (a) | HyperfiniteLengthCategoriesPartII §4.11(b) in its design | (b) is stated for slim μ and legal f; 1.4(a) is for every internal finite-support μ and native f | 1.4(a) extends it, as the sentence says | sentence added |

Context check (rule 2): the Lean file has no `variable` or `include`. Every binder is in each declaration's own signature, which the `#check @` output below confirms.

## Elaboration

`lake env lean <Suggested.lean>`, run from the content checkout after the import header was set:

- 5 warnings, each "declaration uses `sorry`", at lines 65, 75, 86, 97 and 110 (the five theorems);
- no other message.

The header has two imports, `Mathlib.Analysis.SpecialFunctions.Log.Basic` and `Mathlib.GroupTheory.Commensurable`. These are exactly what `#min_imports` printed when the file was elaborated with `import Mathlib`; the `#min_imports` line was then removed and the file elaborated again with the new header. The file is 119 lines. It has no `set_option`, no sorry'd data, and imports no roadmap's or other package's module. Its first line is `module`, and it uses `public import` and `@[expose] public section` as the sibling package RestrictionSpacesOfStationsPartIII does.

**`#check @` comparison.** A scratch copy of the file with `#check @name` for all seven declarations was elaborated once. Each elaborated type matches its README statement:

- the two definitions take a finite C, rings R c, modules M c, real weights and two families of submodules;
- `weightedLength_add` takes commensurability of X c and Z c at every c, X ≤ Y and Y ≤ Z;
- `weightedLength_le_of_commensurable` takes `∀ c, 0 ≤ w c`, commensurability of W and Z, W ≤ X and Y ≤ Z;
- `weightedLength_comap_eq_map` takes a family of linear maps and no other hypothesis;
- `weightedDebt_add` takes the two commensurability hypotheses;
- `telescoping_geometricMesh` takes 0 < δ, 0 < α ≤ β, `MonotoneOn f (Set.Ioi 0)` and the increment bound for z with α ≤ pt(z + 1).

Nothing needed changing.

## Dependency check (final README)

    depcheck: 139 roadmaps, 691 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check (final README)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Sources

No new source was fetched, and `needs-references.toml` was not written: nothing is missing. In `sources.toml`, only `cited_for` changed. The Summary no longer names the manuscripts, so "Summary" is replaced by "Conventions" and "Scope and ownership" for OAI26TSF and OAI26BSD, and "Conventions" was added for OAI26lib. Spot-check of the cached OAI26lib file (R/Engine/Volume.lean, the manifest's key file): `vol_add` (OAI26lib line 44) takes Link X Z, X ≤ Y, Y ≤ Z; `vol_inf`, `vol_sup` and `vol_zero` (lines 56, 64, 73); `Link.mono` (line 82) takes Link W Z, W ≤ X, Y ≤ Z; `vol_trim` (line 116) takes X ≤ Y ≤ X ⊔ earth. These are the forms of 0.22(a)–(d) and 1.6(a)–(e), and the file contains no `sorry`.

Classical facts used by the text I wrote are cited to Mathlib: relative indices, commensurability, the modular law, telescoping, the count of embeddings, and log and exp bounds. The three entries of `## References` are all texts of one collection (two machine-written manuscripts and their formal library). I take the following as new with that collection: every object and statement of Layers 1–4 (atlases at a station, lands, the mesh measure with its fogs, pulses, volumes, pens and winds, walls, berths with their clearing exponents and depths, the exchange of p against U, grids, visas, lens matches, the polar selector, the bounds of a pairing, the trim pen). Layer 0 is elementary and standard: the index calculus is Mathlib's, and 0.23 is a telescoping estimate proved in its route.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope (six parts, headline, fairness, layers) | Summary, How to read the build, Downstream consumers, Scope and ownership | reworded; the Summary was rewritten to the 500-word shape, end goal and Part VI headline first |
| Statuses (T1, definitions, closed terms, PrismAPI) | Conventions (*Sources and status*); each section's Status line | reworded (as in the design) |
| Owned elsewhere and not restated | Conventions, Scope and ownership, Exact supplier contracts | reworded; ids at the suppliers' present designs |
| Conventions (z, PrismAPI, menu, transfer, ≈ at G, F1–F5, files R and B) | Conventions | reworded |
| §1 | 1.1 | reworded (as in the design); this package adds a Mathlib citation to the route of (a) |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; one Check's last digit corrected (N02) |
| §4 | 1.4 | reworded; this package adds the sentence saying where clause (a) belongs |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded; the first Check reworded (C01), statement unchanged |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | same |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | same |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded; a citation in the route of (b) names its roadmap (C02) |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | same |
| §21 | Provenance (now directly after Layer 4) | reworded; manuscripts by printed number and page |
| Why it matters | Summary (end goal: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through RestrictionSpacesOfStationsPartVI), Downstream consumers | reworded |
| Known sources | References, sources.toml | reworded |

No filed statement is changed, dropped, weakened or strengthened. No row is `corrected:` (no earlier repair corrected a filed statement), and none is `NOT CARRIED`.

## Beyond the filed text

- `Suggested.lean`, stating 0.22(a), (c), (e), (f) and 0.23, with the two definitions they need.
- 0.22 for real weights, and its Check *Negative weights break (c)*. 0.22 and 0.23 themselves were added by the design.
- The sentence in 1.4 saying where clause (a) belongs.
- The Mathlib citation `NumberField.Embeddings.card` in the route of 1.1(a).
- The `## How to read the build` section and the rewritten Summary.

## Doubts about the filed text

- The filed needs line of §1 cites "PL-IV §7(1)–(2)". PressureLawsAndTaggedPacketsPartIV, now §3.7 at its open head, names meshes, panes and scanners only inside a route and disclaims them in its scope. They are therefore defined in 1.1, as the design did. No statement changes.
- The filed status, "proved in the collection's Lean development" with closed terms, was spot-checked on R/Engine/Volume.lean (no `sorry`; the 0.22 and 1.6 laws present with the hypotheses used). Nothing was compiled.
- No filed statement was found false, and no slip was corrected.

## Notes for the worker

- Ownership against open pull requests was checked with `roadmaps grep` and `roadmaps show` at the heads of the open roadmap pull requests, and with the overlaps report; nothing shared.
- The six family suppliers are still board designs. Once they reach content main or open pull requests, the `*Needs:*` lines and Dependencies paragraphs should take the signed form (`Name §id`), together with the Conventions sentence that announces the unsigned form.
- No passage of any text read was suspicious.
