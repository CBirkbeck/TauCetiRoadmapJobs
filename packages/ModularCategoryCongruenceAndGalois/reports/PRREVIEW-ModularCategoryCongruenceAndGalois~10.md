# Review of ModularCategoryCongruenceAndGalois (pull request #7706 at 4e02ff3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 155 changed lines since `75ec326`. This round checked that the head repairs the three findings of the previous review, then recomputed every identity and Check of Layer 6 (§§6.1–6.4), read the [NRWZ] and [DLN] locators in the sources, and resolved each supplier citation. All three findings are repaired and no new one was found, so the folder is accepted. There are two small corrections, neither blocking: the fingerprint record no longer matches the Summary sentence the repair reworded, and the new product formula dim(C ⊠ D) = dim C · dim D in §6.3 is a general Deligne-product statement that an open revision of PivotalSpherical also states. Nothing is left for a human to decide.

## C01 — The fingerprint record's entry for this roadmap was written for the earlier Summary sentence and now classifies nothing

The repair reworded the new Summary sentence ("and, over ℂ, the sign relating …", README lines 8–10). The Summary is part of the fingerprint of Layer 0, §§0.1–0.3 and Layers 1–5, so their nine fingerprints changed again. The `[[roadmap]]` entry for ModularCategoryCongruenceAndGalois in `goals/fingerprint-changes/PivotalSpherical-galois-conjugation.toml` (digest `1606d396ff20…`, nine sections) covers the transitions of the earlier wording, so the fingerprint check now reads all nine units as unclassified and reports that the entry classifies nothing.

The kind is still right: Layers 0–5 are untouched and require what they did, so each of the nine is `editorial`. Regenerate the entry with `tauceti-roadmap fingerprints --pr 7706 --kinds FILE` and keep the kind and the note.

## C02 — The product formula dim(C ⊠ D) = dim C · dim D that §6.3 now asks to prove is a general statement about the Deligne product, and an open revision of PivotalSpherical states it too

§6.3 (lines 375–378) now carries the target "For fusion categories C and D over a field, prove dim(C ⊠ D) = dim C · dim D for the Deligne product of PivotalSpherical §6.4". Nothing on `main` states it, so stating it here is sound and closes the gap the previous review raised. It is not special to Galois conjugation, though. Pull request #6759 extends PivotalSpherical §6.4 with the same statement by the same route: the squared norm of `a ⊠ b` is the product of the squared norms, and in particular `normGlobalDim (C ⊠ D) = normGlobalDim C · normGlobalDim D` (its `TauCetiRoadmap/PivotalSpherical/README.md`, line 262). An open revision cannot be cited as a supplier, so nothing here needs to change before a merge.

Would one sentence in §6.3 say that the formula belongs with PivotalSpherical Layer 6? Whichever of the two pull requests merges second then replaces its copy by a citation of the other.

## Previous findings

- R01 (ε_γ and the twist argument hold only for ℂ-linear equivalences): repaired. §6.3 now reads "depends only on the ℂ-linear monoidal equivalence class of C" and "a ℂ-linear braided equivalence C ⊠ D^rev ≃ Z(A)"; the §6.4 Check reads "ℂ-linear braided equivalences preserve twists, and A^(γ²) is not ℂ-linearly braided equivalent to A"; a Fibonacci Check in §6.3 shows the signature changing along the identity functor.
- R02 (positivity of the pivot-free global dimension restated): repaired. §6.3 now reads "By PivotalSpherical §6.9, applied to the inclusion of the algebraic closure of ℚ in ℂ, dim C is a real number at least 1", and §6.9 is on the *Needs:* line.
- R03 (dim(C ⊠ D) = dim C · dim D unowned): repaired. §6.3 states it as a target with its route through the squared norms of PivotalSpherical §6.1 (see C02).
- C01 (reversal restated): applied, "By PivotalSpherical §12.1, (C^rev)^γ ≃ (C^γ)^rev". C02 (supplier contracts): applied; the contracts name TensorGroupActionsAndEquivariantization §0.3, PivotalSpherical §§6.1–6.2, 6.4, 6.9, 11.4, BraidedFusionAndModularData §§0.1 and 3.1, the two Mathlib classes and the Tau Ceti theorem with its file. C03 (Summary over ℂ): applied. C04 (module docstring): applied. C05 (description): applied. N01 (the letter A): applied, the algebra is B.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer 6 opening: automorphisms of ℚ(ζₙ) extend to k | pinned theorem needs `Normal F K`, `IsAlgClosed Ω` | F = ℚ, K = ℚ(ζₙ) normal, Ω = k algebraically closed | holds | none |
| §6.1: S_D, Θ, p± conjugate entrywise (0.1–0.3 sample falls here only through §6.1) | semion, θ = (1, i), γ(i) = −i | S_ss = −1 on both sides; θ = (1, −i); p₊: 1+i ↦ 1−i | holds; Check true | none |
| §6.1: γ∘ρ lift, same order | Fibonacci t_ρ = diag(ζ₆₀⁻⁷, ζ₆₀¹⁷), γ: ζ₆₀ ↦ ζ₆₀⁷ | γ(t_ρ) = diag(ζ₆₀¹¹, ζ₆₀⁵⁹); orders 60 and 60 | holds | none |
| §6.2: equivalence with a centre passes to conjugates | Fib ⊠ Fib^rev ≃ Z(Fib) | F^γ linear by §12.1; §12.5 + §12.1 (reversal) + §12.6 give C^γ ⊠ (D^γ)^rev ≃ Z(A^γ) | holds | none |
| §6.3: dim C real ≥ 1 from PivotalSpherical §6.9 | Yang–Lee over ℂ, σ = inclusion | dim = (5−√5)/2 ≈ 1.382 ≥ 1 | holds; cited | none |
| §6.3: dim(C ⊠ D) = dim C · dim D | Fib ⊠ Fib; Fib ⊠ Yang–Lee | norms 1, φ², φ², φ⁴ sum to (1+φ²)²; (1+φ²)(1+φ⁻²) = 5 | holds | C02 |
| §6.3: ε_γ invariant under ℂ-linear monoidal equivalence | F: C ≃ D linear | dim C = dim D and F^γ: C^γ ≃ D^γ linear, so both sides of the defining equation agree | holds | none |
| §6.3 Fibonacci Check | γ(ζ₂₀) = ζ₂₀³ | 2cos(π/10) ≈ 1.902 = √3.618; γ ↦ 2cos(3π/10) ≈ 1.176 = √1.382, ε = 1; next γ ↦ 2cos(9π/10) = −1.902, ε = −1 | true | none |
| §6.3: ε_(δγ)(C) = ε_δ(C^γ) ε_γ(C) | Fibonacci, δ = γ as above | left: γ²(a)/a = −1; right: (−1)·1 | holds | none |
| §6.3: ε_γ(C ⊠ D) = ε_γ(C) ε_γ(D); ε_γ(Z(A)) = 1 | Fib ⊠ Fib^γ, dim 5; A = Fib | γ(√5)/√5 = −1 = 1·(−1); γ(dim A) = dim A^γ > 0 | holds, [NRWZ] Lemma 3.3 | none |
| §6.3: ξ(C^γ) = ε_γ(C) γ(ξ(C)) | semion, γ(ζ₈) = ζ₈³ | γ(√2) = ζ₈³+ζ₈⁻³ = −√2, ε = −1; −ζ₈³ = ζ₈⁻¹ = (1−i)/√2 = p₊(C^γ)/√2 | holds; Check true | none |
| §6.3 Ising Check | dim = 4 | γ(2) = 2 = √(γ(4)); ε = 1 | true | none |
| §6.4: γ²∘ρ = G_σ ρ G_σ⁻¹, Fibonacci Check | γ: ζ₆₀ ↦ ζ₆₀⁷ | 49·(−7) ≡ 17, 49·17 ≡ −7 (mod 60); σ(s)s⁻¹ = [[0,1],[−1,0]] up to sign; γ²(ζ₆₀²⁴) = ζ₆₀³⁶ = e^(−4πi/5); γ² fixes √5 | true | none |
| §6.4: identity A^(γ²) → A braided, not ℂ-linear | θ_τ | same morphism; scalar e^(−4πi/5) in A^(γ²), e^(4πi/5) in A | true | none |
| Summary sentence | k = ℂ | positive √(dim C) exists over ℂ by PivotalSpherical §6.9 | true as reworded | C01 (record only) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 6 | PivotalSpherical §12.1 | this pull request | yes | a acts by γ⁻¹(a); same braiding and duals |
| 6.1 | PivotalSpherical §§12.1–12.3 | this pull request | yes | same simples; traces, dimensions and ν_n carried to images under γ |
| 6.1 | BraidedFusionAndModularData §3.3 | main | yes | S and inverse-twist T over general k |
| 6.2 | PivotalSpherical §12.1 | this pull request | yes | conjugation commutes with reversing the braiding |
| 6.2 | PivotalSpherical §12.2 | this pull request | yes | Hom dimensions, fusion structure |
| 6.2 | PivotalSpherical §12.5 | this pull request | yes | linear monoidal (C ⊠ D)^γ ≃ C^γ ⊠ D^γ; braided form is §6.2's target |
| 6.2 | PivotalSpherical §12.6 | this pull request | yes | linear braided Z(C)^γ ≃ Z(C^γ) |
| 6.2 | BraidedFusionAndModularData §0.1 | main | yes | centralizers, transparent centre |
| 6.2 | BraidedFusionAndModularData §0.2 | main | yes | reversed braiding, braided Deligne product |
| 6.2 | BraidedFusionAndModularData §1.2 | main | yes | nondegeneracy as C′ ≃ Vec |
| 6.2 | TensorGroupActionsAndEquivariantization §0.3 | main | yes | ℂ-linear semisimple braided, simple unit; local modules braided |
| 6.3 | PivotalSpherical §6.1 | main | yes | squared norms, independent of the isomorphism |
| 6.3 | PivotalSpherical §6.2 | main | yes | pivot-free global dimension |
| 6.3 | PivotalSpherical §6.4 | main | yes | Deligne product, simple classes are pairs, fusion; the dimension formula is §6.3's own target |
| 6.3 | PivotalSpherical §6.9 | main | yes | σ(normGlobalDim C) ≥ 1 for every embedding of the algebraic scalars into ℂ |
| 6.3 | PivotalSpherical §11.4 | main | yes | dim Z(C) = (dim C)², pivot-free |
| 6.3 | PivotalSpherical §12.3 | this pull request | yes | dim(C^γ) = γ(dim C) |
| 6.3 | PivotalSpherical §§12.5–12.6 | this pull request | yes | |
| 6.3 | BraidedFusionAndModularData §3.1 | main | yes | Gauss sums with product dim C |

- Source locators checked against the text: [NRWZ] Definition 3.1, Lemma 3.3(a)–(b), Theorem 3.5 and the identity in the proof of Theorem 4.1 (NRWZ lines 556–574, 634–653, 717–737); [DLN] Theorem II(iii) (DLN lines 123–134).
- Library declarations opened at the pins: `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (`TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`), Mathlib `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`).
- Cross-roadmap citations resolved: 19 rows above, each opened on `main` or in this pull request's PivotalSpherical.
- Dependency check: `depcheck: 83 roadmaps, 328 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. Citation-form check: `signs: 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else; its declarations are unchanged and only the module docstring gained a paragraph. Automatic checks: all passed.
- Record and fingerprints: Layers 0–5 keep their ids, subjects and text; old lines change only by appended text. Nine units change fingerprint through the Summary sentence, all editorial in substance; the record entry is stale (C01). No file outside the two roadmap folders and the record changes.
- The pull request's head has moved to `e30e9f5` since this head; that commit changes only `TauCetiRoadmap/PivotalSpherical/`. This folder is identical at both heads, and PivotalSpherical §§6.1, 6.2, 6.4, 6.9, 11.4 and 12.1–12.6 keep their ids and the statements used here.
- Downstream use: ξ(C^γ) = ε_γ(C) γ(ξ(C)), 7 clauses: modular C over ℂ → Conventions, BraidedFusionAndModularData §3.1; γ → Mathlib `RingEquiv`; C^γ → PivotalSpherical §12.1; same spherical structure → §12.3; dim C, dim C^γ positive → PivotalSpherical §§6.9, 12.3; positive root → Mathlib `Real.sqrt`; p₊(C^γ) = γ(p₊(C)) → §6.1.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData (main and its open revisions #7707, #6759, #6762, #6845, #6418), QuantumGroupModularData and ConcreteFusionCategories; none states a conjugate category, the dimension signature or the conjugate central-charge formula. Shared: the product formula for the pivot-free global dimension of a Deligne product, stated in §6.3 here and in PivotalSpherical §6.4 at the head of #6759; no owner on main, intended owner PivotalSpherical Layer 6 (C02). Local modules: TensorGroupActionsAndEquivariantization §0.3 (cited).

Source independence: changed passages only; 7 passages compared with 2 sources ([NRWZ] Definition 3.1, Lemma 3.3, Theorem 3.5, proof of Theorem 4.1 against §6.3 and its source paragraph; [DLN] Theorem II(iii) against §6.4 and Layer 6's opening), none shared beyond forced formulas; largest share DLN, 13 of 38 bracketed citations; Layer 6 set beside [NRWZ] §§3–4 and [DLN]'s sections maps onto no run of either: independent.

Research link: Layers 0–5 are Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008). §6.3 is the categorical dimension signature of Ng–Rowell–Wang–Zhang (2022, Definition 3.1, Lemma 3.3) and the central-charge identity in the proof of their Theorem 4.1, used there for Witt-group invariants. This rests on the README and NRWZ.

Scope: mainstream mathematics — Layer 6 rests on Ng–Rowell–Wang–Zhang, Advances in Mathematics 404 (2022), 108388, and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), 2121–2166, both verified from their arXiv journal-reference fields; Galois conjugate fusion categories also appear in Etingof–Nikshych–Ostrik Remark 2.5; no cited author is the pull request's author.

## Not verifiable

- [NRWZ] in its published form (Advances in Mathematics 404, 108388): locators were checked against arXiv v3 (30 March 2022) only.
- The description's application to Lin–Zheng (arXiv 2612.20629): not read; the README does not rely on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
