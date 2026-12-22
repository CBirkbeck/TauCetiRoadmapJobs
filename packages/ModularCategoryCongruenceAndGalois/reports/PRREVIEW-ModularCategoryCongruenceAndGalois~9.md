# Review of ModularCategoryCongruenceAndGalois (pull request #7706 at 12c990d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 119 changed lines since `75ec326`. This round checked the new Layer 6 (§§6.1–6.4), the Summary sentence, and the scope, dependency and supplier lines. Every identity and Check was recomputed, and the [NRWZ] locators were read in the source. The mathematics of Layer 6 is correct, but it needs changes for three reasons. First, §6.3 says the dimension signature ε_γ depends only on the monoidal equivalence class, and the §6.4 Check says braided equivalences preserve twists. Both are true only for ℂ-linear equivalences, and the identity functor C → C^δ that Layer 6 itself constructs is a counterexample (Fibonacci). Second, §6.3 restates as its own target the positivity of the global dimension that PivotalSpherical §6.9 already owns. Third, the multiplicativity of ε_γ under ⊠ rests on dim(C ⊠ D) = dim C · dim D, which no section states. There are also five small corrections and one format note, and nothing is left for a human to decide.

## R01 (P2) — The invariance of ε_γ in §6.3 and the twist argument of the §6.4 Check hold only for ℂ-linear equivalences, and Layer 6's own identity functor C → C^δ is a monoidal equivalence that is not ℂ-linear

Layer 6 opens by saying that C^γ is "the same braided monoidal category" as C. PivotalSpherical's `Conjugate` (`TauCetiRoadmap/PivotalSpherical/Suggested.lean`) gives it the `MonoidalCategory` and `BraidedCategory` instances of C, and Mathlib's monoidal and braided equivalences carry no linearity. Read that way, two sentences are false:

- In §6.3 (line 376): "ε_γ(C) depends only on the monoidal equivalence class of C".
- In the §6.4 Check (lines 415–416): "braided equivalences preserve twists, and A^(γ²) is not braided equivalent to A".

Witness. Let C be the Fibonacci category over ℂ. Put a = 2cos(π/10) = √(dim C) and b = 2cos(3π/10) = √((5−√5)/2). Take γ = δ to be an automorphism of ℂ with ζ₂₀ ↦ ζ₂₀³, so that γ(a) = b and γ(b) = −a.

- ε_γ(C) = γ(a)/√(γ(a²)) = b/b = 1.
- C^δ has dim b², and ε_γ(C^δ) = γ(b)/√(γ(b²)) = −a/a = −1.
- Yet the identity is a monoidal equivalence C → C^δ, so ε_γ is not constant on monoidal equivalence classes.
- In §6.4, the identity A^(γ²) → A is a braided equivalence. It sends θ_τ to the same morphism, which reads as e^(−4πi/5) in A^(γ²) and as e^(4πi/5) in A.

Repair:
- Line 376: write "the ℂ-linear monoidal equivalence class".
- §6.4 Check: write "ℂ-linear braided equivalences preserve twists, and A^(γ²) is not ℂ-linearly braided equivalent to A".
- For uniformity, line 407: write "a k-linear braided equivalence"; line 379: write "a ℂ-linear braided equivalence".

## R02 (P2) — §6.3 restates as its own target the positivity of the pivot-free global dimension over ℂ, which PivotalSpherical §6.9 already owns by the same route, and does not cite §6.9

The sentence at lines 369–371 is: "Prove that it is a positive real number with no pivotal structure assumed: the pivotalization of PivotalSpherical §6.8 has global dimension 2 dim C, and for a pivotal fusion category over ℂ each squared norm …". This is the complex-field argument of PivotalSpherical §6.9, which is on `main` and untouched by this pull request. That argument proves the squared norms of a pivotal fusion category over ℂ nonnegative, applies this to the pivotalization of §6.8, obtains strict positivity on simple objects, and concludes `normGlobalDim C ≥ 1`. As written, two roadmaps schedule the same proof.

Repair: replace the sentence with "By PivotalSpherical §6.9, with σ the identity of the algebraic closure of ℚ in ℂ, dim C is a real number at least 1, with no pivotal structure assumed." Add §6.9 to the *Needs:* line of §6.3.

## R03 (P2) — The multiplicativity ε_γ(C ⊠ D) = ε_γ(C) ε_γ(D), and the deduction ε_γ(C) = ε_γ(D) that §6.3 draws from it, rest on dim(C ⊠ D) = dim C · dim D for the pivot-free global dimension, which no cited section states

What the cited sections and the library give:
- PivotalSpherical §6.4 gives C ⊠ D, its simple classes and its fusion structure, but no dimension formula.
- PivotalSpherical §12.5 gives only the conjugate of a Deligne product.
- FiniteTensorAndExactModuleCategories §0.5 gives only `FPdim(C ⊠ D) = FPdim(C) FPdim(D)`.
- The pinned Tau Ceti's `TauCeti/CategoryTheory/Linear/DeligneProduct/` has no statement about global dimension.

[NRWZ] takes this multiplicativity as the whole input of its proof of Lemma 3.3(a), the locator §6.3 cites. An implementer of §6.3 would therefore have to prove a Deligne-product dimension formula that no section owns.

Repair: add to §6.3 "first prove dim(C ⊠ D) = dim C · dim D, from |X ⊠ Y|² = |X|²·|Y|² on the simple classes of PivotalSpherical §6.4". Alternatively, add that statement in this pull request as a section at the end of PivotalSpherical's Layer 6 and cite it.

## C01 — §6.2 restates a statement of PivotalSpherical §12.1

"Prove (C^rev)^γ ≃ (C^γ)^rev" (line 349) restates PivotalSpherical §12.1, which already says that conjugation commutes with reversing the braiding. Replace it with a citation of §12.1, which the *Needs:* line already lists.

## C02 — The supplier contracts do not list Layer 6's new inputs

`## Exact supplier contracts` names only PivotalSpherical §§12.1–12.3 and 12.5–12.6 for Layer 6. Layer 6 also uses:
- TensorGroupActionsAndEquivariantization §0.3, a new supplier roadmap that appears nowhere outside §6.2;
- PivotalSpherical §§6.1–6.2, 6.4 and 6.8;
- BraidedFusionAndModularData §§0.1 and 3.1;
- Mathlib `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj`;
- Tau Ceti `TauCeti.endAlgEquivOfSimple_globalDim`;
- Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, in `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`. Layer 6's opening paragraph names it without saying which library it is in. Mathlib's `AlgEquiv.restrictNormalHom_surjective` needs a normal ambient extension, so it does not apply to ℚ ⊆ ℂ.

Add one sentence per supplier.

## C03 — The new Summary sentence defines the sign over a general k, where no positive square root exists

"For an automorphism γ of k, it also describes … the sign relating γ(√(dim C)) to the positive square root for the conjugate." The sign is defined only for k = ℂ: §6.3 opens with "Let k = ℂ", and the Conventions (lines 23–24) say that no positive square root is chosen over a general k. Write "and, over ℂ, the sign …".

## C04 — The module docstring of `Suggested.lean` does not say that Layer 6 is not stated there

The Summary now names Layer 6's results, but the file states none of them, and its docstring is silent on them. The statements need the conjugate category, and that carrier is PivotalSpherical's `Conjugate`, declared only in that roadmap's `Suggested.lean`. It is not in the pinned libraries, and this file may not import another roadmap's module. One sentence in the docstring saying so would make the omission deliberate.

## C05 — The description does not mention the new supplier, or that this roadmap's Lean file is unchanged

The description says what Layer 6 covers. It does not say that this revision makes TensorGroupActionsAndEquivariantization (§0.3, local modules) a supplier of ModularCategoryCongruenceAndGalois, or that this roadmap's `Suggested.lean` is unchanged. Text that would be right: "Layer 6 adds TensorGroupActionsAndEquivariantization §0.3 as a supplier of ModularCategoryCongruenceAndGalois; that roadmap's `Suggested.lean` is unchanged, since the conjugate category is not available at the pins."

## N01 — In §6.2 the letter A names a fusion category, then an algebra object

"For fusion categories C, D and A" is followed one paragraph later by "An algebra object A of C". The Conventions also use A for the modular category. Rename the algebra, for example to B.

## Previous findings

The previous review of this roadmap (at `33d2707`) left no finding and no small correction open.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer 6 opening: a acts on C^γ by γ⁻¹(a) | f = a·g in C | in C^γ, γ(a)·g means γ⁻¹(γ(a))·g = a·g in C | identity is γ-semilinear, as PivotalSpherical §12.1 | none |
| Layer 6 opening: automorphisms of ℚ(ζₙ) extend to k | Tau Ceti lemma needs `Normal F K`, `IsAlgClosed Ω` | ℚ(ζₙ)/ℚ normal; k algebraically closed | holds | C02 |
| §6.1: S_D, Θ, p± conjugate entrywise | semion, θ = (1, i), γ(i) = −i | S_ss = θ_s⁻²·1 = −1 both sides; θ' = (1, −i); p₊: 1+i ↦ 1−i = p₊(conjugate) | holds; Check true | none |
| §6.1: γ∘ρ lift, ord preserved | Fibonacci t_ρ = diag(ζ₆₀⁻⁷, ζ₆₀¹⁷), γ: ζ₆₀ ↦ ζ₆₀⁷ | γ(t_ρ) = diag(ζ₆₀¹¹, ζ₆₀⁵⁹); orders 60 and 60 | holds | none |
| §6.1: FS exponents agree | ν_n(C^γ) = γ(ν_n), d(C^γ) = γ(d) by §12.3; Fibonacci | ν_n = d in C iff in C^γ; N = ord(ζ₅²) = ord(γ(ζ₅²)) = 5 | holds | none |
| §6.2: centralizers, transparency, nondegeneracy | Z(Vec(C₂)) over ℂ, twists (1,1,1,−1) | same double-braiding morphisms; transparent simples: {𝟙} in both | holds | C01 |
| §6.2: C ⊠ D^rev ≃ Z(A) passes to conjugates | Fib ⊠ Fib^rev ≃ Z(Fib), γ = complex conjugation on ℚ(ζ₂₀) | Fib^γ ⊠ (Fib^γ)^rev ≃ Z(Fib^γ); dims a⁴ = a⁴ | holds via §§12.1, 12.5, 12.6 | none |
| §6.3: dim C > 0 without pivotal structure | Yang–Lee | dim = (5−√5)/2 ≈ 1.382 > 0; pivotalization 2·1.382 | true; owned by PivotalSpherical §6.9 | R02 |
| §6.3: ε_γ depends only on equivalence class | Fibonacci, γ = δ: ζ₂₀ ↦ ζ₂₀³ | ε_γ(C) = b/b = 1; ε_γ(C^δ) = −a/a = −1; identity C → C^δ monoidal | false unless ℂ-linear | R01 |
| §6.3: ε_(δγ)(C) = ε_δ(C^γ) ε_γ(C) | Fibonacci, δ = γ: ζ₂₀ ↦ ζ₂₀³ | left: δγ(a)/a = −a/a = −1; right: (−1)·1 = −1 | holds | none |
| §6.3: ε_γ(C ⊠ D) = ε_γ(C) ε_γ(D) | Fib ⊠ Fib^γ, γ: ζ₂₀ ↦ ζ₂₀³, dim 5 | left: γ(√5)/√5 = −1; right: 1·(−1) = −1 | holds; dim(C ⊠ D) input unowned | R03 |
| §6.3: ε_γ(Z(A)) = 1 | A = Fib, γ: ζ₂₀ ↦ ζ₂₀³ | √dim Z = a² ↦ b² = dim Fib^γ = √dim Z(Fib^γ) | holds, as [NRWZ] Lemma 3.3(b) | none |
| §6.3: ξ(C^γ) = ε_γ(C) γ(ξ(C)) | Fib, ξ = e^(7πi/10); γ: ζ₂₀ ↦ ζ₂₀³ | left: d = −φ⁻¹, θ = e^(2πi/5), p₊ ≈ 1.118+0.363i, ξ = e^(πi/10); right: 1·ζ₂₀ = e^(πi/10) | holds | none |
| same, ε = −1 case | Fib, γ: ζ₂₀ ↦ ζ₂₀⁹ | left: conjugate Fibonacci, ξ = e^(−7πi/10); right: ε = −1, γ(ζ₂₀⁷) = ζ₂₀⁶³ = ζ₂₀³, −ζ₂₀³ = e^(−7πi/10) | holds | none |
| §6.3 Check: semion | γ(ζ₈) = ζ₈³ | γ(√2) = ζ₈³+ζ₈⁵ = −√2; ξ(C^γ) = (1−i)/√2 = ζ₈⁷ = −ζ₈³ | true | none |
| §6.3 Check: Ising | dim = 1+1+2 | γ(√4) = 2 = √(γ(4)); ε = 1 | true | none |
| §6.4: γ²∘ρ conjugate to ρ by G_σ | Fibonacci lift, γ: ζ₆₀ ↦ ζ₆₀⁷ | γ²: ζ₆₀ ↦ ζ₆₀⁴⁹; −7·49 ≡ 17, 17·49 ≡ −7 (mod 60): entries exchanged | holds, from [DLN] Theorem II(iii) | none |
| §6.4 Check: G_σ, twist of A^(γ²) | σ(φ) = −φ⁻¹ | σ(S_D)S_D = √5·[[0,1],[−1,0]], so G_σ = ±[[0,1],[−1,0]]; γ²(ζ₆₀²⁴) = ζ₆₀³⁶ = e^(−4πi/5); γ² fixes √5 | true for ℂ-linear equivalences | R01 |
| Summary sentence | general k | positive √(dim C) exists only over ℂ (Conventions) | imprecise | C03 |
| Dependency order line | the four *Needs:* lines | §6.1 ← §§0.1–0.3; §6.3 ← §6.1; §6.4 ← §6.1, Layers 3–4; §6.2 ← none of Layers 0–5 | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 6 | PivotalSpherical §12.1 | this head | yes | conjugate with a ↦ γ⁻¹(a), braided, rigid |
| 6.1 | PivotalSpherical §12.1 | this head | yes | |
| 6.1 | PivotalSpherical §12.2 | this head | yes | same simples and fusion data |
| 6.1 | PivotalSpherical §12.3 | this head | yes | traces ↦ γ, pivotal bijection, ν_n ↦ γ(ν_n) |
| 6.1 | BraidedFusionAndModularData §3.3 | main | yes | S and inverse-twist T over general k |
| 6.2 | PivotalSpherical §12.1 | this head | yes | also states conjugation commutes with reversal (C01) |
| 6.2 | PivotalSpherical §12.2 | this head | yes | Hom dimensions |
| 6.2 | PivotalSpherical §12.5 | this head | yes | monoidal; braided upgrade is §6.2's own target |
| 6.2 | PivotalSpherical §12.6 | this head | yes | k-linear braided Z(C)^γ ≃ Z(C^γ) |
| 6.2 | BraidedFusionAndModularData §0.1 | main | yes | centralizers, transparent centre |
| 6.2 | BraidedFusionAndModularData §0.2 | main | yes | revBraided, braided Deligne product |
| 6.2 | BraidedFusionAndModularData §1.2 | main | yes | nondegeneracy C′ ≃ Vec |
| 6.2 | TensorGroupActionsAndEquivariantization §0.3 | main | yes | ℂ-linear, commutative A, local modules braided |
| 6.3 | PivotalSpherical §6.1 | main | yes | squared norms |
| 6.3 | PivotalSpherical §6.2 | main | yes | `normGlobalDim` |
| 6.3 | PivotalSpherical §6.4 | main | partly | no dimension formula for C ⊠ D (R03) |
| 6.3 | PivotalSpherical §6.8 | main | yes | factor two; positivity itself is §6.9 (R02) |
| 6.3 | PivotalSpherical §11.4 | main | yes | dim Z(C) = (dim C)², pivot-free |
| 6.3 | PivotalSpherical §12.3 | this head | yes | dim(C^γ) = γ(dim C) |
| 6.3 | PivotalSpherical §12.5 | this head | yes | |
| 6.3 | PivotalSpherical §12.6 | this head | yes | |
| 6.3 | BraidedFusionAndModularData §3.1 | main | yes | τ₊τ₋ = dim C, positivity over ℂ |

- Source locators checked against the text: [NRWZ] Definition 3.1, Lemma 3.3, Theorem 3.5 (E = Vec) and the identity σ(τ₁)/|σ(τ₁)| = ε′_C(σ)σ(ξ₁) in the proof of Theorem 4.1 (NRWZ lines 556–559, 563–574, 634–653, 721–737); [DLN] §1.3 equations (1.3)–(1.8) and central charge (DLN lines 304–347), Theorem II(iii) (DLN lines 131–134); [ENO] Remark 2.5 (ENO lines 190–198).
- Library declarations opened at the pins: `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (`TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`), `TauCeti.endAlgEquivOfSimple_globalDim` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`), Mathlib `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`), `AlgEquiv.restrictNormalHom_surjective` (`Mathlib/FieldTheory/Normal/Basic.lean`, needs a normal ambient extension).
- Cross-roadmap citations resolved: 22 (table above), plus the uncited owner PivotalSpherical §6.9 (R02) and FiniteTensorAndExactModuleCategories §0.5 (FP version only, R03).
- Dependency check: `depcheck: 71 roadmaps, 260 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged; `lake env lean` gives four `sorry` warnings and nothing else. Automatic checks: all passed.
- Record and fingerprints: the merge base's Layers 0–5 keep their ids and subjects. Old lines change only by appended text (scope, dependency order, supplier contracts). Nine units change fingerprint, all through the Summary sentence, and all are recorded `editorial`; Layers 0–5 require what they did, so the records are correct.
- Downstream use: ξ(C^γ) = ε_γ(C) γ(ξ(C)), 7 clauses: modular C over ℂ → Conventions and BraidedFusionAndModularData §3.1; γ ∈ Aut(ℂ) → Mathlib `RingEquiv`; C^γ → PivotalSpherical §12.1; same spherical structure → §12.3; dim C, dim C^γ positive → PivotalSpherical §§6.9 (to be cited, R02) and 12.3; √ → Mathlib `Real.sqrt`; p₊(C^γ) = γ(p₊(C)) → §6.1.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData (main and its open revisions at #7707, #6773, #6762, #6845), BraidedFusionWittAndCores (open, #6418), QuantumGroupModularData and ConcreteFusionCategories. Nothing is shared: none states a conjugate category, the dimension signature or the conjugate central-charge formula. BraidedFusionWittAndCores uses the multiplicative central charge without defining it, and §6.3 here is its earliest definer. Local modules: TensorGroupActionsAndEquivariantization §0.3 (cited).

Source independence: changed passages only; 8 passages compared with 3 sources ([NRWZ] Definition 3.1, Lemma 3.3, Theorem 3.5 and proof of Theorem 4.1; [DLN] §1.3 central charge, Remark 1.1 and Theorem II(iii); [ENO] Remark 2.5), sharing nothing beyond forced formulas. Largest share is DLN, with 13 of 38 bracketed source citations. Layer 6 is added: set beside [NRWZ] §§3–4 and [DLN]'s sections, it maps onto no run of either, so it is independent.

Research link: Layers 0–5 are Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008). Layer 6.3 is the categorical dimension signature of Ng–Rowell–Wang–Zhang (2022, Definition 3.1, Lemma 3.3) and the conjugate central-charge identity in the proof of their Theorem 4.1, used there for Witt-group invariants. This line rests on the README and NRWZ.

Scope: mainstream mathematics — Layer 6 rests on Ng–Rowell–Wang–Zhang, Advances in Mathematics 404 (2022), 108388, and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), 2121–2166, both verified from their arXiv journal-reference fields; Galois conjugate fusion categories also appear in Etingof–Nikshych–Ostrik Remark 2.5; no cited author is the pull request's author.

## Not verifiable

- [NRWZ] in its published form (Advances in Mathematics 404, 108388): locators were checked against arXiv v3 (30 March 2022) only.
- [ENO]'s journal venue: the arXiv record carries no journal reference; Remark 2.5 was read in the arXiv text.
- The description's application to Lin–Zheng (arXiv 2612.20629): not read; the README does not rely on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
