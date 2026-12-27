Verdict: design
Name: HeightBoundedTensorPrices
Base: none
Owner: none

## Scope

HeightBoundedTensorPrices opens a new family of roadmaps. The family restates the source collection's second Lean form of the arithmetic tensor product formula (OAI26RHE Theorem 3.5), the one in the collection's folder BSD/RADCOM/C02/TPM. It lives on the space Gr(E) = E ×₂ (ℓ² product of seven tripods). It is not the route of the ArithmeticTensorProductFormula family (Parts I–X). That family reaches thermal families of regular probability measures on compact spaces of prices on a Euclidean space (ArithmeticTensorProductFormulaPartIX §3, (BAP)) and modular prices of the star scene (ArithmeticTensorProductFormulaPartX). This family builds on both and defines objects of its own:
- primers, panels, boards, samples, clouds and tables;
- the height condition on splittings, with its five steps;
- quotes, laws and skies;
- pages, almanacs and tills.

ArithmeticTensorProductFormulaPartX 4.4(b) says explicitly that the collection's height condition on splittings (the TPM folder) is another notion, which it does not plan. This part is Part I. It owns:

- **Layer 1 (filed §§1–2), means and boards.**
  - §1: typical points of a family of means along an ultrafilter. Controlled functions converge along typical points, the mean limit is bounded by the typical limits, and the limit means disintegrate over the typical points.
  - §2(a)–(f): flavours and their gears, decks, primers, panels, boards, samples, clouds and tables.
  - §2(g): the board statement, the table statement and their conjunction, stated as propositions and asserted nowhere in this part.
  - §2(h): the laws of gears, masses, panels and tariffs.
  - The comparison with OAI26RHE Theorem 3.5, difference by difference.
- **Layer 2 (filed §§3–4), the height condition, cold prices and their limits.**
  - §3: cone maps and charts, Gr(E), postage, splittings, offers, teams and Balance, the height condition, exact cold prices, readiness, quotes, laws, skies (symmetric, tight).
  - §3(g): the five steps (S1)–(S5), stated as propositions.
  - §3(h): the calculus of charts, transport and balance.
  - §3(i): the seed (S1), proved from (BAP).
  - §4: bearings and bounds for crude prices, panels and quotes; the radius bound and joint convexity of cold prices, with extrapolation, parallels, translation invariance on Gr(E) and the radial laws; limits of crude prices along any nontrivial filter, of quotes and of cold prices; limits of skies; the tangent price at the origin; cold quotes.
- **Layer 3 (filed §5), pages and almanacs.** Placed-tensor classes Pl_K(S), pages Pg(S), almanacs, the almanac statement §5(d) (stated, not asserted), and tills.

It does not own the following.
- Anything of HeightBoundedTensorPricesPartII, PartIII or PartIV. These are filed separately as TARGET-HeightBoundedTensorPricesPartII, PartIII and PartIV. They cite this part by the filed §k(x) labels.
  - Part II: scaled spectral prices, widths on convex sets, the sign inequality of a cube, the capacity of a tile.
  - Part III: growth by a tripod, (S2), and the proof of the almanac statement.
  - Part IV: (S3)–(S5).
- The last part, not yet filed, which proves the board and table statements.
- The objects of its suppliers:
  - layouts and crude prices: ArithmeticTensorProductFormulaPartII Layer 3;
  - tariffs and prices at a tariff: ArithmeticTensorProductFormula Layer 2;
  - thermal families and (BAP): ArithmeticTensorProductFormulaPartIII Layer 1 and ArithmeticTensorProductFormulaPartIX Layer 3;
  - scenes: PressureLawsAndTaggedPackets §1.1;
  - sites, steps, tripods and tripods data: ArithmeticTensorProductFormulaPartX;
  - means, states, representatives, menus and formulas: PressureLawsAndTaggedPacketsPartII;
  - joint convexity and tangent prices: ArithmeticTensorPricesPartII §§1.1–1.3;
  - placed tensors: SpectralPointsOfPlacedTensors §§1.1–1.4.

**Numbering for the design.** Siblings cite this part as "Part I §n(x)": §2(g), §3(g), §3(i), §5(d) and so on. Keep the filed section number as the minor id, as PressureLawsAndTaggedPacketsPartII and LocalDifferentsThroughEmbeddings do:
- Layer 1 = 1.1 (§1), 1.2 (§2);
- Layer 2 = 2.3 (§3), 2.4 (§4);
- Layer 3 = 3.5 (§5).

Keep every clause letter, and state in the Conventions that "§n(x)" is clause (x) of the section with minor id n. If a section is split, give a table from the filed labels to the new ids. Headings must be `### k.n` (letter ids are invisible to the worker's target reader).

## Final targets

Statuses follow the filing: T1 is complete here, T2 is the library's route outlined. "Stated" means a proposition asserted nowhere in this part. OAI26lib locators are paths under lean/OAI/NumberTheory/BSD/RADCOM/C02/TPM with declaration names.

1. **Disintegration of means along an ultrafilter (filed §1(a)–(d); T1).**
   - Setting:
     - T is a set with an ultrafilter u. For each t ∈ T, P(t) is a set with a mean μ_t (PressureLawsAndTaggedPacketsPartII §1.4). T and the fibres may lie in any universes.
     - Σ is the set of pairs (t, p) with p ∈ P(t).
     - g : Σ → ℝ is controlled if some C has |g(t, ·)| ≤ C for u-most t.
     - A typical point is an ultrafilter s on Σ whose image on T is u and on which every member A has lim_u μ_t(1_A(t, ·)) > 0.
   - Conclusions:
     - (a) For controlled g, μ_t(g(t, ·)) converges along u, and g converges along every typical point, to a limit of absolute value ≤ C.
     - (b) If g(t, ·) is bounded and ≥ 0 for u-most t and its means tend to 0, then g → 0 along every typical point.
     - (c) If lim_s g ≤ b at every typical s, then lim_u μ_t(g(t, ·)) ≤ b.
     - (d) Some mean m on the typical points has μ_t(g(t, ·)) → m(s ↦ lim_s g) along u, for every controlled g.
   - Locators: OAI26lib Sigma.lean (Controlled, Typical, tendsto_mean, tendsto, tendsto_zero, mean_le_of_lim_le, disintegration).
   - Needs the AmenableGroups §2.3 addition under Suppliers.
2. **The board statement, the table statement and their conjunction (filed §2(g); stated).**
   - Board statement: for every finite-dimensional real inner product space E there is a deck D of E such that every totally complex number field K has a board on D over K.
   - Table statement: let E and a deck D be arbitrary, K any number field, B any board on D over K, and u any ultrafilter on the positive integers containing every {t ≥ n}. Then B has a table along u.
   - Locators: OAI26lib Defs.lean (Deck, Primer, Panel, Board, Sample, Cloud, Table, BoardTheorem, TableTheorem, Theorem).
   - Comparison with OAI26RHE Theorem 3.5 and (3.1) (p. 114) and Definition 3.1 (p. 113): the six differences listed in the filing, which I checked against the text.
3. **Generality G1: boards descend along finite extensions, and the board statement over every number field (argued here, T1; the general statement is stated, and proved with item 2 by the last part).**
   - (i) Let L/K be a finite extension of number fields and B a board on D over L, with primer (σ₀′, H). Then there is a board on D over K with primer (σ₀′ restricted to K, H). Construction:
     - A panel of B at an L-flavour v′ above a K-flavour v is a panel at v for K. The field, absolute value, flag, charge and tariff agree. (dom) for K-tensors is (dom) for their images in L, since e_v′(σ₀′) composed with K → L is e_v(σ₀).
     - The mean at (v, t) is the average, over the [L : K] flavours v′ above v, of the images of the means of B.
     - Each embedding K → ℂ and each ring map K → ℂ_p has exactly [L : K] extensions to L (Mathlib `AlgHom.card`, with `PadicComplex.isAlgClosed`).
     - Hence (pf) over K is 1/[L : K] times (pf) over L, for the finite set of finite places of L above s.
     - Boundedness over all panels is the law of filed §4(a3).
   - (ii) Hence the board statement gives, with the same deck, a board over every number field K: apply (i) to L = K(i), which is totally complex. This removes difference (1) of the filed comparison: the manuscript's Theorem 3.5 takes every number field.
   - The filed statement stays a final target as filed.
4. **The five steps (filed §3(g); stated).** Let K be a totally complex number field.
   - (S1) Every E is ready over K.
   - (S2) Growth by a tripod: if S has charts and S ×₂ F is ready for every F, then S ×₂ (tripod) is ready.
   - (S3) Warm-up: if S has charts and is ready, a sky on S exists at every σ₀.
   - (S4) Symmetrisation: skies on every Gr(E) give symmetric ones.
   - (S5) Exact widths: a symmetric sky on Gr(E) gives a symmetric and tight one.
   - Locators: OAI26lib Spine.lean (Seed, Grow, Warmup, Symmetrize, Parity).
   - (S2) is proved in Part III, and (S3)–(S5) in Part IV.
5. **The seed (filed §3(i); T2 given (BAP)).**
   - Statement: for every totally complex K and every E, some exact cold price H on E over K satisfies the height condition with r(x) = ‖x‖. That is: d_H(x, y) = ‖x − y‖, and H(r·L, T) = r·H(L, T) for r > 0.
   - Route: (BAP) of ArithmeticTensorProductFormulaPartIX §3.1 on E ×₂ ℂ, followed by pull-back along x ↦ (x, 0).
   - Locators: OAI26lib Seed.lean (done; it takes the class argument TargetAPI, whose instance ArithmeticTensorProductFormulaPartIX §3.1 provides); Spine.lean (Seed, Ready, Lists, Frost).
   - Comparison: OAI26RHE Definition 3.44 and Section 3.3.2 (p. 157), and Theorem 3.43 (p. 156). These are a different condition, with no equivalence claimed (checked).
6. **Generality G2: readiness descends along finite extensions, and the seed over every number field (argued here, T1 given item 5).**
   - Let L/K be finite and S ready over L. Then S is ready over K, by the following.
     - The restriction to K-tensors of an exact cold price over L is an exact cold price over K. The crude-price laws over K are cases of those over L, and the width is read on 0/1 tensors.
     - Given K-offers with caps c_v at a K-team u, the same splittings are offers with caps c_v at the [L : K] flavours of L above each v ∈ u. These flavours form an L-team.
     - So the height condition over L gives 0 ≤ [L : K]·Σ_(v∈u) c_v.
   - With item 5 at K(i): every E is ready over every number field.
   - An alternative route is the first statement of ArithmeticTensorProductFormulaPartIX §3.1 (every number field, coefficient fields dense at infinity, e.g. the completions), through filed steps (5)–(6) of §3(i).
   - (S1) as filed stays a final target.
7. **Limits and the tangent price (filed §4(d)–(g)).**
   - (d) T1: real values of crude prices for one absolute value, flag and charge that converge along a nontrivial filter, in any index universe, have a crude price as limit.
   - (e) T2:
     - Every family of quotes at (v, t) converges along an ultrafilter to a quote.
     - Cold prices with locally bounded pair distances converge to a cold price.
     - For the cold, lowest-universe case this generalises ArithmeticTensorProductFormulaPartII §4(e) (its 4.3(e)), which it cites.
   - (f) T2: every family of skies on S at σ₀, along an ultrafilter, has a sky as limit. Its laws are indexed by typical points (item 1), and a law's index set lies in the next universe.
   - (g) T1: for S with charts and a cold price P with d_P the distance of S, P(r·L, T)/r converges as r → 0⁺ to an exact cold price.
   - Locators: OAI26lib Limits.lean (limit_of_pointwise, Quote.limit, Sky.limit, at_zero), IceLimits.lean (Ice.limit, homogenize, Frost.quote).
8. **The almanac statement (filed §5(d); stated).**
   - Statement: for every number field K and every metric space S with 0 and scaling that has charts, if S ×₂ F is ready over K for every finite-dimensional real inner product space F, then an almanac for (S, K) exists.
   - Locators: OAI26lib Almanac.lean (Almanac, AlmanacThm).
   - Comparison: OAI26RHE Section 3.3.7 (p. 169).
   - Proved in Part III.

The laws of §2(h), §3(h), §4(a)–(c), (h) and §5(e) are supporting statements of this part (T2, each one lemma of the library). They are not headlines.

## Suppliers

Every supplier lies earlier in the merge order. The latest is LocalDifferentsThroughEmbeddings, at line 638 of ORDER.txt. The filing cites in the family's label convention, and the design must convert as follows.

- **AmenableGroups (main) §§2.2, 2.3.** Contents and the correspondence between means and contents.
  - **Addition to §2.3, recorded as an addition** ("a mean is carried by its typical ultrafilters"). Let m be a positive linear functional with m(1) = 1 on the bounded real functions on a set X of any universe, ν its content, and Typ(m) the ultrafilters all of whose members have positive content. Then:
    - (i) A lies in every typical ultrafilter iff ν(Aᶜ) = 0, and Typ(m) ≠ ∅;
    - (ii) ĝ ≤ b on Typ(m) implies m(g) ≤ b;
    - (iii) some normalised positive functional M on the bounded functions on Typ(m) has m(g) = M(ĝ).
  - The route is the filed one: the filter of conull sets; then Mathlib `exists_extension_of_le_sublinear`.
  - Searched, and absent:
    - AmenableGroups (its README mentions ultrafilters only for Følner limits in Layer 5 and in its Mathlib contract);
    - PressureLawsAndTaggedPacketsPartII §§1.4, 2.6 (tests, representatives and binding, not this);
    - ArithmeticTensorPricesPartII §4.1 (the minimax lemma);
    - Tau Ceti (no "typical" notion; ultrafilters only in GroupTheory/Amenable/Average.lean and MeasureTheory/Group/Foelner/AddContent.lean, for Følner limits);
    - Mathlib (Ultrafilter, StoneCech and the RMK theorem exist, but nothing on the support of a mean);
    - the open roadmap pull requests ("ultrafilter…content/mean" and "Stone–Čech…mean" regexes: only AmenableGroups' Følner lines).
- **PressureLawsAndTaggedPacketsPartII (open PR).** Filed "§n" is the section with minor id n.
  - Notation = Conventions (finite places as pairs (p, ι)).
  - §1 = 1.1 (sites, the floor space).
  - §3 = 1.3 (flavours, the cost class).
  - §4 = 1.4 (means; test lemma (a)).
  - §6 = 2.6 (states, good filters, representatives).
  - §7 = 2.7 (menus, cold/hot/warm means, formulas).
- **PressureLawsAndTaggedPackets (open PR).** Scenes: the filing's "§1(a)" is §1.1 (Scenes, frames and cells), as PressureLawsAndTaggedPacketsPartII cites it.
- **ArithmeticTensorProductFormula (open PR).** Layer k with its clause labels:
  - §1(a) = 1.3(a) (Gaussian width, w(s) ≤ Σ‖x‖);
  - §2(a) = 2.1(a) (tariffs);
  - §2(b) = 2.2(b) (layouts, atoms);
  - §2(c) = 2.3(c) (prices at a tariff);
  - §1 = Layer 1.
- **ArithmeticTensorProductFormulaPartII (open PR).** Layout, labels and wires; crude prices and their laws (1)–(5′), (4′); crude prices as prices at w_P; geometry, pull-backs and limits:
  - §3(a) = 3.1(a);
  - §3(b) = 3.2(b);
  - §3(c) = 3.3(c);
  - §3(iii) = 3.4(iii) (folding);
  - §3(v) = 3.5(v) (crude prices with the flag on are prices at w_P);
  - §4(a) = 4.1(a), §4(b) = 4.2(b) (Busemann convexity), §4(e) = 4.3(e) (limits).
- **ArithmeticTensorProductFormulaPartIII (open PR).**
  - Conventions (places);
  - §1(a), (c), (d) = 1.1(a), 1.2(c), 1.3(d) (coefficient fields, compatibility, thermal families with clauses (3), (5), (6));
  - §3(ii) = 3.3(ii) (the sum bound, folding at W(s) + (#s + 1)·c_C).
- **ArithmeticTensorProductFormulaPartIX (open PR).**
  - §3 = 3.1 ((BAP); its first statement for every number field);
  - §4 = Layer 4 (the residue limit, for the comparison in §4(g)).
- **ArithmeticTensorProductFormulaPartX (open PR).** Its Conventions give the map:
  - §5 = 2.4–2.5 (sites, core, shift_r, site_a, Step);
  - §7 = 3.1–3.3, with §7(i) = 3.1(i) (tripods, lines through 0);
  - §8 = 3.4 (charts, flats through 0);
  - §9 = 3.5–3.8 (capacity, named only to say it is not the capacity of a tile);
  - §12(b) = 4.3(b) (tripods data with seven axes).
- **ArithmeticTensorPrices (main).**
  - §2.1: the product formula, and its inequality for algebraic integers over finite sets of finite places.
  - §§9.1, 9.2(c): sign, atoms, moving a leg.
- **ArithmeticTensorPricesPartII (open PR).**
  - §1.1 (joint convexity of local prices);
  - §1.2(a) (translation invariance);
  - §1.3 (tangent prices; with the addition to §1.3 written in ArithmeticTensorProductFormulaPartIX Layer 4).
- **SpectralPointsOfPlacedTensors (open PR).** §§1.1, 1.3, 1.4: placed tensors, grouping, restriction calculus.
- **DivisorClassesOnSurfacesOverFiniteFields (open PR).** The filing's "§4(d)" for placed tensors is a stale id. At the PR head, Layer 4 is about abelian varieties over function fields. Placed tensors with all zeros identified are in 6.3, which itself takes them from SpectralPointsOfPlacedTensors §§1.1 and 1.3. Cite SpectralPointsOfPlacedTensors (the owner), or DivisorClassesOnSurfacesOverFiniteFields 6.3.
- **LocalDifferentsThroughEmbeddings (open PR, #9539 head).**
  - §5(d) = 3.5(d) (integrality: ‖w(x)‖ ≤ 1 for x ∈ O_K).
  - The filed "addition (A1)" (exactly [K_w : ℚ_p] ring maps K → ℂ_p induce w) is **already stated**, so it is recorded as a citation and not as an addition. It is in LocalDifferentsThroughEmbeddings §5(e) = 3.5(e) ("the embeddings inducing 𝔭 number n_𝔭 = [K_𝔭 : ℚ_p]", via GlobalFields §0.5). The grouping by places is 3.6(c).
- **Mathlib (checked at the pin).**
  - Means and Hahn–Banach:
    - `Ultrafilter`, `Filter.mem_iff_ultrafilter`, `Filter.limUnder`, `IsCompact.ultrafilter_le_nhds`;
    - `exists_extension_of_le_sublinear`, `LinearMap.exists_extend`.
  - Convexity and limits: `ConvexOn.slope_mono`, `MonotoneOn.tendsto_nhdsGT`, `MeasureTheory.Measure.support_mem_ae_of_regular`.
  - Number fields and p-adics:
    - `NumberField.IsTotallyComplex`, `NumberField.InfinitePlace.card_filter_mk_eq`;
    - `PadicComplex` with `PadicComplex.isAlgClosed` and `PadicComplexInt`;
    - `AlgHom.card`, `IsIntegral.map_of_comp_eq`.
- **Tau Ceti.** `RingHom.adicCompletionExtension` and `finrank_adicCompletion_of_finite` (both used through LocalDifferentsThroughEmbeddings 3.5(e)). No Tau Ceti carrier exists for crude prices, scenes or boards.

## Consumers

- HeightBoundedTensorPricesPartII, HeightBoundedTensorPricesPartIII and HeightBoundedTensorPricesPartIV (open targets #46286, #46368, #46404):
  - Part II uses §§3–4 (cold prices, charts) and supplies the capacity of a tile to Part III.
  - Part III proves §5(d) and (S2), from §§3–5.
  - Part IV proves (S3)–(S5), from §§1, 3, 4 (limits of skies, typical points).
- The unfiled last part: the board statement, the table statement and approximate convexity along samples, from §§1–2 and the five steps.
- Likely, through that last part: the rank programme of the collection (RankAndOrderOfVanishing, #7620, whose assembly lives in the same BSD/RADCOM folder). Also roadmaps that take a formula of PressureLawsAndTaggedPacketsPartII §2.7 as input, since a table yields one.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0, paper.pdf.
  - Licence: Apache-2.0, author-page class, certified (fetched; same sha256 as the family's key).
  - Machine-written, not refereed. Printed pages equal page positions.
  - Locators: Definition 3.1 (p. 113); Theorem 3.5 and (3.1) (p. 114); Theorem 3.43 (p. 156); Section 3.3.2 and Definition 3.44 (p. 157); Section 3.3.7 (p. 169); Proposition 4.115 (p. 439), its proof ending in Section 4.38 (p. 440).
  - Used for comparisons only.
- **OAI26lib.** The collection's Lean library, the same repository and commit, lean/OAI/NumberTheory, author-page, certified.
  - Restated: BSD/RADCOM/C02/TPM: Sigma, Defs, Basic, Thermal, Spine, Geometry, Lists, Seed, Quote, Ice, Limits, IceLimits, Almanac, Ledger.
  - Located: BSD/RADCOM/Join/Part03; HeckeWeil/T/{API, Defs, Norm/Op, Core/Fold, Cloud/Support}; Transcendence/Arith/Place/Padic, Transcendence/Tensor/Layout, Transcendence/Schanuel/TensorPrice/Tensor; ExtendedRiemannHypothesis/Price/Joint/Split.
  - Read at triage: Defs, Sigma, Spine, Seed, Almanac. Read as text, not built.
- No book or paper beyond these is cited. Nothing is missing, so no references request was made.

## Risks

- **Board-only and open-PR suppliers.** Eleven of the thirteen supplier roadmaps are open pull requests:
  - ArithmeticTensorProductFormula I, II, III, IX, X;
  - PressureLawsAndTaggedPackets I, II;
  - ArithmeticTensorPricesPartII;
  - SpectralPointsOfPlacedTensors;
  - DivisorClassesOnSurfacesOverFiniteFields;
  - LocalDifferentsThroughEmbeddings.

  Only AmenableGroups and ArithmeticTensorPrices are on main. `gate --sections` will print UNRESOLVED lines for their citations: this is sequencing, not a defect. Their numbering can still move. Re-check the clause maps above against each head at design time.
- **Stale ids in the filing.** DivisorClassesOnSurfacesOverFiniteFields §4(d) (now 6.3), and the LocalDifferentsThroughEmbeddings "(A1)" addition to §6 (already 3.5(e)). PressureLawsAndTaggedPackets "§1(a)" is §1.1.
- **Suggested.lean.** Only §1 (typical points and disintegration) and the AmenableGroups addition are statable from Mathlib alone. Crude prices, layouts, scenes, tripods data, decks and panels are roadmap objects with no carrier at the pins. A roadmap file imports no other roadmap's file.
  - So either Suggested.lean restates minimal structures, as ArithmeticTensorProductFormula restates layouts and prices,
  - or the board statement, the seed and the limits stay README-only. This is the choice PressureLawsAndTaggedPacketsPartII made.
- **Universes.** The panel sets carry prices on all layouts, so they live one universe up. Law index sets are sets of ultrafilters, in the next universe. The means of PressureLawsAndTaggedPacketsPartII §1.4 must be read on sets of any universe.
- **Status chain.** The seed is T2 given (BAP), which itself rests on long unrefereed chains in ArithmeticTensorProductFormula Parts III–IX. The manuscript and the library are machine-written and unrefereed.
- **Words with other meanings.** These must go into a table in the design.
  - ready: ready reels of PressureLawsAndTaggedPacketsPartIV 2.2.
  - quote: quotes of reels, ibid.
  - panel: ArithmeticTensorProductFormulaPartVII 4.1, and the panel of a rigged context in PressureLawsAndTaggedPacketsPartIV.
  - board: the board of ArithmeticTensorProductFormulaPartIII 13.1, a set of grids on which the parity probe is taken.
  - table: modular tables of ArithmeticTensorProductFormulaPartX 2.1.
  - rich: the library's Rich, against richness in ArithmeticTensorProductFormulaPartX 3.4. The sibling Part III's scope uses "rich", so name the hypothesis "S ×₂ F ready for every F" instead.
  - capacity: ArithmeticTensorProductFormulaPartX §9, against the capacity of a tile.
