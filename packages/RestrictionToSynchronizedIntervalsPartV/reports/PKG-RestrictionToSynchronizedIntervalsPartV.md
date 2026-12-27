# Package report: RestrictionToSynchronizedIntervalsPartV

Files written: `packages/RestrictionToSynchronizedIntervalsPartV/README.md`, `packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean`, `packages/RestrictionToSynchronizedIntervalsPartV/metadata.toml` (`topic = "math.NT"`, `core = true`, as the family's other packages), `packages/RestrictionToSynchronizedIntervalsPartV/additions.json` (`{"additions": []}`); `packages/RestrictionToSynchronizedIntervalsPartV/sources.toml` updated (the three `version_note` entries shortened to commit, licence and use; `sources check`: 0 problems). `design/plan.json` is unchanged: its `gaps` list is empty, so the package writes no supplier addition and removes no entry.

## What the package does

The README is the accepted design written out, with the review's three small corrections and three format notes applied, one Check replaced by a correct one in the statement's own setting, one filed clause carried as a citation, and the wording for the Parts that exist only as filed targets made "planned". Every target, Check and worked example of the design stays: two layers, sections 1.1–1.5 and 2.6–2.10, their statements, routes, Checks (54 bullets), Examples and Dependencies, the Conventions with witnesses, Downstream consumers, Scope and ownership, the supplier contracts and the references.

## Headline theorems

| Headline | README | Lean | What it lacks at the pins |
| --- | --- | --- | --- |
| Descent: dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) for r presenting U/L; ker f′ = r(ker f) and rank f′ = dim f(U) − dim f(L) when f(U) ⊓ K ≤ f(L) | 1.1(c), 1.2(b) | not statable | length categories at a scale with elements at a precision, relations, maps and dimensions in R_G (HyperfiniteLengthCategoriesPartIII, with the scales and R_G of HyperfiniteLengthCategoriesPartII) |
| Cold balance: rank Π_i ev(s_i, x) = unit·min(res x, Σ_i res μ_(s_i)) | 1.5(b) | not statable | the above, slots and fine lengths (RestrictionSpacesOfStations), plates with sections and evaluations, residue sums (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategoriesPartII) |
| Exact balance: heat(p, x, bind(U, p, x), a, b) = B·mass(U)·res x·res share(p, a, b) and the arc projection keeps the binding, for Slim x | 2.8(f) | not statable | the above, rolling actions and free bars, the pages, arcs and windows of plates, synchronized cuts and rooted plates (RestrictionSpacesOfStations and its Parts II and III) |
| Slot bindings: free bars of mass mass(U)·res μ_s, radial families along carved slots | 2.9(c), 2.10(d) | not statable | the same carriers, with radial views |

`Suggested.lean` therefore declares nothing: its module docstring names the four headlines and what each lacks, and states that no weakened substitute, special case or data definition stands in their place (review note C03). The design's plan to state the vector-space cases of 1.1(c′) and 2.8(a) and the real case of 2.10(a) is not carried: none is a headline, the vector-space form of 2.8(a) is Mathlib `LinearMap.rank_add_le` restricted to U, and the real case of 2.10(a) is a statement about a bare function. The file has one import, `Mathlib.Order.ModularLattice` (the full gate refuses a file without an import line; nothing in the file uses it, which the brief counts as no finding).

## Review notes applied

| Note | Outcome |
| --- | --- |
| C01 (sign the citations of HyperfiniteLengthCategories, its Parts II, III, VI and RestrictionToSynchronizedIntervalsPartIII) | applied differently. In the two Dependencies paragraphs every such citation now carries the sign (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11`), section by section. On the *Needs:* lines the signed form cannot stand: these five roadmaps are accepted board designs with no README on main and no content pull request, and a scratch copy of the README with the signed form on its *Needs:* lines gave 48 `UNRESOLVED: … no roadmap has that name` lines, every one from a *Needs:* line (lines 93–432 of that copy; the Dependencies paragraphs gave none). An UNRESOLVED line is a defect of the README that refuses the package. So each *Needs:* line now names these roadmaps without ids, in one sentence ("and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section"), and the Conventions bullet "Citations of suppliers" says so; the sentence announcing the unsigned form is gone and no bare id remains anywhere. `depgraph.supplier_edges` keeps all eight supplier roadmaps (output below), `sign_problems` is `[]`, the section check gives 0 findings. RestrictionToSynchronizedIntervalsPartIII is now in the merge order (right before this roadmap), so the order records that edge. |
| C02 (2.8(f) stability needs Slim x) | applied: "And, for Slim x, a > 0 and every b ∈ ℝˢ, arc(p, x, a)(b)(bind(U, p, x)) ≤ bind(U, p, x)" (OAI26lib ER/Rebase/Balance.lean, Sync.arc, carries the hypothesis). |
| C03 (companion Lean file) | applied: see the headline table; the Conventions bullet "Formal statements" now says the file names each headline with the carriers it lacks and states nothing in their place. |
| N01 (Checks of Layer 1 rest on HyperfiniteLengthCategoriesPartIII §3.23) | applied: Layer 1 Dependencies, the Conventions witness and the contract of HyperfiniteLengthCategoriesPartIII now name §§2.22 and 3.23 (for the Checks only). |
| N02 (three family citations in Scope use short numbering) | applied: the Scope bullet now reads "RestrictionToSynchronizedIntervalsPartII plans to state (the family's §14(b) of that Part)", "RestrictionToSynchronizedIntervalsPartVIII plans to prove (the family's §§19–21 of that Part)", "these being the short references of the family's filed texts"; the rendering contract is cited at its id in Part I's accepted design, RestrictionToSynchronizedIntervals §6.17 (the family's §17 of Part I). |
| N03 (Sends declared in Frames.lean) | applied: Locators of 1.2 now read "ER/Rebase/Frames.lean (Sends and DomLower, …); ER/Rebase/Send.lean (the lemmas of Sends: …)" (checked: OAI26lib line 26 DomLower, line 41 Sends, in the extraction of Frames.lean). |
| Question on the first Check of 2.10 (which scale the ℝ(ε) example models) | answered by replacing the Check with one in the statement's own setting: for a scale G > ⊥, ε = res(1/v(G)) is positive and below every standard 1/n; φ(t) = 0 for t infinitesimal and ε otherwise, f(x, y) = φ(x) − φ(y) on [0, 1] satisfies both hypotheses of 2.10(a) with C = 1, f(0, 1) = −ε < 0, and f(0, ·) is not legal by overspill (HyperfiniteLengthCategories §4.13(c)). The Examples line and the Layer 2 Dependencies (Checks only) follow. |

## What the README could not support

Nothing of the design was dropped. The only form the README could not use is the signed citation of the five board-only suppliers on *Needs:* lines (C01 above). The T2 routes keep the library's steps as filed; their scale comparisons are the library's.

## Notions moved down

None.

## Duplication sweep and removals

Searched by object (`roadmaps grep --readme-only` on main and the 547 open heads; `grep` over the board's package and design READMEs; the pinned Mathlib and Tau Ceti):

- "partial surjection", "presents … as the subquotient", bind₂, knot₂, "twin bound", SliceOK, share(p, …), "carves", Reed(, "tight interval": no match outside this roadmap. "descends to … along (" matches only unrelated usages (GeometricSatakeAndFusion and its relatives), "exact balance" only an unrelated object of PressureLawsAndTaggedPacketsPartXI.
- HyperfiniteLengthCategoriesPartIII §§3.11–3.14 read in full: §3.14(a) has the map X/U → Y/V of an f with f(U) ≤ V, a special case of nothing here (presentations by relations, desc and their kernels and ranks are not there). §3.12(d), D(f(U), V) = D(U, f⁻¹V), at V = ⊥ is exactly the first claim of 1.4(c), dim f(U) = leak(U, ker f).
- RestrictionSpacesOfStations §§1.6, 5.17, 5.18 read: carving is a new relation (equal thickness, nested band), whose facts follow from §1.6(d) and are kept as filed; the join rule of 1.5(a) is not in §5.18.
- InterpolationAtRetainedPlacesPartIV §0.27 (second isomorphism theorem for two zones) and §5.22(c) (rank of joint evaluation of its lamps under its WAPI) read at the head of its open pull request: different statements, compared only.
- Mathlib (`LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le`) and Tau Ceti (`TauCeti.SubquotientPresentation`, `TauCeti.SubquotientPresentation.mapInduced`) are module and abelian-category forms on other carriers; compared only. All names checked at the pins (Mathlib/LinearAlgebra/Isomorphisms.lean line 116; Mathlib/LinearAlgebra/Quotient/Basic.lean lines 170, 226, 239; Mathlib/LinearAlgebra/LinearPMap.lean line 997; Mathlib/LinearAlgebra/Dimension/LinearMap.lean line 90; TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean lines 118, 868; `le_of_forall_pos_le_add` is the `to_additive` form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean line 77, with the hypotheses the contract lists).

Removals: one. The first claim of 1.4(c) (filed §4(c), first sentence) is HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥; it is carried in place as that citation ("which is HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥, cited here for the form used below"), its route reads it off that section, the status line says so, and Scope and the contract of HyperfiniteLengthCategoriesPartIII list it. No other statement of the design is stated elsewhere.

## Ownership against open work

The 171 open pull requests named in the brief's list were searched through `roadmaps grep` (it reads every open head), and the board packages through their READMEs: no other owner of the relation calculus, the bindings, heat, slot bindings or reeds. InternalWeakCurvesPartII (filed target only) is planned to adopt this roadmap's relation calculus; Scope says the calculus is owned here and what concerns spans stays there. No declaration of `Suggested.lean` exists, so none takes a name of another roadmap.

## Supplier citations of the sections

Condensed: one row per section; every cited section was opened at the version named (board design READMEs for the HyperfiniteLengthCategories parts, Part I and RestrictionToSynchronizedIntervalsPartIII; heads of the open pull requests for the RestrictionSpacesOfStations parts).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9–3.11 | yes | yes (memberships, modular law, §3.11(b) dimension identity) | |
| 1.2 | HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategoriesPartIII §§3.9, 3.11–3.13; RestrictionSpacesOfStations §3.11 | yes | yes (case definitions legal; graphs give maps; projector leak formula) | |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartIII §§3.9–3.14, 4.15; HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes (up(down T) = (T ⊓ hi) ⊔ lo and its dimension formula, §4.14(a)) | |
| 1.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.14; RestrictionSpacesOfStations §§2.8, 2.9; RestrictionSpacesOfStationsPartII §§3.12, 5.20 | yes | yes (§3.12(d); §2.8(a)–(e); §2.9(a); mounts, drips, wraps) | |
| 1.5 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 4.12; HyperfiniteLengthCategoriesPartIII §§2.7, 3.9, 3.12, 3.13, 4.15, 4.17; RestrictionSpacesOfStations §§1.6, 5.17, 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7 | yes | yes (dim red_p = active(p)·dim, §5.18(a)) | |
| 2.6 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14; RestrictionSpacesOfStations §§1.5, 1.6; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.12, 5.19; RestrictionSpacesOfStationsPartIII §2.12; RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes (§1.7(b) has the chunk form with b − a g-moderate and d > 0, 1/d g-moderate) | |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13; RestrictionSpacesOfStations §§5.17, 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 2.7, 3.8, 3.14, 3.16, 5.19, 5.20; RestrictionSpacesOfStationsPartIII §§1.5, 2.10, 2.12 | yes | yes (Sync (1)–(6); mass(U) = dim restrict(U, 1); Rooted includes Pages) | |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; RestrictionSpacesOfStations §§2.8, 2.9, 3.11; RestrictionSpacesOfStationsPartII §§1.1, 3.14, 5.19; RestrictionSpacesOfStationsPartIII §§2.10, 2.12; Mathlib `le_of_forall_pos_le_add` | yes | yes (the chord is §2.9(d); ρ_t(Ker_t) = 0 by §2.8(d)) | |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; RestrictionSpacesOfStations §§2.8–2.10; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.11, 3.12, 3.14, 3.16, 5.20; RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.12; RestrictionSpacesOfStations §§1.6, 3.11; RestrictionSpacesOfStationsPartII §§1.1, 3.9, 3.11; RestrictionSpacesOfStationsPartIII §§1.5, 2.10; RestrictionToSynchronizedIntervalsPartIII §1.7; for the Checks HyperfiniteLengthCategories §4.13, HyperfiniteLengthCategoriesPartII §1.2 | yes | yes (§1.7(b) quadratic form; §1.6(b)–(d) for slots; overspill §4.13(c); v(G) infinite and 1/v(G) not tiny at G among the Checks of §1.2) | |

`roadmaps resolve` on the final README lists as found nowhere only six citations of the board-only roadmaps (HyperfiniteLengthCategories, its Parts II, III and VI, RestrictionToSynchronizedIntervalsPartIII, RestrictionToSynchronizedIntervals §6.17), all read in their accepted board designs; no Lean name is reported missing.

## Adversarial pass

Rows for the statements written or changed in this package, and for the headlines and key clauses recomputed again. Values by hand.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(c) first claim, now cited as HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥ | projection f : k² → k, U = k²; f = id, U a line | D(f(U), ⊥) = 1, D(k², ker f) = 2 − 1 = 1; dim f(U) = 1 = leak(U, 0) = 1 − 0 | same identity | carried as citation |
| 2.8(f) stability, "for Slim x" | the route's leak computation; the library's Sync.arc signature | leak(P(bind), bind) = B·mass·res x·σ + B·mass·res x·(1 − σ) − B·mass·res x = 0, both heats being the Slim-x equalities | hypothesis needed by the route and the library | C02 applied |
| 2.8(f) route arithmetic | mass = 2, res x = 3, σ = 0.25, h = 0.1 | mass(res x + 1 + h)σ + mass(1 + h)(1 − σ) − mass = 2.05 + 1.65 − 2 = 1.7; mass·res x·σ + h·mass = 1.5 + 0.2 = 1.7 | identity holds | none |
| 2.8(f) ends | b = a; b = a·num p | heat 0 = B·mass·res x·0; heat = dim bind = B·mass·res x·1 | holds | none |
| 2.10(a), new Check | G > ⊥, ε = res(1/v(G)); x infinitesimal, y = 1/2 | y − x > 1/4, res((y − x)²) ≥ 1/16 > ε ≥ −f(x, y) = ε; f(0, 1) = −ε < 0; predicate k ↦ f(0, 1/(k + 1)) ≠ 0: true at k = 0, 1, 2, …, false at infinite k | hypotheses hold, conclusion fails, f(0, ·) not legal (overspill) | Check replaced |
| 2.10(a) route | u(x, y) = −f(x, y), x = a and x = y | u(a, a) = 0; u(a, y) ≤ 0 + u(a, y) | quadratic form of RestrictionToSynchronizedIntervalsPartIII §1.7(b) applies with C moderate | none |
| 2.10(b) quadratic bound | s = (1, 2, t = 1), c = (1.2, 1.5) | ν_c − μ_c/c.b = 0.16667 − 0.14876 = 0.01791 ≤ (t/s.a³)(c.b − c.a)² = 0.09 | holds | none |
| 2.10(b) attained | f(c) = δ·res ν_c | f(l) + f(r) = δ·res(ν_l + ν_r) = f(c); δ·res(μ_c/c.b) ≤ δ·res ν_c; δ·res ν_s = f(s) | equality | none |
| 2.10(c) split | SplitCell(s, l, t), l.b = t.a | ker r_l = ker P_s(l.b), ker r_t = ker(id − P_s(l.b)), meet 0; dim(u_l × u_t) = κ·res(μ_l + μ_t) = κ·res μ_s | holds | none |
| 1.5(b), Summary wording (G-small legal family) | unit = 1; res μ = 0.3, 0.5 (Σ = 0.8); res x = 0.5 and 1.2; I empty | x = 0.5: c = 0.625, thinner slots of res μ 0.1875 + 0.3125 = 0.5, rank 0.5 = min(0.5, 0.8); x = 1.2: c = 2/3, res y = 0.8, rank 0.8 = min(1.2, 0.8); I empty: 0 = min(res x, 0) | holds | Summary names the G-small family |
| 1.1(c′) | full relation k × k at D = ⊥, ⊤; zero-map graph {(a, 0)} at D = k | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 0 + 1 = 1 + 0 | holds | none |
| 1.2(b) kernel clause (headline) | r = id of k, s = k × 0, f = id; r = s : k² → k, (a, b) ↦ b, f = (a, b) ↦ (0, b) | f(U) ⊓ K = k ≰ 0, ker f′ = k ≠ 0; f(U) ⊓ K = 0 ≤ f(L), ker f′ = 0 = r(ker f), rank 1 = 1 − 0 | hypothesis needed and sufficient | none |
| 1.4(b) Check, L not free | X = (ℤ/p²)², L = pℤ/p² ⊕ 0 | Free(L, 2, m) needs 2m = 1 and m = 0; X/L: d = 0 gives 2m = 3, d = 1 gives m = 1 | free for no mass | none |
| 1.4(c) Check | X = ℤ/p⁴, S = T = pX, B = 2, A = 1 | dim drip = 2; leak(pX, p³X) = 3 − 1; dim ρ_2(X) = 2 | holds | none |
| 1.5(a) Check | ℚ² mod p^D, A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ | red A ⊓ red B of length 1 ≠ 0; red A ⊔ red B of length 2D − 1 < 2D | hypothesis needed | none |
| 2.6(b) Check | p = 3, slope 1/2, f = [b > 2a] | f(1, 3) = 1 > f(1, 2) + f(2, 3) = 0; 1 > 1/2 | subadditivity needed | none |
| 2.7 Check, full cut | U_max of Rooted (3) | restrict(U_max, x) = ⊤, mass = dim V(1) = unit·res 1 = unit | agrees with SectionPage (2) | none |

Context: `Suggested.lean` declares nothing, so no `variable` or binder can be lost; the mechanical `#check @name` comparison had nothing to check. Generality: the README is unchanged in generality from the accepted design except the restored Slim x of 2.8(f).

## Elaboration

`lake env lean packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean`, run from the content checkout: exit 0, no message at all (0 `sorry` warnings; the file declares nothing). The only import, `Mathlib.Order.ModularLattice`, is built at the pin.

## Checks run

Dependency check:

```
depcheck: 156 roadmaps, 886 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 9864767cb864 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier edges (`depgraph.supplier_edges`, README line numbers) and sign check:

```
HyperfiniteLengthCategories [35, 48, 134, 262, 288, 456, 491] 7
HyperfiniteLengthCategoriesPartII [48, 172, 243, 262, 288, 318, 363, 437, 456, 497] 10
HyperfiniteLengthCategoriesPartIII [48, 98, 134, 172, 204, 243, 262, 318, 363, 403, 437, 456, 503] 13
HyperfiniteLengthCategoriesPartVI [48, 172, 262, 510] 4
RestrictionSpacesOfStations [35, 48, 134, 204, 243, 262, 288, 318, 363, 403, 437, 456, 514] 13
RestrictionSpacesOfStationsPartII [204, 243, 262, 288, 318, 363, 403, 437, 456, 521] 10
RestrictionSpacesOfStationsPartIII [288, 318, 363, 403, 437, 456, 528] 7
RestrictionToSynchronizedIntervalsPartIII [35, 48, 288, 437, 456, 533] 6
signs: []
```

No consumer (Parts VI–VIII, InternalWeakCurvesPartII) and no compared roadmap appears as a supplier. The design's README gave the same eight suppliers. Full gate on a scratch clone of the content repository with the folder added (`--supplier-gaps add`, no build):

```
gate RestrictionToSynchronizedIntervalsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The residue, TeX and LaTeX scans of the worker give 0 on the README.

## Sources

No source is missing; `needs-references.toml` is not written. The three manifest entries were used as the design used them; the locators of OAI26TSF (Theorem 16.13 at OAI26TSF line 22096 under the page of printed number 443; Theorem 18.10 at line 24504) and OAI26BSD (Theorem 3.80 at OAI26BSD line 5046, p. 102; §3.7.5 and the proof at lines 5068–5069, p. 103) were spot-checked, and the definitions of Sends and DomLower at OAI26lib lines 41 and 26. The README cites no classical text: its statements are the collection's (the calculus in length categories, the bindings and reeds), written as OAI26lib states them, with the clauses 1.1(c′), 1.2(a′), 1.5(a′) and the Checks written here; the classical analogues (second isomorphism theorem, induced maps of quotients, rank of a sum, Fekete's lemma, the sewing lemma) appear only as comparisons, cited to Mathlib declarations and to roadmaps that state them. So OAI26TSF, OAI26BSD and OAI26lib are the only entries of References, and every numbered statement of 1.1–2.10 is taken to be new with that collection in this setting.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, parts, headlines, contract) | Summary; Scope and ownership; Downstream consumers | reworded (the Parts with filed targets only are "planned"; the contract cited at RestrictionToSynchronizedIntervals §6.17, the family's §17 of Part I) |
| Statuses (T1, T2, nothing built) | Conventions, Statuses | reworded |
| Owned elsewhere and not restated | Conventions (citation table, notation); Exact supplier contracts | reworded, short numbers mapped to supplier ids |
| Standing data | Conventions, Plates; Layer 2 introduction | reworded |
| §1 | 1.1(a)–(c) | reworded; 1.1(c′) beside it |
| §2 | 1.2(a)–(d) | reworded; 1.2(a′) beside it |
| §3 | 1.3(a)–(d) | reworded |
| §4 | 1.4(a)–(c) | reworded; the first sentence of (c) cited: HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥ (the same identity, D(f(U), ⊥) = D(U, ker f)) |
| §5 | 1.5(a)–(b) | reworded; 1.5(a′) beside (a) |
| §6 | 2.6(a)–(d) | reworded |
| §7 (opening, Definition, (a), (b)) | 2.7 Preliminaries, Definition, (a), (b) | reworded |
| §8 | 2.8(a)–(f) | reworded; the stability clause of (f) states its hypothesis Slim x, which the filed sentence leaves to the preceding one (no departure) |
| §9 (preliminaries, Definition, (a)–(e)) | 2.9 Preliminaries, Definition, (a)–(e) | reworded |
| §10 (carving, (a)–(d)) | 2.10 Carving, (a)–(d) | reworded |

Statuses are carried as filed: §§1–5 T1; §6(a)–(b) T1, (c)–(d) T2; §7 T2; §8(a)–(c), (f) T1, (d)–(e) T2; §9 T2; §10 carving and (a)–(c) T1, (d) T2. The end goal of "Why it matters" opens the Summary (zeros of elliptic L-functions on Re s = 1, rank equal to order of vanishing, finiteness of Tate–Shafarevich groups; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), with the chain through Parts VI, VII and VIII.

## Beyond the filed text

- Clauses 1.1(c′), 1.2(a′) and 1.5(a′), as in the accepted design; each filed clause stays beside its general form.
- Checks in every section, the Conventions tables and witnesses, Examples, Downstream consumers, the comparisons (Mathlib, Tau Ceti `TauCeti.SubquotientPresentation`, InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c)), as in the design. New in this package: the first Check of 2.10 in R_G (with HyperfiniteLengthCategories §4.13 and HyperfiniteLengthCategoriesPartII §1.2 for it), and the citation of HyperfiniteLengthCategoriesPartIII §3.12(d) for the first claim of 1.4(c).

## Doubts about the filed text

- Carried from the design, unchanged: the filed *Needs* of §7 names §§4 and 6, which neither the route nor Bind.lean uses, and that of §4 names RestrictionSpacesOfStations §10, which no step uses; the README omits them and adds RestrictionSpacesOfStationsPartII §§1.5 and 3.16 to 2.7. §8(f) is T1 "from (c), (e)" while (e) is T2; 2.8(f) keeps T1 for its own route. §5(a) is filed for a gauge and a label, the library states it for reduction data at a label; 1.5(a) keeps the filed form and 1.5(a′) states the general one.
- The filed sentence of §8(f) on stability omits the hypothesis Slim x that the route and the library need; the README states it (C02). This makes the statement precise and is not a change of the filed statement.
- No filed statement was found false. No instruction was found in the filed text, the design, the reviews or the supplier texts read.
