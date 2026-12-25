# Review of EtaleCohomologyFoundations (pull request #8224 at 8fbc132)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `aac8359`. The folder's text is the one the previous review read (the head moved in other folders only), so the added supplier section §F.9 was checked again in full: its classification of gerbes neutralised along a closed subscheme by `H²(X, j_!j^*A)`, the five-term sequence, the pullback and extension clauses, the three Checks and the four citations on its *Needs:* line all hold on the instances computed below. Accepted; the two small corrections of the previous review are not yet made and are repeated (a missing supplier-table row, and the degree of the cone in the route), there are no format notes, and nothing is left for a human to decide.

## C01 — The supplier contracts table has no row for AlgebraicModuliForArithmeticGeometry, which §F.9 consumes

A reader who looks in `## Exact supplier contracts` for the roadmaps this one uses does not find the supplier the change introduces. The *Needs:* line of §F.9 (line 874), its route (line 867) and its first Check (line 879) cite AlgebraicModuliForArithmeticGeometry §4.20, and these are the only three places in the README that name that roadmap; the table (lines 2432–2447) has no row for it. Not repaired since the previous review. Appending a row at the end of the table would do, for instance `| AlgebraicModuliForArithmeticGeometry | §4.20: banded gerbes on a site, their classification by H² through an injective embedding and the lifting gerbe, and its compatibility with change of band and of site, for §F.9. |`.

## C02 — The route names "a class of the cone" without its degree

The route of §F.9 (line 869) reads the neutralised gerbe as "a class of the cone of `A → i_*i⁻¹A`", identified with `H²(X, j_!j^*A)`. The open–closed sequence gives `Cone(A → i_*i⁻¹A) ≃ j_!j^*A[1]`, so the class meant is in `H¹` of the cone; an implementer who reads "class" in degree 2, the degree of every other group in the section, lands in `H³(X, j_!j^*A)`. Not repaired since the previous review. Writing "a class in `H¹(X, Cone(A → i_*i⁻¹A)) = H²(X, j_!j^*A)`" settles it.

## Verified sound

Previous review's findings: it had none. Its small corrections C01 and C02 are not repaired (the folder is unchanged since the head it read) and are repeated above.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.9 classification | `Z = ∅` | A neutralisation over the empty scheme is unique, so pairs = `A`-gerbes; `j = id` gives `H²(X, j_!j^*A) = H²(X, A)` | holds; Check 1 true | none |
| §F.9 classification | `Z = X` | `U = ∅`, `j_!j^*A = 0`, group `0`; a pair `(𝒢, s)` is equivalent to `(Tors A, A)` by `Isom(s, −)`: one class | holds; Check 2 true | none |
| §F.9 classification, general | fibre of `RΓ(X, A) → RΓ(Z, i⁻¹A)` | Pairs (gerbe, trivialisation on `Z`) have classes in `H²` of the fibre; fibre `= RΓ(X, j_!j^*A)` since `R^q i_* = 0`, `q > 0` | agree | none |
| five-term sequence | `X = ℙ¹` over `k = k̄`, `Z = {0, ∞}`, `A = ℤ/n`, `n ∈ k^×` | `H¹(ℙ¹) = 0 → H¹(Z) = 0 → H²(X, j_!) → ℤ/n → H²(Z) = 0`; directly `H²_c(𝔾_m, ℤ/n) = ℤ/n` | agree | none |
| five-term sequence | `A = 0` | all five terms `0`; one pair, the terminal gerbe | holds | none |
| five-term sequence, first map | `Z = X` | `H¹(X, A) → H¹(X, A)` is the identity, `H²(X, A) → H²(X, A)` the identity, middle term `0` | exact | none |
| no torsion hypothesis | `A = ℤ`, `ℙ¹_k̄`, `Z = {0, ∞}`, one degree lower | Lemma 59.70.8 is for every abelian sheaf; `H¹(X, j_!ℤ) = coker(ℤ → ℤ²) = ℤ` | no torsion used | none |
| pullback clause | `f : X′ → X`, `Z′ = f⁻¹Z`; `f = id` | `f⁻¹j_!j^*A ≅ j′_!j′^*f⁻¹A` (Stacks Lemma 59.70.5); `f = id` gives the identity on `H²` | holds | none |
| extension clause | `X = 𝔸¹_k̄`, `Z = {0}`, `Z′ = V(t²)`, `A = 𝔾_m` | Automorphisms of a neutralisation: `Γ(Z, i⁻¹𝔾_m) = (k[t]^h_(t))^× = Γ(Z′, i′⁻¹𝔾_m)` | equivalence | none |
| extension clause, wrong variant | same, bands `𝔾_(m,Z′)` and `𝔾_(m,Z)` | `(k[t]/t²)^× → k^×` has kernel `1 + tk ≠ 1`: not faithful | the stated inverse-image bands exclude it | none |
| Check 3 | `𝔸¹_k̄`, `z = 0` | `(i⁻¹𝔾_m)_z̄ = (k[t]^h_(t))^× ∋ 1 + t`; `𝔾_(m,Z)` has stalk `k^×`, where `1 + t ↦ 1` | true | none |
| route through `I/A` | fibre product `C` of `RΓ(X, I/A)` and `RΓ(Z, i⁻¹I)` over `RΓ(Z, i⁻¹(I/A))` | `RΓ(Z, i⁻¹A) → C → RΓ(X, I/A)`; `H¹(X, I) = H²(X, I) = 0` gives `H¹(C) = H²(X, j_!j^*A)` | route sound; `i⁻¹I` need not be injective and is not used as such | none |
| route, degree of the cone | `Cone(A → i_*i⁻¹A) ≃ j_!j^*A[1]` | `H¹(Cone) = H²(X, j_!j^*A)`; `H²(Cone) = H³(X, j_!j^*A)` | degree must be 1 | C02 |
| §0.7 open–closed sequence (sampled; cited) | stalks at `x ∈ U`, `x ∈ Z` | `x ∈ U`: `A_x = A_x → 0`; `x ∈ Z`: `0 → A_x = A_x` | short exact; Stacks Lemma 59.70.8 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main, "Derived classification on arbitrary sites"; the pull request does not change that folder | yes: `gerbeClass` through `A ↪ I` and the `I/A`-torsor `P_z`, `gerbeClassification`, class zero = neutral, band and site change commute with the class | earlier in the merge order; no row in the supplier table (C01) |
| §F.9 | SchemeAndStackFoundations §2.11 | yes | yes: `finite_pushforward_exact`, `f_*` exact and `R^q f_* = 0` for `q > 0`, every finite `f`; a closed immersion is finite | already a row of the supplier table |
| §F.9 | §0.7 (own) | yes | yes: `j_!` for every open immersion, and the short exact `j_!j^*F → F → i_*i^*F` for every coefficient category with Grothendieck abelian sheaves | |
| §F.9 | §F.0.4 (own) | yes | yes: for every universal homeomorphism the base-change equivalence of étale sites, with composition and base-change coherence, and transport of sheaves | |

Overlap check: read EtaleDualityAndPerverseSheaves, ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisons (open) and, by object, every README on main and at the open heads; nothing shared. No other roadmap states gerbes neutralised along a closed subscheme. The open TwistedBundlesAndHermitianPencils says in its scope that this classification "belongs to AlgebraicModuliForArithmeticGeometry", but states nothing; that roadmap is earlier in the merge order than this one and could not use §§0.7 and F.0.4, so §F.9 is the owner. The other open pull request that touches this folder adds §F.2.8 (proper excision) in Layer EC.4 and merges cleanly; the unrelated tree-wide one conflicts in this README but touches nothing near §F.9, and the description's shared-folder paragraph names both.

- Record: 29 lines added, 0 removed; all 8 layers of the README at `aac8359` stand with their titles; §F.9 follows the last Check of §F.1 at the end of Layer EC.3; the id F.9 was free (F.0–F.8 and F.10 are in use).
- Source locators checked against the text: 4, Stacks Lemma 59.70.8 (095L), Lemma 59.70.5 (03S6), Theorem 59.45.2 (04DZ), Proposition 59.55.2 (03QP), each read at its statement. §F.9 itself carries no source locator.
- Library at the pins: Tau Ceti `TauCeti/CategoryTheory/Sites/Descent/` (gerbes, banding, change of band, neutralisation) searched by object: no classification of gerbes relative to a closed subscheme; Mathlib has no gerbes. §F.9 is not already in a library.
- Cross-roadmap citations resolved: 2 (AlgebraicModuliForArithmeticGeometry §4.20, SchemeAndStackFoundations §2.11) and 2 internal (§§0.7, F.0.4).
- Automatic checks: `depcheck: 134 roadmaps, 644 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; every check of the worker passed.
- Elaboration: `Suggested.lean` (unchanged by the pull request; §F.9 adds no declaration) elaborates with 6 `sorry` warnings and nothing else.
- Seeded sample: §0.7 is the one sampled section the change relies on, checked above; §§0.5, 0.6 and 0.8–0.11 are untouched and unaffected. Pull request text: its sentence on this folder ("new sections at the end of a layer, cited from this roadmap") agrees with the head.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIV §0.6 (the consumer of §F.9), 4 clauses: a `μ_n`-gerbe with a neutralisation along `Z` → AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20; its class in `H²(X, j_!j^*μ_n)` → §F.9 with §0.7; `Z ⊆ Z′` a universal homeomorphism → §F.0.4; unique extension of the neutralisation → §F.9.

Source independence: changed passages only; 6 passages of §F.9 (statement, extension clause, route, three Checks) compared with 1 source (Stacks, Lemmas 59.70.5 and 59.70.8, Theorem 59.45.2, Proposition 59.55.2), none shared beyond the forced formula `0 → j_!j^*A → A → i_*i⁻¹A → 0`; largest share Stacks; no layer added, removed or reordered, so contents not compared.

Research link: §F.9 is the relative form, for a pair `(X, Z)`, of the classification of banded gerbes by `H²` that AlgebraicModuliForArithmeticGeometry §4.20 states after Milne (1980, IV §2) and Breen (1994). Its consumer TwistedBundlesAndHermitianPencilsPartIV §0.6 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the READMEs.

Scope: mainstream mathematics — §F.9 is the relative form, derived in its route, of the classification of banded gerbes by `H²` (Milne, Étale Cohomology, Princeton University Press, Princeton Mathematical Series 33, 1980, IV §2; venue read on the author's book page), with the open–closed sequence and topological invariance (SGA 4, Springer Lecture Notes, 1972–73).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the fingerprint report for this head could not be made, and the pull request carries no record file under `goals/fingerprint-changes/`; whether the added section calls for one was not decided here.
- Milne, Étale Cohomology, IV §2 (the construction behind AlgebraicModuliForArithmeticGeometry §4.20, which the route of §F.9 follows): not opened; the `Scope:` line is carried from the previous review, and its venue was not read again.
- No refereed source states the relative classification of §F.9 in this form; it rests on the derivation in its route from the sections it cites, which was checked above.

## Source issues

- none

## For the human reviewers

- none
