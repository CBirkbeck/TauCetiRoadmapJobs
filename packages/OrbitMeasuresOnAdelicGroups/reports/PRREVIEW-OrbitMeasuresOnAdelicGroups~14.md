# Review of OrbitMeasuresOnAdelicGroups (pull request #3027 at f9436a3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `61d121e`. The only change is that the nine citations of the section on unitary groups of Hermitian spaces now read ReductiveGroups §9D.10 instead of §9D.1: at this head §9D.1 is "Groups of multiplicative type over a base" and §9D.10 is "Unitary groups of Hermitian spaces", which states what 4.1 (b) uses. No finding, no small correction and no format note: accepted. The human reviewers' decision on sections leaving the family was applied, and three facts are listed for them.

## Previous findings

The previous review, of `61d121e`, had no finding (R), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.1 (b) against ReductiveGroups §9D.10 | `E/F = ℚ(i)/ℚ`, `n = 1`, `P = X − a` | `c(P(0))^{−1} X P^c(1/X) = X − 1/ā`, equal to `P` iff `aā = 1` (e.g. `a = (3 + 4i)/5`); `L = E`; centraliser `U(1)`; §9D.10 Check: `U(V) = U(1)` | agree | none |
| 4.1 (b), hypotheses against §9D.10 | `n = 0`; characteristic; kind of form | §9D.10 needs `n ≥ 1`: `P` irreducible gives `n ≥ 1`; needs `K/k` separable quadratic: characteristic zero gives it; Hermitian case included | §9D.10 covers the use | none |
| Supplier-contract line for §9D.10 | its description against §9D.10's text | "closed subgroup scheme of `GL_k(V)`, points over `R` the `K ⊗_k R`-linear automorphisms preserving `h`", nondegenerate Hermitian or skew-Hermitian, separable quadratic: each clause is in §9D.10 | true | none |

The rows of the previous reviews for the untouched statements (4.1 (a) with its elaborated type and padding probe, 2.6, 3.4a, the headlines not statable) stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 (b) `*Needs:*` (and the Summary, Conventions, Layer 4 Dependencies, Scope, supplier contracts: nine places) | ReductiveGroups §9D.10 | yes, "9D.10 Unitary groups of Hermitian spaces", Layer 9D | yes: `U(V)` as a closed subgroup scheme of `GL_k(V)` with its points over a `k`-algebra, `n ≥ 1`, `K/k` separable quadratic | §9D.1 at this head is "Groups of multiplicative type over a base"; no citation of §9D.1 remains in the folder |
| 4.1 (unchanged, read again) | ReductiveGroups §7.5 | yes, "7.5 Centralizers of semisimple elements" | yes, as in the previous review | unchanged |

- Source locators checked against the text: none in the changed passages (the change touches section numbers only); the seeded sample (2.6, 3.4a, 4.1) falls in them only at the `*Needs:*` line of 4.1.
- Cross-roadmap citations resolved at this head (4): ReductiveGroups §§7.5 and 9D.10; AdelicAlgebraicGroups §§2.6 and 3.4a (headings present). ReductiveGroups' own scope paragraph names §9D.10 as the owner of unitary groups.
- Library declarations: none opened anew; `Suggested.lean` is unchanged since `61d121e`.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`. Nothing changed outside `TauCetiRoadmap/` against the base.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 68).
- Description read against the head: its paragraph on this roadmap names ReductiveGroups §7.5 and does not number the section on unitary groups; elsewhere it names ReductiveGroups §9D.10, as the head has it. Nothing to correct.
- Overlap facts: no open pull request changes this roadmap or drops an id it cites; the two ids listed as added twice (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) belong to other folders of the pull request and are not cited here.

Overlap check: read AdelicAlgebraicGroups, HermitianFormsAndLattices, ThetaKernelsForUnitaryDualPairs (the results list is empty); owners as in the previous review: AdelicAlgebraicGroups §§2.6 and 3.4a own the general theorems behind 2.6 and 3.4a, ReductiveGroups §7.5 the general centraliser theorem and §9D.10 the unitary groups, HermitianFormsAndLattices (a consumer) `τ(U(V)) = 2` and Siegel's main theorem; nothing shared with ThetaKernelsForUnitaryDualPairs.

Source independence: changed passages only; 9 changed passages read, each a section number replaced, so there is no wording to compare with a source (0 sources); largest share Oesterle1984, 14 of 31 citations of printed sources; contents not compared, since no layer is added, removed or reordered.

Research link: 2.6 and 3.4a are the Tamagawa-measure comparisons of Weil (1961), Oesterlé (1984) and Sansuc (1981) that HermitianFormsAndLattices uses for `τ(U(V)) = 2` and Siegel's main theorem; 4.1 is the case of Steinberg's centraliser theorem (1965) used in Alpöge's formal proof of GRH for Dirichlet L-functions (2026). Rests on the README, Oesterle1984 and Steinberg1965.

## Not verifiable

- Tate 1950, §§4.3–4.4; Weil 1961, Chapter II, §2.4; Platonov–Rapinchuk–Rapinchuk 2023, Theorem 3.71: books not among the texts held for this roadmap; I did not look elsewhere.
- Weil 1965, Proposition 6 and §§42–43: recorded as uncertified (paywalled), cited by its locator.
- The `*Method of the formal proof:*` paragraphs of 2.6 and 3.4a: statements of [FormalProof] were read at the named commit by an earlier review, not their proofs; untouched by this change.

## Source issues

- none

## For the human reviewers

- Decision applied: the former 4.1 (a)–(e) is ReductiveGroups §7.5 (a)–(e) with its Checks, and its two Lean theorems are in ReductiveGroups `Suggested.lean`; 4.1 keeps its id, narrowed to the `GL_n` and unitary case.
- One clause of the former 4.1 (e), `F(C_G(s)°) = C_G(s)°` for a Frobenius or Steinberg endomorphism fixing `s`, is a target nowhere; DeligneLusztigTheory asserts it in its Layer 1 notation and still lists this roadmap as its consumer.
- 3.4a *tamagawa-central-induced-quotient* is labelled "adapted"; its formula is the case of Sansuc1981, Cor. 10.5 (10.5.1), p. 77, with an induced torus as kernel. Scope and ownership says no general roadmap states it.
