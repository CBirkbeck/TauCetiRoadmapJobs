# Review of ModularIwasawaMainConjecturesPartII (pull request #4800 at 7de5ab8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `651443e`: the `*Needs:*` line and closing paragraph of §0.1, the Dependencies of Layer 0 and the paragraph "From IntegralIwasawaTheory". The three small corrections and the format note of the previous review are all repaired, the repairs introduce no new problem, and the sections they cite exist at this head with the content attributed to them. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review had no finding (no R-numbered remark); its small corrections and format note are accounted for here.

- C01 — repaired: "IntegralIwasawaTheory §§0.2a–0.2b, 2.7a" now stands in the `*Needs:*` line of §0.1, in the Dependencies of Layer 0, and, with one clause per section, in "From IntegralIwasawaTheory".
- C02 — repaired: "The cyclotomic restriction in §0.1 and the arithmetic constructions specific to the imaginary quadratic setting remain here; the anticyclotomic tower is used in §5.4." No absent target is promised.
- C03 — repaired: the description now says the pull request updates both downstream roadmaps, names what each consumes, and that their dependencies and supplier contracts are updated.
- N01 — repaired: "the maximal multivariate ℤ_p-extension of an imaginary quadratic field (the `ℤ_p²`-extension of the Conventions)".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §0.1 closing paragraph: rank two of the maximal multivariate ℤ_p-extension of imaginary quadratic `K`, from IntegralIwasawaTheory §2.7a (`r₂ + 1 + δ`) | imaginary quadratic `K` (`r₁ = 0`, `r₂ = 1`), every `p`; `K = ℚ` | Semilocal rank `[K:ℚ] = 2`; unit image rank `r₁ + r₂ − 1 − δ = −δ ≥ 0` forces `δ = 0`; rank `1 + 1 + 0 = 2` | Conventions: `Γ ≅ ℤ_p²`; §0.1: rank `r₂ + 1 = 2`. `ℚ`: `0 + 1 + 0 = 1`, not 2 | Agree; none |
| Same paragraph: "the anticyclotomic tower is used in §5.4" | `p > 2` split (the hypothesis of §5.4) | Complex conjugation on `Γ ≅ ℤ_p²` has eigenvalues `+1, −1`; for odd `p` the `−1` quotient is `ℤ_p`, rank one | §5.4: "`K_∞` the anticyclotomic `ℤ_p`-extension", `Λ = ℤ_p[[Gal(K_∞/K)]]`, rank one | Consistent; the sentence claims use only; none |
| "From IntegralIwasawaTheory": §§0.2a–0.2b "the multivariate ℤ_p-extension structure and its uniform layers" | index set of 2 elements, `n = 0, 1` | Supplier §0.2b: `[K_n : K] = p^{nd}`, so `1` and `p²` for `d = 2` | Ray tower of §0.1: layer group `ℤ_p²/pⁿℤ_p²`, order `p^{2n}`: `1`, `p²` | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `651443e`.

- Cross-roadmap citations resolved: 3 (IntegralIwasawaTheory §0.2a, §0.2b, §2.7a, each a heading of that roadmap's README at this head of the same pull request, with the content the contracts paragraph attributes to it); §5.4 of this README resolved (heading "Anticyclotomic `θ`-components").
- Source locators: the change adds, removes or alters none; no target of the seeded sample falls in the changed passages.
- Record: no heading, layer or Lean declaration removed, added or retitled against the merge base (8 lines: 5 inserted, 3 removed).
- Dependency check output: `depcheck: 37 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line. IntegralIwasawaTheory is on main and earlier in the merge order; the three cited sections are added by this same pull request.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output (exit 0); it has no declaration and the change does not touch it, so no signature comparison and no one-tactic probe applies.
- Pull request text: title and description read against this head; no sentence contradicted, and the revision of this roadmap (§0.1 consumes the rank-two description; dependencies and contracts updated; nothing removed or renumbered) is stated.
- Changes outside the folder: only the two other roadmap folders the pull request owns (EulerSystemsAndKolyvaginSystems, IntegralIwasawaTheory).
- Another open pull request (sectioning the large layers of this roadmap) merges cleanly with this head; no order is needed.

Overlap check: read InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues, KatoEulerSystems (scopes as in the previous review; the change bears on none), and IntegralIwasawaTheory at this head. Shared object: the multivariate ℤ_p-extension structure and rank two of the maximal one for imaginary quadratic fields, owner IntegralIwasawaTheory §§0.2b, 2.7a; the identification of `G/Δ` of the ray tower with its Galois group, owner this roadmap §0.1. Nothing has two owners.

Source independence: changed passages only; 4 passages compared with the supplier text they cite and with BT, Kato and JLK at the locators of §0.1, none shared; largest share Kato, 33 of about 98 locators (count of the earlier full review; the change adds no locator); contents not compared: the change adds, removes or reorders no layer.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with BT §2.1 read.

## Not verifiable

- none in the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none
