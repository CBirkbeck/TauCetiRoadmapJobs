# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 30 README lines changed since `a918dfc`: §1.6 now derives the comparison of section growth along a proper birational morphism in its own proof route, §4.7 cites the new AlgebraicModuliForArithmeticGeometry §8.4 for the Hilbert space of proper subschemes and its tangent space, the two supplier contracts these replace are gone, and the stale Tau Ceti file path is corrected. The derivation was checked step by step and on the nodal cubic, the cited sections exist and state what is used, and the description says what changed. Accepted; one small correction (the four supplier contracts still inherited from main) and two format notes, none blocking; one question of placement remains for the human reviewers.

## C01 — Four statements are still asked of suppliers instead of being stated in them

`## Exact supplier contracts` keeps four paragraphs of the form "What ⟨Supplier⟩ must provide (gap:…)" (README lines 1615, 1617, 1625 and 1627): for SchemeAndStackFoundations the degree witnesses for exceptional divisors and the nef and big criterion on projective schemes; for AlgebraicModuliForArithmeticGeometry the reduction of relative numerical triviality to finitely many fibres and nonflat descent for Picard sheaves. All four are main's text, unchanged by this pull request, so they do not block; §§1.1, 1.6, 2.1 and 5.9 rest on statements that no roadmap states yet (the route of §1.1 at line 240 calls its input "the parent contract").

The repair, for each, is the one this head applied to the other two: state it in the supplier as a new section at the end of the layer whose subject it is and cite that section from the `*Needs:*` lines, or derive it here.

## N01 — The route of §1.6 cites Serre vanishing for a nonzero section and an ample A for a degree bound

In the route of §1.6 (line 319), "a nonzero section of `A^{⊗b} ⊗ g*L⁻¹` … (SchemeAndStackFoundations §2.6)" rests on `ample_serre_vanishing`, which states vanishing of `H^q`, `q > 0`; the section comes from it in one step (vanishing of H¹ of the twist by the ideal of a closed point). And the degree of the Hilbert polynomial is stated in AlgebraicModuliForArithmeticGeometry §1.5 for very ample sheaves. Would "A very ample" and "by Serre vanishing for the ideal of a closed point" be worth the few words?

## N02 — Three locators in the changed paragraphs are line numbers of a text extraction

"WIT22 line 319" and "KEE99 line 46" in §1.6 (line 308) and "Quot and Hilbert Spaces line 1177", "the same chapter line 969" in §4.7 (line 928) name places a reader of the published texts cannot find; the theorem numbers and printed pages beside them suffice.

## Previous findings

- The previous report (of `a918dfc`) had no finding (no R-numbered point).
- Its C01 — repaired: line 1595 now reads `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Basic.lean`, where both criteria are declared at the pin.
- Its C02 — partly repaired: the birational comparison is derived in §1.6 and the Hilbert space is AlgebraicModuliForArithmeticGeometry §8.4; four contracts remain (C01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 route: `0 ≤ h⁰(V′, π*L^m) − h⁰(V, L^m) ≤ h⁰(V, Q ⊗ L^m) ≤ C·m^(n−1)` | V nodal cubic, V′ = ℙ¹, L of degree 3; L = O_V; V a point (n = 0) | Cubic: (3m+1) − 3m = 1 = h⁰(Q), Q the skyscraper at the node; C = 1, n − 1 = 0. O_V: 1 − 1 = 0. Point: V′ = V, Q = 0 | holds | none |
| §1.6 dévissage property "h⁰(F ⊗ L^m) ≤ C·m^(dim Supp F), m ≥ 1" | extension 0 → F′ → F → F″ → 0; summand of F^{⊕r}; ideal J on integral W; F = 0; dim W = 0 | C′m^{d′} + C″m^{d″} ≤ (C′+C″)m^d for m ≥ 1; h⁰(F) ≤ h⁰(F^{⊕r}); J ⊗ L^m ⊂ L^m restricted to W ⊂ g_*(A^{bm}); 0 ≤ anything; bounded by length | hypotheses of the ideal-subsheaf variant of AlgebraicModuliForArithmeticGeometry §2.3 hold, with (0) | none |
| §1.6 "L is big exactly when π*L is big" | π*L big with constant c; L big | h⁰(V) ≥ c·m^n − C·m^(n−1) ≥ (c/2)m^n for m ≥ 2C/c; h⁰(V′) ≥ h⁰(V) | both directions hold | none |
| §4.7 tangent space of the Hilbert space at [C] via §8.4 | exceptional curve E of the blow-up of ℙ² (E² = −1); a line in ℙ² (C² = 1) | `H⁰(E, O(−1)) = 0`, so unramified; `H⁰(ℙ¹, O(1))` has dimension 2, so lines move: C² < 0 is needed | holds; §8.4's Checks give the same values | none |

The rows for the untouched statements stand as in the previous review, of `a918dfc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | AlgebraicModuliForArithmeticGeometry §2.3 `coherentDevissage` | yes, on main and at this head | yes: the variant with extensions, direct summands and the ideal-subsheaf condition, hypothesis (0) kept | X Noetherian; V is |
| §1.6 | AlgebraicModuliForArithmeticGeometry §1.5 `hilbertPolynomial` | yes | yes: `χ(F ⊗ L^m)` polynomial, equal to the section dimension eventually, degree dim Supp F for L very ample | N01 |
| §1.6 | SchemeAndStackFoundations §2.6 `ample_serre_vanishing` | yes, on main | yes, with one step: vanishing for proper over a Noetherian ring and L ample | N01 |
| §1.6 | SchemeAndStackFoundations §4.12 `chow_lemma` | yes, on main | yes: projective modification of a proper scheme over a Noetherian base | applied to V and to each W |
| §1.6 | SchemeAndStackFoundations §§5.2–5.3 | yes, on main | yes: proper pushforward and iterated first Chern classes | citation unchanged |
| §4.7 | AlgebraicModuliForArithmeticGeometry §8.4 | yes, at this head (added by this pull request; not on main) | yes: `Hilb_{X/B}` an algebraic space locally of finite presentation for f separated of finite presentation; tangent space `Hom(I_C, O_C)` over any field point | covers S over k with K = Ω |
| §4.7 | AlgebraicModuliForArithmeticGeometry §2.1 | yes | yes: Hilbert functors as Quot | unchanged |
| §§2.1, 3.8 | SchemeAndStackFoundations §1.14a | yes, on main ("Artin's bootstrap and fppf descent of algebraic spaces") | yes: fppf descent of algebraic spaces | the wording is main's, brought by the merge |
| §1.6 | JacobianChallenge Layer B | yes, on main ("coherent cohomology over `k`: genus, Riemann–Roch, Serre duality") | yes: §B.1 gives the finite-dimensional coherent cohomology `Hⁱ(X, F)` in which `h⁰(V, L^m)` is counted | citation unchanged since `a918dfc` |
| §2.1 | JacobianChallenge Layer D | yes, on main ("the relative Picard functor and the Jacobian scheme") | yes: §D.1 the fppf Picard sheaf `relativePicardFppfSheaf`, §§D.2–D.4 the representing object and projective Picard representability, the "supplied projective Picard functor" of the route | citation unchanged since `a918dfc` |
| §2.1 | ComplexComparisonPartII §§C3.2d.2–C3.2e | yes, on main and at this head (C3.2d.2, C3.2d.3, C3.2d.4, C3.2d.5, C3.2e) | yes: `relative_picard_algebraicSpace` (proper, flat, finitely presented, universal functions), separatedness of the Picard diagonal, the Brauer obstruction, `picardTorsionComponent` | these carry flatness and universal functions; the nonflat step of §2.1 rests on AlgebraicModuliForArithmeticGeometry §7.3, not on them; citation unchanged |
| §3.8 | StableReduction Layer 2 | yes, on main ("coherent curve theory, duality, and positivity") | yes: its §2.7 states that the locus where an invertible sheaf on a proper finitely presented family is fibrewise ample is open and equals the relatively ample locus | the scheme case of (i), as §3.8 says; citation unchanged |
| §3.8 | AlgebraicModuliForArithmeticGeometry Layer 3 | yes, on main and at this head ("effective descent and finite-source restriction") | yes: §3.5 `polarizedDescentComparison` descends a relatively ample sheaf along an fppf cover, with fpqc locality of relative ampleness, the "relative ampleness descent" of the route | citation unchanged |
| §4.7 | SchemeAndStackFoundations §§0.9, 0.11, 0.23 and 3.4–3.5 | yes, on main: 0.9 limits and spreading out, 0.11 descent along field extensions and unramified morphisms, 0.23 universal homeomorphisms, 3.4 Picard groups, 3.5 norms of invertible sheaves | yes for the route's steps: descent of a finitely presented subscheme to a finitely generated subextension (0.9), `field_extension_descent` and `unramified_criteria` (0.11) | the route does not visibly use 0.23 or 3.4–3.5; the list is as at `a918dfc` |

- Folder against `a918dfc`: `README.md` 13 insertions, 17 deletions; `Suggested.lean` unchanged. Two of the six supplier contracts of main are gone; no heading, id or Lean declaration is removed.
- Library declarations opened at the pin: 2 (`isGloballyGenerated_iff_forall_isClosed`, `isGloballyGenerated_iff_nonempty_generatingSections`, both in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Basic.lean`).
- Source locators checked against the text: 2 (WIT22 §2, the definition of relative bigness, WIT22 line 321; KEE99 Definition–Lemma 0.0, KEE99 line 46), both as cited in §1.6. No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: 8 (the table above).
- Automatic checks: all passed; the only note is the bare `import Mathlib`; four supplier contracts inherited from main (C01). Dependency check: `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and nothing else; no `set_option`; the file did not change, so the 33 elaborated signatures stand.
- Outside the folder: the pull request's 133 changed files all lie under `TauCetiRoadmap/`, in the folders and family indexes that are its own.
- Title and description, read in full on the pull request at this head: the sentences on this folder agree with it ("Its §1.6 derives the comparison of section growth … from the first part's §§1.5 and 2.3 and SchemeAndStackFoundations §§2.6 and 4.12; its four other supplier contracts are those of `main`"; §8.4 "which Part II's §4.7 cites in place of a supplier contract"; no section removed or renumbered). The order with the other open pull request that changes this README is in the description's generated block.

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (this head), DynamicalDegreesOfRationalMaps and LogCalabiYauPairs (main); nothing shared beyond what the previous review records. The Hilbert space of proper subschemes is owned by AlgebraicModuliForArithmeticGeometry §8.4 and cited here; no other roadmap, on main or open, states it (search for Stacks 0D01 and Proposition 99.9.4).

Source independence: changed passages only; 1 passage (the new route of §1.6) compared with 2 sources (WIT22 §2, KEE99 §0), none shared: neither contains the argument; largest share KOL97 in Layer 6 (SCH23 over the whole README), as in the previous review; no layer was added, removed or reordered since `a918dfc`, so the arrangement was not compared again.

Research link: Layer 6 states Kollár's algebraic form (KOL97, 1997, §§5–7) of the Angehrn–Siu theorem (AS95, 1995) on separation of points by adjoint bundles, an effective result toward Fujita's conjecture; Layers 2–4 give Schröer's descent (SCH23, 2023); Layers 1 and 5 feed the mixed-characteristic MMP (BMP23, HW23). Rests on the README and AS95 line 60.

## Not verifiable

- Stacks Proposition 99.9.4 (0D01) and Remark 99.7.10 (0CZV), cited in §4.7 (unchanged text) and in the supplier's §8.4: the text held for STACKS is the chapter on varieties, not the one on Quot and Hilbert spaces; not read in this round.
- Stacks Lemma 30.12.8 (01YM), the variant of the dévissage that §1.6 uses through AlgebraicModuliForArithmeticGeometry §2.3: not held; the route was checked against §2.3 as that roadmap states it.
- LAZ04-II 9.4.17, cited beside KOL97 in §6.3: settled as uncertified, not read.

Automatic checks set aside as false positives: a run of the checks by hand reports the pull request's own other roadmap folders as changes outside the folder; they are its own, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Layer 6 (pairs, multiplier ideals of pairs, Angehrn–Siu over ℂ; README from line 1154) joins a roadmap titled for numerical Picard groups and contraction descent; the family roadmap that held this material now cites it here. Whether it belongs here or in a further Part is yours to decide.
- The two recorded decisions for this pull request name no section of this folder; nothing here was settled by them.
