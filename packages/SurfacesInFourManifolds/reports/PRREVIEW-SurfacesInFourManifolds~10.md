# Review of SurfacesInFourManifolds (pull request #6433 at f236594)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 53 changed lines since `d1f6954`. The change is one supplier addition, §5.4 (intersection numbers of neat surfaces with disjoint boundaries) at the end of Layer 5. I checked its two statements, both routes, both Checks, its citations and the Tau Ceti declaration it uses at the pin. The statements and routes are sound and stated in this roadmap's generality, and no other roadmap owns them. One finding blocks: the Check *Orientation of products* calls two discs disjoint although it gives them intersection number `+1`. There are three small corrections (bookkeeping lists that 5.4 leaves incomplete, two old sentences on Layer 5's dimension that 5.4 makes out of date, and the pull-request description) and one format note. For the human reviewers: Hirsch, which carries most of the roadmap's locators, is still unread, but the change does not rely on it.

## R01 (P2) — The Check *Orientation of products* of 5.4 calls the two discs disjoint, but discs with intersection number `+1` must meet

As written, the Check says two disjoint surfaces have intersection number `+1`. That cannot happen, because an empty sum of signs is `0`. A reader therefore cannot tell which pair of discs the Check is about. This matters because the Check is there to pin a sign convention. The text (lines 995–996) reads "two disjoint discs bounded by the components of the positive Hopf link in `S³ × {1}` have intersection number `+1`".

No such disjoint pair exists. Take any two neat discs in `S³ × [r, 1]` bounded by the two components. Capping `S³ × {r}` with the ball of radius `r` makes them neat discs in `D⁴`, as the Check itself says. There, 3.3 (linking numbers as intersections) gives `D₁ · D₂ = lk = +1 ≠ 0`, so the discs meet.

The smallest repair is to write "two transverse discs" instead, or "two discs meeting transversally, bounded by the two components of the positive Hopf link". The value `+1` and the comparison with `−1` for the `S³`-first orientation stay as they are.

## C01 — Layer 5's Dependencies and the Tau Ceti supplier contracts do not list what 5.4 uses

5.4's needs line cites CharacteristicClasses 2.4, AlgebraicTopology 6.4 and `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`. Layer 5's Dependencies (line 1012) still reads "Layers 1–3; Tau Ceti's isotopy extension; GeometricTopology 1.1 and 3.3; AlgebraicTopology 6.3", and the Isotopy item under `### From Tau Ceti` (lines 1390–1394) does not name the declaration. Someone reading those lists cannot see that Layer 5 now uses Thom classes and the triad form of Lefschetz duality. The CharacteristicClasses and AlgebraicTopology contract sections already list C2.4 and 6.4.

The repair is two sentences appended inside those lists, the one kind of change a supplier addition may make to old lines. At the end of Layer 5's Dependencies: "Section 5.4 also uses CharacteristicClasses 2.4 and AlgebraicTopology 6.4." At the end of the Isotopy item under `### From Tau Ceti`: "Section 5.4 uses `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`."

## C02 — Two old sentences now say Layer 5 is dimension-free apart from 5.3, but 5.4 holds only for surfaces in four-manifolds

Convention 3 (line 115) lists Layer 5 as holding in every dimension "except the invariants of 5.3". The opening of Layer 3 (line 551) says Layer 5 returns to arbitrary dimensions. 5.4 is stated for `k = 1`, `n = 3` only. Its own first sentence says so, so no reader is misled about 5.4 itself, but the two old sentences now under-describe Layer 5.

A supplier addition changes no old line outside the lists, so nothing changes in this pull request. At the roadmap's next revision, name 5.4 next to 5.3 in both places.

## C03 — The description does not name the section it adds to this roadmap, and speaks of several

The description says "Supplier additions: `TauCetiRoadmap/SurfacesInFourManifolds` (new sections at the end of a layer, cited from this roadmap; …)". The change adds a single section, and the description does not say which. Suggested text: "Supplier addition: SurfacesInFourManifolds §5.4 (intersection numbers of neat surfaces with disjoint boundaries), a new section at the end of its Layer 5, cited from 3.2 of this roadmap; nothing else in that folder changes."

## N01 — "(AlgebraicTopology 6.4, as in 6.1)" at line 970 reads as AlgebraicTopology 6.1

The method meant is the representability route of this roadmap's §6.1, not AlgebraicTopology 6.1, which is about direct local-system cochains. Would "AlgebraicTopology 6.4, as in the route of §6.1 below" do?

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.4 Invariance, both boundaries nonempty | `D⁴`; flat disc `D`, `∂D = U`; disc `D′` with `∂D′` the `n`-framed push-off `U′` | `H₂(D⁴,U) ≅ H₂(D⁴,U′) ≅ ℤ` (LES, `H₂(D⁴) = H₁(D⁴) = 0`); classes generators; `D·D′ = D′·D = n` | true; with boundaries fixed the classes pin the value | none |
| 5.4 Invariance, `∂W = ∅` | `ℂP²`, two distinct lines | groups `H₂ = ℤ`, classes `1, 1`; count `1`; `Q = [1]` gives `1` | true, recovers 3.3 | none |
| 5.4 Invariance, `F` closed, `G` neat | `S² × D²`, `F = S² × {0}`, `G = {p} × D²` | `H₂(W, ∂G) ≅ ℤ²`; classes with boundary `[∂G]` are `(a, 1)`; `F·(G + a[S²]) = 1 + a·0 = 1`; direct count `+1` | true | none |
| 5.4 symmetry | transverse point, swap of two oriented 2-planes | `det` of block swap `= (−1)^{2·2} = +1`; `F·G = G·F` | true | none |
| 5.4 Moving the boundary | rotation of `D⁴` about `{x₀ = x₁ = 0}` (5.2's Check) moving `U` in itself, `U′` off `U` | `D·D′ = n` at `t = 0` and `t = 1` | true | none |
| 5.4 negative control | `U′` pushed once through `U` | `lk`: `n → n ± 1`; hypothesis "links miss `∂G`" fails at the crossing | hypothesis needed, as stated | none |
| Tau Ceti `SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` as used | `M = ∂F` (circles), `N = ∂W`, `A = A₀ = ∂F`, `C = V` | needs boundaryless `M, N`, `N` Hausdorff, σ-compact; gives `Φ(t, y) = y` on `C`, compact support | fits the use | none |
| Check *Crossing boundaries* | `D⁴`, `U`, `U′` | `H₂(D⁴, S³) ≅ H₁(S³) = 0`; `H₂(D⁴, U′) ≅ H₁(U′) = ℤ`; `D·D′ = n` | true | none |
| Check *Orientation of products* | shell `S³ × [r, 1]`, Hopf discs capped in `D⁴` | interval first = `D⁴` orientation; value `+1`; `S³` first: `(−1)³` gives `−1`; capped discs meet (`D₁·D₂ = 1 ≠ 0`) | value right; "disjoint" false | R01 |
| Convention 3 vs 5.4 | dimension parameters | Convention 3: Layer 5 except 5.3 for all `k, n`; 5.4: `k = 1, n = 3` only | out of date | C02 |
| Consumer use (EmbeddedContactHomologyDictionary 3.2) | `W_ε = [−1+ε, 1−ε] × Y`, `S_ε, S′_ε`, disjoint end braids | `W_ε` compact oriented; boundaries disjoint by 3.2's hypothesis on components | 5.4's hypotheses hold | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | CharacteristicClasses §2.4 (C2.4) | yes, on main | yes: the Thom class of the normal bundle extended by zero through a tube, as the dual class | neat case through 2.2's tube; same use as 3.3 |
| 5.4 | AlgebraicTopology §6.3 | yes, on main | yes: `[M, ∂M]` for compact manifolds with boundary, with `∂_*[M, ∂M] = [∂M]` | |
| 5.4 | AlgebraicTopology §6.4 | yes, on main | yes: compact-triad duality `H^k(K, ∂₁K) ≅ H_{m−k}(K, ∂₀K)` with faces meeting along a rounded edge | faces `∂W ∖ int N` and `N` |

Downstream use: EmbeddedContactHomologyDictionary 3.2's `#(Ṡ ∩ Ṡ′)`, 4 clauses: compact oriented `W_ε` → this roadmap 1.1; neat `S_ε, S′_ε` → 1.2; count of signs and dependence on classes → 5.4 Invariance; invariance under braid isotopies kept disjoint → 5.4 Moving the boundary, with the boundary-moving isotopy built as in 5.2 and 6.1.

- Previous findings: the previous review of this folder (of an earlier pull request) raised no finding, small correction or format note. Nothing was to be repaired.
- Source locators checked against the text: 0. 5.4 cites no source and derives from the sections it cites, and the seeded sample falls in the change only at 5.4. No locator of the README is marked unverified.
- Library declarations opened at the pin: `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` and `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq` (`TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.lean`).
- Cross-roadmap citations resolved: 4 (CharacteristicClasses C2.4, AlgebraicTopology 6.3 and 6.4 on main; EmbeddedContactHomologyDictionary's two citations of §5.4 at this head match its statement). The id 5.4 was not mentioned anywhere in the README before the change.
- Automatic checks: all passed, and nothing was set aside. The dependency check prints `depcheck: 31 roadmaps, 126 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside this folder and the EmbeddedContactHomologyDictionary folder. The added lines contain no hidden characters, links or HTML.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The change touches no declaration, and 5.4 is not a headline theorem, so the file needs no addition. There is no `set_option` and no `lemma`.

Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open), and GeometricTopology, CerfTheory, TangentialBordism, FourManifolds (main). Integral intersection numbers of embedded neat surfaces are owned here (Scope and ownership). FourManifolds' `λ, μ` of immersed discs are not consumed. Nothing else is shared. No open pull request changes this roadmap or adds a 5.4 to it.

Source independence: changed passages only: 5 passages of 5.4 (the statement, two routes, two Checks) compared with 0 sources, since 5.4 cites none. Largest share: Hirsch 1976, 9 of 13 locators, unchanged. Its text is not readable. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the README's targets are prerequisites of SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies (README, Downstream consumers). Through 5.4 they are also prerequisites of the relative intersection pairing `Q_τ` of embedded contact homology (Hutchings 2002, Lemma 2.5, as EmbeddedContactHomologyDictionary 3.2 cites it). This rests on the READMEs.

## Not verifiable

- Nothing in the change. Untouched and as in earlier reviews: Hirsch 1976 (all nine locators, recorded as uncertified), Rolfsen, Chapter 5, §D, and Massey 1969, §2.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators and could not be read, nor its contents page. The change adds no locator and does not rely on it.
