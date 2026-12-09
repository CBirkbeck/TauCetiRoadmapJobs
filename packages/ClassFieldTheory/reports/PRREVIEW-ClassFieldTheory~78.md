# Review of ClassFieldTheory (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 85 lines changed since `efa4dca`. The six small corrections of the previous review are repaired, each checked against the pinned Tau Ceti and the sources (the Artin isomorphism is now cited by its named map, the parity route by the character formula that includes the real places, the Milne and AGHMP locators are exact), and no repair introduced a new problem; the file elaborates with `sorry` as its only warning and the dependency check reports nothing. Accepted, with one small correction (two Tau Ceti names in Layer 14, in text this change does not touch, exist nowhere at the pin) and two format notes carried over, none blocking; one licence fact is left to the human reviewers.

## C01 — Layer 14 and Scope name two placewise comparisons, `…_eq_hilbertSign`, that the pinned Tau Ceti does not declare

A reader who searches for `TauCeti.hilbertSymbol_unitAtFinitePlace_eq_hilbertSign` and `TauCeti.hilbertSymbol_unitAtRealPlace_eq_hilbertSign` (§14.1, lines 2009–2010, and the `GlobalQuadraticForms` bullet of Scope and ownership, lines 2425–2426) finds nothing: no declaration whose name contains `hilbertSign` exists at the pin. The comparisons the sentence describes are `TauCeti.hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow` and `TauCeti.hilbertSymbol_unitAtRealPlace_eq_neg_one_uzpow` in `TauCeti/NumberTheory/QuadraticForm/Global/CohomologicalSymbol.lean`: each equates the norm-equation symbol of two global units at a place with `(−1)` to the power of the cohomological Hilbert invariant there. The text is the same on `main` and is not part of this change; replacing the two names in both places would make the pointer resolve.

## N01 — Layer 13's Dependencies block

It still omits GlobalNumberFields Layer 2 (used by §13.2), and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3; their *Needs:* lines carry everything.

## N02 — Tau Ceti's relative norms

The norm of §13.3 lifts `ClassGroup.relNorm` and the fractional-ideal norm of §11.2 extends `Ideal.relNorm0` (both in `TauCeti/RingTheory/ClassGroup/RelNorm.lean`); naming them would tell an implementer that the descent to classes exists.

## Previous findings

The previous review had no findings (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the overview speaks of "the open headline theorems" and of those "stated in `Suggested.lean`"; Scope lists §11.2 under item 7 and §§13.2–13.3 under item 9 as README-only targets; the six undeclared code-font names are gone.
- C02 — repaired: §13.2 and both *Needs:* lines cite `rayClassArtinEquiv`, and the clause on primes cites `isArithFrobAt_rayClassArtinMap_idealClass`.
- C03 — repaired: "the proof of Proposition 9.5.2 (the norm map (9.5.4)) and Lemma 9.5.4", in §13.3 and in References, which now give arXiv:1508.00178v3.
- C04 — repaired: §11.2 cites Milne, *Class Field Theory*, V Proposition 3.3, p. 157; §13.2 cites V Theorem 1.7, p. 150, and I Proposition A.8, p. 55.
- C05 — repaired: "and at each real place the positive reals are the norms from `ℂ`".
- C06 — repaired: the parity route and the *Needs:* line cite `apply_globalArtinMap_eq_finsum`, "read on the nontrivial character of `Gal(E/F)`", whose sum runs over the finite and the infinite places.
- N01 — not repaired: written again as N01.
- N02 — not repaired: written again as N02.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §13.3 parity through `apply_globalArtinMap_eq_finsum` | F=ℚ(√3), E=ℚ(ζ₁₂), idele −1, χ nontrivial | left χ(Art[−1])=0 (principal); right: finite terms 0 (unit, unramified), two real terms 1/2 each; sum 1 ≡ 0 in ℚ/ℤ; g=2 | holds |
| same, hypothesis dropped | F=ℚ, E=ℚ(i), g=1 | 2 ramifies; −1 not a sum of two squares in ℚ₂, term 1/2; real term 1/2; sum ≡ 0, no contradiction with g odd | hypothesis needed, as stated |
| §13.3 route, real factor of the ray subgroup | real place v, E_w=ℂ | ray component ℝ_{>0}; norms from ℂ are {∣z∣²}=ℝ_{>0} | contained |
| §13.2 `Art_n` citation | `rayClassArtinEquiv` at the pin | type `RayClassGroup 𝔪 ≃* Gal(rayClassField 𝔪/K)`, the README's direction; previously cited theorem is `Nonempty` of the inverse | pointer correct |
| §13.2 clause on primes | `isArithFrobAt_rayClassArtinMap_idealClass` | for `I` an integral ideal prime to 𝔪 with a prime `Q` over it: `IsArithFrobAt` of the Artin symbol of the class of `I` at `Q` | supports the clause |
| §11.2 locator | milne-cft V Prop. 3.3 | source: K ⊆ K′ ⊆ L, L/K abelian, S contains the ramified primes, norm diagram; README: K/F arbitrary finite, compositum; says so | locator exact, generality stated |
| §13.2 locators | milne-cft V Thm 1.7; I Prop. A.8 | exact sequence for every modulus with `(𝓞/𝔭^m)^×` factors; inverse limit of exact sequences of finite abelian groups exact | support the level kernel and the limit |
| §13.3 locator | agmp proof of Prop. 9.5.2, Lemma 9.5.4 | surjective iff ramified at a finite prime; unramified: image is the kernel of the character; lemma: degree even | supports the statement |
| Overview sentence on local theorems | ten theorems of `Suggested.lean` | 3 global named before it (ideal theorem, two conductor formulas), 2 on conjugation, 5 local | sentence true |
| Layer 14 names (C01) | grep of the pinned Tau Ceti | `hilbertSign`: 0 hits; `…_eq_neg_one_uzpow` at both kinds of place in `CohomologicalSymbol.lean` | wrong pointer |

The rows for untouched statements stand as in the previous review, of `efa4dca`.

- Source locators checked against the text: 5 (milne-cft V Proposition 3.3, V Theorem 1.7, I Proposition A.8; agmp proof of Proposition 9.5.2 with (9.5.4), Lemma 9.5.4, at agmp lines 5289–5339).
- Library declarations opened at the pins (9): Tau Ceti `rayClassArtinEquiv`, `gal_rayClassField_equiv_rayClassGroup` (`ClassFields/RayClassField.lean`); `isArithFrobAt_rayClassArtinMap_idealClass` (`Global/AdmissibleModulus/Reciprocity.lean`); `apply_globalArtinMap_eq_finsum`, `globalArtinMap_local`, `globalArtinMap_infiniteLocal` (`Global/LocalArtin/Compatibility.lean`); `infiniteLocalArtinAt`, defined through `infiniteArtinAt` (`Global/LocalArtin/InfinitePlace.lean`); `abelianizationGalEquiv` (`Formation/AbelianLayer.lean`); Mathlib `Group.Abelianization` (`GroupTheory/Abelianization/Defs.lean`), the name the README and `Suggested.lean` now use.
- Cross-roadmap citations: none added or changed by the diff; the citation tool reports no cross-roadmap citation found nowhere.
- Automatic checks: all passed. Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: ten `declaration uses sorry` warnings, nothing else. Its two changed lines (the bare `import Mathlib` dropped, `Group.Abelianization.of`) follow the pins and change no statement; the elaborated signatures were compared with the README and no binder is lost.
- Record check: against the merge base the folder changes only `README.md` (182 insertions, 7 deletions); the seven removed lines are the overview and Scope sentences rewritten for C01; no layer, item or heading is removed or renumbered. The pull request changes no file outside the roadmap folders it names.
- Pull request text: its sentences about this folder (§§11.2, 13.2, 13.3 listed among the open targets as README-only supporting targets; the Milne locators; the narrower AGHMP locator and the arXiv identifier) agree with the head.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic; nothing shared (as in the previous review; the change adds no object). The other open pull requests that touch this pull request's files conflict in other roadmaps' READMEs, not in this folder.

Source independence: changed passages only; 5 passages compared with 2 sources (milne-cft: V Proposition 3.3, V Theorem 1.7, I Proposition A.8 against the added source lines; agmp: the norm-map paragraph and Lemma 9.5.4 against the rewritten §13.3 route), none shared beyond forced formulas; largest share milne-cft; contents not compared, no layer being added, removed or reordered.

Research link: §13.3 is the class-field input that Andreatta, Goren, Howard and Madapusi Pera (2018) use in the proof of their Proposition 9.5.2 toward the averaged Colmez conjecture; §13.2 is the Galois group over which p-adic L-functions of Hecke characters are measures. Rests on the README's References and agmp read at arXiv v3.

## Not verifiable

- none

## Source issues

- **Misprint** in agmp at the proof of Proposition 9.5.2, arXiv v3 p. 128: the source obtains the value of the quadratic character at the ideal `b` "by (9.5.4)", the norm map; it should be by Lemma 9.5.4, the formula for the character at the different; affects nothing.

## For the human reviewers

- Licence: the References entry for AGHMP links the publisher's copy at `annals.math.princeton.edu`, a host the sources service does not classify; it now also gives arXiv:1508.00178v3, the open copy the review read.
