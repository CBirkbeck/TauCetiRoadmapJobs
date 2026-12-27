<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47453#issuecomment-8113021274 -->
Red team round 2 pass a (claude) of e494115

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (5 manuscript passages of OAI26TSF and OAI26BSD at the cited pages, 5 docstrings of OAI26lib), none shared beyond a run of four consecutive words; largest share OAI26lib, 10 of the 15 section-level locators (25 files, cited in every section); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §16.4 (2.10 ↔ §16.4.2, 2.8 and 2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10, not in the README's order): independent.

**Research link:** The two calculi are steps of the formal proofs that accompany OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (slicing, Theorem 16.13) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.80); rests on the README's Summary and on both passages and the library files, which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines are in openai/math at commit 25d68c0 (Frames.dim_down, cold_balance, heat_eq and arc, free_knot₂, Reed), unrefereed. Field: mathematics. The sources' author, OpenAI, is not the pull request's author.

**Summary.** Round 2. The one finding and the corrections of round 1 are repaired at this head, with one note left for the port by a reason that holds. The full pass, run again on every clause, on the 33 Checks, on the 111 supplier citations and on the formal library's signatures, found nothing false or unowned. Accepted; one small correction and one format note, none blocking.

Source independence: 10 passages compared with 3 sources (5 manuscript passages of OAI26TSF and OAI26BSD at the cited pages, 5 docstrings of OAI26lib), none shared beyond a run of four consecutive words; largest share OAI26lib, 10 of the 15 section-level locators (25 files, cited in every section); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §16.4 (2.10 ↔ §16.4.2, 2.8 and 2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10, not in the README's order): independent.

Research link: The two calculi are steps of the formal proofs that accompany OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (slicing, Theorem 16.13) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.80); rests on the README's Summary and on both passages and the library files, which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines are in openai/math at commit 25d68c0 (Frames.dim_down, cold_balance, heat_eq and arc, free_knot₂, Reed), unrefereed. Field: mathematics. The sources' author, OpenAI, is not the pull request's author.

## Round 1, finding by finding

- **Pass b, F01 (P2), share(p, a, a·num p) = 1 stated for every a: repaired.** 2.6(a) now reads "share(p, a, a·num p) = 1 for a > 0", the Conventions record "In ℝˢ also x/0 = 0, and the internal logarithm has log 0 = 0 …, so share(p, a, b) = 0 when a = 0 or b = 0", and the Check "The full shell needs a > 0" computes share(p, 0, 0) = 0. Recomputed: a = 0 gives log(0/0)/log p = 0 ≠ 1, now excluded; a = 1, p = 3 gives 1; a = −1 gives log(num p)/log p = 1, as the Check says. The library's share_shell takes 0 < a. No new error: every other clause that evaluates a share on a shell sits under SliceOK or a > 0.
- **Pass a, C01, residue form of 2.6(b) without subadditivity: repaired.** It now reads "if num p is moderate at G, slope ∈ R, f(a, c) ≤ f(a, b) + f(b, c) whenever SliceOK(p, a, c) and a ≤ b ≤ c, and f(a, b) ≤ slope·res share(p, a, b) on the arcs with b ≤ 2a". The fourth Check's f (0 on short arcs, 1 otherwise, p = 3, slope 1/2) fails the new hypothesis at (1, 2, 3): 1 > 0 + 0.
- **Pass a, C02, the Comparison of 1.2: repaired.** It now reads "desc is the induced map of Tau Ceti `TauCeti.SubquotientPresentation.mapInduced`, with its uniqueness and composites (SpectralSequencesAndConvergence §1.2 uses such induced maps for the pages), and the inclusions f(U) ≤ V and f(L) ≤ K of (b) and (d) are its two hypotheses". Opened at the pin: `mapInduced` in TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean takes the two inclusions hZ and hB; §1.2 of that roadmap on main has the item "Naturality" with the map induced on the presentations.
- **Pass b, C01, the Summary's cold balance: repaired.** "If, for every G-small legal family (s_i) of pairwise apart live slots, the joint evaluation … is onto at every width x whose residue res x equals the residue sum …, then for every such family and every width x its rank is unit·min(res x, Σ_i res μ_(s_i))"; the docstring of `Suggested.lean` carries the same quantifier. It agrees with 1.5(b) and with the library's cold_balance, whose hypothesis `balanced` is quantified over all families.
- **Pass b, C02, the route of 2.9(e): repaired.** The route now inserts "By DigitPage (7), arc(p, b, s.a)(s.b)∘cut(p, x, b) = cut(p, x, b)∘arc(p, x, s.a)(s.b), and v, lying in the range of the projector …, is fixed by it; so cut(p, x, b)(v) lies in Im_(res h)(Vy(b, p))", and RestrictionSpacesOfStations §3.11 stands on the *Needs:* line of 2.9. DigitPage (7) of RestrictionSpacesOfStationsPartII §3.14 at its open head has exactly this identity for x ≲ y, a > 0; here b ≲ x holds in the case h > 0 and s.a > 0.
- **Pass b, C04, the consumer line for Part VII: repaired.** It now reads "1.3 with (a)–(d) … 2.6(a), (c) and (d) … 2.9 with its Definition and (a)–(e)".
- **Passes a and b, N01, "the family's filed texts": repaired.** The Conventions say "The other parts of the family cite …" and "Short numbers by which the family cites it"; the word "filed" no longer occurs in the README.
- **Pass b, N02, §4.13 missing beside the table: repaired.** "…and the first Check of 2.10 uses HyperfiniteLengthCategories §4.13 (overspill)."
- **Pass a, N02 and pass b, C03, five suppliers without ids on the *Needs:* lines: not repaired, by a reason that holds.** The repair answered that the signed ids cannot stand on those lines while HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII have no README on main or in an open pull request. That is still so (the five are designs on the board), the Dependencies paragraphs carry every id signed, and I compared them again with the routes (table below). It stays a note for the port (N01 below); I do not raise it as a finding.

## C01 — The route of 2.8(e) recentres every short arc, but recentring asks a < b, so the arcs with a = b that the statement admits are left out

The first claim of 2.8(e) is stated "For Slim x, SliceOK(p, a, b), b ≤ 2a", which includes a = b, and its route opens "recentre at w = x + 1 + h (2.6(c))" (line 357). The recentring of 2.6(c) is stated for "a < b ≤ 2a", so a reader following the T2 route, which is to name the library's steps in order, has no step for a = b. The statement is true there: both heats vanish by 2.8(c) (heat(p, x, U′, a, a) = 0 for a > 0) and the right side is mass(U)·res(x + 1 + h)·0 = 0. The library splits the case off first (OAI26lib ER/Rebase/Balance.lean, small_heat: the case a = b is closed by heat_zero before recenter is called).

The smallest change is one sentence at the head of that route: "If a = b, both heats are 0 by (c) and the right side is 0; otherwise recentre at w = x + 1 + h …".

## N01 — At the port, the *Needs:* lines take the signed ids of the five suppliers that are named there without ids

Carried from round 1 (see above): once HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII have a README the section check reads, each *Needs:* line takes the ids its Dependencies sentence has (for 1.1, "HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11"), and the sentence of the Conventions that explains the present form goes.

## Verified sound

Counts: `Suggested.lean` read whole (44 lines, 0 declarations); README read whole (542 lines): 10 sections with 45 lettered or named clauses, 33 Checks and 4 convention witnesses, all recomputed; 6 manuscript locators opened (OAI26TSF Theorem 16.13 p. 443, §16.4.2 p. 451, §16.4.3 pp. 452–453, Theorem 18.10(3) p. 490; OAI26BSD Theorem 3.80 p. 102, §3.7.5 p. 103), each on the printed page the README gives; 26 library signatures opened in 9 files (Frames, Port, Half, Shrink, Through, Heat, Balance, Radial, Reed); 111 supplier citations checked (table below) and 9 comparison citations; 9 pinned declarations opened.

**The table of declarations and targets.** `Suggested.lean` declares nothing, so there is no declaration row and no elaborated type to compare; its docstring names the four headlines with their hypotheses, and each matches its README clause (descent 1.1(c) and 1.2(b) with f(U) ⊓ K ≤ f(L); cold balance 1.5(b) with the hypothesis over all families; exact balance 2.8(f) with 0 ≤ x ≤ ledge; slot bindings 2.9(c) and 2.10(d)). Not statable at the pins, checked by object: the pinned Tau Ceti and Mathlib have no length category at a scale, residue field R_G, rolling action, free bar, slot, plate or synchronized cut (searched by object; the one "hyperfinite" hit in Tau Ceti is the trace functional of a commuting square, another subject). No headline is statable, none is replaced by a stand-in, nothing is padding.

**The adversarial pass.** One row per statement; the values are those I computed.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩; D = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩, ⊤, ⊥, L | 1 = 1 − 0; 0 = 0 − 0; 1 = 2 − 1; 0 = 0 − 0; 0 = 1 − 1 | holds | none |
| 1.1(c) leak form | D = ⟨e₂ + e₃⟩ | 1 − 0 = (2 − 0) − (1 − 0) | holds | none |
| 1.1(c) join clause | k², r presenting k as ⟨e₁⟩/0, D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩ | r(D) ⊔ r(E) = 0, r(D ⊔ E) = k; hypothesis fails (U ≰ 0) | hypothesis needed, as the Check says | none |
| 1.1(c′) every relation | r = k × k at D = ⊥, ⊤; r = 0; r a graph | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 0 + dim D = dim D + 0; dim f(D) + dim(D ⊓ ker f) = dim D + 0 | holds; reduces to rank–nullity for a graph | none |
| 1.1(a), (b) | X′ the zero object: r = {(0, 0)} and r = X × 0 | vert = ⊥ and range = ⊤ in both; ker = dom = ⊥, dim X′ = 0 = 0 − 0; ker = dom = X, 0 = dim X − dim X | holds (r presents dom r/ker r) | none |
| 1.2(a) uniqueness, (a′) equality | (a′) with vert s ≠ ⊥: s = k × k, f′ = 0 | s(f(D)) = k ≠ 0 = f′(r(D)) | vert s = ⊥ needed, and stated | none |
| 1.2(b) kernel and rank | r = id presenting k/0, s = k × 0 presenting 0 as k/k, f = id | ker f′ = k, r(ker f) = 0; rank 0 against 1 − 0; f(U) ⊓ K = k ≰ 0 | hypothesis needed, as the Check says | none |
| 1.2(b) bijectivity | f injective, dim L = dim K, dim U = dim V | f(U) = V, f(L) = K, ker f′ = r(⊥) = ⊥ | holds | none |
| 1.2(c) projectors | r: k² → k, (a, b) ↦ b; p(a, b) = (0, b); q(a, b) = (a, 0) | rank 1 = 1 − 0; rank 0 = 1 − 1; preimage clause rechecked with x − f(l) | holds | none |
| 1.3(a) restriction, push-forward | S = ⟨e₁ + e₂⟩, S = ⟨e₁⟩ under (a, b) ↦ b | presents S/0, dimension 1; presents S/S, dimension 0 | holds | none |
| 1.3(c) many targets | I a point, r = id, f = id, f′ = 0, K = k; I empty | dim K = 1 ≠ 0 = dim L and f′ not injective; empty product forces X = 0 | hypothesis needed, as the Check says | none |
| 1.3(d) sector and products | lo = ⟨e₁⟩ ≤ hi = ⟨e₁, e₂⟩; zones (A ⊔ B) × (D ⊔ E) | zone L = zone hi ⊓ zone lo, N = zone hi; 1 − 0 and 0 − 0 at the two lines; (A × D) ⊔ (B × E) | holds | none |
| 1.4(b) freeness | (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | mass 2 − 1 = 1; L has length 1, ρ_1(L) = 0, no mass; X/L has length 3 and Im_1 of length 1 | holds; freeness of L needed | none |
| 1.4(b) wraps | definition of a wrap at the supplier (onto, Im_B(X) ≤ S, kernel Im_B(S)) | the three conditions for π′ each derived | holds | none |
| 1.4(c) leak and crop forms | ℤ/p⁴, S = T = pX, B = 2, A = 1 | 2 = 3 − 1 = dim ρ_2(X) | holds; 0 ≤ A ≤ B is what lets the rolls add | none |
| 1.5(a), (a′) | ℚ², A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ and B = ⟨(0, 1)⟩; p not a label | meet of length 1 against 0, join of length 2D − 1 against 2D; equal; both sides ⊥ | hypothesis needed; (a′) holds since the dimension law is for all reduction data | none |
| 1.5(b) cold balance | I empty; one slot at x = μ_s, 0; res μ = 0.3, 0.5 with res x = 0.5 and 1.2; Σ = 0 < res x; res x = 0 with x not moderate at G | 0; unit·res μ_s, 0; c = 0.625 gives 0.5 = min(0.5, 0.8); c = 2/3 gives 0.8; y = 0 and rank 0; rank ≤ dim V(x) = 0 | holds, unit of either sign | none |
| 2.6(a) | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2), (2, 3); a = 0; a < 0 | 1; 1/2; 1/2; sum 1; 0 (junk); 1 | holds for a > 0 | none |
| 2.6(b) both forms | f = [b > 2a], p = 3, slope 1/2; f = slope·res share | 1 > 0 + 0 at (1, 2, 3); equality throughout | subadditivity needed and stated in both forms | none |
| 2.7(a), (b) | U = ⊥; U = U_max; the count at x + y ≈ w | mass 0; mass unit; B·mass·res w = B·mass·(res x + res y), sharp = G for rooted plates | holds | none |
| 2.8(a) | f = id, g = −id on k; two coordinate projections of k² | 0 ≤ 2; 2 = 1 + 1 | holds | none |
| 2.8(b) twin bound | ℤ/p², B = 2: D = 0, f = 0, g = id, h = 1; D = X, f = g = 0 | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1 | holds, attained | none |
| 2.8(e) | a = b; the two uses of the capacity bound | 0 + 0 ≤ 0; res(x + bar·s.b) ≤ res(x + 1/2) < res w and res(h·s.b) < res h | holds; the route omits a = b | C01 |
| 2.8(f) exact balance | the sum of (e) at x on (a, b) and at 0 on (b, a·num p); b = a; b = a·num p | heat/B + mass ≤ mass(res x + 1 + h)σ + mass(1 + h)(1 − σ), so heat/B ≤ mass·res x·σ + h·mass; 0; B·mass·res x | holds; reverse bound by the complement | none |
| 2.9(b), (c) | chord at bar 2B | dim ρ_B(J) ≤ dim J/2, so dim J ≥ 2B·mass·res μ_s; kernel count 2B·mass·(res x − res μ_s) | holds | none |
| 2.10(a) tight intervals | superadditive f = −C(y − x)², N pieces; the non-legal φ of the Check with G > ⊥ | −C(b − a)²/N; f(0, 1) = −ε < 0 with both hypotheses true | holds for legal f; legality needed | none |
| 2.10(b) tightening | f(c) = δ·res ν_c | equality in both hypotheses and in the conclusion; ν_c − μ_c/c.b ≤ (s.t/s.a³)(c.b − c.a)² | holds | none |
| 2.10(c) reeds | kernels at a split l.b = t.a; a cell x = y | ker P_s(l.b) ⊓ ker(id − P_s(l.b)) = 0; slice 0 and μ_s(x, x) = 0 | holds | none |
| Conventions | the four witnesses | 1 = 2 − 1; 1, 1/2, 1/2; heat 0 and dim U′; leak 0 and 1 | hold | none |

**Definitions determine their object.** "Presents U/L" against the exchanged roles (ker r ≤ dom r excludes it); descent against the formula that forgets U (first Check of 1.1); the share against the junk value at a = 0; Free against a non-free line (second Check of 1.4); min against max in the cold balance and in radial views; the leak's direction. Each wrong model is excluded by a stated Check.

**Pinned declarations opened.** Mathlib: `le_of_forall_pos_le_add` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean, the additive form of `le_of_forall_one_lt_le_mul`, with the instances the contract lists), `LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le`. Tau Ceti: `TauCeti.SubquotientPresentation` and `mapInduced`.

**Comparison citations opened.** SpectralSequencesAndConvergence §§1.1 and 1.2, YoungIntegrationAndRoughPaths §2.1 and SubadditiveAndMultiplicativeErgodicTheorems §1.1 on main; InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c) at its open head; DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6 in its board design; the portals of InternalWeakCurvesPartII in its target on the board (spans presenting the relation of the pairs (i(z), j(z))). None is an input of a route.

**Ownership.** No roadmap on main, no open head and no board package states the relation calculus, the bindings, heat, slot bindings or reeds; the closest roadmaps by vocabulary are this roadmap's own suppliers. `additions.json` is empty and the pull request changes nothing outside the folder.

**Policy.** No pull-request number, process word, machine path, `lemma`, `set_option`, gap or "must provide" in the README or the Lean file; every section has a *Needs:* line and locators; no source line number.

**Dependency check.**

```
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier citations.** RestrictionSpacesOfStations and its Parts II and III were read at the heads of their open pull requests; HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII in their designs on the board, all earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | (a) descending wire maps, (b) products with pair and dim(U × V) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | (a) dom, range, ker, vert, images, composites, (b) the two dimension identities, (d) graphs |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, board design | yes | closure rules of legality, definitions by cases among them |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | (a) dom, range, ker, vert, images, composites, (b) the two dimension identities, (d) graphs |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) injective and surjective maps with their dimension criteria |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b) min; (c) P = 0 left of a, id right of b, slices |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | small at G: internally finite with moderate cardinality |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | (a) descending wire maps, (b) products with pair and dim(U × V) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | (a) dom, range, ker, vert, images, composites, (b) the two dimension identities, (d) graphs |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) injective and surjective maps with their dimension criteria |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (a) a subobject as an object with injective inclusion, quotients, (b) leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | yes | (c) maps into a product are determined by components, block maps, (d) ΠU by evaluations |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes, board design | yes | sectors, obj(s) = hi/lo, up(down U) = (U ⊓ hi) ⊔ lo, dim down(U) = dim(U ⊓ hi) − dim(U ⊓ lo) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (a) a subobject as an object with injective inclusion, quotients, (b) leakage |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | (a)–(e): rolls stable on zones, coordinatewise on products, the Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free(U, B, m); (a) U ⊓ Im_t = ρ_t(U) for U free in X free of the same length, Ker_t = Im_(B−t); (d) the chord |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) as used |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps (onto, Im_B(X) ≤ S, kernel Im_B(S)) and (S ∩ U) ⊓ ker π = ρ_B(S ∩ U) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (a) the residue field with the order of ℝˢ, (b) res on moderate elements and 0 elsewhere |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | small at G: internally finite with moderate cardinality |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | (b) residue sums over small types |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | yes | (b) U ≤ V with dim V ≤ dim U gives U = V, (d) modularity |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) injective and surjective maps with their dimension criteria |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | yes | (c) maps into a product are determined by components, block maps, (d) ΠU by evaluations |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, board design | yes | (d) dim Π_i A_i = Σ_i dim A_i |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), μ = tℓ, ν, order, apart, cells, (b) μ/b ≤ ν ≤ μ/a, (c) additivity and μ_s(l, r) ≤ (t/a)(r − l), (d) restriction with its junk value |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | (a) reduction data: red_p(U) free of length D and mass dim U at labels, 0 off the labels |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | (a) dim red_p(U) = active(p)·dim U for all reduction data, monotone, carrying |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | (c) B > 0; red₂ and V₂ free of length 2B, Vy the crop, proj surjective |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: X(s) = V(μ_s), ev, resX, Y, ey, Y₂, ey₂, tray, pour, cut, arc, powY |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of standard statements to internal objects |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | ≤ₐ and =ₐ at a value |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (d) moderate and tiny; tiny at G gives tiny at every G′ ≤ G |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (a) the residue field with the order of ℝˢ, (b) res on moderate elements and 0 elsewhere |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, board design | yes | the sequences Ej_i and their scales with 1 ≺ gaps for i < j; the instance (17, 30) not located by its numbers |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 2 ≤ num p, log p > 0; log p = hlog num p |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), μ = tℓ, ν, order, apart, cells, (b) μ/b ≤ ν ≤ μ/a, (c) additivity and μ_s(l, r) ≤ (t/a)(r − l), (d) restriction with its junk value |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | powMat, natMat, fare, load, logSize, Pass, CheapB; (c) the sizes |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, twist, canon, validity, fare(p, e) = load(e)·log p |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) as used |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, (b) onDouble and onMiddle, (c) AirPage (1) with the hypotheses of 2.8(d) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, board design | yes | (b) telescoping on an interval with its quadratic and chunk forms, f(a, ·) legal |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (a) the residue field with the order of ℝˢ, (b) res on moderate elements and 0 elsewhere |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) injective and surjective maps with their dimension criteria |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | (a) reduction data: red_p(U) free of length D and mass dim U at labels, 0 off the labels |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | (a) dim red_p(U) = active(p)·dim U for all reduction data, monotone, carrying |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | powMat, natMat, fare, load, logSize, Pass, CheapB; (c) the sizes |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | (c) B > 0; red₂ and V₂ free of length 2B, Vy the crop, proj surjective |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes, open head | yes | (c) crops of injective maps of free bars are injective |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: X(s) = V(μ_s), ev, resX, Y, ey, Y₂, ey₂, tray, pour, cut, arc, powY |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (6)–(9) as used |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1)–(7), (9)–(12) as used |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages is the conjunction of the nine page classes |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, (b) onDouble and onMiddle, (c) AirPage (1) with the hypotheses of 2.8(d) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps (onto, Im_B(X) ≤ S, kernel Im_B(S)) and (S ∩ U) ⊓ ker π = ρ_B(S ∩ U) |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | (a) ev∘vx(μ_s, x, 1) = id for μ_s ≲ x, (b) resX surjective, (d) dim X(s) = unit·res μ_s |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (a) the residue field with the order of ℝˢ, (b) res on moderate elements and 0 elsewhere |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | (a)–(e): rolls stable on zones, coordinatewise on products, the Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free(U, B, m); (a) U ⊓ Im_t = ρ_t(U) for U free in X free of the same length, Ker_t = Im_(B−t); (d) the chord |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b) min; (c) P = 0 left of a, id right of b, slices |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1)–(7), (9)–(12) as used |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, (b) onDouble and onMiddle, (c) AirPage (1) with the hypotheses of 2.8(d) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | (a)–(e): rolls stable on zones, coordinatewise on products, the Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free(U, B, m); (a) U ⊓ Im_t = ρ_t(U) for U free in X free of the same length, Ker_t = Im_(B−t); (d) the chord |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | (c) Free(U, B, m) and Free(U ⊓ ker f, B, k) give Free(fU, B, m − k) |
| 2.9 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b) min; (c) P = 0 left of a, id right of b, slices |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | powMat, natMat, fare, load, logSize, Pass, CheapB; (c) the sizes |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, twist, canon, validity, fare(p, e) = load(e)·log p |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: X(s) = V(μ_s), ev, resX, Y, ey, Y₂, ey₂, tray, pour, cut, arc, powY |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11) as used |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) as used |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1)–(7), (9)–(12) as used |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages is the conjunction of the nine page classes |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps (onto, Im_B(X) ≤ S, kernel Im_B(S)) and (S ∩ U) ⊓ ker π = ρ_B(S ∩ U) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (a) the residue field with the order of ℝˢ, (b) res on moderate elements and 0 elsewhere |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) objects (wire, num, den), (b) joins are sums and the lattice is modular, (c) dim and equality by dimension, (d) hull |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | (a) descending wire maps, (b) products with pair and dim(U × V) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (a) maps agree if they agree at ⊤, (b) images and preimages, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), μ = tℓ, ν, order, apart, cells, (b) μ/b ≤ ν ≤ μ/a, (c) additivity and μ_s(l, r) ≤ (t/a)(r − l), (d) restriction with its junk value |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b) min; (c) P = 0 left of a, id right of b, slices |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; (b) the comparisons with bar; (c) s′ ≤ s live gives s′ live, μ_s a width below floorWide, 0 a width |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (2), (7), (8), (10)–(12) as used |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11) as used |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | (a) ev∘vx(μ_s, x, 1) = id for μ_s ≲ x, (b) resX surjective, (d) dim X(s) = unit·res μ_s |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, board design | yes | (b) telescoping on an interval with its quadratic and chunk forms, f(a, ·) legal |

Filed text: 13 sections compared; departures: none

The 13 are the scope, statuses, owned-elsewhere and standing-data paragraphs and §§1–10 of the filed text of board issue 42331, read with its "Why it matters" and its sources. Two statements stand corrected by round 1 (§6(a), the full shell, by pass b's F01; §6(b), the residue form, by pass a's C01), each checked against its finding. The clauses 1.1(c′), 1.2(a′) and 1.5(a′), the Checks and the comparisons with InterpolationAtRetainedPlacesPartIV and InternalWeakCurvesPartII are additions beyond the filed text, each verified above.

## Not verifiable

- The side conditions of the T2 routes (2.6(c)–(d), 2.7, 2.8(d)–(e), 2.9, 2.10(d)): comparisons of scales that the library closes by tactics which display no inequality. I checked the statements against the library's signatures and the routes' named steps against the page clauses, not those inequalities.
- "1/Ej_30 is tiny at EjS_17" (route of 2.6(d)): HyperfiniteLengthCategoriesPartII §5.14 in its board design states the gaps of the sequences for i < j; I did not find the instance by its two numbers.
- Whether the library's terms are closed (the filed status "proved in the collection's Lean development"): nothing was built; I read the files as text.
- The five suppliers that are designs on the board were read in their designs; that their packages keep the ids cited here can only be checked when those packages exist.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4941150b9b0a0997258f598393edec6af0a6c1f", "job": "RT-RestrictionToSynchronizedIntervalsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
