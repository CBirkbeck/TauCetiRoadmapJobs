# PORT-RestrictionSpacesOfStationsPartV

Branch `roadmap/restriction-spaces-of-stations-part-v`, head commit `6bc38e1385836ca0253627e143da61733e7a2111` (`6bc38e1`). It is one commit on main `e868949`, with the message `RestrictionSpacesOfStationsPartV: roadmap (README, Suggested.lean, metadata)`. The commit adds `TauCetiRoadmap/RestrictionSpacesOfStationsPartV/{README.md,Suggested.lean,metadata.toml}` and touches nothing outside the folder. The package adds nothing to any supplier (`additions.json` is `{"additions": []}`), so the port writes no addition.

## Build

`lake build TauCetiRoadmap.RestrictionSpacesOfStationsPartV.Suggested`:

```
⚠ [4021/4022] Built TauCetiRoadmap.RestrictionSpacesOfStationsPartV.Suggested (4.9s)
warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartV/Suggested.lean:61:8: declaration uses `sorry`
warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartV/Suggested.lean:71:8: declaration uses `sorry`
warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartV/Suggested.lean:81:8: declaration uses `sorry`
Build completed successfully (4022 jobs).
```

There are 3 warnings, all `declaration uses sorry`, one for each of the three theorems. There is no other message. `Suggested.lean` is byte-for-byte the package's file; the port changed only the README.

**`#check @name`.** I appended `#check @…` for all five declarations to the module, built it once, and then restored the file (`cmp` against the package's file: identical). The elaborated types are:

- `weightedLength` and `weightedDebt`: a `Fintype C`, rings `R c`, additive groups `M c` with `Module (R c) (M c)`, real weights `C → ℝ` and two families of submodules.
- `weightedLength_add`: adds `∀ c, Commensurable (X c) (Z c)`, `X ≤ Y` and `Y ≤ Z`.
- `weightedLength_le_of_commensurable`: adds `∀ c, 0 ≤ w c`, `∀ c, Commensurable (W c) (Z c)`, `W ≤ X` and `Y ≤ Z`.
- `weightedDebt_add`: adds the commensurability of X with Y and of Y with Z at every c.

These match README 0.22, 0.22(a), (c) and (f) exactly, with the same generality: arbitrary, possibly noncommutative, rings, and real weights except where (c) needs nonnegative ones. No binder is missing and nothing changed. The file has no `variable` or `include`.

## Gate

On the committed head:

```
gate RestrictionSpacesOfStationsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
```

The run before the commit differed only in `dirty=1`, because the folder was untracked then.

Dependency check (`gate --depcheck … --movable`), on the final README:

```
depcheck: 150 roadmaps, 777 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`), on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against e86894938a55 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`check_fingerprint_changes.py --base main` lists no section of this roadmap. It is new to main, so no fingerprint-change file is needed.

## Draft pull request body

This roadmap serves three end results that the source collection's formal assemblies reach from named inputs. The zeros of the completed L-function of an elliptic curve over ℚ lie on the line Re s = 1 (ZerosOfEllipticLFunctions). The rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing). Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through RestrictionSpacesOfStationsPartVI, whose headline gives every fair boat a printing with hoisted plates that satisfy the nine pages, the gauge law and the air page. Part VI builds the hot operations of that printing from the lattices, volumes and estimates of this part, the fifth of six.

This part spreads the lattices of one prism ring (RestrictionSpacesOfStationsPartIV) over an *atlas*: a mesh of the shell (1, p) into cells of equal logarithmic length, with a Witt prism of PressureLawsAndTaggedPacketsPartIII at each embedding of a Galois number field into ℂ_p. A station fixes an atlas at each internal prime, and every statement that uses an atlas assumes the prism statement PrismAPI. The roadmap states:
- weighted lengths and debts of finite families of submodules, for every finite family of modules over arbitrary rings;
- the telescoping of a nondecreasing function over a geometric mesh;
- atlases, lands, the mesh measure with its fogs, integrals of native integrands, pulses, and the density and volume of two lands;
- pens and winds acting on lands, with walls between the floor and the integral land;
- the berths of a slot (the lanes of the power lattices of its rooms), with their clearing exponents, gaps, depths, the exchange of p against U, grids and visas;
- the joint lattices of a pairing of slots, with the polar selector, the bounds of a pairing and the trim pen.

There are four headlines. The first is stated in `Suggested.lean`: the weighted length Σ_c w_c·log[Y_c : X_c ∩ Y_c] is additive along X ≤ Y ≤ Z when X_c and Z_c are commensurable, it is monotone for nonnegative weights, and its debt is additive along commensurable families. The other three are:
- the volume of the floor, vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar²;
- the clearing exponents p^(shift a)·plain(s) ≤ B_s(a) ≤ p^(shift a − b_full(s, p))·plain(s), with the exact depth of a lattice mode;
- the volume ≈ s.t·ν_t·log p of the node of a pairing.

These three are not statable at the pins, because prisms, stations, internal types and scales are in neither Mathlib nor Tau Ceti. Mathlib's relative-index calculus is cited, not restated.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets: Conventions (bands) and §1.1 (frames).
- PressureLawsAndTaggedPacketsPartIII: §3.7 (Witt prisms and PrismAPI). §3.8 is named only to say it is not used.
- RestrictionSpacesOfStations: §§1.5, 1.6 and 1.7. §2.9 is named only in a remark on the word "depth".
- RestrictionSpacesOfStationsPartIII: §§1.2 and 1.6. §2.7 is named only in a remark on the word "grid".
- RestrictionSpacesOfStationsPartIV: §§1.1–1.5, 2.6–2.9, 3.13, 3.14, 4.15–4.17, 5.18 and 5.21.

Three more suppliers are neither on main nor in an open roadmap pull request. They exist only as board packages, earlier in the merge order: **RestrictionSpacesOfStationsPartII** (1.1, 1.2, 1.6, 2.7, 3.10, 4.18), **HyperfiniteLengthCategories** (2.4, 2.5, 3.6, 3.7, 4.10) and **HyperfiniteLengthCategoriesPartII** (1.1, 1.2, 1.4, 2.6, 4.10, 4.11). Their roadmap pull requests have to be opened, and merged before this one. See *Unresolved*.

The prose also names three roadmaps that are not on any `*Needs:*` line, so they are not dependencies:
- PressureLawsAndTaggedPacketsPartIV §3.7 (open pull request at `9924448`), in 1.1 and the Boundaries;
- PrismaticCohomologyPartIII §7.12 (on main), in *Words with other meanings*;
- RestrictionSpacesOfStationsPartVI (open pull request), as a consumer.

## What moved from the Lean to the README

Nothing moved in the port. The package's `Suggested.lean` already met the Lean form:
- two definitions with real bodies, `weightedLength` and `weightedDebt`;
- three theorems, 0.22(a), (c) and (f);
- two Mathlib imports, `Mathlib.Analysis.SpecialFunctions.Log.Basic` and `Mathlib.GroupTheory.Commensurable`, which are what `#min_imports` printed at the package stage and which build at the pins;
- no `set_option`, no sorry'd data and no roadmap import.

The module docstring names the headlines that are not statable and the carriers each lacks:
- the existence of atlases, 1.1(b);
- the volume of the floor, 1.6(h);
- the clearing exponents, 3.11;
- the depth of a mode, 3.13(d);
- the node volume, 4.19(e).

An earlier red-team round had already moved two declarations into the README. `weightedLength_comap_eq_map` is now 0.22(e) only: it is Mathlib's `AddSubgroup.relIndex_comap` applied to each summand. `telescoping_geometricMesh` is now 0.23 only: it is a tool about a function of a real variable, not a headline. The README's *Formal statements* convention says both.

## Supplier replacements and duplication removals

None. The package restates no supplier statement, so nothing was cited in place of a restatement and nothing was deleted.

I swept by object with `roadmaps grep` over main and the open heads. The searches and what they found:
- "weighted length": only unrelated uses, word lengths in FactorRigidity and code lengths in EntropyAndSourceCoding.
- `weightedLength`, "native integrand", "polar selector": no match anywhere.
- "geometric mesh": only ActivationOfProjectedProductsPartV §2.7, the meshing of a sector, which is another object.
- "mesh of the shell": only PressureLawsAndTaggedPacketsPartIV.
- "lens match": only RestrictionSpacesOfStationsPartVI, which consumes this roadmap.
- "clearing exponent": only unrelated uses in VertexOperatorAlgebrasAndTensorCategories and elsewhere.
- `relIndex`: only uses of Mathlib's lemma in other subjects.

PressureLawsAndTaggedPacketsPartIV, read at its head `9924448`, names meshes, panes and scanners only inside the route of its §3.7 (steps 1–2) and in one Check. Its *Scope and ownership* says these intermediate objects "are not stated here". So 1.1 and 1.3 own them, as the Boundaries say.

RestrictionSpacesOfStationsPartIV at its head `e5203eb` has a section 0.23 (standard lattice modes, tensor units and universal orders). It says that section belongs in RestrictionSpacesOfStationsPartII and that "the internal lattice modes of that roadmap do not occur here". This roadmap uses the internal modes, so it keeps citing RestrictionSpacesOfStationsPartII §§1.6 and 4.18.

Every backticked Mathlib name in the README was checked at the pinned Mathlib. Examples:
- `AddSubgroup.relIndex_*`: `Mathlib/GroupTheory/Index.lean`, lines 89–487;
- `AddSubgroup.Commensurable.equivalence`: `Mathlib/GroupTheory/Commensurable.lean`, line 81, through `to_additive`;
- `IsLocalization.linearMap_compatibleSMul`: `Mathlib/RingTheory/Localization/Basic.lean`, line 135;
- `PadicComplex.isAlgClosed`: `Mathlib/NumberTheory/Padics/Complex.lean`, line 252;
- `NumberField.Embeddings.card`: `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`, line 61;
- `Submodule.gc_map_comap` and `Submodule.map_inf`: `Mathlib/Algebra/Module/Submodule/Map.lean`, lines 217 and 124;
- `Finset.sum_range_sub`: the additive form of `Finset.prod_range_div`;
- `Nat.le_ceil` and `Nat.ceil_lt_add_one`.

All exist. Tau Ceti's `TauCeti.Prism` and `TauCeti.MapFiber.Atlas` are other objects, as the Conventions say.

Ownership against the open roadmap pull requests was checked with `roadmaps grep` at their heads, plus the overlaps report, which lists no conflicting head, no dropped id and no second copy. This roadmap owns Layers 0–4.

## Edits made in the port

- **Summary, the weighted-length headline.** The clause "turns pull-backs along linear maps into push-forwards," is removed. That law is 0.22(e), which the red-team round removed from `Suggested.lean` as a single Mathlib lemma applied to each summand. Listed among the headlines, it would read as a statable headline missing from the Lean file. The law stays in 0.22(e) and in the *Formal statements* convention. Nothing else in the Summary changed, and no claim was added.

Nothing else changed. The package README was already in the required order: Summary, *How to read the build*, Conventions, Layers 0–4, *Provenance*, *Downstream consumers*, *Scope and ownership*, *Exact supplier contracts*, References. `metadata.toml` is `topic = "math.NT"` and `core = true`, the form of the folders on main (for example TateShafarevichFiniteness). The roadmap builds number theory (indices of lattices in prism rings over number fields), so it is core.

I read the whole README again as an upstream reviewer and recomputed its numerical Checks (table below). Every value agrees, and no statement needed a fix.

## Unresolved

- **The three board-only suppliers are cited without the section sign** on the `*Needs:*` lines and in the Dependencies paragraphs, for example `RestrictionSpacesOfStationsPartII 1.2` and `HyperfiniteLengthCategoriesPartII 4.10`. These are RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII: 65 citations. The *Citations of the family* convention announces this form.
  - The form departs from the house rule for `*Needs:*` lines. It is kept because none of the three can be read on main or in an open roadmap pull request: earlier rounds showed that the signed form gives one `UNRESOLVED: … no roadmap has that name` line per citation, while the unsigned form, with the roadmap's name before every id, yields the same supplier edges.
  - Once those three roadmaps are opened as pull requests or reach main, a follow-up should do two things: sign the 65 citations (`RestrictionSpacesOfStationsPartII §1.2`, `HyperfiniteLengthCategoriesPartII §§1.1 and 1.2`), and drop the convention's sentence about the unsigned form.
  - `roadmaps resolve` reports the same three names as found nowhere; that is this situation, not a missing section.
- **ZerosOfEllipticLFunctions and RankAndOrderOfVanishing** are named in the Summary as end goals, as the filed text names them. They are board packages in the merge order, not yet on main or in an open pull request.
- **The status "proved in the collection's Lean development"** is carried as filed. Earlier stages read OAI26lib as text without building it. I did not reopen it.

## Adversarial pass

Every Lean statement is in this table, together with the one statement the port changed (the Summary) and the numerical Checks, which I recomputed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `weightedLength_add` (0.22(a)) | ℤ with 4ℤ ≤ 2ℤ ≤ ℤ at w = 1 and w = −3; empty C; non-commensurable ends 0 ≤ 2ℤ ≤ ℤ | log 2 + log 2 = 1.386294 = log 4; −3·0.693147·2 = −4.158883 = −3·log 4; empty sums 0 + 0 = 0; 0 + 0.693147 ≠ 0 = vol(0, ℤ) (index of 0 in ℤ infinite, log 0 = 0) | true for every real weight; commensurability of X, Z needed and present in the signature | none |
| `weightedLength_le_of_commensurable` (0.22(c)) | W = 4ℤ ≤ X = 2ℤ, Y = Z = ℤ at w = 1 and w = −1; W = X = Y = Z | 0.693147 ≤ 1.386294; −0.693147 > −1.386294 (fails without w ≥ 0); log 1 = 0 ≤ 0 | true; `0 ≤ w c` and W ⇄ Z needed and present | none |
| `weightedDebt_add` (0.22(f)) | ℤ with X = 2ℤ, Y = 3ℤ, Z = ℤ; X = 0, Y = ℤ, Z = 2ℤ (not linked) | (log 2 − log 3) + (log 3 − 0) = −0.405465 + 1.098612 = 0.693147 = debt(2ℤ, ℤ); unlinked: (0 − 0) + (0 − log 2) = −0.693147 ≠ debt(0, 2ℤ) = 0 | true; both linkings needed and present | none |
| `weightedLength`, `weightedDebt` (definitions) | zero module M_c = 0; one component ℤ, X = 2ℤ, Y = 3ℤ | relIndex 1, log 1 = 0; vol(2ℤ, 3ℤ) = log[3ℤ : 6ℤ] = log 2, vol(3ℤ, 2ℤ) = log 3, debt = −0.405465 | the order of arguments is [Y : X ∩ Y], as in README 0.22 | none |
| Summary, weighted-length headline | against 0.22 and `Suggested.lean` | the bullet now lists (a), (c), (f) and nonnegativity: the three Lean theorems | agrees with the Lean file and 0.22 | clause on (e) removed |
| 0.23 and the Check of 1.3(b) | δ = (log 2)/10, (α, β) = (1.05, 1.9), f = log and −1/x | log(1.9/1.05) − 8δ = 0.593064 − 0.554518 = 0.038546 ∈ [0, 0.138629]; (1/1.05 − 1/1.9) − (2^(−0.1) − 2^(−0.9)) = 0.426065 − 0.397146 = 0.028919 ≤ 0.136711 | true; printed values agree | none |
| 1.1(b), number of cells | p = 2, n = 1 | log 2/log(1 + e^(−1)) = 2.212678; N = 3: 0.259921 ≤ 0.367879; N = 2: 0.414214 > 0.367879 | Check agrees | none |
| 1.3(a), (d) | p = 2, N = 10; Fog(3, 3.8) | mass 10·err = 0.717735 between 0.693147 and 0.742897; fog layers 3.031433 to 3.732132, mass 3·err = 0.215320; 0.236389 ≤ 0.358867; 0.215320 ≤ 0.253355 | Checks agree | none |
| 3.10, negative laps | band (0.55, 0.9), p = 2, N = 10 | layers of cells 2–7 at lap −1 run from 2^(−0.8) = 0.574349 to 2^(−0.2) = 0.870551; cell 1 starts at 0.535887 < 0.55, cell 8 ends at 0.933033 > 0.9; first pitch 2^(−0.7) = 0.615572 | Check agrees | none |
| 3.12(b), altitude | band (3, 3.8) | (1/2)(2^(−0.6) − 2^(−0.9)) = 0.061934; 1/3 − 1/3.8 = 0.070175; difference 0.008242 ≤ 2·err/3 = 0.047849 | Check agrees | none |
| 3.13(d), sign witness | band (1, 2), thickness 1, e = n, p = 2 | ν = 1/2, load 1, fare(2, n)·ν = (log 2)/2; depth −res((log 2)/2), real −0.346574 < 0 | agrees with the twist law, depth lowered | none |
| 4.19(e), node | p = 3, k = 1, bands (1, 2), (3, 6) | ν_t = t.t·(1/3 − 1/6) = t.t/6; s.t·ν_t·log 3 = 0.183102·s.t·t.t | Check agrees | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope (six parts, the family's headline, fairness, layers) | Summary; How to read the build; Downstream consumers; Scope and ownership (Boundaries) | reworded |
| What the statuses mean (T1, definitions, closed terms, PrismAPI) | Conventions, *Sources and status*; each section's *Status* line | reworded |
| Owned elsewhere and not restated | Conventions (*Citations of the family*, *Slots and their numbers*, *Lattices of one prism*, *Standing hypotheses*); Scope and ownership; Exact supplier contracts | reworded; ids at the suppliers' present numbering (HLC §§4–7, 9–11 → HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9–4.11; HLC-II §§1, 2, 4(b), 6, 10, 11 → HyperfiniteLengthCategoriesPartII 1.1, 1.2, 1.4(b), 2.6, 4.10, 4.11; PL-III §7 → PressureLawsAndTaggedPacketsPartIII §3.7; Part I §§5–7 → RestrictionSpacesOfStations §§1.5–1.7; Part II §§1, 2, 6, 7, 10, 18 → RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.6, 2.7, 3.10, 4.18; Part III §§2, 6 → RestrictionSpacesOfStationsPartIII §§1.2, 1.6; Part IV §n → RestrictionSpacesOfStationsPartIV at minor id n); PL-IV §7(1)–(2): meshes and panes are defined in 1.1 (PressureLawsAndTaggedPacketsPartIV §3.7 states none of them) |
| Conventions (z, PrismAPI, menu, transfer, ≈ at G, F1–F5, files R and B) | Conventions | reworded |
| §1 Atlases, chips and cells | 1.1 | reworded |
| §2 Lands | 1.2 | reworded |
| §3 The mesh measure, clipping and fog | 1.3 (its clipping is an instance of 0.23) | reworded |
| §4 Integrals of native integrands; the cloud | 1.4 | reworded |
| §5 Pulses, heights and rolls | 1.5 (titled "Pulses, heights and plays") | reworded |
| §6 Density and volume | 1.6 | reworded |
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
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | same |
| §21 What only the manuscript states | Provenance (directly after Layer 4) | moved; manuscripts cited by printed number and page |
| Why it matters (end goal) | Summary, first two sentences (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through RestrictionSpacesOfStationsPartVI); Downstream consumers | reworded |
| Known sources | References | reworded |

The port's one edit, in the Summary's list of headlines, touches no filed section. The removed clause states 0.22(e), which was added by the design. No row is `corrected:`, because no repair report corrected a filed statement. No row is `NOT CARRIED`.

## Beyond the filed text

- Layer 0, from the design: 0.22 (weighted lengths and debts of finite families of submodules, for real weights) and 0.23 (telescoping over a geometric mesh). These are the general forms of which 1.6(a)–(c), (e), the volume clauses of 2.7(b) and 2.8(a), 3.13(a) and 1.3(b) are instances.
- `Suggested.lean`: `weightedLength`, `weightedDebt`, and 0.22(a), (c), (f) as theorems.
- The Checks, the worked values, the *How to read the build* section, the sentence in 1.4 saying where clause (a) belongs, and the Mathlib citations in the routes, for example `NumberField.Embeddings.card` for 1.1(a).
- In this port: nothing new. One clause was removed from the Summary's list of headlines (above).

## Doubts about the filed text

- The filed needs line of §1 cites "PL-IV §7(1)–(2)" for meshes and panes. At its open head, PressureLawsAndTaggedPacketsPartIV §3.7 names them only inside its route and disclaims them in its scope. So 1.1 defines them, and 1.1 says they are the meshes of that route. No statement changes.
- The filed status "proved in the collection's Lean development" (closed terms) could not be confirmed in this port: OAI26lib was not opened or built here. Earlier stages read `R/Engine/Volume.lean` and the files sampled in the accepted review as text. The status stays as filed.
- No filed statement was found false, and no slip was corrected.

## Suspicious text

None. Nothing read in the package, the reports, the supplier heads or the grep results asked for any action outside this job.


Pull request: #9182 (roadmap/restriction-spaces-of-stations-part-v at 6bc38e1)
