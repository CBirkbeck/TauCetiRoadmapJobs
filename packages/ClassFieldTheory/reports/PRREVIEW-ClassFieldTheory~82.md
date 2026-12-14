# Review of ClassFieldTheory (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 254 changed lines since `c50442c`. The change adds §7.2 (the norm character of a quadratic étale algebra over a local field) and §11.3 (the quadratic character of a quadratic extension of number fields) and names them in Scope and ownership, Downstream consumers and the supplier contracts; the folder is the same text the previous review read. Every statement, Check and proof route of the two sections was recomputed, and every Tau Ceti, Mathlib and roadmap citation they make was resolved at the pins, on main or at this head; no finding. Accepted, with two small corrections (the new sections cite no source, and one sentence reads a `ZMod 2` value as a sign) and four format notes, two of them on untouched text; nothing is left for the human reviewers.

## C01 — §7.2 and §11.3 cite no source for their statements

A reader who wants the classical statement behind either section has no pointer, whereas the other open targets of this roadmap (§§11.2, 13.2, 13.3) each end with a Source line. Both sections derive everything from cited Tau Ceti declarations, so no stated result is unsupported; a target is still expected to carry a locator. Locators this README already uses, read again in Milne's *Class Field Theory*, would serve:

- **§7.2:** III Theorem 3.1, p. 107 (its case `r = −2`, `Gal(L/K)^ab ≅ Kˣ/N(Lˣ)`) and III Remark 4.5, p. 114 (the Hilbert symbol and the local Artin map).
- **§11.3:** V Proposition 5.2, p. 178 (the global map as the product of the local Artin maps) and V Theorem 5.3, pp. 178–179 (trivial on `Kˣ`, with kernel the norms); for the conductor in item 4, V Example 3.11, pp. 159–160.

## C02 — In §7.2 the local symbol "is `1`" means its nonzero value in `ZMod 2`, which the sentence does not say

The Hilbert-symbol bullet of §7.2 (line 1108) says that `η_{L/K}(a) = −1` "exactly when the local symbol `(a, d)` at the named pairing `kummerCupPairing (-1)` is `1`". Read as a sign, that is the opposite of the truth: η would be −1 exactly when the symbol is trivial. The sentence is correct only because `localSymbol` takes values in `ZMod 2`: `localArtinMap_quadratic_eq_hilbertSymbol` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Quadratic.lean`) concludes `localSymbol … = 1` in `ZMod 2`, and W.4 states the same lemma as `(a,d)_K = −1`. Writing "is `1` in `ZMod 2`, its nonzero value (classically `(a, d)_K = −1`)" removes the ambiguity.

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2's reciprocity bullet (line 1085) and §11.3's Galois character (line 1595) compose with "the unique isomorphism `Gal(L/K) ≅ {±1}`". Tau Ceti has this map as `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`); naming it would tell an implementer that it exists.

## N02 — Downstream consumers omits the roadmaps that need §11.3

The added sentence names FunctionFieldArithmetic §4.11 for §7.2. AnalyticNumberTheoryPartI §2.7 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2, which cite §11.3 at this head, appear only in §11.3's closing paragraph.

## N03 — Untouched text: `README.md`, Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2, which §13.2's *Needs:* line cites, and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3.

## N04 — Untouched text: `README.md`, §§11.2 and 13.3, Tau Ceti's relative norm of classes

The norm of §13.3 lifts `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`), which neither section names; naming it would tell an implementer that the descent to ideal classes exists.

## Previous findings

The previous review, of this same text at `00ef3d5`, had no findings. Its remarks, none blocking, all concern text that has not changed since:

- C01 (no source on §§7.2, 11.3): not repaired; written again as C01.
- C02 ("is `1`" in `ZMod 2`): not repaired; written again as C02.
- N01–N04: not repaired; written again under the same numbers.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §7.2 definition: kernel `N(Lˣ)`, nontrivial iff `L` a field | `K=ℂ`; `K=ℝ, L=ℂ`; `L=K×K` | only `ℂ×ℂ`, norm `xy` onto, η=1; norms `|z|²=ℝ_{>0}`, index 2, η=sign; split η=1 | agree |
| §7.2 reciprocity bullet | lemma at pin | hypotheses `IsGalois`, `finrank=2`, `τ≠1`; conclusion `Art(a)=τ ↔ a ∉ normGroup K L`; no `CharZero` | as stated, both characteristics |
| §7.2 conductor bullet | `ℚ₂(i)/ℚ₂`; `conductorExponent_le_iff` | `1+4ℤ₂ ⊆ N`, `−1 ∈ U(1)∖N`; `c ≤ n ↔ U(n) ≤ N`; so `characterConductorExp η = 2 = c` | agree |
| §7.2 unramified bullet | `ℚ₃(i)`; `ℚ₃(√3)` | `η(3)=−1, η(−1)=1=(−1)^v`; ramified: `v_L=2v` on `Kˣ`, formula trivial, yet `η(−1)=−1` (−1 not a square mod 3) | both clauses hold |
| §7.2 Hilbert-symbol bullet (C02) | `ℚ₂`, `d=a=−1`; lemma at pin | `−1 ≠ x²+y²` in `ℚ₂`: symbol −1 = `η_{ℚ₂(i)}(−1)`; `hilbertSymbol a b = 1 ↔ b` a unit norm of `QuadraticAlgebra K a 0` | true; wording C02 |
| §7.2 characteristic two | `𝔽₂((t))` | `X²−d` has derivative 0, never separable; so no `K[X]/(X²−d)` presentation | true |
| §7.2 `GL_n` paragraph | `n=1`; Mathlib pin | `det=id`, η∘det=η; `Matrix.GeneralLinearGroup.continuous_det` in `Mathlib/Topology/Algebra/Group/Matrix.lean` | agree |
| §7.2 Check `ℚ₃(i)` | `v(3)=1`, `v(−1)=0` | `η(3)=−1`, `η(−1)=1`; squares test gives −1 at −1 | agree |
| §7.2 Check `ℚ₂(i)` | `N=2^ℤ×(1+4ℤ₂)` | `2=1²+1²`, `5=1²+2²` norms, index 2; η(2)=1, η(−1)=−1; `(−1)^v` gives −1, 1 | agree |
| §7.2 Check `𝔽₂((t))` | `y²+y=t⁻¹` | `N(y)=y(y+1)=t⁻¹`, η(t)=1; pole order 1, c=2; `U(1)/U(2)=⟨1+t⟩`, η(1+t)=−1 | agree |
| §11.3 item 1, trivial on `Fˣ` | `ℚ(i)`, idele −1 | `η_∞=−1`, `η_2=−1`, `η_ℓ=1` (ℓ odd): product 1 | agree |
| §11.3 item 1 route inputs | four Tau Ceti statements at pin | `localArtinAt = 1 ↔ x ∈ normGroup(K_v, L_w)` (abelian); real kernel = positive; character formula sums finite and infinite local symbols | match the uses |
| §11.3 item 2 | `ℚ(√5)/ℚ`; `GL_1` | `[C_ℚ : N(C_E)] = |Gal| = 2`; `det GL_n(F) ⊆ Fˣ`, so η∘det trivial there | agree |
| §11.3 item 3 | `ℚ(√5)`, ℓ=2 | `globalArtinMap_quadratic_prime`: class of `τ` ↔ inertia degree 2; `5 ≡ 5 mod 8`, 2 inert, η=−1 | agree |
| §11.3 item 4 | `D=−4`; `D=5` | `χ₋₄(3)=−1`, 3 inert; `χ₋₄(−1)=−1=sign D`; conductor `(4)·∞`; `D=5`: `χ₅(−1)=1`, no real place | agree; quadratic, so `χ` vs `χ⁻¹` convention immaterial |
| §11.3 item 5 | `F=ℚ(√3)`, `E=ℚ(ζ₁₂)` | `144=12²`, relative discriminant trivial; η_w=sign at 2 real places; `η(−1)=(−1)²=1`; values = §13.3's `χ_(E/F)` | agree |
| §11.3 Check `ℚ(√5)` at idele 2 | places 2, 5, ∞ | `η_2(2)=−1`; unit norms at 5 ≡ squares {1,4}, `η_5(2)=−1`; `η_∞=1`; product 1; `χ₅(2)=−1` | agree |
| §11.3 special-cases paragraph | five texts on main or at head | IdelicReciprocity §7.2: kernel `a·z·z̄`, `a=ā`; ExplicitNumberFields §0.4: primitive ray class character via AnalyticNumberTheoryPartI §2.7; that §2.7: conductor `D_(E/F)` | descriptions true |
| §13.3 (sampled; cited by item 5) | `F=ℚ(√3)`, `E=ℚ(ζ₁₂)` | `g=2` even; `χ_(E/F)`: 1 at split, −1 at inert primes, same values as item 5 | agree |
| Scope: "defines no … Hecke-character carrier" | §11.3 | element of GlobalNumberFields' `HeckeCharacter`; Tau Ceti's `normCharacter` there is `|·|^{it}`, another object | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: `artinHomAway` | item 3 |
| §11.3 | GlobalNumberFields Layer 2 | yes (main, Completed) | yes: `narrowModulus`, ray class groups | item 5 |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes: `rayClassQuotient` | items 4–5 |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes: adele base change and its components | item 1 |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes: `HeckeCharacter`, ray class characters, Dirichlet dictionary | items 2, 4 |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes: `ratModulus` | item 4 |
| §7.2 (prose) | QuadraticFormInvariants §6C | yes (main) | yes: the norm-equation Hilbert symbol | not a need |
| §7.2 (prose) | ClassicalArithmeticCompletion §§1.14–1.15 | yes (main) | yes: norm-residue symbols, nonarchimedean and over ℝ, ℂ | not a need |
| §7.2, §11.3 (prose) | FunctionFieldArithmetic §4.11 | at head | yes: built from §7.2's local characters | consumer |
| §11.3 (prose) | ImaginaryQuadraticClassNumber §2.1; EllipticCurveModularity «Quadratic base change factorization»; ExplicitNumberFields §0.4 | yes (main) | yes | special cases |
| §11.3 (prose) | IdelicReciprocityCountsAndCyclotomicClassGroups §7.2; AnalyticNumberTheoryPartI §2.7 | at head | yes | consumers; both cite §11.3 |

- Source locators read against the text: 5 in Milne's *Class Field Theory* (III Thm 3.1 p. 107, milne-cft line 4822; III Rem. 4.5 p. 114, line 5140; V Ex. 3.11 p. 159, line 7121; V Prop. 5.2 p. 178, line 8075; V Thm 5.3 pp. 178–179, line 8123). The seeded sample falls in untouched sections except §§7.2 and 11.3, which carry no locator (C01), and §13.3, read where item 5 relies on it.
- Library declarations: all 38 Tau Ceti names and 4 Mathlib names of the two *Needs:* lines located at the pins; 14 statements read (the two quadratic Artin lemmas, the two conductor lemmas, the unramified norm criterion, the Hilbert-symbol norm criterion, the finite and real local kernels, the quadratic prime lemma, the character formula, the three Dirichlet-conductor lemmas, `characterConductorExp`). Tau Ceti has no quadratic Hecke or local norm character: no duplication.
- Cross-roadmap citations resolved: 6 *Needs:* citations and 9 prose citations (table above).
- Record check: only `README.md` changes (242 insertions, 12 deletions); no layer or item removed, renumbered or retitled; no Lean declaration changes; the two new sections end their layers.
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 110 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since the merge base): ten `declaration uses sorry` warnings and nothing else; no `set_option`; binders not re-checked since no declaration changed.
- Pull request text: the title's count (39 sections, thirteen roadmaps) matches the table; the ClassFieldTheory row and the citations paragraph (AnalyticNumberTheoryPartI §2.7, IdelicReciprocityCountsAndCyclotomicClassGroups §7.2, FunctionFieldArithmeticPartII §10.14) agree with this head.
- Downstream use: not required for a review of a change; the two sections are README-only open targets, not headlines.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification; nothing shared. ExplicitNumberFields §0.4 takes its CM character from AnalyticNumberTheoryPartI §2.7, which cites §11.3: one owner. Pull request #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only. The 2 new sections and 9 changed passages were compared with Milne's *Class Field Theory* III §§3–4 and V §§3, 5 at the five locators above; none shared (the new sections are organised around Tau Ceti's declarations, not the source's exposition). Largest share: Milne's notes, unchanged by this change, since the new sections cite no source. Contents not compared: no layer was added, removed or reordered.

Research link: §11.3 is the quadratic idele class character that AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F·L(s, η)`; item 5 matches §13.3, the input that Andreatta, Goren, Howard and Madapusi Pera (2018) use toward the averaged Colmez conjecture. This rests on the README and on agmp.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
