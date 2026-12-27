# Review of RestrictionToSynchronizedIntervals (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The adversarial pass found no false statement in the Layer 0 headlines (best points of a tariff in a pair-law cone, stable updates), in their Lean restatement, or in the supplier sections CATZeroSpaces §3.5 and GraphConnectivityAndFlows §4.5, and every sampled locator says what the README attributes to it. Three small corrections (the description's dependency sentence, the id §4.5 that another open pull request also adds, the `PairLawCone` docstring's weighted-model claim) and one format note, none blocking. One licence question is left to the humans, about Lean structures modelled on the openai/math library.

## C01 — The description says that every roadmap the README names, other than those on main, is a consumer; the six HyperfiniteLengthCategories roadmaps are prerequisites that are neither on main nor in a pull request

A reader of the description would conclude that the merge-order block lists everything this roadmap must wait for. In fact every layer rests on HyperfiniteLengthCategories and its Parts II–VI: the Dependencies of Layers 0–6, the Conventions, and the `PairLawCone` restatement of HyperfiniteLengthCategoriesPartVI §0.17. These six roadmaps come earlier in the merge order, but at present they exist only as accepted designs on the board. The sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is therefore false for them. The Validation line ends by saying that the diff changes no file outside the roadmap folder. That claim needs a qualifier, because a reader relies on it to know whether other roadmaps are touched: the pull request changes three files outside the roadmap folder, namely the CATZeroSpaces and GraphConnectivityAndFlows supplier additions that the previous paragraph describes.

Suggested wording: "Besides the open pull requests in the merge order below, it rests on HyperfiniteLengthCategories and its Parts II–VI, which precede it in the merge order and are not yet on main or in a pull request; the other roadmaps the README names are consumers or comparisons." For the Validation line: "outside the roadmap folder and its two supplier additions, the diff has 0 paths".

## C02 — GraphConnectivityAndFlows §4.5 is also added, with a different statement, by the open pull request of VerticalFluxReductionPartII (#9487)

At its head, #9487 adds "4.5 Tilted maximisers of a supermodular function; invariant minimisers" at the end of GraphConnectivityAndFlows Layer 4. This pull request adds "4.5 Monotone minimizers" in the same place. Whichever merges second renumbers its addition and its citations. For this roadmap those citations are in 0.23(c) and its *Needs:* line (README lines 167 and 174), the Layer 0 Dependencies (line 192), the Comparison of 2.5 (line 311), Scope and ownership (line 660) and the supplier contracts (`### From TauCetiRoadmap.GraphConnectivityAndFlows`).

## C03 — The `PairLawCone` docstring calls the weighted models `K^A` pair-law cones, but in Lean that needs the truncated action, not Mathlib's pointwise action on `A → K`

An implementer who tests the structure on `A → K` with the instances Lean infers will find it uninhabited for nonempty `A`. Here is why, in `Suggested.lean` at lines 125–126. In any joint law, `rep_smul` at `t = −1` represents `(−1) • X` by `0 · x`, and `rep_const` represents `c 0` by `0`. So `le_iff` gives `(−1) • X = c 0` for every `X`. With Mathlib's `SMul K (A → K)`, `(−1) • X = −X`, so every `X` equals `−c 0`. The statement is true for the action `t • f = max(t, 0) · f` of HyperfiniteLengthCategoriesPartVI §0.17, which the README's Conventions ("Truncated scalars") use. One clause in the docstring would fix it, for example "with the truncated action `t • f = max(t, 0) · f` (a type synonym of `A → K`)".

## N01 — The *Needs:* line of 0.23 (line 174) cites "CATZeroSpaces Layer 3" and "GraphConnectivityAndFlows Layer 4" with the section numbers in prose; `CATZeroSpaces §3.5` and `GraphConnectivityAndFlows §4.5` would give the exact edges

Both sections now exist in this pull request, and the Layer 0 Dependencies paragraph already cites them that way. The phrase "which this roadmap adds at the end of that layer" is design-stage wording that could go.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.19(a) segment uniqueness, Pythagoras, chain | one-point model X=0, Y=2, t=1/2, Z=−1; model {1,2}, w=(1,2), X=(1,0), Y=(0,3); triple (0,2,1) | seg=1; d(X,Z)=1≤1, d(Y,Z)=3>1; 18+1=19=1+18; 4+1=5>1 | holds; both bounds and the order needed | none |
| 0.19(b) embeddings | reflection R(x)=x−(⟨x,n⟩/3)n, n=(1,1,−2), weights 1; shift(·,1); x↦(x,x) | R(0,0,1)=(2/3,2/3,−1/3), not ≥0, not a lattice map; norm(f0)²=m; distances (x−y)² both sides, m=1 | monotone/constant clauses needed; not onto allowed | none |
| 0.21(c) gap, unique, trace, contraction, order (Lean `IsBest.*`) | one-point, w=(1/2,1/4,1/4), inputs (0,4,8) and (0,4,12); {1,2} w=(1/2,1/2), L=\|x₁−x₂\|/4, X₁=(1,−1), X′₁=(1,0) | Y=3, tr 3; Y′=4, d=1=E d; Y=(1/2,−1/2) value 3/8, gap at 0: 1/2=1/2; Y′=(1/2,1/2)≥Y, d²=1/2≤1/2 | holds; route checked step by step from CAT(0), four-point, sorting | none |
| 0.21 normalisation; m=0 | weights (1,1), inputs (0,2); weight 0 cone | minimiser 1, Σw tr X=2≠1; P one point (§0.18(f)) | `IsWeights` needed; degenerate trivial | none |
| 0.22(a) stable updates (Lean `shift_eq`, `owe_le`, `isStableUpdate_of_isBest`) | averaging update, a=(0,2), w=(1/2,1/2); route d(shift(UX,Ea),UX″)²=d²−(Ea)²m | U(shift)=UX+1, variant max gives 2; d²≤(Ea)²m gives 0 | holds | none |
| 0.22(b) two-point barycentre | τ=1/2, one-point, X=(0,2); τ=0 | S=1, fid=(1/4)·4/2=1/2; S=X₁, fid=0 | holds | none |
| 0.23(a)–(c) | soft-threshold example; GCF §4.5 hypothesis from L submodular + sorting | (1/2,−1/2)⊓(1/2,1/2)=(1/2,−1/2) minimises G_X; join minimises G_X′ | holds; W=1 in CATZeroSpaces §3.5 | none |
| 1.2 arena embeddings, isomorphisms | m(V)=0; library `Iso` fields | Pt(V) one point (HLC VI §2.5(f)); fields embeds, legal_to/inv, rich_to/inv at level 3 match (c) | holds | none |
| 2.3 three-point weights | w=(ε,1−ε,0), ε g-tiny; two(1/2), unary | res weights (0,1,0): E_w f=f(2), avg differs by g-tiny; E=(f₁+f₂)/2; f(1) | =ₐ not =, as stated | none |
| 2.4 losses | identity automorphism, a>0; L=\|x₁−x₂\|/4 | owe(X,X,min(a,0))=0; variant owe(X,X,a)=a·m≠0 at X=0; clip((3,0),1)=(1,0): 1/4≤3/4 | holds | none |
| 2.5 arena tariffs, best points | ι=Pin, weights res(w.p); two(t) | (1−res t, res t, 0), sum 1; fid(unary)=d(Y,X₁)²/2 | reading of 0.21–0.22 valid | none |
| 2.6 box stock, proximal point | weight-1 object, X_p=c(0), Y=c(3); X_p=c(3); library `minted_box_petit` | fid 1/2≤9/2; 0→2 without box; library requires a_i≥0, as (a) says | holds | none |
| 3.8 cut bounds | s={0,1}, mass 1=δ; (c) at a=1/2, b=1 and a=0; δ<0 | over=D(U,U′)=δ·D; (1/2)D≤D; D(X₁,⊤)=0; δ·h≤0≤cross | holds; sign of δ free (library agrees) | none |
| 3.9 minting tuples and flags | library `Minted.tuples`, `minted_on`, `min_on_stock` hypotheses | D: lowest level, testable; base petit⇒rich at level 3; penalty-like on flags | statement = library hypotheses | none |
| 4.11 rolls on products | ℤ/p³, (ℤ/p³)²; ℤ/p⊕ℤ/p² | dims 3−t, 2(3−t); 3,1,0: natural B gives 2 or 0≠1; B=3/2, m=2 fits integer times | holds; equal lengths needed | none |
| 5.13 tunes and portals | unit=2, x=res 4, y=res 2 | val(x/2)=2=val y: Span; 4−2 not v(L)-tiny: no Fix | Span≠Fix, as stated | none |
| 5.15 scopes, renders | drop(L), L=G; fitting of RSS §1.7(d) | u<r<h<L≤G≤sharp kept; fitting uses u, kit, field, primes only | drop(L) is station parameters | none |
| 5.16 asks, outcomes, mesh sale | (a,b,c)=(3,1,2); library `Ask`, `Outcome`, `meshSale` | 1≤2+0; fields match (a)–(c); (d) proved in library from unit(z′)=1 | holds | none |
| 6.17 rendering contract | library `Luxury`; outcome without PricePage | ∀z (not plain), r, a: pocket L ⇒ ∃o ∀p:PricePage, anchorage; vacuous without PricePage | statement = library | none |
| 6.18 albums | library `Album`; good-cut (5) at x=2 | book on V(1), legal sides, GoodCut, restrict(side,1)=cut at a; dim=2·mass | holds | none |
| 3.10(c) box stock of views | mesh(−b′,b′,1/v(G)) | widths ≤1/v(G), g-tiny as g<G; mass floor res(min(2b′,1/(2v(G)))) | route consistent | none |
| CATZeroSpaces §3.5 (added) | ℝ, L=0, w=(1/2,1/2), x=(0,2); w=(1,1), x′=(0,4); (a₁..a₄)=(0,1,3,2); W=0 | b=1, G=1/2, gap an identity ((y−1)²+1)/2; 2·1≤2; 10≤10; ((1−η)/η)d₁₂²=d₁₂d₃₄ | holds; Reshetnyak derivation checked | none |
| GraphConnectivityAndFlows §4.5 (added) | f=(x−θ)², −(x−θ)², 0 on {0<1}; θμ−w | 0≤2, minimisers 0,1; 0>−2, minimisers 1,0; 1≰0; difference (θ′−θ)(μ(a⊔b)−μ(b))−defect≤0 | holds; uniqueness needed | none |
| `PairLawCone` docstring (C03) | Mathlib SMul on A→K, t=−1 | rep_smul, rep_const, le_iff force (−1)•X=c 0 for all X, so one point | needs truncated action | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | CATZeroSpaces §3.5 | yes, added here | yes | gap, two minimisers, Lipschitz bound; W=1 |
| 0.23 | GraphConnectivityAndFlows §4.5 | yes, added here | yes | exchange inequality, uniqueness clause |
| 3.8 | ExtractionOfGaussianFlags §3.10 | yes (head of #9330) | yes | cells, mass (a), cross formula (b), meshes (d) |
| 3.9 | ExtractionOfGaussianFlags §3.10 | yes | yes | steps (b), rounding (c) |
| 3.10 | ExtractionOfGaussianFlags §3.10 | yes | yes | fine at d and round bounds (c), mesh(a,b,d) (d) |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | yes (head of #9131) | yes | Galois connection (c), maps commute (e), Free(U,B,m) |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16 | yes (head of #9230) | yes | chassis, height, red₂; factory (a) |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of #9112) | yes | grid action (c) |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8 | yes | yes | settings and fitting (c), (d); rolls |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | yes | yes | every listed printed operation occurs in §2.7; onDouble (b) |
| 5.16 | GlobalAndLocalRegisters §4.12 | yes (head of #9167) | yes | cold compiler A (d), compiler pairing (f) |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.13, 3.16 | yes | yes | wide; MM, PricePage (c); Pages, factory (a) |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | yes | yes | bought at c (b), quote sheet (d), restrict, GoodCut, Total, Bounded, MeshSale |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | PricePage (c), for plain plates |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9 | yes | yes | temperatures, lanes; concerts, books (b) |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | yes | yes | restrict(U,1), mass; GoodCut (a)(5) |
| Layer 0 (Dependencies) | HyperfiniteLengthCategoriesPartVI §§0.17–0.20 | accepted board design | yes | (J),(A),(S),(O); four-point (b), CAT(0) (d), sorting (e); owe bound 0.20(a) |
| Layers 1–6 (Dependencies) | HyperfiniteLengthCategories and Parts II–VI, ids per Dependencies | accepted board designs | every id exists; sampled clauses yes | PartVI §§1.2(a), 1.3(d), 2.5(d)–(f), 3.9(a)–(c) read |
| GraphConnectivityAndFlows §4.5 | §4.1 | yes, on main | yes | sublattice of minimisers |

- Source locators checked: the 15 sampled targets. OAI26lib files opened: Flags/{Iso, Tariff, Prox, Loss, Extract, Arena}, Rich/{Box, TupleMint, Stock, Round}, Dynamo/Weights, HX/{RollPi, BarProduct}, Low/{Tune, Portal, Frames, Render, Result}, Desk/{Album, Luxury}. OAI26BSD: Definitions 3.58, 3.59, 3.63, 3.64, 3.74, 3.76–3.78, Theorem 3.75 and §3.6.2.5, at printed pp. 74–75, 81, 87 and 95–98 (running heads read).
- Library declarations opened at the pins: Tau Ceti `TauCeti.IsSubmodular`, `IsSubmodular.isMinOn_sup_inf` and `isSublattice_minimizers` (Order/Lattice/Submodular.lean); `moreauYosidaResolvent` (MoreauYosida/Basic.lean); `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `subsingleton_moreauYosidaResolvent` (MoreauYosida/Convex.lean). Mathlib `le_of_forall_one_lt_le_mul` with its additive `le_of_forall_pos_le_add` (ExistsOfLE.lean), `Convexity.StdSimplex` (ConvexSpace/Defs.lean), `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (MazurUlam.lean), and the deprecated `stdSimplex` (Analysis/Convex/StdSimplex.lean; not a reason to drop `IsWeights`).
- Cross-roadmap citations resolved:
  - Supplier sections, at the heads of #9330, #9131, #9230, #9112 and #9167: ExtractionOfGaussianFlags §§2.6, 2.9, 3.10; RestrictionSpacesOfStations §§1.7, 2.8, 2.9; RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7, 3.13, 3.16, 5.19; RestrictionSpacesOfStationsPartIII §§2.7, 2.9–2.11; GlobalAndLocalRegisters §§1.2, 4.12.
  - On main: CATZeroSpaces §§3.2, 3.4; GraphConnectivityAndFlows §4.1; FirstOrderOptimization §3.2.
  - HyperfiniteLengthCategories family: every cited id, against the accepted designs on the board.
  - Homonyms and comparisons: InterpolationAtRetainedPlacesPartIII §4.17 and PartIV §5.23, RestrictionSpacesOfStationsPartVI §2.11, ExtractionOfGaussianFlagsPartII §5.19, VerticalFluxReductionPartII §4.12.
  - Consumers: Parts III and V of this family cite §4.12(a) and §6.17, both of which exist here.
- Automatic checks: every check passed at this head. The dependency check, rerun here, reports "172 roadmaps, 1000 edges, 0 problem(s)". The section check, rerun, reports "0 finding(s)". There is no gap token in the README or the additions.
- Elaboration:
  - `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems), and so does CATZeroSpaces' `Suggested.lean` (2 new theorems).
  - The one-tactic probe (`rfl`, `simp_all` with the definitions unfolded) closed none of the 8 theorems.
  - `#check @` of all 21 declarations: every theorem carries `C.IsTariff rate` or `C.IsStableUpdate w U`, `IsWeights w` and its best-point hypotheses explicitly. No binder is lost.
  - Context: the section `variable`s are K, P and their instances only.
- Filed text: 18 sections compared, with the additions A1 and A2 of its §5 (board issue 42327); departures: none. Two statements are carried as corrected after earlier rounds: the route of A1(ii) (the first red-team round's finding F01) and the petit clause of §6(a) (the package review's C02). Both corrections are borne out: the route is now self-contained, and the library's `minted_box_petit` requires a_i ≥ 0. Layer 0 (0.19–0.23) goes beyond the filed text; it is true and sourced to the library's statements read over K.

Downstream use: rendering contract 6.17 (filed Scope; Parts II and VIII), 9 clauses: plates not plain → RestrictionSpacesOfStationsPartII §§1.4(b), 2.7; parameters → RestrictionSpacesOfStations §1.7; scope L → 5.15(a); ask → 5.16(a); pocket L → 4.12(a); outcome → 5.16(b); PricePage → RestrictionSpacesOfStationsPartII §3.13(c); factory → 5.16(c), RestrictionSpacesOfStationsPartII §3.16(a); anchorage → 4.12(b)–(c).

Downstream use: proximal point 2.6(c) (Summary headline; cold categories of stations, Layer 4 Examples), 8 clauses: arena and object → HyperfiniteLengthCategoriesPartVI §1.1; box stock → 2.6(a), HyperfiniteLengthCategoriesPartV §3.13(a); loss → 2.4; weights → 2.3; inputs Pin → Pt(V) → HyperfiniteLengthCategoriesPartVI §1.1; best → 2.5(b); stable update → 2.5(c); legality → HyperfiniteLengthCategories §§4.9–4.11. Not statable at the pins; the docstring's reason holds, since no roadmap on main declares arenas.

Downstream use: best points 0.21(c), in Lean, 7 clauses: pair-law cone → `PairLawCone` (HyperfiniteLengthCategoriesPartVI §0.17); weights → `IsWeights`; fidelity → `PairLawCone.fid`; tariff → `PairLawCone.IsTariff`; best → `PairLawCone.IsBest`; d and tr → `PairLawCone.dist`, `PairLawCone.tr`; order → the `Lattice P` instance. All are stated, elaborated and agree with the README.

Overlap check:
- Read RestrictionToSynchronizedIntervalsPartV, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, VerticalFluxReductionPartII and RestrictionSpacesOfStationsPartIII. No roadmap on main, and none by results, is close.
- Shared: id §4.5 of GraphConnectivityAndFlows Layer 4, which this pull request and VerticalFluxReductionPartII's both add, with different statements (C02).
- Cited here, owned elsewhere: cells, meshes and books (ExtractionOfGaussianFlags); grid actions and good cuts (RestrictionSpacesOfStationsPartIII).
- Owned here: the rendering contract, which Part V cites.
- HyperfiniteLengthCategoriesPartVI's accepted design plans Reshetnyak's inequality over an ordered field as a CATZeroSpaces Layer 1 section. CATZeroSpaces §3.5 proves that inequality only inside its route and states nothing of it.
- Ownership by object: pocket scale, anchorage, rendering contract, pair-law cone, box stock, monotone minimiser, penalised barycentre and stable update have no other owner among the open pull requests or on main.

Source independence: 13 passages compared with 2 sources (OAI26BSD, OAI26lib).
- Wording: nothing shared beyond technical terms. The longest common run is 7 words, the hypothesis of Definition 3.59 ("an internal probability law on a list of"; OAI26BSD line 3649).
- Locators: OAI26lib has the largest share, 40 of about 60.
- Contents, compared with the OAI26lib folder layout and OAI26BSD §§3.6–3.7: independent. Each layer draws on several folders, and the order of Layers 5–6 (portals, renders, asks, the contract) is forced by the *Needs:* lines.

Research link: Layers 1–6 restate the vocabulary and the rendering-contract hypothesis of the OpenAI argument for the rank equality of BSD (OAI26BSD, 2026, Theorem 3.75 and Definitions 3.58–3.79; OAI26lib `Luxury`). Layer 0 and CATZeroSpaces §3.5 are ordered-field forms of proximal maps and barycentres in CAT(0) spaces (CATZeroSpaces §§3.2, 3.4). Rests on the README and OAI26BSD.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics and of importance and fit for the headlines and notions carried by openai/math lean/OAI/NumberTheory (Tariff, Prox, ViewCompact, Luxury). Field: mathematics (metric geometry over ordered fields, nonstandard analysis). Personal: passes on its own; the sources are by OpenAI and the author is CBirkbeck, no match.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II–VI are on neither main nor an open pull request; their cited ids and clauses were checked against the accepted designs on the board, and those designs' packages may still number units differently.
- Whether the term `luxury` (OAI26lib EllipticRank/Desk/Premium.lean) is closed down to the axioms: that file and its imports were not opened or built. The status of 6.17 is as filed.

## Source issues

- none

## For the human reviewers

- Licence. Suggested.lean's `JointLaw` follows openai/math RankCircuits/Flags/Arena.lean `Arena.Joint` field by field (seven field names identical); `IsTariff`, `IsBest`, `IsStableUpdate` follow Flags/Tariff.lean. The filed text reports the licence as Apache-2.0.
