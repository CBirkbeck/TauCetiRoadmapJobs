Verdict: design
Name: LocalCertificationOfGraphProperties
Base: none
Owner: none

## Scope

The roadmap owns local certification of properties of graphs. A prover writes a label at every vertex. A verifier, run at each vertex on what that vertex sees within a fixed radius, accepts or rejects. A scheme certifies a property when two things hold: every instance with the property has a labelling accepted everywhere, and on every other instance each labelling is rejected somewhere.

It owns, in the generality the filed text states (k ports for every k, sums in any commutative monoid, infinite vertex sets wherever a route does not use finiteness):

- **Instances.**
  - Graphs with identifiers and inputs, port numberings, and port maps with k ports (stubs allowed).
  - Views of radius r, stars and environments.
  - Coverings of port maps.
- **Schemes.**
  - Completeness, soundness, radius, label size.
  - The models (radius r, star, proof-labelling, local tests on port maps) and the passages between them.
  - Invariance of anonymous tests under coverings.
- **Locally checkable labellings** and their equivalence with schemes.
- **Spanning trees and rooted forests.**
  - Spanning trees certified by the root's identifier and the distance, and by parent pointers.
  - Subtree totals in any commutative monoid, interval numbers and depth-first times on rooted forests.
  - Schemes for sums, counts and distinct names.
- **Universal schemes and lower bounds.**
  - The universal schemes with identifiers and with port numbers only.
  - Lower bounds on label size: by crossing edges at radius one, by gluing cycles at any radius, and for symmetry.
- **Unique accepted labellings.**
  - Schemes whose accepted labelling is unique; triangular systems on a well-founded relation; composition.
  - Parent labels by depth and least port on port maps with k ports.
  - Sum and name schemes with a unique accepted labelling.
  - Finite systems of equations in block totals compiled to a test of radius one.

**Not in this roadmap** (as filed):

- the lower bounds for non-3-colourability and for trees with a fixed-point-free automorphism (GS Theorems 6.3, 6.4);
- certification of minimum spanning trees;
- the classes of properties by label size and their relations to complements, NP and logic (GS Sects. 7.3–7.5);
- self-stabilisation;
- the cost of the tests of filed §§12–13 as circuits.

The following are also not owned here:

- **The four-port classes of the diagonal argument:** open lifts, sparse minors, panel certificates, separators, amounts and mesoscopic separators. They are PlanarPricesInPositiveCharacteristic §2.2(a), (b), (d)–(g), with routes in the NoPatchRuleByDiagonalization parts.
- **The supplier objects named below,** which are cited and not restated: depth-first forests and the parenthesis theorem, the Bellman equations, coverings of graphs, asymmetry of graphs, and gate equations.

### Decisions for the design (binding)

**D1. A design: not a duplicate, not a Part II, not a merge.**

- **Not a duplicate.** No roadmap on main treats labelling schemes, verifiers, locally checkable labellings, port numberings, subtree totals, interval numbers or leader election. Searches over main and all open pull requests found none of: "locally checkable", "proof label", "labelling scheme", "port number", "subtree total", "interval number", "preorder number", "leader election", "rooted forest", "Zarankiewicz".
  - The only tree text on local certificates is PlanarPricesInPositiveCharacteristic §2.2 (PP; open pull request #7654, merge order 522). It covers port maps with four ports only and states seven classes for the diagonal argument with outlined routes.
  - Only PP §2.2(c), names and sums, meets this roadmap, and it is the case k = 4, A = ℕ of filed §12 (D2).
  - "Local certificate" on main means other things: prime-by-prime data in CFSGBasicProperties, descents in ArithmeticDynamics.
- **Not a Part II.** No roadmap is continued. The neighbours supply single statements:
  - GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderGraphs and GraphSymmetryAndCayleyGraphs are on main.
  - BooleanCircuitsAndBitArithmetic is a board package.
- **Not a merge.** Among the open targets and designs:
  - NoPatchRuleByDiagonalizationPartIII (#40844, filed) is a consumer. Its filed text cites this target's §§1(c), (e), 6(a)–(b), 10(a), 11, 12 and 13 for its routes and adds the four-port case in the Lean's form, panels and separators.
  - The NoPatchRuleByDiagonalization design (#41591) treats this target as a general supplier or comparison (its triage, D5).
  - NoPatchRuleByDiagonalizationPartII (#41909) certifies discs by unique local checks on runs of a permutation. It shares a style of statement only, as its own triage says.
  - No other open target or design plans labelling schemes. This target (#40836) was also filed before NoPatchRuleByDiagonalizationPartIII (#40844), and it is the broader of the two.

**D2. The four-port certificates of the tree are a special case, and the filed claim "no roadmap treats labelling schemes with a local verifier" is corrected.**

Two open roadmap pull requests carry the four-port form:

- ArithmeticTensorPricesPartII §8.1 (AP2; #6991, merge order 519) defines maps with four ports, an involution and stubs.
- PP §2.2 defines on them environments and tests, and states (c):
  - name schemes with at most (M + 2)^10 letters;
  - sum schemes with at most (M + B + 2)^10 letters;
  - in each, exactly one passing labelling on connected maps with one root.

  PP's ownership paragraph claims "local certificates on port maps" for both readings of the diagonal argument.

The design keeps the general statements here and writes Comparison lines that derive the special forms. It must not cite AP2 or PP as suppliers:

- AP2 §8.1's maps are §1(c) at k = 4 on a finite set.
- PP §2.2's environments and tests are §1(e) and the local tests of §2 at k = 4.
- PP §2.2(c) follows from §12(a)–(b) at k = 4, A = ℕ:
  - with the letter counts of §12's Comparison, (M + B + 2)^7 and (M + 2)^5, within PP's exponents 10;
  - the closing clause of (c), "no labelling passes on a nonempty map without a root", is the last sentence of §12(b);
  - step 3 of PP §2.2's route outline is §§11–12.

Every supplier of this roadmap is on main (D3), so it can stand anywhere in the merge order. The maintainer is asked to place it before ArithmeticTensorPricesPartII (519). PP §2.2(c), NoPatchRuleByDiagonalization Part I and the later parts can then take the general statements from here instead of outlining them. If it is placed after PP, the Comparison lines stay, PP §2.2(c) is stated twice (once special, once general), and that is for the maintainer to settle in PP.

**D3. Suppliers and comparisons.**

Suppliers (all on main):

- GraphSearchStructure §1.2 (`IsDFSForest`, axioms (D1)–(D6)) and §2.1 (`IsDFSForest.isAncestor_iff`), for §6(c).
- ExpanderGraphs §5.1 (coverings, `IsCovering`, carried in Tau Ceti as `SimpleGraph.Hom.IsCovering`), for §§1(f), 2(d), 8(b).
- GraphSymmetryAndCayleyGraphs §9.2 (`tendsto_card_nontrivialAut_div_card_isoClasses`), for §9(c).

Comparisons, not suppliers:

- **SpanningTreesAndShortestPaths §§3.4, 3.6.** §11(b) is proved for every vertex set, and the finite case is `IsBellman.isDist`. The filed reduction checks: the arrow family on V ⊔ {s} with weight 1, y = δ + 1.
- **BooleanCircuitsAndBitArithmetic 3.1.** The filed "§3(a)" is 3.1 "The unique solution" in the package's numbering (board pull request #41747; merge order 543). §10(a) contains it as the case of gate equations; §10(a) does not need it.
  - The BCBA package lists this roadmap as a consumer of 3.1. It is a comparison, and BCBA could instead cite §10(a) if this roadmap precedes it.
- **Mathlib `Prefunctor.IsCovering`** (quivers).

**D4. Corrections to the filed text that the design must make.**

- **C1, §2(b).** The star of a vertex includes, when there are port numbers, the port at the far end of each edge. A proof-labelling verifier with labels Λ × ℕ × X cannot read it. Either:
  - state (b) for star verifiers that read only the near ports (in particular for instances without port numbers); or
  - add to v's label, for each port p < deg v, the identifier of the neighbour at p. Then v checks this list against its neighbours' identifier entries and reads the far port as the position of id(v) in the neighbour's list, and each label grows by deg v identifiers.

  The proof-labelling verifier is to read, for each incident edge, the edge's input and the neighbour's label. This is the model §9(a) uses.
- **C2, §8(b).** P ⊆ F is a set of port-numbered graphs, while D is a graph without ports. State P as a property of the underlying graph (invariant under change of port numbering) and read "D ∈ P" as "D with some, equivalently every, port numbering lies in P". This is GS Theorem 7.1's reading.
- **C3, Relation to the tree.** The sentence "No roadmap of the tree, completed or active, treats labelling schemes with a local verifier" is replaced by the account of D2.
- **C4, labels and sizes.** Label size may be infinite (filed §2). Use an extended natural or state sizes as bounds.

**D5. Layers.** Keep the filed four layers, named by their mathematics:

1. instances, schemes and checkable labellings (§§1–3);
2. trees and aggregates (§§4–7);
3. universal schemes and lower bounds (§§8–9);
4. unique accepted labellings (§§10–13).

The dependencies force this order: §§6 and 10 feed §§7 and 11–13. No layer is named after a source.

**D6. Lean sources locate forms only.** The collection's Lean development (OAI26lib) proves forms with four ports, names in [M] and values in ℕ. Each Source line locates such a form. Every route in this roadmap is written in full from Mathlib, the suppliers and earlier sections, and none relies on the Lean. Keep the filed numerical Checks: they are part of the specification.

## Final targets

Section numbers are the filed ones. A graph is a Mathlib `SimpleGraph V`. [m] = {0, …, m − 1}. Port maps with k ports are involutions of V × [k] (§1(c)). F = Feuilloley, GS = Göös–Suomela, OAI26lib = the openai/math Lean files under lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal at commit 25d68c0.

### Layer 1

1. **Instances and coverings (§1).**
   - (d) A graph of maximum degree ≤ k with a port numbering gives a port map with k ports whose adjacency between distinct vertices is that of G. For nonempty V it is connected iff G is.
   - (d) Conversely, a port map without loops and parallel edges has an underlying graph of maximum degree ≤ k, and numbering its non-stub ports in increasing order is a port numbering.
   - (f) For a covering φ of port maps with pulled-back inputs, the environment of λ∘φ at u is that of λ at φ(u). A covering of graphs in the sense of ExpanderGraphs §5.1, with the pulled-back port numbering, is a covering of the port maps of (d).
   - Locators: GS Sect. 2 and 2.1, pp. 3, 5–6; GS Sect. 7.1, pp. 25–26; F Sect. 3, pp. 5–6; OAI26lib Map.lean (`Map`, `Env`, `Map.env`, `Map.Adj`, `Map.Preconn`, `Map.induce`, `Map.Part`, k = 4).
2. **Schemes and models (§2).**
   - (a) Star verifiers and local tests on the port maps of graphs are verifiers of radius 1. So upper bounds pass up the models and lower bounds pass down.
   - (b) A star verifier becomes a proof-labelling verifier by adding the identifier and the input to each label (with C1).
   - (c) Product schemes certify intersections, at radius max(r₁, r₂).
   - (d) If a local test certifies P on a class of port maps with inputs, P is closed under coverings within the class. Hence no local test certifies "exactly one vertex has input 1" on connected port maps with k ≥ 2 ports.
   - Locators: GS Sect. 2.1 and Definition 2.2, pp. 5–6; GS Sect. 3.1, p. 8; GS Sect. 7.1, p. 26; F Definitions 2–6, pp. 6–7.
3. **Locally checkable labellings (§3).**
   - (a) A problem locally checkable at radius r gives a scheme for "a solution exists" whose accepted labellings are the solutions.
   - (b) P has a scheme of radius r with labels in Λ iff P is the solvability set of a problem with outputs in Λ that is locally checkable at radius r.
   - (c) "The input is a solution" is certified with zero bits.
   - Locators: GS Sect. 3, p. 7, Table 2, p. 5, Sect. 2.2, p. 6; F Sect. 2, p. 4 and Sect. 4.2, p. 8.

### Layer 2

4. **Spanning tree by the root's identifier and the distance (§4).** On a connected graph with identifiers, finite or infinite, with selected edges T, consider the star verifier on labels (a, d) ∈ ℕ².
   - (a) If T is a spanning tree, every (id(r), dist_T(·, r)) is accepted.
   - (b) Any accepted labelling forces (V, T) to be a tree with exactly one vertex r at d = 0, and the labelling is (id(r), dist_T(·, r)).
   - (c) With n vertices and identifiers below N the labels lie in [N] × [n].
   - Locators: F Sect. 4.2, pp. 8–9; GS Sect. 5.1, p. 11.
5. **Parent pointers and one marked vertex (§5).** On a connected graph with identifiers, a port numbering and marks m : V → {0, 1}, labels are (a, d, q).
   - (a) Completeness, for every spanning tree, when exactly one vertex is marked.
   - (b) Any accepted labelling forces exactly one marked vertex r, pointer edges forming a spanning tree, and pointer walks reaching r in d(v) steps.
   - (c) Labels lie in [N] × [n] × [max(Δ, 1)].
   - Locators: F Sect. 4.2, p. 9 and Sect. 2, p. 4; GS Sect. 5.1, p. 11.
6. **Rooted forests (§6).** Let par be a rooted forest with every Desc(v) finite.
   - (a) For w : V → A, A any commutative monoid, there is exactly one subtree total, the sum of w over Desc(v). Its sum over the roots is Σ_V w when V is finite, and it is monotone along Desc in ℕ.
   - (b) There is exactly one interval numbering for a linear order of children. It maps Desc(v) bijectively onto [ν(v), ν(v) + c(v)). With any s in place of c the equations still have exactly one solution.
   - (c) For finite V with one root, (pre, post, par) with pre = 2ν − h and post = pre + 2c − 1 satisfies `IsDFSForest` of GraphSearchStructure §1.2 for the relation "u = par(v)". So the ancestor relation is interval containment by GraphSearchStructure §2.1.
   - Locator (form with ℕ, four ports): OAI26lib SeparatorTree.lean (`Totals`, `totals`, `Totals.root_val`, `Totals.bound`, `start`, `Prefix`, `prefix_exists`, `Prefix.unique`, `Prefix.window`, `Prefix.numbering`).
7. **Sums, counts and names (§7).** On finite connected graphs with identifiers and port numbers, the §5 labels with σ ∈ A certify Σ_V w ∈ S.
   - (a) This certifies, for instance, the parity of n and the number of marked vertices. Labels lie in [N] × [n] × [max(Δ, 1)] × [nB + 1].
   - (b) Adding ν gives a bijection V → [n] in every accepted labelling.
   - (c) Without identifiers, under the promise of exactly one marked vertex, the same tests certify a spanning tree and distinct names.
   - Locators: F Sect. 4.2, p. 9; GS Sect. 5.1, pp. 11–12; GS Theorem 7.2 with proof, pp. 26–27.

### Layer 3

8. **Universal schemes (§8).**
   - (a) With identifiers: every property P of finite connected graphs with identifiers and inputs, closed under isomorphisms keeping identifiers, has a star scheme by descriptions, of n⌈log₂ N⌉ + n(n − 1)/2 + n⌈log₂ #X⌉ bits.
   - (b) With port numbers only: every property closed under lifts (with C2) has a star scheme reading no identifier, with labels (D, g) of m(m − 1)/2 + ⌈log₂ m⌉ bits.
   - Locators: GS Sect. 6, p. 17; F Sect. 4.1, pp. 7–8; GS Theorem 7.1, p. 26.
9. **Lower bounds on label size (§9).**
   - (a) A verifier reads id(v), λ(v), deg v and, per port, the neighbour's label and the far port. Then every scheme for paths, on finite connected graphs with any identifiers and port numberings, has s(n) ≥ ½·log₂⌊n/3⌋ − 1 for n ≥ 3.
   - (b) The four properties are: n odd; not bipartite; exactly one marked vertex; selected edges forming a spanning tree. For each of them, on a class containing every n-cycle with identifiers in {1, …, n²}, a verifier of radius r satisfies (q·2^(s(n)+1))^(4r+2) > (2/3)√n for n ≥ 4r + 3, with q = 2 for marks and 1 otherwise. So s(n) is not o(log n).
   - (c) Status T2: symmetry of connected graphs with identifiers needs labels of order n² bits at every radius. Outline from GraphSymmetryAndCayleyGraphs §9.2.
   - Locators: F Sect. 4.3 with Figure 4, p. 11; GS Theorem 5.1, p. 12, Sects. 5.3–5.4, pp. 13–17; GS Theorem 6.1 with proof, pp. 17–18.

### Layer 4

10. **Triangular systems and composition (§10).**
    - (a) Let ≺ be well-founded on I, A nonempty, and Φ : A^I → A^I triangular for ≺. Then Φ has exactly one fixed point.
    - (b) If each component test has a unique passing labelling and forces its property, so does their conjunction.
    - Locators: OAI26lib SeparatorTree.lean (`triangular`); SeparatorBlock.lean (`compile`).
11. **Parent labels by depth and least port (§11).** On a port map with k ≥ 1 ports on any set, with root bits, the parent test (P1)–(P3) on (δ, π) ∈ ℕ × [k] has the following properties.
    - (a), (b) Valid labellings are exactly the hop distance to R with the least port towards R. In particular there is at most one, with no finiteness or connectivity assumed.
    - (c) One exists iff every vertex reaches R. Its depths are below M iff every vertex is within M − 1 of R.
    - (d) With one root, validity forces connectivity.
    - (e) Receiving ports define a rooted forest with children ordered by port, and Desc(v) has at most 1 + k + … + k^D elements when depths are at most D.
    - Locator: OAI26lib SeparatorTree.lean (`Parent.Test`, `Valid`, `Valid.root_iff`, `Valid.path`, `Valid.preconn`, `Valid.depth_le`, `Valid.unique`, `exists_valid`, `Valid.child_lt`, `Valid.topDown`).
12. **Sum and name schemes with a unique accepted labelling (§12).** These are on finite port maps with k ≥ 1 ports and A any commutative monoid.
    - (a) With exactly one root, every labelling passing the sum check has τ ≡ Σ_V w and forces connectivity. On connected maps with one root, exactly one labelling passes, with Mk(MB + 1)² letters for A = ℕ.
    - (b) With one root, every labelling passing the name check makes τ a bijection onto [#V]. On connected maps with one root exactly one passes, with kM²(M + 1) letters. A passing labelling with τ ∈ [M] forces #V ≤ M, and a passing labelling on a nonempty map forces a root.
    - Comparison (D2): PP §2.2(c) is the case k = 4, A = ℕ.
    - Locators: OAI26lib SeparatorTree.lean (`Row`, `read`, `Check`, `CountCheck`, `NameCheck`, `sumScheme`, `nameScheme`, `HasNames.assemblyStep`); SeparatorSpec.lean (`NameScheme`, `SumScheme`, `HasNames`).
13. **Equations in block totals at radius one (§13).** The setting is a finite port map with injective names and a partition into connected blocks led by the names.
    - (a) Exactly one labelling passes the masked sum checks, and it gives each vertex its block's total.
    - (b), (c) Systems (headers H, statistics St, weights ω, checks χ) are compiled into one test of radius one. If a solution exists, the headers of every passing labelling come from a solution. If exactly one solution exists, exactly one labelling passes.
    - With A = ℕ the passing labels lie in H × ([M] × [k] × [MB + 1] × [MB + 1])^St.
    - Locators: OAI26lib SeparatorBlock.lean (`mask`, `masked`, `fiberRoot`, `Checks`, `checks_iff`, `chk`, `total`, `System`, `Solution`, `Test`, `Valid`, `Valid.agree`, `Valid.solution`, `compile`); SeparatorProgress.lean (`Led`).

Every section has status T1 except §9(c), which is T2, as filed. No statement needs a hypothesis beyond the filed ones, which are already general. C1 and C2 are corrections of statements, not new targets.

## Suppliers

On main, all usable now:

- **GraphSearchStructure** §1.2 (depth-first forests, `IsDFSForest`) and §2.1 (`IsDFSForest.isAncestor_iff`), for §6(c).
- **ExpanderGraphs** §5.1 (coverings): Tau Ceti `SimpleGraph.Hom.IsCovering` in `TauCeti/Combinatorics/SimpleGraph/Covering.lean`, with `IsCovering.comp` and `isCovering_iff`. Used for §§1(f), 2(d) and 8(b).
- **GraphSymmetryAndCayleyGraphs** §9.2 (asymmetry of isomorphism classes), for §9(c).
- **Mathlib:**
  - `SimpleGraph` with `Adj`, `Walk`, `Reachable`, `Connected`, `dist`, `induce`, `degree`, `LocallyFinite`, `IsTree`;
  - `SimpleGraph.isTree_iff_existsUnique_path`, `SimpleGraph.Iso`;
  - `Function.Involutive`, `Finset.sum` over an `AddCommMonoid`, `Nat.find`;
  - `Prefunctor.IsCovering`, for comparison.
- **Lean core:** `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction`.

Comparisons (D2, D3), not suppliers:

- SpanningTreesAndShortestPaths §§3.4, 3.6 (main).
- BooleanCircuitsAndBitArithmetic 3.1 (board package, merge order 543).
- ArithmeticTensorPricesPartII §8.1 (open pull request #6991, merge order 519).
- PlanarPricesInPositiveCharacteristic §2.2 (open pull request #7654, merge order 522).

## Consumers

- **NoPatchRuleByDiagonalizationPartIII** (filed target #40844). It cites §§1(c), (e), 6(a)–(b), 10(a), 11, 12 (with its Comparison) and 13 for the routes of its parent labels, subtree totals and interval numbers, its name and sum schemes (class (NS)) and its block systems.
- **NoPatchRuleByDiagonalization** (design #41591). Its triage (D5) names §§1(c), (e), (f) and 12 as supplier or comparison. The submitted design takes environments and tests from PP §2.2 and could take the general form from here (D2).
- **PlanarPricesInPositiveCharacteristic §2.2(c)**, if this roadmap is placed before it (D2).
- **BooleanCircuitsAndBitArithmetic 3.1**, which is the gate-equation case of §10(a) (D3).
- **Any later roadmap on distributed graph algorithms**, leader election, or certification of graph properties: §§2–3 give the models and §§4–9 the standard schemes and bounds.

## Sources

| Key | Work | Where read | Licence class | Status | Cited for |
| --- | --- | --- | --- | --- | --- |
| GoosSuomela2016 | M. Göös, J. Suomela, Locally Checkable Proofs in Distributed Computing, Theory of Computing 12 (2016), art. 19, pp. 1–33, DOI 10.4086/toc.2016.v012a019 | publisher's open-access PDF (theoryofcomputing.org), CC-BY; supplied in answer to this job's references request | publisher-open | certified | §§1–5, 7–9 |
| Feuilloley2021 | L. Feuilloley, Introduction to local certification, DMTCS 23:3 (2021), #9, DOI 10.46298/dmtcs.6280 | arXiv:1910.12747v5, set under the journal's header with its page numbers, CC BY 4.0 | open-repository | certified | §§1–5, 7–9 |
| OAI26lib | openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal at commit 25d68c0: Map, SeparatorTree, SeparatorSpec, SeparatorBlock, SeparatorProgress | the publisher's own public repository (Apache-2.0), read as text | author-page | certified | §§1, 6, 10–13 (forms only) |

Every locator of the filed text was checked against these copies:

- the GS printed pages equal the PDF's pages;
- the F printed pages are those of the journal header in the arXiv copy;
- the Lean file-and-line locators agree at 25d68c0.

The suppliers' and comparisons' section numbers were checked on main and at the open heads, except that BCBA "§3(a)" is 3.1 in its package. No text is missing and no `needs-references.toml` is written.

## Risks

- **Ownership of the four-port case (D2).** PP §2.2 (open pull request, merge order 522) claims local certificates on port maps.
  - If the maintainer places this roadmap after PP, the special case of §12 is stated twice, and only PP can be changed to cite §12.
  - The NoPatchRuleByDiagonalization design currently cites PP §2.2 for environments and tests and does not cite this roadmap.
  - A placement decision is needed before the NoPatchRuleByDiagonalizationPartIII design cites §§11–13.
- **Instances over varying vertex sets.** Classes of instances (§2), views up to isomorphism (radius-r verifiers) and label size over all instances with n vertices need bundled instances and isomorphism invariance.
  - These are statable from Mathlib (`SimpleGraph.induce`, `SimpleGraph.Iso`), but `Suggested.lean` must keep them simple definitions with no sorry'd data.
  - Universe levels of the class F need care.
- **§9(c) is an outline (T2).** It rests on GS Theorem 6.1's proof and on GraphSymmetryAndCayleyGraphs §9.2, an asymptotic statement whose counting of classes is in its route.
- **Bounds of this roadmap's own.** The explicit inequalities of §9(a)–(b) are the roadmap's own, not the sources'. Their routes are complete (the four-cycle count is proved inside §9(b)). The sources prove only the o(log n) form, through a Bondy–Simonovits bound in GS.
- **Machine-written Lean sources.** The Lean files are unrefereed. They are cited for forms only, and line numbers move between commits, so cite by file and declaration.
- **Size of the specification.** It is large (13 sections, many with computed Checks). The design should keep the Checks and the filed locators and not restate supplier content.
