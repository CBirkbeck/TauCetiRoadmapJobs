# Review of RestrictionToSynchronizedIntervals (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** Accepted, with no findings: recomputing every Check and route of Layer 0, the two supplier sections (CATZeroSpaces §3.5, GraphConnectivityAndFlows §4.5) and the Lean statements found no false statement, and the fifteen sampled targets say what their locators hold. The head is the one the previous review read, so its three small corrections and its format note stand unrepaired and are repeated here (C01–C03, N01); this round adds one small correction (an unused hypothesis in two Lean theorems) and one format note, none blocking. One licence question is left to the humans.

## C01 — The description says that everything the README names, other than roadmaps on main, is a consumer; HyperfiniteLengthCategories and its Parts II–VI are prerequisites that are neither on main nor in the merge-order block

A reader of the description concludes that the merge-order block lists everything this pull request waits for. Every layer rests on the six HyperfiniteLengthCategories roadmaps (the Dependencies of Layers 0–6, the Conventions, and the `PairLawCone` restatement of HyperfiniteLengthCategoriesPartVI §0.17). They precede this roadmap in the merge order, but they are on neither main nor an open pull request, so the sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is false for them. Raised in the previous review; the description is unchanged.

Suggested wording: "Besides the open pull requests in the merge order below, it rests on HyperfiniteLengthCategories and its Parts II–VI, which precede it in the merge order and are not yet on main or in a pull request; the other roadmaps the README names are consumers or comparisons."

## C02 — GraphConnectivityAndFlows §4.5 is also added, with another statement, by the open pull request of VerticalFluxReductionPartII (#9487)

At its head, #9487 adds "4.5 Tilted maximisers of a supermodular function; invariant minimisers" at the end of GraphConnectivityAndFlows Layer 4 (its README line 1171), and this pull request adds "4.5 Monotone minimizers" in the same place. The second to merge renumbers its addition and its citations; here those are 0.23(c) and the Layer 0 Dependencies (lines 167 and 192), the Comparison of 2.5 (line 311), Scope and ownership (line 660) and the supplier contracts. The two statements are different (this one is the parametrised exchange inequality; that one the linear tilt `w − θ·μ` with errors), so neither replaces the other. Raised in the previous review; unchanged.

## C03 — The `PairLawCone` docstring calls the weighted models `K^A` pair-law cones without saying that the action is the truncated one

An implementer who tests the structure on `A → K` with the action Lean infers finds it uninhabited for nonempty `A`. In any joint law, `rep_smul` at `t = −1` represents `(−1) • X` by `max(−1, 0)·f = 0`, `rep_const` represents `c 0` by `0`, and `le_iff` with `ae_of_forall` gives `(−1) • X = c 0` for every `X` (Suggested.lean, lines 88, 98, 100). With Mathlib's pointwise action that reads `−X = c 0` for all `X`, so `P` has one point. The docstring's claim (lines 124–126) is true for `t • f = max(t, 0)·f`, the action of HyperfiniteLengthCategoriesPartVI §0.17 and of the README's Conventions. One clause would settle it: "with the truncated action `t • f = max(t, 0)·f`". Raised in the previous review; unchanged.

## C04 — `IsStableUpdate.shift_eq` and `IsStableUpdate.owe_le` assume `IsWeights w`, which neither statement uses

The README's own route says so for the normalisation ("Of these laws only U(i ↦ c(b)) = c(b) uses Σ_i w_i = 1", line 147), and the sign of the weights is not used either: `d(X_i, shift(X_i, a_i)) = |a_i|·√m` is an equality, so `Σ w_i d(X_i, X″_i) = (E_w a)·√m` for `a ≥ 0` and any `w`; the trace identity is linear in `w`; and the owe bound is `tr Z₀ − tr U(Y) = Σ w_i owe(X_i, Y_i, a_i)` exactly, from monotonicity and the trace clause. Instance: `w = 0` and `U ≡ 0` is a stable update, and both conclusions hold (`0 = 0 + c(0)`; `0 ≤ 0`). So `hw` (Suggested.lean, lines 267 and 273) makes the two theorems weaker than what 0.22(a) proves. Dropping `(hw : IsWeights w)` from these two would state them as the route proves them; keeping it is harmless.

## N01 — The *Needs:* line of 0.23 (line 174) cites "CATZeroSpaces Layer 3" and "GraphConnectivityAndFlows Layer 4" and gives the section numbers in prose

Both sections exist in this pull request and the Layer 0 Dependencies paragraph already writes `CATZeroSpaces §3.5` and `GraphConnectivityAndFlows §4.5`; the same form on the *Needs:* line gives the exact edge, and "which this roadmap adds at the end of that layer" could go. Raised in the previous review; unchanged.

## N02 — GraphConnectivityAndFlows' `## Downstream consumers` gains no entry for this roadmap

The list names the roadmaps that use each section; 0.23(c) uses the new §4.5 and, through it, §4.1. One line there, in the list's form, would record it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.19(a) segments, Pythagoras, chain | one-point model X=0,Y=2,t=1/2,Z=−1; {1,2}, w=(1,2), X=(1,0), Y=(0,3); triple (0,2,1) | route: (1−t)t²+t(1−t)²−t(1−t)=0; 18+1=19=1+18; 4+1=5>1 | holds | none |
| 0.19(b) embeddings | reflection n=(1,1,−2) at (0,0,1); shift(·,1); x↦(x,x) | R=(2/3,2/3,−1/3), join gives (2/3,2/3,0); norm(f0)²=m; both d²=(x−y)², m=1 | each hypothesis needed; sum, join routes recomputed | none |
| 0.20 cone losses | L=\|x₁−x₂\| at (1,0),(0,1); φ-example at (3,0), a=1; owe(0,0,b), b≤0 | 0+0≤2; f(1,0)=1>0=f(3,0); max(b,0)·m=0; h(u,x)=max(u+b−x,0) submodular | holds | none |
| 0.21(c) best points (Lean `IsBest.*`) | w=(1/2,1/4,1/4), inputs (0,4,8),(0,4,12); soft threshold X=(1,−1), X′=(1,0); weights (1,1) | Y=3, Y′=4, d=1=E d; Y=(1/2,−1/2), value 3/8, gap 3/8+1/8=1/2; Y′=(1/2,1/2), d²=1/2≤1/2; Σw tr=2≠1 | holds; `IsWeights` needed | none |
| 0.22(a) stable updates (Lean `shift_eq`, `owe_le`) | a=(0,2), w=(1/2,1/2); w=0, U≡0 | mean shift 1, max variant 2; d²−(E a)²m≤0; 0=0+c(0), 0≤0 | holds; `hw` unused | C04 |
| 0.22(b) two points | τ=1/2, X=(0,2); τ=0 | S=1, fid=1/2; S=X₁, fid=0 | holds | none |
| 0.23(a)–(c) | soft-threshold pair; exchange inequality from L submodular + sorting; W=1 | (1/2,−1/2)⊓(1/2,1/2)=(1/2,−1/2) minimises G_X, join minimises G_X′ | holds | none |
| 1.1 clubs, guards | "I empty"; "x constant" on {1,2}, x=(0,1); library `Club`, `guard`, `bounded_large` | least club; constant on each piece, not on I; fields empty/pull/split match (a) | holds | none |
| 1.2 arena embeddings, isomorphisms | m(V)=0; library `Iso` fields | one point; embeds, legal_to/inv, rich_to/inv match (c) | holds | none |
| 2.4 losses | identity automorphism, a>0; library `Loss` | owe(X,X,min(a,0))=0; variant a·m≠0 at X=0; eight fields match | holds | none |
| 2.6 box stock, proximal point | weight-1 object: X_p=c(0), Y=c(3); X_p=c(3); library `minted_box_petit`, `zero_two` | 1/2≤9/2; 0→2 without box; library needs a_i≥0 as (a) says | holds | none |
| 3.7 full stock, repairs | D(⊥,⊤); s={0,1} | 0−0=0 with ⊥≠⊤; cuts ⊤, u(1), ⊥; `Compact` extends `FullStock` only | holds | none |
| 3.8 mass floor (example of Layer 3) | mesh(−b,b,1/v(G)); δ<0; one cell | supplier mesh (a,b,min(b−a,d/2),d): floor res min(2b,1/(2v(G))); δ·h≤0≤cross; D=δ·D | holds | none |
| 3.9 minted tuples, flags | library `Minted.tuples`, `minted_on`, `min_on_stock` | hypotheses testable I, D of level 0, petit⇒rich base; retract by slotRepair | statement = library | none |
| 3.10 box stock of views | library `project_round`, `exists_project_on`, `view_stock` | grain fine at 1/v(G), g-tiny from g<G; b=max(val a,0) | statement = library | none |
| 4.11 rolls on products (Check) | ℤ/p³, (ℤ/p³)², ℤ/p⊕ℤ/p² | dims 3−t, 2(3−t); 3,1,0 vs (B−1)m∈{2,0}; (3/2−t)⁺·2=3,1,0 | holds | none |
| 4.12 pocket scales, stations | v(G)=√(log H); log H=exp(v(G)); G=⊥ (v=2) | v³>log H; v=log log H infinite, exp(v)>vⁿ; library `Pocket`, `Solvent`, `Anchorage`, `Station` fields match | holds | none |
| 5.14 portal products, sub, quotient | library `prod`, `Matches.sup`, `exists_left`, `exists_right`, `subMap`, `quoMap` | U⊔U′=(fst+snd)(U×U′); dim U=dim inr⁻¹U+dim fst U; dim V=dim F⁻¹V−dim ker F | statement = library | none |
| 5.16 asks, outcomes, mesh sale | (a,b,c)=(3,1,2),(1,3,2); library `Ask`, `Outcome`, `meshSale` | 1≤2+0; 0 vs \|a−c\|=1; 18 and 15 fields match; (d) uses unit(z′)=1 | holds | none |
| 6.17 rendering contract | library `Luxury` | ∀ z not plain, scope r, ask a: r.L pocket → ∃ o ∀ p : PricePage, Anchorage (o.factory p) | statement = library | none |
| 6.18 albums | library `Album`; good-cut clause (5) | book on V(1), legal side, GoodCut, restrict(side,1)=cut at a; dim=mass·res x | statement = library | none |
| 2.6(c) proximal point (headline, not in Lean) | library `exists_prox_many`, `prox`, `map_prox` | minimise over stocked box a, clip: L(clip Z)≤L(Z), fid(clip Z)≤fid(Z) | route consistent | none |
| CATZeroSpaces §3.5 (added) | ℝ, L=0, w=(1/2,1/2), x=(0,2); w=(1,1), x′=(0,4); (0,1,3,2); d₁₂=0 | G(1)=1/2, both sides y²/2−y+1; 2·1≤2; 10≤10; ((1−η)/η)d₁₂²=d₁₂d₃₄ | holds; Lean elaborates | none |
| GraphConnectivityAndFlows §4.5 (added) | (x−θ)², −(x−θ)², 0 on {0<1}; θμ−w | 0≤2; 0>−2, minimisers 1,0; 1≰0; (θ′−θ)(μ(a⊔b)−μ(b))−defect≤0 | holds; cancellation needed | none |
| `PairLawCone` docstring | Mathlib action on A→K, t=−1 | (−1)•X=c 0 for all X: one point | needs truncated action | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | CATZeroSpaces Layer 3 (§3.5) | yes, added here | yes | gap, distance 0 of two minimisers, W·d(b,b′) bound |
| 0.23 | GraphConnectivityAndFlows Layer 4 (§4.5) | yes, added here | yes | exchange hypothesis; uniqueness clause |
| 3.8 | ExtractionOfGaussianFlags §3.10 | yes (open head) | yes | cells, mass (a); cross over cells (b); meshes (d) |
| 3.9 | ExtractionOfGaussianFlags §3.10 | yes | yes | steps (b), rounding (c) |
| 3.10 | ExtractionOfGaussianFlags §3.10 | yes | yes | fine at d and the shift bounds (c); mesh(a,b,d) (d) |
| 4.11 | RestrictionSpacesOfStations §§2.8 and 2.9 | yes (open head) | yes | Galois connection (c), maps commute (e); Free(U,B,m) |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4 and 3.16 | yes (open head) | yes | chassis, height, red₂; factory (a) |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | grid action (c) |
| 5.15 | RestrictionSpacesOfStations §§1.7 and 2.8 | yes | yes | u<r<h<G≤sharp, fitting (d); rolls |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 5.19 | yes | yes | every listed operation occurs in §2.7; onDouble in §5.19 |
| 5.16 | GlobalAndLocalRegisters §4.12 | yes (open head) | yes | cold compiler's A (d), pairing (f) |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.13 and 3.16 | yes | yes | wide; den; MM, PricePage (c); Pages, factory (a) |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10 and 2.11 | yes | yes | grid matrices; quotes; restrict; GoodCut, Total, Bounded, limit, MeshSale |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | PricePage for plain plates (c) |
| 6.18 | ExtractionOfGaussianFlags §§2.6 and 2.9 | yes | yes | temperatures, lanes; concerts and books (b) |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10 and 2.11 | yes | yes | restrict, mass; GoodCut (a)(5) |
| Layer 0 (Dependencies) | HyperfiniteLengthCategoriesPartVI §§0.17–0.20 | accepted design on the board | yes | joint law (i)–(iii); 0.18(a)–(d); four-point (b), CAT(0) (d), sorting (e); owe rules 0.20(a) |
| Layers 1–6 (Dependencies) | HyperfiniteLengthCategories and Parts II–VI | accepted designs on the board | ids exist; PartII §1.2, PartVI §§1.1–1.3 read | see Not verifiable |
| GraphConnectivityAndFlows §4.5 | §4.1 | yes, on main | yes | sublattice of minimisers |

- Source locators checked: the 15 sampled targets; 22 OAI26lib files opened (Flags/{Tariff, Iso, Loss, Prox, ViewCompact, GridCompact}, Rich/{Club, Plots, Gates, Box, TupleMint, Stock, Round}, HX/Compact, NSA/Pocket, Rectangle/{Solvent, Port}, Low/{Twin, Frames, Result}, Desk/{Album, Luxury}); OAI26BSD Definitions 3.58, 3.59, 3.63, 3.64, 3.69, 3.71 and §3.6.2.5 at printed pp. 74–75, 81, 87, 91–92 (running heads read; OAI26BSD lines 3643, 3649, 3957, 4263, 4283, 4510, 4561).
- Library declarations opened at the pins: Tau Ceti `TauCeti.IsSubmodular`, `IsSubmodular.isMinOn_sup_inf`, `IsSubmodular.isSublattice_minimizers` (Order/Lattice/Submodular.lean), `moreauYosidaResolvent` (MoreauYosida/Basic.lean), `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `subsingleton_moreauYosidaResolvent` (MoreauYosida/Convex.lean); Mathlib `le_of_forall_one_lt_le_mul` with its additive form (ExistsOfLE.lean), `Convexity.StdSimplex` (ConvexSpace/Defs.lean), `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (MazurUlam.lean).
- Cross-roadmap citations resolved: the 19 rows above; on main CATZeroSpaces §§1.3, 3.2, 3.4, GraphConnectivityAndFlows §4.1, FirstOrderOptimization §3.2; the homonyms InterpolationAtRetainedPlacesPartIII §4.17 and PartIV §5.23, RestrictionSpacesOfStationsPartVI §2.11, ExtractionOfGaussianFlagsPartII §5.19, VerticalFluxReductionPartII §4.12, each at its open head.
- Automatic checks: every check passed at this head. Rerun here: the dependency check prints "depcheck: 173 roadmaps, 1009 edges, 0 problem(s)"; the section check prints "sections: 0 finding(s)". No gap token in the README or the two additions.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems); CATZeroSpaces' `Suggested.lean` elaborates with its two new theorems. One-tactic probe (`rfl`, `exact?`, `simp_all` with the definitions unfolded) closed none of the 8. `#check @` of the declarations: every theorem carries its tariff or stable-update hypothesis and `IsWeights w` explicitly; no binder lost.
- Previous review at this same head: no findings; its C01, C02, C03 and N01 are not repaired (no change in the folder or the description) and are repeated above.
- Filed text: 18 sections compared, with the additions A1 and A2 of its §5 (board issue 42327); departures: none. Carried as corrected after earlier rounds: the route of A1(ii) (first red-team round, F01; the derivation of Reshetnyak's inequality inside CATZeroSpaces §3.5 was recomputed) and the petit clause of §6(a) (the package review's C02; the library's `minted_box_petit` requires a_i ≥ 0). Renamings (Pin = {1, 2, 3}, δ, resX, proj) are declared in the Conventions. Layer 0 goes beyond the filed text and is true.
- Downstream use and overlap: below.

Downstream use: rendering contract 6.17 (filed Scope; Parts II and VIII), 9 clauses: plates not plain → RestrictionSpacesOfStationsPartII §§1.4, 2.7; parameters → RestrictionSpacesOfStations §1.7; scope → 5.15(a); ask → 5.16(a); pocket scale → 4.12(a); outcome → 5.16(b); PricePage → RestrictionSpacesOfStationsPartII §3.13(c); factory → 5.16(c); anchorage → 4.12(b)–(c). Not statable at the pins; the docstring's reason holds.

Downstream use: proximal point 2.6(c) (Summary headline), 8 clauses: arena, object → HyperfiniteLengthCategoriesPartVI §1.1; box stock → 2.6(a); loss → 2.4; weights → 2.3; inputs → Pt(V); best → 2.5(b); stable update → 2.5(c); legality → HyperfiniteLengthCategories §§4.9–4.11. Not statable at the pins; no roadmap on main declares arenas.

Downstream use: best points 0.21(c), in Lean, 7 clauses: cone → `PairLawCone`; weights → `IsWeights`; fidelity → `PairLawCone.fid`; tariff → `PairLawCone.IsTariff`; best → `PairLawCone.IsBest`; d, tr → `PairLawCone.dist`, `PairLawCone.tr`; order → the `Lattice P` instance. Stated, elaborated, and equal to the README's statement.

Overlap check: read RestrictionToSynchronizedIntervalsPartV, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, VerticalFluxReductionPartII, RestrictionSpacesOfStationsPartIII (no roadmap on main, and none by results, is listed as close); shared: the id §4.5 of GraphConnectivityAndFlows Layer 4, added by this pull request and by VerticalFluxReductionPartII's with different statements (C02); cells, meshes and books are ExtractionOfGaussianFlags'; grid actions and good cuts RestrictionSpacesOfStationsPartIII's; the rendering contract, stations and portals are owned here. The pair-law cone is HyperfiniteLengthCategoriesPartVI's, whose accepted design also plans the structures in its own Lean file under its own namespace; this README says so and keeps that owner.

Source independence: 12 passages compared with 2 sources (OAI26BSD, OAI26lib), none shared beyond technical terms (longest common run 7 words, at OAI26BSD lines 3649 and 4292); largest share OAI26lib, 37 distinct files of about 59 locators; contents compared with the OAI26lib folder layout: independent (Layers 1–4 each draw on three or more folders; Layers 5–6 follow one folder each in the order the *Needs:* lines of 5.14–5.16 and 6.17 force).

Research link: Layers 1–6 restate the vocabulary and the rendering-contract hypothesis of the OpenAI argument for the rank equality (OAI26BSD, 2026, Theorem 3.75, Definitions 3.58–3.79; OAI26lib `Luxury`); Layer 0 and CATZeroSpaces §3.5 are ordered-field forms of barycentres and proximal maps in CAT(0) spaces (CATZeroSpaces §§3.2, 3.4, after Sturm). Rests on the README and OAI26BSD.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics and importance and fit for the headlines carried by openai/math lean/OAI/NumberTheory (Tariff, Prox, ViewCompact, Luxury, read at commit 25d68c0). Field: mathematics (metric geometry over ordered fields, nonstandard analysis). Personal: passes; sources are OpenAI's, the author CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II–VI are on neither main nor an open pull request: their cited ids and clauses were read in the accepted designs on the board, whose packages may still number units differently.
- Whether the term `luxury` (OAI26lib EllipticRank/Desk/Premium.lean) is closed down to the axioms: that file was not opened or built; the status of 6.17 is as filed.
- OAI26lib RankCircuits/Flags/Arena.lean (the library's joint law) was not read this round; `JointLaw` was compared with HyperfiniteLengthCategoriesPartVI §0.17 instead, clause by clause.

## Source issues

- none

## For the human reviewers

- Licence. Suggested.lean's `IsTariff`, `IsBest`, `IsStableUpdate` follow openai/math RankCircuits/Flags/Tariff.lean (`Tariff`, `Best`, `Stable`) field by field, over a general field. The filed text reports the repository's licence as Apache-2.0.
