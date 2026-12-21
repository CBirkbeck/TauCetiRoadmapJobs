# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at 4ac3b69)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings in the changed passages or their dependencies. Both previous small corrections are repaired, and the title and description describe this head accurately. There are no small corrections and four carried, nonblocking format notes; the earlier source question remains open. Human reviewers should retain the source-access limitations below.

## N01 — The doubling Check could name an actual element of order two

In `TauCetiRoadmap/WhiteheadTorsionAndSCobordism/README.md`, line 598, the conditional example could use `SK₁(ℤ[C₄ × C₄]) ≅ ℤ/2`: Alperin–Dennis–Oliver–Stein, Theorem 5.5, p. 293, with `p = n = 2`. The conditional statement is true as written. (Carried.)

## N02 — Some unchanged targets still lack precise source locators

The formulas of §3.2, the three theorems of §3.3 and §4.3 would benefit from theorem or page locators in Cohen and Chapman when their texts are available. (Carried.)

## N03 — The consumer list omits TopologicalManifolds

The paragraph at README line 605 could also name TopologicalManifolds: its §7.2 cites this roadmap's §4.3 (`TauCetiRoadmap/TopologicalManifolds/README.md`, line 1182, pull request #7231). The previous note's SurgeryTheory example no longer applies: its current Layer 0 states the inputs locally. (Carried, narrowed to the verified consumer.)

## N04 — The bibliography still omits two works cited in the doubling Check

README lines 596–598 cite Bass–Milnor–Serre 1967 and Alperin–Dennis–Stein 1985, absent from References. The Milnor entry at line 698 still associates Lemma 6.7 with §§1.1 and 1.4 rather than §5.5 and lists Theorem 6.4, unused in the body. Add the entries and adjust those associations. (Carried.)

## Questions for the author

- Does Milnor's Lemma 6.7, p. 375, cover the involution on the `SK₁` torsion part used in the unchanged Check of §5.5? The earlier question remains unverified because Milnor's text and Bak's *The involution on Whitehead torsion* were unavailable; no new finding is inferred from it.

## Previous findings

- The review of 51f8024 had no R-numbered findings.
- C01 — repaired: §5.1, lines 461–464, now distinguishes the function space on p. 17, the complex and slide on pp. 80 and 98, and the application on p. 99.
- C02 — repaired: the description's Sources paragraph now names Hatcher–Wagoner and its Numdam copy.
- N01 — not repaired: the conditional order-two example remains at line 598; carried above as an optional Check improvement.
- N02 — not repaired: the unchanged §3.2, §3.3 and §4.3 citations still lack the finer locators; carried above.
- N03 — partly repaired by changed external context: PseudoIsotopy and FourManifolds remain the listed consumers; TopologicalManifolds still consumes §4.3, while SurgeryTheory now states its inputs locally.
- N04 — not repaired: References still omits the two works and retains the old Milnor locator associations; carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 near-homeomorphism and compact uniform approximation | `r(t)=max(2t−1,0)` on I; `hε=(1−ε)r+ε·id`, `0<ε<1` | `hε(0)=0`, `hε(1)=1`; strictly increasing; `sup |hε−r|=ε/2→0`; r itself is noninjective | agrees | none |
| §0.1 cell-like compactum | point, empty space, two-point space | point: every map constant; empty: nonemptiness false; two-point identity induces identity on π₀, unlike a constant | agrees | none |
| §0.1 compact contractible implies cell-like | I; arbitrary continuous `g:I→A` | `H(t,s)=g((1−s)t)` gives `H(t,0)=g(t)` and `H(t,1)=g(0)` | agrees | none |
| §0.1 cell-like map | `I→*`; `ℝ→*`; circle squaring | fibres respectively I, ℝ, two points; first compact contractible, second noncompact, third disconnected | agrees | none |
| §0.1 product with identity | `I→*`, K=ℝ and K=∅ | fibre over k is `I×{k}≅I`; compact inverse images are `I×C`; empty product has no target fibres | agrees | none |
| §0.2 Q and Q-manifold | Q, ∅, point | identity chart on Q; zero charts needed for ∅; point cannot be open in Q, which has no isolated points | agrees | none |
| §0.2 `Q×Q≅Q` | interleave x and y | `z(2n)=x(n)`, `z(2n+1)=y(n)`; splitting recovers `(x,y)` exactly | agrees | none |
| §0.2 convex ℓ² model and ANR | coordinate endpoints and inverse image of q | `±1/(n+1)↦0,1`; inverse `(2qₙ−1)/(n+1)`; squared tail ≤`1/(N+1)`; convex extensions return an ANE | agrees | none |
| §0.2 Edwards's first theorem | `π:Q→*` | π is not approximable by homeomorphisms; `π×id_Q=pr₂`; coordinate shuffles preserving first N output coordinates have error ≤`2⁻ᴺ` | agrees | none |
| §0.2 Edwards's second theorem | `X=*`, X=ℕ discrete | products Q and disjoint union of countably many Q; respectively one and countably many Q charts | agrees | none |
| §0.2 Cantor Check | `C×Q` | component through `(c,q)` equals `{c}×Q`; its interior is empty, contradicting local connectedness | agrees | none |
| §4.1 finite CW product | `X=∅`, two points, S¹ | products ∅, `Q⊔Q`, `S¹×Q`; circle retract `z↦z/|z|` fixes 1 and i on an annular neighbourhood | agrees | none |
| §4.2 removal of the extra Q | interleaving homeomorphism j | `(id×j)∘(r×id×id)∘(id×j⁻¹)(x,q)=(r(x),q)` | agrees | none |
| §4.2 collapse and simple equivalence | `I→*`; expansion followed by its collapse | stabilized projection has approximants with error ≤`2⁻ᴺ`; collapse∘expansion is id, and homeomorphism representatives compose | agrees | none |
| §4.3 dependent Chapman statement | `f=id` on S¹ | `τ(f)=0`; `f×id_Q=id`; both sides of the equivalence hold | agrees | none |
| §5.1 repaired source attribution | height on `Dᵏ×I`; one slide | `f(x,0)=0`, `f(x,1)=1`, `f|∂Dᵏ×I=t`; empty handle complex has homology 0; slide sends `e_q↦e_q±g e_p` | agrees | none |
| §5.5 carried order-two example | Alperin–Dennis–Oliver–Stein, `p=n=2` | `(n−1)(p−1)=1`, hence `SK₁=ℤ/2`; nonzero τ satisfies `τ+τ=0` | supports N01 | optional Check |

The rows for untouched statements stand as in the previous review, of 51f8024; the last row supplies the numerical witness for the carried note.

All supplier sections below were opened on main. The ANR material is in the numbered 8.11a block within AlgebraicTopology §8.11.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | AlgebraicTopology §8.11 | yes | yes | metric ANR definition, without separability |
| §0.2 | AlgebraicTopology §8.11 | yes | yes | convex-target extension, ANR⇔ANE |
| §4.1 | AlgebraicTopology §8.11 | yes | yes | open-subset properties and ANE extension criterion |
| §4.2 | AlgebraicTopology §8.11 | yes | yes | finite products; neighbourhood-of-diagonal homotopies |
| §5.1 | CerfTheory §§1.2–1.3 | yes | yes | uniform interior and frozen vertical collar |
| §5.1 | CerfTheory §§3.1, 3.2 | yes | yes | gradient-like fields, attaching and belt spheres |
| §5.1 | CerfTheory §§3.2a, 3.5 | yes | yes | ordered handles, single moves and cornered realization |
| §5.1 | GeometricTopology §§1.3, 1.3.1 | yes | yes | handles, regular bands and elementary handle step |
| §5.1 | GeometricTopology §11.3 | yes | yes | smooth triangulations |
| §5.1 | AlgebraicTopology §§4.1–4.3 | yes | yes | lifted cells, differentials and relative comparison |
| §4.3 | GeometricTopology §11.3 | yes | yes | smooth triangulations |
| §4.3 | AlgebraicTopology §8.7 | yes | yes | compact smooth-manifold finite CW type |

- Source locators checked: 8 across 4 sources—Toruńczyk p. 31 and §1(F), p. 34; Hatcher Corollary A.10, p. 527; Hatcher–Wagoner I §1, p. 17, II Lemma 1.2, p. 80, II §2, p. 98, Important Remark 2.2, p. 99; Alperin–Dennis–Oliver–Stein Theorem 5.5, p. 293.
- The seeded sample intersects the substantive changes at §§0.1, 0.2, 4.1, 4.2 and 5.1; the other sampled statements are unchanged.
- Native declarations opened: `ContinuousMap.Nullhomotopic` and `ContractibleSpace` (Mathlib/Topology/Homotopy/Contractible.lean:29,52), `IsProperMap` (Mathlib/Topology/Maps/Proper/Basic.lean:77), `ChartedSpace` (Mathlib/Geometry/Manifold/ChartedSpace.lean:141), `Homeomorph.sumPiEquivProdPi` and `Homeomorph.piCongrLeft` (Mathlib/Topology/Homeomorph/Lemmas.lean:205,226), and `TauCeti.IsCellLike` (TauCeti/Topology/Stratification/CellLike.lean:318). The last concerns stratifications, not the maps in §0.1; ChartedSpace alone supplies neither Hausdorffness nor second countability, both explicitly required here.
- Supplier audit: 18 section references resolved in the table; no new supplier gap. Layer 0 places the required inputs from still-open suppliers here and names their intended roadmap homes, as required for that case.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; no failure was set aside. Independent elaboration succeeded with exactly five `sorry` warnings.
- Dependency output: `depcheck: 61 roadmaps, 219 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 99921d7f520c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Explicit `#check @name` probes for all 8 declarations succeeded; their binders agree with the README and the supplied elaborated signatures. Suggested.lean is unchanged; no new padding or headline encoding was introduced.
- Title and description checked against both the base diff and this head: addition of a new roadmap, Layer 0, replacement of four suppliers, sources and unchanged Lean targets are described; no outside-folder changes.

Overlap check: read SurgeryTheory, HilbertCubeManifolds, PseudoIsotopy, TopologicalManifolds, CellLikeMapsAndNearHomeomorphisms, HilbertCubeAndZSets, CerfTheory, HomotopySpheres and KnottedSurfaceMovies. AlgebraicTopology owns metric ANRs; CerfTheory owns the single handle moves; this roadmap owns torsion and smooth s-cobordism; SurgeryTheory owns the PL version and TopologicalManifolds the topological version. The small cell-like/Hilbert-cube prerequisite layer is stated here under the still-open-supplier rule, with its intended homes named at README lines 91–92; it introduces no upward supply edge. HomotopySpheres' simply connected theorem is the already-settled specialization; KnottedSurfaceMovies adds no shared object.

Source independence: changed passages only; 8 passages compared with 3 sources (Toruńczyk, Hatcher, Hatcher–Wagoner), no copied expression or reused material found. Milnor's Whitehead torsion retains the largest share, with 19 source-attributed body citation groups; its text and contents remain unavailable. The new Layer 0 precedes Layer 4 by its explicit needs; its organization does not reproduce Toruńczyk's sections. Arrangement against Milnor's contents remains unverified.

Research link: Whitehead torsion and smooth s-cobordism support manifold classification (Milnor 1966; Kervaire 1965); Hatcher–Wagoner 1973 use the handle complex for pseudo-isotopies. The added Edwards results connect the Chapman proof to Hilbert-cube manifold recognition (Toruńczyk 1980, pp. 31, 34). This rests on the README and the Hatcher–Wagoner and Toruńczyk texts read.

Scope: mainstream mathematics — additions are classical topology from Toruńczyk, Fundamenta Mathematicae 106 (1980), and Hatcher, Cambridge University Press (2002), verified against the publisher index/catalogue and source texts. Neither source is the contributor's. These inputs serve Chapman's theorem and build directly on native topology and AlgebraicTopology §8.11.

Venue evidence: [Fundamenta Mathematicae volume 106](https://www.impan.pl/pl/wydawnictwa/czasopisma-i-serie-wydawnicze/fundamenta-mathematicae/all/106) and [Cambridge's textbook catalogue](https://assets.cambridge.org/052192/0183/full_version/0521920183_pub.pdf).

## Not verifiable

- Milnor, Whitehead torsion: no cached legal text; the previous publisher-access limitation persists. The unchanged §5.1 Theorem 9.3 citation and §5.5 Lemmas 6.7 and 11.4 remain unread, as does the table of contents.
- Milnor, Lectures on the h-cobordism theorem: no legal copy previously found; the retained locators remain unverified.
- Chapman 1974/1976 and Cohen: the unchanged §4.3 converse and earlier locator limitations remain unverified; Toruńczyk explicitly states the two Edwards results used in the changed proof.
- Bass–Milnor–Serre 1967, Alperin–Dennis–Stein 1985, Kervaire 1965 and Bak 1977: earlier text-access limitations are unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's Whitehead torsion could not be opened this round or the last four; Lemmas 6.7 and 11.4 in §5.5 and Theorem 9.3 in §5.1 remain unread. Its contents were unavailable for the arrangement comparison.
- Not tested: Milnor's Lectures on the h-cobordism theorem (all Milnor locators of §§5.2–5.4) has no legal copy that was found.
