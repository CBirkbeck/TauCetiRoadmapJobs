<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47453#issuecomment-8111109091 -->
Review (claude) of e74714c

Verdict: accepted

**Source independence:** 31 passages compared with 3 sources (25 library files, 5 manuscript passages of OAI26TSF, 1 of OAI26BSD), none shared beyond a title and one run of six words; largest share OAI26lib, 25 of 31 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §16.4: independent.

**Research link:** the calculus of presented subquotients and the bindings of a synchronized cut are steps of the formal proofs accompanying the manuscripts of OpenAI (2026): OAI26BSD (zeros on Re s = 1; rank equals order of vanishing, elliptic curves over ℚ) and OAI26TSF (finiteness of Tate–Shafarevich groups), through Parts VI–VIII; README Summary and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline and notion is carried by OAI26lib (openai/math, Lean, unrefereed; 25 files opened at commit 25d68c0). Field: mathematics (number theory), passes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. All ten sections were compared, clause by clause, with the declarations of the formal library they cite (25 files, every named declaration found, every hypothesis matched), every supplier section named in the two Dependencies paragraphs was opened and states what is used, the filed text is carried without departure, and `Suggested.lean` elaborates and rightly declares nothing. There are two small corrections (the wording of the cold balance in the Summary; the *Needs:* lines that name five suppliers without sections) and one format note, none blocking.

## C01 — The Summary states the hypothesis of the cold balance for one family, while 1.5(b) assumes it for every family and its route needs that

A reader of the Summary takes the cold balance to say: if the joint evaluation of a given family is onto at its own critical width, then that family's rank is `unit·min(res x, Σ_i res μ_(s_i))` at every width ("the joint evaluation … of a G-small legal family … is onto whenever …, then at every width x its rank is …", line 10). Section 1.5(b) assumes surjectivity "for every width x and every legal family (s_i) over I" (line 227), and the third case of its route (line 241) applies the hypothesis to another family, the slots `t_i` with the bands of the `s_i` and thickness `val(c)·s_i.t`; the library's `Plates.cold_balance` (ER/Rebase/Shrink.lean) quantifies the hypothesis `balanced` over all `x` and `s` in the same way. For the one family alone the route gives the rank only when `Σ ≤ res x`.

The smallest change: "If, for every G-small legal family of pairwise apart live slots, the joint evaluation is onto whenever the residue of the width equals the residue sum of their fine lengths, then for every such family and every width x its rank is …". The same reading applies to the one-line description of the cold balance in the module docstring of `Suggested.lean`, which gives the conclusion only and needs no change.

## C02 — The ten *Needs:* lines name five suppliers without their sections

Each *Needs:* line ends "and the sections of HyperfiniteLengthCategoriesPartIII (and of HyperfiniteLengthCategories, its Parts II and VI, RestrictionToSynchronizedIntervalsPartIII) that the Dependencies of this layer list for this section" (lines 98, 134, 172, 204, 243, 288, 318, 363, 403, 437), so a reader who schedules one section has to look its supplier sections up in the Dependencies paragraph of its layer (lines 262 and 456), where they are listed with the section sign. I checked that nothing is lost today: the two paragraphs list 110 section citations, all of which I resolved (table below); with three of these suppliers placed after this roadmap in a copy of the merge order, the dependency check answers with a `moved:` line that names all three, so the roadmap-level edges are read; and with the signed ids written on the *Needs:* line of 1.1 in a copy of the README, the section check answers three times "HyperfiniteLengthCategoriesPartIII §3.9 (§3.10, §3.11): no roadmap has that name", because these five roadmaps are accepted designs of the board with no README in the roadmap repository yet. So the form chosen is the one that passes today.

The change, to be made when those five roadmaps have READMEs the section check reads: write on each *Needs:* line the sections the Dependencies paragraph lists for it (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11` on the line of 1.1, and so on), and drop the sentence of the Conventions (line 48) that announces the present form.

## N01 — Two sentences speak of "the family's filed texts"

"The family's filed texts cite the sections of … by short numbers" (Conventions, line 35) and "these being the short references of the family's filed texts" (Scope, line 473) describe how the roadmap was made; a reader a year from now has no such texts. "The other parts of the family cite …" and "these being the family's short references" say the same.

## Verified sound

**Checks run.** Dependency check: `depcheck: 167 roadmaps, 951 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: the citations of RestrictionSpacesOfStations and its Parts II and III were read at the heads of the open pull requests that add them (cbeab32, c369113, cd41dea); 0 findings (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). All eight suppliers stand before this roadmap in the merge order (HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories, its Parts III and VI, RestrictionSpacesOfStations and its Parts II and III, RestrictionToSynchronizedIntervalsPartIII, the last right before it). `additions.json` is empty and the plan declares no supplier statement; the README holds no gap.

**Elaboration.** `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean` from the content checkout: exit 0, no message. The file declares nothing, so there is no `sorry`, no declaration to probe with one tactic, no binder to lose and no `#check` comparison to make. No `set_option`, no `lemma`, no sorried data.

**Headline theorems and `Suggested.lean`.** The four headlines of the Summary (descent, 1.1(c) with 1.2(b); cold balance, 1.5(b); exact balance, 2.8(f); slot bindings, 2.9(c) with 2.10(d)) are each named in the module docstring as not statable, with the carriers missing. I checked the reason: the pinned Mathlib and Tau Ceti hold no length category at a scale, rolling action or station plate (search by object over both pins: no file), and none of HyperfiniteLengthCategories, RestrictionSpacesOfStations or their Parts is on main, so no `Suggested.lean` on main declares a carrier. Nothing is stated in their place; nothing is padding. No statement could be written against the pins, so the downstream statements below were checked against the README and the suppliers' texts only.

**Sources: the sample (all ten sections).** One script matched every declaration name on the ten `Locators:` lines with a declaration of the cited file at commit 25d68c0: 25 files, 255 declaration names, none missing. I then read the signatures of all 25 files beside the README. Every clause has its declaration with the same hypotheses; in particular: `Frames.dim_down`, `Frames.dim`, `Frames.cost`, `Frames.down_sup` (1.1(c)); `Sends.ker` and `Sends.dim_range` with `f.image U ⊓ K ≤ f.image L`, `Sends.bij`, `Sends.projector_dim`, `etch` with its proposition `P` (1.2); `Frames.on_frames`, `Frames.off_frames`, `Frames.pi_inj` with `[G.Small I]` and the test at the finest precision, `Anchor.down_zone`, `Anchor.sends_wire`, `stone_frames` (1.3); `Frames.free`, `Frames.drip_ker`, `Frames.drip_frames`, `Ported.wrap`, `dim_crop` (1.4); `red_join`, `red_hem` at a label, `Plates.cold_balance` for plates plain or not (1.5); `spiral` with `g.Mod p.num`, `G.Mod slope` and `Legal f`, `spiral_res`, `recenter` with `0 < w ≤ ledge²`, the five guards with `Hatch = Slim x ∧ Slim y ∧ OK A ∧ Near (x + ht A) y` (2.6); `Sync.free_bind₂` without Rooted and `Sync.vx`, `Sync.ev_eq`, `Sync.cut_split` with it (2.7); `twin_bound`, `Sync.capacity`, `Sync.second_reading`, `Sync.small_heat` (`0 < h ≤ 1`, `0 < res h`), `Sync.twin_heat` (`0 < h < 1` in R), `Sync.heat_eq` and `Sync.arc`, both with `Slim x` (2.8); `Sync.free_knot` for every mode, `Sync.resY` and `Sync.drip_pour` with a valid mode, `Sync.prefix_split` (2.9); `tight_interval` with only `f a` legal, `Slot.tighten`, the six fields of `Reed`, `Sync.cold`, `Sync.hot` with a valid mode (2.10). Manuscript locators read at the printed pages: OAI26TSF Theorem 16.13 (p. 443, OAI26TSF line 22096), §16.4.2 (p. 451, line 22523: proportionality by permutation invariance and doubling, block elimination), §16.4.3 (p. 452, lines 22567–22589: the station cut as the reduction of U, projection to each piece), Theorem 18.10(3) (p. 490, line 24522: length fractions as standard parts); OAI26BSD Theorem 3.80 (p. 102, OAI26BSD line 5046), §3.7.5 (p. 103, line 5093: the restriction of a predicate to U/D′). Each comparison in the README describes what is there. Nothing could not be read.

**Library names at the pins.** `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean); `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean); `Submodule.toLinearPMap` (Mathlib/LinearAlgebra/LinearPMap.lean); `LinearMap.rank_add_le` (Mathlib/LinearAlgebra/Dimension/LinearMap.lean); `le_of_forall_pos_le_add`, made by `to_additive` from `le_of_forall_one_lt_le_mul` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean), under a linear order, a dense order, a monoid, `ExistsMulOfLE` and `MulLeftReflectLT`, as the contract says; `TauCeti.SubquotientPresentation` and `TauCeti.SubquotientPresentation.mapInduced` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean). All ten backticked names of the README are library names; none is presented as this roadmap's own.

**Duplication and ownership.** Search over main and every open roadmap head for "partial surjection", "presents … as the subquotient", bind₂, knot₂, "cold balance" and Reed(: no match. The same search over the board texts of RestrictionSpacesOfStationsPartIV–VI, RestrictionToSynchronizedIntervals and its Part III, HyperfiniteLengthCategoriesPartIV–VI and InterpolationAtRetainedPlacesPartIV: no match. Read for what they state: HyperfiniteLengthCategoriesPartIII §§3.11–3.14 (relations, maps, quotients; no presentation by a relation, no descended map; §3.12(d) is the first claim of 1.4(c), which the README cites and does not restate); HyperfiniteLengthCategoriesPartVI §4.14 (sectors; 1.3(d) cites its dimension formulas); RestrictionSpacesOfStationsPartII §3.9(2) (the conclusion of 1.5(b) as a page clause, compared in 1.5); RestrictionSpacesOfStationsPartIII §1.5 and §2.10; InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22; SpectralSequencesAndConvergence §1.1 (its order isomorphism onto the interval is there); YoungIntegrationAndRoughPaths §2.1; SubadditiveAndMultiplicativeErgodicTheorems §1.1; DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6 (headings). No open pull request changes this roadmap, drops an id it cites or adds a second copy.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlacesPartIV; nothing shared (rolls, free bars, plates, pages, synchronized cuts and rooted plates are owned by the station roadmaps and cited; the rank of a joint evaluation is a page clause there and a theorem from weaker hypotheses here).

**Completeness.** Two layers, ten numbered sections, each with its statement, route, *Needs:* line, locators, status and Checks; each layer ends with Examples and Dependencies. The order of the sections is forced: 1.2–1.4 each need the earlier ones, 2.8 needs 2.6 and 2.7, 2.9 needs 1.4, 2.7 and 2.8, 2.10 needs 2.7–2.9. Every Check recomputed below is true and can fail for a wrong variant. `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest records the three works the README cites, with no local path.

**Downstream use.**

- Downstream use: slot bindings are free bars and form radial families (2.9(c), 2.10(d); what RestrictionToSynchronizedIntervalsPartVI and PartVII are to use), 11 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); Sync(z, U) and mass → RestrictionSpacesOfStationsPartIII §2.10; live s → RestrictionSpacesOfStationsPartII §1.1; p in the menu → RestrictionSpacesOfStationsPartII §1.4; ey₂, pour, floorWide → RestrictionSpacesOfStationsPartII §§2.7, 1.1; bind₂ → 2.7; drip → RestrictionSpacesOfStationsPartII §5.20; Free → RestrictionSpacesOfStations §2.9; res μ_s → RestrictionSpacesOfStations §1.6 and HyperfiniteLengthCategoriesPartII §2.6; carving and Reed → 2.10; resY, radY and valid modes → RestrictionSpacesOfStationsPartII §§2.7, 1.6.
- Downstream use: cold balance (1.5(b); RestrictionToSynchronizedIntervalsPartVII is to derive the cold page of its rebased trial from it), 7 clauses: plates → RestrictionSpacesOfStationsPartII §2.7; widths, live → RestrictionSpacesOfStationsPartII §1.1; apart, μ → RestrictionSpacesOfStations §1.6; G-small I, legal family → HyperfiniteLengthCategoriesPartII §§2.7, 4.12; ev, resX, vx → RestrictionSpacesOfStationsPartII §2.7; the map into the product and its rank → HyperfiniteLengthCategoriesPartIII §§4.15, 3.12; residue sum → HyperfiniteLengthCategoriesPartII §4.12(b). The quantifier of the hypothesis is the subject of C01.
- Downstream use: descent (1.1(c), 1.2(b); used by InternalWeakCurvesPartII for every span through 1.1(c′), 1.2(a′)), 6 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; relation, dom, ker, vert, range, image → HyperfiniteLengthCategoriesPartIII §3.11; maps, ker, rank → HyperfiniteLengthCategoriesPartIII §3.12; dim → HyperfiniteLengthCategoriesPartIII §3.9; presents → 1.1; descends → 1.2.

**Adversarial table.** Values computed by hand; k is a field, the classical model is finite abelian p-groups with ρ_d = p^d and dimension the length.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, D = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩, ⊤; X′ = 0 with r = k × 0 | 1 − 0 = 1 = dim k; 0 − 0 = 0; 2 − 1 = 1 = dim X′; dim D − dim D = 0 | holds; the variant without U gives 1 at ⟨e₂ + e₃⟩ | none |
| 1.1(c′) every relation | full relation k × k at D = ⊥, ⊤; graph of 0; r = 0 × k at D = k | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 0 + 1 = 1 + 0; 1 + 0 = 0 + 1 | holds; without dim vert r the first fails | none |
| 1.1(c) join clause | k², r = {(a e₁, a)}: D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩; D = ⟨e₁⟩, E = ⟨e₂⟩ | r(D) ⊔ r(E) = 0, r(D ⊔ E) = k, hypothesis fails (U ≰ 0); k = k ⊔ 0 with D ≤ U | hypothesis needed and sufficient | none |
| 1.2(a′) image equality | r = id of k, s = k × k, f = id, f′ = 0, D = 0 | f′(r(0)) = 0, s(f(0)) = vert s = k | vert s = ⊥ needed, as stated | none |
| 1.2(b) kernel and rank (headline) | r = id of k, s = k × 0, f = id; r = s = (a, b) ↦ b on k², f(a, b) = (0, b) | f(U) ⊓ K = k ≰ 0: ker f′ = k ≠ r(ker f) = 0, rank 0 ≠ 1; f(U) ⊓ K = 0: ker f′ = 0 = r(⟨e₁⟩), rank 1 = 1 − 0 | hypothesis needed and sufficient | none |
| 1.2(b) bijectivity | r = id of k, s = k × 0, f = id (dim L = 0 ≠ 1 = dim K) | f′ = 0 : k → 0, not injective | dim L = dim K needed | none |
| 1.2(c) projectors | r = (a, b) ↦ b on k²; p(a, b) = (0, b), q(a, b) = (a, 0) | p′ = id, rank 1 = 1 − 0; q′ = 0, rank 0 = 1 − 1 | holds | none |
| 1.3(a) push-forward | r as above; f(a, b) = b, f′ = id; f(a, b) = a, f′ = id | r(ker f) = 0 = ker f′, push-forward = id of k, presents k/0 = f(U)/f(L); r(ker f) = k ≠ 0, push-forward = k × k, not single-valued | hypothesis needed | none |
| 1.3(a) restriction | S = ⟨e₁ + e₂⟩; S = ⟨e₁⟩ | presents S/0, dim 1 = dim r(S); presents S/S, dim 0 | holds | none |
| 1.3(c) many targets | I a point, r = id of k, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L; f′ not injective | hypothesis needed | none |
| 1.3(d) sector projection | k³, lo = ⟨e₁⟩, hi = ⟨e₁, e₂⟩; T = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩ | dim obj = 2 − 1; zone (hi ⊓ T) ⊔ lo of dimension 2, 1, so dim down T = 1, 0 = dim(T ⊓ hi) − dim(T ⊓ lo) | agrees with 1.1(c) and with HyperfiniteLengthCategoriesPartVI §4.14(a) | none |
| 1.4(b) images of rolls | X = ℤ/p², U = X, L = pX, d = 1; U = pX, L = 0, d = 1 | r(pX) = 0 = Im_1(ℤ/p); U ⊓ Im_1 = pX ≠ ρ_1(U) = 0 and r(Im_1 X) = X′ ≠ 0 | hypothesis needed | none |
| 1.4(b) free quotient | X = (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | lengths of Im_d(X′): 2, 1, 0 = (2 − d)(2 − 1); L needs 2m = 1 and m = 0, X/L needs 2m = 3 and m = 1 | holds; freeness of L needed | none |
| 1.4(c) leak and crop forms | X = ℤ/p⁴, S = T = pX, B = 2, A = 1 | dim drip = 2; leak(pX, p³X) = 3 − 1; dim ρ_2(X) = 2 | holds | none |
| 1.5(a) join of reductions | ℚ² modulo p^D, A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ and B = ⟨(0, 1)⟩ | meet of length 1 ≠ 0, join of length 2D − 1 < 2D; meet 0, join of length 2D | hypothesis needed and sufficient | none |
| 1.5(b) cold balance (headline) | unit = 1, res μ = 0.3, 0.5: res x = 0.5, 1.2, 0; I empty; Σ = 0 < res x | c = 0.625, thinner slots 0.1875 + 0.3125 = 0.5 = dim V(x), rank 0.5; c = 2/3, res y = 0.8, rank 0.8; 0; 0 = min(res x, 0); y = 0, target of dimension 0 | holds for the three cases of the route; max in place of min gives res x at I empty | C01 (Summary) |
| 2.6(a) shares | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2) with (2, 3); slot (1, 2, t) | 1; 1/2; 1/2 = 1 − 1/2; 0.6309 + 0.3691 = 1; t·log p·(log 2/log p) = t·log 2 | holds | none |
| 2.6(b) subadditivity on arcs | p = 3, slope 1/2, f = [b > 2a]; the route's chunk 1 | f(1, 3) = 1 > 0 + 0 and 1 > 1/2; y − x ≤ 1 and x ≥ 1 give ay ≤ 2ax | subadditivity needed; the chunk form of RestrictionToSynchronizedIntervalsPartIII §1.7(b) applies with d = 1 | none |
| 2.7(a) masses | U = ⊥; U_max of Rooted (3); x + y ≈ w | 0; restrict = ⊤, mass = dim V(1) = unit; B·mass·res w = B·mass·res x + B·mass·res y | agrees with SectionPage (2) and rank–nullity for cut | none |
| 2.8(b) twin bound | ℤ/p², B = 2: D = 0, f = 0, g = id, h = 1; D = X, m = 1, f = g = 0 | 0 + 1/1 = 1 = 2/2 − 0; 0 + 0 = 2/2 − 1 | attained | none |
| 2.8(f) exact balance (headline) | route with mass = 2, res x = 3, σ = 0.25, h = 0.1; b = a; b = a·num p; full cut | 2·4.1·0.25 + 2·1.1·0.75 − 2 = 1.7 = 2·3·0.25 + 0.1·2; 0; B·mass·res x = dim bind; B·unit·res(x·share), the mass of DigitPage (6) | holds; width 0 is Slim, so the second arc may be read there | none |
| 2.9(a), (c) slot bindings (headline) | x = s.t·log p; U ≤ U_max | B·mass·res x·res share(p, s.a, s.b) = B·mass·res μ_s, as s.t·log p·share = μ_s; B·mass·res μ_s ≤ B·unit·res μ_s = dim Y(s, p, m) | consistent with 2.6(a), 2.8(f), HotPage (1) | none |
| 2.10(a) tight intervals | ε = res(1/v(G)), φ = 0 on infinitesimals, ε elsewhere, f = φ(x) − φ(y); f = −(y − x); f = −(y − x)² | hypotheses hold with C = 1 (4^(−n) > ε), f(0, 1) = −ε, f(0, ·) not legal; quadratic bound fails; superadditivity fails (−1/2 ≰ −1 at the midpoint) | legality and both hypotheses needed | none |
| 2.10(b) tightening | s = (1, 2, 1), c = (1.2, 1.5); f = δ·res ν | ν_c − μ_c/c.b = 0.16667 − 0.14876 = 0.01791 ≤ 0.09 = (t/s.a³)(c.b − c.a)²; equality in both hypotheses and the conclusion | holds, attained | none |
| 2.10(c) reeds | SplitCell(s, l, t); t ≤ s with t.t < s.t | dim(u_l × u_t) = κ·res(μ_l + μ_t) = κ·res μ_s = dim u_s; rank slice = unit·res(s.t·log(t.b/t.a)) > unit·res μ_t | holds; reeds must run over carved slots | none |

**Filed text.** Compared: the four opening paragraphs (Scope, Statuses, Owned elsewhere, Standing data) and §§1–10, with their statuses and citations. Each filed clause is in the section 1.k or 2.k of the same number with the same hypotheses; the short numbers of the filed citations are the ids L.k of the suppliers, which I resolved (table below). The first sentence of the filed §4(c) is carried as the citation of HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥, the same identity (D(f(U), ⊥) = dim f(U) and D(U, f⁻¹⊥) = leak(U, ker f)); the stability clause of the filed §8(f) is stated with the hypothesis Slim x of its sentence, which the library's `Sync.arc` carries. Statuses are as filed (§§1–5 T1; §6(a)–(b) T1, (c)–(d) T2; §7 T2; §8(a)–(c), (f) T1, (d)–(e) T2; §9 T2; §10 carving and (a)–(c) T1, (d) T2). The clauses 1.1(c′), 1.2(a′), 1.5(a′), the Checks and the comparisons are additions; each was computed above or read at its citation. The Summary opens with the end goal the filed text names.

Filed text: 14 sections compared; departures: none

**Supplier citations.** One row for each citation of the two Dependencies paragraphs, which the *Needs:* lines refer to (C02); the citations of RestrictionSpacesOfStations and its Parts II and III stand on the *Needs:* lines as well. HyperfiniteLengthCategories and its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII were read in their accepted designs on the board, the station roadmaps at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | descending wire arrows, products, dim(U × V), (a)–(b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | relations, R(U) = range(R ⊓ (U × ⊤)), the two dimension identities, graphs, (a), (b), (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | relations, R(U) = range(R ⊓ (U × ⊤)), the two dimension identities, graphs, (a), (b), (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective, surjective, bijective with the dimension criteria, (a) |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules; a definition by cases on a decidable condition is legal |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes | yes | projectors with the leak formula and U ⊓ range p ≤ p(U); radial views and slices, (a)–(c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | descending wire arrows, products, dim(U × V), (a)–(b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | relations, R(U) = range(R ⊓ (U × ⊤)), the two dimension identities, graphs, (a), (b), (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective, surjective, bijective with the dimension criteria, (a) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | a subobject as an object with injective inclusion, quotients, (a) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | hyperfinite products, Πf, block maps, (a)–(c) |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | small types, (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | sectors, obj, up, down, up(down U) = (U ⊓ hi) ⊔ lo, dim down, (a) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | a subobject as an object with injective inclusion, quotients, (a) |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts, TrayPage (1)–(14) |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drips, the two-way criterion for mounts, wraps and their free drips, (a)–(b) |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, Galois connection, f(ρ_t U) = ρ_t(f U), dim ρ_t(U), (a)–(e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B − t), the chord, (a), (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | modularity, strictness and rank–nullity for zones, (b)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective, surjective, bijective with the dimension criteria, (a) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | hyperfinite products, Πf, block maps, (a)–(c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes | dim Π_i A_i = Σ_i dim A_i, (d) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val order-preserving, res additive and multiplicative on moderate elements, (a)–(b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | small types, (d) |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | small types and residue sums, (a)–(b) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, sheets, V, V₂, film, Vy, proj; freeness at p in the menu, (a)–(c) |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings: the families vx, vy, vy₂ and the rest, (a) opening read |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ, ν, μ/b ≤ ν ≤ μ/a, cells, μ_s(l, r) ≤ (t/a)(r − l), restriction with its junk value, (b)–(d) |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes | yes | reduction data, red_p = 0 off the labels; gauges, (a)–(b) |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes | yes | dim red_p(U) = active(p)·dim U, monotone, f(red_p U) ≤ red_p(f U), (a) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | telescoping on an interval, quadratic and chunk forms, (b) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), spans, rebased sheets, (b), (d), (e) |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | ≤ₐ and =ₐ at a value, (a) |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | scales, v(G), moderate and tiny, tiny at G gives tiny at G′ ≤ G, (b)–(d) |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val order-preserving, res additive and multiplicative on moderate elements, (a)–(b) |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | Ej_j, EjS_j = of(Ej_j), 1 ≺ at Ej_i of Ej_j for i < j, (e) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, powMat, natMat, fare, Pass and its closure, (a), (c) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, canon, twist, valid = load(shift m) moderate at d, (a)–(b) |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts, TrayPage (1)–(14) |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | plus slots, onDouble, onMiddle, AirPage (1), (a)–(c) |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer; (a) read |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes, 2 ≤ num p, log p > 0, (b) |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ, ν, μ/b ≤ ν ≤ μ/a, cells, μ_s(l, r) ≤ (t/a)(r − l), restriction with its junk value, (b)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective, surjective, bijective with the dimension criteria, (a) |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | ev(s, x)∘vx(μ_s, x, 1) = id, resX surjective, dim X(s), (a), (b), (d) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), spans, rebased sheets, (b), (d), (e) |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val order-preserving, res additive and multiplicative on moderate elements, (a)–(b) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, powMat, natMat, fare, Pass and its closure, (a), (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, sheets, V, V₂, film, Vy, proj; freeness at p in the menu, (a)–(c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes | yes | crops; crop(f) injective for injective f between free bars, (a)–(c) |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings: the families vx, vy, vy₂ and the rest, (a) opening read |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (1)–(9) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | Pages as the nine classes, (a) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | plus slots, onDouble, onMiddle, AirPage (1), (a)–(c) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drips, the two-way criterion for mounts, wraps and their free drips, (a)–(b) |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes | yes | reduction data, red_p = 0 off the labels; gauges, (a)–(b) |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes | yes | dim red_p(U) = active(p)·dim U, monotone, f(red_p U) ≤ red_p(f U), (a) |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), spans, rebased sheets, (b), (d), (e) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val order-preserving, res additive and multiplicative on moderate elements, (a)–(b) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | plus slots, onDouble, onMiddle, AirPage (1), (a)–(c) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, Galois connection, f(ρ_t U) = ρ_t(f U), dim ρ_t(U), (a)–(e) |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B − t), the chord, (a), (d) |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes | yes | projectors with the leak formula and U ⊓ range p ≤ p(U); radial views and slices, (a)–(c) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, powMat, natMat, fare, Pass and its closure, (a), (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, canon, twist, valid = load(shift m) moderate at d, (a)–(b) |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings: the families vx, vy, vy₂ and the rest, (a) opening read |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1)–(23) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts, TrayPage (1)–(14) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | Pages as the nine classes, (a) |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drips, the two-way criterion for mounts, wraps and their free drips, (a)–(b) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, Galois connection, f(ρ_t U) = ρ_t(f U), dim ρ_t(U), (a)–(e) |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B − t), the chord, (a), (d) |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes | yes | Free(U, B, m) and Free(U ⊓ ker f, B, k) give Free(f U, B, m − k), (c) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | telescoping on an interval, quadratic and chunk forms, (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den), subobjects tested at ⊤, modular law, dim, hull, (a)–(d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | descending wire arrows, products, dim(U × V), (a)–(b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps, images, preimages, rank–nullity on every subobject, D(f(U), V) = D(U, f⁻¹V), (a)–(d) |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | ev(s, x)∘vx(μ_s, x, 1) = id, resX surjective, dim X(s), (a), (b), (d) |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6) |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, val order-preserving, res additive and multiplicative on moderate elements, (a)–(b) |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, ledge, loft, d, thinner slots of live slots live, μ_s a width, (a)–(c) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1)–(13) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1)–(23) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ, ν, μ/b ≤ ν ≤ μ/a, cells, μ_s(l, r) ≤ (t/a)(r − l), restriction with its junk value, (b)–(d) |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes | yes | projectors with the leak formula and U ⊓ range p ≤ p(U); radial views and slices, (a)–(c) |

Also resolved, outside the *Needs:* lines: HyperfiniteLengthCategoriesPartIII §§2.4, 2.22(c) and 3.23(a) (Conventions and the Checks of Layer 1); HyperfiniteLengthCategories §4.13(c) and HyperfiniteLengthCategoriesPartII §1.2, Checks (the first Check of 2.10: for a scale G > ⊥, v(G) is infinite and 1/v(G) is tiny at ⊥ and not at G); RestrictionToSynchronizedIntervals §6.17 (the rendering contract, named in Scope).

**Copyright, licences and scope.** Wording: the README was compared by shared runs of six words with the comments and docstrings of all 25 cited library files and with the manuscript passages at the six locators (OAI26TSF pp. 443, 451–455, 490; OAI26BSD pp. 102–103), and five passages were read side by side (the definition of "presents" in 1.1 and the docstring of `Frames`; the comparison of 2.9 and OAI26TSF line 22570; the comparison of 1.1 and OAI26BSD line 5093; the comparison of 2.10 and OAI26TSF lines 22530–22537; the route of 2.8(f) and the comments of ER/Rebase/Balance.lean). The only shared runs are a manuscript's title and one run of six words. Arrangement: the library is a folder of files with no table of contents; the ten sections do not map one to one onto files (ThroughImage and ThroughPre serve 1.1 and 1.2, Couple 1.2 and 1.3, Balance 2.6 and 2.8), and the order of the sections is forced by the dependency lines named under Completeness. The manuscripts' §16.4 is compared only and arranged otherwise. Reuse: no table, figure or list is taken over, and the Lean file declares nothing.

Source independence: 31 passages compared with 3 sources (25 library files, 5 manuscript passages of OAI26TSF, 1 of OAI26BSD), none shared beyond a title and one run of six words; largest share OAI26lib, 25 of 31 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §16.4: independent.

Research link: the calculus of presented subquotients and the bindings of a synchronized cut are steps of the formal proofs accompanying the manuscripts of OpenAI (2026): OAI26BSD (zeros on Re s = 1; rank equals order of vanishing, elliptic curves over ℚ) and OAI26TSF (finiteness of Tate–Shafarevich groups), through Parts VI–VIII; README Summary and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline and notion is carried by OAI26lib (openai/math, Lean, unrefereed; 25 files opened at commit 25d68c0). Field: mathematics (number theory), passes.

## Not verifiable

- The proofs of the cited library were not built or replayed: statements were compared with the declarations' signatures, and the routes marked T2 name the library's steps, whose comparisons of scales are closed there by tactics. This is the status the filed text gives them.
- The statements could not be written in Lean against the pins, since no pinned library and no roadmap on main declares their carriers; the check of the docstring's reasons is under "Headline theorems".

Automatic checks set aside as false positives: six citations reported as found nowhere (HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §2.22, HyperfiniteLengthCategoriesPartVI §4.14, RestrictionToSynchronizedIntervalsPartIII §1.7, RestrictionToSynchronizedIntervals §6.17) are sections of accepted designs on the board, where I read them.

## Source issues

- none

## For the human reviewers

- Five suppliers (HyperfiniteLengthCategories, its Parts II, III and VI, RestrictionToSynchronizedIntervalsPartIII) are accepted designs on the board with no README in the roadmap repository; their 48 section citations were resolved by hand, and the section check cannot read them (C02).
- The consumers named in the README (RestrictionToSynchronizedIntervalsPartVI, PartVII, PartVIII, InternalWeakCurvesPartII) exist on the board as filed targets only; the README says "is to use" and "planned".
- Licence: the manifest records the three sources as Apache-2.0 files of the repository openai/math at commit 25d68c0, machine-written and unrefereed; I did not read the licence file itself.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e74714c51d677e1b3b232b0cbe17eb18547b11ff", "job": "REV-PKG-RestrictionToSynchronizedIntervalsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
