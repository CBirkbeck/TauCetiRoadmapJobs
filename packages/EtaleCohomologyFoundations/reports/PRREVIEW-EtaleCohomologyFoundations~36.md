# Review of EtaleCohomologyFoundations (pull request #8224 at 0e20112)
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `8fbc132`. Both small corrections of the previous review are repaired: the route of §F.9 now places its class in `H¹` of the cone, which is `H²(X, j_!j^*A)`, and the supplier table has a row for AlgebraicModuliForArithmeticGeometry §4.20 that states what that section proves. The pull request's title and description agree with this head for this folder. Accepted; one small correction on text the pull request does not touch, no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, the *Needs:* line of §F.0.1 (line 152), lists SchemeAndStackFoundations sections after a singular sign

The line reads "SchemeAndStackFoundations §1.1 (`sheaf_stack`, for étale descent of sheaves), §§2.1, 2.9". The list opens with a singular `§`, so a reader of the line cannot be sure that the later ids belong to SchemeAndStackFoundations, and the id `2.9` would be read as this roadmap's own if it ever gained a section of that number; the supplier edge would then be lost. No section of this roadmap is numbered 2.9 today (its ids are `0.n` and `F.n`), so nothing is lost at this head. The line is the same at the merge base `aac8359`, so it is not this pull request's text and is for a separate pull request: "SchemeAndStackFoundations §§1.1 (`sheaf_stack`, for étale descent of sheaves), 2.1, 2.9" would do.

## Previous findings

The previous review had no finding; its two small corrections are accounted for here.

- C01 (previous) — repaired: the supplier table ends with the row "AlgebraicModuliForArithmeticGeometry | §4.20 derived classification on arbitrary sites: gerbes banded by an abelian sheaf are classified by `H²` through an injective embedding of the band and the lifting gerbe … for §F.9."
- C02 (previous) — repaired: the route reads "that is a class in `H¹(X, Cone(A → i_*i⁻¹A))`, which the open–closed sequence … identifies with `H²(X, j_!j^*A)`".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.9 route, degree of the cone (changed) | `Cone(A → i_*i⁻¹A) ≃ j_!j^*A[1]` from `0 → j_!j^*A → A → i_*i⁻¹A → 0` | `H¹(X, Cone) = H²(X, j_!j^*A)`; `H²(X, Cone)` would be `H³(X, j_!j^*A)` | the stated degree 1 is right | none |
| §F.9 route, degree, `Z = ∅` | `i_*i⁻¹A = 0`, `Cone = A[1]` | `H¹(X, A[1]) = H²(X, A)`; right side `H²(X, j_!j^*A) = H²(X, A)` | agree; Check 1 | none |
| §F.9 route, degree, `Z = X` | `A → i_*i⁻¹A` the identity, `Cone = 0` | `H¹(X, 0) = 0`; right side `H²(X, 0) = 0` | agree; Check 2 | none |
| §F.9 route, degree, `ℙ¹` over `k = k̄`, `Z = {0, ∞}`, `A = ℤ/n`, `n ∈ k^×` | long exact sequence of the cone | `H¹(X, A) = 0 → H¹(Z) = 0 → H¹(Cone) → H²(X, A) = ℤ/n → H²(Z) = 0`, so `H¹(Cone) = ℤ/n = H²_c(𝔾_m, ℤ/n)` | agree | none |
| supplier row for §4.20 (added) | each clause of the row against AlgebraicModuliForArithmeticGeometry §4.20 on main | injective embedding `A ↪ I` and `gerbeClass`: stated; `liftingGerbe`: stated; "class zero is precisely neutrality": stated; "band/site change commutes with class": stated | the row states only what §4.20 states | none |
| supplier row, degenerate case | `A = 0` | §4.20 Check: terminal gerbe, one class; §F.9 with `A = 0`: all five terms `0` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `8fbc132`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main, "Derived classification on arbitrary sites"; the pull request does not change that folder | yes: `gerbeClass` through `A ↪ I` and the `I/A`-torsor, `gerbeClassification`, class zero = neutral, band and site change commute with the class | earlier in the merge order; now a row of the supplier table |
| §F.9 | SchemeAndStackFoundations §2.11 | yes | yes: direct image along a finite morphism is exact, and a closed immersion is finite | unchanged since the previous review; already a row of the supplier table |

Overlap check: read EtaleDualityAndPerverseSheaves, ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisons; nothing shared. The change adds no object; §F.9's ownership stands as in the previous review. Of the other open pull requests that change this folder, two merge cleanly with this head and the tree-wide one conflicts in this README away from §F.9; the description's shared-folder paragraph gives the order.

- Changed lines read: 3 (one sentence of the route of §F.9, one table row); 30 lines against the merge base `aac8359`, 0 removed; all 8 layers stand with their titles; §F.9 is the last unit of Layer EC.3.
- Cross-roadmap citations resolved: 2 (AlgebraicModuliForArithmeticGeometry §4.20 read in full on main; SchemeAndStackFoundations §2.11 as before).
- Automatic checks: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; every check of the worker passed. The sign check of the *Needs:* lines reports the one line of C01.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 6 `sorry` warnings and nothing else.
- Seeded sample: none of §§0.5–0.11 is changed; §0.7, which the changed sentence cites, supplies the open–closed sequence used in the rows above.
- Pull request text: the title names the roadmap the pull request adds; the description's sentences on this folder (a new section at the end of a layer, and "one row at the end of its supplier-contract table, naming AlgebraicModuliForArithmeticGeometry §4.20, which its new §F.9 uses") agree with the head. No heading, layer or Lean declaration is removed.
- `metadata.toml`: `core = true`, unchanged.
- Filed text: none found.

Source independence: changed passages only; 2 passages (the route sentence, the supplier row) compared with 1 source (Stacks, Lemma 59.70.8) and with AlgebraicModuliForArithmeticGeometry §4.20, none shared beyond the forced formula `0 → j_!j^*A → A → i_*i⁻¹A → 0`; largest share Stacks; no layer added, removed or reordered, so contents not compared.

Research link: §F.9 is the relative form, for a pair `(X, Z)`, of the classification of banded gerbes by `H²` that AlgebraicModuliForArithmeticGeometry §4.20 states after Milne (1980, IV §2) and Breen (1994). Its consumer TwistedBundlesAndHermitianPencilsPartIV §0.6 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the READMEs.

Scope: mainstream mathematics — §F.9 is the relative form, derived in its route, of the classification of banded gerbes by `H²` (Milne, Étale Cohomology, Princeton University Press, Princeton Mathematical Series 33, 1980, IV §2; venue read on the author's book page), with the open–closed sequence and topological invariance (SGA 4, Springer Lecture Notes, 1972–73).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the fingerprint report for this head could not be made, and the pull request carries no record file under `goals/fingerprint-changes/`; whether the added section and table row call for one was not decided here.
- Milne, Étale Cohomology, IV §2 (the construction behind AlgebraicModuliForArithmeticGeometry §4.20): not opened; the `Scope:` line is carried from the previous review, and its venue was not read again.
- No refereed source states the relative classification of §F.9 in this form; it rests on the derivation in its route from the sections it cites.

## Source issues

- none

## For the human reviewers

- none
