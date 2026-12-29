# Review of CutPointsAndDendrites (pull request #9923 at 2d662b5)
**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false, and every supplier citation and library name resolves. Each statement was recomputed on degenerate cases, and the routes for the T₁ forms of the arc and circle theorems and for §§1.5, 2.2, 2.3 and 6.4, which the cited books do not state in this generality, were followed step by step. There are two small corrections and no format note, none blocking. Only one source text (Zarankiewicz) could be read legally, so the book locators are unverified; that, and a comparison of `Suggested.lean` with the public Lean developments the README lists, are left to the human reviewers.

## C01 — `Suggested.lean` states every named target of the README, including statements that unfold a definition, so it does not single out the theorems the finished roadmap is tested against

An implementer reading the file as the acceptance test finds 69 declarations of equal standing, and the module docstring says so ("Every named target of the README has a signature here"). Several ask for nothing beyond the definition: `Set.Separates.symm` closes by destructuring the hypothesis and swapping the two sets; `HasMengerOrderLE.mono` by one application of transitivity to the bound on the frontier; `Set.Separates.notMem_left`, `notMem_right` and `ne` are read off the equation `u ∪ v = sᶜ` and the disjointness. The instance `DendriteSpace.pathConnectedSpace` closes with `pathConnectedSpace_iff_connectedSpace.mpr inferInstance` once the instance before it is given (probed on a copy; `infer_instance` alone does not close it, nor the other three instances).

The smallest repair: say in the module docstring which declarations are the headline theorems (boundary bumping, non-cut points, the arc and the circle, local path connectedness, the three characterisations of §6.4, order and components, branch points), and either mark the definitional ones as sanity checks of the two definitions or leave them to the README, which already states each as a bullet.

## C02 — The description names ArcwiseConnectedness as a supplier and not UnicoherentSpaces

The description says ArcwiseConnectedness "supplies the characterisation of the interval among ordered spaces", and mentions `UnicoherentSpace` only as vocabulary. The head also takes UnicoherentSpaces §2.1 (in §§0.2, 2.1, 2.2 and 3.3) and §0.1 (in §§5.4 and 6.5), so the roadmap cannot be scheduled before that one. A sentence such as "It takes §§0.1 and 2.1 of UnicoherentSpaces and §§1.2, 4.1 and 4.2 of ArcwiseConnectedness, both on main" would state it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `Set.Separates` and its bullets | `ℝ`, `s = {0}`; the comb with two limit points, `s = ∅`; `p = q`; `p ∈ s` | `ℝ`: separated iff opposite signs. Comb: every clopen set containing `(0,0)` contains `(0,1)`, both are components. `p = q`, `p ∈ s`: false | holds; the Check separates it from "different components" | none |
| 0.2 separation order | `ℝ`, `p=0,q=1`; circle; `p = q`; `x = q` as lower element | `E = [0,1]`; `E = {p,q}`; `E = {p}`, `<` empty; `{q}` separates `p` from no `y ∈ E` | linear order, `p` least, `q` greatest; rays are `E ∩ u x`, `E ∩ v x`, open in T₁ | none |
| 1.1 boundary bumping (five forms) | `s = univ`; `closure s = univ`, `s ≠ univ`; the T₁ non-Hausdorff comb with `p`, `q` | `s = univ`: closure of complement empty. Dense `s`: `frontier s = (interior s)ᶜ ≠ ∅`. T₁ example: compact, connected, component of `p` is `{p}`, interior point | holds; hypotheses needed | none |
| 1.2 locally connected form | `x ∈ closure sᶜ`; the locally compact comb with `{0} × (1/2,1]` | first case trivial; example: component `{0} × (1/2,1]` closed, misses `{y ≤ 1/4}` | follows from the cited Tau Ceti theorem with `U = univ`, `S = closure sᶜ` | none |
| 1.3 irreducible subcontinua | `s = ∅`; `s = {a,b}` in the circle | minimal set `∅`; two minimal arcs | holds; signature has `k ⊆ l` and `Minimal` | none |
| 1.4 finite frontiers | `v = univ`; `frontier v = ∅`, `v ≠ univ`; `{0} ∪ {1/n}`; the square | `v = univ`: `X` itself. Empty frontier forces `v` clopen, so `univ`. Sequence: not connected, conclusion fails | holds for preconnected regular spaces | none |
| 1.5 failure of local connectedness | closed topologist's sine curve | `k = {0} × [-1,1]`; pieces of the graph meet any two open sets meeting `k` | route checked: cluster point contains `p`, lies in `f`, meets `frontier f` | none |
| 2.1 non-cut points | `v = ∅`; one-point space; `[0,1]`; `ℝ`; `[0,1)` | `v = ∅`: a non-cut point other than `x` exists. `[0,1]`: `{0,1}`; `ℝ`: none; `[0,1)`: `{0}` | holds; third statement true for `X` empty or a point | none |
| 2.2 countably many points | `m = {x}`; circle with segments; non-separable hedgehog on a circle | one point; the attachment points; all points of the circle | `u x` pairwise disjoint, nonempty, open | none |
| 2.3 disjoint closed cuttings | points of `(0,1)` in `[0,1]`; midpoints of the countable fan; `c i = ∅` | every index works; countable fan: none works; empty `c i` excluded by its complement | `u i ∩ u j` clopen and misses `v i ≠ ∅` | none |
| 3.1 order theorem | `a = b`; three-point non-T₁ space; lexicographic square | `a = b` forces one point; three-point space: non-cut points `{0,2}`, not an order topology | holds | none |
| 3.2 arc | lexicographic square; `[0,1]` | square not separable; `[0,1]` has non-cut points `0,1` | ArcwiseConnectedness §1.2 applies: nontrivial since `a ≠ b` | none |
| 3.3 circle | one point; `[0,1]`; glued lexicographic square; two-point T₁ space | vacuous, excluded by `Nontrivial`; `(0,1)` connected; not separable; discrete, not connected | route steps 1–5 checked for T₁ | none |
| 4.1 local path connectedness | sine curve; open subspace | sine curve not locally connected; open subsets completely metrizable (Mathlib) | reduction to connected open sets valid | none |
| 4.2 arcs | sine curve with `(0,1)`, `(1, sin 1)`; `x = y` | irreducible, not an arc, not locally connected; excluded by `x ≠ y` | ArcwiseConnectedness §4.2 needs Hausdorff: metrizable | none |
| 5.1 `DendriteSpace` | empty; point; `[0,1]`; circle; null fan; harmonic fan | not connected; yes; yes; no; yes; not locally connected | Prop-valued class, real body | none |
| 5.2 arcs determined by ends | circle; harmonic fan | two arcs; one arc | holds without compactness | none |
| 5.5 disjoint connected sets, finite frontiers | circle half-arcs; null fan at origin; `s = ∅` | two points; frontier count unbounded but finite; closure empty | `frontier v ⊆ ⋃ kᵢ`, one point each | none |
| 5.6 monotone images | `[0,1] → circle`; `[0,1] →` indiscrete pair | fibre `{0,1}` not connected; image not Hausdorff | holds | none |
| 6.1 `HasMengerOrderLE` | `[0,1]`; circle; origin of null fan; one point; `n = 0` | ends `≤ 1`, interior exactly `2`; `2`; no `n`; `0`; clopen neighbourhood forces `univ` | definition distinguishes order from component count (circle: 2 vs 1) | none |
| 6.2 order and components | `n = 0`; `n = 1`; circle | `{x}ᶜ = ∅` iff order `≤ 0`; non-cut iff end point; order 2, one component | first half needs only compact T₂; converse fails on circle | none |
| 6.3 end and branch points | `[0,1]`; point; triple argument with `x' ≠ x` | ends `0,1`; end point; two of three points share a component of `{x'}ᶜ` | injection into triples of a countable dense set | none |
| 6.4 three characterisations | point; sine curve; circle | all three hold; no separating point on limit segment; none holds | each converse followed through §§1.4, 1.5, 2.2, 2.3 | none |
| 6.5 two characterisations | sine curve; disjoint closed sets; one set empty | both properties, not locally connected; intersection empty, preconnected | equivalence with hereditary unicoherence holds in any space | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | UnicoherentSpaces §2.1 | yes, on main | yes | `c = {x}`, no separation axiom assumed there |
| 2.1 | UnicoherentSpaces §2.1 | yes | yes | |
| 2.2 | UnicoherentSpaces §2.1 | yes | yes | |
| 3.2 | ArcwiseConnectedness §1.2 | yes, on main | yes | the arc among ordered spaces; nontrivial, compact, connected, separable |
| 3.3 | UnicoherentSpaces §2.1 | yes | yes | applied in the subspaces `{p}ᶜ`, `{q}ᶜ` |
| 4.2 | ArcwiseConnectedness §4.2 | yes | yes | Hausdorff, path-connected; open connected sets of a locally path-connected space |
| 5.2 | ArcwiseConnectedness §4.1 | yes | yes | subarcs |
| 5.4 | UnicoherentSpaces §0.1 | yes | yes | the class |
| 5.6 | ArcwiseConnectedness §4.1 | yes | yes | subarcs, first hitting |
| 6.5 | UnicoherentSpaces §0.1 | yes | yes | |

- Source locators checked against the text: 1 (Zarankiewicz, Théorème 9, printed p. 140, Zarankiewicz line 478: connected subsets of Euclidean spaces, as the README says). The 15 sampled targets cite books that could not be read.
- Library declarations opened at the pins: 24 of Tau Ceti (all those of the contracts, with hypotheses read for `exists_isCompact_isPreconnected_between`, `IsClosedMap.isConnected_preimage`, `exists_mem_inter_closure_connectedComponentIn_sdiff`, `isJordanCurve_range_union_range_of_inter_eq_pair`), 34 of Mathlib, including the Vietoris topology and compactness of `NonemptyCompacts`. `UnicoherentSpace` is absent from the pinned Tau Ceti, as the module docstring says.
- Cross-roadmap citations resolved: 10 of 10 (table above).
- Dependency check: `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning. The elaborated types of all 69 declarations were compared with the README; none lost a binder. One-tactic probe: see C01.
- Downstream use: arc theorem (§3.2), 6 clauses: compact, connected, T₁, separable → Mathlib classes; exactly two non-cut points → `IsPreconnected {x}ᶜ` written out; homeomorphism onto `unitInterval` → Mathlib. Circle theorem (§3.3), 6 clauses: the same and `Circle` → Mathlib. Characterisation (§6.4), 5 clauses: metric continuum → Mathlib classes; `DendriteSpace` → §5.1 with `TauCeti.IsJordanCurve`; separation → §0.1; end point → §6.1. All stated in `Suggested.lean`.
- Duplication: nothing of Layers 0–6 is in the pinned Mathlib or Tau Ceti (searched by object: cut points, boundary bumping, dendrites, order of a point, local path connectedness of complete spaces); no other roadmap declares these names. The automatic semantic search of the library was unavailable.
- Overlap check: read ArcwiseConnectedness, UnicoherentSpaces; nothing shared. ArcwiseConnectedness excludes the cut-point characterisations and dendrites by name; UnicoherentSpaces owns `UnicoherentSpace` and writes separation of two points by a closed set as membership in a component, which §0.1 here compares with `Set.Separates`. AbsoluteRetractsAndExtensors (open) uses dendrites as an example with the same definition and declares nothing.
- Filed text: none found.

Source independence: 1 passage compared with 1 source, none shared; largest share Nadler, about 29 of 79 locators; contents not compared: the text and table of contents of Nadler could not be read. The layers are not one per chapter by the locators alone: Layer 1 draws on Nadler 5.4–5.7, 5.12 and 10.16, Layer 4 cites no Nadler.

Research link: Dendrites and the cut-point characterisations of the arc and circle are the base of continuum theory (Nadler 1992; Illanes 2025) and are used for Peano continua, absolute retracts (the open AbsoluteRetractsAndExtensors cites dendrites) and boundary correspondence in Tau Ceti's Jordan-curve modules; rests on the README and the pinned library.

Scope: mainstream mathematics — general topology (continuum theory). Headlines are stated in Nadler (Dekker 1992), Kuratowski (Academic Press/PWN 1968), Hocking–Young (Addison-Wesley 1961), Whyburn (AMS Colloquium 28, 1942; DOI resolves to the AMS), Zarankiewicz (Fund. Math. 9, 1927; read at the journal's archive). No cited work is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Nadler, Illanes, Kuratowski, Hocking–Young, Whyburn, Willard, Menger, Ważewski, McDowell–Wilder: no legal copy found (publisher pages and open archives tried); every locator into them, including those of the 15 sampled targets, is unchecked.
- The wording and the arrangement of the README against Nadler, for the same reason.

Automatic checks set aside as false positives: the scan for `sorry` in the body of an instance flagged four instances of proposition-valued classes (`DendriteSpace unitInterval`, complete metrizability, local path connectedness and path connectedness of a dendrite); these are theorems, not data.

## Source issues

- none

## For the human reviewers

- Licence: the README's references list five public Lean developments (Apache 2.0) that prove many of these theorems; the description says nothing was taken from them. `Suggested.lean` was not compared with them.
- Not tested: Nadler, *Continuum Theory* carries the largest share of the locators (about 29 of 79) and could not be read; wording and arrangement were not checked against it.
- The arc and circle theorems for T₁ spaces, and §§1.5, 2.2, 2.3 in the stated generality, have no source at that generality (the README says so); their routes were checked in this review, not against a text.
