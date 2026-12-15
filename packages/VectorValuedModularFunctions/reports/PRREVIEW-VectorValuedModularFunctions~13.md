# Review of VectorValuedModularFunctions (pull request #5705 at fd9cb12)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `ad4e97e`. The change breaks one long line of `nonneg_weight_zero_is_invariant_constant` after `Complex.exp`; with white space removed the two versions of `Suggested.lean` are identical, so no statement changed, and the previous review's format note is repaired. No finding, no small correction and no format note. The Knopp–Mason 2003 text is still unreadable from the publisher's host, which a human should know.

## Previous findings

- N01 (format note; the previous review had no finding) — repaired: lines 141–142 read `Complex.exp` / `(2 * (Real.pi : ℂ) * Complex.I * n * τ / N j)) (F τ j)) :`; the longest line of the file is 100 characters.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `nonneg_weight_zero_is_invariant_constant`, identity of the statement | both versions with spaces and newlines stripped; `#check @name` type | byte-identical; exponential elaborates to `2 * ↑Real.pi * Complex.I * ↑n * ↑τ / ↑(N j)`, type begins `∀ {d : ℕ}` | unchanged statement | none |
| `nonneg_weight_zero_is_invariant_constant`, truth | d = 1, ρ = 1, F = 1; d = 1, ρ = χ of order 12; d = 0 | a = δ₀ sums to 1, v = 1, ρ(γ)v = v; F¹² invariant and bounded so F = v constant, χ(γ)v = v forces v = 0 = F; empty vector | consistent with §3.3 | none |
| application of `Complex.exp` across the line break | argument of exp at τ = iy, n = 1, N j = 1 | exp(2πi·i y) = exp(−2πy), modulus < 1; the division by N j is inside the exponent, period N j | parses as before | none |

The rows for the untouched statements stand as in the previous review, of `ad4e97e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | QSeriesPartitionsAndMockModularForms §8.4a | yes, on main (heading "8.4a Fourier expansion with general parabolic monodromy") | yes | the README is unchanged; the row is carried for the section whose Lean statement was reformatted |

- Source locators checked against the text: 0 (the change is white space in Lean; the source §§1.5 and 3.3 cite could not be read, see below).
- Library declarations opened at the pin: none new; `Real.pi`, `Complex.exp`, `HasSum`, `SlashAction.map` resolve in the elaborated type as before.
- `#check @name` on the five declarations: types as in the previous review; no section binder lost.
- Cross-roadmap citations resolved: none found nowhere; the change adds none.
- Seeded sample: only §3.3 falls in the change (white space of its Lean statement); the other eleven targets are untouched.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings, nothing else. No file outside the folder changed; 4 layers at the merge base, 0 removed or retitled.
- Dependency check: `depcheck: 33 roadmaps, 131 edges, 0 problem(s)`.
- Pull request text: agrees with the head (it states the line break after `Complex.exp`, unchanged tokens, five `sorry` declarations, three added signatures, two added sections).
- Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, ModularFormsPartII; nothing shared. The one other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only; 3 changed lines (a line break in a Lean expression, no prose) compared with 0 sources, none shared; Knopp–Mason 2003 could not be read, so nothing was compared with it; arrangement not compared (no layer added, removed or reordered).

Research link: §1.5 and §3.3 specialise Knopp–Mason (2003); Knopp–Mason (2009, arXiv:0910.3976v1, introduction and Theorem 4.1) extend those bounds to logarithmic forms and report applications to rational vertex operator algebras. Rests on the README's references and that text.

## Not verifiable

- Knopp–Mason, Acta Arith. 110.2 (2003): the coefficient theorem (p.118), its proof (pp.121–123), Lemma 4.1 (p.123), Lemma 4.2 (pp.123–124). The DOI's landing page on the publisher's host answered with a server error again this round and no arXiv version exists; the change of this round does not touch these locators.

## Source issues

- **Misprint** in Knopp–Mason, *Logarithmic vector-valued modular forms* (arXiv:0910.3976v1) at References, entry [KM1], p.21: the source says the 2003 Acta Arithmetica paper occupies pages 117-122; it should be 117–124, as the DOI's record gives; affects nothing.

## For the human reviewers

- Not tested: Knopp–Mason 2003 (DOI 10.4064/aa110-2-2), the only source §§1.5 and 3.3 cite, could not be read; their wording and its four locators were not compared with it.
