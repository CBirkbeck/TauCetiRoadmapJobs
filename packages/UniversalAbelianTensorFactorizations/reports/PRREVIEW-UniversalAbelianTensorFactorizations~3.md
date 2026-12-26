# Review of UniversalAbelianTensorFactorizations (pull request #6766 at ff5ab5c)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The universal faithful exact factorization of §1.1 is now stated in `Suggested.lean`, it elaborates at the pin and it is true as written; the previous round's corrections and notes are repaired, and the locators the change adds agree with the papers at the places given. There are two small corrections and two format notes, none blocking. Nothing is left for a human to decide beyond the final approval and the one unread source noted at the end.

## C01 — The new sentence of the Summary reads as if Proposition 5.5 were the weak-integrality theorem

Lines 23–27 say the library "supplies the abelian factorization step of Proposition 5.5: a localizable object generates a weakly integral fusion category". After the colon a reader takes the clause for the content of Proposition 5.5. In Galindo–Rowell–Ruan that proposition is the abelian factorization itself (a ℤ-graded braided monoidal category with biexact tensor, simple unit and faithful exact realization, p. 22); the weak-integrality statement is the theorem of the paper that the proposition serves, stated in the abstract for every nonzero localizable object. A wording that separates the two would do, for example: "…supplies the abelian factorization of Proposition 5.5, a step in the proof that every nonzero localizable object generates a weakly integral fusion category."

## C02 — The monoidal lift of §2.2 is left out of `Suggested.lean` for its length, not for a missing carrier

The module docstring (lines 27–29) now says honestly that the statement "would be substantially longer". It can be written at the pin: the following elaborates with `sorry` as the only warning (imports and `open` as in the file, plus `open MonoidalCategory`).

```lean
theorem exists_monoidal_abelian_factorization (D : Type u) [SmallCategory D] [Preadditive D]
    [HasFiniteBiproducts D] [MonoidalCategory D] [MonoidalPreadditive D]
    (C : Type u') [Category.{v'} C] [Abelian C] [MonoidalCategory C]
    [∀ X : C, PreservesFiniteLimits (tensorLeft X)] [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
    [∀ X : C, PreservesFiniteLimits (tensorRight X)] [∀ X : C, PreservesFiniteColimits (tensorRight X)]
    (F : D ⥤ C) [F.Additive] [F.Monoidal] :
    ∃ (A : Type u) (_ : SmallCategory A) (_ : Abelian A) (_ : MonoidalCategory A)
      (_ : ∀ X : A, PreservesFiniteLimits (tensorLeft X))
      (_ : ∀ X : A, PreservesFiniteColimits (tensorLeft X))
      (_ : ∀ X : A, PreservesFiniteLimits (tensorRight X))
      (_ : ∀ X : A, PreservesFiniteColimits (tensorRight X))
      (π : D ⥤ A) (_ : π.Additive) (_ : π.Monoidal)
      (I : A ⥤ C) (_ : I.Faithful) (_ : PreservesFiniteLimits I) (_ : PreservesFiniteColimits I)
      (_ : I.Monoidal) (e : π ⋙ I ≅ F), NatTrans.IsMonoidal e.hom := by
  sorry
```

Alone this does not pin `A` to `A(F)` (other abelian monoidal categories between `D` and `C` satisfy it), so as an acceptance test it would carry the comparison clause of `exists_universal_abelian_factorization` after the last line. If you prefer to keep the file as it is, nothing is wrong with the docstring; this is offered, not required.

## N01 — §0.1 cites `[Posur]`, and the References entry for Posur carries no key

Line 96 cites `[Posur]`; the entry at line 372 begins with the author's name, unlike the other four. Add the key to the entry.

## N02 — Two phrases in the added source notes are loose

The Terenzi entry (lines 362–363) calls the slip in Remark 2.3 an "index reversal": there the target of the composite is printed with indices 2, 1, 2 where the third representation is meant, a wrong index and not a reversal (the adjunction recalled in §3.2 is a reversal). In §3.2, line 272, "its consumer's natural idempotents" has no referent for "its"; "its natural idempotents" says what the proof does.

## Previous findings

- R01 — repaired: `exists_universal_abelian_factorization` (lines 55–69 of `Suggested.lean`) states §1.1 with comparison functor and uniqueness up to isomorphism; the docstring names the marked-groupoid compatibility it omits.
- C01 — repaired: the Summary names the Galindo–Rowell–Ruan proof and Proposition 5.5 in place of the undefined phrase (lines 23–27); its wording is C01 above.
- C02 — repaired: `metadata.toml` has `core = true` after the topic.
- C03 — repaired: §3.3 needs "§§0.2, 1.1, 2.2" (line 300); §3.1 uses "the generation clause of §0.2 and the exact quotient of §1.1" (lines 243–244), both on its needs line.
- N01 — repaired: §§0.1, 3.1, 3.2, 3.3 carry a `Source:` line; §1.1 says "[BVP18] constructs it in §1.3 and gives the R-linear case in §1.4".
- N02 — repaired: "a compatible natural idempotent supplied by a consumer" (lines 268–270).
- N03 — repaired: the docstring says the transformation half of [Terenzi] Theorem 1.2(2)(ii) "is not stated by this existence theorem" (lines 18–20).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_universal_abelian_factorization` (§1.1), existence | `F = 0`; `F = id_C`; general `(B, φ, Φ)` | `F=0`: `A=0`, `Φ` reflects zero objects so `φ≅0`, `H=0` works; `F=id`: `A≃C`; `F⁰U=0 ⇒ Φφ⁺U=0 ⇒ φ⁺U=0`, so `φ⁺` descends | true | none |
| same, uniqueness clause (`H'` with only `π⋙H' ≅ φ`) | `H'` not assumed compatible with `Φ` | `Q⋙H'` and `Q⋙H` are exact extensions of `φ`, isomorphic by §0.2; whiskering along `Q` fully faithful, so `H≅H'` | true without the `Φ` clause | none |
| same, universes and padding | `A : Type u`; `simp`, `rfl`, `infer_instance`, `exact?` on a copy | Serre localization of small `Ab(D)` is small; none of the four closes it; with `B=A` it fixes `A` up to equivalence | sound, not padding | none |
| §0.2 added clause: image of `j` generates `Ab(D)` | `D=0`; object of `L(R(D))` | `Ab(0)=0`; each object is a kernel of a map of cokernels of maps of representables | true | none |
| §3.1 tensor rule by §0.2 generation and exact quotient | two degrees `ℓ, r`; `G` trivial | `D_ℓ⊗D_r⊆D_(ℓ+r)` on generators; biexact `⊗` and exact `Q` carry it through kernels and cokernels; trivial `G` gives nothing to prove | true (GRR26 lines 1141–1142) | none |
| §3.3 needs without §§3.1–3.2 | generation; simple unit | generation uses §0.2 and exactness of `Q` (§1.1); simple unit uses `I` faithful exact and `I(𝟙)≅F(𝟙)` (§2.2); no grading or idempotent | consistent | none |
| Summary sentence on Proposition 5.5 | GRR abstract and Proposition 5.5 | Proposition 5.5 is the abelian factorization (GRR26 lines 1117–1120); weak integrality is the abstract's theorem for nonzero objects (line 14–15) | misattributed by the colon | C01 |
| §2.2 in Lean | existential monoidal statement on a copy | elaborates, `sorry` the only warning; alone does not determine `A` | statable with the comparison clause | C02 |
| References, Terenzi errata | Proposition 1.10 proof; Remark 2.3; §3.2; [BVHP20] | implication printed `φ⁺A=0 ⇒ β⁺A=0`, needed is the converse (Ter24 lines 419–424); Remark 2.3 target `(C₂,E₁;R₂)`; unit printed on `C₂`; "206" | three accurate, one loosely described | N02 |

The rows for the statements the change does not touch stand as in the previous review, of `be6c2fb`.

No section the change adds or changes cites another roadmap on a `*Needs:*` line, so no citation table is owed.

- Source locators checked against the text: 10 (GRR Proposition 5.5 statement and proof: idempotent lift by Terenzi Proposition 3.4 at the foot of p. 22, generation, componentwise Serre kernel and degree rule on p. 23, the abstract; Terenzi Proposition 1.10 proof p. 9, Remark 2.3 p. 11, §3.2 p. 21, [BVHP20] entry p. 40; BVP arXiv v2 §§1.3 and 1.4).
- Library declarations opened at the pin: the modules `Mathlib/CategoryTheory/Preadditive/FreydCategory/Homotopy.lean` and `RightFreyd.lean` exist, and the latter cites Posur; `MonoidalPreadditive`, `Functor.Monoidal`, `NatTrans.IsMonoidal`, `tensorLeft`, `tensorRight` used in the probe of C02.
- Cross-roadmap citations resolved: none added. The consumer AccessibleTensorTowersAndCompactReconstruction (open) still cites §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.3, all present with their subjects.
- Dependency check: `depcheck: 140 roadmaps, 690 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: two warnings, `declaration uses sorry` at lines 44 and 58, nothing else. The elaborated types of both theorems carry every binder of their source; no section variables are used.
- Automatic checks: all passed; none set aside. Nothing changes outside the folder.
- Pull request text: the title and description agree with this head (two Lean statements, the omitted transformation half and §2.2, the supplier-free scope); no sentence contradicted.
- Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction, TensorEndomorphismLocalizations, BoundedTensorHomotopyCategories, TensorMoritaAndCentres, BraidImageFiniteness (open), OcneanuRigidity (main); nothing shared. A search of every open roadmap and main for the free abelian hull and the universal abelian factorization finds them only here and, as citations of this roadmap, in AccessibleTensorTowersAndCompactReconstruction.

Source independence: changed passages only; 7 passages compared with 3 sources (Galindo–Rowell–Ruan, Terenzi, Barbieri-Viale–Prest), none shared beyond the forced "under finite sums, kernels and cokernels" (7 words, GRR26 line 1120) and the 8-word statement of the weak-integrality theorem (GRR26 lines 14–15); largest share Terenzi; the change adds, removes and reorders no layer, so the arrangement stands as compared in the previous review: independent. Freyd 1966 could not be read.

Research link: Freyd's free abelian category (1966) and the universal abelian factorization of Barbieri-Viale–Prest (2018), developed by Terenzi (2024) for perverse Nori motives; Galindo–Rowell–Ruan (2026), Proposition 5.5, use Layers 1–3 in the converse direction of the localization conjecture for braided fusion categories. Rests on the three sources read.

Scope: mainstream mathematics — Freyd, Proc. Conf. Categorical Algebra, Springer 1966 (as cited); Barbieri-Viale–Prest, Rend. Sem. Mat. Univ. Padova 139 (2018), Numdam record; Barbieri-Viale–Huber–Prest, Pacific J. Math. 306 (2020), publisher's file; Terenzi (2024) and Galindo–Rowell–Ruan (2026) are arXiv preprints resting on these. No source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Freyd, *Representations in abelian categories* (1966), Theorem 4.1 and pp. 95–120: the proceedings volume is not openly readable; the theorem number and the pages agree with Terenzi's citation and bibliography.
- The published numbering of Barbieri-Viale–Prest (Rend. Sem. Mat. Univ. Padova 139): only arXiv:1604.00153v2 was read, and the README now cites that version for §§1.3–1.4.

## Source issues

- **Error** in Terenzi arXiv:2401.13583v1 at Proposition 1.10, proof, p. 9: the source says the extension of the second factorization descends to the quotient when its vanishing on an object implies vanishing of the extension of β; it should be the reverse implication, which holds because Φ is faithful and exact; affects the proof.
- **Misprint** in Terenzi arXiv:2401.13583v1 at Remark 2.3, p. 11: the source says the composite of two 1-morphisms ends at a representation written with indices 2, 1, 2; it should be the third representation `(C₃, E₃; R₃)`; affects nothing.
- **Misprint** in Terenzi arXiv:2401.13583v1 at Section 3.2, p. 21, the recalled definition of an adjunction: the source says the unit goes from the identity of `C₂` to `F₁∘F₂` and the counit from `F₂∘F₁`; it should be the unit `id → F₂∘F₁` on `C₁` and the counit `F₁∘F₂ → id` on `C₂`, as in its Definition 3.6; affects nothing.
- **Misprint** in Terenzi arXiv:2401.13583v1 at the References, entry [BVHP20], p. 40: the source says Pacific Journal of Mathematics volume 206; it should be volume 306 (2020); affects nothing.

## For the human reviewers

- Not tested: Freyd 1966, cited for Theorem 4.1 of §0.2, could not be read; the roadmap cites it through Terenzi's Theorem 1.2, which was read.
