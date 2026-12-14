# Review of ClassFieldTheory (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 254 changed lines since `c5d46a6`. The change adds §7.2 (the norm character of a quadratic étale algebra over a local field) and §11.3 (the quadratic character of a quadratic extension of number fields) and names them in Scope and ownership, Downstream consumers and the supplier contracts. Every statement, Check and proof route of the two sections was recomputed, and every Tau Ceti, Mathlib and roadmap citation they make was checked at the pins and on main; no finding. Accepted, with two small corrections (the new sections cite no source, and one sentence reads a `ZMod 2` value as a sign) and four format notes, two of them carried over from untouched text; nothing is left for the human reviewers.

## C01 — §7.2 and §11.3 cite no source for their statements

A reader who wants the classical statement behind either section has no pointer, whereas the other open targets added to this roadmap (§§11.2, 13.2, 13.3) each end with a Source line. Both sections derive everything from cited Tau Ceti declarations, so no stated result is unsupported. Still, a target is expected to carry a locator. Locators already used elsewhere in this README, checked against Milne's *Class Field Theory*, would serve:

- **§7.2:** III Theorem 3.1, p. 107 (`Kˣ/N(Lˣ) ≅ Gal(L/K)^ab`) and III Remark 4.5, p. 114 (the Hilbert symbol and the local Artin map).
- **§11.3:** V Proposition 5.2, p. 178 (the global map as the product of the local Artin maps) and V Theorem 5.3, pp. 178–179 (trivial on `Kˣ`, with kernel the norms). For the conductor in item 4, V Example 3.11, pp. 159–160 (the conductor of `ℚ(√d)/ℚ` is `|Δ|` or `∞·|Δ|` according to the sign of `d`).

## C02 — In §7.2 the local symbol "is 1" means its nonzero value in `ZMod 2`, which the sentence does not say

The Hilbert-symbol bullet of §7.2 (lines 1106–1108) says that `η_{L/K}(a) = −1` "exactly when the local symbol `(a, d)` at the named pairing `kummerCupPairing (-1)` is `1`". Read as a sign, that says the opposite of the truth: η would be −1 exactly when the symbol is trivial. The statement is correct only because `localSymbol` takes values in `ZMod 2`: `localArtinMap_quadratic_eq_hilbertSymbol` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Quadratic.lean`) concludes `localSymbol … = 1` in `ZMod 2`. W.4 states the same lemma as `(a,d)_K = −1`. The fix is to write "is `1` in `ZMod 2`, its nonzero value (classically `(a, d)_K = −1`)".

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2's reciprocity bullet and §11.3's Galois character (and its `ε`) compose with "the unique isomorphism `Gal(L/K) ≅ {±1}`". Tau Ceti has this map as `Algebra.IsQuadraticExtension.quadraticCharacter K L : (L ≃ₐ[K] L) →* ℤˣ` (`TauCeti/FieldTheory/Galois/Basic.lean`). Naming it would tell an implementer that it exists.

## N02 — Downstream consumers omits the roadmaps that now need §11.3

The added sentence names FunctionFieldArithmetic §4.11 for §7.2. AnalyticNumberTheoryPartI §2.7 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2, whose *Needs:* lines now cite §11.3, appear only in §11.3's closing paragraph.

## N03 — Untouched text: Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2, which §13.2's *Needs:* line cites. Its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3.

## N04 — Untouched text: Tau Ceti's relative norms in §§11.2 and 13.3

The norm of §13.3 lifts `ClassGroup.relNorm`, and the fractional-ideal norm of §11.2 extends `Ideal.relNorm0`; both are in `TauCeti/RingTheory/ClassGroup/RelNorm.lean`. Naming them would tell an implementer that the descent to classes exists.

## Previous findings

The previous review, of this folder in another pull request at `e402987`, had no findings.

- C01: concerned that pull request's description, not this one; not applicable.
- N01: not repaired; untouched; written again as N03.
- N02: not repaired; untouched; written again as N04.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §7.2 definition: kernel `N(Lˣ)`, nontrivial iff `L` a field | `K=ℂ`; `K=ℝ, L=ℂ`; `L=K×K` | `ℂ×ℂ` only, norm `xy` onto, η=1; norms `|z|²=ℝ_{>0}`, index 2, η=sign; split: η=1 | agree |
| §7.2 reciprocity bullet | `localArtinMap_quadratic_eq_nontrivial_iff_not_norm` at pin | needs `IsGalois`, `finrank=2`, `τ≠1`; `localArtinMap`'s variables carry no `CharZero` | hypotheses supplied; both characteristics |
| §7.2 conductor bullet | `ℚ₂(i)/ℚ₂`; `conductorExponent_le_iff` | `U(2)=1+4ℤ₂ ⊆ N`, `−1∈U(1)∖N`; `c≤n ↔ U(n)≤N`, so `characterConductorExp η = 2 = c` | agree |
| §7.2 unramified bullet | `ℚ₃(i)` unramified; `ℚ₃(√3)` ramified | `η(3)=−1, η(−1)=1 = (−1)^{v}`; ramified: unit norms ≡ squares mod 3, `η(−1)=−1` but `(−1)^{v_L(−1)}=1` | both clauses hold |
| §7.2 Hilbert-symbol bullet (C02) | `ℚ₂`, `d=a=−1` | `hilbertSymbol(−1,−1)=−1` (−1 not `x²+y²`) `= η_{ℚ₂(i)}(−1)`; lemma: Artin symbol `τ` ↔ `localSymbol=1` in `ZMod 2` | true; wording C02 |
| §7.2 `GL_n` paragraph | `n=1`; Mathlib pin | `det=id`, so η∘det=η; `Matrix.GeneralLinearGroup.continuous_det` declared | agree |
| §7.2 Check `ℚ₃(i)` | `v(3)=1`, `v(−1)=0` | `η(3)=−1`, `η(−1)=1`; `−1≡2` not a square mod 3 | agree |
| §7.2 Check `ℚ₂(i)` | `N=2^ℤ×(1+4ℤ₂)` | `2=1²+1²∈N`, `−1∉N`: η(2)=1, η(−1)=−1; `(−1)^v` gives −1, 1; c=2 as §7.1 Check | agree |
| §7.2 Check `𝔽₂((t))` | `y²+y=t⁻¹` | `N(y)=y(y+1)=t⁻¹` so η(t)=1; c=2 (§7.1: `y²−y`, same in char 2); `U(1)/U(2)=⟨1+t⟩`, η(1+t)=−1 | agree |
| §11.3 idele character, trivial on `Fˣ` | `ℚ(i)`, idele −1 | `η_∞=−1`, `η_2=−1`, `η_ℓ=1` (ℓ odd) → product 1 | agree |
| §11.3 item 1 route inputs | three Tau Ceti statements at pin | finite: kernel `= normGroup(K_v, L_w)` (abelian); real: kernel ℝ_{>0}; `K_v⊗L ≃ ∏_{w∣v} L_w` | match the uses |
| §11.3 item 2 | `ℚ(√5)/ℚ` | `[C_ℚ : N(C_E)] = |Gal| = 2` (`ker_`/`surjective_globalArtinMap`) | agree |
| §11.3 item 3 | `ℚ(√5)`, ℓ=2 | `globalArtinMap_quadratic_prime`: `τ` ↔ inertia degree 2; 5≡5 mod 8 so 2 inert, η=−1 | agree |
| §11.3 item 4 | `D=−4`; `ratModulus n=(n)·∞` | `χ₋₄(3)=−1`, 3 inert; `χ₋₄(−1)=−1=sign D`; conductor `(4)·∞` = Milne V Ex. 3.11 | agree |
| §11.3 item 5 | `F=ℚ(√3)`, `E=ℚ(ζ₁₂)` | `144=12²·N(d_{E/F})` ⇒ unramified; η_w=sign at 2 real places; `η(−1)=1`; values = §13.3's `χ_(E/F)` | agree |
| §11.3 Check `ℚ(√5)` at idele 2 | places 2, 5, ∞ | `η_2(2)=−1` (inert); unit norms at 5 = squares {1,4}, so `η_5(2)=−1`; `η_∞=1`; product 1; `χ₅(2)=−1` | agree |
| §11.3 special-cases paragraph | five texts on main or at head | IdelicReciprocity §7.2 kernel `a·z·z̄=E⁺ˣ·N(𝔸_Eˣ)`; ExplicitNumberFields §0.4 primitive ray class; AnalyticNumberTheoryPartI §2.7 conductor `D_(E/F)`; ImaginaryQuadraticClassNumber §2.1 `χ_D` | descriptions true |
| Scope: "defines no … Hecke-character carrier" | §11.3 | an element of GlobalNumberFields' `HeckeCharacter`, no new carrier | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: `artinHomAway S hur : J^S →* Gal(L/K)`, milestone 3 | item 3 |
| §11.3 | GlobalNumberFields Layer 2 | yes | yes: `narrowModulus`, ray class groups | item 5 |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes: `rayClassQuotient`, surjective with kernel the ray subgroup | items 4–5 |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes: adele base change and its components | item 1, with Tau Ceti's two semilocal equivalences |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes: `HeckeCharacter`, `RayClassCharacter`, finite order ⇔ ray class, Dirichlet dictionary over ℚ | items 2, 4 |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes: `ratModulus n = (n)·∞`, `RayClassGroup ≃* (ZMod n)ˣ` | item 4 |
| §7.2 (prose) | QuadraticFormInvariants §6C | yes | yes: `TauCeti.hilbertSymbol`, `hilbertSymbol_mul_right`, cohomological comparison | not a need |
| §7.2 (prose) | ClassicalArithmeticCompletion §§1.14–1.15 | yes | yes: `(a,b)_{F,2}=1` iff `a` is a norm from `F(√b)` | orientation matches `a ↦ (a,d)` |
| §7.2, §11.3 (prose) | FunctionFieldArithmetic §4.11 | at head | yes: built from §7.2's `η_v` | consumer |
| §11.3 (prose) | ImaginaryQuadraticClassNumber §2.1; EllipticCurveModularity «Quadratic base change factorization»; ExplicitNumberFields §0.4 | yes (main) | yes | special cases |
| §11.3 (prose) | IdelicReciprocityCountsAndCyclotomicClassGroups §7.2; AnalyticNumberTheoryPartI §2.7 | at head (on main) | yes | consumers; their *Needs:* cite §11.3 |

- Source locators checked against the text: 7 in Milne's *Class Field Theory* (III Thm 3.1 p. 107; III Rem. 4.5 p. 114; V Ex. 3.11 pp. 159–160; V Prop. 5.2 p. 178; V Thm 5.3 pp. 178–179; VII Thm 8.1(a) p. 221, for §11.1, on which §11.3 rests). The seeded sample falls entirely in untouched sections that the change does not alter.
- Library declarations: every Tau Ceti and Mathlib name in the Needs lines of §§7.2 and 11.3 and in the two new contract rows was located at the pins (about 50 Tau Ceti, 6 Mathlib). 41 statements were read, among them the quadratic Artin-map lemmas, `normGroup`, the conductor and valuation lemmas, `hilbertSymbol`, the global/local Artin comparisons, the semilocal equivalences and the Hecke–Dirichlet dictionary. Tau Ceti has no quadratic Hecke or norm character, so there is no duplication.
- Cross-roadmap citations resolved: 6 *Needs:* citations and 9 prose citations (tables above).
- Record check: only `README.md` changes (242 insertions, 12 deletions). The 12 deleted lines are rewrapped or extended with their content kept. No layer or item is removed, renumbered or retitled, no Lean declaration changes, and the new sections end their layers.
- Shared wording: no 7-word run of the 2534 added words occurs in any of six cached source texts.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since the merge base): ten `declaration uses sorry` warnings and nothing else. No declaration changed, so binders were not re-checked.
- Downstream use: not required for a review of a change. The two sections are README-only open targets, not headlines.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification; nothing shared. Roadmaps on main that use `η_{E/F}` (ThetaChainsOnDefiniteUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison) take it from this roadmap's Layer 11 and define no other owner. Pull request #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only. The 2 new sections and 9 changed passages were compared mechanically with 6 sources (milne-cft, milne-ant, milne-adt, serre1961, kopp-lagarias, agmp) and by hand with Milne's *Class Field Theory* III §4 and V §5; none shared. Largest share: Milne's notes, 41 of about 70 source mentions (Serre 15, Artin–Tate 8), unchanged, since the new sections cite no source. Contents were not compared: no layer was added, removed or reordered.

Research link: §11.3 is the quadratic idele class character that AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F·L(s, η)` and that splitting characters of CM fields extend (IdelicReciprocityCountsAndCyclotomicClassGroups §7.2). §13.3, which item 5 matches, is the input that Andreatta, Goren, Howard and Madapusi Pera (2018) use toward the averaged Colmez conjecture. This rests on the README and on agmp.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
