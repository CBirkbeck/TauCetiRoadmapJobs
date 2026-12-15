# Review of SurfacesInFourManifolds (pull request #6433 at ad50762)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `d1f6954`. The change is one supplier addition, §5.4 (intersection numbers of neat surfaces with disjoint boundaries) at the end of Layer 5, with one sentence added to Layer 5's Dependencies and one to the Tau Ceti isotopy item of the supplier contracts. I checked the two statements of 5.4, both routes, both Checks, the three supplier sections and the Tau Ceti declaration it cites, the two added list lines, and the repair of the previous review's finding; nothing blocks, so this folder is accepted. There is one small correction, about two old sentences that 5.4 makes out of date and that this pull request cannot change, and no format note. For the human reviewers: Hirsch 1976, which carries most of the roadmap's locators, is unread, but the change does not rely on it.

## C01 — Untouched text: Convention 3 and the opening of Layer 3 still describe Layer 5 as dimension-free apart from 5.3

Convention 3 (README, line 115) lists Layer 5 as holding for all `k`, `n` "except the invariants of 5.3", and the opening of Layer 3 says Layer 5 returns to arbitrary dimensions. Section 5.4 holds only for `k = 1`, `n = 3`. Its own first sentence says so, so nobody is misled about 5.4, but the two old sentences now under-describe Layer 5.

A supplier addition changes no old line outside the lists, so nothing is asked of this pull request. At the roadmap's next revision, name 5.4 beside 5.3 in both places.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.4 definition of `F · G` | neat `F`, `G`, `∂F ∩ ∂G = ∅`, transverse | `F ∩ ∂W = ∂F`, `G ∩ ∂W = ∂G`, so no point on `∂W`; compact and discrete, so finite | well defined | none |
| 5.4 Invariance, both boundaries nonempty | `D⁴`; flat disc `D`, `∂D = U`; `D′` with `∂D′ = U′`, `lk(U, U′) = n` | `H₂(D⁴, U) ≅ H₁(U) = ℤ`, likewise `U′`; one class with the given boundary each; `D·D′ = D′·D = n` | true | none |
| 5.4 Invariance, `∂W = ∅` | `ℂP²`, two distinct lines | classes `1, 1` in `H₂ = ℤ`; count `1`; `Q = [1]` gives `1` | true, recovers 3.3 | none |
| 5.4 Invariance, `F` closed, `G` neat | `S² × D²`, `F = S² × {0}`, `G = {p} × D²` | classes with boundary `[∂G]` are `[G] + a[S²]`; `F·(G + aS²) = 1 + a·0 = 1`; direct count `1` | true | none |
| 5.4 Invariance, route | `N ⊃ ∂(tube) ∩ ∂W`, `N ∩ ∂G = ∅` | `∂W ∖ int N ⊂ W ∖ F`, so Thom class restricts; `∂G ⊂ ∂W ∖ int N`, so `[G]` maps; triad faces `N`, `∂W ∖ int N` pair `H²(W, ∂W ∖ int N)` with `H₂(W, N)` | route closes | none |
| 5.4 symmetry | swap of two oriented 2-planes in `ℝ⁴` | block-swap determinant `(−1)^{2·2} = +1` | `F·G = G·F` | none |
| 5.4 Moving the boundary | rotation of `D⁴` about `{x₀ = x₁ = 0}` moving `U` in itself; `U′` off `U` | `D·D′ = n` at `t = 0` and `t = 1`; `Φ₁` isotopic to the identity, so `Φ₁(F₀)·G = F₀·Φ₁⁻¹(G)` | true | none |
| 5.4 Moving the boundary, negative control | `U′` pushed once through `U` | `lk`: `n → n ± 1`; the hypothesis "boundary links miss `∂G`" fails at the crossing time | hypothesis needed, and stated | none |
| Tau Ceti isotopy extension fixing a closed set, as used | `M = ∂F` (circles), `N = ∂W`, `A = A₀ = M`, `C = V` | needs `M`, `N` boundaryless, `N` Hausdorff, σ-compact, `A`, `A₀` compact, `C` closed, motion of `A₀` off `C`; gives `Φ(t, y) = y` on `C` | hypotheses met | none |
| Check *Crossing boundaries* | `D⁴`, `U`, `U′` | `H₂(D⁴, S³) ≅ H₁(S³) = 0`; `H₂(D⁴, U′) ≅ H₁(U′) = ℤ`; `D·D′ = n`, jumps by `±1` at a crossing | true, tests the hypothesis | none |
| Check *Orientation of products* | shell `S³ × [r, 1]`, Hopf discs capped in `D⁴` | interval first = orientation of `D⁴` (Convention 5); `lk = +1`; `S³` first: factor `(−1)³`, value `−1`; discs now "meeting transversally" | true | previous finding repaired |
| Convention 3 against 5.4 | dimension parameters | Convention 3: Layer 5 except 5.3 for all `k, n`; 5.4: `k = 1, n = 3` | out of date | C01 |
| Consumer use (EmbeddedContactHomologyDictionary 3.2) | `W_ε = [−1+ε, 1−ε] × Y`, `S_ε`, `S′_ε` | `W_ε` compact oriented; end braids disjoint by 3.2's hypothesis; uses symmetry, class dependence, boundary-moving invariance | all three are in 5.4 as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | CharacteristicClasses §2.4 (C2.4) | yes, on main | yes: embedding Gysin as Thom class followed by tubular extension, the Thom class of the normal bundle as the dual class | same use as 3.3; the neat case goes through 2.2's tube |
| 5.4 | AlgebraicTopology §6.3 | yes, on main | yes: `[M, ∂M]` for compact manifolds with boundary and `∂_*[M, ∂M] = [∂M]` | |
| 5.4 | AlgebraicTopology §6.4 | yes, on main | yes: compact-triad duality `H^k(K, ∂₁K) ≅ H_{m−k}(K, ∂₀K)` for faces covering `∂K` with a rounded common edge | faces `∂W ∖ int N` and `N`, edge `∂N` |

Previous review, item by item:

- R01 (the Check *Orientation of products* called the two discs disjoint): repaired. The Check now reads "two discs meeting transversally, bounded by the two components of the positive Hopf link in `S³ × {1}`".
- C01 (lists did not name what 5.4 uses): repaired by the two added list lines, "Section 5.4 also uses CharacteristicClasses 2.4 and AlgebraicTopology 6.4." and "Section 5.4 also uses `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`." Both are true, name only what 5.4's needs line cites, and carry no statement, proof or instruction.
- C02 (old sentences on Layer 5's dimension): not repaired, correctly, since it lies in old text; kept as C01 above.
- C03 (description): repaired. The description names §5.4, its place, its consumer and the two list sentences.
- N01 (ambiguous "as in 6.1"): repaired. The route reads "As in the representability route of 6.1 below".

Supplier-addition rules: 5.4 follows 5.3 as the last unit of Layer 5, before Examples and Dependencies, as a `###` heading like 5.3; the id 5.4 does not occur in the README at the merge base; no old line changes (55 insertions, 0 deletions); it has no record line and no source line, and its statement follows from the sections its needs line cites by the routes it gives. It is stated for any compact oriented `W` and is not shaped by the consumer's product `[a, b] × Y`.

Dependency check output: `depcheck: 32 roadmaps, 127 edges, 0 problem(s)` (no UPWARD or CYCLE line).

- Source locators checked against the text: 0. Of the seeded sample only 5.4 lies in the change, and it cites no source. No locator of the README is marked unverified.
- Library declarations opened at the pin: 1, `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` in `TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.lean`.
- Cross-roadmap citations resolved: 3 on main (table above), and EmbeddedContactHomologyDictionary's citations of §5.4 at this head (its 3.2 and its supplier contract), which match 5.4's statement.
- Automatic checks: all passed; none set aside. Nothing changes outside this folder and the EmbeddedContactHomologyDictionary folder. The added lines hold no link, HTML or hidden character.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no `set_option`, no `lemma`. The change touches no declaration and 5.4 is not a headline theorem, so the file needs no addition and the one-tactic probe has nothing new to test.
- Record: the README at the merge base has 7 layers; the head keeps all, removes no item and renumbers none.

Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open) and GeometricTopology, CerfTheory, TangentialBordism (main); nothing shared. Integral intersection numbers of embedded neat surfaces are this roadmap's (Scope and ownership); a search of main and the open heads for intersection numbers of surfaces with disjoint boundaries finds only this roadmap and its consumer. No open pull request changes this roadmap or adds a 5.4 to it.

Source independence: changed passages only: 5 passages of 5.4 (the statement, two routes, two Checks) compared with 0 sources, since 5.4 cites none; largest share Hirsch 1976, 9 of 13 locators, unchanged and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies (README, Downstream consumers); through 5.4 also of the relative intersection pairing of embedded contact homology (Hutchings 2002, Lemma 2.5, as EmbeddedContactHomologyDictionary 3.2 cites it). Rests on the READMEs.

## Not verifiable

- Nothing in the change. In untouched text: Hirsch 1976 (nine locators, recorded as uncertified), Rolfsen, Chapter 5, §D, and Massey 1969, §2 were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators and neither its text nor its contents page could be read. The change adds no locator and does not rely on it.
