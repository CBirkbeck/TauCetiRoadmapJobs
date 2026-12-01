# Review of IndecomposableContinua (pull request #3404 at 7c32404)

**Verdict:** accepted

**Summary.** Accepted: every stated result was re-derived at the generality stated (degenerate spaces included) and none is false, misstated or already in the pinned libraries; `Suggested.lean` elaborates with `sorry` as its only warning and states all ten headline theorems. There are two small corrections and three format notes, none blocking. Three of the six sources (Bankston, Eberhart, Sturm), which carry 23 of the 26 locators, could not be read from a place the project's rules accept, so their locators are unverified; that, the standing of those sources, and a resemblance to a credited outside formalisation are left for a human to decide.

## C01 — The scope section describes PlanarTopology, a roadmap that is not on main and that the project does not let roadmaps cite

In "Related roadmaps" of the scope section (README lines 460–465) two sentences report what PlanarTopology says about "a separate future roadmap" and list what that roadmap "would build". PlanarTopology exists only as an open pull request, and it is on the project's list of roadmap names that are not to be cited, so a reader of main finds no roadmap of that name; the sentences also describe another text's plans, which can change without this README changing. What they say is accurate at that pull request's head (its section "Roadmap-for-a-roadmap: continuum theory and wild plane topology" does list the boundary-bumping lemma), so nothing mathematical is at stake.

The smallest repair is to drop the two sentences from "PlanarTopology states no continuum theory" to "indecomposable continua are not on it"; the ownership of 1.1 is already stated in the first paragraph of the section.

## C02 — The second Check of 2.3 announces that compactness is not assumed, but its example is compact

In the Checks of 2.3 (README lines 213–216) the sentence "Neither compactness nor a separation axiom is assumed" is followed by the Sierpiński space, which is finite and hence compact: the example shows only that no separation axiom is needed. A reader looking for evidence that the theorem holds without compactness finds none.

Either say "No separation axiom is assumed", or add a non-compact instance. One that works: `ℕ` with the open sets `∅`, `ℕ` and the initial segments `{0, …, n − 1}`. The closed sets are `∅` and the final segments `[n, ∞)`; any two nonempty closed sets meet, so the space is connected, and it is second countable and not compact (the initial segments cover it with no finite subcover). Two proper closed sets `[n, ∞)`, `[m, ∞)` with `n, m ≥ 1` miss `0`, so the space is not decomposable. The composant of `0` is empty and that of `p ≥ 1` is `[1, ∞)`, a closed set containing no nonempty initial segment, hence nowhere dense and meagre.

## N01 — The main results have no locator into a published text

All locators but three point to two sets of lecture notes and a master's thesis. Boundary bumping, the interior criterion, the density and disjointness of composants and the three-point criterion are in the standard textbooks (Nadler's *Continuum Theory*, Chapters V and XI; Kuratowski's *Topology II*, §48, the reference Lipham gives on p. 1 for the two composant facts). Adding one such locator per target would give each a citable published source. I did not open either book, so I name no theorem numbers.

## N02 — 4.1 would hold verbatim over a directed index

The route of 4.1 uses nothing special to `ℕ`: the sets cut out by finitely many bonding relations are again a directed family of continua, and Tau Ceti's nonemptiness theorem in `TauCeti.Topology.Compactness.InverseSystem` is already stated over a directed preorder (`TauCeti.exists_forall_map_eq_of_compact_t2`). The authors may wish to say in the scope section that the sequential form is the one the Knaster continua and solenoids need, or state 4.1 over a directed index; 4.2 and 4.3 are naturally sequential.

## N03 — The Lean section comment for Layer 4 differs from the README heading

`Suggested.lean` line 102 reads "Layer 4: inverse limits"; the README has "Layer 4: inverse limits and Knaster continua".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 boundary bumping | `U = ∅`; `U` dense proper; the comb `{0}×[0,1] ∪ {1/n}×[0,2] ∪ (0,1]×{2}`, `U = {y < 3/2}` | vacuous; component `X`, frontier `X \ U ≠ ∅`; comb: component `{0}×[0,1]`, frontier `{(1/n, 3/2)}`, disjoint | true; Check true; route closes (`Q = O ∩ U` clopen) | none |
| 1.2 interior criterion | one point; Sierpiński; discrete 2 and 3 points; arc | one point: no/no; Sierpiński: no / `int {0} = ∅`; discrete 3: not decomposable but `{a}` open (not connected, excluded); arc: yes/yes | iff holds both ways for connected spaces without separation | none |
| `IsDecomposable` | empty space; one point; discrete 2 points | false; false; true (`{a} ∪ {b}`) | matches README Conventions | none |
| `composant` | one point; arc at `0`, `1/2`, `1`; wrong variant allowing `A = X` | `∅`; `[0,1)`, `[0,1]`, `(0,1]`; variant gives `X` always | definition is the literature's; Check excludes the variant | none |
| 2.1 density | one point; arc; route with `U = (closure W)ᶜ` | `∅` not dense (hypothesis needed); all three dense; `C ∌ q`, `C ∩ frontier U ⊆ V` | true | none |
| 2.2 equal or disjoint | arc (decomposable); one point; discrete 3; Sierpiński | `[0,1)` vs `[0,1]` meet and differ; `∅ = ∅`; singletons disjoint; `{0}` vs `∅` disjoint | true with no topology hypotheses; proper-ness of `C ∪ A ∪ B` from non-decomposability | none |
| 2.3 meagre | discrete 3; Sierpiński; `ℕ` with initial segments open; one point | `{a}` open, not meagre (connectedness needed); `{0}`, `∅` meagre; `[1,∞)` nowhere dense; `∅` | true | C02 |
| 2.4 `𝔠` composants | one point; discrete 3; arc | 1; 3; 3 composants, so each hypothesis is needed; `(x, ·)⁻¹' G = composant x` matches the Kuratowski–Ulam section | true (Mazurkiewicz; Lipham line 85); route's suppliers match hypothesis by hypothesis | none |
| 3.1 three points | one point; arc; decomposable `X` with `a = b` | `a=b=c`, composant `∅`: both sides true; arc: only `{0,1}` irreducible, no triple; `a ∈ composant a` when decomposable | iff holds; easy direction needs no hypothesis | none |
| `inverseLimit`, 4.1 | identities on the arc; constants `c n` | constant sequences (an arc); the single point `(c 0, c 1, …)` | compact and connected; retraction onto `S m` fixes `S m` | N02 |
| `IsIndecomposableMap`, 4.2 | identity of arc; identity of an indecomposable continuum; `A = B = X` | `[0,1/2]`, `[1/2,1]` neither onto: not indecomposable; one of `A`, `B` is `X`: indecomposable; surjective | steps 1–4 close; images under `π (n+1)` closed, connected, cover | none |
| `knasterMap` | `p = 0, 1, 2, 3`; `t = i/p`; `t = 1` | `0`; identity; `1 − |2t − 1|` (at `1`: fract `0`, value `0`); `3t`, `2 − 3t`, `3t − 2`; `0` for even `i`, `1` for odd `i` | formula agrees with the affine description for `p ≥ 1` | none |
| 4.3 Knaster continua | `p n = 0`; `p n = 1`; `p n = 2`; cover `[0,a] ∪ [b,1]`, `b ≤ a` | point; arc (decomposable, bound needed); fixed points `0`, `2/3`; `a ≥ 1/p`: `[0,1/p]` onto, else `[1/p,2/p] ⊆ B` onto | true for `p n ≥ 2` | none |
| Example: locally connected ⇒ decomposable | arc | component of `p` in `V` open; its closure misses `q` | true | none |
| Example: monotone images | first projection of the buckethandle | monotone: preimages of a decomposition decompose; projection onto arc is not monotone | true; DarjiKato line 157 | none |
| Example: dyadic solenoid | circle `= A ∪ B`, arcs | one arc has length `≥ π`, its square is the circle | squaring is an indecomposable map | none |
| Scope: PlanarTopology sentences | its open head | lists boundary bumping under a "future roadmap" section | accurate, but names a roadmap not to be cited | C01 |

- Source locators checked against the text: 4 of 26 (Lipham lines 21–26 and 85–91; DarjiKato lines 151–158; CKP lines 16–24 and 74–98). The other 22 are in texts that could not be read.
- Library declarations opened at the pin: `TauCeti/Topology/Continuum.lean:95` (`isConnected_iInter_of_directed`), `TauCeti/Topology/ConnectedComponents.lean:106, 198`, `TauCeti/Topology/Baire/KuratowskiUlam.lean:205`, `TauCeti/Topology/Baire/Mycielski.lean:224`, `TauCeti/SetTheory/Descriptive/Antichain.lean:201`, `TauCeti/Topology/Bases.lean:40`, `TauCeti/Topology/Compactness/InverseSystem.lean:136`; Mathlib `Topology/Separation/Regular.lean:808, 863`, `Topology/Connected/Clopen.lean:113, 403`, `Topology/Connected/Basic.lean:460`, `Topology/Algebra/Order/Floor.lean:231`, `Topology/GDelta/Basic.lean:241`, `Topology/Baire/BaireMeasurable.lean:99`, `Topology/Order/IntermediateValue.lean:478`. All exist with the hypotheses the README states.
- Duplication by object: no composant, decomposability predicate, boundary-bumping statement, topological sequential inverse limit or Knaster map in the pinned Mathlib or Tau Ceti (`PadicInt.inverseLimit` is a subring; `IsClosed.exists_isOpen_isCompact_closure_disjoint_frontier` is a different statement).
- Cross-roadmap citations resolved: ReLUNetworkExpressivity 5.1 on main (`tent`, equal to `1 − |2t − 1|` on `[0, 1]`); PeanoContinuaAndHahnMazurkiewicz, ArcwiseConnectedness and PlanarTopology at their open heads (each described accurately; none a supplier).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else. No `variable` block is used, so every binder is in each signature; the fifteen elaborated types were compared with the README statements and agree.
- One-tactic probe (`rfl`, `simp` with the five definitions unfolded, `infer_instance`, `trivial`) on a copy: none of the ten theorems closes. All ten headline theorems are stated; none is unstatable.
- Pull request text: title and description agree with the head (a new roadmap, 10 theorems, 5 definitions, no supplier roadmap).

Overlap check: read PeanoContinuaAndHahnMazurkiewicz, ArcwiseConnectedness, CantorSetAndCompactMetricSpaces, BorelEquivalenceRelations; nothing shared (BorelEquivalenceRelations consumes the same Tau Ceti Kuratowski–Ulam and Mycielski theorems; neither roadmap owns them).

Source independence: 8 passages compared with 3 sources (Lipham, DarjiKato, CKP), none shared (longest common run 4 words); largest share Bankston, 10 of 26 locators; contents compared with Bankston: not possible, its text and table of contents could not be read, nor those of Sturm and Eberhart. By the locators alone the layers do not follow Bankston's order (Layer 1 cites Lectures 30 and 29, Layer 2 Lecture 28, Layer 3 exercises of 27 and 28) and Layers 1–3 fall inside one chapter of Sturm, with the order forced by 1.1 → 2.1, 1.2 → 2.3, 2.2 and 2.3 → 2.4 → 3.1.

Research link: Mazurkiewicz (1927) on the number of composants, which Lipham (arXiv:1611.02303) uses to obtain dense widely-connected subsets; Knaster continua as the class of Rogers (1970) in Charatonik–Krupski–Pyrih; monotone images in Darji–Kato (arXiv:1504.08341). Rests on the README's sources and the three texts read.

## Not verifiable

- Bankston, *Metric Topology* notes (Propositions 28.4, 29.1, 29.2, 30.2, Remark 28.5, Exercises 27(2), 28(4), 28(6), Lecture 27): the sources service refused the URL in the README as an author's page (the path carries only a given name); no other legal copy sought.
- Eberhart, *Bucket handles and solenoids* (Theorems 1.2, 2.1, 2.3, Corollaries 2.4, 2.5): refused for the same reason.
- Sturm, Auburn thesis (Theorems 1.4, 1.6, 1.8, 1.11, 1.13, 1.15): the university's thesis repository is in no licence class known to the service.
- CKP §3.2.1: the formulas of the page are images and are absent from the extracted text, so the buckethandle's bonding map `1 − |2t − 1|` and the section number were not read there; the definition of the class and the description of the maps `w_p` were (CKP lines 16–24, 74–98).
- Mazurkiewicz (1927): cited through Lipham, as the README says; not opened.
- The statements of the affected targets (1.1, 1.2, 2.1–2.3, 3.1, 4.1–4.3) were each proved independently in the adversarial pass, so only the locators, not the mathematics, are unverified.

## Source issues

- none

## For the human reviewers

- **Scope.** 23 of 26 locators point to unrefereed texts: two sets of lecture notes (Bankston, Eberhart) and a master's thesis (Sturm). The theorems are classical (Mazurkiewicz 1927; Kuratowski, *Topology II*, §48, per Lipham line 26); no textbook locator is given.
- **Licence.** The Bankston and Eberhart PDFs sit under `~paul` and `~carl` on university servers; the sources service could not confirm these as the authors' own pages. Sturm's thesis is on Auburn's thesis repository, a host in no known class.
- **Licence.** `composant` and theorem 2.1 of `Suggested.lean` have the name, hypotheses and conclusion shape of `composant` and `dense_composant` in `Arthur742Ramos/Math-Formalization`, `topology/composants/Foundations.lean` (Apache-2.0, commit 713ee0f); the definition's body differs; README lines 481–502 credit it.
- **Not tested.** Bankston has the largest share of locators (10 of 26); its text and table of contents were unreadable, so wording and arrangement were not compared with it, nor with Sturm or Eberhart.
