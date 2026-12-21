# Review of GrossZagierAndArithmeticHeights (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: the 14-line update repairs the previous review’s two small corrections and format note. The revised supplier lists agree with the corresponding prerequisites, and §6.27 retains the inputs needed for its convergence argument. There are no findings, small corrections or format notes; fingerprint verification remains unavailable because the head conflicts with its merge target. No additional question requires a human decision.

## Previous findings

The previous report had no blocking findings. Its three remaining remarks are resolved:

- C01 — repaired: Layer 0 adds AL.3.6.1; Layer 3 adds the four local-factor inputs; Layer 4 adds AL.3.3.8–AL.3.3.9; Layer 6 adds Mathlib’s Mellin declarations and drops unused AnalyticNumberTheoryPartII citations. AL.3.3.8 is no longer needed by §6.27.
- C02 — repaired: §6.27 now needs §6.10 and AutomorphicLFunctionsAndLocalFactors §§AL.3.6.4 and AL.4.2.4, matching its self-pair estimate and normalization shift; the two unused citations are gone.
- N01 — repaired: §8.13 names AutomorphicLFunctionsAndLocalFactors before §AL.3.6.4, and the supplier row signs both §AL.0.2 and §AL.4.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.27 convergence, whose Needs line changed | Weight two, arithmetic s=2; unitary u=3/2; Cauchy–Schwarz exponent a=5/4, ε=1/8 | u=2−1+1/2=3/2; 2u−a−2ε=3/2>1; self-pair exponent 5/4>1; Steinberg at 2: b(2)=3/2≥1/2=∣λ(2)∣² | Both bounding series converge; removed citations are unnecessary | none |
| §8.13 trace comparison, whose outline citation changed | χ=1, class number h=2, formal height value H=1; two nonzero conjugate leading coefficients a,b | Trace height h²H=4; pairing of 2P with 2P also 4; product leading term ab(s−1)² gives order 2 | Scaling and conjugate-order calculation agree with Skinner §2.5 | none |

The rows for untouched statements stand as in the previous review, of `c72263e`.

Supplier citations changed or retained by the revised §6.27 Needs line; the remaining entries record the added summary references and the corrected outline/table references. Paths below are under `TauCetiRoadmap/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | Continuation and pole criterion, README line 1730; already a need of §0.8. |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | Character factors and additive-character scaling, line 747. |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes | Normalized local Gauss sum, line 820. |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | Standard local factor, line 1052. |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.1.5 | yes | yes | Local functional equation, line 1078. |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | Unramified strict exponent bound, line 1514; cited by §4.3. |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.3.9 | yes | yes | Ramified block factors and positivity, line 1524; cited by §4.3. |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | Nonnegative self-pair coefficients, all finite places, convergence on Re(s)>1, line 1769. |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 | yes | yes | Motivic-to-unitary shift, line 2423. |
| 8.13 outline | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes, through the self-pair residue | Positive residue supplies the adjoint-value argument after division by the zeta factor; the mathematical use is unchanged. |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.0.2 | mapped | yes | Its ownership list, line 2659, maps the old id to AnalyticNumberTheoryPartII §5.3g; that section supplies trace characters and self-dual measures. |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.2 | yes | yes | Weil–Deligne normalization and factor operations, line 2380; only the sign changed. |

- Sources: Skinner, §2.5, Proposition 2.5.1 and Corollary 2.5.2, printed p.341, read with the trace/height comparison; Gross–Zagier I §5, p.229, inspected with the extraction limitation below. No seeded target’s statement or source locator changed; the supplier row serving §0.7 was resolved above.
- Library: opened `mellin` at `Mathlib/Analysis/MellinTransform.lean:90` and `mellin_hasDerivAt_of_isBigO_rpow` at line 319; both match §6.2’s existing Needs line and their new Layer 6 summary entry.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GrossZagierAndArithmeticHeights/Suggested.lean` passed with only the line-43 `sorry` warning. A separate copy with `#check @canonicalHeightRat_exists_unique` under its full namespace retained all explicit binders and instances and agreed with README §0.2. No declaration changed; the earlier one-tactic assessment stands.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Rerun output: `depcheck: 66 roadmaps, 270 edges, 0 problem(s)`; `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Record and scope: seven lines replaced, no heading, target, source or Lean declaration added or removed; `core = true` is present. Every changed file outside this folder is in a separately reviewed folder named in the brief, or is the authorized fingerprint record.
- Pull-request text: the title and first description bullet still describe the citation revision; no supplier is newly added or dropped by this increment. The stated merge order covers the overlap with #4629.
- Overlap check: read the opening scopes of HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII and ModularIwasawaMainConjectures; their descent, unitary-cycle and Iwasawa targets remain distinct from this citation-only change. The previous ownership audit stands; no new object is introduced.
- Filed text: none found.

Source independence: changed passages only: seven edited passages inspected, with two surrounding passages compared against two sources (gz86 and skinner-published); no copied expression identified in the update. The previous locator count remains unchanged: largest share gz86, 146 of about 260 locator lines. Contents comparison was not repeated because no layer was added, removed or reordered.

Research link: the README's summary and sources: the Gross–Zagier formula (Gross–Zagier 1986), its extension to Shimura curves over totally real fields (Yuan–Zhang–Zhang 2013) with explicit constants (Cai–Shu–Tian 2014), the Waldspurger period formula (Waldspurger 1985) and the anticyclotomic p-adic formula of Bertolini–Darmon–Prasanna (2013).

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Gross–Zagier, Invent. Math. 84 (1986), and Yuan–Zhang, Annals of Math. 187 (2018), venues read on the first pages of the cached texts; Yuan–Zhang–Zhang, Princeton University Press (2013), as the README gives it.

## Not verifiable

- Fingerprint classification: the head conflicts with the branch it merges into, so no merged fingerprint report could be made; the record’s classifications were not inferred.
- Gross–Zagier I §5, printed p.229: the cached extraction loses the denominator in the convergence bound; its printed numerical value was not re-certified. The convergence estimate above was checked from the cited suppliers.

## Source issues

- none

## For the human reviewers

- none
