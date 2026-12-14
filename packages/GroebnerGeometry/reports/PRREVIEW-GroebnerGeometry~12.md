# Review of GroebnerGeometry (pull request #6142 at f4d9a81)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `51d19a1`: the *Needs:* line of §1.12 now names `Module.Basis.baseChange`, both library inputs of §1.12 are entered in the supplier lists, and the sentence on the new consumer moved from the scope section to "Downstream consumers". Each changed line was checked against the pinned Mathlib and Tau Ceti and against ComprehensiveGroebnerSystemsAndCovers at this head, and all are correct. Accepted: no finding, no small correction and no format note; one note is left for the human reviewers.

## Previous findings

The previous report was an acceptance with no finding; its two format notes are both taken up.

- N01 — repaired: line 413 reads "Mathlib `Module.Basis.baseChange`"; "From Mathlib" has the entry "Extension of a basis" and "From Tau Ceti" the entry "Base change of polynomial quotients", each naming the declaration, its file and §1.12.
- N02 — repaired: "Downstream consumers" has the entry "ComprehensiveGroebnerSystemsAndCovers uses §1.12 to specialize reduced monic bases on parameter charts"; the scope section keeps the ownership sentence only.

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.12 *Needs:* "Mathlib `Module.Basis.baseChange`" | declaration opened at the pin | a basis of `M` over `R` extends to `S ⊗ M` | `Module.Basis.baseChange (b : Basis ι R M) : Basis ι S (S ⊗[R] M)`, with `b.baseChange S i = 1 ⊗ₜ b i`; `S` any `R`-algebra, no injectivity | name, namespace and file exact; covers a non-injective `φ` such as `ℤ → 𝔽₂` |
| "From Tau Ceti": `Ideal.tensorQuotientMvPolynomialEquiv` "identifies the scalar extension of the quotient with the polynomial quotient by the extended ideal" | declaration opened at the pin | `B ⊗ (A[x]/I) ≅ B[x]/I^e` | type `B ⊗[A] (MvPolynomial n A ⧸ I) ≃ₐ[B] MvPolynomial n B ⧸ I.map (map (algebraMap A B))`, hypothesis `[Algebra A B]` only | description and file exact |
| §1.12 route with the two inputs | `ℤ → 𝔽₂`, `I = (x² − 2y)` | standard monomials of `I` give a basis of `𝔽₂[x,y]/I^e` | `𝔽₂ ⊗ ℤ[x,y]/I` free on exponents not divisible by `x²`; `I^e = (x²)`, same standard monomials | consistent |
| Consumer entry: "uses §1.12 to specialize reduced monic bases on parameter charts" | ComprehensiveGroebnerSystemsAndCovers at this head | uses §1.12 | its §§2.1, 3.1, 4.2 cite GroebnerGeometry §1.12 in *Needs:*; §2.1 lifts a reduced basis to `B[1/s]` and maps it on to any nontrivial ring | true |
| Scope line after the deletion | "Left to other roadmaps", first item | parameter strata belong to ComprehensiveGroebnerSystemsAndCovers | that roadmap's scope: "owns … comprehensive … systems"; GroebnerGeometry "owns ordinary" Gröbner theory | agrees; nothing lost, the use is in the consumer list |

The rows for §1.12's statement, hypotheses and Check are untouched by this change and stand as in the previous review, of `51d19a1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.12 | no other roadmap (own §§1.1–1.2, §1.5; Mathlib `Module.Basis.baseChange`; Tau Ceti `Ideal.tensorQuotientMvPolynomialEquiv`) | both declarations at the pins | yes | no supplier roadmap edge |
| Downstream consumers | ComprehensiveGroebnerSystemsAndCovers (a consumer this pull request adds, not a supplier) | yes, at this head | yes: its "From GroebnerGeometry" entry cites §1.12 for monic and reduced bases along maps to a nontrivial ring | no supplier edge is created |

- Source locators checked against the text: 0. The changed lines carry no source locator; the targets of the seeded sample lie in untouched text that the change does not cite or affect.
- Library declarations opened at the pin, 2: `Module.Basis.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Basis.lean`), `Ideal.tensorQuotientMvPolynomialEquiv` (`TauCeti/RingTheory/MvPolynomial/Quotient/Basic.lean`).
- Cross-roadmap citations resolved, 1: ComprehensiveGroebnerSystemsAndCovers at this head (three *Needs:* citations of §1.12 and its supplier entry).
- Record: against the merge base the folder has 30 insertions and 0 deletions; one heading added (§1.12); no layer or item removed, renumbered or retitled; no Lean declaration changed.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only `TauCetiRoadmap/ComprehensiveGroebnerSystemsAndCovers/`, its own new roadmap.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside. The one-tactic probe and the `#check` comparison were not repeated: no declaration changed.
- Pull request text, read against the head: the title names the roadmap the pull request adds; the second bullet of the description ("Add monic base change as GroebnerGeometry §1.12 …") is what the head contains. The change since `51d19a1` adds list entries only and leaves nothing unstated.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared: none states base change of Gröbner bases, and the changed lines add no object. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages (the *Needs:* line, two supplier entries, one consumer entry) compared with 0 sources: they cite none and name library declarations; largest share of locators not recounted (no locator changed; MillerSturmfels by the earlier count, not readable); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). §1.12 serves comprehensive Gröbner systems. Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea (uncertified): not read, so the wording of §1.12 was not compared with a textbook account of Gröbner bases under specialization.

## Source issues

- none

## For the human reviewers

- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; the wording of §1.12 (`TauCetiRoadmap/GroebnerGeometry/README.md`, lines 400–418), which cites no source, was compared with no text.
