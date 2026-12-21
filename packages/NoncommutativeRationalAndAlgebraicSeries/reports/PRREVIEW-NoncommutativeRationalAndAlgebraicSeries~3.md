# Review of NoncommutativeRationalAndAlgebraicSeries (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 142 lines changed since `4610b53`; the previous review had no finding, and its two small corrections and three format notes are repaired, all but one line of form. The new target of §1.7 (over `ℚ` the language of words with unequal letter counts is a rational support and not regular) was recomputed and is true. One small correction and one format note remain, neither blocking. Stanley's EC2, Berstel–Reutenauer and Salomaa–Soittola still could not be read; that, the correspondence of the layers with EC2 §§6.5–6.7 and the signatures shared with the Axiom formalization are left to the human reviewers.

## C01 — The References say on what the remarks about the book's hypotheses rest for §§2.7 and 3.3, and §1.6 makes a third such remark

The References now say that "the remarks on what the book assumes in §§2.7 and 3.3" are those of the Axiom formalization's labels. §1.6 (line 308) says as well that "Stanley's Lemma 6.5.6 is the case `M = 1 + C` with `C` proper, over a field", and nothing says what that rests on; a reader takes it as read in the book, which the description says was not read. No stated result depends on it. Add §1.6 to the sentence of the References if the remark has the same origin, or drop "over a field" from line 308.

## N01 — Names that do not match between the two files

Three names the README now gives are written without the namespace their neighbours carry: `exists_algHom_abelianize` (§1.3), `leftQuotient` (§1.5) and `polyCoeff` (Conventions) are declared inside `WordSeries`, like `WordSeries.abelianize` beside them. `MvIsRational` and `SequencesIsRational` of `Suggested.lean` still occur nowhere in the README (the module docstring explains them as copies).

## Previous findings

- none: the previous report (of `4610b53`) had no finding. Its other remarks: C01 (three sentences lacking "nontrivial `R`") repaired, in the Summary, the Conventions and the last Check of §2.4; C02 repaired (`hadamard_ofLanguage` is proved and its docstring calls it a sanity check; the `ℚ` statement is now an item of §1.7); N01 repaired (no hidden comment is left; Fliess 1974 is cited without a theorem number, Salomaa–Soittola by chapter and pages); N02 repaired but for N01 above; N03 repaired (the needs lines of §§2.7, 3.3, 3.4 list §1.2, §1.3 and §§1.2, 1.4, 3.2).

## Questions for the author

- The Salomaa–Soittola citations of §§2.1, 2.3 and 2.6 are now "Ch. IV, pp. 118–162", as §§1.3 and 2.7 had them. Were the chapter's page range and its coverage of proper systems, grammars and commutative images read in the book? What stopped me: no legal copy found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7, new item: over `ℚ`, `{w : |w|_a ≠ |w|_b}` is a rational support, not regular | `w = aab`, `ab`, `b`; intersection of the complement with `a*b*` | `μ(a)²μ(b) = [[1,1],[0,1]]`, `λμγ = 1 = 2−1`; `μ(a)μ(b) = 1`, value `0`; `μ(b)` gives `−1`; `{aⁿbⁿ}`, not regular, and regular languages are closed under complement | true | none |
| 1.7, Lean `isRationalSupport_and_not_isRegular` | alphabet `Bool`, `count true ≠ count false` | same language as the item; `[Finite Bool]`, `ℚ` nontrivial; elaborates | agrees with README | none |
| 1.7 Check over `𝔽_p` ("the representation of the last item") | `p = 2`, `w = ab`, `aa` | values `0`, `2 ≡ 0`: support `{|w|_a ≢ |w|_b mod p}`, a regular language | true; the last item is the new one | none |
| Summary, Conventions, 2.4 Check with "nontrivial" | zero ring; `ℤ` | zero ring: every series `0`, rational, only support `∅` (now excluded); `ℤ`: `∑xᵢ` has infinitely many letters | true | none |
| 1.2 Check ("nontrivial in the second item") | zero ring | `ofLanguage R L = 0`, support `∅ ≠ L`; the second item of §1.2 is the support statement with that hypothesis | true | none |
| 1.2 `hadamard_ofLanguage` (now proved) | elaboration of the proof in the file | `ext; simp only […]; split_ifs <;> simp_all` closes with no error | true | none |
| 2.2 "subalgebra of `WordSeries ι R` closed under `Ring.inverse`" | non-unit `f` | `Ring.inverse f = 0`, algebraic | true | none |
| 3.1 route sentence | relation `∑ Pᵢ yⁱ = 0` after dividing by `(x₁−1)ᵏ` | some `Pᵢ(1) ≠ 0` in a domain; no root extraction, no division by an integer | true | none |
| 3.4 needs line | second item | uses `ofFreeAlgebra` (§1.2), rationality (§1.4), `[1] F̃(x, x⁻¹)` (§3.2): all now listed | true | none |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | HadamardProductsAndDFiniteSeries §1.2 | yes | yes | `MvPowerSeries.diagonal` for a finite type of variables; `diagonalTwo` is its case `Fin 2` |

- Source locators checked against the text: 0 new (the diff adds no locator; it removes the Fliess theorem number and three Salomaa–Soittola section numbers).
- Library at the pin: no new library name in the changed passages; `Language.mem_inf` and `coeff_mk`, used by the new proof, elaborate.
- Cross-roadmap citations resolved: 1 (row above), at this head.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; the three longer needs lines make no cycle.
- Elaboration of `Suggested.lean`: no error, 48 `sorry` warnings (one fewer: `hadamard_ofLanguage` is proved), no `set_option`, no `sorry` in a definition. Every name the diff adds to the README (`polyCoeff`, `exists_algHom_abelianize`, `leftQuotient`, `unequalCounts`, `isRationalSupport_and_not_isRegular`, `diagonalLift`, `diagonalTwo`) is declared there.
- Outside the folder: the pull request changes nothing beyond its own roadmap folders and its fingerprint record; no unit of this folder changes fingerprint; `metadata.toml` has `core = true`.
- Title and description against this head: nothing contradicted for this folder; the Fliess number left out matches "where a page or section of a second source was not checked against the text, it is left out".
- Filed text: none found.

Overlap check: read HadamardProductsAndDFiniteSeries, TransferMatrixMethod, GrowthOfGroups; nothing shared (as in the previous review; the diff adds no object).

Source independence: changed passages only: 4 passages compared with 2 sources (the new item of §1.7 and its Check against Flajolet–Sedgewick §I.4 and Berstel 1979 §II.3, which do not state it), none shared; largest share EC2, 17 of 39 source-line citations, unread; no layer added, removed or reordered.

Research link: the headline targets are Schützenberger's theorem (Schützenberger 1961), the Hankel criterion (Fliess 1974), the Chomsky–Schützenberger theory of algebraic series (1963) and the algebraicity of noncommutative diagonals (Haiman 1993; Stanley 1999, Theorem 6.7.1), within Berstel–Reutenauer 2011; this rests on the README's references, not on a text I read.

Scope: mainstream mathematics — headline targets are stated in Stanley, Enumerative Combinatorics 2 (Cambridge University Press, 1999) and Berstel–Reutenauer (Cambridge University Press, 2011; publisher confirmed on Berstel's own page), Schützenberger, Information and Control 4 (1961; DOI resolves to the publisher). No cited author or repository owner matches the pull request's author. Lowest rung: Tau Ceti's `WordSeries`.

## Filed text

Filed text: none found.

## Not verifiable

- Every EC2 locator, and the README's remarks on what EC2 assumes (§§1.6, 2.7, 3.3): no legal copy of EC2.
- Berstel–Reutenauer (2011 book and 2006 text), Salomaa–Soittola (Chapters II and IV and their page ranges), Fliess 1974, Chomsky–Schützenberger 1963, Schützenberger 1961, Haiman 1993, Melczer: no legal copy read, as in the previous review.

Automatic checks set aside as false positives: a process-word scanner matched the word `xxx` (three letters `x`, the word whose derivation trees a Check of §2.3 counts).

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries the first locator of every section (17 of 39 source-line citations) and could not be read; wording, arrangement and locators are unchecked against it. The description says the author did not read it either.
- Scope: by the README's own locators, Layers 1, 2, 3 correspond to EC2 §§6.5, 6.6, 6.7 in order, each with added material (§§1.5–1.7 beyond Stanley, §2.3, §3.1); the order is forced by the needs lines.
- Licence: `isSeparable_of_aeval_eq_zero_of_det_ne_zero` shares its name, binder names and statement shape with `NoncommutativeSeries/Jacobian.lean` of AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, credited in Provenance); `isRational_iff_isRecognizable` and `isAlgebraic_abelianize` share their names.
