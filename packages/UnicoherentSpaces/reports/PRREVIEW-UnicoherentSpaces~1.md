# Review of UnicoherentSpaces (pull request #9267 at 8460ea7)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: two Tau Ceti lemmas that seven sections list as prerequisites do not exist in the pinned Tau Ceti, and the README never states them. The mathematics itself held up: every statement was recomputed by hand, including the cocycle theorem, the product lemma and the two converses that have no source, and none was found false; `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. Eilenberg's paper was read and its nine locators hold; Kuratowski's book and Stone's paper could not be read, so their locators are unchecked, and the human reviewers have three facts to weigh.

## R01 (P2) — Two Tau Ceti lemmas cited as prerequisites are not in the pinned Tau Ceti, and the README does not state them

An implementer working at the pins cannot find `TauCeti.frontier_connectedComponentIn_compl_subset_frontier` (on the *Needs:* lines of §2.5, §3.1, §3.4, §3.5, §3.6, §3.9 and §5.1, and under "From Tau Ceti", lines 227–573) or `TauCeti.nonempty_frontier_connectedComponentIn_compl` (§2.3 and §3.9). Since the README gives neither statement, the reader cannot tell what is assumed of them either, for instance whether the first needs local connectedness or a closed set.

I searched the pinned Tau Ceti (revision `f98bd9c`) for both names: neither occurs anywhere, and `TauCeti/Topology/ConnectedComponents.lean` has no lemma with those statements. The pull request's description says the same (they are newer than the pin). A roadmap consumes the libraries at the pins only.

The smallest repair is to cite what the pin has, or to state the two facts here. Both are short. For the second, Mathlib's `nonempty_frontier_iff` already gives it: in a connected space a component of `sᶜ` through `x ∉ s`, with `s` nonempty, is nonempty and not the whole space. For the first, the pinned `TauCeti.frontier_connectedComponentIn_subset_compl_interior` (same module) gives `frontier (connectedComponentIn sᶜ x) ⊆ closure s` in a locally connected space, and `closure (connectedComponentIn sᶜ x) ⊆ closure sᶜ` gives the other half; either cite that lemma and say so in one sentence, or add the statement "in a locally connected space, the frontier of a component of `sᶜ` lies in `frontier s`, for every set `s`" to §2.1 as a target and cite §2.1.

## C01 — The two-sides lemma of §2.4 holds without `s` nonempty

In §2.4 (line 204, and `hne : s.Nonempty` in `exists_isClosed_sides`) the hypothesis is not needed: for `s = ∅` one has `h = k = ∅`, the only component of `sᶜ` is the whole space, and `a = univ`, `b = ∅` satisfy the conclusion. Nonemptiness of `s` is used only inside the proof, to see that no component is of both kinds, and that step can be replaced by sending a component whose frontier is empty to `a`. Dropping the hypothesis would spare its callers (§2.5, §3.5, §5.1) a side goal; keeping it is harmless.

## C02 — Three declarations of `Suggested.lean` ask an implementer for nothing

`IsPreconnected.inter_of_union_eq_univ` is the class field with its arguments reordered (it closes with `exact UnicoherentSpace.isPreconnected_inter hsc htc hs ht h` on a copy of the file), and the two `example`s for `ℝ` and `ℂ` repeat the Check of §1.3 and are only as proved as the `sorry` in the instance they find. The README already presents the first as the dot-notation form of the field; saying the same in its docstring, and that the two examples are sanity checks of instance search, would keep a reader from counting them as targets.

## N01 — §1.2, §1.3 and §1.4 have no locator in the literature

The References give only Isabelle lemma names for §1.2 and §1.3 and nothing for §1.4. A textbook locator for "simply connected and locally path-connected implies unicoherent" would help a reader who wants the classical statement.

## Questions for the author

- The description asks for a source for the cocycle theorem (§5.2). It is equivalent to a statement about incidences: form the graph whose vertices are the components of `U` and of `V` and whose edges are the components of `U ∩ V`; every cocycle is a coboundary exactly when every edge is a bridge, that is, when the graph has no cycle. Does one of the incidence theorems of Stone's 1949 paper, or of his papers on multicoherent spaces, state this for covers by connected open sets? I could not read Stone's paper to check.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 the class | `X` empty; one point; `s = ∅`, `t = univ`; `Circle` | empty: not connected, so not unicoherent; point: yes; `s ∩ t = ∅` preconnected; circle: half-circles meet in `{1, −1}` | determines the object | none |
| 0.4 closed-set form | `s = ∅`; `s` two points in `ℝ` | `∅`: no nonempty `c`, preconnected; two points: `c`, `d` the points, not preconnected | true | none |
| 1.1 cocycle criterion | proof recomputed with `U = Dᶜ`, `V = Cᶜ`, `g` = indicator of `sᶜ` | on `s`: `a(c) = b(d)`; on `t`: `a(c) = b(d) + 1`; so `0 = 1` in `ℤ/2` | true | none |
| 1.2 simply connected spaces | `ℝ`, `ℂ`; `Circle` (not simply connected) | instance search finds both; lifting lemma at the pin needs exactly simply connected and locally path-connected | true, hypotheses match Mathlib's | N01 |
| 1.4 the circle | images of `[0, π]`, `[−π, 0]` under `Circle.exp` | closed arcs, union the circle, intersection `{1, −1}`: two points | true | N01 |
| 1.5 Eilenberg's criterion | `φ = 0` on `C`, `1` on `D` | on `C`: `g = c₁ = c₂`; on `D`: `g = c₁ + π = c₂ − π`; so `π = −π` | true with `NormalSpace` alone | none |
| 2.1 complements | `s = ∅`; `x ∈ s`; `c = ∅` in the union lemma | component = `X`, complement `∅`; component `∅`, complement `univ`; `a` or `b` empty | true with no hypothesis beyond preconnected space | none |
| 2.3 frontiers of components | closed disc in `ℂ`; closed arc in `Circle`; `x ∈ s` | frontier = circle (connected); two points (fails, space not unicoherent); empty frontier | true; Checks true | R01 (its *Needs:*) |
| 2.4 two sides | `s = ∅`; point of `s \ h` with a connected neighbourhood missing `h` | `s = ∅`: `a = univ`, `b = ∅` works; neighbourhood meeting a first-kind component would meet its frontier in `h` | true; `s` nonempty not needed | C01 |
| 2.5 converse of frontier theorem | `t = univ`; `X = ℝ`, `s = {0, 1}` | frontier of a component lies in `s ∩ t = h ∪ k`; `(0,1)` has frontier `{0, 1}`, not preconnected | true | R01 |
| 3.1 Phragmén–Brouwer | `a = ∅`; `Circle` with `a = {1}`, `b = {−1}`, `x = i`, `y = −i` | `a = ∅`: trivial; circle: joined off each point, not off both, so the property fails there | true; fails on the non-example | R01 |
| 3.3 open covers | `a = sᶜ`, `b = tᶜ` | disjoint closed, complements `s`, `t`; `(a ∪ b)ᶜ = s ∩ t` | follows from 3.2 | none |
| 3.5 the converse, both statements | locally connected: `w ∪ {z₁} ∪ e` off `h`; normal: `s \ (u ∪ v)`, `t \ (u ∪ v)` | `w` is clopen in `(frontier w)ᶜ`, so `w`, `e` not joined; complement of the union is `u ∪ v`, `x ∈ u`, `y ∈ v` | both true; normal case uses no local connectedness | R01 |
| 3.6, 3.7 separation by a component | `x ∈ s`; `k = ∅` | `k = closure {x}`: component of `x` in `kᶜ` empty; `k = ∅` impossible in a connected space | true | R01 |
| 3.8 disjoint frontiers | `A ∩ B = ∅`; `p`, `q ∈ A ∩ B` | empty set preconnected; component of `p` off both frontiers lies in `A` and in `B` | true (the Summary's "which meet" is not needed) | none |
| 3.9 definition with open sets | step 1 with `D = ∅`; nesting step; cover and intersection of `A ∪ E`, `B ∪ F` | `H = ∅`; `frontier D ⊆ C` and `⊆ Cᶜ` contradict; intersection `= A ∩ B`, union `= univ` | steps recomputed, no gap found; openness step read, not recomputed | R01 |
| 4.1 closed monotone images | `Y` a point; fibres empty | point: unicoherent; surjectivity excludes empty fibres, so fibres are connected as Mathlib's lemma requires | true | none |
| 5.1 sides of a component | `p = q = ∅` | `c = X`, `a = b = ∅`; in general `a₀ ∩ closure c = closure c ∩ p` misses `c`, so `a ∪ b = cᶜ` | true | R01 |
| 5.2 cocycle theorem | independent proof: each component `k` of `U ∩ V` is a bridge of the incidence graph, by 5.1 | `U₁ ⊆ k ∪ b'`, `V₁ ⊆ k ∪ a'`, every other component in one side; graph is a forest, potentials solve the cocycle | true for every discrete group | question |
| 5.3 logarithms | `g = u − a` on `pᶜ`, `v − b` on `qᶜ`; identity of `Circle` | agree on overlap since `b = a + n`; identity has no logarithm and the circle is not unicoherent | true | none |
| 5.4 retracts | pull back `(U, V, g)` along `r`, compose with `i` | `b∘i = a∘i + g∘r∘i = a∘i + g` | true; `Y` need not be locally connected | none |
| 5.5 products | `X` two discrete points, `Y = [0,1]`; `Y` a point; clopen set of good `y` recomputed | two intervals: property holds; on a box `N × M`, `M` connected, `a(x', ·)` constant | true; `X` needs no connectedness | none |
| 5.6 spheres | `n = 1` (excluded); `n = 2` | `S¹` not unicoherent; pinned `TauCeti.simplyConnectedSpace_sphere_euclideanSpace` has `2 ≤ n` and the same carrier | true | none |
| 5.7 unions of two subspaces | `Circle` as two arcs; `C = ∅` in the lemma | arcs meet in two points, hypothesis fails, conclusion fails; `κ = 0` | true; pasting on closed or open cover | none |
| 5.8 directed unions | `ι` one element; two indices with `sᵢ ⊆ sₖ` | reduces to `X` unicoherent; difference constant, `0` at `x₀` | true | none |
| Scope: Janiszewski's second theorem | closed unit disc, two closed half-circles | union = circle, complement = open disc (connected), intersection two points | the sentence is true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | no section cites another roadmap | — | — | library citations only; see R01 |

- Downstream use: the predicate `UnicoherentSpace` (§0.1), 3 clauses: connected space → Mathlib `ConnectedSpace`; closed preconnected sets → Mathlib `IsClosed`, `IsPreconnected`; conclusion → the class field. In `Suggested.lean`.
- Downstream use: the Phragmén–Brouwer property (§3.1), 4 clauses: unicoherent → §0.1; locally connected → Mathlib `LocallyConnectedSpace`; disjoint closed sets → Mathlib; components → Mathlib `connectedComponentIn`. In `Suggested.lean`; the README names no consumer roadmap and the roadmap's own headlines are its goal.
- Downstream use: continuous logarithms (§5.3), 3 clauses: unicoherent, locally connected → as above; `C(X, Circle)`, `Circle.exp` → Mathlib. In `Suggested.lean`.
- Headline theorems (simply connected spaces, frontier theorem and converse, Phragmén–Brouwer and converse, Stone's open-set form, closed monotone images, cocycle theorem with logarithms, products, retracts, unions): all stated in `Suggested.lean`; none declared not statable.
- Source locators checked against the text: 9 of Eilenberg (1936), Part I: the definition of §3 (= §0.1), Théorème 2 (§1.5, same construction with a distance quotient in place of Urysohn; Eilenberg1936 line 239–261), Théorème 3 (line 278), Théorème 4 (line 369), Théorème 5 (line 375), Corollaire 6 (`Rⁿ`, `Kⁿ`, `Sⁿ⁺¹` for `n ≥ 1`; line 330), Théorème 7 (line 334), Théorème 8 (line 342; its hypothesis on convergent sequences holds for increasing open sets), Théorème 16 (line 397); metric setting confirmed (line 74). All support the README. Lemma (8) and the 1935 paper not checked. Kuratowski and Stone: see `## Not verifiable`.
- Library declarations opened at the pins: 30 Mathlib names of "From Mathlib" (all present); 5 Tau Ceti names (3 present: `Set.closure_connectedComponentIn_inter_self` in `TauCeti/Topology/ConnectedComponents.lean`, `IsPreconnected.subset_of_disjoint_frontier` in `TauCeti/Topology/Frontier.lean`, `TauCeti.simplyConnectedSpace_sphere_euclideanSpace` in `TauCeti/AlgebraicTopology/Sphere/SimplyConnected.lean`; 2 absent, R01); also `IsPreconnected.disjoint_or_subset_or_subset_of_disjoint_frontier`, `TauCeti.janiszewski`, `TauCeti.not_isPreconnected_compl_union_of_not_isPreconnected_inter`, `IsSimplyConnected.hasContinuousLogOn`, each as the README describes it.
- Duplication: no declaration of the pinned Mathlib or Tau Ceti states unicoherence or any target; no other roadmap on main or open mentions unicoherence. Overlap check: read PoincareBendixson (main and its open revision); nothing shared (it owns `HasJordanSeparation`, this roadmap owns nothing about Jordan curves).
- Automatic checks: the dependency check reports `depcheck: 163 roadmaps, 875 edges, 0 problem(s)`; the section check reports `sections: 0 finding(s)`; `lake env lean` on `Suggested.lean`: 53 `sorry` warnings, nothing else. Elaborated types of all 53 declarations compared with the README: no lost binder, generality equal.
- One-tactic probe on a copy: the field restatement closes (C02); `exact?` finds nothing in the libraries for `Circle.exists_continuousOn_exp_eq` or `IsPreconnected.union_of_compl_eq_union`; `simp` with Mathlib's two closed-set lemmas does not close §0.4.
- Pull request text: title and description agree with the head (a new roadmap, `math.GN`, core; its remark that two Tau Ceti lemmas are newer than the pin is R01).
- Filed text: none found.

Source independence: 7 passages compared with 1 source (Eilenberg 1936: the definition, the proof of Théorème 2 against §1.5, and the statements of Théorèmes 4, 5, 7, 8, 16), none shared (the source is in French and the README restates); largest share Kuratowski, *Topology* II, 14 of about 27 locators; contents not compared, its table of contents unread; by the README's own locators its §57 I, II, III are spread over Layers 5, 1, 3, 2, 3, 5 in that order, so no one-to-one run.

Research link: The headline targets are the unicoherence theorems of Kuratowski (1929, 1968), Eilenberg (1936) and Stone (1949), as the README's References give them; inside Tau Ceti they are the general-space form of Janiszewski's first theorem in the plane separation files. Rests on the README and on Eilenberg (1936), Part I, read.

Scope: mainstream mathematics — general topology. Kuratowski, *Topology* II (Academic Press and PWN, 1968; venue from the README, not verified); Stone, Trans. Amer. Math. Soc. 65 (1949), by its DOI record; Eilenberg, Fund. Math. 26 (1936), pp. 61–112, text read. No cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Kuratowski, *Topology* II, §46 and §57 (sampled targets 0.1, 2.3, 4.1, and its side of 5.5, 5.7, 5.8): a book with no open copy; not requested further, not read.
- Stone (1949), §2.2, Theorem 1, Theorem 3, §4.2 (sampled targets 0.1, 2.3, 2.4, 3.3, 3.5, 3.8, 3.9): the publisher's archive refused the request (HTTP 403) for both the DOI page and the PDF; not read.
- Eilenberg (1936), lemma (8), and Eilenberg (1935), cited for the proof of Théorème 16: not opened.
- Sampled targets 1.2, 1.4 and 5.1 cite no source; they were checked as mathematics only (table above).
- The two Tau Ceti lemmas of R01 were looked for at the pin only, not on a newer Tau Ceti.
- Ownership against the board's packages: the index lists none under review.

Automatic checks set aside as false positives: the check against `sorry` in the body of an instance flagged `SimplyConnectedSpace.unicoherentSpace` and `UnicoherentSpace.prod`; both are instances of a `Prop`-valued class, so they are theorems written as instances and carry no data.

## Source issues

- none

## For the human reviewers

- Licence: the description says every target is proved in the author's private Lean development, which the roadmap does not cite; the References list the Isabelle/HOL lemmas (`HOL-Analysis.Further_Topology`) that correspond to about fifteen targets. Names and statements here differ from Isabelle's.
- Provenance: by the References (Eilenberg entry) and the description, §1.1, §5.1, §5.2 and the second statement of §3.5 are in no cited source; they are the roadmap's own formulations of classical results. I proved each independently and found them true.
- Not tested: Kuratowski's *Topology* II has the largest share of the locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it; the same holds for Stone (1949). Eilenberg (1936) was compared.
