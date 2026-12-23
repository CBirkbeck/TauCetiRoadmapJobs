# FIX-RT-LocalCertificationOfGraphProperties~1

Repair of red-team round 1 (passes a and b) of the package LocalCertificationOfGraphProperties. Pass a raised no finding (C01, C02, N01–N03); pass b raised one finding (F01, P2) and C01–C03, N01, N02. Every item is settled below; the two N01 notes coincide and are settled once.

## RT-LocalCertificationOfGraphProperties~1b/F01 (P2) — applied

Old (3.5, fourth Check): "With X empty no instance has a vertex, every verifier is vacuously a scheme for (i) on F with s(n) = 0, …". New: with X empty the only instance is the empty one, so F is empty or consists of it; F empty: every verifier is a scheme, s ≡ 0, and 4 > (2/3)√n fails from n = 36; F = {empty instance}: no scheme. A clause covers Y empty.

Evidence that the finding holds. By 1.5 a labelling is accepted when it is accepted at every vertex, so on the instance with no vertex its only labelling, the empty one, is accepted. That instance has 0 vertices, an even number, so it is not in property (i), and soundness fails for every verifier on a class F that contains it. With X empty, vertex inputs V → X force V = ∅, so this is the only instance up to isomorphism, and F (closed under isomorphism, 1.5) is either empty or the class of that instance. The old sentence is true only in the first case. Values: at r = 0 and q = 1 the left side is (2^1)^2 = 4; (2/3)√36 = 4, so the inequality fails at every n ≥ 36 (at the odd n = 37 the right side is 4.055). With Y empty no instance has an edge (edge inputs E(G) → Y), so again F contains no cycle and the empty class fails in the same way. That clause is new and was checked in the same way.

The Lean statements of 3.5 already carry `[Nonempty X]` and `[Nonempty Y]` (elaborated types below); they are unchanged.

Pattern: I looked for other statements that a class containing the empty instance would falsify. 2.1, 2.2, 3.1–3.3 and 3.6 take connected graphs, which are nonempty (Mathlib `SimpleGraph.Connected`). 2.6(c), 4.5 and 4.6 assume exactly one marked vertex or root. 1.7 ("no local test certifies …" on connected port maps, which include the empty map) stays true. In 1.8 the empty instance has the empty solution, as local checkability forces. The second Check of 4.5 already treats the empty map. So nothing else changes.

## RT-LocalCertificationOfGraphProperties~1a/C01 (small correction) — applied

Old: `SumScheme` had the field `Label : Type`, and 4.6 said "with labels in a type of the lowest universe". New: `Label : Type*`, so the structure is universe-polymorphic in its labels (`SumScheme : ℕ → (A : Type u_1) → … → Type (max u_1 (u_2 + 1))`), and 4.6's Lean sentence now says that the labels lie in a type of any universe, so the rows over a monoid of any universe are labels.

Check: a scratch file built `SumScheme 4 A ⊤ Set.univ` for `A : Type 1` with `Label := Row 4 A`, `test := SumCheck`, `total := fun c => c.2.2`, and it elaborated (its `unique` and `sound` fields were left as `sorry`, in scratch only). The four theorems of 4.8 and `BlockSystem.Test` elaborate unchanged, so the filed form of 4.8 for rows over any commutative monoid is now a case of `BlockSystem.existsUnique_test`. The vertex types of (U) and (S) stay in `Type`, as the 4.8 sentence says.

## RT-LocalCertificationOfGraphProperties~1a/C02 (small correction) — applied

Old (3.5, second Check): "For (i) at an even n no instance has n vertices". New: "For (i) at an even n no instance of the property has n vertices". F contains the even cycles, so the old sentence was false of F. At even n the family in s(n) is empty, so s(n) = 0, and 4 > (2/3)√36 = 4 fails, as before.

## RT-LocalCertificationOfGraphProperties~1a/N01, RT-LocalCertificationOfGraphProperties~1b/N01 (format note) — applied

Old: Layer 4 opened at 4.2 with no word about 4.1. New: the layer's opening paragraph ends "The section number 4.1 is not used; the triangular lemma is cited under Scope and ownership instead of being stated here." No section is renumbered. A sentence saying that the number is not used also keeps a later unit from taking 4.1.

## RT-LocalCertificationOfGraphProperties~1a/N02 (format note) — applied

Old (Scope and ownership): "(its §1.2)", "(§1.3)", "(§1.4)", "(§§2.1–2.3)", "(§6.1)", "(§6.2)", "its §1.3", "its §1.4" in the bullet on NoPatchRuleByDiagonalizationPartIII, and "1.1–1.2" in the bullet on ExpanderConstructions. New: each now carries its roadmap's name (`NoPatchRuleByDiagonalizationPartIII §1.3`, `ExpanderConstructions §§1.1–1.2`, …). Same pattern repaired in the bullets on GraphSearchStructure ("its §§1.1, 1.2 and 2.1") and SpanningTreesAndShortestPaths ("its §§3.4 and 3.6").

## RT-LocalCertificationOfGraphProperties~1a/N03 (format note) — applied differently

Old: the `version_note` of GoosSuomela2016 in `sources.toml` ended "…pages 1-33; supplied in answer to this job's references request. Cite by …". New: "…pages 1-33. Cite by …". The `resolution` field stays.

Why `resolution` stays: it is a field of the manifest schema (`tauceti-roadmap-sources/v1`) that the board sets: the comment that answered a references request. The worker reads it to recognise answered requests, to merge the board's main manifest into a package's, and to limit re-requests. Removing it in a package would be undone by that merge and could reopen a settled request. It is bookkeeping in the board's manifest, not text of the roadmap, and no README or Lean file mentions it.

## RT-LocalCertificationOfGraphProperties~1b/C01 (small correction) — applied

Old (3.6 route): "… is symmetric exactly when G₁ ≅ G₂, as an automorphism other than the identity exchanges the two copies." New: the same, followed by the reason. The k + 1 edges of the joining path are bridges with k + j and 2k − j vertices on their two sides (0 ≤ j ≤ k), while a bridge inside a copy cuts off fewer than k vertices of it. So an automorphism maps the path onto itself. If it fixes the path, it is the identity on each copy; if it reverses it, it carries one copy onto the other.

Check: removing the path edge after j path vertices leaves the first copy and j path vertices on one side (k + j vertices) and 2k − j on the other. A bridge inside a copy separates a part that misses the copy's attachment vertex, so that part has at most k − 1 vertices. An automorphism keeps bridges and the sizes of their sides, so it permutes the path edges, hence fixes or reverses the path on k + 2 vertices. The component of k + 1 after the path edges are removed is the first copy. The source leaves this step to "the construction" ([GS] proof of Theorem 6.1, p. 17; GoosSuomela2016 line 707). Instances: k = 1 gives P₃ with sides (1, 2) and (2, 1), and the reversal swaps the two copies; for an asymmetric G₁ on 6 vertices, inner bridges cut off at most 5 vertices against at least 6. The statement of 3.6 and its Lean form are unchanged.

## RT-LocalCertificationOfGraphProperties~1b/C02 (small correction) — applied

Old (Exact supplier contracts, NoPatchRuleByDiagonalizationPartIII §1.1): "… cited in Scope and ownership as the statement of …". New: "… not used by any route above, and cited in Scope and ownership for comparison, as the statement of …". The entry stays, since filed §10(a) is carried as this citation. It is now marked as used by no route, as the Mathlib list marks `Prefunctor.IsCovering`. Checked: 2.3 proves uniqueness by induction on #Desc(v), 2.4 by induction on h, and 4.5 rests on 2.3–2.4; no route names the lemma.

## RT-LocalCertificationOfGraphProperties~1b/C03 (small correction) — applied

Old (3.2): "As an isomorphism is a covering, P then contains every port numbering of each of its graphs, and "D ∈ P" … means that D with some, equivalently every, port numbering lies in P." New: the identity map of a graph is a covering whatever the ports and inputs on its two sides, so P depends neither on the port numbering nor on the inputs; "D ∈ P" means that D with some port numbering and inputs lies in P, and then D with every one does.

Check: G (ports p, inputs x) and G (ports p′, inputs x′) both lie in F, and the identity is a graph covering (Tau Ceti `SimpleGraph.Hom.IsCovering`), so closure under lifts carries either into P with the other. This matches filed §8(b) ("a property of graphs closed under lifts") and [GS] Theorem 7.1, a property of connected graphs (GoosSuomela2016 lines 1023–1024). The words "some …, and then every" stay correct when X is empty, where F is empty and no D carries inputs. The route ("G is a lift of D ∈ P, so G ∈ P") and the three Checks of 3.2 read as before.

## RT-LocalCertificationOfGraphProperties~1b/N02 (format note) — applied

Old (3.4 locator): "the route, a count of pairs of neighbours, is written here." New: "[FS] Theorem 3.2 with inequality (3.4), p. 25 (the bound of Reiman for the Zarankiewicz number with sides of n vertices); the route, a count of pairs of neighbours, is written here." Added [FS] to the References and to `sources.toml` (key FurediSimonovits2013, arXiv:1306.5167v2, open repository, certified).

Check: [FS] Theorem 3.2 (FurediSimonovits2013 lines 935–944, printed page 25 in the running head) gives Z(n, n, 2, 2) ≤ (1/2)n(1 + √(4n − 3)), the bound of 3.4. Its Z(m, n, a, b) is the largest number of 1's in an m × n 0–1 matrix with no all-ones a × b submatrix (FurediSimonovits2013 line 884), which is Mathlib's `SimpleGraph.zarankiewicz`. Values at n = 1, …, 4 are 1, 3.24, 6 and 9.21, the README's Check values. The arXiv copy names no published venue, so the arXiv version is cited with its own numbering.

## Checks run

**Elaboration.** `lake env lean packages/LocalCertificationOfGraphProperties/Suggested.lean`, run from the content checkout: no error; 17 warnings "declaration uses `sorry`", one for each of the 17 theorems (lines 67, 146, 156, 166, 176, 190, 253, 260, 267, 316, 324, 332, 340, 413, 422, 431, 441). The file imports no Tau Ceti module, so nothing had to be built.

**Elaborated signatures.** I put `#check @…` for all 44 declarations of the file and the fields `SumScheme.Label`, `.unique` and `.sound` in one scratch file and elaborated it once. Each type agrees with its README statement. The only change from the worker's recorded signatures is `SumScheme : ℕ → (A : Type u_1) → [AddCommMonoid A] → ℕ∞ → Set A → Type (max u_1 (u_2 + 1))`, whose field `Label` now has type `Type u_2`. No declaration has lost a binder: `[NeZero k]` is on every Layer 4 test and theorem, `[Fintype V]` on 4.5 and 4.8, `[Nonempty X] [Nonempty Y]` on the four theorems of 3.5, `V : Type` on 4.8 and in the fields of `SumScheme`.

**Dependency check** (output, whole):

    depcheck: 89 roadmaps, 383 edges, 0 problem(s)

**Section check** (output, whole):

    sections: 0 finding(s) against 0003c9dbf699 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failure was listed for this round. `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged: it declares no gap.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.5, fourth Check (F01) | X empty with F empty; X empty with F the empty instance; Y empty | F empty: s(n) = 0, 4 > (2/3)√36 = 4 false, 4 > 4.055 false at n = 37; F the empty instance: P empty, empty labelling accepted, soundness fails; Y empty: no edge, no cycle | new text true in all three cases | Check rewritten |
| 3.5, second Check (C02) | n = 36 for (i); (ii) on the cycles alone at n = 36 | no odd instance on 36 vertices, s(36) = 0; non-bipartite cycles are odd; 4 > 4 false | true | "of the property" added |
| 3.5 statement and the four Lean forms | F containing the empty instance, X and Y nonempty | the empty instance is in none of (i)–(iv) (empty graph bipartite, not a tree, no mark, n = 0 even), so no scheme exists and "every scheme" holds vacuously | true | none |
| 3.2, clause on inputs (C03) | triangle with inputs x and x′; triangle with the cyclic and another port numbering; X empty | identity covers in both cases, so both instances are in P or neither is; X empty: F empty, "D ∈ P" false for every D, P empty | true; third Check of 3.2 consistent (its P is not closed under lifts) | clause rewritten |
| 3.6, route clause (C01 of b) | k = 1; k = 6 with an asymmetric G₁ | k = 1: P₃, sides (1, 2) and (2, 1), reversal swaps the copies; k = 6: path edges have sides 6 + j and 12 − j ≥ 6, inner bridges cut off at most 5 | true | clause added |
| `SumScheme` with `Label : Type*` (C01 of a) | A : Type 1 with the rows; A = ℕ with the bounded rows | `Row 4 A : Type 1` accepted as `Label`; the four theorems of 4.8 elaborate with S of any label universe | true | field universe |
| 3.4 bound with its new locator (N02 of b) | n = 1, 2, 3, 4 | (n/2)(1 + √(4n − 3)) = 1, 3.236, 6, 9.211, the values of [FS] (3.4) and of the README Check, against the exact 1, 3, 6, 9 | true | locator added |
| Contracts, NoPatchRuleByDiagonalizationPartIII §1.1 (C02 of b) | the routes of 2.3, 2.4, 4.5 | induction on #Desc(v), induction on h, then 2.3–2.4; no use of §1.1 | entry stated as unused | wording |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | ExpanderGraphs §5.1 | on main, "5.1 Coverings" | yes | the identity is a covering; Tau Ceti `SimpleGraph.Hom.IsCovering` |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | on main, "9.2 Asymmetry" | yes | citation unchanged; the added clause uses only the construction |
| Scope and ownership | NoPatchRuleByDiagonalizationPartIII §§1.1–1.4, 2.1–2.3, 6.1, 6.2 | at its open head: "1.1 Triangular recursions", "1.2 Parent labels", "1.3 Subtree totals", "1.4 Preorder numberings", "2.1 Rows and their checks", "2.2 The sum scheme", "2.3 The name scheme", "6.1 Masked environments and block sums", "6.2 Systems in block totals compiled to tests of radius one" | yes, as the comparison words them | named for comparison and ownership only; earlier in the merge order |
| Scope and ownership | ExpanderConstructions Layer 1 and ExpanderConstructions §§1.1–1.2 | on main, "1.1 Rotation maps and adjacency counts", "1.2 The spectral parameter" | yes | ownership statement only |
| Scope and ownership | GraphSearchStructure §§1.1, 1.2 and 2.1 | on main, "1.1 Ancestors", "1.2 The axioms", "2.1 The parenthesis theorem" | yes | names written out |
| Scope and ownership | SpanningTreesAndShortestPaths §§3.4 and 3.6 | on main, "3.4 The Bellman equations", "3.6 Shortest-path trees" | yes | names written out |
| Exact supplier contracts | NoPatchRuleByDiagonalizationPartIII §1.1 | at its open head, "1.1 Triangular recursions" | not used by any route; named for comparison | wording only |

## Beyond the filed text

- 3.5: the second and fourth Checks (written by the package, not filed) are corrected as above; the fourth now treats both kinds of class F, and also Y empty.
- 3.6: one clause in the route proves the step that the filed outline and [GS] leave to the construction.
- 3.2: one clause says that P does not depend on the inputs.
- 3.4: a source, [FS] Theorem 3.2 with (3.4) (Reiman's bound), with a new References entry and a new `sources.toml` entry.
- Layer 4: one sentence says that the number 4.1 is not used.
- `Suggested.lean`: the field `SumScheme.Label` moves to `Type*`.

## For the maintainer

- No name that another roadmap cites has changed. `SumScheme` keeps its name and fields; it gains a universe parameter for its labels.
- A job FIX-RT-NoPatchRuleByDiagonalizationPartIII~1 is open on the board. This README now names NoPatchRuleByDiagonalizationPartIII §§1.1–1.4, 2.1–2.3, 6.1 and 6.2 explicitly, all in Scope and ownership and the supplier contracts, none on a `*Needs:*` line. The overlap report lists no id of these that an open pull request drops.
- Ownership against open pull requests was checked for the objects touched here (the triangular lemma, the four-port forms of Layer 4) at the open heads listed for this job; nothing changed in what this roadmap owns.
- `sources.toml` gains the entry FurediSimonovits2013. GoosSuomela2016 keeps its `resolution` field (see N03).

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §8(b) | 3.2 | reworded: one clause says that P, a property of graphs closed under lifts as filed, depends neither on the port numbering nor on the inputs |
| §9(b) | 3.5 | reworded, as before; only the package's own Checks of 3.5 change (C02 of a, F01 of b); the filed statement and inequality are unchanged |
| §9(b): the four-cycle count inside its route | 3.4 | moved, as before; a locator in [FS] added |
| §9(c), status T2 | 3.6 | same statement and status; the outline gains the reason for the exchange of the copies |
| §10 preamble and (b) | Layer 4 opening, 4.2 | reworded, as before; a sentence says that 4.1 is not used |
| §10(a) | Scope and ownership; Exact supplier contracts | cited: NoPatchRuleByDiagonalizationPartIII §1.1; the contract entry now says that no route uses it |
| §13(a)–(c) | 4.6 (its Lean sentence), 4.8 | reworded, as before; the Lean carrier `SumScheme` now admits labels of any universe, so the filed form for rows over any commutative monoid is a case of the Lean statements |
| Relation to the tree, Owned elsewhere | Scope and ownership | reworded, as before; the citations in the bullets name their roadmaps |
