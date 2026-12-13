# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at d3fe092)

**Verdict:** needs changes

**Summary.** Needs changes: two findings, neither about the truth of a stated result. The stated mathematics (the convention adapter, the lifts, `N | n | 12N`, rationality, the signed-permutation law and the formula for `G_σ`) agrees with the cited sources and with the instances computed below, and all three findings of the previous review are repaired. What blocks: the Galois theorem, half of the roadmap's title, is statable at the pins and is not in `Suggested.lean`; and the level/order comparison for normal congruence subgroups ([DLN] Lemma A.1), which Layer 2 plans to prove and the Lean file states with `sorry`, is already in the pinned Tau Ceti. There are four small corrections and two format notes; a licence question and one untested source are left for a human.

## R01 (P2) — The Galois theorem of Layer 4 is statable at the pins and is absent from `Suggested.lean`

The Lean file is the roadmap's acceptance test, and the roadmap is named for two theorems. The file states the congruence one and the rationality one; for the third its docstring says "The complete Galois headline has not yet been prototyped here", after saying of the same carriers "These are standard field carriers at the pins, not absent APIs". A headline that is statable and absent leaves the finished roadmap untested on [DLN] Theorem II(iii), which is what ModularDataClassificationCertificates §2.1 takes as a hypothesis.

It is statable with what the file already defines. The following, appended inside the `Categorical` section of a copy of the file with the same six hypotheses as `categorical_lift_cyclotomic_entries` (abbreviated here as `…`), elaborates at the pins with `sorry` as its only warning:

```lean
theorem categorical_lift_galois … (ζ : k)
    (hζ : IsPrimitiveRoot ζ (orderOf (ρ ModularGroup.T)))
    (R : SL(2, ℤ) → Matrix (SimpleClasses C) (SimpleClasses C)
      (IntermediateField.adjoin ℚ ({ζ} : Set k)))
    (hR : ∀ γ, (R γ).map (algebraMap _ k) = (ρ γ : Matrix _ _ k))
    (σ : IntermediateField.adjoin ℚ ({ζ} : Set k) ≃ₐ[ℚ]
      IntermediateField.adjoin ℚ ({ζ} : Set k)) :
    ∃ (π : Equiv.Perm (SimpleClasses C)) (ε : SimpleClasses C → ℤˣ),
      let G : Matrix (SimpleClasses C) (SimpleClasses C)
          (IntermediateField.adjoin ℚ ({ζ} : Set k)) := fun i j =>
        if π i = j then ((ε i : ℤ) : IntermediateField.adjoin ℚ ({ζ} : Set k)) else 0
      (R ModularGroup.S).map σ = G * R ModularGroup.S ∧
        ∀ γ, (R γ).map (fun x => σ (σ x)) = G * R γ * G⁻¹ := by
  sorry
```

It uses the automorphisms of the embedded field `ℚ(ζ_n)` only, as the docstring requires, and no automorphism of `k`. The smallest change: state the theorem (in this form or the author's own), and replace the "not yet prototyped" paragraph of the docstring by the statement's description. The formula of Theorem II(iv) for `G_(σ_a)` is statable in the same way and may be added to it or named in the docstring.

## R02 (P2) — The level/order comparison of [DLN] Lemma A.1 is already in the pinned Tau Ceti, so Layer 2 plans it again and `level_eq_translation_order` asks an implementer for nothing new

Layer 2 says "prove the level/order comparison of [DLN] Lemma A.1 for normal congruence subgroups, consuming the prime-in-progression theorem in its nonzero lower-left-entry case and treating triangular matrices separately", and the Lean file states it as its first target. An implementer would redo, through Dirichlet's theorem, an argument the library has.

The pinned Tau Ceti has, in `TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.lean`, `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem`: a normal subgroup of `SL(2, ℤ)` that contains `T ^ N` and some `Γ(ν)` with `ν ≠ 0` contains `Γ(N)`; and beside it `CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_iff_strictLevel_dvd` (a congruence subgroup contains `Γ(N)` exactly when its strict level divides `N`) with `Subgroup.strictLevel_dvd_iff_of_normal` in `StrictLevel.lean`. I proved `level_eq_translation_order`, with its signature unchanged, in nine lines from the first of these and Mathlib's `ModularGroup_T_pow_mem_Gamma`: with `d` the order of `T` modulo `H`, `T ^ m ∈ Γ(m) ≤ H` gives `d ∣ m`, the lemma gives `Γ(d) ≤ H`, and minimality gives `m ≤ d`. The file elaborates with no error and no `sorry`. (The previous round of review asked for this statement to be added and did not see the library lemma.)

The smallest change: in Layer 2 replace the sentence quoted above by a citation of `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem` for Lemma A.1, list that file under "From Mathlib and Tau Ceti", drop the primes-in-progressions item from the needs line of Layer 2 unless another step uses it, and take `level_eq_translation_order` out of `Suggested.lean` (the application `n = ord(ρ(t))` stays inside `categorical_lift_exact_level`).

## C01 — Two sentences say the Lean file has not been elaborated; it elaborates

The module docstring says "The source-level proposal has not been elaborated or compiled", and the description says "The Lean targets are SOURCE_UNRUN until a matching elaboration receipt is available" two sentences after reporting a passed build of the same head. At this head the file elaborates against the pins with four `sorry` warnings and nothing else. Both sentences describe an earlier state; delete the one in the docstring (it is also a note about process, which a docstring does not carry) and correct the one in the description to "the Lean file elaborates with `sorry` as its only warning".

## C02 — Both categorical theorems carry `[EssentiallySmall.{w} C]`, which nothing in their statements uses

The elaborated types of `objectDim`, `sMatrixDLN`, `thetaMatrix` and `IsUniformFSExponent` do not mention the instance, `SimpleClasses C` is formed without it, and finiteness of the simple classes is the separate hypothesis `[Fintype (SimpleClasses C)]`. The two theorems still receive it from the `variable` line, with a universe `w` that occurs nowhere else, so a user must supply an instance at an arbitrary universe to apply them. Remove it from the `variable` line together with `w`, or say which later step needs it.

## C03 — The supplier contracts say ModularRepresentationCertificates is "consumed", and no layer consumes it

Under "From Mathlib and Tau Ceti": "ModularRepresentationCertificates §§1.1–1.2 and 4.1–4.2 use ℂ and are consumed only in that specialization". No needs line names that roadmap, and Layer 5 names it as the roadmap the results are exported to. A reader cannot tell whether it is a supplier or a consumer. Since the presentation and reduction carriers now come from `SpecialLinearPresentation.lean` and `CongruenceSubgroup.Gamma`, say that those sections are where the complex specialization of Layer 5 is used downstream, not something consumed here.

## C04 — §0.3 asks for the modularity of the centre over general `k`, and none of the four cited places in [Müger] is that statement

§0.3 says "Prove here … the needed general-k center modularity" and cites "[Müger] Theorem 3.16, Corollary 5.6, Theorem 7.10 and Proposition 8.1". In the arXiv version (math/0111205v1) these are: the centre is semisimple and spherical; a bound on the number of its simple objects; `Z(C) ≃ C ⊠ C̃` for modular `C`; the two-sided adjoint of the forgetful functor. The statement that the centre of a spherical semisimple category with `dim C ≠ 0` over an algebraically closed field is modular, with Gauss sums `dim C`, is Theorem 1.2 there. Add that locator (checked in the arXiv version only; the README cites the journal version).

## N01 — The identities displayed in §0.1 are (1-3) and (1-4), not (1-6)

§0.1 gives "equation (1-6)" as the source of its three displayed identities. In the arXiv version (v7) those are (1.3) and (1.4), and (1.6) is the projective representation `β_D`. Cite all three.

## N02 — The opening summary states no theorem

The `**Summary.**` paragraph names the three results as topics. A reader who stops there does not learn that the theorem is: for every ordinary lift `ρ` of the projective action, `ker ρ` has exact level `n = ord(ρ(t))` with `N | n | 12N`, entries in `ℚ(ζ_n)`, and `σ²(ρ(γ)) = G_σ ρ(γ) G_σ⁻¹` with `G_σ` a signed permutation matrix. One sentence each would do.

## Questions for the author

- Were the printed pages 2128–2129 and 2131–2134 and the hyphenated equation numbers of [DLN] read from the journal's copy? I could read only arXiv v7, where the theorem and equation numbers agree up to the hyphen; the publisher's host is one I may not classify.
- Layer 2 owns "the specialized multiplier computation" and cites [Beyl] Theorem 3.9 and Corollary 3.10 "as cited by [DLN]". Is the intention to formalise Beyl's computation of `H²(SL₂(ℤ/L), kˣ)` from his paper, which neither of us has read? If so, the plan for that step has no checked source.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 `S_D = C S`, `Θ = T⁻¹`, `(S_D Θ)³ = p⁺ S_D²` (sample) | derived from supplier's `(ST)³ = τ⁻S²`, `S² = D E`; semion | invert: `(ΘCS)³ = D²/τ⁻·C = Dτ⁺C`; `p⁺S_D² = τ⁺DC`; semion `(SΘ)³ = (2+2i)I = p⁺·2I` | holds; [DLN] (1.3)–(1.4), DLN line 305–310 | N01 |
| 0.1 `β_D = β_B ∘ ι`, `ι = conj by diag(1,−1)` | `j s j⁻¹`, `j t j⁻¹` | `[[0,1],[−1,0]] = s⁻¹`, `[[1,−1],[0,1]] = t⁻¹`; `β_B(s⁻¹) = [S⁻¹] = [CS]` | holds | none |
| 0.1 diagonal word fixed by `ι` mod `n` | `t^a s t^b s t^a s⁻¹`, `ab ≡ 1` | product `= diag(a, b)` mod `n`; diagonal matrices commute with `diag(1,−1)` | holds | none |
| 0.2 lifts `ρ_ζ`, `ρ_ζ,x`; coverage (sample) | relations; abelianisation | `ρ_ζ(s)² = ζ⁶p⁻/p⁺·C = C`; `(st)³ = C`; twisted: `s² = x⁻⁶C = x⁶C`; `a⁴=1, (ab)³=a² ⇒ a = b⁻³, b¹² = 1` | holds; DLN lines 278–287, 327–340 | none |
| 0.2 anomaly-free lift | `p⁺ = p⁻` | `ζ = 1`, `(p⁺)² = p⁺p⁻ = dim A`; DLN (1.8) line 340 | holds | none |
| 0.3 power laws of `E_(m,l)`, period (sample) | `m = 0` excluded; `θ_X^N = 1` | NS10 Lemma 2.5 (line 511): `kl ≥ 0` or `m ≠ 0`; Lemma 2.7 (line 561): `E_(m,mN) = id` | holds as restricted | none |
| 0.3 `FSexp(C) = ord θ_Z(C)`, `Q_N`-rationality | — | NS07 Thm 5.5 (line 643), 7.7 (1039), Cor 7.8 (1055) over ℂ; NS10 lines 1201–1214 extend; Prop 5.7 line 1215 | holds; README says ℂ | C04 |
| Conventions: uniform exponent | `Vec`; `n = 1` | `ν₁(V) = dim Hom(1,V) = d(V)` for all `V` only in `Vec`: `N = 1`; NS10 line 1196–1200 | definition is the source's | none |
| Layer 1: exact level `N`; `N = 2` branch | rank 1; normal closure of `t²` | rank 1: kernel `SL₂(ℤ)`, level 1; `⟨s,t∣s⁴,(st)³=s²,t²⟩`: central ext. of `S₃`, order 12 impossible (Dic₃, D₆ fail) so `−I` in closure | holds; NS10 Thm 6.8 line 1435, Lemma 6.4 line 1352 | none |
| Layer 1: bridge of Lemma 6.6 | carrier | NS10 line 1411: representation written on `K_k(Z(C))`, `C` undeclared; proof uses `K_k(A)` | README's correction right | source issue |
| Layer 2 `L ∣ m ∣ 12L` (`ordinary_lift_congruence_level`) | `r = 1`, `L = 1`; semion; encoding of "exact level" | characters: level = `ord χ(t) ∣ 12`; semion `4 ∣ 24 ∣ 48`; `Γ(M)Γ(L) = Γ(gcd)` so `Γ(M) ≤ ker ⇔ L ∣ M` | holds; DLN Thm 2.3 line 480 | none |
| Layer 2 Lemma A.1 (`level_eq_translation_order`) | `H = SL₂(ℤ)`; `H = SL₂(ℤ)′`; proof from pin | orders 1 and 12 = levels; nine-line proof from `Gamma_le_of_normal_of_T_pow_mem` elaborates | true, already in the library | R02 |
| Headline (i) `categorical_lift_exact_level` | `Vec`; semion `ζ = e^{2πi/24}` | `Vec`: any character, `1 ∣ n ∣ 12`; semion `t = diag(ζ⁻¹, iζ⁻¹)`, `n = 24`, `N = 4` | holds; DLN Thm II(i) line 128 | C02 |
| Headline (i): twist convention of the Lean definitions | pinned `balancedOfBraidedPivotal` | `θ_{X⊗Y} = (θ_X⊗θ_Y) ≫ β ≫ β` (forward twist); with `S_D`, inverse twist would give `(S_DΘ⁻¹)³ ∝ I ≠ C` | hypotheses satisfiable; conventions match | none |
| Headline (ii) `categorical_lift_cyclotomic_entries` | semion | `s = S_D/√2`, `√2 = ζ₈ + ζ₈⁻¹ ∈ ℚ(ζ₂₄)`; `t` entries 24th roots | holds; NS10 Thm 7.1 line 1593 | none |
| Headline (iii)–(iv), Layer 4 | semion, `a = 5`, `b = 5` | `σ₅(√2) = −√2`, `G = −I`; `σ²(t) = t²⁵ = t = GtG⁻¹`; DLN Thm II lines 131–137 | holds; absent from Lean | R01 |
| Layer 4: unnormalised law tied to anomaly⁴ = 1 | semion; Fibonacci | semion anomaly `(1+i)/(1−i) = i`; DLN Prop 4.7(iii) line 1227: `(p⁺/p⁻)⁴ = 1`; Ex. 4.6 line 1146 | README sentence true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | BraidedFusionAndModularData §3.3 | yes (added by this pull request) | yes: symmetry, characters, `S² = DE`, Verlinde, `τ⁺τ⁻ = D`, `(ST)³ = τ⁻S²` over `k` | inverse-twist convention, adapted in 0.1 |
| 0.1 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, main | yes: scalar traces, nonvanishing, ribbon | — |
| 0.3 | PivotalSpherical §§11.1–11.5 | yes, main | yes: induction adjunction, finite semisimple centre, ribbon centre | — |
| 0.3 | BraidedFusionAndModularData §§0.2, 1.2 | yes, main | yes: central functor, pivot-free factorizability | unchanged at the open revision of that roadmap |
| Layer 2 | RepresentationTheory/InductionRestriction §7.2 | yes, main | yes: factor sets, class, vanishing criterion, class of a map to `PGL` | — |
| Layer 2 | CohomologyOfGroups §6.4 | yes, main | yes: inflation (Mathlib's `groupCohomology.infNatTrans`, as its conventions fix) | — |
| Layer 4 | BraidedFusionAndModularData §3.3 | yes | yes: exhaustive characters and Verlinde eigenvalues | — |
| Layer 5 | ModularDataClassificationCertificates §2.1 | yes, main | yes: twelve lifts; Galois clauses are hypotheses there | downstream |
| supplier contracts | ModularRepresentationCertificates §§1.1–1.2, 4.1–4.2 | yes, main | over ℂ; used by no layer | C03 |

- Source locators checked against the text: 31 (DLN arXiv v7: Theorem II(i)–(iv), §§1.2–1.3, (1.2)–(1.8), Theorems 2.1, 2.3, Lemma 2.2, Lemma A.1, Lemma 4.2, Example 4.6, Proposition 4.7; NS10 arXiv v3: Definition 2.1, Lemmas 2.5, 2.7, 6.4, 6.6, Theorems 5.4, 6.7, 6.8, 7.1, Corollary 5.6, Proposition 5.7, the paragraph between them; NS07 arXiv v3: Theorems 5.5, 7.7; NSa v2: Theorem 5.1; ENO v11: Proposition 2.9, Remark 3.1; Müger arXiv v1: Theorems 1.2, 3.16, 7.10, Corollary 5.6, Proposition 8.1; SZ v2: §1.3 theorem).
- Library declarations opened at the pin: `TauCeti.frobeniusSchurIndicator` (`TauCeti/CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Basic.lean`), `TauCeti.balancedOfBraidedPivotal` (`.../Pivotal/Balanced.lean`), `TauCeti.IsFiniteSemisimpleCategory`, `slPresentation`/`slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem` and neighbours (`.../CongruenceSubgroups/Wohlfahrt.lean`), `Subgroup.strictLevel` (`.../StrictLevel.lean`), `TauCeti.IsProjectiveRep.exists_monoidHom_of_cohomologyClass_eq_zero` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/SchurMultiplier.lean`), Mathlib `ModularGroup.S`, `ModularGroup.T`, `Matrix.ProjGenLinGroup`.
- Cross-roadmap citations resolved: 9 rows above; none missing.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings and nothing else. The eight elaborated types were compared with the README: no needed binder is lost (the four definitions keep exactly what their bodies use); the two categorical theorems carry one unused instance (C02).
- One-tactic probe: `level_eq_translation_order` does not close by `simp`, `rfl`, `infer_instance`, `simp_all` or `omega`, and does close in nine lines from the pinned lemma (R02). The other three theorems were judged by reading: each needs Layers 1–3. The four definitions are those the headlines need. No padding otherwise.
- Previous findings: R01 (no Lean file) repaired except for the Galois statement (now R01); R02 repaired ("Consume RepresentationTheory/InductionRestriction §7.2 for normalized factor sets, the class of a projective action and its vanishing/linearization criterion"); R03 repaired (BraidedFusionAndModularData §3.3, cited from 0.1 and Layer 4); C01–C05 and N01 repaired; N02 repaired in the README, not in the Lean docstring (C01).
- Downstream use: [DLN] Theorem II(i) (README summary, Layer 2), 6 clauses: `k` → Mathlib `IsAlgClosed`, `CharZero`; modular `A` with `S_D`, `Θ` → §0.1, BraidedFusionAndModularData §3.3, PivotalSpherical §§2.1, 10.1; `N` → Conventions, §0.3, `TauCeti.frobeniusSchurIndicator`; `ρ` a lift of `β_D` → Conventions, §0.2; exact level `n = ord ρ(t)` → Layer 2, Mathlib `CongruenceSubgroup.Gamma`, Tau Ceti `Gamma_le_of_normal_of_T_pow_mem`; `N ∣ n ∣ 12N` → Layers 1–2. In Lean: `categorical_lift_exact_level`.
- Downstream use: [DLN] Theorem II(iii)–(iv) (Layer 4; hypotheses of ModularDataClassificationCertificates §2.1), 5 clauses: `K_n ⊂ k` → Layer 3, Mathlib `IntermediateField.adjoin`; entries in `K_n` → Layer 3, `categorical_lift_cyclotomic_entries`; `G_σ` signed permutation → Layer 4 with BraidedFusionAndModularData §3.3; `σ²(ρ(γ)) = G_σρ(γ)G_σ⁻¹` → Layer 4; formula for `G_(σ_a)` → Layer 4. In Lean: absent though statable (R01); the probe statement needed no hypothesis beyond the README's.

Overlap check: read BraidedFusionAndModularData (main, this head, and the headings of its open revision), QuantumGroupModularData, QuasiHopfAlgebrasAndTwists, ModularDataClassificationCertificates and ModularRepresentationCertificates on main; ConcreteFusionCategories, TensorGroupActionsAndEquivariantization and HopfBraidingAndDoubles only through the search over open heads (their checkouts were not among the files given), which finds no statement of the exponent, the level theorem or the Galois law in them. The congruence and Galois theorem: this roadmap (the others cite [DLN] Theorem II or take it as hypothesis). General-field modular identities: BraidedFusionAndModularData §3.3. Class of a projective representation: RepresentationTheory/InductionRestriction §7.2. Level of a normal congruence subgroup: Tau Ceti (R02).

Source independence: 31 passages compared with 7 sources, none shared beyond formulas and standard names; largest share DLN, about 25 of 53 locators; contents compared with DLN (§1 preliminaries, §2 rationality and kernels, §3 vertex operator algebras, §4 Galois symmetry, §5 quantum doubles, §6 anomaly, appendix): independent. Layer 0 draws on DLN §1 and NS10 §§2, 5; Layers 1 and 3 on NS10 §§6–7; Layer 2 merges DLN §2 with its appendix; Layer 4 merges §§4–5; §§3 and 6 are unused; the order is forced by §0.3 → Layer 1 → Layer 2 and Layers 0–3 → Layer 4. The published DLN and Beyl's paper could not be read.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008); on main, QuantumGroupModularData and QuasiHopfAlgebrasAndTwists apply it and ModularDataClassificationCertificates §2.1 assumes its conclusions for low-rank classification. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages and hyphenated equation numbers of [DLN]: the publisher's copy linked in the README is on a host that could not be classified; arXiv v7 was read.
- [Beyl] Theorem 3.9, Corollary 3.10 and Lemma 1.13: paywalled; known only through [DLN]'s citations, as the README says.
- The journal numbering of [NS10], [NS07] and [Müger]: the arXiv versions were read, and the numbers the README cites exist there with the cited content.

## Source issues

- **Misprint** in NS10 at Lemma 6.6 (arXiv v3; printed page not read): the source says the representation `ρ_A^(λ,ζ)` acts on the Grothendieck algebra of `Z(C)`, with no `C` declared; it should be the Grothendieck algebra `K_k(A)` of `A` itself, as its proof and Theorem 6.8 use; affects nothing.

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] on msp.org (`TauCetiRoadmap/ModularCategoryCongruenceAndGalois/README.md`, References); that host could not be classified, so locators were checked against arXiv:1201.6644v7.
- **Not tested.** The published version of [DLN], the source with about 25 of 53 locators: wording and contents were compared with the arXiv version only. [Beyl], the source of the multiplier computation Layer 2 owns, was not read by the author or by this review.
