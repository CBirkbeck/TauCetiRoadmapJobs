# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at dbe097a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `9c39f15`. The change adds §4.8 and one line to the downstream consumers. I recomputed the statement of §4.8, its proof route and all four Checks, including the equal-characteristic inseparable case. They hold, and the new consumer line agrees with InertAnticyclotomicCMMainConjecture §4.6 at this head. Neither Mathlib, the pinned Tau Ceti nor any other roadmap states §4.8, so it duplicates nothing. The build and the dependency check pass. There are no findings, so the verdict is accepted with two small corrections and two format notes, none blocking. C01 notes that the pinned Tau Ceti already proves the length-of-a-norm step of the route. C02 concerns untouched text. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already proves the step of §4.8 that reads local lengths as valuations of the norm, and the *Needs:* line does not name it

The route attributes this step to "Smith normal form" (lines 2921–2924), so an implementer would redo work the library has already done. The pinned Tau Ceti's `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean) states length_A(B/bB) = ord_A(N_{B/A}(b)) for B finite free over a noetherian domain A of dimension at most one, with N(b) ≠ 0. Take A = (Λ_O)_𝔮 and B = Λ_{O′} localised away from 𝔮. Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) moves the norm to that localisation, and the result is exactly the step. The matrix form is `Matrix.length_quotient_range_mulVecLin_eq_ord_det` (TauCeti/RingTheory/Length/Determinant.lean). The smallest change is to add "Tau Ceti `TauCeti.length_quotient_span_singleton_eq_ord_norm`, Mathlib `Algebra.norm_localization`" to the *Needs:* line at line 2925.

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` restates some of them under the library's own names

This is for a separate pull request. The pin has:
- `TauCeti.Iwasawa.IsPseudoNull` and `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean);
- `TauCeti.Iwasawa.IsPseudoIsomorphism` (…/Iwasawa/PseudoIsomorphism.lean);
- `TauCeti.Iwasawa.charDivisor` (…/Iwasawa/Char/Divisor.lean);
- `TauCeti.Iwasawa.charIdeal`, `charIdeal_eq_mul_of_exact`, `IsPseudoIsomorphism.charIdeal_eq` and `charIdeal_quotient_span_singleton` (…/Iwasawa/Char/Ideal.lean).

`Suggested.lean` declares `TauCeti.Iwasawa.IsPseudoNull`, `IsPseudoIsomorphism`, `isPseudoNull_iff_finite` and `charIdeal` (lines 382–476) under exactly those fully qualified names. As a result, no file can import it together with those library modules. The repair: the items keep their statements and gain *In Tau Ceti:* lines, and the `sorry`'d restatements leave `Suggested.lean`. §4.8's *Needs:* line could then cite the library names.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

Examples are `Λ_{O′}`, `char_{Λ_O}(M)` and `μ_{O′}(M)` (lines 2907–2935). Parentheses (`char_(Λ_O′)(M)`) or code spans would match the house style; the neighbouring §4.6 text uses the same braces.

## N02 — Layer 4's Dependencies (lines 2954–2974) list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there would keep the two lists in step, with the Tau Ceti lemma of C01 if it is added.

## Verified sound

Previous review: the previous review of this folder had no findings. Its small corrections concern §2.13, which this head does not contain, and text this change leaves alone.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §4.8 char_{Λ_O}(M) = (N(f)) | O′ = O[√ϖ], M = Λ′/(√ϖ) | N(√ϖ) = det((0,ϖ),(1,0)) = −ϖ; directly M = k⟦T⟧ = Λ_O/(ϖ), char (ϖ) | holds |
| §4.8, cyclic horizontal | M = Λ′/(T − a), a ∈ 𝔪_{O′} | N(T − a) = det(T − m_a) = char poly of a over O; M ≅ O′ with T = a, same char poly | holds |
| §4.8, degenerate | M = 0; M = Λ′/(ϖ′, T) finite | char_{Λ′} = (1), N(1) = 1; over Λ_O both pseudo-null, char Λ_O | holds |
| §4.8, equal char 2, inseparable | O = 𝔽₂⟦t⟧, O′ = O[s], s² = t, M = Λ′/(T − s) | N = det((T, −t),(−1, T)) = T² + t; M ≅ O′, s has char poly X² + t | holds; no separability used |
| Route: g divides N(g) | g = T − √ϖ, d = 2 | χ(X) = X² − 2TX + T² − ϖ; χ(g) = 0 expanded; N(g) = −g(g − 2T) = (T − √ϖ)(T + √ϖ) | holds |
| Route: local length = v(det) | at 𝔮 = (ϖ), M = Λ′/(√ϖ) | (Λ_O)_(ϖ): coker of ((0,ϖ),(1,0)) has length 1 = v(−ϖ) | holds; pinned as in C01 |
| Check 1 (O′ = O) | d = 1 | m_f = (f), N(f) = f | true |
| Check 2 (O′ = O[√ϖ]) | M = Λ′/(T − √ϖ) | det((T, −ϖ),(−1, T)) = T² − ϖ; T on M: ((0,ϖ),(1,0)), char poly T² − ϖ; Eisenstein | true |
| Check 3 (unramified, d = 2) | O = ℤ₃, O′ = ℤ₃[i], M = Λ′/(3) | 𝔽₉⟦T⟧ ≅ 𝔽₃⟦T⟧²: char (9) = (N(3)), μ_O = 2, μ_{O′} = 1; 3Λ′ ∩ Λ_O = (3) | true; contraction is wrong |
| Check 4 (f over O) | d = 2, f = T | m_T = T·I₂, det T²; Λ′/(T) ≅ O² with T = 0, char (T²) | true |
| Agreement with §4.6 restriction of scalars | base ℤ_p, O = ℤ_p[i], p ≡ 3 mod 4, T − ip | §4.8 gives N = T² + p²; §4.6 Check gives (T² + p²) | consistent |
| Agreement with Conventions (μ × f, λ × d over ℤ_p) | N(ϖ), N(F) for F distinguished | v_p(N(ϖ)) = d/e = f; deg N(F) = d·deg F | consistent |
| Consumer line (line 4179) | InertAnticyclotomicCMMainConjecture §4.6 at this head | its route (line 558) and *Needs:* (line 566) cite §4.8 along O → R; R = integers of finite L/Φ, O = integers of Φ | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.8 | §4.1 `isPseudoNull_iff_finite` | yes | yes: two-dimensional noetherian normal local domain with finite residue field, which covers Λ_O and Λ_{O′} | own section; also `TauCeti.Iwasawa.isPseudoNull_iff_finite` at the pin |
| §4.8 | §4.2 structure theorem | yes | yes, for every complete DVR with finite residue field | own section |
| §4.8 | §4.6 `charIdeal`, `charDivisor`, `charIdeal_mul_of_exact`, `charIdeal_eq_of_pseudoIso` | yes | yes, over a noetherian normal factorial domain | own section; realised at the pin under other names (C02) |
| §4.8 | Mathlib `Algebra.norm`, `LinearMap.det` | yes, at the pin (Mathlib/RingTheory/Norm/Defs.lean) | yes | |
| consumer line | InertAnticyclotomicCMMainConjecture §4.6 | yes, at this head | it uses §4.8 along O → R | a consumer, not a supplier |

Downstream use: InertAnticyclotomicCMMainConjecture §4.6, restriction of its main conjecture to Λ_O, 4 clauses: R finite free over O → §4.8 hypothesis (R is the integers of a finite L/Φ); X_(−ε) finitely generated torsion over R⟦T⟧ → consumer §§4.2, 4.6; char = (L_p) → consumer §4.6; char over O⟦T⟧ = (N(L_p)) → §4.8.

- Record: 37 insertions, 0 deletions, all in `README.md`; `Suggested.lean` unchanged. No layer, section or item is removed or renumbered. §4.8 follows §4.7 and precedes Layer 4's Examples, and the id 4.8 occurs nowhere in the README at the merge base.
- Source locators: none in the change. §4.8 cites no source and its derivation is in its route. The other seeded-sample targets lie in untouched, unaffected text.
- Library at the pins, opened: Mathlib `Algebra.norm`, `LinearMap.aeval_self_charpoly`, `Algebra.norm_localization` and `Submodule.smithNormalForm`. Tau Ceti `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `Matrix.length_quotient_range_mulVecLin_eq_ord_det`, the `TauCeti.Iwasawa` characteristic-ideal and pseudo-null files, and `Cyclotomic/Growth.lean`. None of them states §4.8.
- Cross-roadmap: the one consumer citation was resolved. No other roadmap on main or at an open head cites this roadmap's §4.8. No other owner of restriction of scalars of characteristic ideals was found, searching main and the open heads.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 106 warnings, all "declaration uses `sorry`", and no error.
- Changes outside the folders the pull request owns: none. The pull request text's statements on this folder (§4.8 for InertAnticyclotomicCMMainConjecture, an unused id at the end of its layer, entries added to the lists) agree with the head.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries and IntegralIwasawaTheory (on main) and IntegralIwasawaTheory (open heads); nothing shared. None states restriction of scalars of characteristic ideals, and IntegralIwasawaTheory names other owners for characteristic ideals.

Source independence: changed passages only; 2 passages (§4.8 and the consumer line), neither citing a source, so 0 were compared with a source text. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 4 is the structure theory of Iwasawa modules and characteristic ideals used for main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 restate the inert anticyclotomic CM main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. This line rests on the two READMEs.

## Not verifiable

- §4.8 cites no source. It was checked by computation and against the pinned libraries, not against a text.
- The other seeded-sample targets (§§0.3, 1.5, 2.4, 2.6, 2.8, 2.11, 2.12, 3.1–3.3, 4.1, 6.1, 6.2, 6.5) lie in text this change neither alters nor affects. They were not checked against their sources in this review of the change.

Automatic checks set aside as false positives: none. The TeX-script check fires in §4.8 (N01). Its other hits, the admitted `example`s and the signature-form hits (`letI` binders, `[Fintype K]`) lie in untouched text, are real, and stand as the previous review of this folder recorded them.

## Source issues

- none

## For the human reviewers

- none
