# Review of SurgeryTheory (pull request #7227 at 2453992)
**Verdict:** accepted

**Summary.** Accepted: the two findings of the previous review are repaired and the repairs introduce no new problem. The Whitney trick of §1.3 is now stated in three forms with the hypotheses that make each true (connected submanifolds, a null-homotopic loop with opposite signs; the equivariant number only for lifts to the universal cover; pairs of double points for §8.1), and the Check of §5.3 gives the affine action `x ↦ η(h) + (h⁻¹)*x`. There is no small correction and no format note. Left to a human: how this roadmap should relate to HomotopySpheres, and that Wall's book could not be read.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "P and Q closed connected locally flat PL submanifolds … the loop `α ∪ β` is null-homotopic in M and the intersection signs at x and y … are opposite"; second form adds trivial `π₁` images and lifts; third form: pairs of double points.
- R02 — repaired: "acts on `[X, G/CAT]` by `x ↦ η(h) + (h⁻¹)*x` … it is not a translation in general: the swap s of `S⁴ × S⁴` is a PL isomorphism, so `η(s) = 0`".
- C01 — repaired: "trivial formations, those whose two lagrangians are complementary, such as `(H_ε(R^r); R^r ⊕ 0, 0 ⊕ R^r)` … the vanishing of boundary and trivial formations"; the docstring of `oddRelations` says the same.
- Question on Rourke–Sanderson, Chapter 7 — settled: the head no longer cites that chapter for the Whitney trick; the PL route is described as the smooth argument with PL discs, §1.1 and §1.2.

## Verified sound

| statement | instances tried | values computed (README side / check) | result | change |
|---|---|---|---|---|
| §1.3 Whitney trick, pairs of intersection points (sample) | `S³ × S³`, P two spheres, opposite orientations; `p = 2, q = 3`; `p = q = 3` | disconnected P excluded, no arc α; disc misses P: `2 + p < m` iff `q ≥ 3`; misses Q: `p ≥ 3`, else the `π₁(M ∖ Q)` hypothesis; Lück cites Milnor Thm 6.6, p. 71 | holds | none |
| §1.3, vanishing `λ(P̃, Q̃)` | `S¹ × pt ⊂ S¹ × S⁴`; two points with the same g, opposite signs | excluded (`p ≥ 2`, trivial `π₁` image); α lifts in P̃ from x̃ to ỹ, β in `g⁻¹Q̃` back: closed loop in M̃, so null-homotopic in M; Q unmoved, so the `p = 2` hypothesis persists | holds; Lück 1.22 proof, pp. 14–15, read | none |
| §1.3, pairs of double points | `k = 2`; `k = 3`; change of orientation at one preimage | `2 + k < 2k` fails at `k = 2`, holds at 3; `2·2 < 2k`; reversing N at the start of `u₀` flips both signs, so "opposite" is well defined | holds; Lück Thm 4.8 proof, pp. 84–85, read | none |
| §1.3 Check on connectedness | `S³ × S³`, `P = S³ × a ⊔ −(S³ × b)`, `Q = c × S³` | signs `+1, −1`; `[S³ × a]·[Q] = 1`, an isotopy invariant | true | none |
| §5.3 Check on the base point | `X = S⁴ × S⁴`, `h = s` the swap, `x = pr₁*a`, `a ≠ 0` in `π₄(G/PL) = ℤ` | `(h⁻¹)*ν − ν_X = (h⁻¹)*x + η(h)`; `η(s) = 0`; `s*x = pr₂*a` restricts to 0 on `S⁴ × pt`, x restricts to a | true | none |
| §7.3 relations of `L^X_(2k+1)` | `(H_ε(ℤ); ℤ ⊕ 0, 0 ⊕ ℤ)` | trivial by the new clause; not a boundary (`μ(a, b) = ab ≠ 0`); first disjunct of the third clause of `oddRelations` | prose and Lean agree | none |
| §8.1 embedding criterion | g of order two with `(−1)^k w(g) = −1`, two double points of sign + | relation gives `2g = 0`, so `μ = 0`; reordering one pair of sheets sends g to `(−1)^k w(g) g⁻¹ = −g`: opposite signs, equal element | holds; Lück Thm 4.8, p. 84, read | none |

The rows for the untouched statements stand as in the previous review, of `185a19a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CerfTheory §3.2a | yes | yes | ordered handle decompositions and single handle moves |
| 1.3 | AlgebraicTopology §4.3 | yes | yes | cellular comparison at chain level with local coefficients |
| 1.3 | TangentialBordism §2.1 | yes | yes | read on main: relative differential topology, parametric and relative transversality |
| 1.3 | GeometricTopology §§1.5, 3.3 | yes | yes | read on main: tubular neighbourhood theorem; isotopy extension for compact N in boundaryless M |
| 7.3 | HermitianKTheoryOfPoincareCategories §4.5a | yes | yes | odd genuine groups and formations |
| 5.3, 8.1 | no other roadmap | — | — | own sections only |

Overlap check: read TopologicalManifolds (open), WhiteheadTorsionAndSCobordism (open), HomotopySpheres and FourManifolds (main); ownership as in the previous review; the change adds one shared object, the smooth Whitney move, which HomotopySpheres §§1.4–1.5 states for simply connected ambient manifolds and WhiteheadTorsionAndSCobordism §5.2 (not on main) with fundamental group; this roadmap may cite neither and states its own forms (see the human reviewers' section).

Source independence: changed passages only: 4 passages compared with 1 source (Lück: proof of Lemma 1.22, proof of Theorem 4.8, twice), none shared beyond the mathematics and the letters d, e, `u₀`, `u₁`; largest share Wall1999, 67 of about 128 locators, text not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 11–13 give the classification of PL homotopy tori (Hsiang–Shaneson 1970; Wall 1999, §15A) that Kirby–Siebenmann's handle straightening uses (1977, Essay V); the decorated L-groups, Shaneson's splitting and the five-type of `G/PL` are inputs of four-dimensional surgery (Kirby–Taylor 2001, §2, read). Rests on the README and on Kirby–Taylor.

Scope: mainstream mathematics — Wall, Surgery on compact manifolds (Academic Press 1970, per Lück's bibliography, read; second edition AMS 1999, not opened) carries the headline targets; Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964), and Kervaire, Comment. Math. Helv. 40 (1965), read; no cited work is the pull request author's.

- Source locators checked against the text: 4 (Lück, Homology Lemma 1.22 on printed pp. 14–15; Theorem 4.8 on p. 84, its proof ending on p. 85; Lück's own citation of Milnor's Theorem 6.6 on page 71); all agree.
- Library declarations opened at the pin: none new; the Lean change is the docstring of `oddRelations`, read against its three clauses.
- Cross-roadmap citations of the changed sections: 6 resolved on main, as in the table.
- Dependency check: `depcheck: 60 roadmaps, 221 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Sign check of the citations: 0 problems.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else.
- The automatic checks all passed on this head.
- The title and description were read against the head: no sentence is contradicted; the change adds no supplier (TangentialBordism and GeometricTopology were suppliers already) and removes nothing.
- Nothing changes outside the pull request's two folders.

## Not verifiable

- Milnor, *Lectures on the h-cobordism theorem*, Theorem 6.6, p. 71 (§1.3, first form): no legal copy readable; the number and page agree with Lück's citation of it, and the hypotheses were checked by the dimension counts above.
- Wall, *Surgery on compact manifolds*, Ranicki, *Algebraic and geometric surgery*, Rourke–Sanderson, Stasheff, Spivak: as in the previous review; none is cited by a changed passage except Ranicki in §7.3, whose locators the change does not alter.

## Source issues

- none

## For the human reviewers

- HomotopySpheres on main (Layer 7, 7A.1–7A.3; §§1.4–1.5 for the local Whitney move) states degree-one normal maps, surgery below the middle dimension and the simply connected Whitney move; this roadmap states them for arbitrary fundamental group (§§1.3, 4.4, 5.1, 6.1–6.2) and may not cite HomotopySpheres. Which is the owner?
- Not tested: Wall's book, which carries 67 of about 128 locators, could not be read legally, so wording and arrangement were not checked against its text.
