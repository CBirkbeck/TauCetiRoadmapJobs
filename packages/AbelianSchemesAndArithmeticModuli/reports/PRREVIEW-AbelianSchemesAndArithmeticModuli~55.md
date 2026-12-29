# Review of AbelianSchemesAndArithmeticModuli (pull request #9838 at 61c392d)
**Verdict:** accepted

**Summary.** Accepted: the 66 lines changed since the previous review come from merging `main` (the kernel module of the pinned Tau Ceti is now cited as `GroupScheme/Kernel/Basic`, plus generated progress and status text), and the pull request's own text, section A6.44 and its two list entries, is unchanged and still sound. There are no findings and no small corrections; one optional format note is carried over. Nothing is left for a human to decide beyond the final approval.

## N01 — A Check could exhibit why A6.44 requires equal degrees

The three Checks of A6.44 in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md` (lines 4234–4237) all use equal degrees. An optional fourth would show what the hypothesis excludes: for `P = X²`, `Q = X` and every integer test `F`, `‖F(0)‖ₚ² ≤ ‖F(0)‖ₚ ≤ 1`, so the one-sided inequality holds although `P ≠ Q`.

## Previous findings

The previous report had no R-numbered findings, no small corrections, and one format note.

- N01 — not repaired: the Checks of A6.44 are unchanged; the unequal-degree example stays an optional suggestion, repeated above.

## Verified sound

No statement, Lean declaration, source or layer changes since `123463e`. The seven changed README lines replace the path of one Tau Ceti module in prerequisite and interface text; `PROGRESS.md` and `STATUS.md` are `main`'s. Against the merge base the folder still differs by the same 31 added lines and nothing else.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.5 kernel of `[n]` (changed needs clause) | `n = 0`; `n ↦ −n`; elliptic curve, `n = 2` | `[0]` is the zero map, fibre over the zero section is `A`; `[−n] = [−1]∘[n]` with `[−1]` an automorphism, same kernel; `#E[2](k̄) = 4`. | Agrees with the pullback description of `isPullback_kernel_left` | None |
| Kernels of ideals, A1.9(5) (changed line) | `O = ℤ`, `𝔞 = (4)`, `𝔟 = (6)` | `𝔞 + 𝔟 = (2)`; `A[4] ∩ A[6] = A[gcd(4,6)] = A[2]`; `A[nO] = ker [n]`. | Sum-to-intersection law holds | None |
| A6.44 (the pull request's section) | `p = 2`, `P = X + 2`, `Q = X`, `F = T + 4` | `Res(P,F) = F(−2) = 2`, norm `1/2`; `Res(Q,F) = F(0) = 4`, norm `1/4`; `1/2 > 1/4`. | Unequal polynomials violate the one-sided inequality, also at `p = 2` | None |
| A6.44, equal-degree hypothesis (N01) | `P = X²`, `Q = X`, `vₚ(F(0)) = r ≥ 0` | `p⁻²ʳ ≤ p⁻ʳ` for every test, yet `X² ≠ X`. | Dropping equal degree would make the statement false | N01 |

The remaining adversarial rows stand as in the previous review, of `123463e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A3.1 (isogeny needs clause, line 1233) | SchemeAndStackFoundations §1.15 | Yes | Yes | On main: "Torsors, torsor classes and the multiplicative group"; used for `f` as an fppf torsor under `ker f`. Only the Tau Ceti path on this line changed. |
| Downstream consumers, A6.44 entry | CrystalsAndSyntomicWindowsPartV §0.4 | Yes | Yes | The consumer's §0.4 (heading at line 229, use at lines 249–257) applies A6.44 to monic equal-degree polynomials over `ℚ_p`; unchanged since `123463e`. |

- Source locators: none added or changed; none reopened.
- Pinned declarations opened: `TauCeti/AlgebraicGeometry/GroupScheme/Kernel/Basic.lean` exists at the pin (the directory `Kernel/` holds `Basic.lean` and `Finite.lean`; no `Kernel.lean` remains), with `isPullback_kernel_left` and `kernelBaseChangeSchemeIso`; `Polynomial.resultant_eq_prod_eval` and `Polynomial.resultant_mul_left` in `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`; `PadicAlgCl` in `Mathlib/NumberTheory/Padics/Complex.lean`; `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` in `TauCeti/NumberTheory/Padics/ResultantRecognition.lean`.
- All seven occurrences of the kernel module in the README now carry the new path (lines 449, 621, 793, 829, 1233, 4907, 5140); no stale `GroupScheme/Kernel` citation remains.
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check; none set aside.
- Elaboration: `Suggested.lean` (unchanged since `123463e`) elaborates with 21 `sorry` warnings and no error.
- Preservation and description: against the merge base the folder gains 31 README lines and loses none; no layer or Lean declaration is removed. Nothing outside the three declared folders changes; `core = true`; no fingerprint transition. The description's account of A6.44, its Mathlib-only prerequisites, its consumer and its interface entry agrees with the head, and its shared-folder order covers the conflicting open revisions.
- Filed text: none found.

Dependency check output:

```text
depcheck: 167 roadmaps, 1153 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read the scopes of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory on main; none owns one-sided polynomial recognition. AbelianSchemesAndArithmeticModuliPartII §§F2.2–F2.3 own two-sided DVR recognition; A6.44 owns the one-sided ℚₚ extension, and CrystalsAndSyntomicWindowsPartV §0.4 consumes it. No open pull request adds the same id; the remaining overlap audit stands as in the previous review.

Source independence: changed passages only; seven library-path citations compared with the pinned Tau Ceti module, with no source prose involved. Zero external source locators change (largest share: none, 0 of 0). No layer is added, removed or reordered, so the prior arrangement check stands.

Research link: Milne's polynomial-recognition lemma identifies characteristic polynomials on Tate modules (Milne 1986/2022, §12, Proposition 12.9 and Lemma 12.10). The one-sided extension supplies CrystalsAndSyntomicWindowsPartV §0.4's Frobenius-polynomial comparison, used toward its crystalline trace identity and function-field Birch–Swinnerton-Dyer programme. This connection rests on Milne and the consumer's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for A6.44. The OpenAI collection's `recovery` (FrobeniusPolynomials/Recover.lean) carries it, and no refereed source states the one-sided form. Its two-sided form is Milne, Abelian Varieties, Lemma 12.10, in Arithmetic Geometry, Springer 1986 (venue read in the 2022 revision). Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- The seeded sample's source locators (for instance Conrad's Theorems 7.2 and 7.5 for the relative Serre tensor): not reopened, since no sampled statement or locator changed; in the one sampled section a changed line touches, the change is a library module path.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
