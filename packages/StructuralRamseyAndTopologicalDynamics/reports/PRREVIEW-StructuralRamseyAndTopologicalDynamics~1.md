# Review of StructuralRamseyAndTopologicalDynamics (pull request #5503 at 424e4d9)

**Verdict:** needs changes

**Summary.** Changes are needed on two points. The equivalence quoted from KPT Proposition 5.3 in §0.4 is false once empty structures are allowed, as they are in Mathlib and in every age this roadmap uses; and §1.6 defines and claims ownership of the natural extension of a self-map, which the pinned Tau Ceti already has and ClassicalErgodicTheory §0.7 on main owns. Everything else that was sampled agrees with its source and the file elaborates. There are three small corrections and three format notes, none blocking, and one licence question for a human (the host of Henson's paper).

## R01 (P2) — The equivalence "`K ∗ LO` has amalgamation iff `K` has strong amalgamation" fails for the pure sets with at most one element

In §0.4 (line 188) the README asks to prove, for a class `K`: "KPT Proposition 5.3: `K ∗ LO` has amalgamation iff `K` has strong amalgamation". An implementer who states this with Mathlib's `Amalgamation` will find the forward direction unprovable.

Take the empty language and `K` the sets with at most one element (the age of a one-point set). Then `K ∗ LO` is the same class with its only orders, and it has amalgamation: two one-point structures over the empty one amalgamate in a one-point structure. But `K` has no strong amalgamation: the two one-point extensions of the empty structure need two distinct new points, and no member of `K` has two. RandomGraphs Layer 1 on main records exactly this instance as a Check ("Finite sets of size at most `1`, in the empty language, have AP but not strong AP"). The source is not at fault: KPT require structures to have a nonempty universe (§2, the definition of a structure), so the base of an amalgamation is never empty there, and the proof of Proposition 5.3 orders `B₀ ∖ f(A₀)` above and `C₀ ∖ g(A₀)` below the image of `A₀`, which says nothing when `A₀` is empty. In this roadmap the empty structure belongs to every age of a relational structure.

The smallest repair: state the equivalence for amalgamation over nonempty bases on both sides (KPT's setting), and state separately the one direction the roadmap uses, which holds with empty bases included: if `K` has strong amalgamation then `K ∗ LO` has amalgamation. Add the one-point class as a negative-control Check.

## R02 (P2) — The natural extension of §1.6 is already in the pinned Tau Ceti and is owned by ClassicalErgodicTheory §0.7

§1.6 says "define the natural extension `NatExt T := {x : ℕ → X | ∀ n, T (x (n + 1)) = x n}`", the scope section lists "natural extensions of surjective self-maps" under "This roadmap owns", and `Suggested.lean` declares `NatExt`, `natExtShift` and the lift `exists_lift_natExt`. A second carrier for the same object splits the library: nothing proved for one applies to the other.

At the pin, `TauCeti/Dynamics/Ergodic/NaturalExtension/Space.lean` has `TauCeti.naturalExtensionHistories T`, defined by the same condition, with `naturalExtensionForward` (prepend `T (x 0)`) and `naturalExtensionBackward` (drop the first coordinate), which are the two halves of `natExtShift`. On a copy of the file, `NatExt T = TauCeti.naturalExtensionHistories T` is proved by `ext x; simp [NatExt]`. `TauCeti.existsUnique_naturalExtensionHistoryLaw` (`NaturalExtension/HistoryLaw.lean`) gives, for a standard Borel `X`, a probability `μ` and `MeasurePreserving T μ μ`, the unique measure invariant under the shift and projecting to `μ` at coordinate `0`. ClassicalErgodicTheory §0.7 on main ("Natural extensions of endomorphisms") is the roadmap that states these. The README names neither.

The repair: state the topological facts of §1.6 (closed, compact, the `ℤ`-action by the shift, minimality) on Tau Ceti's `NaturalExtensionSpace T` with its two shifts, drop `NatExt` and `natExtShift`, cite ClassicalErgodicTheory §0.7 in the scope and the supplier contracts, and reduce the ownership line to the topological statements. For the lift, either use Tau Ceti's theorem in §4.5 (Oxtoby's subshift is compact metrizable, so standard Borel, and every finite Borel measure there is regular), or keep the compact Hausdorff statement and say in one clause that it differs from §0.7 by dropping metrizability.

## C01 — §0.4 restates for finite graphs what RandomGraphs Layer 1 and §4.2 already state

The bullet "finite graphs and finite `K_n`-free graphs (`n ≥ 3`) have free, hence strong, amalgamation, and form Fraïssé classes" (line 189) uses strong amalgamation without saying where it is defined, and its finite-graph half is on main: RandomGraphs Layer 1 introduces strong amalgamation, constructs the free amalgam of finite graphs and proves strong amalgamation for them, and RandomGraphs §4.2 proves that the finite graphs form a Fraïssé class (`isFraisse_finiteGraphs`). The `*Needs:*` line of §0.4 cites only §§2.2 and 4.2.

Cite RandomGraphs Layer 1 for strong amalgamation and the free amalgam, and §4.2 for the finite graphs, and keep as this roadmap's own target the `K_n`-free case (a clique of a free amalgam lies in one factor).

## C02 — The scope section does not place unique ergodicity of a flow beside the library's unique ergodicity of a map

Tau Ceti has `TauCeti.UniquelyErgodic T` for a map (`Dynamics/Ergodic/InvariantProbabilities.lean`: exactly one invariant probability), and ClassicalErgodicTheory §5.1 on main owns it, with the irrational rotation that the Check of §4.5 recomputes. `IsUniquelyErgodic G X` here is a different notion (a group action, regular measures), so it is not a duplicate, but a reader cannot tell from the README how the two relate.

One sentence in the scope section would do: for the `ℤ`-flow generated by a homeomorphism `T` of a compact metrizable space the two agree, and ClassicalErgodicTheory §5.1 owns the single-map theory.

## C03 — The correspondence is stated only for carriers in the universe of the language's function symbols

In `Suggested.lean` the section of Layer 3 opens with `variable (L : FirstOrder.Language.{u, v}) (M : Type u)`, so `extremelyAmenable_autGroup_iff`, `isMinimal_orbitClosure_iff` and `isUniversalMinimalFlow_orbitClosure` ask the carrier to live in the first universe of `L`. Nothing in the statements uses this (the group, the flows and the age all live in the universe of `M`), and the README states no such restriction. The applications are unaffected, since `Language.order` and `Language.graph` are in universe `0`. Give `M` its own universe (`M : Type w`, with `ExtremelyAmenable.{w, w}`), or say in the conventions that the restriction is intended.

## N01 — Fourteen theorem statements supply an instance by `letI` or `haveI` inside the statement

For example `isHensonGraph_iff`, `isUniversalMinimalFlow_rado` and `isUniquelyErgodic_linearOrders`. The elaborated statement then carries a `let`, which is awkward to rewrite with. A named instance argument, or `@` with the structure given explicitly, states the same thing.

## N02 — Many declarations of `Suggested.lean` have no docstring, and several are one-line scaffolding

`isClosed_autGroup`, `BinRel.smul_apply`, `gadget_adj_in1` and its companions, `in1_lt_in1`, `pair_strictMono`, `isClosed_natExt` and others carry no docstring; `smul_apply` holds by `rfl` and the `in_i` lemmas by `simp`. They serve the proofs of `exists_orderingProperty` and of the `ℤ` example. Marking them `private`, or saying in the module docstring that they are scaffolding for those two proofs, would keep the file readable as a list of targets.

## N03 — §2.5 cites Nešetřil 1995 without a page

KPT §8 gives the place of the comparison colouring as p. 1376 of that chapter; the README could give the same page.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 automorphism groups | empty language; `(ℚ,<)` stabilizer of `{0}` | `autGroup = ⊤`; stabilizer open for discrete carrier, splits as two half-line groups; CountableStructureSpaces §1.2 gives closedness | holds | none |
| 0.2 cosets and embeddings | `A = ∅`; triangle plus isolated vertex | one coset, one embedding; vertex ↦ triangle vertex is an embedding, no automorphism restricts to it | holds; Check true | none |
| 0.3 orbit closures | transposition `(a b)`, `a < b` on `ℕ` | `(g • <)(a,b) = (b < a) = false ≠ true`; KPT Prop. 7.1 matches the finite-restriction criterion | holds | none |
| 0.4 KPT Prop. 5.3 | sets of size ≤ 1, empty language | `K ∗ LO`: amalgam of two points over `∅` is a point; `K`: strong amalgam needs 2 points | iff fails | R01 |
| 0.4 Henson characterization | `n = 2`, `n = 3`; one-point extensions | `s` = neighbours must be `K_{n−1}`-free, `t` the rest; gives extension property; `n = 2` gives edgeless graph both sides | holds | none (source not read) |
| 1.2 colouring criterion | proof sketch constants | three errors of `ε/3`: `h` vs chosen `h'`, same piece, again `h` vs `h'`; total `≤ ε`; KPT Lemma 4.1, Prop. 4.2 match | holds | none |
| 1.3 uniqueness | cardinal count | `#T ≤ #(X × X) ≤ #(M × M) < #T`; compact group: self-maps are right translations | holds; Gutman–Li Thm 1 | none |
| 1.4 existence | `UCB` convention at the pin | Tau Ceti condition `|f(u x) − f(x)|`; README estimate uses `f(u g • x₀) − f(g • x₀)`: same side | holds; KPT 1.1–1.3 | none |
| 1.5 AKL Prop. 8.1 | finite group; trivial group | coset spaces, uniform measure unique; lifts of distinct measures distinct; Day (AmenableGroups §9.4) applies to weak-* compact convex set | holds for topological groups as AKL state | none |
| 1.6 natural extension | one-sided shift; homeomorphism | basic open sets are `π_n⁻¹(U)`; `π_n(Z) = X` gives density; carrier equals Tau Ceti's (probe) | true, duplicated | R02 |
| 2.1 Ramsey properties | `k = 0`, `k = 3`, `B = A`; one rigid finite `A` | `Fin 0` colourings: copy form vacuous, embedding form met by the `k = 1` witness; orbits of `⟨α⟩` are cycles or lines, 3-colourable | iff holds | none |
| 2.3 partite lemma | `n = 1`, `A` a vertex, `B` independent of size `m` | `r(m−1)+1` vertices force `m` of one colour; Bodirsky Def. 4.2, Lemma 4.3, Def. 4.6 match | holds | none |
| 2.4 Nešetřil–Rödl | `A` not `K_n`-free; `V = ∅` | no embeddings of `A` into `K_n`-free `C`: vacuous; one empty embedding: trivial; Bodirsky Thms 4.1, 4.7, Def. 4.8, Lemma 4.9 | holds | none |
| 2.5 ordering property | path `x<y<z` mixed cases | edges kept, non-edges reversed: `x≺y≺z` and `z≺x`; other case `z≺y≺x`, `x≺z`: both contradictions; Lean proof elaborates | holds | N03 |
| 3.1 correspondence | `M` a point; two points, empty language; finite rigid `M` | trivial group / age Ramsey with `C = M`; `ℤ/2` not extremely amenable / two-point set not rigid | iff consistent; KPT 4.5, 4.7, 4.8; Nguyen Van Thé Thm 1, Prop. 3 | C03 |
| 3.2, 3.3 | finite `M`; `(ℚ,<)` over itself | finite: `B = M`, `k = h g⁻¹`; `X* ≅ G/G*`, Ramsey forces `G* = 1`, universal flow of finite `G` is `G` | holds; KPT 7.4, 7.5(ii) | none |
| 3.4 transfer | pure set; `(ℕ,<)` | `B = A` works; `0 ↦ 1` extends to no order automorphism of `ℕ` | holds | none |
| 4.1 Pestov | order topology on `ℚ` | Tau Ceti topology induced by `(σ, σ⁻¹)` pointwise: neighbourhoods of `1` move `0` slightly | Check true; KPT Thm 6.5 | none |
| 4.2 `S∞` | cylinders `0<1`, `0<2` | intersection leaves `0<1<2` and `0<2<1`: not a cylinder; initial-segment cylinders nested or disjoint | holds; KPT 8.1(iii), AKL Prop. 9.3, §10 (i) | none |
| 4.4 Henson | `n = 3` | universal minimal flow `LO(ℕ)` has two points `<`, `>`: not extremely amenable; uniform measure gives amenability | holds; KPT 8.1(ii) | none |
| 4.5 integers | word lengths, hole density | `|W_n| = s_n |W_{n−1}|`, holes `∏(1 − 1/s_j)`; `m(1_n) − m(0_n)` equals it; DJKM (27), Fact 36 | holds; DJKM §9, Thm 35 | R02 (lift) |
| 4.6 counting | `k ≤ 1`, `k = 2`; error algebra | `k=2`: ratio exactly `1/2`; `|N_ord/N_ind − 1/k!| ≤ δ(1+1/k!)/(1−δ)`; union bound needs `δ²n² ≫ n log n` | holds; AKL Lemma 2.1, Thm 2.2 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | CountableStructureSpaces §1.2 | yes, on main | yes: stabilizers are automorphism groups (`mem_stabilizer_iff`, relational `L`) and closed subgroups | |
| §0.4 | RandomGraphs §2.2 | yes, on main | yes: `exists_isFraisseLimit_of_isFraisse`, countably many function symbols, countable limit | |
| §0.4, §4.3 | RandomGraphs §4.2 | yes, on main | yes: `isFraisseLimit_radoGraph` for `TauCeti.radoGraph` | finite-graph half of §0.4 also there (C01) |
| §3.4 | RandomGraphs §0.1 | yes, on main | yes: induced graph embeddings ↔ graph-language embeddings | |
| §1.5 | AmenableGroups §9.4 | yes, on main | yes: forward implication for jointly continuous affine actions on compact convex sets, any universe | |
| §1.5 | AmenableGroups §9.6 | yes, on main | yes: regular invariant probability for amenable `G`, jointly continuous action | |

- Source locators checked against the text: 34 (KPT 18, Nguyen Van Thé 3, Bodirsky 7, Gutman–Li 1, Angel–Kechris–Lyons 8 counted with §§9–10, Deka–Jackson–Kwietniak–Mance 3), all in the arXiv versions.
- Library declarations opened at the pin: 31 (Tau Ceti `Topology/Algebra/Group/Perm.lean`, `Topology/Algebra/Group/UCB/Basic.lean`, `GroupTheory/Amenable/Basic.lean`, `ModelTheory/RelationalConfiguration/*`, `Combinatorics/Ramsey/Hypergraph.lean`, `Dynamics/Ergodic/NaturalExtension/Space.lean`, `HistoryLaw.lean`, `Dynamics/Ergodic/InvariantProbabilities.lean`; Mathlib `ModelTheory/Order.lean`, `Combinatorics/HalesJewett.lean` and others); every name of the supplier contracts resolves.
- Cross-roadmap citations resolved: 6 of 6, on main.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; the only warnings are 25 `declaration uses sorry`. Section binders compared with the README: the four dynamical definitions drop `[IsTopologicalGroup G]` and `HasOrderingProperty` drops the topology and the order-language structure; none is needed by the definition. One-tactic probe: decided by reading; no admitted theorem follows from one library lemma.
- Downstream use: `extremelyAmenable_autGroup_iff`, 7 clauses: countable → Mathlib `Countable`; relational → `IsRelational`; ultrahomogeneous → Mathlib; `autGroup` → §0.1; group topology → Tau Ceti `Equiv.Perm`; `ExtremelyAmenable` → §1.2; `EmbeddingRamsey (L.age M)` → §2.1, Mathlib `age`.
- Downstream use: `isUniversalMinimalFlow_orbitClosure`, 6 further clauses: ordered expansion → Mathlib `Language.sum`, `OrderedStructure`; both ultrahomogeneities → Mathlib; `orbitClosure`, `ofLT` → §0.3; `HasOrderingProperty` → §3.2; `IsUniversalMinimalFlow` → §1.3; Ramsey of the ordered age → §2.1.
- Downstream use: `isUniversalMinimalFlow_rado` with `isUniquelyErgodic_rado`, 4 clauses: `TauCeti.radoGraph` → Tau Ceti; `linearOrdersFlowOf` → §0.3; `IsUniquelyErgodic` → §1.5; the ordered random graph and its transport → §§0.4, 3.4, RandomGraphs §§2.2, 4.2.

Overlap check: read RandomGraphs, RamseyNumbers, CountableStructureSpaces (and ClassicalErgodicTheory, AmenableGroups, ArithmeticRamseyTheory); natural extensions → ClassicalErgodicTheory §0.7 (R02); strong amalgamation and the free amalgam of finite graphs → RandomGraphs Layer 1 (C01); the logic action and closed stabilizers → CountableStructureSpaces §1.2, cited; Ramsey and Hales–Jewett numbers → RamseyNumbers, ArithmeticRamseyTheory, not restated.

Source independence: 22 passages compared with 6 sources, none shared; largest share KPT, 27 of 68 locators; contents compared with KPT (§§1–10): independent (Layer 0 draws on §§5 and 7, Layer 1 on §1 with two other papers, Layer 2 on Bodirsky §4, Layer 3 on §§4 and 7, Layer 4 on §§6 and 8). Henson 1971, Nešetřil 1995, Oxtoby 1952 and Downarowicz 2005 could not be read.

Research link: Layers 1–3 are the correspondence of Kechris–Pestov–Todorčević (2005) between Ramsey classes and extreme amenability and universal minimal flows; Layer 4 reaches Angel–Kechris–Lyons (2014) on unique ergodicity. Nguyen Van Thé (2013) and Zucker's metrizability results, named as out of scope, build on it. Rests on the README and the sources read.

## Not verifiable

- Henson 1971 (§0.4: §2, condition (Aₚ), Lemmas 2.1–2.2, Theorem 2.3): no copy on a host classified as legal was found, so the text was not read; the characterization was checked by a direct argument only.
- Nešetřil 1995, Oxtoby 1952 §10, Downarowicz 2005 Example 10.3, Pestov 1998, Glasner–Weiss 2002, Nešetřil–Rödl 1977: no legal copy; each is cited only through KPT or Deka–Jackson–Kwietniak–Mance, which were read.
- The README's claim that KPT's journal numbering agrees with arXiv `math/0305241`, and the published numbering of Angel–Kechris–Lyons and of Nguyen Van Thé: only the arXiv versions (v4, v1, v3) were read.

## Source issues

- none

## For the human reviewers

- **Licence.** Henson, Pacific J. Math. 38 (1971): the publisher's page for the paper is on a host whose licence status could not be classified; the copy was not fetched, so the §0.4 locators rest on the author's check alone.
- **Licence.** §4.5 follows an arXiv preprint (2210.08937, version 1 read) for Oxtoby's subshift; the original papers it credits were not read.
