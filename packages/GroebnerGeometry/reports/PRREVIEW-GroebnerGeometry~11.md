# Review of GroebnerGeometry (pull request #6142 at 51d19a1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `3e2502f`. The change adds §1.12 (base change of a monic Gröbner basis along an arbitrary ring map to a nontrivial ring) at the end of Layer 1 and one line to the scope section; the statement, its proof route, its Check and its two library inputs were verified by hand and against the pinned Tau Ceti and Mathlib, and the pinned library proves it only for injective maps, so it is no duplicate. Accepted: there is no finding and no small correction; two format notes, neither blocking. One note is left for the human reviewers.

## N01 — §1.12 names one library input in words, and the supplier lists do not record either of its two inputs

The *Needs:* line of §1.12 (line 413) says "Mathlib tensor product of a basis"; the declaration is `Module.Basis.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Basis.lean`), and naming it lets a reader find it. The other input, `Ideal.tensorQuotientMvPolynomialEquiv` (`TauCeti/RingTheory/MvPolynomial/Quotient/Basic.lean`), is named in §1.12 but not under "From Tau Ceti", which lists the declarations the other sections use; an entry there, and one for `Module.Basis.baseChange` under "From Mathlib", would keep the lists complete.

## N02 — The line for the new consumer stands under "Left to other roadmaps" rather than with the other consumers

The line added to the scope section (lines 1397–1399) says which roadmap uses §1.12. The README records each such use under "Downstream consumers" (for instance the entry for §1.11 there); the sentence "They use the monic change-of-coefficients theorem in §1.12" would be found more easily as an entry of that list. The ownership sentence may stay where it is.

## Previous findings

The previous report read another pull request's head and was an acceptance with no finding. Its two remarks on untouched text are repaired in the text this head inherits from `main`:

- C01 (two declaration names not at the pin, §2.3 and the Tau Ceti supplier list): repaired; neither `AddMonoidAlgebra.isIntegralElem_single_one_iff` nor the truncated `AddSubmonoid.nsmulSaturation_inf_closure_eq` occurs in the README.
- N01 (direction of `e` in §1.1): repaired; §1.1 now reads "contraction to the variables in `Set.range e`".

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.12, basis assertion: `G` monic Gröbner basis of `I`, `φ : R → S`, `S ≠ 0` ⇒ `φ(G)` Gröbner basis of `I^e` | proof route by hand; `ℤ → 𝔽₂`, `G = {x + y}`; `ℤ → 𝔽₂`, `G = {x² − 2y}` | image is a Gröbner basis | `S[x]/I^e ≅ S ⊗ R[x]/I` free on standard monomials of `I`; remainder of `f ∈ I^e` lies in `I^e`, so is 0; `{x²}` is a basis of `(x²)` | holds |
| §1.12, hypothesis `S` nontrivial | `S = 0`, `G = {x}` | hypothesis excludes it | image `{0}`: leading exponent `0 ≠ x`, and `0 ∈ φ(G)` violates `ne_zero` of `IsReducedGroebnerBasis` | hypothesis needed, present |
| §1.12, hypothesis monic | `ℤ → 𝔽₂`, `2x + y`, lex `x > y` | leading exponent changes | over `ℤ`: `x`, coefficient 2; over `𝔽₂`: `y` | Check true; negative control |
| §1.12, standard monomials agree | `I = (x² − 2y)`, `ℤ → 𝔽₂` | same set | pinned definition `{c | ∀ p ∈ I, p ≠ 0 → ¬ degree p ≤ c}`; both sides: exponents not divisible by `x²` | holds |
| §1.12, normal form commutes with `φ` | `f = x³`, `G = {x² − 2y}`, `ℤ → 𝔽₂` | `φ(NF f) = NF(φ f)` | over `ℤ`: `NF = 2xy`, image `0`; over `𝔽₂`: `x³ = x·x²`, `NF = 0` | holds |
| §1.12, reduced maps to reduced | `{x + y}` over `ℤ → 𝔽₂`; general argument | reduced | monic kept, supports shrink, leading exponents kept; distinct members have distinct leading exponents, so `φ` is injective on `G` | holds |
| §1.12 against §1.10 (injective `φ`, field extensions) | `R → S` injective | §1.10's statements | special cases of §1.12 for monic bases; no contradiction | consistent |
| §1.12 against the pin | `TauCeti/RingTheory/MvPolynomial/Groebner/Map.lean` | not proved at the pin | every theorem there (`IsGroebnerBasis.map`, `IsReducedGroebnerBasis.map`, `normalForm_map`, `standardMonomials_map`) assumes `Function.Injective φ` or a field source | no duplication |
| Scope line: ComprehensiveGroebnerSystemsAndCovers uses §1.12 | its §§2.1, 3.1 and 4.2 at this head | "They use … §1.12" | its *Needs:* lines cite GroebnerGeometry §1.12 three times; its "From GroebnerGeometry" entry describes §1.12 as stated | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.12 | no other roadmap (own §§1.1–1.2, §1.5; Mathlib; Tau Ceti) | — | — | own sections exist and state Gröbner bases, normal forms, standard-monomial basis, reduced bases |
| Scope and ownership, "Left to other roadmaps" | ComprehensiveGroebnerSystemsAndCovers (a consumer added by this pull request, not a supplier) | yes, at this head | yes: it cites §1.12 for monic and reduced bases and standard monomials along maps to a nontrivial ring | no supplier edge is created |

- Source locators checked against the text: 0. §1.12 carries no source locator (it derives from §§1.1–1.2, 1.5 and the two library inputs, and the derivation is in its route); the targets of the seeded sample all lie in untouched text the change does not affect.
- Library declarations opened at the pin, 6: `MonomialOrder.IsGroebnerBasis` (`TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean`), `MonomialOrder.standardMonomials` and `IsGroebnerBasis.basisQuotient` (`…/Groebner/NormalForm.lean`), `MonomialOrder.IsReducedGroebnerBasis` (`…/Groebner/Reduced.lean`), `Ideal.tensorQuotientMvPolynomialEquiv` (`TauCeti/RingTheory/MvPolynomial/Quotient/Basic.lean`), `Module.Basis.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Basis.lean`); the theorems of `…/Groebner/Map.lean` read for the duplication check.
- Cross-roadmap citations resolved, 1: ComprehensiveGroebnerSystemsAndCovers, at this head.
- Record: against the merge base the folder has 23 insertions and 0 deletions; one heading added (§1.12, the next free id, after §1.11 and before the layer's Examples); no layer or item removed, renumbered or retitled; no Lean declaration changed (Layer 1 carries no theorem signatures in `Suggested.lean`, so none is owed).
- Dependency check: `depcheck: 25 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only `TauCetiRoadmap/ComprehensiveGroebnerSystemsAndCovers/`, its own new roadmap.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside. The one-tactic probe and the `#check` comparison were not repeated: no declaration changed.
- Pull request text, read against the head: the title names the roadmap the pull request adds; the description's second bullet ("Add monic base change as GroebnerGeometry §1.12 … along maps that may kill coefficients") is what the head contains. No removal, renumbering or supplier change of this folder is left unstated.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared: none states base change of Gröbner bases, and GroebnerEliminationAndBezout cites GroebnerGeometry 1.10 for the field case. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (§1.12) compared with 0 sources: it cites none, and Cox–Little–O'Shea, the natural comparison, is not readable; largest share of locators not recounted (no locator changed; MillerSturmfels by the previous count, not readable); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). §1.12 serves comprehensive Gröbner systems. Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea (uncertified): not read, so the wording of §1.12 was not compared with a textbook account of Gröbner bases under specialization.

## Source issues

- none

## For the human reviewers

- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; the wording of §1.12 (`TauCetiRoadmap/GroebnerGeometry/README.md`, lines 400–418), which cites no source, was compared with no text.
