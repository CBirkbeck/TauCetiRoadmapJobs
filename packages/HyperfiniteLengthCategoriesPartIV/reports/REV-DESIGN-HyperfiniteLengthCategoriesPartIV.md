<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45046#issuecomment-8073091925 -->
Review (claude) of 6bd711b

Verdict: needs_changes

**Source independence:** 49 passages compared with 3 sources (17 of OAI26TSF, 18 of Cor18, 14 statements against their declarations in OAI26lib), none shared beyond formulas and standard names; largest share OAI26lib, 26 of 64 locators; contents compared with OAI26lib's file list: 13 sections group its 22 files, in an order that the chain of Needs lines forces (each section needs its predecessor) — independent.

**Research link:** The flag calculus is the hyperfinite form of filtrations of a modular lattice with their sum, pairing and concavity (Cornut 2018, Sections 2.2–2.3) and of the flag geometry that OpenAI 2026 (Sections 3 and 7.3.6) uses toward finiteness of Ш; 3.10 generalises Lovász's theorem (MatroidOptimization §4.4). Rests on the README's Comparisons and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics and personal-mathematics tests for Layers 1–4, carried by openai/math, lean/OAI/NumberTheory/RankCircuits/Flags (514 cited declarations found). Field: mathematics (lattice theory, nonstandard analysis). Fit: classical counterpart Cornut, Confluentes Math. 10 (2018), read in its HAL deposit.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Needs lines cite the sections of HyperfiniteLengthCategories, PartII and PartIII without a section sign, and in that form the tools read none of them, so nothing shows that these 71 citations resolve to no roadmap

   An implementer who schedules from the Needs lines, and the merge order built from them, would treat this roadmap as depending only on ContinuousRankLatticesAndFiltrations, its Part III, GraphConnectivityAndFlows and MatroidOptimization, when every section of Layers 1, 2 and 4 and most of Layer 3 stands on the three earlier parts of its own family. The Conventions bullet "The family" (line 30) prescribes the form: "written without the section sign, one id per item (`HyperfiniteLengthCategoriesPartII 2.6`)". The house rule is the opposite (a section of another roadmap carries the roadmap's full name and a sign), and here the bare ids are, almost all of them, also ids of this roadmap's own sections (1.1, 1.2, 2.5, 2.6, 2.7, 3.8, 3.9, 3.12, 3.13, 3.14, 4.12, 4.13), the case in which the tools drop an id.

   How I know: I ran both checks on the README as it stands and on a copy in which only the sign was restored on the Needs lines and in the Dependencies paragraphs. As it stands, the section check reports 0 findings and the dependency check counts 663 edges. With the sign, the section check reports 71 lines of the form "HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name", and the dependency check counts 669 edges. So the bare form is not neutral: it removes the family's edges from what the tools see. The three roadmaps are on the board as filed targets only (no design, no package, no pull request, no line in the merge order); the ids k.N used here are the ones their filed layer structures would give (I checked the three filed texts: Part I Layers 2–4 hold §§4–5, 6–8, 9–13; Part II Layers 1–4 hold §§1–4, 5–7, 8–9, 10–13; Part III Layers 1–4 hold §§1–3, 4–8, 9–14, 15–17, so 2.5, 3.6–3.8, 4.9–4.12; 1.1, 1.2, 2.6, 2.7, 3.8, 3.9, 4.10–4.13; 1.1, 1.2, 2.4, 2.8, 3.9, 3.12–3.14, 4.16 are consistent).

   The smallest change: write the family citations as every other supplier citation is written (`HyperfiniteLengthCategoriesPartII §2.6`; `§§` for a list), and replace the sentence of the Conventions that prescribes the bare form by one that says the ids are those the three parts are expected to take. The section check will then list the citations as unresolved until Parts I–III exist; that is the true state, and the design report's filed-text rows should say so for each filed citation of Parts I–III (a filed citation the check refuses), instead of the form making the lines disappear. Whether Part IV can be accepted before Parts I–III have a design is for the maintainers (last section).

2. **F02** (P2) In the route of the section planned for MatroidOptimization, "Y = Y′ + E shifted by τ" and "X + Y = (X + Y′) + E shifted by τ" are false; the filed route has "Y = Y′ + E" and "X + Y = (X + Y′) + E"

   This is the induction step of the "if" direction, the only place the theorem's proof is given, and the package stage will copy it into MatroidOptimization. As written it contradicts the clause that follows it: Λ_h(Y) = Λ_h(Y′) + Λ_h(E) holds for E itself, while a shift of E by τ changes Λ_h by τ·(h(⊤) − h(⊥)).

   Witness (Exact supplier contracts, the Route paragraph of 4.7, line 676). In the pentagon take Y′ = 0 + 5 (so τ = 5), b the element b, w = 1, E the step map that is ⊤ for t ≤ 0, b on (0, 1], ⊥ after, and Y the map that is ⊤ for t ≤ 5, b on (5, 6], ⊥ after. Computed: Y′ + E = Y; Y′ + (E shifted by 5) is ⊤ up to 10, so it is not Y; (Y′ + E) shifted by 5 is not Y either. With h = (0, 1, 3, 2, 7) on (0, a, c, b, 1): Λ_h(Y) = 37 = Λ_h(Y′) + Λ_h(E) = 35 + 2, while Λ_h(Y′) + Λ_h(E shifted by 5) = 72. On 300 random triples (X, Y′, b, w) in the pentagon the unshifted identities Y = Y′ + E and X + Y = (X + Y′) + E both held every time; the justification the README gives ("both sides being (X + Y′)(t) ⊔ (b ⊓ X(t − w − τ))") is the one for the unshifted E, since ((X + Y′) + E)(t) = (X + Y′)(t) ⊔ (b ⊓ (X + Y′)(t − w)).

   The filed text, section §10 (the addition to MatroidOptimization), board issue 41555, has the two identities without "shifted by τ". The smallest change: delete the words "shifted by τ" in both places. Tested on the instance above: the sentence is then true.

3. **F03** (P2) The last clause of the planned MatroidOptimization section (on the subsets of a finite set the step integral is the Lovász extension, with X_w + X_u = X_(w+u) and cX_w = X_(cw)) is already stated by ContinuousRankLatticesAndFiltrationsPartIV §5.3, which the design does not name

   Two roadmaps would then state the same identification, each citing MatroidOptimization §4.2, with neither citing the other. The plan's entry for the addition says that no roadmap on main, open pull request or pinned library states the section "in this generality"; that is right for the theorem (an arbitrary lattice, a linearly ordered field, the converse) and not for this clause, which the section itself restricts to K = ℝ and the subsets of a finite set.

   How I know: at the head of the open pull request that adds ContinuousRankLatticesAndFiltrationsPartIV (pull request 7652), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md`, §5.3 "The subsets of a finite set and the Lovász extension": (a) has x^X ∗ x^Y = x^(X+Y) and x^(tX) = t·x^X for t ≥ 0, and (b) says that for every function χ on the subsets, ID_(χ−χ(∅))(x^X) is the Lovász extension of χ at X (MatroidOptimization §4.2); the opening of its Layer 5 defines ID_(χ−χ(∅))(z) as the step integral ∫(χ(z_a) − χ((const_0)_a))da, which is Λ_χ here. The README's own list of compared sections names §§4.2 and 5.1 of that roadmap and not §5.3. (The other overlaps are acknowledged: 3.10's Comparison names ContinuousRankLatticesAndFiltrations §8.2 for superadditivity in a continuous rank lattice and Part IV §5.1 for the three identities under scalars, dilations and shifts.)

   The smallest change a design can make: in the plan's entry and in the README's contract for 4.7, name ContinuousRankLatticesAndFiltrationsPartIV §5.3 as the statement of the reduction for real values, add §5.3 to "Compared only", and say which text is to own the clause. Since an addition to a roadmap on main cannot cite an open roadmap, the two options are: keep the clause in 4.7 (it is what links the theorem to §4.4), and say so, so that the open roadmap can cite it once it is on main; or drop it from 4.7 and state the link to §4.4 in 3.10's Comparison with a citation of §5.3. Either settles a single owner; the theorem itself is new and stays.

4. **F04** (P2) 3.14(ii) no longer says that the homomorphism from the upper sets of S × T is onto the marked elements, which the filed addition states

   A reader of 3.14 learns that the marked elements form a distributive sublattice, and not that they are exactly the elements ⋁_(p∈U) lo(p) for upper sets U, which is what lets a consumer pass between marks and upper sets (ContinuousRankLatticesAndFiltrations §8.2 works with upper sets, 3.14 with marks).

   How I know: the filed text, section §9 (the addition "Two finite chains in a modular lattice"), board issue 41555, clause (ii): the marked elements are a distributive sublattice "and U ↦ ⋁_(p∈U) lo(p) is a lattice homomorphism from the upper sets of S × T (componentwise order) onto it", with the route sentence that ⋁_(p∈U) lo(p) is marked by the upper set U. The README (3.14(ii), line 471) cites ContinuousRankLatticesAndFiltrations §2.2 for the homomorphism and the distributivity of its image, which is right (I read §2.2 at the head of its pull request: a modular lattice with ⊥, decreasing maps of two linearly ordered sets, a lattice homomorphism on finitely generated upper sets into L, distributive image). But §2.2 does not mention marks, and the sentence identifying its image with the marked elements went out with the restated part.

   The smallest change: after the citation add "its image is the set of marked elements: ⋁_(p∈U) lo(p) is marked by U (a q ∈ U and a p ∉ U have a_q > a_p or b_q > b_p, so lo(q) ≤ hi(p)), and the values of X and Y, which generate the marked elements, are images of upper sets." I checked the inclusion on the grid of two lines of a plane and on 200 random pairs of step maps in the subspaces of 𝔽₂³ (every cut is the join of the lo(p) over its mark).

**Summary.** The design needs changes: four findings, all P2. The mathematics of the thirteen filed sections, of 3.14 and of the theorem planned for MatroidOptimization held up under an independent exact computation and a reading of every route; the findings are about the edges of the text. The family's Parts I–III are cited in a form the content tools do not read, which hides that all 71 of those citations name roadmaps that exist only as filed targets (R01); the route of the planned MatroidOptimization section has gained a false clause that the filed text does not have (R02); one clause of that section is already stated by an open roadmap (R03); and one filed clause of 3.14 was lost when its neighbour was replaced by a citation (R04). Two small corrections and three format notes, none blocking.

## C01 — The fourth headline of the Summary calls the points "classes of flags", and the first Check of 4.13 says that points are not classes

The Summary (line 12) says that "the classes of flags of g-moderate box, up to a chart-tiny overlap, form a lattice"; 4.13 defines a point as the set ⟨X⟩ of all flags Z with over(Z, X) chart-tiny, which contains every flag below X, and its Check "Points are down-closed, not classes" says why the definition by chart-tiny d₁ would be wrong. Both are consistent (⟨X⟩ = ⟨Y⟩ iff d₁(X, Y) is chart-tiny), but a reader who goes from the Summary to 4.13 meets the contradiction first. The Summary could say "the points ⟨X⟩ of the flags of g-moderate box, where ⟨X⟩ ≤ ⟨Y⟩ when the overlap of X over Y is chart-tiny".

## C02 — In the Conventions, "res(x) = 0 for x not G-moderate; so a piece vanishes at every t that is not moderate" gives a reason that is not the reason

A piece is a function into R_G, not a residue of its argument; it vanishes at a non-moderate t because it vanishes outside (−b, b] for a G-moderate b, as the route of 2.5(c) says (line 208). The witness under "Residues vanish off the moderate elements" (line 41) would be right as two sentences without "so", or with the bound as the reason.

## N01 — The opening of 3.14 explains its place by the state of another roadmap ("That roadmap is in a pull request, so the statement is made here")

The sentence will be out of date when that roadmap merges. "It belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3, after its §3.3, and is stated here at the generality of its home" says the same without the date.

## N02 — The planned unit 4.7 is written as a bold label with "*Needs:* §4.2; §4.4", while MatroidOptimization Layer 4 uses `### 4.x` headings and writes "*Needs:* 4.2, 4.3"

For the package stage: the unit takes the form of the layer's last unit (`### 4.6`), and the layer opens with "Throughout this layer α is a finite type and f : Finset α → ℝ", so the unit's own setting has to be said in its first sentence, as the design already does.

## N03 — In 2.5(a), "(number of support points)·e ≤ mass" is an equality

Each support point has weight e. The filed text has "≤" and the design report notes it; "=" would say what is true and used (the route of (b) bounds the number of points by mass·H).

## Questions for the author

- 4.13(c), route: the common g-moderate bound of the c(t_i) is taken from HyperfiniteLengthCategoriesPartII §3.8(c) "at the scale g", for a family that is legal at G. Does that section, as it will be stated, give a bound at a scale g < G for a family legal at G? I could not settle it: Part II has a filed text only, and its §8(c) is stated there for values moderate at the one scale of the section, with legality at that scale. The clause is T2, so this is a question about the supplier contract, not about the statement.
- 3.14 is said to belong in ContinuousRankLatticesAndFiltrationsPartIII Layer 3 (positive valuations and metric lattices). Its only supplier section and its nearest relative are ContinuousRankLatticesAndFiltrations Layer 2, "Two decreasing chains in a modular lattice" (§§2.1–2.2), and it uses no valuation until (iii). The filed text names Part III, so the design is right to carry that; was Layer 2 of the base roadmap considered?

## Verified sound

**Checks run.** The dependency check on the README as it stands:

    candidate: HyperfiniteLengthCategoriesPartIV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 135 roadmaps, 663 edges, 0 problem(s)

The section check on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31)
    sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Both results depend on the citation form of R01. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

**Adversarial pass.** My own script, exact rationals, standard model (R_G = ℚ, res the identity), lattices: the 16 subspaces of 𝔽₂³ with dim, and the pentagon N5; hand computations are marked.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) ceil, lo, hi | s = {x}; s = {0, 1} (hand) | lo = hi = x; ceil_s(1/2) = 1, ceil_s(1) = 1 | holds | none |
| 1.2(c) within iff between constants | a > b, ⊤ ≠ ⊥ (hand) | left side needs ⊤ = ⊥ on (b, a]; right side const_a ≤ const_b fails | both false | none |
| 1.3(b), (c) box map and indicator | box(0, const u, 0, 1) (hand) | ⊤ at t ≤ 0, u on (0, 1], ⊥ after; 1_⊤ = const_1, 1_⊥ = 0 | holds | none |
| 1.4(b), (d) cut criterion of the sum (headline 1) | 150 random pairs, 6 levels, all 16 c, a, b on a quarter grid | criterion and (X + Y)_t ≤ c agree in every case | holds | none |
| 1.4 Check, non-associativity | three lines of a plane (hand) | 1_u + 1_v: u ⊔ v = ⊤ on (0, 1], ⊥ on (1, 2]; then cut w against cut u on (1, 2] | as stated | none |
| 1.4(d) scale, clamp, clamped grain | 300 random X, a ≤ b | clamp(X, a, b) is grained by {min(max(x, a), b)} in all 300; scale(X, a) for a ≤ 0 is 0 (cut ⋁{X_x : t ≤ 0}) | holds | none |
| 2.5(a) mesh measure | e = 3/10 on (−7/10, 11/10]; e = 1/3 on (0, 1/10] (hand) | ⌊−7/3⌋ = −3, ⌊11/3⌋ = 3: six points, mass 9/5, mean 3/20 against 1/5; no point, mass 0 against 1/10 | holds | N03 |
| 2.5(e) stair, pulse | stair(−2, y); pulse(1, 0, y) (hand) | −y on (−2, 0], integral −2y; 0 | holds | none |
| 2.5(f) levelwise rule and its route | d ≺_s 1, B = d^(−1/2) (hand); the Check with F = d·1_(c,2c] | B·d = √d ≺_s 1; ∫K ≤ 2B·d; Check: ∫F = res(c)·d = √(res c), infinite | route complete; hypothesis needed | none |
| 2.6(a) lift within [a, b] | const_1 on [1, 2]; const_(−1) on [−2, −1]; 1_u on [0, 1] (hand) | h(⊤) − 2h(⊥) + h(⊥); −2h(⊤) + h(⊥) + h(⊤); h(u) − h(⊥): each equals the direct integral | holds | none |
| 2.7(b) first two inequalities | all 16⁴ quadruples | no violation; strict at x = y = ℓ₁, z = ℓ₂, w = ℓ₃: 1 < 2 | holds | none |
| 2.7(b) with maps | 300 pairs of linear maps of 𝔽₂³, 40 tuples each | image form, composite and sum inequalities: no violation | holds | none |
| 3.8(e) lift + defect | 200 random pairs, random integer φ | lift(F, φ) + lift(F, defect_φ) = Σ score·step_φ for X and Y; lift(X + Y, φ) = Σ (x + y)·step_φ | holds | none |
| 3.8 Check, defect needed | two lines, φ = −dim² (hand) | steps 0, −1, −3, 0; Σ y·step = −3; lift(1_v, φ) = −1; defect_φ(v) = gap(u, v) = 0 − 4 + 1 + 1 = −2 | as stated | none |
| 3.9 joint frame (headline 2) | 300 random pairs in 𝔽₂³; 300 in N5 | post ⊓ high = pre: 0 failures in 𝔽₂³, 1 in N5; Σ steps = φ(⊤) − φ(⊥) and post_p ≤ (X + Y)_(x_p+y_p) in all 200 tested | holds; modular law needed | none |
| 3.9 Check, pentagon | X = 1_b, Y = (1, c, a) at 0, 1, 2, p = (1, 0) (hand) | lo = b, high = c, pre = a (from (0, 2)), post = 1; post ⊓ high = c ≠ a | as stated | none |
| 3.10(b) superadditivity (headline 3) | dim² on 200 pairs with segments at t ∈ {0, 1/4, …, 1}; −dim² on two lines | all inequalities hold; −2 > −4 for −dim² | holds; hypothesis needed | none |
| 3.10(c), (d) pairing | 150–200 random tuples | pair symmetric; pair(X, Z) + pair(Y, Z) ≤ pair(X + Y, Z); the ⊓/⊔ inequality; tr, pair, over, d₁ equal to the frame sums | holds | none |
| 3.11(a)–(d) | 150 random tuples, random maps | commutativity, 0 + X, X + const_a = shift, scale(X + Y), over(X + Z, Y + T) bound, pair bound c²·3, scale bound, leak = tr feed − tr Y = d₁(Y, feed), leak subadditive | holds (scale also commutes with ⊓, which (a) does not claim) | none |
| 3.14(ii), (iii) | 200 pairs, marks of cuts | c = ⋁_(p∈P) lo(p); c ≤ c′ iff post = pre on P ∖ P′ | holds | R04 |
| 3.14(iv) | two lines, φ = −dim² (hand) | Λ: −1, −1, −4; ∫D_φ: 0 and −2; −4 + 1 + 1 = −2 | holds | none |
| Planned 4.7, theorem | N5, 400 random h (178 supermodular, 222 not), 15 random pairs and all indicator pairs each | supermodular: 0 violations; not supermodular: all 222 violated at some 1_a + 1_b | iff holds without the modular law | none |
| Planned 4.7, Checks | h = (0, 1, 3, 2, 7); h(1) = 4; f on {1, 2} (hand) | difference 2; −1; Λ_f(X_w) = \|w 1 − w 2\| | as stated | none |
| Planned 4.7, route | Y′ = 0 + 5, b, w = 1 | Y′ + E = Y; with E shifted by 5: not Y; Λ: 37 = 35 + 2 against 72 | route sentence false | R02 |
| 4.12 Checks | g = G, u = 1; g < G, x = res(1/v(G)) (hand) | read x = x; x ≠ 0 and val x below every v(g)^(−n), by G > g iff 1 ≺_v(g) v(G) | as stated | none |
| 4.13 opening, (a), (b) (headline 4) | triangle for over; constants (hand) | over(Z, Y) ≤ over(Z, X) + over(X, Y) with nonnegative terms; d₁(const_a, const_(val b)) = \|res a − res(val b)\|·dim V, chart-tiny | holds | C01 |
| 4.13(c), (e) | route read step by step (hand) | c(t_i) ≤ b_i + 2; rel(d₁) ≤ res(b_i + 1)/res(v(G)), g-tiny; (e) by p_j = p_(ρ(σ(j))) | T2 as filed; one question | question |

**Sources, the sampled targets (all fourteen sections).**
- OAI26lib: the 13 Locators paragraphs name 514 declarations in 22 files; I matched every one against the file at commit 25d68c0 (all 514 found), and opened the definitions the statements turn on: the order of the grid in Apartment.lean (total score, then the first score), the case order of boxCuts in Zip.lean (b < t first), Frame and Chart with their fields, Point in Show.lean (sets `lower V X` for a fitting X), Supermodular in Supermodular.lean (h a + h b ≤ h (a ⊓ b) + h (a ⊔ b)), Supermodular.lift_add (through `X.frame Y` and the defect), integral_ale in Layer.lean (the hypothesis of 2.5(f) as stated), boundedPoint in ShowPair.lean (a probe, legal charts and points, a ≥ 0 with both bounds), box.pair_bound in Score.lean.
- OAI26TSF: 17 locators, each read at its place, numbers and printed pages agree with the running heads: Definitions 3.1 and 3.3 (p. 43), 3.5 and Proposition 3.7 (p. 44), the pairing of indicators in Section 3.1 (p. 44), Example 3.8, Lemma 3.9 and Definition 3.10 (p. 45), Definition 3.15 and Lemma 3.16 (p. 47), Definition 5.1 (p. 73), Section 7.3.6 with Definition 7.17, Lemma 7.18 and Definition 7.19 (p. 138), Definitions 7.20 and 7.21 (p. 139), the sentence on rescaled distances (p. 141), Section 7.3.7 and Definition 7.24 (p. 142), Definition 7.26 and the passage after it (pp. 143–144). Each Comparison says what the source says and where the design differs (the outer meet of the sum, the costs of Definition 3.15, the Lipschitz bound not carried).
- Cor18: 18 locators read in the HAL deposit, version 2: 2.1.2 (Birkhoff–Dedekind quoted from Grätzer, Theorem 363), 2.1.5, 2.2.1, 2.2.3, 2.2.5, 2.2.6, 2.2.9, 2.2.10 with Lemma 3, 2.3.1, 2.3.4, Lemma 5 in 2.3.5, 2.3.6. All state what the Comparisons attribute to them, for a bounded modular lattice of finite length.

**Suppliers resolved.** MatroidOptimization on main: §4.2 (definition, indicators, homogeneity, constants, the Check \|w 1 − w 2\|), §4.4 (convex iff submodular), Layer 4 ends at §4.6 and no text uses 4.7. GraphConnectivityAndFlows §4.1 on main: submodularity is `TauCeti.IsSubmodular`. Tau Ceti at the pin: `TauCeti.IsSubmodular` in TauCeti/Order/Lattice/Submodular.lean, `[Add K] [LE K] [Lattice L]`. Mathlib at the pin: `IsModularLattice` and `sup_inf_assoc_of_le` (Order/ModularLattice.lean), `Finset.max'` and `Finset.min'` (Data/Finset/Max.lean), `Finset.card_image_le` (Data/Finset/Card.lean), `Int.floor`, `Int.floor_le` (Algebra/Order/Floor/Defs.lean), `Int.lt_floor_add_one` (Algebra/Order/Floor/Ring.lean), `Finset.sum_range_sub` (the additive form of `prod_range_div`, Algebra/BigOperators/Group/Finset/Basic.lean); no Lovász extension in Mathlib or Tau Ceti. ContinuousRankLatticesAndFiltrations at its open head: §2.2 states what 3.14(ii) uses; §§3.2, 3.3, 7.1, 7.2(a), 8.2, 8.3 exist and are what the Comparisons say. ContinuousRankLatticesAndFiltrationsPartIII at its open head: §2.1(a), (b), (d), (e), (h) are as cited in 2.7 (real-valued; the reading in R_G rests on the addition that Part III of this family files, which I read in its filed text); Layer 3 is §§3.1–3.3. ContinuousRankLatticesAndFiltrationsPartIV at its open head: §§4.2, 5.1 as compared; §5.3 is R03.

**Planned additions.** `lovasz-extension-along-chains`: supplier on main, layer exists, expected id free, listed under its supplier as a section the package adds, general (no modular law, any linearly ordered field); findings R02 and R03. `two-finite-chains-modular-lattice`: its owner is an open pull request, so it is a section of this roadmap (3.14) that says where it belongs; finding R04.

**Duplication audit.** By object (flags or filtrations at a scale, grains, joint frame, layer lifts, charts and points, Lovász extension, two chains): no other owner of Layers 1, 2 and 4; Layer 3's real-valued counterparts in the ContinuousRankLatticesAndFiltrations family are named as comparisons, except §5.3 of its Part IV (R03). Consumers named in the README exist on main, as open pull requests or as board packages.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIV, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrations, NonstandardExtensionsAndTransfer, ArakelovDegreesOnArithmeticGaussianGeometriesPartII (no roadmap on main and none by results was listed); shared: the reduction of the step integral on subsets to the Lovász extension — owner to be settled between MatroidOptimization (the planned 4.7) and ContinuousRankLatticesAndFiltrationsPartIV §5.3 (R03); the homomorphism from upper sets of two chains — ContinuousRankLatticesAndFiltrations §2.2, cited; nothing else shared.

Downstream use: the points of a chart, on which HyperfiniteLengthCategoriesPartVI builds its arena of views, 8 clauses: scale g ≤ G and R_g → HyperfiniteLengthCategoriesPartII §§1.2, 2.6 (filed, not yet designed: R01); chart and read → 4.12(b), (c); fitting flags → 4.12(a); ⟨X⟩ and its order → 4.13 opening with 2.7(a); ⊓, ⊔, +, constants, scalars → 4.13(a) with 3.11(b), (c); pairing and its two inequalities → 4.13(b) with 3.10(c); legality → 4.13(d) with HyperfiniteLengthCategories §§4.9, 4.12 (R01); the bound → 4.13(c), (e).
Downstream use: superadditivity of the pairing, which SamplingFromExpandingNets and its Part II take from 3.10, 6 clauses: flags → 1.2; sum → 1.4(d); lift → 2.6; moment supermodular → 3.10(c) from 2.7(b); frame with x + y ordered → 3.9(a); summation with defect → 3.8(e).
Downstream use: the Lovász extension along chains, for SamplingFromExpandingNetsPartII, 4 clauses: step maps, sum and Λ_h → the planned MatroidOptimization 4.7; supermodular → `TauCeti.IsSubmodular` of −h; the reduction → MatroidOptimization §§4.2, 4.4 (and R03).

Source independence: 49 passages compared with 3 sources (17 of OAI26TSF, 18 of Cor18, 14 statements against their declarations in OAI26lib), none shared beyond formulas and standard names; largest share OAI26lib, 26 of 64 locators; contents compared with OAI26lib's file list: 13 sections group its 22 files, in an order that the chain of Needs lines forces (each section needs its predecessor) — independent.

Research link: The flag calculus is the hyperfinite form of filtrations of a modular lattice with their sum, pairing and concavity (Cornut 2018, Sections 2.2–2.3) and of the flag geometry that OpenAI 2026 (Sections 3 and 7.3.6) uses toward finiteness of Ш; 3.10 generalises Lovász's theorem (MatroidOptimization §4.4). Rests on the README's Comparisons and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics and personal-mathematics tests for Layers 1–4, carried by openai/math, lean/OAI/NumberTheory/RankCircuits/Flags (514 cited declarations found). Field: mathematics (lattice theory, nonstandard analysis). Fit: classical counterpart Cornut, Confluentes Math. 10 (2018), read in its HAL deposit.

Filed text: 16 sections compared (the scope paragraph, §§1–13, the two additions written in §§9 and 10); departures: R02, R04. Statuses are as filed (T1 throughout, 4.13(c) T2); the filed citations of other roadmaps are carried (ContinuousRankLatticesAndFiltrationsPartIII §2.1, GraphConnectivityAndFlows §4.1, MatroidOptimization §§4.2, 4.4; the addition "after §4.4" follows the rule on placing to the end of Layer 4); the homomorphism clause of the §9 addition is carried as `cited: ContinuousRankLatticesAndFiltrations §2.2`, which differs from the filed clause as R04 says. Beyond the filed text and found true: 4.13(e), 3.10(f), the Checks and Comparisons with Cor18.

## Not verifiable

- The sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII: these roadmaps have filed texts only. I read the filed sections for the clauses most used (Part I §8(d); Part II §§2, 9; Part III §§8, 9) and they state what is cited; the ids are an expectation.
- Gra11, Theorem 363: paywalled, recorded as uncertified; read only as Cor18 Section 2.1.2 quotes it, there for lattices of finite length.
- Elaboration: not available in this lane, and the design has no Lean file.

Automatic checks set aside as false positives: none (the three "found nowhere" leads on the family's names are the subject of R01).

## Source issues

- none

## For the human reviewers

- **Not tested / order.** HyperfiniteLengthCategories, PartII and PartIII are filed targets with no design, no pull request and no line in the merge order; the dependency check places Part IV after ContinuousRankLatticesAndFiltrationsPartIII. Part IV cannot merge before them (R01).
- **Scope.** The theorem planned for MatroidOptimization (superadditivity along chains of an arbitrary lattice iff supermodular) and 3.14 are written by the filer with routes; neither formal development carries 4.7 (Supermodular.lean proves the modular, hyperfinite case), and Cor18 covers modular lattices of finite length only.
- **Licence.** `sources.toml` records both OpenAI texts under `licence_class = "author-page"` at a raw GitHub host; its note says Apache-2.0, machine-written, unrefereed.
- **Ownership.** One of MatroidOptimization (planned 4.7) and ContinuousRankLatticesAndFiltrationsPartIV §5.3 should own the identification of the step integral on subsets with the Lovász extension (R03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6bd711bd2eae9075e6e1554506cbfd64e2bcbe02", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
