# Review of ContinuousRankLatticesAndFiltrationsPartII (pull request #7002 at 17e47b7)

**Verdict:** accepted

**Summary.** Possibly out of scope: the headlines rest on AAC26, an unrefereed Lean repository; uniqueness in 10.3 and general 7.3 have no refereed source. Accepted with no finding: this is an incremental re-review of the 129 README lines changed since `2b663c1`, and of the title and description. Both small corrections of the previous review are repaired: the ownership list now gives squared Busemann limits (3.1) and the Hadamard property of 𝔉(L) (7.2(a)) to LatticeSystemsWithRealScalingAndPlaces, in agreement with that roadmap's own text, and the description no longer lists a roadmap the README does not use. The section signs and full supplier names added to the citations all resolve to sections that state what is used. One format note is carried over, not blocking. Scope and the licence of AAC26 remain for the human reviewers.

## N01 — The KL97 page is that of the two lemmas, not of the whole of §2.4.2

Carried over unchanged. The Check of 6.3 (line 711) and the reference entry (line 1330) give "§2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132)"; §2.4.1 and the opening of §2.4.2 are on p. 131. Would read more exactly as "§§2.4.1–2.4.2 (pp. 131–132), Lemmas 2.4.2 and 2.4.4 (p. 132)".

## Previous findings

The previous report, of `2b663c1`, had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: the ownership list no longer has the two items, and a new paragraph reads "Two statements here are made as well by LatticeSystemsWithRealScalingAndPlaces, which owns them and is the roadmap a consumer cites for them".
- C02 — repaired: the description's two generated blocks now list ContinuousRankLatticesAndFiltrations and LengthSpacesAndPointedLimitsDictionary alone; the README's neighbour sentence reads "The only roadmap both rest on is CATZeroSpaces."
- N01 — repaired: the `*Needs:*` lines and the Dependencies paragraphs now write "ContinuousRankLatticesAndFiltrations §§3.3, 4.4, …"; "base k.n" remains only in prose, where the Conventions define it.
- N02 — not repaired: restated above as N01.

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| 3.1 against LatticeSystemsWithRealScalingAndPlaces 12.1 ("all of which its 12.1 states") | ℝ, γ(t) = 3t, n = 5; rescaling ξ = 2; clause by clause | f_t(5) = (9t² − (3t − 5)²)/(2t) = 15 − 25/(2t) → 15 in both; (c): 4 ≤ 25 + 9 − 30 = 4; ray 6t gives 30 = 2·15; 12.1 has convergence, c·busemann, c = 0, Lipschitz, concavity, (c), scaling | every clause of 3.1 is in 12.1, there for CAT(0) pseudometric spaces; the sentence is true |
| 7.2(a), (b) against that roadmap's 2.2 and 2.4 | K² with val = dim, x = 1_(ℓ), y = const_0 | ‖x‖² = ∫ s² dμ_x = 1; m = (1/2)·(x ∗ const_0) = (1/2)·x; d(x, m)² = (1/2)²·1 = 1/4 = d(x, y)²/4; 2.4(b) there: L² points = L² filtrations, same d | (a) is 2.2 there for the lattice of 2.4; (b) is stated only here |
| 4.1(d), which cites CATZeroSpaces §1.3 | Reshetnyak for (z, 0, x, y); ℝ with z = 1, x = 2, y = −1 | supplier's inequality at (x₁..x₄) = (z, 0, x, y) is the README's line; 1 + 1 = 2 ≤ 4 + 4 + 2·1·3 = 14; ⟨z, y⟩ − ⟨z, x⟩ = −3 ≤ 3 | the citation carries the step |
| 6.1 Check, which cites CATZeroSpaces §6.1 | ℓ¹ plane, x = (0, 0), y = (1, 1), m = (1, 0), z = (0, 1) | d(z, m)² = 4; (1 + 1)/2 − 4/4 = 0; 4 ≤ 0 fails | the supplier's Check is the one cited |
| 4.1 definition against AAC26 | the class of SS/CAT0Geometry/RadialMetricAction.lean (AAC26 lines 17–27) | source: 0·x = 0, d(ax, ay) = a·d(x, y), d(ax, bx) = abs(a − b)·d(x, 0); pairing (r² + r² − d²)/2; box = 2·mid; README the same three axioms, norm, pairing | supported as written |

The rows of the earlier reviews for the statements the change does not touch stand as in the previous review, of `2b663c1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 6.3 | CATZeroSpaces §1.1 | main | yes | on a complete space, midpoints with the CN inequality give CAT(0) |
| 4.1, 5.1, 5.3, Scope | CATZeroSpaces §1.3 | main | yes | Reshetnyak; quadrilateral inequality; ultrametric spaces satisfy it (its Checks) |
| 2.1, 4.2, 4.3, 6.3, Scope | CATZeroSpaces §2.1 | main | yes | Busemann convexity in a CAT(0) pseudometric space |
| Conventions, 2.1, 5.3 | CATZeroSpaces §3.1 | main | yes | geodesically convex sets |
| 2.2, 5.2 | CATZeroSpaces §3.2 | main | yes | variance inequality for a minimiser on a geodesic space, no completeness |
| Conventions, 2.1, 2.2, 2.3, 4.3, 5.3 | CATZeroSpaces §3.3 | main | yes | nearest points, Pythagoras without completeness, the 1-Lipschitz remark |
| 2.2 | CATZeroSpaces §3.4 | main | yes | (Σ wᵢ)·d(b, b′) ≤ Σ wᵢ·d(xᵢ, x′ᵢ) for minimisers |
| 2.3 | CATZeroSpaces §4.1 | main | yes | unique circumcentre of a nonempty bounded set, complete CAT(0) metric space |
| 2.3 | CATZeroSpaces §4.2 | main | yes | fixed point for a bounded orbit, through the circumcentre |
| 6.1, Scope | CATZeroSpaces §6.1 | main | yes | binary L² product; convex subsets (remark); the ℓ¹ Check |
| 6.1 | LengthSpacesAndPointedLimitsDictionary §2.1 | open head, earlier in the merge order | yes | rescaled space, dilation of ratio c, complete exactly when X is |
| 8.2, 9.2, 10.2, 10.3 | ContinuousRankLatticesAndFiltrations §1.3 | open head, earlier in the merge order | yes | directed joins with val the supremum (b), completeness for rd (c) |
| 7.2 (Checks only) | ContinuousRankLatticesAndFiltrations §1.4(b) | open head | yes | measure algebras on `TauCeti.FiniteMeasuredSets` |
| 8.2, 10.3 | ContinuousRankLatticesAndFiltrations §3.1 | open head | yes | L² filtrations, conditions (1)–(6) |
| 8.1, 9.2, 10.1, 10.3 | ContinuousRankLatticesAndFiltrations §3.2 | open head | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 7.1, 7.2, 8.1 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | reparametrisation, dilation, truncation, discretisation |
| 8.2 | ContinuousRankLatticesAndFiltrations §3.4 | open head | yes | images under monotone maps with val′∘f = val, f(⊤) = ⊤ |
| 8.2, 9.1, 9.2 | ContinuousRankLatticesAndFiltrations §4.2 | open head | yes | existence and uniqueness of ν_(x,y); μ_x |
| 8.1, 9.1, 9.2, 10.3 | ContinuousRankLatticesAndFiltrations §4.3 | open head | yes | marginals (a), rel formula (c), slice measures (e), moments |
| 7.1, 7.2, 8.1, 10.1 | ContinuousRankLatticesAndFiltrations §4.4 | open head | yes | image measures under (φ, ψ); scaling case |
| 7.1, 7.2, 8.1, 8.2 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | d² = ∫ (s − t)² dν (b); d² = M(x,x) + M(y,y) − 2M(x,y) (c) |
| 7.2 | ContinuousRankLatticesAndFiltrations §5.3 | open head | yes | d is a metric |
| 7.2 | ContinuousRankLatticesAndFiltrations §6.2 | open head | yes | completeness |
| 7.2; 8.1 (Checks only) | ContinuousRankLatticesAndFiltrations §6.4 | open head | yes | density of finite-step filtrations (a) |
| 7.1, 9.1 | ContinuousRankLatticesAndFiltrations §7.1 | open head | yes | sup-convolution, μ_(x∗y) and ν_(x, x∗y) as image measures |
| 7.1; 9.2, 9.3 (Checks only) | ContinuousRankLatticesAndFiltrations §7.2 | open head | yes | laws (a)–(e), with M(x∗y, x∗y) and M(x, x∗y) |
| 9.2, 10.1, 10.3 | ContinuousRankLatticesAndFiltrations §8.1 | open head | yes | supermodularity (a), layer-cake (b), Hölder bound (c) |
| 7.1 | ContinuousRankLatticesAndFiltrations §8.3 | open head | yes | superadditivity for finite-step x, y and every z |
| 8.2 | ContinuousRankLatticesAndFiltrations §10.3 | open head | yes | Sub(ι) of a finite-mass system is a continuous rank lattice |
| 8.2 | ContinuousRankLatticesAndFiltrations §12.1 | open head | yes | rank-preserving morphisms and actions |
| 6.2 (Checks only) | ContinuousRankLatticesAndFiltrations §11.4 | open head | yes | ultraproducts for every ultrafilter, bounded total ranks |
| Scope, Downstream consumers | LatticeSystemsWithRealScalingAndPlaces 12.1 | open head, earlier in the merge order | yes | (a)–(d) there contain 3.1(a)–(c); its boundary paragraph claims it |
| Scope, Downstream consumers | LatticeSystemsWithRealScalingAndPlaces 2.2, 2.4 | open head | yes | L² points of a shift lattice are Hadamard; 2.4(b) identifies them with 𝔉(L) and d |

Overlap check: read LatticeSystemsWithRealScalingAndPlaces (open), ContinuousRankLatticesAndFiltrations (open), CATZeroSpaces (main) and ArithmeticTensorPricesPartII (open); shared: squared Busemann limits and the Hadamard property of 𝔉(L), owner LatticeSystemsWithRealScalingAndPlaces by both texts (its boundary paragraph and this README's Scope and ownership); the cone structure of 7.2(b), owner this roadmap by both texts; nothing else shared. No open pull request changes this folder, drops an id it cites, or adds an id it adds.

Dependency check output: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`.

Source independence: changed passages only: 4 passages (the ownership paragraph, the changed ownership item, the neighbour sentence on ArithmeticTensorPricesPartII, and the definition of 4.1, whose `*Needs:*` line changed) compared with 1 source (AAC26, the one file held) and with the boundary paragraph of LatticeSystemsWithRealScalingAndPlaces, none shared; largest share AAC26, 30 of 32 section locators, as in the earlier reviews; the arrangement was not compared again, since the change adds, removes and reorders no layer.

Research link: 6.2–6.3 extend Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4, the ultralimit lemmas behind their quasi-isometric rigidity theorems; 10.3 is a continuous Harder–Narasimhan filtration, compared in its Checks with Tau Ceti's Harder–Narasimhan series; 7.2 identifies 𝔉(L) for subspaces of Kⁿ with weighted flags. Rests on the README and KL97.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (CAT(0) geometry, modular lattices). Every headline is located in AAC26 (GitHub, AndrewVSutherland/alpoge-anon-claude, unrefereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers; its authors do not match the pull request's. By the README's own locator notes AAC26 lacks the uniqueness of the canonical filtration (10.3) and the general case of 7.3, derived here with no refereed source: the decision may not cover them. KL97, Publ. Math. IHÉS 86 (1997), is a comparison only.

- Source locators checked in this round: 1 (4.1, AAC26 SS/CAT0Geometry/RadialMetricAction.lean); the change touches no locator.
- Cross-roadmap citations resolved: 34 (10 sections of CATZeroSpaces on main; 20 of ContinuousRankLatticesAndFiltrations, 1 of LengthSpacesAndPointedLimitsDictionary and 3 of LatticeSystemsWithRealScalingAndPlaces at their open heads).
- Library declarations opened: 0 new; the change touches no Lean statement and no library name.
- The folder's change since `2b663c1` is 65 insertions and 64 deletions in the README; apart from the ownership paragraph, the changed ownership item and the neighbour sentence, every changed word is a section sign or "base" written out as the roadmap's name. The pull request changes no file outside the folder.
- The automatic checks all passed; the dependency check shows no problem.
- `Suggested.lean` elaborates at the pins: 19 `sorry` warnings and no other message; no `set_option`.
- Title and description read against the head: nothing the head contradicts; the two generated dependency blocks agree with the README's supplier contracts.

## Not verifiable

- The seeded sample's AAC26 locators other than that of 4.1: only SS/CAT0Geometry/RadialMetricAction.lean of AAC26 is held; the other files were not re-read in this incremental round, and the change touches none of those locators.
- The description's count of earlier review and red-team rounds is a statement about the process and was not checked.

Automatic checks set aside as false positives: the citation resolver lists `IsConeStructure.basedPairing_smul_smul`, `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite` and `IsConeStructure.exists_isFlatSet_of_compatible` as found nowhere, but all four are declared in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` inside the roadmap's namespace.

## Source issues

- none

## For the human reviewers

- Scope: every section's locator is AAC26, an unrefereed Lean repository (README, References). By the README's locator notes (lines 805, 1139, 1169) AAC26 lacks uniqueness in 10.3 and the general case of 7.3; no refereed source is cited for them.
- Licence: AAC26 is a public GitHub repository at commit 91ea0fd, recorded in the manifest as an author page; its licence is yours to read. `IsConeStructure` states the three axioms of the source's class in SS/CAT0Geometry/RadialMetricAction.lean under other names.
- Double statement: 3.1 and 7.2(a) remain stated both here and in LatticeSystemsWithRealScalingAndPlaces (its 12.1; its 2.2 via 2.4). Both READMEs now name that roadmap as owner (this README, Scope and ownership; its README, boundary paragraph); whether the second statement stays is yours to settle.
