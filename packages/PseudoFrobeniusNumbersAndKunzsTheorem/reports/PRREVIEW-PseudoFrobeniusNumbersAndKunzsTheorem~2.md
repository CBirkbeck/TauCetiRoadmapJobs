# Review of PseudoFrobeniusNumbersAndKunzsTheorem (pull request #3354 at 75a38b6)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. All twelve sections were recomputed (Layers 1–3 with Lean's truncated subtraction and integer division on all 277 numerical semigroups with `F ≤ 13`, `ℕ` included; Layer 4 through its routes and the five Stacks statements), every source locator was found at its place, every cited Tau Ceti and Mathlib declaration exists at the pin, and the seven theorems proved in `Suggested.lean` are proved without `sorry`. There are three small corrections and two format notes, none blocking. Two points are left for the human reviewers: `Suggested.lean` carries complete proofs, and Layer 4 has no literature locator for the polynomial-ring form.

## C01 — Sections 1.1–1.4, 2.1 and 3.2 are called "not targets", but the library does not contain them, and the six targets cannot be proved in the library without them

The scope section says "1.1–1.4 and 2.1 are consequences of Tau Ceti and not targets" and "The targets are 2.2, 2.3, 3.1, 4.1, 4.2 and 4.3" (README lines 572–575; the same sentence closes 1.1–1.4, 2.1 and 3.2, and the Dependencies of Layer 1 say "Every section of this layer is a consequence of Tau Ceti and not a target"). A reader takes this to mean that nothing is left to do for them. But the pinned Tau Ceti has no pseudo-Frobenius set and no type (no file under `TauCeti/` mentions either), the proofs live in the roadmap's `Suggested.lean`, which the library cannot import, and the routes of 2.2, 2.3, 4.1 and 4.2 use 1.1, 1.2, 1.3, 1.4 and 2.1. So the two definitions and these seven theorems still have to enter the library before any of the six targets can.

Smallest change: say what is true, for example "1.1–1.4, 2.1 and 3.2 are targets whose complete proofs `Suggested.lean` already gives from the named Tau Ceti declarations; 2.2, 2.3, 3.1, 4.1, 4.2 and 4.3 are open", in the scope section, the module docstring and the closing sentence of each of the six sections.

## C02 — The pinned Tau Ceti does have the regular case that step 4 of 4.3 takes from Stacks Tag 0AWX

4.3 says the "if" half rests "on the Stacks lemmas cited in step 4, which neither Mathlib nor Tau Ceti has" (README lines 489–490). For Lemma 47.21.3 (Tag 0AWX, a regular ring is Gorenstein) this is not so at the pin: `TauCeti/RingTheory/RegularLocalRing/IwanagaGorenstein.lean` proves `TauCeti.IsIwanagaGorenstein.of_isRegularRing_of_ringKrullDim_lt_top` (a commutative regular ring of finite Krull dimension is Iwanaga–Gorenstein) and gives the instance for regular local rings. The other two steps are indeed absent: nothing at the pin lifts the property from `R_𝔪/x` to `R_𝔪` (Tag 0BJJ; the library has only the descent `TauCeti.IsIwanagaGorenstein.quotient_span_singleton`), and nothing passes from the localisations to `R` (Tag 0HB2).

Smallest change: restrict the sentence to Tags 0BJJ and 0HB2, and name the Tau Ceti declaration at the regular step (and under *From Tau Ceti*), so an implementer does not reprove it.

## C03 — "Residually rational" is not in the recollection the sentence cites

4.3 states Kunz's theorem for a "one-dimensional analytically irreducible, residually rational Noetherian local ring" and gives as its source "as recalled by Süer–Yeşil, §1 and the proof of Corollary 5.1" (README lines 485–488). Süer–Yeşil §1 recalls it for one-dimensional analytically irreducible Noetherian local rings, with no condition on the residue field, and the proof of Corollary 5.1 only says that `R` is Gorenstein exactly when `S` is symmetric. The added hypothesis is therefore the README's own; either attribute it to Kunz's paper with a locator (the paper is in the references without one), or say that the recollection omits it.

## N01 — The docstrings give 3.2 another origin than the README

The module docstring of `Suggested.lean` lists 3.2 among the "consequences of the Tau Ceti library", and the docstring of `exists_finset_isIrreducible_inf_eq` says "a consequence of Tau Ceti"; the README (3.2 and the scope section) says it follows from the definitions by induction on the genus, which is what the proof does.

## N02 — In 3.1 the hypothesis that `S` is numerical is contained in both sides

`IsIrreducibleNumericalSemigroup`, `IsSymmetricNumericalSemigroup` and `IsPseudoSymmetricNumericalSemigroup` each include "numerical", so `isIrreducible_iff_isSymmetric_or_isPseudoSymmetric` holds for every submonoid (both sides false otherwise) and its hypothesis `h` is redundant. Harmless; it could be dropped or kept for uniformity with 2.1.

## Verified sound

Earlier findings (review at e0803c3): C01 (unused numerical hypothesis in 4.1) repaired — 4.1 now reads "a submonoid `S` of `ℕ` (finiteness of the complement is not needed, as in 1.1)" and the Lean statement has no `IsNumericalSemigroup` hypothesis; N01 (text describing the state of the pin, eight copied definitions) repaired — the file now uses Tau Ceti's own definitions and adds four; N02 (no locator for 4.1 and 4.2) not taken up, which was optional.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Def. `pseudoFrobeniusSet`, `numericalType` | `ℕ`; `2ℕ`; `⟨5,6,8⟩`; `⟨5,8,11,12⟩` | `{−1}`, t=1; `{−2}`, t=1; `{7,9}`; `{7,14}`. ℕ-valued variant gives `PF(ℕ)=∅`, excluded by Check of 4.1 | determines object | none |
| 1.1 Apéry description | all 277 with F≤13, every `0<n∈S`, n≤14; `2ℕ`, n=2 and n=4 | equal sets in all cases; `⟨5,6,8⟩`, n=5: Ap `{0,6,8,12,14}`, maximal 12, 14 → `{7,9}`; `2ℕ`: `{0}`→`{−2}`, `{0,2}`→`{−2}` | true; proved in Lean, no `sorryAx` | none |
| 1.2 finite, greatest = F, `t ≤ m−1` | 277; `ℕ`; `⟨4,5,6,7⟩`; `⟨3,5⟩` | max PF = F in all; ℕ: t=1, m=1, bound false without `S ≠ ⊤`; t=3=m−1; t=1≤2 | true; proved | none |
| 1.3 `g ≤ t·n(S)`, Cor. `F+1 ≤ (t+1)n` | 277; `⟨5,7,9⟩`; `⟨3,5⟩`; `⟨6,7,9,10⟩` | 0 failures; 8≤2·6 and 14≤18; 4=1·4; 7≤3·5; `n+g=C` in all | true; proved | none |
| 1.4 `F + t ≤ 2g` | 277; `ℕ`; `⟨5,6,8⟩`; `⟨3,4,5⟩` | 0 failures; −1+1=0≤0; 11≤12; 4≤4 | true; proved | none |
| 2.1 symmetric ⇔ `PF={F}` ⇔ t=1 | 277, both directions; `2ℕ` | agree in all (25 symmetric); `2ℕ`: t=1, not symmetric, so "numerical" needed in the second item | true; proved | none |
| 2.2 pseudo-symmetric | 277; `ℕ`; `⟨3,4,5⟩`; `⟨5,6,8⟩`; `⟨3,5,7⟩` | agree in all (10 pseudo-symmetric); ℕ: `{F,F/2}={−1}`, F odd, 2g=0≠1 — the only failure without "F even"; `{1,2}`, 4=4; F=9 odd; `{2,4}`, 6=6 | true | none |
| 2.3 three forms of `2g = F+t` | 277, x from −40 to C+7; `⟨6,7,9,10⟩`; `⟨5,6,8⟩`; `⟨4,5,6,7⟩` | three conditions agree in all (114 almost symmetric); 14=14, PF `{3,8,11}`; 11≠12, 9−7=2∉PF; 6=6 | true | none |
| 3.1 irreducible ⇔ sym or psym | 277, irreducibility from the definition over all oversemigroups; `⟨5,6,8⟩`; F=4 | agree in all (35 irreducible); `⟨5,6,8,9⟩∩⟨5,6,7,8⟩` (gaps 1,2,3,4,7 and 1,2,3,4,9) equals it; only `⟨3,5,7⟩` | true; hypothesis redundant | N02 |
| 3.2 finite decomposition | `⟨5,6,8⟩`; `ℕ` | `⟨5,6,7,8⟩∩⟨3,5⟩∩⟨4,5,6⟩` equals it, F=9,7,7, all t=1; `⟨5,6,8,9⟩` has F=7, g=5, t=3, reducible | true; proved | none |
| 4.1 socle dimension = t | `ℕ`, n=1 and n≥2; `⟨5,6,8⟩`, n=5; `⟨3,4,5⟩`, n=3; `2ℕ`, n=2, 4 | `k`: 1=1; `k tⁿ⁻¹`: 1=1; span of t¹², t¹⁴ (16−5=11∈S): 2=2; `𝔪²=0`: 2=2; `k` and `k[u]/(u²)`: 1=1 | true for every submonoid | none |
| 4.2 self-injective ⇔ symmetric | `ℕ`; `⟨3,5⟩`, n=3; `⟨3,4,5⟩`, n=3; `2ℕ`, n=2 | Frobenius form on `k[t]/(tⁿ)`; `k[y]/(y³)`; socle dim 2, not injective; `A=k` injective, `2ℕ` not symmetric: "numerical" needed | true; both Tau Ceti lemmas have the stated hypotheses | none |
| 4.3 Kunz, `k[S]` | `ℕ`; `⟨2,3⟩`; `⟨3,4,5⟩`; `2ℕ` | `k[t]`, inj. dim 1, symmetric; hypersurface, F=1=g; `A` socle dim 2, not symmetric; `k[2ℕ]≅k[t]` Gorenstein, not symmetric | true; steps match Stacks 47.21.1, 47.21.3, 47.21.6, 47.21.7, 10.112.4; step 2 checked by hand | C02, C03 |
| Lean junk values | `C−1−x` in ℕ for gaps; `m−1`; `F/2` | gaps have x ≤ C−1, no truncation; m ≥ 2 when `S ≠ ⊤`; `(−1)/2 = −1`, handled by `Even F` | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions; `Suggested.lean` docstring | ClassicalArithmeticCompletion §§4.14, 4.30, 4.32 | yes, on main | yes: semigroups, gaps, genus, Frobenius number; Apéry set; symmetry | used through the pinned Tau Ceti definitions |
| 4.2 | ClassicalArithmeticCompletion §4.71 | yes, on main | yes: the Apéry-set criterion for symmetry | Tau Ceti `…isSymmetricNumericalSemigroup_iff_forall_mem_aperySet` |
| Layer 4 Examples | ClassicalArithmeticCompletion §4.84 | yes, on main | yes: two-generator semigroups are symmetric | — |
| Scope and ownership | ClassicalArithmeticCompletion §§4.31, 4.51–4.55, 4.70 | yes, on main | yes (ownership list only) | not used by a target |
| Scope and ownership | DeformationAndDerivedPatchingAlgebra §3.9 | yes, on main | yes: canonical modules, type and trace | boundary, not used |

- Source locators checked against the text: 19 in Assi–García-Sánchez (its text, lines 318–364, 478–554, 578–582, 614–629, 659–664), 3 in Nari (lines 105–131), 2 in Süer–Yeşil (lines 29–33, 614–626), 5 Stacks tags (dualizing chapter lines 1655–1730, algebra chapter line 12664); all found.
- Library declarations opened at the pin (Tau Ceti f98bd9c): the 33 Tau Ceti names of the README (under `TauCeti/NumberTheory/NumericalSemigroup/`, `TauCeti/Algebra/Module/Injective/SelfInjective.lean`, `TauCeti/RingTheory/LocalRing/Socle.lean`, `TauCeti/RingTheory/IwanagaGorenstein.lean`, `TauCeti/RingTheory/SimpleModule/Socle.lean`) and the 8 Mathlib names; each exists with the hypotheses the README gives. No pseudo-Frobenius set, type or irreducible semigroup in either library.
- Duplication: no roadmap on main or open pull request states pseudo-Frobenius numbers, the type, pseudo-symmetric, almost symmetric or irreducible semigroups; ClassicalArithmeticCompletion §4.71 mentions pseudo-Frobenius numbers only as its source's route.
- Overlap check: the three closest-roadmap lists are empty; read ClassicalArithmeticCompletion Layer 4 and DeformationAndDerivedPatchingAlgebra §3.9; nothing shared (ClassicalArithmeticCompletion owns the invariants and symmetry, cited here and not restated).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 6 `sorry` warnings and nothing else; the 7 proved theorems depend on `propext`, `Classical.choice`, `Quot.sound` only; `#check @` of 4.1–4.3 compared with the README, no lost binder; `rfl`, `simp` with the definitions unfolded, `infer_instance` and `aesop` close none of the 6 targets. Headlines: all statable and stated; no padding.
- Downstream use: Kunz's theorem (4.3), 5 clauses: field `k` → Mathlib `Field`; numerical `S` → Tau Ceti `AddSubmonoid.IsNumericalSemigroup`; `k[S]` → Mathlib `AddMonoidAlgebra k S`; Gorenstein → `TauCeti.IsIwanagaGorenstein`; symmetric → Tau Ceti `AddSubmonoid.IsSymmetricNumericalSemigroup`.
- Downstream use: irreducible ⇔ symmetric or pseudo-symmetric (3.1), 3 clauses: irreducible → definition of 3.1; symmetric → Tau Ceti; pseudo-symmetric → definition of 2.2. Socle formula (4.1), 4 clauses: quotient `k[S]/(tⁿ)` → Mathlib `Ideal.span`, `AddMonoidAlgebra.single`; socle → `TauCeti.socle`; dimension → `Module.finrank`; type → definition of 1.1.

Source independence: 12 passages compared with 4 sources (Assi–García-Sánchez, Nari, Süer–Yeşil, Stacks), none shared beyond statements the mathematics forces; largest share Assi–García-Sánchez, 19 of 29 locators; contents compared with it (§1, §2, §2.1): independent — the README defines symmetry classes before irreducibility (the source defines them through it), mixes in Nari's results, and Layer 4 has no counterpart there.

Research link: Kunz (1970), Gorenstein one-dimensional rings and symmetric value semigroups; Barucci–Fröberg (1997) and Nari (2013), almost symmetric semigroups; Rosales–García-Sánchez (2009). Rests on the README's references and on Nari and Süer–Yeşil as read.

## Not verifiable

- The outside repositories named under *Prior formalization* (atlas-lean, formal-conjectures, solved-conjectures, lean-pool and the others listed) and the abstract of Bartoletti–Bonzio–Ferrara: not opened.
- Kunz (1970), Barucci–Fröberg (1997), Rosales–García-Sánchez (2009): cited in prose without locators; not read.
- The numbering of the published version of Nari (Semigroup Forum 86) against the arXiv version read.

## Source issues

- **Error** in Nari, arXiv:1111.6211v1, at Example 2.6(1), printed page 4: the source says `⟨5, 8, 11, 12⟩` has Apéry set `{0, 8, 11, 12, 16}` at 5 and pseudo-Frobenius numbers `{6, 7, 11}`, so is not almost symmetric; it should be Apéry set `{0, 8, 11, 12, 19}`, pseudo-Frobenius numbers `{7, 14}`, pseudo-symmetric and so almost symmetric (`2g = 16 = F + t`); affects nothing.
- **Misprint** in Assi–García-Sánchez, arXiv:1411.6093v1, at the proof of Proposition 26, printed page 8: the source says the element `x` defining `f_x` ranges over the natural numbers; it should be over the gaps of `S`; affects nothing.

## For the human reviewers

- **Scope.** `Suggested.lean` contains complete proofs (about 190 lines) of seven theorems (1.1–1.4, 2.1, 3.2 and one step); whether proofs belong in a roadmap file rather than in Tau Ceti is yours to decide.
- **Scope.** The source with most locators (Assi–García-Sánchez, 19 of 29) is a set of lecture notes on arXiv, version 1; the refereed book of Rosales–García-Sánchez is cited without locators.
- **Scope.** 4.1–4.3 are proved in the README; the only literature locator for Kunz's theorem is a recollection in Süer–Yeşil (§1, proof of Corollary 5.1), and Kunz (1970) is cited without a locator.
- **Licence.** The outside formalisations credited under *Prior formalization* were not opened; the four new definitions were not compared with them.
