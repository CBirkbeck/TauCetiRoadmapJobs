# Review of StructuralRamseyAndTopologicalDynamics (pull request #5503 at b7a3036)

**Verdict:** needs changes

**Summary.** Changes are needed on one point: the proof route that §0.4 now gives for "strong amalgamation of `K` implies amalgamation of `K ∗ LO`" is the argument for the opposite implication and cannot produce the amalgam. The statements of §0.4 are now correct, and the other finding and all three small corrections of the previous review are repaired. There are two small corrections and one format note, none blocking, and two licence questions for a human (unchanged from the last review).

## R01 (P2) — The ordering prescribed in §0.4 for the amalgam of `K ∗ LO` contradicts the given orders of the factors

In §0.4 (lines 188–190) the README says that if `K` has strong amalgamation then `K ∗ LO` has amalgamation: "order the new points of one factor above, and those of the other below, the image of the base". An implementer who follows this cannot define the order: the two factors arrive with their orders, and their new points lie wherever those orders put them.

Take the base `A = {a}` and the ordered extensions `B = {b < a}` and `C = {c < a}`. The strong amalgam has the three points `a, b, c`. The prescription puts the new point of one factor above `a`; both lie below `a`, so one of the two maps is not an embedding of ordered structures, whichever factor is chosen. The ordering "one side above, the other below" belongs to the converse: in KPT's proof of Proposition 5.3 (arXiv v4, p. 27) one *chooses* such orders on `B₀` and `C₀` to show that amalgamation of `K ∗ LO` forces the amalgam to be strong. For the direction the README states, KPT only observe that the three sets `r(B) ∖ r(f(A))`, `s(C) ∖ s(g(A))` and `r(f(A))` are disjoint, so an order of the amalgam extending both exists.

The smallest repair replaces the clause after the colon: the two orders agree on the image of the base and the images meet only there, so their union extends to a linear order of the strong amalgam (for instance, among new points lying in the same cut of the base, those of the first factor before those of the second; points of the amalgam outside both images go anywhere). The statement itself, and the sentence that it holds with empty bases, are right. The above/below ordering can be kept as the route for the forward half of the next bullet (Proposition 5.3 over nonempty bases), where it is the argument.

## C01 — The summary and the Layer 0 dependency list do not name two suppliers that the layers now cite

The summary says "Three other roadmaps supply the rest" and lists RandomGraphs, AmenableGroups and CountableStructureSpaces (lines 43–52); §1.6, §4.5 and the supplier contracts also consume ClassicalErgodicTheory §0.7 (the natural extension and the history law), and the summary's list of what Tau Ceti supplies does not mention it either. The Dependencies of Layer 0 (line 227) give "RandomGraphs §§2.2 and 4.2", while the `*Needs:*` line of §0.4 now cites RandomGraphs Layer 1 as well.

Say four roadmaps, add ClassicalErgodicTheory with one clause, and add Layer 1 to the Layer 0 list.

## C02 — The module docstring of `Suggested.lean` still lists natural extensions among the file's definitions

The docstring says "Definitions: extreme amenability, universal minimal flows, unique ergodicity of flows and of groups, and natural extensions (Layer 1)". The file no longer defines a natural extension: it takes `TauCeti.NaturalExtensionSpace` and defines only the shift permutation `naturalExtensionPerm` and the `ℤ`-action on it. Replace "natural extensions" by "the shift of Tau Ceti's natural extension as a `ℤ`-action".

## N01 — The contract "From ClassicalErgodicTheory §0.7" names the uniqueness theorem by its Tau Ceti name, not by the name §0.7 uses

ClassicalErgodicTheory §0.7 calls the statement `existsUnique_naturalExtensionMeasure`; the pinned declaration, listed correctly under "From Tau Ceti", is `TauCeti.existsUnique_naturalExtensionHistoryLaw`. Under the roadmap heading, cite the section alone or say that the name is the library's.

## Verified sound

Previous review (head 424e4d9), finding by finding:

- R01 (Proposition 5.3 false with empty bases): statement repaired. §0.4 now reads "`K ∗ LO` has amalgamation over nonempty bases iff `K` has strong amalgamation over nonempty bases", states the one-way implication separately and adds the one-point class as a Check. The route added with the repair is wrong (R01 above): partly repaired.
- R02 (second carrier for the natural extension): repaired. §1.6 reads "take Tau Ceti's natural extension `TauCeti.NaturalExtensionSpace T`"; `NatExt` and `natExtShift` are gone from `Suggested.lean`; the scope section and the contracts cite ClassicalErgodicTheory §0.7.
- C01: repaired ("For finite graphs, strong amalgamation and the free amalgam are RandomGraphs Layer 1"). C02: repaired (the scope section relates `IsUniquelyErgodic (Multiplicative ℤ) X` to `TauCeti.UniquelyErgodic T`). C03: repaired (`M : Type w`, `ExtremelyAmenable.{w, w}`).
- N01: repaired (`graphAutGroup`, explicit `@` instances). N02: repaired (every theorem and definition has a docstring). N03: repaired ("Nešetřil 1995, p. 1376", the page KPT §8 gives).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 automorphism groups | empty language; `(ℚ,<)`, stabilizer of `{0}` | `autGroup = ⊤`; stabilizer open on discrete carrier, splits into two half-line groups; pin has `mem_stabilizer_iff` | holds | none |
| 0.2 cosets and embeddings | `A = ∅`; triangle plus isolated vertex | one coset, one embedding; vertex ↦ triangle vertex is an embedding no automorphism induces | holds; Check true | none |
| 0.3 orbit closures | transposition `(0 1)` on `ℕ`; KPT Prop. 7.1 | `(g • <)(0,1) = (1 < 0) = false ≠ true`; closure membership is finite-restriction agreement | holds | none |
| 0.4 strong AP ⇒ AP of `K ∗ LO` | `A={a}`, `B={b<a}`, `C={c<a}` | amalgam `{a,b,c}` exists with `b,c<a`; README's rule puts `b` or `c` above `a`: not an embedding | statement holds, route fails | R01 |
| 0.4 Prop. 5.3 over nonempty bases | sets of size ≤ 1; general `K` | nonempty base: both sides trivial; forward: `A<B∖A`, `C∖A<A` forces `r(b)≠s(c)` when `A≠∅` | iff holds | none |
| 0.4 Henson characterization | `n = 3`, `s = ∅`, `s` an edge | `s=∅`: new vertex off `t`; `s` an edge is not `K₂`-free, so no common neighbour demanded | holds (direct argument) | none |
| 1.1 flows | closed invariant `Y` in minimal `X`; factor image | `Y = X`; preimage of closed invariant set is closed invariant, so image minimal | holds | none |
| 1.4 existence | compact `G`; discrete `G`; minimal `Y` | `S(G)=G`; `S(G)=βG`; image of `M ⊆ S(G)` in `Y` nonempty closed invariant `= Y` | holds; KPT 1.1–1.3 | none |
| 1.6 minimality of the extension | `X = ∅`; closed invariant `Y` | vacuous; `π₀(Y)` closed `T`-invariant `= X`, `πₙ(Y)=π₀(backwardⁿ Y)=X`, cylinders depend on one coordinate | holds | none |
| 2.1 Ramsey forms | `k = 0`, `k = 3`, `B = A` | `k=0`: copy form vacuous, embedding form from `k=1` witness; `f ~ f∘α` has degree ≤ 2, 3-colourable | iff holds | none |
| 2.3 partite lemma | `n = 1`, `A` a vertex, `B` independent of size `m` | `r(m−1)+1` vertices give `m` of one colour; Bodirsky Def. 4.2, Lemma 4.3, Def. 4.6 match | holds | none |
| 2.4 `nesetril_rodl` | `A` not `K_n`-free; `k = 0` | no `OrdEmb A C`, take `C = B`; `k=0`: `C ⊇ B` with a copy of `A` makes the statement vacuous | holds | none |
| 3.1 correspondence | `M = ∅`; two points, empty language | trivial group / empty age Ramsey; `ℤ/2` acts freely on two points / two-point set not rigid | iff consistent; KPT 4.5, 4.7, 4.8 | none |
| 3.2 ordering property | compactness argument both ways; `(ℚ,<)` over pure set | failure for `A` gives limit order whose orbit misses `g•<` on `A`; `B = A`, `k` a permutation of `A` | holds; KPT 7.4 | none |
| 3.3 universal minimal flow | `(ℚ,<)` over itself; `v = h u g⁻¹` | `X* = {<}`, group extremely amenable; `v` fixes `F` pointwise and `h•y₀ = v•(g•y₀)` | holds; KPT 7.5(ii) | none |
| 3.4 transfer | pure set; `(ℕ,<)`; disjoint union of `B_≺` | `B = A`; `0 ↦ 1` extends to no order automorphism; increasing embedding is a partial isomorphism | holds | none |
| 4.4 Henson | `n = 3` | flow has the two points `<`, `>`: not extremely amenable; uniform measure gives amenability | holds; KPT 8.1(ii) | none |
| 4.5 integers | `s₁ = 3`; hole density | `W₁ = 0xx`, `W₂ = 0110xx0xx0xx` as DJKM (27); holes `∏(1−1/s_j) > 0` iff `∑1/s_j < ∞` | holds; DJKM §9, Thm 35 | none |
| 4.6 counting | `k = 0, 1, 2`; error algebra | `k=0`: `1/0! = 1`, one embedding; `k=2`: ratio `1/2`; bound `δ(1+1/k!)/(1−δ)`; union bound needs `δ² ≫ log n / n` | holds; AKL Lemma 2.1, Thm 2.2 | none |
| scope: two unique ergodicities | homeomorphism of a compact metric space | `invariantProbabilities T = {ν}` ↔ unique regular `ℤ`-invariant probability; all Borel probabilities regular | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | CountableStructureSpaces §1.2 | yes, on main | yes: stabilizers are automorphism groups and closed subgroups | |
| §0.4 | RandomGraphs Layer 1 | yes, on main | yes: strong AP introduced, free amalgam of finite graphs, the Check on sets of size ≤ 1 | |
| §0.4 | RandomGraphs §2.2 | yes, on main | yes: `exists_isFraisseLimit_of_isFraisse` | |
| §0.4, §4.3 | RandomGraphs §4.2 | yes, on main | yes: `isFraisse_finiteGraphs`, `isFraisseLimit_radoGraph` | |
| §3.4 | RandomGraphs §0.1 | yes, on main | yes: induced graph embeddings ↔ graph-language embeddings | |
| §1.5 | AmenableGroups §9.4 | yes, on main | yes: `exists_forall_smul_eq_of_amenable` | |
| §1.5 | AmenableGroups §9.6 | yes, on main | yes: `exists_regular_smulInvariantMeasure_of_amenable` | |
| §1.6, §4.5 | ClassicalErgodicTheory §0.7 | yes, on main | yes: history space, both shifts, projection, unique invariant law over `μ` on a standard Borel space | name of the uniqueness theorem differs (N01) |
| Scope | ClassicalErgodicTheory §5.1 | yes, on main | yes: `UniquelyErgodic T` as a singleton of invariant probabilities | |

- Source locators checked against the text this round: 37 (KPT 17, Nguyen Van Thé 3, Bodirsky 8, Angel–Kechris–Lyons 6, Deka–Jackson–Kwietniak–Mance 3), in the arXiv versions; witnesses KPT lines 1159–1220, 1722, 1754, 1806, 1911, 1920; Bodirsky lines 428, 1360–1373, 1413; AKL lines 54, 258, 297–318, 766, 1056; DJKM lines 1086–1109; NVT lines 120, 176, 395.
- Library declarations opened at the pin: 24, among them Tau Ceti `Dynamics/Ergodic/InvariantProbabilities.lean` (`UniquelyErgodic`), `Dynamics/Ergodic/NaturalExtension/HistoryLaw.lean` (`existsUnique_naturalExtensionHistoryLaw`), `ModelTheory/RelationalConfiguration/Isomorphism.lean` (`mem_stabilizer_iff`), `Topology/Algebra/Group/Perm.lean`; Mathlib `ModelTheory/Order.lean`, `Combinatorics/HalesJewett.lean`, `MeasureTheory/Measure/Regular.lean`. Every name of the supplier contracts resolves.
- Cross-roadmap citations resolved: 9 of 9, on main.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates; the only warnings are 24 `declaration uses sorry`. Elaborated types compared with the README: the four dynamical definitions drop `[IsTopologicalGroup G]`, `HasOrderingProperty` drops the topology and the order-language structure, `nonempty_naturalExtensionSpace` omits the topology on purpose; none is needed by its statement.
- One-tactic probe on a copy of the file (`simp`, `rfl`, `infer_instance`, `exact?` at each of the 24 admitted theorems): none closes; 24 `sorry` warnings remain.
- Downstream use: `extremelyAmenable_autGroup_iff`, 7 clauses: countable → Mathlib `Countable`; relational → `IsRelational`; ultrahomogeneous → Mathlib; `autGroup` → §0.1; group topology → Tau Ceti `Equiv.Perm`; `ExtremelyAmenable` → §1.2; `EmbeddingRamsey (L.age M)` → §2.1, Mathlib `age`.
- Downstream use: `isUniversalMinimalFlow_orbitClosure`, 6 further clauses: ordered expansion → Mathlib `Language.sum`, `OrderedStructure`; both ultrahomogeneities → Mathlib; `orbitClosure`, `ofLT` → §0.3; `HasOrderingProperty` → §3.2; `IsUniversalMinimalFlow` → §1.3; Ramsey of the ordered age → §2.1. `isUniversalMinimalFlow_rado` with `isUniquelyErgodic_rado`, 4 clauses: `TauCeti.radoGraph` → Tau Ceti; `linearOrdersFlowOf` → §0.3; `IsUniquelyErgodic` → §1.5; the ordered random graph → §§0.4, 3.4, RandomGraphs §§2.2, 4.2.

Headline theorems (all stated in `Suggested.lean`; the docstring names none as not statable, correctly): the correspondence (§3.1), the universal minimal flow of an order expansion (§3.3), existence and uniqueness of universal minimal flows (§§1.3–1.4), the Angel–Kechris–Lyons transfer (§1.5), Nešetřil–Rödl (§2.4), and the applications of Layer 4.

The pull request's text: the title and description agree with the head (a new roadmap, five layers, 24 admitted targets, the four supplier roadmaps, the pins `9a422c5b4` and `f98bd9c3c`).

Overlap check: read RandomGraphs, CountableStructureSpaces, RamseyNumbers (and ClassicalErgodicTheory §§0.7, 5.1); strong amalgamation and the free amalgam → RandomGraphs Layer 1, cited; the topology on `Equiv.Perm`, the logic action and closed stabilizers → CountableStructureSpaces §1.2, cited; natural extensions and unique ergodicity of a map → ClassicalErgodicTheory, cited; Ramsey numbers and Hales–Jewett → RamseyNumbers and Mathlib, not restated. No other roadmap, on main or open, states extreme amenability, universal minimal flows, the Nešetřil–Rödl theorem or the Henson graphs.

Source independence: 12 passages compared with 5 sources, none shared; largest share KPT, 27 of 68 locators; contents compared with KPT (§§1–10): independent (Layer 0 draws on §§5 and 7, Layer 1 on §1 with two other papers, Layer 2 on Bodirsky §4, Layer 3 on §§4 and 7, Layer 4 on §§6 and 8). Henson 1971, Nešetřil 1995, Oxtoby 1952 and Downarowicz 2005 could not be read.

Research link: Layers 1–3 are the correspondence of Kechris–Pestov–Todorčević (2005) between Ramsey classes, extreme amenability and universal minimal flows; Layer 4 reaches Angel–Kechris–Lyons (2014) on unique ergodicity. Nguyen Van Thé (2013) and Zucker's metrizability results, named as out of scope, build on it. Rests on the README and the sources read.

## Not verifiable

- Henson 1971 (§0.4: §2, condition (Aₚ), Lemmas 2.1–2.2, Theorem 2.3): the publisher's host is in no licence class of the sources service, so the text was not read; the characterization was checked by a direct argument only.
- Nešetřil 1995, p. 1376: not read; the page is the one KPT §8 gives for the comparison colouring.
- Oxtoby 1952 §10, Downarowicz 2005 Example 10.3, Pestov 1998, Glasner–Weiss 2002, Nešetřil–Rödl 1977: no legal copy; each is cited only through KPT or Deka–Jackson–Kwietniak–Mance, which were read.
- The README's statement that KPT's journal numbering agrees with arXiv `math/0305241`, and the published numbering of Angel–Kechris–Lyons and Nguyen Van Thé: only the arXiv versions (v4, v1, v3) were read.

## Source issues

- **Misprint** in KPT at Proposition 5.3, proof, p. 27 of arXiv v4: the source says the second embedding goes from `B₀` to `C₀`, and compares `C₀ ∖ g(A₀)` with `f(A₀)`; it should be an embedding from `A₀` to `C₀`, and a comparison with `g(A₀)`; affects nothing.

## For the human reviewers

- **Licence.** Henson, Pacific J. Math. 38 (1971): the publisher's page is on a host the sources service does not classify; the copy was not fetched, so the §0.4 locators rest on the author's check alone.
- **Licence.** §4.5 follows an arXiv preprint (2210.08937, version 1 read) for Oxtoby's subshift; the original papers it credits were not read.
