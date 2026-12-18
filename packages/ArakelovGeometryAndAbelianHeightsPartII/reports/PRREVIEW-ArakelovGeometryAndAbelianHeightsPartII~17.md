# Review of ArakelovGeometryAndAbelianHeightsPartII (pull request #6706 at 9f2dad6)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `f51d636`, so this round reads the pull request's title and description against the head. Every sentence they make about this roadmap holds at the head, and the earlier small correction on the description is repaired. No finding. Two small corrections are carried over (two contracts inherited from `main`, and the same section in the parent pull request) with two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: two supplier contracts inherited from `main` still ask SchemeAndStackFoundations and ComplexComparisonPartII for statements they do not make

In Exact supplier contracts, lines 2131 and 2147. SchemeAndStackFoundations states Seidenberg's theorem on geometrically normal hyperplane sections nowhere, and ComplexComparisonPartII, on `main` and with the sections C5.4a–C5.4j this pull request adds, has no Bedford–Taylor products for locally bounded plurisubharmonic potentials on singular projective varieties. The change neither touches nor relies on either. For a separate pull request: state each in its supplier as a new section at the end of SchemeAndStackFoundations Layer 4 and of ComplexComparisonPartII Layer C5, and cite it; or state it here if it is special to this roadmap.

## C02 — The parent pull request #3027 adds §0.3a to this roadmap too, with the earlier route

Both pull requests add a section 0.3a under the same title and the two heads conflict in this README. The description gives the order (the parent drops these files once this part is on `main` and `main` is merged there) and says how the two texts of §0.3a differ, so nothing changes here. Were the parent to merge first instead, the second to merge renumbers its addition and its citations.

## N01 — The Tau Ceti contract paragraph on Minkowski's second theorem (line 2083) gives line numbers after the two file names

`MinkowskiSecond.lean:638` and `SuccessiveMinima.lean:402` are right at the pin and move with the next commit; the declaration name and the file suffice.

## N02 — In the d = 2 route of §0.3a (line 128) the vertical adjustment is taken among ℚ-divisors before its rationality is proved

The largest element exists among vertical ℝ-divisors (a closed polyhedron on the finitely many reducible fibres), and the negative definite system then shows it rational. Writing "vertical ℝ-divisors" in the first sentence puts the argument in order.

## Previous findings

- C01 (description names neither the new suppliers nor the rewritten route) — repaired: "gains AlgebraicModuliForArithmeticGeometryPartII (§§1.7 (ii), 3.8 (i), 4.6) and StableReduction (§4.4) as suppliers, each with a contract of its own", and a repair entry for §0.3a's route.
- C02 (two inherited contracts) — not repaired: untouched text, lines 2131 and 2147; C01 above.
- C03 (the parent pull request's §0.3a) — unchanged; C02 above.
- N01 (line numbers after file names) — not repaired: line 2083 still reads `MinkowskiSecond.lean:638`; N01 above.
- N02 (ℚ-divisors before rationality) — not repaired: line 128 unchanged; N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3a, vol^(L̄) ≥ L̄^d (the statement the description cites) | X = Spec ℤ, L̄ = O(c), c = 2, 1, 0, −1; m = 40 | log(2⌊e^(mc)⌋+1)/m = 2.017, 1.017, 0.027, 0 against degrees 2, 1, 0, −1 | holds; strict only at c = −1, where O(c) is not nef | none |

The rows of the previous review, of `f51d636`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3a | HeightsRationalPointsAndObstructions §§5.17a, 5.17d | yes, `main` | yes, as read at `f51d636`; text unchanged | none |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §§1.7 (ii), 3.8 (i), 4.6 | yes, at this head (lines 327, 763, 882) | yes; that README changed since `f51d636` only in its Tau Ceti contract | none |
| §0.3a | SchemeAndStackFoundations §§0.20–0.21 | yes, `main` | yes | none |
| §0.3a | StableReduction §4.4 | yes, `main` | yes: normal proper model of a smooth curve over a discrete valuation ring, regular after finitely many normalized blow-ups in closed points | none |
| Contract, JacobianChallenge | §E.1 | yes, `main` | yes | none |

- The description against the head, for this roadmap: 9 claims checked, all true (one section, §0.3a; two new suppliers with contracts of their own; the SchemeAndStackFoundations contract extended to §0.3a; two `ZLattice` declarations in the Tau Ceti contract; the JacobianChallenge and StableReductionPartII contracts reworded; the Layer 0 Dependencies and *Needs:* line listing the inputs; the remark "flat over Spec ℤ"; the three items absent from the parent; the parent's *Needs:* line citing moriwaki-2009, Proposition 2.1 (1), a generic resolution and arithmetic Riemann–Roch). The parent's text was read at its head: it has no StableReduction contract, no `ZLattice` declaration, and "flat over an open subscheme of Spec ℤ".
- Counts of the title and description: 18 files changed against `main`, six of them `Suggested.lean` files; 45 sections in 8 roadmaps (31 + 3 + 3 + 2 + 2 + 2 + 1 + 1); nothing changes outside the pull request's own roadmap folders.
- Library declarations opened at the pin: 2, `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`) and `ZLattice.exists_linearIndependent_gauge_eq_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`); both present.
- Record: 14 layers at the merge base and at the head; none removed or retitled; no Lean declaration changed.
- Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output.
- Automatic checks: all passed; the two inherited contracts they list are C01.
- Seeded sample: none of the fifteen targets lies in changed text (the folder is unchanged since `f51d636`); source locators were not read again. Venues verified through Crossref: 4.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions; nothing shared with the change. The parent pull request's copy of §0.3a is C02.

Source independence: changed passages only; the folder has no changed passage since `f51d636`, so 0 passages compared; the previous review's comparison (5 passages with moriwaki-2009, none shared) stands. Largest share yuan-2026, 85 of 216 keyed citations; contents not compared, as the diff adds, removes or reorders no layer.

Research link: Layers 10–13 lead to Yuan's bigness of the admissible canonical bundle and its comparison with the Faltings height (yuan-2026), on the adelic line bundles of Yuan–Zhang (yuan-zhang-2025); §0.3a is Moriwaki's generalised Hodge index theorem (moriwaki-2009, Corollaries 6.3–6.4). Rests on the README summary and moriwaki-2009 §6.

Scope: mainstream mathematics — Yuan, Annals of Mathematics 203 (2026), 15–119, carries the headline theorems; Yuan–Zhang, Princeton University Press (2026); Zhang, Inventiones 179 (2010); Yuan, Inventiones 173 (2008); all four verified in Crossref records. Arithmetic geometry; no cited author is the pull request's author; built on ArakelovGeometryAndAbelianHeights on `main`.

## Not verifiable

- none

Automatic checks set aside as false positives: six `Faltings.*` names in the section on existing formalizations outside Tau Ceti were reported as found nowhere at the pins; they are declarations of an outside repository, which the text says, and not library names.

## Source issues

- none

## For the human reviewers

- none
