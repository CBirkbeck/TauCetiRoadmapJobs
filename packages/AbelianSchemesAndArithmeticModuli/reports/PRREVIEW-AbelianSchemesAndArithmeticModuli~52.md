# Review of AbelianSchemesAndArithmeticModuli (pull request #9838 at 123463e)
**Verdict:** accepted

**Summary.** Accepted: the six-line update repairs both earlier small corrections without changing the polynomial-recognition statement or introducing a new defect. No findings or small corrections remain; one optional format note remains. The folder is ready for human final approval, with no additional question requiring a human decision.

## N01 — A Check could exhibit why A6.44 requires equal degrees

The Checks of A6.44 in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, lines 4234–4237, still use equal degrees. The earlier optional suggestion remains: for `P = X²`, `Q = X` and every integer test, `‖F(0)‖ₚ² ≤ ‖F(0)‖ₚ ≤ 1`, although `P ≠ Q`.

## Previous findings

The previous report had no R-numbered findings.

- C01 — repaired: A6.44's needs clause, line 4229, now names only Mathlib; the comparison with A6.9 remains outside the prerequisites.
- C02 — repaired: lines 4761–4762 name CrystalsAndSyntomicWindowsPartV §0.4 as consumer; lines 5118–5119 list the resultant and minimal-polynomial inputs.
- N01 — not repaired: the three Checks at lines 4234–4237 are unchanged; the unequal-degree example remains an optional suggestion, repeated above.

## Verified sound

No statement, Lean declaration, source or layer changes. The seeded sample does not meet a changed passage. The following computations check the statement cited by the changed lists, its library interface and N01.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A6.44, cited by the consumer entry | `p=3`, `P=X+3`, `Q=X`, `F=T+9` | `Res(P,F)=6`, `Res(Q,F)=9`; norms `1/3 > 1/9`. | Unequal polynomials fail the required inequality | None |
| A6.44's newly listed resultant inputs | `d=X`, `P₁=X−1`, `F=T+2` | `Res(dP₁,F)=6`; `Res(d,F)Res(P₁,F)=2·3=6`; root product `F(0)F(1)=6`. | Product and multiplication conventions agree | None |
| Equal-degree hypothesis, N01 | `P=X²`, `Q=X`, `vₚ(F(0))=r≥0`; also `F(0)=0` | Norms `p⁻²ʳ ≤ p⁻ʳ`; zero test gives `0≤0`; nevertheless `X²≠X`. | Equal degree excludes this counterexample | N01 |

The remaining adversarial rows stand as in the previous review, of `513efd4`.

A6.44's changed needs clause cites only Mathlib. The added consumer entry resolves as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, A6.44 entry | CrystalsAndSyntomicWindowsPartV §0.4 | Yes | Yes | Lines 248–251 use A6.44 after deriving the inequality for monic equal-degree polynomials over ℚₚ. |

- Source locators: zero added or changed; no external locator required reopening. The three changed passages are a prerequisite deletion and two interface-list entries.
- Pinned inputs opened: `Polynomial.resultant`, `resultant_eq_prod_eval`, `resultant_mul_left` in `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:131,474,577`; `minpoly` in `Mathlib/FieldTheory/Minpoly/Basic.lean:40`; `PadicAlgCl` and `norm_extends` in `Mathlib/NumberTheory/Padics/Complex.lean:58,85`; `PadicInt.denseRange_intCast` in `Mathlib/NumberTheory/Padics/RingHoms.lean:511`.
- Cross-roadmap references: the consumer's §0.4 and its A6.44 supplier contract resolve; the route uses the one-sided inequality at precisely the permitted integer tests. Removing A6.9 leaves the density, continuity and minimal-polynomial argument intact.
- Automatic checks: every check passed at this head, including the targeted build and supplier-gap check; none set aside. Independent dependency and section outputs follow below.
- Elaboration: unchanged `Suggested.lean` independently passes with exactly 21 `sorry` warnings and no errors; no changed signature requires a new binder or one-tactic probe. The previous check of all 28 elaborated signatures stands.
- Preservation and description: the PR adds 31 README lines, removes none, and preserves every layer and Lean declaration. Its description names A6.44, its Mathlib-only dependency, consumer and library inputs; the stated shared-folder order covers the reported conflicts. No changes lie outside the three declared folders; `core = true`; zero fingerprint transitions.
- Filed text: none found.

Dependency check output:

```text
depcheck: 168 roadmaps, 1152 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read the scopes of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory on main; none owns one-sided polynomial recognition. AbelianSchemesAndArithmeticModuliPartII §§F2.2–F2.3 own two-sided DVR recognition; A6.44 owns the one-sided ℚₚ extension, and CrystalsAndSyntomicWindowsPartV §0.4 consumes it. The refreshed search of main and open heads found no competing one-sided statement; the remaining overlap audit stands as in `513efd4`.

Source independence: changed passages only; three interface passages compared with the named Mathlib declarations and the consumer's §0.4, with no copied source prose or reused material. Zero external source locators change (largest share: none, 0 of 0). No layer is added, removed or reordered, so the prior arrangement check stands.

Research link: Milne's polynomial-recognition lemma identifies characteristic polynomials on Tate modules (Milne 1986/2022, §12, Proposition 12.9 and Lemma 12.10). The one-sided extension supplies CrystalsAndSyntomicWindowsPartV §0.4's Frobenius-polynomial comparison, used toward its crystalline trace identity and function-field Birch–Swinnerton-Dyer programme. This connection rests on Milne and the consumer's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for A6.44. The OpenAI collection's `recovery` (FrobeniusPolynomials/Recover.lean) carries it, and no refereed source states the one-sided form. Its two-sided form is Milne, Abelian Varieties, Lemma 12.10, in Arithmetic Geometry, Springer 1986 (venue read in the 2022 revision). Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- none within the changed and affected passages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
