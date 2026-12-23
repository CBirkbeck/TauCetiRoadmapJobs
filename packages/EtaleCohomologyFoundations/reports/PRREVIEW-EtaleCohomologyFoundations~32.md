# Review of EtaleCohomologyFoundations (pull request #8224 at 0205b7e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `aac8359`. The change adds one supplier section, §F.9, which classifies étale gerbes with a neutralisation along a closed subscheme by `H²(X, j_!j^*A)`, gives the five-term sequence, and extends neutralisations along universal homeomorphisms. I checked its statements, Checks, route and four supplier citations on degenerate and non-degenerate instances, and they hold. There are no findings, two small corrections (a missing supplier-table row for AlgebraicModuliForArithmeticGeometry, and the degree of the cone in the route) and no format notes. Nothing is left for a human to decide.

## C01 — The supplier contracts table has no row for AlgebraicModuliForArithmeticGeometry, which §F.9 now consumes

A reader who looks in `## Exact supplier contracts` for the roadmaps this one uses will not find the new supplier. Before this change no section cited AlgebraicModuliForArithmeticGeometry. Now the *Needs:* line of §F.9 (line 874) cites its §4.20, and so do the route and the first Check, but the table (lines 2432–2447) has no row for it. Appending a row at the end of the table would fix this, for instance: `| AlgebraicModuliForArithmeticGeometry | §4.20: banded gerbes on a site, their classification by H² through an injective embedding and the lifting gerbe, and its compatibility with change of site, for §F.9. |`.

## C02 — The route names "a class of the cone" without its degree

The route of §F.9 (line 869) reads the neutralised gerbe as "a class of the cone of `A → i_*i⁻¹A`", which the open–closed sequence identifies with `H²(X, j_!j^*A)`. That cone is `j_!j^*A[1]`, so the class meant lies in `H¹(X, Cone(A → i_*i⁻¹A))`. In degree 2 the cone gives `H³(X, j_!j^*A)` instead. The fix is to write "a class in `H¹(X, Cone(A → i_*i⁻¹A)) = H²(X, j_!j^*A)`".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.9 classification | `Z = ∅` | Pairs: a neutralisation over the empty scheme is unique, so pairs = `A`-gerbes. Class group: `j = id`, so `H²(X, j_!j^*A) = H²(X, A)` | holds; matches Check 1 | none |
| §F.9 classification | `Z = X`, `U = ∅` | `j_!j^*A = 0`, `H² = 0`; `(𝒢, s) ≃ (Tors A, trivial torsor)` via `Isom(s, −)`: one class | holds; matches Check 2 | none |
| §F.9 classification and sequence | `k = k̄`, `X = ℙ¹`, `Z = {0, ∞}`, `A = ℤ/n`, `n` invertible | Sequence: `0 → 0 → H²(X, j_!) → ℤ/n → 0` gives `ℤ/n`. Directly: `H²_c(𝔾_m, ℤ/n) = ℤ/n` | agree | none |
| five-term sequence | henselian pair `(A, I)`, torsion `A` | `H^q(X, A) ≅ H^q(Z, A)` (Stacks Thm 59.82.7), so `H²(X, j_!j^*A) = 0`: the pair is trivial with its neutralisation | consistent | none |
| five-term sequence | `A = 0` | all five terms 0; one class, the terminal gerbe | holds | none |
| no torsion hypothesis | `A = ℤ`, `ℙ¹_k̄`, `Z = {0, ∞}`, degree-1 analogue | Lemma 59.70.8 holds for every abelian sheaf; `H¹(X, j_!ℤ) = coker(ℤ → ℤ²) = ℤ`, since `H¹(ℙ¹, ℤ) = 0` | true | none |
| pullback clause | `f : X′ → X`, `Z′ = f⁻¹Z` | `f⁻¹j_!j^*A ≅ j′_!j′^*f⁻¹A` (Stacks Lemma 59.70.5) gives the map on `H²`; `f = id` gives the identity | holds | none |
| extension clause | `X = 𝔸¹_k̄`, `Z = {0}`, `Z′ = Spec k[t]/(t²)`, `A = 𝔾_m` | Automorphisms of a neutralisation: `H⁰(Z, i⁻¹𝔾_m) = H⁰(Z′, i′⁻¹𝔾_m) = (O^h_(𝔸¹,0))^×` on both sides | equivalence holds | none |
| extension clause, negative control | same, with bands `𝔾_(m,Z′)` and `𝔾_(m,Z)` | `(k[t]/t²)^×` against `k^×`: they differ by `1 + tk`, so restriction is not fully faithful | the inverse-image bands that §F.9 states are needed | none |
| Check 3 | `𝔸¹_k̄`, `z = 0` | `(i⁻¹𝔾_m)_z̄ = (k[t]^h_(t))^×`, which contains `1 + t ≠ 1`; `𝔾_(m,Z)` has stalk `k^×`, and `1 + t ↦ 1` | true | none |
| §0.7 open–closed sequence (used) | stalks at `x ∈ U` and `x ∈ Z` | `x ∈ U`: `(A_x ≅ A_x, 0)`; `x ∈ Z`: `(0, A_x ≅ A_x)`; Stacks Lemma 59.70.8 | exact | none |
| SchemeAndStackFoundations §2.11 (used) | `i` a closed immersion, hence finite | `R^q i_* = 0` for `q > 0`, so `H^q(X, i_*F) = H^q(Z, F)` by Leray | provides what the route uses | none |
| route, degree of the cone | `Cone(A → i_*i⁻¹A) ≃ j_!j^*A[1]` | `H¹(Cone) = H²(X, j_!j^*A)`; `H²(Cone) = H³(X, j_!j^*A)` | the degree must be 1 | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main ("Derived classification on arbitrary sites") | yes: `A`-gerbes on a small site classified by `H²` through an injective embedding and the lifting gerbe; change of site commutes with the class | not changed by the pull request; earlier in the merge order; no row in the supplier table (C01) |
| §F.9 | SchemeAndStackFoundations §2.11 | yes, on main and at head (unchanged) | yes: `finite_pushforward_exact` (`f_*` exact and `R^q f_* = 0` for every finite `f`) | already a row of the supplier table |
| §F.9 | §0.7 (this roadmap) | yes | yes: `openClosedShortComplex` is short exact for every Grothendieck-abelian coefficient category | Stacks Lemma 59.70.8 |
| §F.9 | §F.0.4 (this roadmap) | yes | yes: a universal homeomorphism gives an equivalence of étale sites; stacks are transported with it | Stacks Thm 59.45.2 |

Downstream use: TwistedBundlesAndHermitianPencilsPartIV §0.6(b)–(c), the one consumer of §F.9, has 5 clauses:
- a `μ_n`-gerbe on `X_et` → AlgebraicModuliForArithmeticGeometry §§4.1–4.2;
- a neutralisation of its inverse image along `Z` → AlgebraicModuliForArithmeticGeometry §4.3 `Neutralization`, with the change of site of §4.20;
- the class in `H²(X, j_!j^*μ_n)` → §F.9, with §0.7's `j_!` and Mathlib `Sheaf.H`;
- `Z ⊆ Z′` a universal homeomorphism → §F.0.4, through SchemeAndStackFoundations §0.23a;
- the unique extension of the neutralisation → §F.9.

Overlap check: I read EtaleDualityAndPerverseSheaves, ClassicalAdicEtaleCohomology, InverseGaloisAndArithmeticFundamentalGroups, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisons, SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry on main, and searched the open heads by object. None states gerbes neutralised along a closed subscheme. SchemeAndStackFoundations gives banded gerbes and their absolute `H²` classification to AlgebraicModuliForArithmeticGeometry, which §F.9 cites. TwistedBundlesAndHermitianPencils, at its open head, still names AlgebraicModuliForArithmeticGeometry as the home of the relative classification. That roadmap does not state it, and could not without citing §§0.7 and F.0.4 of this later roadmap, so the owner is §F.9. The other open revision of this README (it rewrites §§F.2.5a and F.10.4a and the consumer list) touches nothing near §F.9.

- Record: the README at `aac8359` and at the head both have 8 layers, with none removed or retitled. The diff is 29 added lines and 0 removed. §F.9 follows §F.1's last Check, before Layer EC.4. The id F.9 was unused (F.2–F.8 and F.10 are taken), and no fingerprint changes.
- Source locators checked against the text: Stacks Lemma 59.70.8 (095L, p. 114), §59.70 (03S2) and Lemma 59.70.5 (03S6), Theorem 59.45.2 (04DZ, p. 65), Theorem 59.82.7 (09ZI, p. 151). Milne's venue was read on the author's book page.
- Library opened at the pins: Tau Ceti `TauCeti/CategoryTheory/Sites/Descent/Neutralization.lean` (`Neutralization`, `IsNeutral`), `Descent/RelativeGerbe.lean` and `NonabelianCohomology/LiftingGerbe/`. None has a class map of gerbes or a relative classification, and Mathlib has no gerbes.
- Cross-roadmap citations resolved: 2 (AlgebraicModuliForArithmeticGeometry §4.20 and SchemeAndStackFoundations §2.11), plus 2 internal (§§0.7 and F.0.4); the cited §4.20 of the open TwistedBundlesAndHermitianPencils was also read.
- Automatic checks: `depcheck: 93 roadmaps, 389 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed`; supplier gaps 0. My own run of the full gate also reported the new folder TwistedBundlesAndHermitianPencilsPartIV as outside the folder, because that invocation does not know which folders belong to the pull request. The brief names that folder as the pull request's own, and the worker's run passed.
- Elaboration: `Suggested.lean`, which the pull request does not change, elaborates with `sorry` warnings only (6). §F.9 adds no declaration.
- Seeded sample: §0.7, the only sampled section the change relies on, was checked. §§0.5, 0.6 and 0.8–0.11 are untouched and unaffected.
- Filed text: none found.

Source independence: changed passages only. I compared 6 passages of §F.9 (the statement, the extension clause, the route and three Checks) with 1 source, Stacks (Étale Cohomology Lemma 59.70.8 and Theorems 59.45.2 and 59.82.7). They share nothing beyond the forced formula `0 → j_!j^*A → A → i_*i⁻¹A → 0`. §F.9 carries no source locator. Across the README the largest share is Stacks, about 99 of some 220 source mentions. No layer is added, removed or reordered, so contents were not compared.

Research link: §F.9 is the relative form, for a pair `(X, Z)`, of the classification of banded gerbes by `H²` that AlgebraicModuliForArithmeticGeometry §4.20 states after Milne (1980, IV §2) and Breen (1994). Its consumer, TwistedBundlesAndHermitianPencilsPartIV §0.6, uses it for twisted lines along thickened divisors, toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the READMEs.

Scope: mainstream mathematics — §F.9 is the relative form, derived in its route, of the classification of banded gerbes by `H²` (Milne, Étale Cohomology, Princeton University Press, Princeton Mathematical Series 33, 1980, IV §2; venue read on the author's book page), with the open–closed sequence and topological invariance (SGA 4, Springer Lecture Notes, 1972–73).

## Filed text

Filed text: none found.

## Not verifiable

- Milne, Étale Cohomology, IV §2 (the construction that the route of §F.9 follows through AlgebraicModuliForArithmeticGeometry §4.20): not opened; only its venue was checked.
- No refereed source states the relative classification of §F.9 in this exact form. The statement rests on the derivation in its route, from the sections it cites.

## Source issues

- none

## For the human reviewers

- none
