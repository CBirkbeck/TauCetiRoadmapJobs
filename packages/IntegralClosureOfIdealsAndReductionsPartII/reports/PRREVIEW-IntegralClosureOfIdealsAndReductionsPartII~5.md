# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `18fd259`. The statements, routes and Checks in §§6.8, 6.9 and 10.4, their supplier and consumer interfaces, preservation of the existing text, and the automatic checks support acceptance: no blocking finding remains. The previous small correction about unnecessary locality and format note about recording the consumer remain, giving one small correction and one format note, neither blocking. Nothing additional requires a human decision beyond final approval.

## C01 — The polynomial-ring comparison in §6.8(b) does not require locality

The phrase “a local subring” in `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md`, line 480, unnecessarily restricts this reusable comparison. The two inclusions in the route at lines 487–488 use only `R·M_j = R·g_j`; substituting the nonzero scalars `g_j` in the polynomial variables is invertible over `K`, so algebraic independence also needs no locality. For example, `R = A = k[x,y]`, `M = xA`, `g = x` gives `R[Mt] = R[xt] ≅ R[T]`, although `R` is not local. Replacing “a local subring” by “a subring” gives the general statement with the same proof and covers the consumer's use.

## N01 — The downstream list could record the consumer of the three additions

In `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md`, the list beginning at line 1903 could add that ResolutionInPositiveCharacteristic §§5.2, 5.3 and 5.6 use §10.4, §6.8 and §6.9 respectively. This would make those uses visible when the supplier sections are revised.

## Verified sound

Previous review: no findings to repair. Its C01 is unchanged: §6.8(b) still says “a local subring”; the computation above confirms the correction. Its N01 is unchanged: the downstream list still has no ResolutionInPositiveCharacteristic entry. No new section, target or source was added since that review's head, so its Scope line is retained below.

Removing just §§6.8–6.9 and §10.4 reproduces the merge-base README byte for byte. All nine existing layers and every existing item remain under their ids; no list or contents line changes. `Suggested.lean` and `metadata.toml` are unchanged, and the latter contains `core = true`. There are no changes outside the five roadmap folders named as this pull request's own.

Here `k` is a field, `t` a polynomial variable, and colons in §10.4 are submodules of the fraction field. Rows cover each added assertion and its Checks, including the two sampled sections within the change.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.8 definition, degree zero and empty index set | `J = ∅`; `M = (x,y)` | Empty algebra `A`; empty product `A`. Degree zero `A`, rather than `K`. | agrees | none |
| §6.8(a), grading and homogeneous components | `A = k[x,y]`, `M = (x,y)`, degree 2 | Coefficients `(x²,xy,y²)`; component `(x²,xy,y²)t²`; distinct monomial supports have zero intersection. | agrees | none |
| §6.8(a), fractional modules | `A = ℤ`, `M₁ = (1/2)ℤ`, `M₂ = (1/3)ℤ`, degree `(2,1)` | Coefficients `(1/12)ℤ`; component `(1/12)ℤ·t₁²t₂`. | agrees | none |
| §6.8(b), principal extension | `M = (x,y)`, `R = k[x,y/x]_(x,y/x)` | `RM = xR`; both algebras `R[xt]`; substitution inverse over `K` sends `t` to `t/x`. | agrees | none |
| §6.8(b), nonlocal extension | `R = A = k[x,y]`, `M = xA` | `RM = xR`; both algebras `R[xt] ≅ R[T]`. | locality unused | C01 |
| §6.8 first Check, nonprincipal extension | `R = k[x,y]_(x,y)`, `M = (x,y)` | `dim_k(MR/(x,y)MR) = 2`; a principal module has at most one generator. | excludes wrong principal model | none |
| §6.8 second Check, generator outside `M` | `A = M = k[x]`, `R = k[x]_(x)`, `g = 1/(1+x)` | `g ∉ M`, `g` a unit of `R`; `RM = Rg = R`; both algebras `R[t]`. | agrees | none |
| §6.9(a), uniform colon equality | DVR `A`, `I = (π²)`; `I = A`; `m = 0` | `(π^(2d+2m)):(π^(2m)) = (π^(2d))`; unit ideal gives `A = A`; `m = 0` gives `I^d:A = I^d`. | agrees | none |
| §6.9(a), Artin–Rees route | Bounds `n₁ = D+c`, `N = n₁+c′`, `n ≥ N` | `n+1−c′ ≥ n₁+1`; initial degree `r ≥ n₁` gives `H_r = 0`, contradicting a nonzero initial form. | bounds sufficient | none |
| §6.9(a), nonreduced negative control | `A = k[ε]/(ε²)`, `I = (ε)`, `d ≥ 2`, `m = 1` | Left side `(ε)`; right side `0`; `ε² = 0`. | regular-element hypothesis necessary | none |
| §6.9(a′), generator test and uniform exponent | Two generators, common exponent `m = 2` | Length `2(2−1)+1 = 3`; each degree-three monomial contains a generator squared; `I³x ⊆ I^(d+3)`. | implication follows from (a) | none |
| §6.9(a′), negative control | `I = (ε)`, `d = 2`, generator `ε`, element `ε` | `ε·ε = 0 ∈ I³`, but `ε ∉ I² = 0`. | regular-element hypothesis necessary | none |
| §6.9(b), chart and denominator identities | `A = k[x]`, `I = (x²)`, `g = x²` | Chart `A`; `IC = gC = x²A`; `⋃ I^m/g^m = A`; closed powers `(x^(2d))`. | agrees | none |
| §6.9(b), clearing a chart representation | `x/g^d = y/g^r`, `y ∈ I^r` | `g^r x = g^d y ∈ I^(d+r)`; generator criterion returns `x ∈ I^d`. | exponent is sufficient | none |
| §6.9 second Check, nonnormal chart | `I = (x²,y²)`, `d ≥ 1`, `z = x^(2d−1)y` | `z² = (x²)^(2d−1)y² ∈ I^(2d)`; `z ∉ I^d`; `y/x` is integral but absent from the chart. | normality hypothesis necessary | none |
| §6.9 third Check, charts at generators | `I = (x,y)`, `g = x,y` | Charts `k[x,y/x]`, `k[x/y,y]`; `(x,y)^d` consists of monomials of total degree at least `d`. | charts and powers normal | none |
| §6.9 third Check, intersection description | `g = x+y`; `u = y/g` | Chart `k[g,u]`; localized charts `k[g,u,(1−u)⁻¹]`, `k[g,u,u⁻¹]`; intersection `k[g,u]`. | agrees | none |
| §6.9 third Check, nonpolynomial chart | `g = x²` | `x/g = x⁻¹`, `y/g = y/x²`; chart `k[x,x⁻¹,y]` has nonconstant unit `x`. | normal, not polynomial over `k` | none |
| §10.4 definition and (a), localization | `A = ℤ`, `M = (2/3)ℤ`, `S = {2ⁿ}` | `(A:M) = (3/2)ℤ`; both localized colons equal `3ℤ[1/2]`. | agrees | none |
| §10.4(a), zero and nonfinite modules | `M = 0`; then `M = ℤ[1/2]`, `A = ℤ`, `S = {2ⁿ}` | Zero module: both sides `ℚ`. Nonfinite module: left `0`, right `ℤ[1/2]`. | finiteness necessary | none |
| §10.4(b), principal colon and double colon | `A = k[x,y]`, `M = y⁻¹(y,x)` | Common denominator `y`, gcd `1`; colon `yA`, double colon `y⁻¹A`, product `A`. | agrees | none |
| §10.4(b), nonzero-module hypothesis | `A = ℤ`, `M = 0` | Colon `ℚ`, double colon `0`, product `0 ≠ ℤ`. | nonzero hypothesis necessary | none |
| §10.4 factoriality Check | `A = k[x,y,z]/(xz−y²)`, `M = A+A(x/y)`, `p = (y,z)` | `v_p(x,y,z) = (0,1,2)`; colon `p`; `dim_k p/(x,y,z)p = 2`, so `p` is not principal. | excludes nonfactorial model | none |

- Sources opened for the changed routes and context: Das–Roy §2 and Lemma 3.1, pp. 3–4; Huneke–Swanson Definition 5.6.2, p. 114, Proposition 8.5.7 and Lemma 8.5.8, pp. 169–170; Lipman Proposition 6.2 and Lemma 6.3, pp. 208–209; Temkin Lemma A.1.1 and Corollary A.1.2, pp. 61–62. No new literature locator is asserted by the additions; their displayed derivations were checked.
- Pinned inputs opened: `Submodule.mem_div_iff_forall_mul_mem` (`Mathlib/Algebra/Algebra/Operations.lean:873`), `Ideal.exists_pow_inf_eq_pow_smul` (`Mathlib/RingTheory/Filtration.lean:387`), `reesAlgebra` and its Noetherian instance (`Mathlib/RingTheory/ReesAlgebra.lean:38`, line 129), `DirectSum.Decomposition` (`Mathlib/Algebra/DirectSum/Decomposition.lean:55`), `IsIntegrallyClosed` (`Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean:74`), `UniqueFactorizationMonoid` (`Mathlib/RingTheory/UniqueFactorizationDomain/Defs.lean:136`).
- Near-match opened: `Submodule.map_colon_localized'` (`TauCeti/Algebra/Module/LocalizedModule/Submodule.lean:270`) concerns colons valued in the scalar ring; §10.4 concerns colons valued in `K`. No duplicate of the added fractional statement, multi-Rees comparison or stable-power theorem was located in the pinned libraries or the roadmap search.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; none set aside. Independent reruns: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration: exit 0 with exactly 18 `sorry` warnings. A copy with `#check @name` for all 32 declarations retained the expected binders; no signature changed. None of the 18 theorems closed with `simp`, `rfl` or `infer_instance`; warnings about failed probe tactics belong only to the copy.
- Headline coverage is unchanged: valuative criteria and Samuel function; analytic-spread bounds; Mori–Nagata; Rees's birational-algebra criterion; Rees valuations and asymptotic primes; Ratliff, Burch and McAdam; Rees and Böger multiplicity. The 18 corresponding declarations remain; the additions introduce no replacement headline or stand-in.
- Pull-request prose matches this folder: “new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes” describes its three README additions. No removed theorem, supplier, heading or declaration is concealed.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | yes, on main, README line 68 | yes | Integral elements form the closure ideal; its Conventions identify integral closedness with equality. |

Internal citation: §6.8 → §6.3(b), README line 326, resolves to the multi-Rees construction for ideals. The added fractional-module extension specifies its own construction and grading argument. §10.4 has only library prerequisites. No new upward edge or cycle arises.

Downstream use: fractional colons for ResolutionInPositiveCharacteristic §5.2, 3 clauses: localization of the finite spans → §10.4(a); principality over factorial local rings → §10.4(b); inverse double colon and unit product → §10.4(b).

Downstream use: polynomial charts for ResolutionInPositiveCharacteristic §5.3, 2 clauses: homogeneous coefficient membership → §6.8(a); polynomial algebra after nonzero principal extension → §6.8(b).

Downstream use: closed powers for ResolutionInPositiveCharacteristic §5.6, 3 clauses: Noetherian nonzero ideal and normal charts → §6.9(b)'s hypotheses; uniform large-power threshold → §6.9(a),(b); replacing the ideal by its `d`th power, `d ≥ max(1,N)`, gives closed positive powers since `dn ≥ N` → §6.9(b).

Overlap check: read IntegralClosureOfIdealsAndReductions, LocalUniformization and DeformationAndDerivedPatchingAlgebraPartII on main, NormalizedLinksAndModelFunctions (#4796), DeformationAndDerivedPatchingAlgebra (#3027), and SchemeAndStackFoundations (#4629, #6898, #5447). Ideal closure belongs to the base; ordinary associated graded rings to GroebnerGeometry; Rees modules to DeformationAndDerivedPatchingAlgebraPartII; blow-up points to LocalUniformization §2.6. The common chart notation `A[M/g]` agrees; the added grading, stable-power and fractional-colon results are owned here. No competing owner of those results was found. The reported collision at SchemeAndStackFoundations §0.32 concerns another folder, not these additions.

Source independence: changed passages only; 8 passages compared against 4 mathematical texts and the pinned Mathlib definitions, with no copied expression identified and no shared nine-word sequence with those four texts. The comparison covered the multi-Rees definition and route, stable-power statement and route, normal-chart route and Check, and fractional-colon definition and route. Huneke–Swanson has the largest existing citation share (169 of 186 explicit source-name occurrences in Layers 5–13); no literature locator was added. No layer was added, removed or reordered, so the arrangement comparison is unchanged.

Research link: the README's valuative and multiplicity programme is classical commutative algebra in Huneke–Swanson (2006). The new normal-chart argument connects integral closure to birational modifications, as in Lipman (1969), §§5–6, and Temkin (2023), Appendix A.1; ResolutionInPositiveCharacteristic §§5.2–5.6 explicitly consume all three additions.

Scope: mainstream mathematics — headline targets from Huneke–Swanson, Integral Closure of Ideals, Rings, and Modules (Cambridge Univ. Press, LMS Lecture Note Ser. 336, 2006; title page of the cached copy); the added sections are standard commutative algebra, §6.9 (a) being Ratliff–Rush, Indiana Univ. Math. J. 27 (1978) (venue from HS's bibliography); no source author matches the pull request's author.

## Not verifiable

- The original Ratliff–Rush article was not opened; the present check of §6.9(a) verifies its displayed Artin–Rees route, not a locator in that article.
- The other sampled targets—§§5.1, 5.4, 6.5, 7.1, 8.2, 8.3, 9.2, 9.5, 9.7, 10.2, 12.6, 12.7 and 12.8—are untouched and unaffected; their source certifications were not repeated in this review of the change.

## Source issues

- none

## For the human reviewers

- none
