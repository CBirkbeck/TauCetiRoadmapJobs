# Design report: RestrictionToSynchronizedIntervalsPartV

Files written: `packages/RestrictionToSynchronizedIntervalsPartV/design/README.md`, `packages/RestrictionToSynchronizedIntervalsPartV/design/plan.json`; `packages/RestrictionToSynchronizedIntervalsPartV/sources.toml` updated (README ids in `cited_for` and in the OAI26lib locator; the unused locator Definition 16.12 of OAI26TSF dropped).

## What the design covers

Two layers, numbered as the family cites them (minor id = filed number, as the triage's C1 asks):

- **Layer 1, subquotients presented by relations** (1.1–1.5): matching, partial surjections, "r presents U/L", descent of subobjects with the exact dimension formula and the leak form (1.1(a)–(c)), and its form for every relation (1.1(c′)); descent of maps with uniqueness, sums, composites, images, kernels, ranks, preimages, bijectivity, projectors and the descended map desc (1.2(a)–(d)), and keeping matching without partiality (1.2(a′)); restriction and push-forward, product relations, many targets, sheets, stitches, anchors, the sector projection and products of anchors (1.3); ports, rolls, free bars and wraps under descent, the leak and crop forms of a mounted drip (1.4); the join rule and the hem rule for reductions (1.5(a), with 1.5(a′) for all reduction data) and the cold balance (1.5(b)).
- **Layer 2, bindings of a synchronized cut** (2.6–2.10): arcs and shares, subadditivity on arcs, recentring, the guards of rebased sheets (2.6); bindings bind₂ and bind with their freeness, carrying, evaluation and cut identities (2.7); heat, the twin bound, capacity, the two heat bounds and the exact balance (2.8); slot bindings knot₂ and knot in every mode, their freeness, restrictions, drips at every seat and the prefix split (2.9); carving, tight intervals, tightening, reeds and the cold and hot reeds of a synchronized cut (2.10).

The unlettered paragraphs that Parts VI and VII cite carry names in their sections and rows in the Conventions table: 2.7 Preliminaries and Definition, 2.9 Preliminaries and Definition, 2.10 Carving.

The filed text was revised on the board after the triage (standard vocabulary: relation, partial surjection, "presents U/L", r(D), "descends along", "respects", desc, sector projection). The design follows the revised filed text, not the triage's older names (trace, Frames, Sends, Preserves, etch, stone).

## Suppliers, citation forms and the merge order

| Supplier | Where it is | Form on *Needs:* lines and in Dependencies |
| --- | --- | --- |
| HyperfiniteLengthCategories, its Parts II, III and VI | board designs, in ORDER.txt (lines 527–533), no content pull request | bare, name before each id (`HyperfiniteLengthCategoriesPartIII 3.11`) |
| RestrictionSpacesOfStations, its Parts II and III | open content pull requests #9131, #9230, #9112 (in ORDER.txt) | signed (`RestrictionSpacesOfStationsPartII §§3.12 and 5.20`) |
| RestrictionToSynchronizedIntervalsPartIII | board triage only (`part-ii`), no design, not in ORDER.txt | bare (`RestrictionToSynchronizedIntervalsPartIII 1.7`) |

- Ids: HLC I §5 = 2.5, §11 = 4.11; HLC II §§1, 2, 6, 7, 12, 14 = 1.1, 1.2, 2.6, 2.7, 4.12, 5.14; HLC III §k = L.k (2.4, 2.7, 3.9–3.14, 4.15, 4.17), read in its design's Conventions table; HLC VI §14 = 4.14; RSS I, II, III ids read from their READMEs at the pull-request heads (`roadmaps show`; headings identical to the board copies). RTSI III §7(b) = 1.7(b) by its triage's C1 (Layer 1 = 1.1–1.7).
- Every cited section was read at the version named above, and the content used was checked: HLC III 3.11(b) (dim vert + dim dom = dim R = dim ker + dim range), 3.12(c), 3.13(a), 4.15; HLC VI 4.14(a) (up(down U) = (U ⊓ hi) ⊔ lo, dim down); RSS I 1.6(b)–(c) (μ/b ≤ ν ≤ μ/a; μ_s(l, r) ≤ (t/a)(r − l)), 2.8, 2.9(a), (d) (chord), 2.10(c), 3.11(a)–(c), 5.17, 5.18(a); RSS II 1.1, 1.2(c), 1.4(c), 1.5, 2.7, 3.8, 3.9, 3.11, 3.12 (Seat, unwind, Mounts and TrayPage), 3.14, 3.16, 5.19, 5.20(a)–(b); RSS III 1.5(a), (b), (d), 2.10 (Sync (1)–(6)), 2.12(b), (d), (e); RTSI III filed §7(b).
- **Merge order.** RestrictionToSynchronizedIntervalsPartIII is in neither ORDER.txt nor the content repository, so the dependency check does not see that edge. It is the filed citation (the filed text names "Part III §7(b)" as the home of the interval rule), carried as filed. Its triage is submitted and lists this part as its consumer; when its design is accepted it must be placed before this roadmap. No other family supplier is outside the order.

## Ownership and overlaps

- `roadmaps grep` on main and the 547 open heads: "partial surjection", "presents … as the subquotient", "slot binding/knot₂" and "synchronized cut" as an owned object: no other owner. "synchronised cut" occurs only in RestrictionSpacesOfStationsPartIII, which owns the cut itself (cited).
- **InterpolationAtRetainedPlacesPartIV (#9382) §0.27** proves the second isomorphism theorem for two zones of a wire. That is a different statement (the bijection Y/(Y ⊓ T) → (Y ⊔ T)/T), of which the case D = Y of 1.1(c) for the stitch relation gives the dimension clause; nothing here restates it and nothing here uses it. Named in 1.1's comparison and in Scope, on lines without supplier keywords. Its §5.22(c) (the rank of joint evaluation for its runs) is compared in 1.5.
- **InternalWeakCurvesPartII** (board triage): it adopts this roadmap's ownership of the relation calculus (its C3) and asks (its A1) for the join rule and the image equality for every relation. Both are now 1.1(c′) (second sentence) and 1.2(a′) (last sentence), with G1 and G2 of this roadmap's triage. It names this part in prose only.
- **SpectralSequencesAndConvergence §1.1 / Tau Ceti `TauCeti.SubquotientPresentation`** (on main and at the pin): compared in 1.1 and 1.2; names checked at the pin (`TauCeti.SubquotientPresentation`, its `mapInduced`, in TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean).
- **DimensionModulesAndDefinableSubspaces** (#7645) §§3.4, 4.1, 4.6: comparison, as filed.
- `roadmaps overlaps` does not apply to a design that is not in a pull request, and no `scratch/overlaps.md` was given; no open pull request changes this roadmap.
- No declaration of a companion Lean file is named here with a fully qualified name of another roadmap; the README backticks only Mathlib and Tau Ceti declarations.

## Adversarial pass

Values computed by hand and, for the vector-space and lattice instances, by a scratch script (rank by Gaussian elimination over ℚ; subgroup enumeration in (ℤ/9)²).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) descent dimension | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, r = {(ae₁ + be₂, b)}; D = ⟨e₁+e₂⟩, ⟨e₂+e₃⟩, ⟨e₁⟩ | dim r(D) = 1, 0, 0; formula 1−0, 0−0, 1−1; leak form 0 = (2−1)−(1−0), 1 = (2−0)−(1−0) | holds | Check added; wrong model dim D − dim(D ⊓ L) gives 1 at ⟨e₂+e₃⟩ (Check) |
| 1.1(c) join clause | k², r = {(ae₁, a)}, D = ⟨e₂⟩, E = ⟨e₁+e₂⟩ | r(D) = r(E) = 0, r(D ⊔ E) = k (dim 1); hypothesis U ⊓ (D ⊔ E) = U ≰ 0 | hypothesis needed | negative-control Check |
| 1.1(c′) every relation | full relation k × k at D = ⊥, ⊤; diagonal | ⊥: 1 + 0 = 0 + 1; ⊤: 1 + 1 = 1 + 1; r(⊥) = vert r = k | holds; vertical term needed | added clause (triage G1, IWC II A1(i)); Check |
| 1.1(a) preimage clause | full relation, x′ ≠ 0, D′ = 0 | x ∈ r⁻¹(0) while x′ ∉ 0 | needs partial surjection, as stated | none |
| 1.1(a) "presents dom r/ker r"; ker r ≤ dom r | any relation | x ~ 0 gives x ∈ dom r | the witness "no relation has kernel larger than its domain" in Conventions | Conventions witness |
| 1.2(a) image inclusion | k², f(e₁) = f(e₂) = e₁, r = s = {(ae₁, a)}, D = ⟨e₂⟩ | f′ = id; f′(r(D)) = 0, s(f(D)) = k | strict for D ≰ U; equality of 1.2(b) needs D ≤ U | Check |
| 1.2(b) kernel/rank clause | r = id of k, s = k × 0, f = id, f′ = 0 | f(U) ⊓ K = k ≰ 0 = f(L); ker f′ = k ≠ 0 = r(ker f); rank 0 ≠ 1 | hypothesis needed | Check |
| 1.2(b) bijectivity | f injective, dim L = dim K, dim U = dim V | f(U) = V, f(L) = K, ker f′ = r(⊥) = vert r = ⊥ | holds | route written |
| 1.2(c) projectors | k²/⟨e₁⟩ by (a,b) ↦ b; p(a,b) = (0,b), q(a,b) = (a,0) | rank 1 = 1 − 0; rank 0 = 1 − 1 | holds | Check |
| 1.2(c) projector preimage | route check | f(x) = d + l ⇒ f(x − f(l)) = f(d) ∈ D, f(l) ∈ ker r | holds (uses f∘f = f and f(ker r) ≤ ker r) | route written |
| 1.2(a′) image equality | vert s = ⊥, D ≤ dom r | y′ = f′(x′) by single-valuedness | holds; fails without D ≤ dom r (row 1.2(a)) | added (triage G2, IWC II A1(ii)) |
| 1.2(d) desc | P false | desc = 0 | junk value as defined | Check |
| 1.3(a) restriction | k² → k, (a,b) ↦ b; S = ⟨e₁+e₂⟩, ⟨e₁⟩ | S/0 of dim 1 = dim S′; S/S of dim 0 | holds | Check |
| 1.3(a) push-forward | route check | single-valued via r(ker f) = ker f′; kernel f(L) | holds | route written |
| 1.3(c) many targets | one point, r = id of k, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L; f′ not injective | dimension hypothesis needed | Check |
| 1.3(d) sector projection | k³, lo = ⟨e₁⟩, hi = ⟨e₁, e₂⟩, T = ⟨e₁+e₂⟩, ⟨e₂+e₃⟩, hi | dim obj = 1; down: 1, 0, 1 = 2 − 1 | agrees with HLC VI 4.14(a) | Check |
| 1.4(b) free quotient | (ℤ/p²)², L = ℤ/p² ⊕ 0, U = X | X′ ≅ ℤ/p², free (2, 2 − 1) | holds | Check |
| 1.4(b) L not free | L = pℤ/p² ⊕ 0 | X/L ≅ ℤ/p ⊕ ℤ/p²: length 3, Im₁ length 1; Free(·, 2, m) would need 2m = 3 and m = 1 | hypothesis needed | Check |
| 1.4(c) leak and crop forms | X = ℤ/p⁴, S = T = pX, π = ψ crop projection (wrap of length 2), f, g identities, A = 1, B = 2 | dim g(drip) = 2; leak(pX, p³X) = 3 − 1 = 2; dim ρ₂(X) = 2 | holds | Check |
| 1.5(a) join rule | ℚ² lattices mod p^D, p = 3, D = 2; A = ⟨(1,0)⟩, B = ⟨(1,p)⟩; B′ = ⟨(0,1)⟩ | red A ⊓ red B length 1 ≠ 0 = red(A ⊓ B); red A ⊔ red B length 3 = 2D − 1 < 4 = length red(A ⊔ B); with B′ both 4 | hypothesis needed; holds when it holds | Check |
| 1.5(a′) all reduction data | p not a label | red_p = 0, both sides ⊥ | holds | added clause (the library states it for its QBar, i.e. reduction data) |
| 1.5(b) cold balance | I empty; I a point; x = 0, x = μ_s; case analysis Σ ≤ res x, res x < Σ | 0 = unit·min(res x, 0); rank ev(s, μ_s) = unit·res μ_s = dim X(s); unit ≥ 0 from dim V(1) = unit | holds; max in place of min gives unit·res x at x = 1 for I empty | Checks; route written with the three cases |
| 2.6(a) shares | p = 3: (1,3), (1,√3), (√3,3), (1,2)+(2,3); band (1,2) at p = 2, 3, 5, 7 | 1, 0.5, 0.5, 1.0; t·log p·share = 0.693147 = log 2 for all p | holds | Checks; Conventions witness |
| 2.6(a) SliceOK of a slot | s.b ≤ 2s.a ≤ num p·s.a (num p ≥ 2) | — | holds | none |
| 2.6(b) subadditivity on arcs | p = 3, slope = 1/2, f = 0 on b ≤ 2a, 1 otherwise | f(1,3) = 1 > f(1,2) + f(2,3) = 0; slope·share(3,1,3) = 1/2 < 1 | subadditivity needed | Check |
| 2.6(b) route | F(x, y) = f(ax, ay) − res(slope·clip share) | additivity of the res term on [1, b/a] (shares in [0,1]); ay ≤ 2ax for y − x ≤ 1, x ≥ 1 | holds; tiny at G gives tiny at g ≤ G | route written |
| 2.6(c)–(d) (T2) | Rooted (4), (5)–(7); 1/Ej_30 tiny at EjS_17 = sharp | — | as filed, T2 | none |
| 2.7 Preliminaries, (a) | zero cut; full cut U_max | bind = ⊥ of mass 0; bind₂(U_max) = V₂(x, p), mass unit·res x, as RSS II 1.4(c) | consistent | Checks |
| 2.7(b) cut identities | x + y ≈ w | B·mass·res w = B·mass·res x + B·mass·res y | consistent with rank–nullity | Check |
| 2.8(a) | f = id, g = −id; coordinate projections of k² | 0 < 2 dim U; 2 = 1 + 1 | holds; reverse fails at g = −f | Check |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2: (D = 0, f = 0, g = id, h = 1); (D = X, f = g = 0) | 0 + 1 = 1 − 0; 0 = 1 − 1 | holds, attained | Check |
| 2.8(c) | radial view on [a, a·p] (DigitPage (3)) | heat(a, a) = 0; heat(a, a·p) = dim U′ | holds | Conventions witness |
| 2.8(f) exact balance | ends b = a, b = a·p; full cut against DigitPage (6) | 0; B·mass·res x; B·unit·res x·res share = B·unit·res(x·share) | consistent | Checks; route written with the inequality chain and `le_of_forall_pos_le_add` |
| 2.8(f) route arithmetic | sum of (e) at x for (a, b) and at 0 for (b, c) | mass(res x + 1 + h)σ + mass(1 + h)(1 − σ) = mass·res x·σ + mass(1 + h) | gives heat/B ≤ mass·res x·σ + h·mass | written out |
| 2.9 (T2) | full cut; zero cut; U ≤ U_max | knot₂(U_max) = Y₂(s, p); B·mass·res μ_s ≤ B·unit·res μ_s = dim Y | consistent | Checks |
| 2.10(a) tight intervals | ℝ(ε), f(x, y) = −ε·st(y − x) on [0, 1] | additive; −f ≤ (y − x)²; f(0, 1) = −ε < 0 | fails without legality: legality is essential | negative-control Check |
| 2.10(b) tightening | f(c) = δ·res ν_c; numeric s = (1, 2, t = 1), c = (1.2, 1.5) | μ/b ≤ ν ≤ μ/a true; ν − μ/c.b = 0.0179 ≤ (t/a³)(c.b − c.a)² = 0.09 | holds, attained | Check |
| 2.10(c) reeds | three slices sum to id; split cells | Σ bounds = κ·res μ_s = dim u_s forces equalities; dim(u_l × u_t) = κ·res(μ_l + μ_t) | holds | route written |
| 2.10(d) | rank condition against the pages; t ≤ s with t.t < s.t | unit·res μ_s(t.a, t.b) = unit·res μ_t when t carves s; strictly larger otherwise | carving (equal thickness) needed | Check |

Context checks: every statement of Layer 2 carries Rooted(z), Sync(z, U), p ∈ M or the page it uses, either in the statement or in the standing data, which 2.6(a)–(b) (pure arithmetic of arcs) and 2.8(a)–(b) (any length category) do not take. Generality: Layer 1 holds in every length category at a scale (the routes use only HyperfiniteLengthCategoriesPartIII §§3.9–3.14, 4.15 and, in 1.4, rolling actions); 1.1(c′), 1.2(a′) and 1.5(a′) are the general forms the sources support. No statement is narrowed below the library's.

## Notions moved down

None.

## Proposed Part IIs

None.

## Gaps

None; `plan.json` has an empty `gaps` list and asks no supplier for an addition.

## Sources

No source is missing; `needs-references.toml` is not written. The three manifest entries were read: OAI26TSF (Theorem 16.13 at extraction line 22096 under the page marker of p. 443, running head "443"; §16.4.2 at line 22523 on p. 451; §16.4.3 at line 22567 on p. 452; Theorem 18.10 at line 24504 on p. 490), OAI26BSD (Theorem 3.80 at line 5046 on p. 102; §3.7.5 and the proof at lines 5068–5069 on p. 103), and the 25 OAI26lib files fetched again through the sources service into a scratch manifest at commit 25d68c0 (every declaration named in a Locators line was read there; Port.lean needed three attempts because of network errors). The classical comparisons are cited by Mathlib and Tau Ceti declarations read at the pins (`LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le`, `le_of_forall_pos_le_add` via `le_of_forall_one_lt_le_mul` in Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean) and by roadmaps on main (SpectralSequencesAndConvergence §1.1, YoungIntegrationAndRoughPaths §2.1, SubadditiveAndMultiplicativeErgodicTheorems §1.1). Every statement stated here is either the collection's (OAI26lib, cited by file and declaration) or written here (1.1(c′), 1.2(a′), 1.5(a′), the Checks); no classical theorem is quoted from the manuscripts.

## Checks run

Dependency check (`gate --candidate … --only RestrictionToSynchronizedIntervalsPartV`):

```
candidate: RestrictionToSynchronizedIntervalsPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 957 edges, 0 problem(s)
```

Section check (`gate --sections … --name RestrictionToSynchronizedIntervalsPartV`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 39a1bd7a82ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The Summary first read "it supplies two calculi"; the dependency check reads a line with that word as naming suppliers, which would have made the end-goal roadmaps on that line supplier edges, so it now reads "it states two calculi". The totals differ between runs (167 roadmaps and 950 edges, then 165 and 934, then 169 and 957) because the index of open pull requests changed between them; every run reported 0 problems for this roadmap.

`roadmaps resolve` lists, as leads, only the board-only suppliers and family members (HyperfiniteLengthCategories and its Parts II, III, VI; RestrictionToSynchronizedIntervals and its Parts II, III, VIII), which have no content pull request; no Lean name is reported missing. `plan.json` passes the design lane's `validate_plan` (0 problems; 49 targets in layers 1 and 2). `sources check` reports 0 problems.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, parts, headlines, contract) | Summary; Scope and ownership; Downstream consumers | reworded |
| Statuses (T1, T2, nothing built) | Conventions, Statuses | reworded |
| Owned elsewhere and not restated | Conventions (citation tables, notation); Exact supplier contracts | reworded, ids mapped to supplier ids |
| Standing data | Conventions, Plates; Layer 2 introduction | reworded (W for the lane wire, m, m′ for the modes, as RestrictionSpacesOfStationsPartII writes them) |
| §1 | 1.1(a)–(c) | reworded (leak(U, D) for HLC III's D(U, D)); 1.1(c′) added beside it |
| §2 | 1.2(a)–(d) | reworded (E for the subobject of Y in the preimage clauses); 1.2(a′) added beside it |
| §3 | 1.3(a)–(d) | reworded |
| §4 | 1.4(a)–(c) | reworded (the ported maps p, q are π, ψ; Ported(t, w, q, q′) is Ported(r₁, s₁, ψ, ψ′)) |
| §5 | 1.5(a)–(b) | reworded (res(s, t) is resX(s, t)); 1.5(a′) added beside (a) |
| §6 | 2.6(a)–(d) | reworded (Sit(q) is Sit(j), q being the distinguished prime) |
| §7 (opening, Definition, (a), (b)) | 2.7 Preliminaries, Definition, (a), (b) | reworded (slice(x, p) is proj(x, p); the subobjects U, V of V(x) are U′, U″) |
| §8 | 2.8(a)–(f) | reworded (the roll time t of (d) is τ) |
| §9 (preliminaries, Definition, (a)–(e)) | 2.9 Preliminaries, Definition, (a)–(e) | reworded (q is j) |
| §10 (carving, (a)–(d)) | 2.10 Carving, (a)–(d) | reworded (SplitCell(m, l, r) is SplitCell(c, l, r), the factor m of a reed is κ, d of (b) is δ, muOn and nuOn are μ_S(l, r) and ν_S(l, r), trim is s|(l, r)) |

Statuses are carried as filed: §§1–5 T1; §6(a)–(b) T1, (c)–(d) T2; §7 T2; §8(a)–(c), (f) T1, (d)–(e) T2; §9 T2; §10 carving and (a)–(c) T1, (d) T2. The end goal of "Why it matters" opens the Summary, with the chain through Parts VI, VII and VIII.

## Beyond the filed text

- Clauses 1.1(c′) (the dimension formula and the join rule for every relation), 1.2(a′) (keeping matching without partiality, with the image equality when the target relation is single-valued) and 1.5(a′) (the join rules for all reduction data and every p). The first two are this roadmap's triage G1, G2 and InternalWeakCurvesPartII's request A1; each filed clause stays beside its general form.
- Checks in every section (listed in the adversarial table), the Conventions table of ids, the conventions with witnesses, Examples, Downstream consumers.
- Comparisons not in the filed text: Tau Ceti `TauCeti.SubquotientPresentation` (1.1, 1.2), InterpolationAtRetainedPlacesPartIV §0.27 (1.1) and §5.22(c) (1.5), Mathlib `Submodule.toLinearPMap` and `LinearMap.rank_add_le` restricted to U (2.8(a)), the counterparts of the interval rules named in 2.10's comparison (filed under §10).
- Routes written out where the filed route only names steps for T1 clauses: 1.2(c) (projector preimage), 1.3(a) (push-forward), 1.5(b) (three cases), 2.8(f) (the inequality chain).
- The companion Lean file's plan (Conventions, Formal statements): the vector-space cases of 1.1(c′) and 2.8(a) and the real case of 2.10(a).

## Doubts about the filed text

- *Needs narrowed, no statement changed.* The filed Needs line of §7 names §§4 and 6, but neither the route of §7 nor the library file Bind.lean (whose imports are Rebase/Contract, Rebase/Mount, Rectangle/Eval, Rectangle/Slice) uses them; 2.7's *Needs:* line omits them so that 2.7 is not scheduled behind 2.6. Likewise the filed Needs of §4 names RSS §10, which no step of §4's route uses; 1.4 cites RestrictionSpacesOfStations §§2.8 and 2.9 only. Conversely, 2.7 adds RestrictionSpacesOfStationsPartII §1.5 (crops, for the injectivity of vy) and §3.16 (Pages, standing through Rooted).
- *T1 relative to T2.* The filed status of §8(f) is T1 "from (c), (e)", while (e) is T2; 2.8(f) keeps T1 for its own route, which is complete given (c) and (e).
- *§5(a) generality.* The filed statement is for a gauge and a label; the library (ER/Rebase/Hem.lean) states it for reduction data at a label. 1.5(a) keeps the filed form and 1.5(a′) states the general one.
- No filed statement was found false. No suspicious instruction was found in the filed text, the triage, or the supplier texts read.
