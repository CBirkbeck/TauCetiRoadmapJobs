# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at 5eb64da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `9c39f15`. The change adds §4.8 (restriction of scalars of characteristic ideals along a finite free O → O′) and one line to the downstream consumers. I recomputed the statement, each step of its route and its four Checks, in ramified, unramified and equal-characteristic inseparable instances; all hold. The consumer line agrees with InertAnticyclotomicCMMainConjecture §4.6 at this head, nothing else in Mathlib, the pinned Tau Ceti or another roadmap states §4.8, and the build and the dependency check pass. There are no findings: accepted, with two small corrections (one about untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The route of §4.8 names "Smith normal form" for a step the pinned Tau Ceti already proves, and its *Needs:* line does not name that lemma

An implementer following the route (lines 2921–2924) would prove again that the local length of the cokernel is the valuation of the norm. The pinned Tau Ceti has `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean): for B finite free over a noetherian domain A of dimension at most one and N_{B/A}(b) ≠ 0, length_A(B/bB) = ord_A(N(b)). With A the localisation of Λ_O at a height-one prime 𝔮 and B the localisation of Λ_{O′} at the same multiplicative set, Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) carries N(g) to the localisation, and this is the step. The matrix form is `Matrix.length_quotient_range_mulVecLin_eq_ord_det` (TauCeti/RingTheory/Length/Determinant.lean). The smallest change: add "Tau Ceti `TauCeti.length_quotient_span_singleton_eq_ord_norm`, Mathlib `Algebra.norm_localization`" to the *Needs:* line (line 2925–2927).

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` declares some of them again under the library's own names

For a separate pull request; this change does not touch it. The pin has `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean), `TauCeti.Iwasawa.IsPseudoIsomorphism` (…/Iwasawa/PseudoIsomorphism.lean), `TauCeti.Iwasawa.charDivisor` (…/Iwasawa/Char/Divisor.lean) and `TauCeti.Iwasawa.charIdeal`, `charIdeal_eq_mul_of_exact`, `IsPseudoIsomorphism.charIdeal_eq`, `charIdeal_quotient_span_singleton` (…/Iwasawa/Char/Ideal.lean). `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` declares `TauCeti.Iwasawa.IsPseudoNull`, `IsPseudoIsomorphism`, `isPseudoNull_iff_finite` and `charIdeal` (lines 382–476) under the same fully qualified names, so the file cannot be imported together with those library modules. The repair keeps every statement in the README, adds *In Tau Ceti:* lines to the items, and drops the restatements from `Suggested.lean`; §4.8's *Needs:* line could then cite the library names.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

`Λ_{O′}`, `char_{Λ_O}(M)`, `μ_{O′}(M)` (lines 2907–2935); code spans or bracket-free subscripts would match the house style. The neighbouring older text has the same habit.

## N02 — Layer 4's Dependencies list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there (lines 2952–2975) would keep the two lists in step, with the lemmas of C01 if they are added.

## Verified sound

Previous review: it had no findings. Its two small corrections and two format notes are not taken up at this head (the folder is unchanged since the head it read); they are C01, C02, N01 and N02 above, each re-verified.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §4.8: char over Λ_O of M is (N(f)) | O′ = O[√ϖ], M = Λ′/(√ϖ) | N(√ϖ) = det((0,ϖ),(1,0)) = −ϖ; M = k⟦T⟧ = Λ_O/(ϖ), char (ϖ) | holds |
| §4.8, horizontal cyclic | O = ℤ₃, O′ = ℤ₃[i], M = Λ′/(T − 3i) | N = det((T,3),(−3,T)) = T² + 9; M ≅ ℤ₃² with T = ((0,−3),(3,0)), char poly T² + 9 | holds |
| §4.8, non-reduced | O′ = O[√ϖ], M = Λ′/((T − √ϖ)²) | N = (T² − ϖ)²; M has length 2 at (T² − ϖ) by the filtration by (T − √ϖ) | holds |
| §4.8, degenerate | M = 0; M = Λ′/(ϖ′, T) | char′ = (1), N(1) = 1; both finite, char over Λ_O is Λ_O | holds |
| §4.8, equal characteristic 2, inseparable | O = 𝔽₂⟦t⟧, O′ = O[s], s² = t, M = Λ′/(T − s) | N = det((T,t),(1,T)) = T² + t; s on O′ has char poly X² + t | holds; separability not used |
| §4.8, well-defined in f | f replaced by uf, u a unit | N(uf) = N(u)N(f), N(u)N(u⁻¹) = 1 | ideal unchanged |
| Route: g divides N(g), N(g) ≠ 0 | g = T − √ϖ | χ(X) = X² − 2TX + T² − ϖ; N(g) = (T − √ϖ)(T + √ϖ) ≠ 0 | holds |
| Route: torsion over Λ_O | m killed by g ≠ 0 | m killed by N(g) ∈ Λ_O, nonzero | holds |
| Route: reduction to cyclic modules | M ~ ⊕ Λ′/(g_i), f = u∏g_i | N(f) = N(u)∏N(g_i); finite kernel and cokernel stay finite over Λ_O | holds |
| Route: local length = valuation of det | 𝔮 = (ϖ), M = Λ′/(√ϖ) | cokernel of ((0,ϖ),(1,0)) over (Λ_O)_(ϖ): length 1 = v(−ϖ) | holds; at the pin as in C01 |
| Check 1 | d = 1 | multiplication by f is the 1 × 1 matrix (f) | true |
| Check 2 | M = Λ′/(T − √ϖ) | det((T,−ϖ),(−1,T)) = T² − ϖ; T on O′: ((0,ϖ),(1,0)), char poly T² − ϖ; Eisenstein | true |
| Check 3 | O′/O unramified, d = 2, M = Λ′/(ϖ) | k′⟦T⟧ ≅ k⟦T⟧², char (ϖ²) = (N(ϖ)); μ_O = 2, μ_O′ = 1; ϖΛ′ ∩ Λ_O = (ϖ) | true |
| Check 4 | d = 2, f = T | T·I₂, det T²; Λ′/(T) ≅ O² with T = 0, char (T²) | true |
| "For O = ℤ_p this is §4.6" | §4.6 Check: ℤ_p[i], T − ip | §4.8: N = T² + p²; §4.6 states (T² + p²) | consistent |
| Conventions: μ × f, λ × [O′:O] | N(ϖ′), N(F), F distinguished of degree λ | v_ϖ(N(ϖ′)) = f(O′/O); Λ′/(F) has O-rank dλ | consistent |
| Consumer line (lines 4179–4181) | InertAnticyclotomicCMMainConjecture §4.6 at this head | its route and *Needs:* cite §4.8 along O → R; R integers of finite L/Φ, O integers of Φ | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.8 | §4.1 `isPseudoNull_iff_finite` | yes | yes: two-dimensional noetherian normal local domain, finite residue field; covers Λ_O and Λ_O′ | own section |
| §4.8 | §4.2 structure theorem | yes | yes, over O⟦T⟧ for a complete DVR with finite residue field | own section |
| §4.8 | §4.6 `charIdeal`, `charDivisor`, `charIdeal_mul_of_exact`, `charIdeal_eq_of_pseudoIso` | yes | yes, over a noetherian normal factorial domain | own section |
| §4.8 | Mathlib `Algebra.norm`, `LinearMap.det` | yes (Mathlib/RingTheory/Norm/Defs.lean) | yes | |
| consumer line | InertAnticyclotomicCMMainConjecture §4.6 | yes, at this head | it uses §4.8 along O → R | a consumer, not a supplier |

Downstream use: InertAnticyclotomicCMMainConjecture §4.6, restriction of its main conjecture to Λ_O, 4 clauses: R finite free over O → §4.8 hypothesis; X_(−ε) finitely generated torsion over R⟦T⟧ → consumer §§4.2, 4.6; char = (L_p) → consumer §4.6; char over O⟦T⟧ = (N(L_p)) → §4.8.

- Record: 37 insertions, no deletion, all in `README.md`; `Suggested.lean` unchanged; no layer, section or item removed or renumbered; §4.8 follows §4.7 and precedes Layer 4's Examples; the id 4.8 does not occur in the README at the merge base.
- Source locators: none in the change (§4.8 cites no source; its derivation is its route).
- Library at the pins, opened: Mathlib `Algebra.norm_localization`, `Algebra.norm_ne_zero_iff`; Tau Ceti `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `Matrix.length_quotient_range_mulVecLin_eq_ord_det`, the `TauCeti.Iwasawa` characteristic-ideal, pseudo-null and pseudo-isomorphism files. None states §4.8.
- Cross-roadmap: one consumer citation resolved; a search of main and the open heads for restriction of scalars of characteristic ideals found only §4.6 of this roadmap and its consumer's citation.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean`: exit 0, 106 warnings, all "declaration uses `sorry`", no error.
- Changes outside the folders the pull request owns: none. The description's statements about this folder (§4.8 for InertAnticyclotomicCMMainConjecture; which other pull requests edit it, without conflict here) agree with the head.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries, IntegralIwasawaTheory (main and its open heads); nothing shared.

Source independence: changed passages only; 2 passages (§4.8, the consumer line), neither citing a source, so none compared with a source text; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is the structure theory and characteristic ideals of Iwasawa modules used in main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 state the main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. Rests on the two READMEs.

## Not verifiable

- §4.8 cites no source: checked by computation and against the pinned libraries, not against a text.
- The seeded-sample targets (§§1.1, 1.2, 1.5, 2.2, 2.3, 2.5, 2.8, 2.12, 3.1, 4.4–4.7, 6.2, 6.3) lie in text the change neither alters nor affects; their sources were not opened in this review of the change.

Automatic checks set aside as false positives: none. The TeX-script hits inside §4.8 are N01; the remaining hits (TeX scripts elsewhere, admitted `example`s, `letI` binders and `[Fintype K]` in signatures) are real and lie in untouched text.

## Source issues

- none

## For the human reviewers

- none
