# Review of HodgeTateAndCanonicalSubgroups (pull request #5144 at 0e8b065)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4f8d072`, so this round reads the pull request's title and description against this head. Every sentence of the description that can be tested on the six READMEs holds: the twelve sections and their titles, the lines of existing text that change otherwise than at their end (five in QuaternionicModularForms, three in HilbertModularVarietiesAndShimuraCurves, none in this folder), the ranges of H2.10 and 5.15, the pointwise form of R18.2.19, and the conflicts with the other open pull requests. No finding and no small correction; one format note, carried over, not blocking; nothing for a human to decide.

## N01 — "`X^ord` is open in `X_R`" in the proof route of 5.15 (line 1575) means open in `X_R⊗𝔽_p`

`X^ord` is a subscheme of the special fibre (5.14: `X^ord⊂X_DP⊗𝔽_p`); smoothness of `X^ord⊗𝔽̄_p` follows as stated once the fibre is written. Carried over from the two previous reviews.

## Previous findings

- N01 — not repaired: "which is smooth because `X^ord` is open in `X_R` (H2.5–H2.6)" (line 1575, unchanged); written again as N01 above. The previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.15, as the description cites it ("stated at the same primes" as H2.10, ramified p and 2 included) | `F=ℚ(√2)`, `p=2`, `m=1`; `F=ℚ`, `p=2`, `m=1,2` | `𝒪_F/2=𝔽_2[π]/(π²)`, units `{1, 1+π}`, order 2: `Ig_1` a double cover; `(ℤ/2)^×` trivial, `(ℤ/4)^×` of order 2: `Ig_1=X^ord`, `Ig_2` a double cover | agrees with the README's Checks and range sentence |
| Description: "runs their Frobenius-element argument on the ordinary locus … which H2.10 makes geometrically irreducible" | route of 5.15, line 1575; H2.10 (ii)–(iii) at this head, line 658 | route cites H2.10 (ii) for connectedness and (iii) for `j₀` and the evaluation isomorphism; no component indexing of `M_N(c)` used | agrees |
| Description: "Adds twelve sections to six existing roadmaps" | headings added per README against the merge base | 1 + 3 + 2 + 3 + 2 + 1 = 12; titles equal to the table's, the AG2.0 unit a heading without identifier | agrees |
| Description: existing text altered "in two roadmaps" | every old line of the six READMEs that is not kept or extended at its end | QuaternionicModularForms 5 lines (scope, generality, convention 3, 1.3, Buzzard entry); HilbertModularVarietiesAndShimuraCurves 3 lines (`1.7`→`1.3`); QuaternionArithmetic the needs line of 3.4, extended by 0.8 as stated; this folder 4 old lines, each extended at its end | agrees |
| Description: skipped identifiers | ArithmeticFuchsianGroups Layer 1; QuaternionicModularForms Layers 2, 3 | 1.5 then 1.8, 1.9; 2.6 then 2.8, 2.9; 3.3 then 3.5 | agrees |
| Description: conflicts with other open pull requests | in-memory merges of this head with the heads of #4172, #4186 and #3925 | #4172: conflict in AutomorphicGaloisRepresentationsPartII only; #4186: there and in QuaternionArithmetic; #3925: clean; this folder merges cleanly in each | agrees |

The rows of the previous reviews for the statements of the folder stand as in the previous review, of `4f8d072`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.10 | this head, line 658 | yes: (ii) geometric irreducibility of `X^ord`; (iii) `j₀`, the formula of κ, the evaluation isomorphism | unchanged since `4f8d072`; the one new citation between the six roadmaps, as the description says |

- Changed lines in the folder since `4f8d072`: 0. The two commits since then change HilbertModularVarietiesAndShimuraCurves only (R18.2.19 point by point; R18.4.27 citing IntegralHeckeAndGaloisDeterminants §1.3); the sections this roadmap cites there (H2.2, H2.2b, H2.5, H2.6, H2.10) read as before.
- Seeded sample: none of its targets lies in a changed passage, so none was read again.
- Description against other folders at this head: R18.2.19 (iv) states the relation point by point and its source line says [Car86a] §1.6.4 states it for the whole component; IntegralHeckeAndGaloisDeterminants on main has §1.3 "Henselian lifting and generalized matrix algebras" and §1.7 "GL reconstruction and generic representation algebras", as the description says.
- Record against the merge base: no layer or item removed or retitled; two headings added (5.14, 5.15); 57 lines added, 4 old lines extended at their end; `Suggested.lean` unchanged, and no Lean file changes in the pull request.
- Suppliers: every roadmap the added text of this folder cites (HilbertModularVarietiesAndShimuraCurves, AbelianSchemesAndArithmeticModuli, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AlgebraicModularFormsAndSerreWeights, ModularCurvesPartII) is on main. Dependency check: `depcheck: 30 roadmaps, 157 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. No file outside the pull request's six roadmap folders changes against main.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55. 5.15 is not statable at the pins (no Hilbert–Blumenthal moduli), so no headline is missing.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, CohomologyComparisons; nothing shared beyond the elliptic Igusa monodromy, owner AlgebraicModularFormsAndSerreWeights §3.5, cited in the first Check of 5.15. No cited id is dropped by an open pull request; the conflicting heads touch other folders of this pull request only, and the description states the order.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared; largest share DLLZ-adic, as in the previous review; contents not compared again, since no layer is added, removed or reordered.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Scholze (2015) and of Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5), whose Corollary (4.6) feeds their q-expansion principle. Rests on the README's summary and on DR80 §4.

## Not verifiable

- The description's sentence on the cycle statistics of the generator scripts was not recomputed: those scripts are not among the commands of this review.
- Of the eight pull requests the description names as conflicting, three heads were merged in memory (#4172, #4186, #3925); the other five were taken from the worker's overlap list, which agrees with the description.
- As in the previous review: DR80 is an image-only scan read through recognised text, and Deligne–Pappas (1994) §2.4 was not opened; nothing read this round depends on either.

Automatic checks set aside as false positives: none (every check passed on this head).

## Source issues

- none

## For the human reviewers

- none
