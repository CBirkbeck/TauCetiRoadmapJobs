# Review of ExplicitConsequencesOfAbc (pull request #7171 at 7562b7c)
**Verdict:** accepted

**Summary.** Accepted; there are no findings. This is an incremental re-review of an unchanged folder (0 changed lines since 7562b7c) whose subject is the pull request's title and description: read against the head, the description is accurate except for one sentence of its summary block, which gives the Faltings-height bound the slope of the discriminant bound, and two sentences of its closing paragraphs. There are three small corrections (that one, and two carried over unrepaired from the previous review because the folder did not change) and two format notes, none blocking; one licence fact is left for the humans.

## C01 — The description gives the Faltings-height bound the slope 6 + 1/(m+1); the head proves slope 1/2 + 1/(m+1), and states it in the README only

The summary block reads "slope 6 + 1/(m+1) for the minimal discriminant and h(j) over number fields (`szpiro_of_abcBoundOfDegree`), likewise for the Faltings height". A reader takes the Faltings-height bound to have slope 6 + 1/(m+1) and to be in `Suggested.lean` beside the named theorem. At the head, 7.3 is h_Fal(E/F) ≤ (1/2 + 1/(m+1))·(φ(W) + d_F) + (4/3)·C + 13 under S(d, 1/(3m + 8), C): with ε = 1/(3m + 8) the factor 6(1 + ε)/(1 − 5ε) of 6.1 is 6(3m + 9)/(3m + 3) = 6 + 12/(m+1), and a twelfth of it is 1/2 + 1/(m+1) (m = 0 gives 3/2, against 7). The Conventions say that 7.2, 7.3 and 10.1(b) are not in the Lean file, the Faltings height being absent at the pins. The sentence would read: "…, and slope 1/2 + 1/(m+1) for the Faltings height (in the README only: the Faltings height is not in the pinned libraries)".

Two sentences of the closing paragraphs are also off, both lightly. The sentence saying that the diff outside the roadmap's folder "has 0 path(s)" stands two paragraphs below the supplier addition, which is two paths outside the folder (the README and `Suggested.lean` of EllipticCurvePeriodsAndModularParametrizations, 43 and 14 added lines); "0 paths besides the supplier addition" is what the head shows. "everything else named in the README is a consumer, not a prerequisite" does not fit TruncatedCountingAndTheAbcConjecture, which the Scope section names as the owner of a neighbouring inequality that this roadmap "neither uses nor restates": it is neither. The paragraph on the supplier addition (§1.7 at the end of Layer 1, its one theorem at the end of that roadmap's `Suggested.lean`, cited by 7.1 and 10.1, nothing else changed there) is now exact, and so are the rest of the summary block, the list of predicates and the dependency on TameSzpiro.

## C02 — The locators of 8.1, and the first locator of 7.3, name files that do not contain what they are cited for

Carried over unrepaired. A reader who opens them to find the divisor T(W), or the slope-1/2 bound, finds neither. In 8.1 (line 698) the locators are "ST/SzpiroConjecture.lean (the divisor T(W)); P10/SzpiroConjecture/LSeriesBounds/SizeRoot.lean". The first file defines the tower, two constants, the local invariants, the conductor through Tate forms, the root B and the statement, and no divisor (AAC26 lines 15–199); the second defines B and only uses T(W). The divisor and T(W) as its value at (c₄, Δ) are defined at the top of `P10/MD/WeierstrassCurveHeightOneSpectrum.lean`, which 8.2 already cites. Replace the first locator of 8.1 by that file.

In 7.3 (line 663) the first locator, ST/SzpiroConjectureSharp.lean, holds the area integral and the height built from it over ℤ, and its number-field statement has only the three slope-6 bounds; the slope 1/2 + 1/(m+1) bounds are in the two other files 7.3 cites. Either drop the first locator or say what it is cited for ("the area integral and the height over ℤ").

## C03 — The Conventions class every target absent from `Suggested.lean` as a step toward the headlines or a short consequence of them; the reduction of 3.3 is neither

Carried over unrepaired. The "Formal statements" bullet (line 36) says the other targets "are steps toward these theorems or short consequences of them". No *Needs:* line and no Dependencies paragraph of Layers 4–10 cites 3.1–3.3, and the one-field statement of 3.3 is a long induction, so a reader is not told why the S ⇒ P reduction, which the same bullet names as Part II's input, is left out of the Lean file, although it is statable at the pins. Either would do: state the reduction of 3.3 in `Suggested.lean` with the definitions of 3.1–3.2 it needs; or say in that bullet that Layer 3 is a separate branch, used by no later layer and kept in the README for Part II.

## N01 — `tameExponent` has no Check against its plausible wrong reading on the given equation

Carried over. A Check in 4.1 would separate the definition from reading Mathlib's predicates off W itself: y² = x³ − 625x over ℤ_(5) is not minimal (the non-example of 4.3), its minimal model y² = x³ − x has good reduction at 5, so f = 0, where the predicates on the given equation would give 2.

## N02 — A rounded value in the Checks of 5.3

Carried over. "H ≈ 19.45" (line 505): h(x) = log 4348377 = 15.2853 and γ̄ = 6·log 2 = 4.1589, so H = 19.444, which rounds to 19.44. The inequality H ≥ n(W) ≈ 18.62 is unaffected.

## Previous findings

- The previous review, of this same head, had no findings (no R-numbered remark), so there is none to account for. Its small corrections and format notes: the first (locators of 8.1 and 7.3), the second (the Conventions sentence on 3.3) and both format notes are unrepaired, the folder being unchanged (C02, C03, N01, N02 above); of the third, on the description, the sentence on the supplier addition is repaired ("§1.7, the covolume as an area integral, at the end of Layer 1 … nothing else in that folder changes") and the sentence on the Faltings height is not (C01).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 7.3, as the description cites it (C01) | m = 0, 1; general m with ε = 1/(3m + 8) | 6(1+ε)/(1−5ε) = 6 + 12/(m+1); a twelfth: 1/2 + 1/(m+1); m = 0: 3/2 against 7; m = 1: 1 against 13/2 | README holds; description's slope wrong |
| 6.2, as the description cites it | m = 0 with ε = 1/(36m + 41) | 6(1+ε)/(1−5ε) = 6·42/36 = 7 = 6 + 1/(m+1) | description agrees with the head |
| 9.2, T(W) ∣ N(W) ∣ 1728·T(W), as the description cites it | 11a1; y² = x³ − x | T = N = 11; T(48, 64) = 4, N = 32, 1728·4 = 6912 = 32·216 | description agrees with the head |
| Supplier addition §1.7, as the description cites it | diff of the supplier's folder; scaling u | README +43 lines (one section before Examples of Layer 1), `Suggested.lean` +14 (one theorem, at the end); \|u\|⁶·\|u\|⁻⁴ = \|u\|² | description agrees with the head |

The rows for the untouched statements stand as in the previous review, of 7562b7c.

- Changed passages: none in the folder; none outside it since the previous review. No changed section cites another roadmap, so no citation table is due; the previous review's table stands.
- Description against the head: the summary block's three paragraphs, the list of predicates, the folder's contents, the supplier-addition paragraph, the dependency paragraph and the validation paragraph, each sentence read against the README, `Suggested.lean` and the diff of the two folders; three sentences off (C01).
- README passages opened for this: the Summary and Conventions, 4.4 ("Route (ours; the source closes the case analysis by a decision procedure)"), 7.1 and 10.1 (their citations of §1.7), 7.3, 9.1 (Ogg's formula at p = 2, 3), 10.2(b) and 10.4 (the unconditional and the conditional Tamagawa product bounds), Downstream consumers (Part II), Scope (TruncatedCountingAndTheAbcConjecture).
- Automatic checks: all passed when run again on this head; the dependency check prints `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`, no UPWARD or CYCLE line. TameSzpiro, an open pull request adding a new roadmap, is the one open supplier, as the description says.
- Elaboration: `Suggested.lean` gives four `sorry` warnings (lines 122, 139, 162, 174) and nothing else.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id to the supplier.

Overlap check: read TameSzpiro, ExplicitConsequencesOfAbcPartII, EllipticCurvePeriodsAndModularParametrizations, EllipticCurves, ArakelovGeometryAndAbelianHeights, TruncatedCountingAndTheAbcConjecture (scope statements, as far as this roadmap cites them); each shared object has one owner, cited here and not restated, as in the previous review: the exponent 2 at additive primes where 2 and 3 are units (TameSzpiro §1.2); the Form-abc inequality over ℚ (TruncatedCountingAndTheAbcConjecture §2.1); the period lattice and the lattice formulas for the Faltings height (EllipticCurvePeriodsAndModularParametrizations); the qualitative implications and the minimal pair (EllipticCurves Layer 8); the Faltings height (ArakelovGeometryAndAbelianHeights §3.1); the applications (ExplicitConsequencesOfAbcPartII, a consumer).

Source independence: changed passages only: none changed, so no new passage was compared; the previous review's result stands (12 passages compared with 1 source, AAC26, none shared beyond formulas and formal statements the mathematics forces; largest share AAC26, 34 of 34 locator lines; contents compared with AAC26's layout: independent).

Research link: the headline targets are explicit-constant forms of abc ⇒ Szpiro over number fields of fixed degree and abc ⇒ modified Szpiro over ℚ, with conductor and Faltings-height bounds; statements and constants are those of AAC26 (Alpöge; Sutherland, 2026), statements/SzpiroConjecture.lean and SzpiroConjectureSharp.lean; EllipticCurves Layer 8 has the qualitative forms. Rests on the README and AAC26.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and importance and fit: AAC26 (GitHub, commit 91ea0fd, read there) states every headline and Q, S, N, rad_F, T(W); the constants 7C + 56 and the true Faltings height are derived here from its statements. Field: number theory. No cited author matches the pull request's author.

## Not verifiable

- The description's sentence on how the package was produced (the model and the numbers of review and red-team rounds) is outside what the head shows; it was not checked.

## Source issues

- none

## For the human reviewers

- Licence: `AbcBound`, `AbcBoundOfDegree`, `logRadical`, `tameDivisor` and the statements of 6.2 and 10.1(a) in `Suggested.lean` follow AAC26's statement files in shape and binders under other names; the formulas of 3.2 are its constants. AAC26 is Apache-2.0 (its LICENSE at the cited commit).
