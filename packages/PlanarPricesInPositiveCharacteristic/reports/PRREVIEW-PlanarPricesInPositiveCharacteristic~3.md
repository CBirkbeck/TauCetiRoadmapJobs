# Review of PlanarPricesInPositiveCharacteristic (pull request #7654 at 031ad26)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the two lines changed since 36ed10d found no finding. The one change in the folder shortens the heading of the scope list of excluded questions to “Not in this roadmap:”, which is true as it stands, and the edits to the supplier section ArithmeticTensorPrices §9.4 that this roadmap cites are correct. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- none: the previous report, of 36ed10d, was an acceptance with no finding, small correction or format note to carry.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope list “Not in this roadmap:” (line 626) | both listed items against Layers 1–6 | 1.3 says the number-field case “is not claimed”; every target of Layers 4–6 is on ℝ² or a finite planar set; no section in dimension ≥ 3 | heading true; the dropped clause “owned by no roadmap” asserted more than the folder can show | none |
| Same line, the dropped ownership clause | open roadmaps naming flats in dimension ≥ 3 | ArithmeticTensorProductFormulaPartII (open) names planned owners for flats over ℚ in dimension ≥ 3 | removal is the right direction; no owner is now asserted or denied | none |
| ArithmeticTensorPrices §9.4, scaling step, X nonempty | scalar T = 1 padded to one site, c = 3 over ℚ | multiply by 3 at the site, then by 1/3: 3·(1/3) = 1; F(3T) = F(T) = log₂ 1 + F(T) = 0 | cT ≈ T holds | none |
| ArithmeticTensorPrices §9.4, scaling step, X empty | scalars 3, 1, 0 with no sites | restriction is equality, 3 ≠ 1, so ≈ fails; F(3) = 0 = log₂ 1 + F(1); F(0) = −∞ | separate case needed and correct; agrees with SpectralPointsOfPlacedTensors 5.1 (“0 if X has fewer than two points”) | none |
| ArithmeticTensorPrices §9.4, one-point X | nonzero T, zero T | H = 0 on the point; F = 0 on nonzero, −∞ at zero; soft₀ is the maximum | consistent with step 4 | none |
| 5.1 here, which cites §9.4 | wire endpoints (2,0), (0,2), midpoint | √2 ≤ (2 + 2)/2 = 2 | use of §9.4 unchanged by its new route text | none |

The rows for the untouched statements stand as in the previous review, of 36ed10d.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ArithmeticTensorPrices §9.4 | SpectralPointsOfPlacedTensors §5.1 | yes (open head ccb2323) | yes | price 0 when X has fewer than two points; condition (i) on padding; zero at zero tensors |
| ArithmeticTensorPrices §9.4 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | padding of a grouped tensor to a larger finite set of sites; products group to Kronecker products up to ≈ |
| ArithmeticTensorPrices §9.4 | SpectralPointsOfPlacedTensors §§1.4, 4.1, 4.2 | yes | yes | unchanged since the previous review |
| 1.4, 5.1 | ArithmeticTensorPrices §9.4 | yes (added by this pull request) | yes | statement of §9.4 unchanged; only its locator and route text grew |

- Changed lines: 1 in the folder (README line 626); outside it, 6 changed lines of the supplier README (the §9.4 statement and route step 2, the consumer sentence, four contract entries) and the fingerprint record, all read.
- Supplier consumer sentence “uses 5.1, 8.1–8.5, 9.2(b), 9.3(b)–(d) and 9.4”: checked against the 42 citations of ArithmeticTensorPrices in this README; each named section is cited, none is missing.
- The new locator of §9.4 (ACT Theorem A.1 (1), p. 6) is one the supplier's README already gives for the direct-sum rule in its 9.2; the sentence says the general form is proved in the section, and the route does prove it.
- The four contract entries (“Also used in 9.4”) match the needs line of §9.4.
- Pull request text: the description names the new section, the Dependencies sentence, the four contract entries, the consumer sentence and the record file; it matches this head. The title is unchanged and right.
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside. `Suggested.lean` elaborates with exit 0 and six `sorry` warnings only; it is unchanged since 36ed10d.
- Fingerprints: no unit of this folder changes fingerprint. `metadata.toml` has `core = true`, unchanged.
- Filed text: one paragraph compared (the scope list; the filed text has no sentence on ownership of the excluded questions); departures: none.

Dependency check output:

```text
depcheck: 79 roadmaps, 292 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices (main), NoPatchRuleByDiagonalization (open, listed closest) by their place in the overlap lists; the change adds no object, so ownership stands as in the previous review: dual-test prices and wire laws, ArithmeticTensorPricesPartII; price systems, V₁ and the crossing criterion, SpectralPointsOfPlacedTensors; local and geometric prices and §9.4, ArithmeticTensorPrices. Nothing new shared.

Source independence: changed passages only: 2 passages compared (the scope heading, which has no source counterpart, and the locator sentence of ArithmeticTensorPrices §9.4, a locator and one clause in the roadmap's words); none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: OpenAI (2026), OAI26 Theorems 1.1–1.2, claims Euclidean spectral geometry over fields. OAI26TCD Theorem 2.20 uses its planar spectral input toward the Tate conjecture for divisors. This roadmap supplies the positive-characteristic planar input through the formal development, independently of those manuscript proofs; evidence is the README and both source texts.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers publication, personal-mathematics and importance/fit for openai/math's tensor geometry. Field: mathematics. FF/Exact and FF/Existence carry the targets; the sources are OpenAI's unrefereed development and preprints, not CBirkbeck's. The lowest rung uses pinned coordinate tensors, spectra and intrinsic volumes.

## Not verifiable

- The text of ACT at Theorem A.1 (1) was not opened in this round: the locator added to ArithmeticTensorPrices §9.4 was checked only against the supplier README's existing use of the same locator for the same rule.
- OAI26lib was not rebuilt against its own toolchain, as in the previous review.

## Source issues

- none

## For the human reviewers

- none
