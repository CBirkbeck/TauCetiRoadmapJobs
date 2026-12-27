# Port report: RestrictionToSynchronizedIntervalsPartV

- Branch: `roadmap/restriction-to-synchronized-intervals-part-v`
- Head commit: `0973ba4db3fc9e99c27531ec660e7c49fce688b2`, on top of main at `5ece566`
- Files: `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartV/README.md`, `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartV/Suggested.lean` and `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartV/metadata.toml`. Nothing outside the folder changed, and `additions.json` is empty, so no supplier addition was made.

## Build

`lake build TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV.Suggested`:

```
✔ [1263/1264] Built TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV.Suggested (3.5s)
Build completed successfully (1264 jobs).
```

The build gives 0 warnings. The file declares nothing, so it has no `sorry`. A rebuild on the committed tree gave the same line.

Signature check: the file has no declaration, so there was nothing to `#check @name`. The mechanical comparison of elaborated types with the README was therefore not run, and no binder could have been lost.

## Gate

```
gate RestrictionToSynchronizedIntervalsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc)
```

The first gate run, before the commit, failed only on `dirty=1` (the folder was not yet committed). The run after the commit passes.

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 172 roadmaps, 1000 edges, 0 problem(s)
```

It reports no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc)
sections: 0 finding(s) against 5ece566b5dbb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves three results about arithmetic that the source collection's formal proofs reach from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The proofs of the first two reach them through RestrictionToSynchronizedIntervalsPartVI, PartVII and PartVIII. Those parts carry the slot bindings under branch, vertical and local actions, the rebased trial, and the proofs of the family's arrangement theorem and closing statement. The finiteness proof assembles a variant of that argument from the family's lemmas.

This fifth part of eight supplies two calculi to the later parts.

The first is the calculus of relations that present one object of a length category at a scale as a subquotient U/L of another. Subobjects, maps, products, ports, rolls and wraps descend along such a relation with exact dimensions. In particular:
- dim r(D) = dim(D ⊓ U) − dim(D ⊓ L);
- a descended map has kernel r(ker f) and rank dim f(U) − dim f(L) when f(U) ⊓ K ≤ f(L).

The second part of that layer, the cold balance, derives the rank formula unit·min(res x, Σ res μ) for joint evaluations from surjectivity at the critical widths only.

The second calculus concerns the bindings of a synchronized cut U of rooted station plates:
- the bindings are free of mass mass(U)·res x;
- on every arc (a, b) of a prime they meet the arc projection in exactly B·mass(U)·res x·res(log(b/a)/log p);
- their slot bindings are free bars of mass mass(U)·res μ_s and form radial families along carved slots.

The length categories, relations and maps come from HyperfiniteLengthCategoriesPartIII. Rolls, free bars, plates, pages and synchronized cuts come from RestrictionSpacesOfStations and its Parts II and III. The telescoping rule on intervals comes from RestrictionToSynchronizedIntervalsPartIII.

None of the four headlines is statable against the pinned Mathlib and Tau Ceti, because their carriers do not exist there. `Suggested.lean` says so for each and declares nothing.

## Dependencies that are still pull requests or board designs

Suppliers that are open roadmap pull requests, all earlier in the merge order:
- RestrictionSpacesOfStations
- RestrictionSpacesOfStationsPartII
- RestrictionSpacesOfStationsPartIII
- RestrictionToSynchronizedIntervalsPartIII

RestrictionToSynchronizedIntervalsPartIII has been opened as a pull request since this job's index was taken. That is why the citation list reported it as found nowhere.

Suppliers that are accepted board designs, with neither a pull request nor a README in the roadmap repository yet, all earlier in the merge order:
- HyperfiniteLengthCategories
- HyperfiniteLengthCategoriesPartII
- HyperfiniteLengthCategoriesPartIII
- HyperfiniteLengthCategoriesPartVI

I opened each cited section in the board design's README: HyperfiniteLengthCategories §§2.5, 4.11 and 4.13; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12 and 5.14; HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 2.22, 3.9–3.14, 3.23, 4.15 and 4.17; HyperfiniteLengthCategoriesPartVI §4.14. All 22 exist.

Open pull requests cited for comparison only, which are not suppliers and are not on any *Needs:* line:
- DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6, read at its head;
- InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c), read at its head. This roadmap comes later than this one in the merge order (660 against 657), but a comparison is not an edge, and the dependency check reports nothing.

The end goals ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open pull requests, and TateShafarevichFiniteness is on main. They are named in the Summary only, as results served, not as suppliers.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the rule:
- it has one module docstring naming the four headlines (descent, cold balance, exact balance, slot bindings) and the carriers each lacks;
- it declares nothing, with no sorry'd data, `set_option` or padding;
- it has one Mathlib import, `Mathlib.Order.ModularLattice`, which exists at the pin.

It is kept unchanged. No headline is statable at the pins:
- no length category at a scale, rolling action, station plate or synchronized cut exists in Mathlib `9a422c5` or Tau Ceti `f98bd9c`;
- none of the carrier-defining roadmaps is on main.

## Supplier replacements and duplication removals

There were no replacements and no removals. The sweep was done by object, with `roadmaps grep` over main and all open roadmap pull requests, and over the board designs of the suppliers. It covered partial surjections, subquotient presentations, SliceOK and shares of arcs, synchronized cuts, bind₂ and knot₂, SplitCell, Reed, the twin bound, heat, tight intervals, sector projections, stitches, Ported and the cold balance.

- The only roadmap stating "synchronized cut" is RestrictionToSynchronizedIntervalsPartIII, which cites this roadmap downstream.
- "sector projection" hits elsewhere are other objects, such as superselection sectors in QuantumFoundations. This roadmap's sector projection is built from the sectors of HyperfiniteLengthCategoriesPartVI §4.14, which is cited.
- "stitch(" in RestrictionSpacesOfStationsPartVI §1.3 and InterpolationAtRetainedPlacesPartV is a different object, the stitching of a printing into plates. This is now disambiguated in the Conventions; see below.
- HyperfiniteLengthCategoriesPartIII §3.11 states only dim vert R + dim dom R = dim R = dim ker R + dim range R. The descent formula of 1.1(c) and 1.1(c′) for a subobject D is not stated there, so it is this roadmap's own.
- InterpolationAtRetainedPlacesPartIV §0.27, the second isomorphism theorem for two zones of a wire, is a special case of 1.1(c) with 1.3(d). InterpolationAtRetainedPlacesPartIV §5.22(c), the rank of the joint evaluation of the lamps of a run, has the formula of 1.5(b) under other hypotheses. Both roadmaps are later in the merge order, so this roadmap owns its general forms. The README lists both under "Compared only"; no change is needed here.
- Mathlib (`LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le`) and Tau Ceti (`TauCeti.SubquotientPresentation`, `TauCeti.SubquotientPresentation.mapInduced`) carry the module and abelian forms. I checked each at the pin:
  - `Mathlib/LinearAlgebra/Isomorphisms.lean:116`
  - `Mathlib/LinearAlgebra/Quotient/Basic.lean:170, 226, 239`
  - `Mathlib/LinearAlgebra/LinearPMap.lean:997`
  - `Mathlib/LinearAlgebra/Dimension/LinearMap.lean:90`
  - `TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean:118, 868`

  They remain comparisons, because the length categories here are not presented as module or abelian categories.
- `le_of_forall_pos_le_add`, the one Mathlib input, is the `to_additive` form of `le_of_forall_one_lt_le_mul` (`Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean:77`). Its hypotheses are `LinearOrder`, `DenselyOrdered`, `ExistsMulOfLE` and `MulLeftReflectLT`, as the supplier contract says.

Ownership against open work was checked against main and every open roadmap pull request, with `roadmaps grep`, which searches all heads. It was also checked against the board designs of the suppliers. This roadmap is the owner of the calculus of presented subquotients and of the bindings: no earlier roadmap states either.

## Changes made at the port

All changes are in the README. In total 5 lines changed from the package.

1. **Summary, second sentence (end-goal chain).**
   - Before: "They are reached through PartVI …, PartVII … and PartVIII …".
   - Now: "The proofs of the first two reach them through PartVI …, PartVII … and PartVIII …, and the finiteness proof assembles a variant of that argument from the family's lemmas".
   - Reason: the filed "Why it matters" says only the zeros and rank proofs apply the arrangement theorem and the closing statement. The finiteness proof assembles a variant from the family's lemmas. The new wording also matches RestrictionToSynchronizedIntervalsPartIII's Summary at its head. This narrows the sentence and adds no claim.
2. **Review C02 (accepted review), applied for one supplier.** RestrictionToSynchronizedIntervalsPartIII now has an open pull request (#9483 at 538a9fc), which the section check reads. So `RestrictionToSynchronizedIntervalsPartIII §1.7` is now written with its id on the *Needs:* lines of 2.6 and 2.10, and dropped from their trailing "the sections of … that the Dependencies … list" phrase. The Conventions sentence that explains the form now names four roadmaps without ids, and lists RestrictionToSynchronizedIntervalsPartIII with the roadmaps cited by id.
   - I tested the remaining four suppliers (the HyperfiniteLengthCategories family) in a scratch copy. The signed form still gives `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name`. Their ids stay in the Dependencies paragraphs, as C02 itself prescribes until those roadmaps have READMEs the section check reads.
3. **Conventions, "Words with other meanings".** Added "its *stitch* stitch(U) (1.3(d)) is a relation, not the stitching of a printing into plates of RestrictionSpacesOfStationsPartVI §1.3". RestrictionSpacesOfStationsPartVI is earlier in the merge order, and §1.3 at its head ("Hoisting a printing") defines stitch(z, h).

The accepted review's other remarks were already applied in the package and were kept:
- C01: the quantifier of the cold balance in the Summary;
- N01: "the family's filed texts" reworded.

The red-team rounds' corrections and notes were also kept.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head (#9483 at 538a9fc) | yes | (b) chunk form: val f(x, y) ≤ₐ 0 whenever y − x ≤ d, d > 0 with 1/d g-moderate, gives val f(a, b) ≤ₐ 0; used with chunk length 1 in the route of 2.6(b) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head (#9483 at 538a9fc) | yes | (b) quadratic form: val f(x, y) ≤ₐ C·(y − x)² with C g-moderate gives val f(a, b) ≤ₐ 0; used at g = G in the route of 2.10(a) |
| Conventions | RestrictionSpacesOfStationsPartVI §1.3 | yes, open head (#9166) | not a need | names the other meaning of "stitch" only |

## Adversarial pass (upstream read-through)

I recomputed every Check and every convention witness of the README against its section.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L), with its leak form | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, D = ⟨e₁ + e₂⟩ and D = ⟨e₂ + e₃⟩ | 1 = 1 − 0; 0 = 0 − 0; leak form 1 − 0 = (2 − 0) − (1 − 0) | holds; the variant without U gives 1 ≠ 0 | none |
| 1.1(c′) dim r(D) + dim(D ⊓ ker r) = dim(D ⊓ dom r) + dim vert r | full relation k × k at D = ⊥ and D = ⊤ | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1 | holds; without vert r it would give dim r(⊥) = 0 | none |
| 1.1(c) join clause | k², r = {(a e₁, a)}, D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩ | r(D) = r(E) = 0, r(D ⊔ E) = k | hypothesis needed; the Check is right | none |
| 1.2(b) kernel and rank | r = id of k, s = k × 0 (vert 0, ker k), f = id | ker f′ = k, r(ker f) = 0; rank f′ = 0 against 1 − 0 | the hypothesis f(U) ⊓ K ≤ f(L) is needed | none |
| 1.2(c) projector rank | k² → k by (a, b) ↦ b; p = (0, b), q = (a, 0) | rank 1 = 1 − 0; rank 0 = 1 − 1 | holds | none |
| 1.3(c) needs dim Π K = dim L | one point, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L; f′ is not injective | the hypothesis is needed | none |
| 1.4(b) freeness of the quotient | (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | X′ = ℤ/p², length 2 = 2·1 with Im₁ of length 1; second L: 1 = 2m has no solution, and X/L has length 3, odd | holds; freeness of L is needed | none |
| 1.4(c) crop form | ℤ/p⁴, S = T = pX, π = ψ onto S/p²S, A = 1, B = 2 | dim g(drip) = 2 = leak(pX, p³X) = 3 − 1 = dim p²X | holds | none |
| 1.5(a) needs red_p(A ⊓ B) = red_p A ⊓ red_p B | A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ mod p^D | red A ⊓ red B has length 1, red(A ⊓ B) = 0; joins have lengths 2D against 2D − 1 | the hypothesis is needed | none |
| 1.5(b) cold balance | I empty; one slot at x = μ_s and x = 0; two slots res μ = 0.3, 0.5, res x = 0.5 | 0 = unit·min(res x, 0); unit·res μ_s, 0; c = 0.625 gives thinned sum 0.5 and rank 0.5 = min(0.5, 0.8) | holds; max in place of min fails at x = 1 | none |
| 2.6(a) shares | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2) + (2, 3); a = 0; a < 0 | 1; 1/2; 1/2; (log 2 + log 1.5)/log 3 = 1; share(p, 0, 0) = 0; share = 1 | holds for a > 0 (as corrected) | none |
| 2.6(b) needs subadditivity | p = 3, slope 1/2, f = [b > 2a] | f(1, 3) = 1 > 0 + 0; 1 > 1/2 | the hypothesis is needed | none |
| 2.8(b) twin bound | ℤ/p², B = 2: D = 0, g = id, h = 1; D = X, f = g = 0 | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1 | equality is attained | none |
| 2.8(f) exact balance at the ends of an arc | b = a; b = a·num p | share 0, heat 0; share 1, heat = dim bind = B·mass·res x | holds | none |
| 2.10(a) needs legality | φ = 0 on infinitesimals, ε = res(1/v(G)) otherwise, on [0, 1] | the hypotheses hold with C = 1 (res((y − x)²) ≥ 4^(−n) > ε); f(0, 1) = −ε < 0 | conclusion fails; overspill excludes legality | none |
| Summary end-goal chain | filed "Why it matters"; RestrictionToSynchronizedIntervalsPartIII Summary at #9483 | zeros and rank through Parts VI–VIII; finiteness by a variant from the family's lemmas | the old sentence lumped the finiteness proof into the chain | reworded (change 1) |
| Supplier contract of RestrictionToSynchronizedIntervalsPartIII §1.7(b) | its text at 538a9fc | quadratic form with C g-moderate; chunk form with d > 0 and 1/d g-moderate | matches the contract word for word in substance | none |

Nothing in the README was found wrong, vacuous or unsourced beyond change 1.

## Unresolved

- **Four suppliers without ids on the *Needs:* lines (C02).** HyperfiniteLengthCategories and its Parts II, III and VI are board designs with no README the section check reads, so their ids cannot yet be signed on the *Needs:* lines (tested: `UNRESOLVED`). Their ids stand, with the section sign, in each layer's Dependencies paragraph. When those roadmaps reach the roadmap repository, they should move onto the *Needs:* lines, and the Conventions sentence explaining the form should be dropped.
- **RestrictionToSynchronizedIntervalsPartIII's downstream entry.** At #9483 its Downstream consumers say this roadmap "uses the pencils of 1.2 and the telescoping on an interval … (1.7(b))". This roadmap uses only 1.7(b): no section here cites PartIII §1.2, and the filed text names only "Part III §7(b)". That is a remark for PartIII's pull request, not a change here.
- **Summary length.** The Summary runs to about 610 words, above the guideline of about 500 for a long roadmap. It carries four headline statements with their full hypotheses, and I did not shorten them.
- **Comparison with a later roadmap.** The comparison with InterpolationAtRetainedPlacesPartIV (later in the merge order) stays as a comparison; it is not a supplier edge.
- No suspicious instruction was found in any text read: the package, the reports, the filed text, or the supplier and open pull-request READMEs.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, parts, headlines, contract) | Summary; Scope and ownership; Downstream consumers | reworded; the contract is cited at RestrictionToSynchronizedIntervals §6.17, the family's §17 of Part I |
| Statuses (T1, T2, nothing built) | Conventions, Statuses | reworded |
| Owned elsewhere and not restated | Conventions (citation table, notation); Exact supplier contracts | reworded, short numbers mapped to supplier ids |
| Standing data | Conventions, Plates; Layer 2 introduction | reworded |
| §1 | 1.1(a)–(c) | reworded; 1.1(c′) beside it |
| §2 | 1.2(a)–(d) | reworded; 1.2(a′) beside it |
| §3 | 1.3(a)–(d) | reworded |
| §4 | 1.4(a)–(c) | reworded; the first sentence of (c) is cited: HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥ (the same identity) |
| §5 | 1.5(a)–(b) | reworded; 1.5(a′) beside (a) |
| §6(a) (the clause "share(p, a, a·num p) = 1") | 2.6(a) | corrected: RT-RestrictionToSynchronizedIntervalsPartV~1b/F01. Filed "share(p, a, a·num p) = 1", now "… = 1 for a > 0" (false at a = 0) |
| §6(b) (residue form) | 2.6(b) | corrected: RT-RestrictionToSynchronizedIntervalsPartV~1a/C01. Filed without subadditivity in the residue form, now with it (false without it, third Check of 2.6) |
| §6 (rest: (c), (d), route, Needs) | 2.6(c)–(d) | reworded; the filed need "Part III §7(b)" is now on the *Needs:* line as RestrictionToSynchronizedIntervalsPartIII §1.7 (port) |
| §7 (opening, Definition, (a), (b)) | 2.7 Preliminaries, Definition, (a), (b) | reworded; route of the last claim of (b) follows the library's Sync.cut (FIX-RT~2) |
| §8 | 2.8(a)–(f) | reworded; the case a = b split off in the route of (e); the stability clause of (f) states Slim x |
| §9 (preliminaries, Definition, (a)–(e)) | 2.9 Preliminaries, Definition, (a)–(e) | reworded |
| §10 (carving, (a)–(d)) | 2.10 Carving, (a)–(d) | reworded; the filed need "Part III §7(b)" is now on the *Needs:* line as RestrictionToSynchronizedIntervalsPartIII §1.7 (port) |
| Why it matters (end goal) | Summary, first two sentences | reworded; the chain now follows the filed sentence that the finiteness proof assembles a variant from the family's lemmas (port) |

Statuses are carried as filed:
- §§1–5: T1;
- §6: (a)–(b) T1, (c)–(d) T2;
- §7: T2;
- §8: (a)–(c) and (f) T1, (d)–(e) T2;
- §9: T2;
- §10: carving and (a)–(c) T1, (d) T2.

## Beyond the filed text

- Added at the package and kept:
  - clauses 1.1(c′), 1.2(a′) and 1.5(a′);
  - the Checks, Conventions tables and witnesses, Examples and Downstream consumers;
  - the comparisons with Mathlib, Tau Ceti `TauCeti.SubquotientPresentation` and `mapInduced`, and InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c);
  - the first Check of 2.10 (overspill, HyperfiniteLengthCategories §4.13);
  - the citation of HyperfiniteLengthCategoriesPartIII §3.12(d) in 1.4(c);
  - the red-team additions to routes and *Needs:* lines.
- Added at the port: the disambiguation of "stitch" against RestrictionSpacesOfStationsPartVI §1.3 in the Conventions.

## Doubts about the filed text

- Carried from the package, unchanged:
  - The filed *Needs* of §7 names §§4 and 6, which neither the route nor Bind.lean uses.
  - The filed *Needs* of §4 names RestrictionSpacesOfStations §10, which no step uses.
  - §8(f) is filed as T1 "from (c), (e)" while (e) is T2.
  - §5(a) is filed for a gauge at a label, while the library states it for reduction data at a label; 1.5(a′) states the general form.
- The two filed statements found false (§6(a) at a = 0, and the residue form of §6(b) without subadditivity) were corrected by the red-team repairs; the corrections are recorded in the table above.
- No new doubt arose at the port.


Pull request: #9491 (roadmap/restriction-to-synchronized-intervals-part-v at 0973ba4)
