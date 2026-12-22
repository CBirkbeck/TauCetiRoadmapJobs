# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #7690 at 02752b8)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the two lines changed since `dfe5efa`, which drop the unneeded locality hypothesis from §6.8 (b), and of the pull request's title and description against this head. The repaired statement is true at its new generality and no finding remains. There is one small correction (the consumer's supplier contract still quotes the old wording of §6.8 (b)) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide beyond final approval.

## C01 — The consumer's contract for §6.8 (b) still quotes the statement with "a local subring"

A reader who compares the supplier contract with the supplier now finds two different hypotheses for the same item. In `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`, under "From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII" (line 918), the entry for §6.8 reads "(b) if R ⊇ A is a local subring of K with R·M_j = R·g_j and g_j ≠ 0 for every j", while §6.8 (b) of `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md` (line 480) now reads "a subring of `K`". The quoted special case is true and covers the use in ResolutionInPositiveCharacteristic §5.3, so nothing stated is false; replacing "a local subring" by "a subring" in that entry makes the two agree.

## N01 — The downstream list could record the consumer of the three additions

In `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md`, the list under "Downstream consumers" (line 1901) has no entry for ResolutionInPositiveCharacteristic, whose §§5.2, 5.3 and 5.6 use §10.4, §6.8 and §6.9. The same pull request adds such an entry to LocalUniformization and to StableReduction; one here would be consistent with them.

## Previous findings

- none — the previous report (of `dfe5efa`) had no finding. Its small correction C01 is repaired: §6.8 (b) now reads "if `R ⊇ A` is a subring of `K` with `R·M_j = R·g_j` and `g_j ≠ 0` for every `j`". Its format note N01 is not taken up and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.8 (b), nonlocal `R` | `R = A = k[x,y]`, `M = xA`, `g = x` | `RM = xR = Rg`; `R[Mt] = R[xt]`; `xt ↦ T` gives `R[T]`, inverse over `K` is `t ↦ t/x`. | agrees | none |
| §6.8 (b), fractional module, nonlocal `R` | `R = A = ℤ`, `M = (1/2)ℤ`, `g = 1/2` | `RM = (1/2)ℤ = Rg`; both algebras `ℤ[t/2] = ⊕ 2⁻ⁿℤ·tⁿ`, polynomial in `t/2`. | agrees | none |
| §6.8 (b), two inclusions of the route without locality | general `R`, `RM_j = Rg_j` | `M_j t_j ⊆ R·g_j t_j`; `g_j = Σ r_i m_i` gives `g_j t_j = Σ r_i (m_i t_j)`; only the equality of spans is used. | route sufficient | none |
| §6.8 (b), algebraic independence | `g_j ≠ 0` in `K`; then `g = 0` | `t_j ↦ g_j t_j` is a `K`-automorphism of `K[t]` with inverse `t_j ↦ t_j/g_j`; for `g = 0` the image is `R`, not polynomial. | `g_j ≠ 0` necessary and present | none |
| §6.8 (b), `R` strictly larger, nonlocal | `A = k[x,y]`, `M = (x,y)`, `R = k[x, y/x]` | `RM = xR`; `R[Mt] = R[xt, yt] = R[xt]` since `yt = (y/x)·xt`. | agrees | none |
| §6.8 first Check against the new wording | `R = k[x,y]_(x,y)`, `M = (x,y)`; `R = k[x,y]` | `dim_k MR/(x,y)MR = 2`, not principal in either ring; hypothesis of (b) fails, so no contradiction. | Check still true and still a negative control | none |
| §6.8 second Check against the new wording | `A = M = k[x]`, `R = k[x]_(x)`, `g = (1+x)⁻¹` | `RM = R = Rg`, `g ∉ M`; `R[t] = R[gt]` since `g` is a unit of `R`. | agrees | none |

The rows of the previous review for the untouched statements (§§6.8 (a), 6.9 and 10.4) stand as in the previous review, of `dfe5efa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.8 | (no other roadmap) | — | — | Its `*Needs:*` line cites only this roadmap's §6.3 (line 320, present) and Mathlib `MvPolynomial`, `DirectSum.Decomposition`, `Algebra.adjoin`. |

- Change since `dfe5efa`: one line of `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/README.md` (line 480); `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; the diff adds no section, target, source or layer.
- Citations of the changed item resolved: ResolutionInPositiveCharacteristic §5.3 `*Needs:*` (line 385), its Layer 5 Dependencies (line 488) and its supplier contract (line 918) cite §6.8; the weakened hypothesis covers every use (C01 for the stale quotation).
- Pull request text against this head: the title names the roadmap the pull request adds; the description names this folder as a supplier addition, "new sections at the end of a layer, cited from this roadmap … nothing else in those folders changes", which matches the change against main (102 inserted lines, 0 deleted; §§6.8 and 6.9 after §6.7, §10.4 after §10.3; no heading or Lean declaration removed; no supplier added or dropped). No sentence about this folder is contradicted by the head and no change of it is left unstated.
- Changes outside the five folders the pull request owns: none.
- Automatic checks: all passed at this head, none set aside. Reruns: `depcheck: 83 roadmaps, 329 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean`: exit 0, 18 `sorry` warnings and no other message.
- Fingerprints: no unit of this folder changes fingerprint, so no record is required.
- Filed text: none found.

Overlap check: read IntegralClosureOfIdealsAndReductions, LocalUniformization, DeformationAndDerivedPatchingAlgebraPartII (as in the previous review; the change touches no ownership); nothing shared. No open pull request changes this roadmap or drops an id it cites; the two ids several pull requests add (SchemeAndStackFoundations §§0.32 and 4.26) are in another folder, and the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; 1 passage (the hypothesis of §6.8 (b)) compared with Das–Roy §2 and Huneke–Swanson Definition 5.6.2, none shared; largest share huneke-swanson, as in the previous review; no layer added, removed or reordered, so the contents comparison is unchanged: independent.

Research link: the README's valuative and multiplicity programme is classical commutative algebra in Huneke–Swanson (2006). The new normal-chart argument connects integral closure to birational modifications, as in Lipman (1969), §§5–6, and Temkin (2023), Appendix A.1; ResolutionInPositiveCharacteristic §§5.2–5.6 explicitly consume all three additions.

Scope: mainstream mathematics — headline targets from Huneke–Swanson, Integral Closure of Ideals, Rings, and Modules (Cambridge Univ. Press, LMS Lecture Note Ser. 336, 2006; title page of the cached copy); the added sections are standard commutative algebra, §6.9 (a) being Ratliff–Rush, Indiana Univ. Math. J. 27 (1978) (venue from HS's bibliography); no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (§§5.2, 5.3, 5.4, 6.4, 6.6, 7.3, 7.4, 8.2, 9.7, 10.1, 11.3, 11.4, 12.2, 12.4) falls in untouched text, apart from §6.9, which the diff does not change; their locators were not checked again in this incremental re-review.
- The original Ratliff–Rush article was not opened (as in the previous review); §6.9 (a) is unchanged.

## Source issues

- none

## For the human reviewers

- none
