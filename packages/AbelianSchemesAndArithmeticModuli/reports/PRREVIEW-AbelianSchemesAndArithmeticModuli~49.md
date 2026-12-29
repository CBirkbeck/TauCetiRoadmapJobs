# Review of AbelianSchemesAndArithmeticModuli (pull request #9838 at 513efd4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `ece7efb`. I checked §A6.44's statement, proof route, examples, library inputs, ownership and consumer, together with preservation of the existing text and the automatic checks. No blocking finding remains; the two small corrections and one optional format note from the earlier review remain unchanged. The folder is ready for human final approval, with no additional question requiring a human decision.

## C01 — A6.44 schedules itself after A6.9 although its route does not use that section

The needs clause in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 4229, still says “*Needs:* A6.9; Mathlib”. This makes the independent polynomial argument wait for A6.9, including its separate multiplicative-polynomial-law target. The route at lines 4217–4226 instead uses density of integer coefficients, continuity, minimal polynomials and multiplicativity of resultants. Mathlib supplies these inputs; in particular, `PadicInt.denseRange_intCast` is in `Mathlib/NumberTheory/Padics/RingHoms.lean`, line 511.

Drop `A6.9;` from this needs clause and retain the comparison in the preceding prose. Equality in A6.9 implies the inequality of A6.44, so A6.9's first conclusion follows from the new result, not conversely by the route written here. This is the earlier C01, not repaired.

## C02 — The supplier and consumer lists omit the new section's interfaces

A reader of the lists cannot find the new consumer or the resultant inputs. In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, “Downstream consumers” at line 4759 omits CrystalsAndSyntomicWindowsPartV, although that roadmap's §0.4 invokes A6.44 at line 251. “From Mathlib (pinned)” at line 5085 names `Padic` and `PadicAlgCl` but omits the resultant and minimal-polynomial inputs explicitly named at line 4230.

Add a consumer entry saying that CrystalsAndSyntomicWindowsPartV §0.4 uses A6.44's one-sided recognition, and a Mathlib entry listing `Polynomial.resultant`, `Polynomial.resultant_eq_prod_eval`, `Polynomial.resultant_mul_left` and `minpoly` for A6.44. These are additions to the lists, without altering their existing entries. This is the earlier C02, not repaired.

## N01 — A Check could exhibit why A6.44 requires equal degrees

The three Checks in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, lines 4234–4237, still use equal degrees. An optional additional Check is `P = X²`, `Q = X`: for every integer test, `‖F(0)‖ₚ² ≤ ‖F(0)‖ₚ ≤ 1`, although `P ≠ Q`. The earlier N01 remains an optional suggestion.

## Verified sound

The following table covers the added statement, every step of its route and its Checks. The seeded sample falls wholly outside changed or affected text; none of those older targets was re-reviewed. No headline theorem, Lean declaration, existing layer, numbered unit, source list or supplier list changes.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A6.44: degree zero and zero test | `P = Q = 1`, `F = 0` | Both empty products and both natural-degree resultants equal `1`; hypothesis includes this test. | Holds | None |
| A6.44: nonintegral coefficients | `P = X`, `Q = X−1/p`, `F = pT−1+p²` | Left `‖p²−1‖ = 1`; right `‖p²‖ = p⁻²`. | Distinct polynomials fail the hypothesis | None |
| A6.44: repeated roots | `p=2`, `P=(X−1)²`, `Q=(X−1)(X−3)`, `F=T+1` | Left `‖2²‖₂=1/4`; right `‖2·4‖₂=1/8`. | Multiplicity is detected | None |
| A6.44: nonsplit ramified roots | `p=2`, `P=X²−2`, `Q=X²−8`, `F=T²+8` | Left `‖10²‖₂=1/4`; right `‖16²‖₂=1/256`. | Distinct irreducible quadratics fail the hypothesis | None |
| A6.44: equal-degree hypothesis | `P=X²`, `Q=X`, integer `F` | If `vₚ(F(0))=r≥0`, left `p⁻²ʳ ≤ p⁻ʳ` right; nevertheless `X²≠X`. | Hypothesis is necessary | N01 |
| Resultant/product convention, line 4217 | `P=X−a`, `F=T−b`; also `P=1,F=0` | `Res(P,F)=a−b=F(a)`; degree-zero case `1=empty product`. | Sign and zero-test convention agree | None |
| Removing exceptional tests, lines 4218–4219 | Fixed `F`, roots `bᵢ`, tests `F+pᴺ` | Each equation `F(bᵢ)=−pᴺ` has at most one `N`; at most `deg Q` exclusions; `‖pᴺ‖=p⁻ᴺ→0`. | Inequality extends by continuity | None |
| Clearing denominators and approximation, line 4220 | `Q=X−1/p`, `c=p`, `Fᴺ=pT−1+pᴺ` | Leading coefficient stays `p`; at `1/p`, `Fᴺ=pᴺ→0=cQ(1/p)`. | Nonintegral `Q` is covered | None |
| Common root, lines 4221–4222 | General positive degree; `Fᴺ→cQ` | Right limit `∏cQ(bᵢ)=0`; left norm limit `≤0`, hence `∏cQ(aᵢ)=0`. | A root is shared since `c≠0` | None |
| Minimal polynomial and induction, lines 4222–4226 | Shared root `√2` over `ℚ₂` | `d=X²−2`, `deg d=2>0`; dividing both monic polynomials subtracts `2` from both degrees. | Equal degrees persist and strictly decrease | None |
| Cancellation and renewed extension, lines 4223–4226 | `P=Q=X(X−1)`, `d=X`, `F=T+pᴺ`, `N≥1` | Original norms `p⁻ᴺ=p⁻ᴺ`; cancel `p⁻ᴺ>0`: `1=1`. Limit `F=T` still gives quotient norms `1=1`. | Extension uses the original `Q` to exclude roots | None |
| Comparison with A6.9, lines 4226–4227 | Its equality hypothesis; `P=Q=X`, `F=T+p` | `p⁻¹=p⁻¹` implies the required inequality; the new hypothesis only supplies `≤`. | Comparison is accurate | C01 |
| Comparison with pinned Tau Ceti, lines 4228–4229 | `P=X`, `Q=X+p`, monic test `F=T+p²` over `ℤₚ` | Resultant valuations are `2` and `1`; norms are `p⁻²` and `p⁻¹`. | Existing theorem assumes equality, not a bound | None |
| Check 2, lines 4235–4236 | `P=X+p`, `Q=X`, `F=T+p²`, `p=2,3` | `p=2`: `1/2>1/4`; `p=3`: `1/3>1/9`. | Correct | None |
| Check 3, line 4237 | `P=X`, `Q=X−1`, `F=T−1+p`, `p=2,3` | `p=2`: `1>1/2`; `p=3`: `1>1/3`. | Correct | None |

A6.44's needs clause cites no other roadmap: A6.9 is internal, and the remaining entries are Mathlib. Its consumer resolves as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CrystalsAndSyntomicWindowsPartV §0.4 | AbelianSchemesAndArithmeticModuli §A6.44 | Yes | Yes | Equal-degree monic `P₀,Q` over `ℚₚ`; precisely the exceptional set `Res(Q,F)≠0`. |

Downstream use: CrystalsAndSyntomicWindowsPartV §0.4's conclusion `P₀=Q`, five clauses: prime `p` → its `ℤₚ` coefficient setup; monic `P₀∈ℤₚ[X]` → fixed-coefficient descent in its route; monic `Q∈ℚ[X]` and equal degree → its statement; norm inequality at every permitted integer test → its divisibility and fixed-quotient argument; equality over `ℚₚ` → A6.44. No extra hypothesis is required by the signature probe.

- Sources: two locators opened, Milne 2008 Lemma 10.21, printed p. 51, and Milne 2022 Lemma 12.10, printed p. 23; OAI26lib `FrobeniusPolynomials/Recover.lean`, `recovery`, lines 148–171, also read. A6.44 has a complete route rather than a new source locator.
- Pinned library inputs opened: Mathlib `Polynomial.resultant`, `resultant_eq_prod_eval`, `resultant_mul_left` in `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:131,474,577`; `PadicAlgCl` and `norm_extends` in `Mathlib/NumberTheory/Padics/Complex.lean:58,85`; integer density in `Mathlib/NumberTheory/Padics/RingHoms.lean:511`; `minpoly` in `Mathlib/FieldTheory/Minpoly/Basic.lean:40`; Tau Ceti's recognition theorems in `TauCeti/NumberTheory/Padics/ResultantRecognition.lean:46` and `TauCeti/RingTheory/Polynomial/Resultant/Recognition.lean:223`.
- Ownership: internal A6.9, AbelianSchemesAndArithmeticModuliPartII §§F2.1–F2.4, the consumer's §0.4 and its A6.44 contract resolved; searches of main, open heads, board packages and pinned polynomial/p-adic libraries found no second owner of the one-sided statement.
- Automatic checks: all passed at `513efd4`, including the targeted build and supplier-gap check; nothing set aside. Independently rerun dependency and section checks returned the outputs below.
- Elaboration: unchanged `Suggested.lean` passes with exactly 21 `sorry` warnings; a copy with `#check @name` for all 28 declarations and an A6.44 signature also passes. The latter retains prime, monicity, equal degree and the exact inequality. `IsRosatiPositive` needs no `StarModule` binder to define its predicate; both substantive Rosati theorems retain that binder.
- Earlier review: no findings; C01 “*Needs:* A6.9” remains, C02's omissions under “Downstream consumers” and “From Mathlib (pinned)” remain, and N01's extra Check is still absent. Its licence concern is resolved by OAI26lib's `lean/LICENSE`, Apache-2.0, at commit `25d68c0`.
- Preservation and description: exactly 27 inserted lines, zero deletions; all eight old layers and all Lean declarations retained; zero fingerprint transitions; `core = true`; no changes outside the three declared folders. The description accurately identifies this supplier addition and the shared-folder rebasing order.
- Filed text: none found.

Dependency check output:

```text
depcheck: 168 roadmaps, 1152 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)
```

The unchanged headline families are relative rigidity, seesaw/cube and extension, multiplication and quotients, Tate-module rank, finite-rank Hom and complete reducibility, semisimplicity and characteristic-polynomial comparisons, Rosati structure, deformation theory, complex uniformization and 1-motives. A6.44 adds a supporting polynomial criterion; it changes none of these acceptance targets. No changed sorried declaration requires a padding probe. Its native resultant signature elaborates without additional definitions or options.

Overlap check: read NeronModelsAndSemistableAbelianVarieties (main and heads of #8589, #9835, #6810, #8864 and #9869), JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; none owns one-sided resultant recognition. Also read AbelianSchemesAndArithmeticModuliPartII Layer F2: it owns two-sided DVR recognition, including the pinned `ℤₚ` specialization; A6.44 owns the one-sided `ℚₚ` extension. The six shared-folder entries introduce no duplicate A6.44, dropped citation or unspecified conflict order; the description explicitly makes the second of #6719 and #9838 rebase on the first.

Source independence: changed passages only; three passages (statement, route, Checks) compared with three texts, Milne 2008, Milne 2022 and OAI26lib `recovery`. No copied prose or reused table found. The changed text has zero external source locators, so no source has a largest share (0 of 0); its A6.9 comparison was checked at both Milne locators. No layer is added, removed or reordered, so arrangement comparison does not apply. OAI26lib's independently worded proof route is acknowledged in the consumer's README, line 745; its repository licence is Apache-2.0.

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
