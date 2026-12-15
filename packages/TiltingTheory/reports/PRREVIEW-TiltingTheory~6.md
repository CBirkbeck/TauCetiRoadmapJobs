# Review of TiltingTheory (pull request #6445 at 520e356)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 857 changed lines since `5cf7fbd`. Every added or changed section (T0.0a–T0.0d, T2.1, T3.0–T3.0e, T3.3–T3.7, the two new worked examples, the contracts and the 22 new Lean declarations) was computed through, the eight sampled targets and 31 further locators were read in the sources, and every supplier citation was opened on `main`; the mathematics holds, the five layers of the record keep their ids and items, and the file elaborates with 19 `sorry` warnings. One finding blocks: the two-sided realization of T3.0c uses a K-flat tensor criterion for one-sided DG modules that no cited supplier states (DerivedModuleAlgebra has it only over a commutative ring). There are two small corrections and two format notes, none blocking; the human reviewers are asked about the two 2026 preprints behind T3.0e and one unclassified host.

## R01 (P2) — The K-flat tensor criterion that T3.0c attributes to DerivedModuleAlgebra is stated there only for complexes over a commutative ring, so the bimodule realization rests on an input no supplier provides

An implementer of the converse in T3.0c (README line 251) must know that the ordinary tensor `X ⊗_B −` of the constructed bimodule complex computes the derived tensor of DGAInfinity §5.1, which is defined through semi-free resolutions. The text gets there by proving `U` and `X = U ⊗_C B` right K-flat, and the contract under "From DerivedModuleAlgebra" (line 473) says "T3.0c uses the K-flat tensor criterion and verifies it for the restricted semi-free resolution". The criterion needed is: a quasi-isomorphism between right DG modules over `C = (τ≤0 Γ)ᵒᵖ`, or over the noncommutative ring `B`, that are both K-flat stays a quasi-isomorphism after `− ⊗ N` for every left DG module `N`.

DerivedModuleAlgebra does not state this. Its §0.I.1, the only section of it that T3.0c's `*Needs:*` line cites, contains the K-injective replacement clause alone (`CochainComplex.exists_quasiIso_isKInjective`, `TauCeti.kInjectiveReplacement`); the K-flat laws are in its §0.2, which the README never cites and which says of itself "This construction covers arbitrary, possibly unbounded complexes over arbitrary commutative rings", with a bifunctor `D(R) ⥤ D(R) ⥤ D(R)`. DGAInfinity mentions homotopically flat replacements only over the commutative base (§§4.2, 6.5), and NoncommutativeFlatness has no K-flat statement. So the step is named in prose and owned nowhere.

The smallest repair is to make the criterion part of T3.0c: one sentence stating it for right DG modules over a DG algebra, with its route (resolve `N` semi-freely; a semi-free left module is K-flat, and the cone of the resolution is acyclic, so both tensor products are computed on the resolution), and the contract sentence changed to say that T3.0c proves it and that DerivedModuleAlgebra §0.2 has the commutative case. Alternatively add it as a new section at the end of Layer 5 of DGAInfinity and cite that section.

## C01 — The description omits the removal of fifteen Lean declarations and one sentence of it is contradicted by the head

"The suggested signatures elaborated with selected Mathlib imports" is not what the head has: `Suggested.lean` line 3 is `public import Mathlib`. The description also does not say that the revision removes fifteen declarations from `Suggested.lean` (the approximation and minimality predicates, the three finiteness predicates, `finiteAdd`, the two resolving conditions, `extRightOrthogonal`, `wakamatsu`, `rightRejective_iff_monicRightApproximations` and the two identity lemmas) because the pinned Tau Ceti now declares them, nor that the citation of StablePeriodicCurved §2.7 is dropped while GrothendieckEulerForms §0.5 and QuiverRepresentations §§0.1, 1.1, 4.1 are newly cited.

A sentence such as "Fifteen signatures that Tau Ceti now provides are removed from `Suggested.lean` and the README names the library declarations instead; the file imports all of Mathlib" would make the text match the change.

## C02 — `brennerButler_torsion` carries Artin hypotheses that the statement does not use and that its caller cannot supply by unification

The README states T3.6 for all modules over a ring and restricts to finite modules "under the hypotheses of T3.4", that is, both rings left Noetherian. The Lean statement adds `{R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]`, where `R` occurs in no explicit argument and not in the conclusion, so it can only be given by name. The statement holds without them: for `A = ℤ`, `T = ℤ` (classical tilting of projective dimension 0, and `ℤ` is not an Artin algebra) the two classes are all finitely generated modules and the zero modules, a torsion theory with sequence `0 → M → M → 0 → 0`; in general the trace of `T` in a finitely generated module over a left Noetherian ring is finitely generated. Dropping the four binders would state the theorem at the README's generality.

## N01 — Five reference entries cite an arXiv identifier without its version

[AI], [Ch], [HKM], [MPT] give no version (the numbering was checked here on 1009.3370v3, 2311.08044v1, math/0005172v1 and 1901.03168v1), and [AI] has no year. Naming the version read fixes the numbering for a later reader.

## N02 — Four lines of `Suggested.lean` exceed 100 characters

Lines 28, 229, 255 and 407.

## Verified sound

Previous review: the earlier report on this folder (of an earlier pull request, at `d2fba92`) was an acceptance with no finding, so there is nothing to carry; its small correction and format note were already repaired on `main`.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T0.0a Check: generation without self-orthogonality | `T = k[0] ⊕ k[1]` in `Perf(k)` | `Hom(T, T[1]) ⊇ Hom(k[1], k[1]) = k ≠ 0`; `thick(T) ∋ k[0]`, so generation holds | Check true, tests the first clause | none |
| T0.0b idempotent splitting route | `s ιₙ = ιₙ₊₁ e`, `r ιₙ = ιₙ(1−e) − Σ_{j<n} ιⱼ e` | `r(1−s)ιₙ = ιₙ(1−e) + ιₙ e = ιₙ`; `qιₙ = qιₙ₊₁e = qιₙ₊₁`; `v(qι₀) = e`, `(qι₀)v q = q` | holds | none |
| T0.0b Check | `A = k × k`, `P = Ae₁[0] ⊕ Ae₂[1]` | cross Homs `e₁Ae₂ = e₂Ae₁ = 0`; `End = k × k`; cohomology in degrees `0` and `−1` | true | none |
| T0.0c converse (cancellation) and `exists_short_coresolution_of_tiltingStalk` | lowest degree `p < 0`; highest `q > d`; `T = A`, `d = 0`; `T = 0` over `k` | `Hom(A[0], Cᵖ[−p]) = Ext^(−p)(A, Cᵖ) = 0`; `Hom(C^q[−q], A) = Ext^q = 0`; `d = 0` gives `A ∈ add A`; `T = 0`: both sides of `tiltingStalk_iff` false | holds | none |
| T1.1 Check (untouched, cited by the changed T1.1 text) | `X ∈ 𝒳`, `f = 1_X` | every `g : X′ → X` factors as `1_X ∘ g`; the two names are Tau Ceti's at the pin | true | none |
| T2.2 Check (untouched) | `A = k[ε]/(ε²)`, `T = A` | `Ext¹(k, A) = 0`, `Ext¹(k, k) = k ≠ 0`, so `k ∈ ⊥A`, `k ∉ ⊥(A^⊥)` | true | none |
| T2.1 `isClassicalTilting_iff_stalk` | zero ring; `A = k`, `T = k`; `T = 0` | zero ring: both true; `T = k`: both true; `T = 0`: no coresolution of `k` by zero objects, `thick(0) ≠ Perf(k)` | holds | none |
| T3.0a `rickard_iff`, `exists_equivalence_of_tiltingComplex`: conventions | `B`, `r_b(x) = xb` | `r_b ∘ r_c = r_{cb}`; Mathlib's `End` multiplies by composition `f * g = g ≫ f`, so `op b ↦ r_b` is a ring map `Bᵐᵒᵖ → End` | consistent with `B = Eᵒᵖ`; [K21, Theorem 9.2.4] read | none |
| T3.0b intrinsic test for perfect complexes | `G` with cohomology `≤ c`; `G = A[0]` | `D^{>s+c} ⊆ Vₛ(G)`, `Lₛ(G) ⊆ D^{≤s+c}`; `Lₛ(A[0]) = D^{≤s}`; degree-`m` homotopy equation splits `coker d^(m−1) → Q^(m+1)` | holds | none |
| T3.0b Check | dual numbers, simple `k` | resolution `⋯ → A → A → k` by `ε`; `Extⁱ(k, k) = k` for all `i ≥ 0`; `k ∉ thick(A)` | true | none |
| T3.0c converse | semi-free `U` over `A ⊗_R Cᵒᵖ`, acyclic `N` | quotients `(A ⊗_R C) ⊗_C N = A ⊗_R N`, acyclic for `A` flat | K-flatness holds; the criterion it feeds is unowned | R01 |
| T3.0d `factor_of_agreement_on_regular`, `IsPseudoIdentity` | `H₀ = G⁻¹F` with `H₀(B) ≅ B` compatibly with `End` | `Hⁿ` tested by `Hom(B, −[n])`, so `H₀` is t-exact and `≅ Id` on finitely presented modules; [CY, Prop. 3.7, Def. 3.8] are for any abelian category | holds over left Noetherian rings | none |
| T3.0e exactness reduction | `w g w = a w`, `φ = 1 − (1+a)⁻¹ g w` | `φ v = v`; `(1+a) w φ = (1+a)w − a w = w`; `(gw)² = a(gw)`, nilpotent | holds | none |
| T3.0e trace assertion, `N = 3` and `N = 7` | `𝔽₂`: `tr(z²) = tr(z)²`; weights `x = s⁸`, `t = s¹⁸` | `[x²]tr(z)² = c₁² = c₁`; `L² ∈ (s⁵⁶, s⁵⁴)`, `W² ` polynomial; degree `26 = 8 + 18` only, coefficient `[x]str(z)` | holds; agrees with [HXZ, Lemma 4.2], [JZ, Lemma 3.2] | none |
| T3.0e obstruction and `truncatedPolynomial_shift_twist` | `Dⱼ = cone(xʲ)[−1]`, `j = 1 … N−1`; `N = 3`, `7` | `xʲ(uⱼ − vⱼ) = 0`; `x((uⱼ−vⱼ) − (uⱼ₊₁−vⱼ₊₁)) = 0`; `u ≡ 1`, `(1+a)v ≡ 1 mod x^{N−1}`, so `x^{N−2} ≡ 0`: false. Lean exponent `n − 2 = 1`, `5` | holds; the `∃ c` instance is the one used in all three clauses | none |
| T3.4 `concentrationEquivalence` | `M ∈ 𝓔ᵢ` | `G(M[0]) ≅ Gᵢ(M)[−i]`, `F(Gᵢ(M)[0]) ≅ M[i]`, cohomology in degree `−i` only; `FᵢGᵢM = H⁰(M) = M` | holds; inverse degree `−i` as in Lean | none |
| Miyashita's theorem (T3.4), `concentrationClass_eq_miyashitaExtClass` | `Hʲ(G M) = Hom(B, GM[j]) = Hom(T, M[j])` | `= Extʲ_A(T, M)` for `j ≥ 0`, `0` for `j < 0`; `F(D^{≤0}) ⊆ D^{≤0}`, `F(D^{≥0}) ⊆ D^{≥−d}` | agrees with [MPT, Prop. 1.3] (MPT lines 150–156) | none |
| T3.5 torsion sequences, `torsionTheories_of_twoTerm` | triangle `G₀M[0] → GM → G₁M[−1]` under `F` | `F₁G₀M = 0`, `F₀G₁M = 0`; `0 → F₀G₀M → M → F₁G₁M → 0`; Lean `U = 𝓣₁` at degree `−1`, `V = 𝓣₀` | holds | none |
| Hoshino–Kato–Miyachi (T3.5) | `P = (P⁻¹ → P⁰)`, `M`, `N` | `G₀ = Hom(H⁰P, M)`; `G₁ = coker(P⁰* → P⁻¹*) ⊗ M = V ⊗_A M`; `F₁N = Hom(G(A)[1], N) = Hom_B(V, N)` | agrees with [HKM, Lemmas 3.1–3.2, 4.3, Theorem 4.4] (HKM lines 405–414, 569–594) | none |
| T3.5 Check | `A = k × k`, `P = Ae₁[0] ⊕ Ae₂[1]` | `G₀M = e₁M`, `G₁M = e₂M`; `𝓔₀ = {e₂M = 0}`, `𝓔₁ = {e₁M = 0}`; sequence `0 → e₁M → M → e₂M → 0` | true | none |
| T3.6 `brennerButler_torsion` | `1 → 2`, `T = P₁ ⊕ S₁`; `A = ℤ`, `T = ℤ` | `Ext¹(S₁, M) = coker(M₁ → M₂)`; `𝓔₀ = add T`, `𝓔₁ = add S₂`; over `ℤ`: classes (all, zero) | holds, also outside the Artin hypotheses | C02 |
| T3.7 `mem_tiltedHeart_iff` | `K` with `H⁻¹K ∈ 𝓔₁`, `H⁰K ∈ 𝓔₀`; `N ∈ ℬ` | `G(H⁻¹K[1]) = G₁(H⁻¹K)[0]`, `G(H⁰K[0]) = G₀(H⁰K)[0]`; `H⁻¹FN = F₁N ∈ 𝓔₁`, `H⁰FN = F₀N ∈ 𝓔₀` | holds; matches BridgelandStability §7.1 (`H⁰ ∈ T`, `H⁻¹ ∈ F`) | none |
| Worked example, length-two relation | `1 → 2 → 3`, `T = S₁ ⊕ P₁ ⊕ P₂` | `Hom(T, S₂) = Hom(P₂, S₂) = k`; `Ext¹(S₁, S₂) = k`, `Ext²(S₁, S₃) = k` | `S₂` in no class; agrees with [MPT, Example 1.4] | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| T0.0b | DerivedModuleAlgebra §1.E.0 | yes | yes | `IsPerfect` for every associative ring, closure under shifts, cones, retracts |
| T0.1, T1.1 | ArtinAlgebras §§0.2–0.5 | yes | yes | Krull–Schmidt, uniqueness, additive generators |
| T0.2 | GrothendieckEulerForms §3.1 | yes | yes | objects with finite resolutions |
| T0.3 | ArtinAlgebras §§2.2–2.3, 7.2 | yes | yes | duality, Artin algebras, global dimension |
| T1.2 | ArtinAlgebras §§1.5, 2.3; GrothendieckEulerForms §3.2 | yes | yes | projective covers; `ExactStructure.IsResolving` |
| T1.4 | ArtinAlgebras §§3.1, 3.3, 4.3; GrothendieckEulerForms §0.5 | yes | yes | induced exact structure on an extension-closed subcategory |
| T2.1 | ArtinAlgebras §§2.2–2.3 | yes | yes | |
| T3.0 | DGAInfinity §§5.1, 5.5, 6.4 | yes | yes | degree-zero comparison is the Check of §5.1; compact objects; compact generator |
| T3.0a | DGAInfinity §§1.3–1.4, 5.1, 5.4–5.5, 6.1, 6.4 | yes | yes | derived extension along a quasi-isomorphism is an equivalence (§5.1) |
| T3.0c | DGAInfinity §§1.3, 5.1, 6.3 | yes | yes | invertible Morita bimodules |
| T3.0c | DerivedModuleAlgebra §0.I.1 | yes | partly | K-injective replacements yes; the K-flat criterion no (R01) |
| T3.0d | DGAInfinity §§1.3, 5.1, 6.1 | yes | yes | |
| T3.1 | NoncommutativeFlatness §0.7; DGAInfinity §§1.3, 5.1; DerivedModuleAlgebra §0.I.1 | yes | yes | unchanged uses |
| T3.2 | ArtinAlgebras §7.1 | yes | yes | |
| T3.3 | DGAInfinity §5.1; DerivedModuleAlgebra §0.I.1 | yes | yes | K-injective target |
| T3.4 | NoncommutativeFlatness §§0.7, 1.1–1.3 | yes | yes | `BalancedTor` with outer actions, long exact sequences, balance |
| T3.5, T3.6 | NoncommutativeFlatness §0.7 | yes | yes | |
| T3.7 | EtaleDualityAndPerverseSheaves §2.3; BridgelandStability §7.1 | yes | yes | tilt `t⁺`; `A♯ = heart(t⁺)[1]` with `H⁰ ∈ T`, `H⁻¹ ∈ F` |
| T4.2 | ArtinAlgebras §0.6; StablePeriodicCurved §§0.1–0.2 | yes | yes | |
| Worked examples | QuiverRepresentations §§0.1, 1.1, 4.1 | yes | yes | |

- Source locators checked against the text: 39. MPT Definition 1.1, Propositions 1.2–1.3, Example 1.4 (MPT lines 81–172); HKM Lemmas 3.1–3.2, Corollary 3.6, Lemmas 4.1–4.3, Theorem 4.4 (HKM lines 405–594); HXZ Proposition 4.1, Lemmas 4.2–4.3, Theorem 4.4, Example 4.6 (HXZ lines 867–1162); JZ Theorem 1.2, Lemmas 2.1–2.3, 3.1–3.2, 3.5, Proposition 3.6 (JZ lines 52–67, 144–373); CY Proposition 3.7, Definition 3.8, Proposition 5.8, Lemma 5.9 (CY lines 481–498, 867–896); Ch Definition 6.1, Theorems 8.4, 8.5, 9.5 (Ch lines 898, 1301, 1357, 1529); AI Definition 2.1, Example 2.2(a); K21 Example 9.1.19, Proposition 9.1.20, Theorem 9.2.4, Lemma 9.2.6, Propositions 9.2.10, 9.2.13 (K21 lines 11981–12254); Ke06 Theorems 3.4, 3.8, 3.12 (arXiv math/0601185v5); Ke94 §§6.3, 9.1, 9.2 by heading (OCR); KeT §6.1 (KeT lines 842–870, OCR).
- Library declarations opened at the pin: 21, among them `ObjectProperty.triangEnvelope` and `IsClassicalTriangulatedGenerator` (`Mathlib/CategoryTheory/Triangulated/Generators.lean`; the envelope closes under retracts), `hasFiniteResolutionOfLength` (`Mathlib/CategoryTheory/ObjectProperty/HasFiniteResolution/Basic.lean`), `Abelian.TorsionTheory` (a `Prop` structure of two orthogonality equalities), `TauCeti.DerivedDeRham.IsPerfect` (bounded, finite projective terms), `TauCeti.additiveClosure`, `ObjectProperty.IsARResolving`, `ObjectProperty.wakamatsu`, `ObjectProperty.isRightRejective_iff_forall_exists_isRightApproximation_and_mono`, `isRightApproximation_id`, `FGModuleCat.extLinearEquiv`, `derivedModuleCatPreadditiveCoyonedaRingIso`.
- The record: the five layers of the README at `5cf7fbd` keep their ids; Layers 0 and 3 gain a wider title with every item T0.1–T0.3, T3.1–T3.3 kept under its id with its statement; the items whose signatures left `Suggested.lean` name the Tau Ceti declarations that realise them; StratifiedAlgebras' citations of T2, T1.4, T3.1, T3.3 still resolve.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else. The elaborated type of every declaration was compared with its README statement; the binders reported as possibly dropped are all present where the type needs them (the instances are implicit in the printed types), except `[IsNoetherianRing A]` on `miyashitaExtClass`, which its body does not need. With all terms printed, the shift structure `c` of `truncatedPolynomial_shift_twist` is the instance in `IsTriangulated`, in `commShiftIso` and in `NatTrans.CommShift`.
- One-tactic probe: none of the 19 sorried theorems closes by `rfl`, `simp`, `infer_instance` or a constructor followed by `simp`.
- Dependency check output: `depcheck: 32 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every cited roadmap is on `main`. Automatic checks: all passed on this head. The one Lean name reported as found in no library, `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`, is the target that NoncommutativeFlatness' `Suggested.lean` declares, as the README says (untouched text).
- Downstream use: the tilting equivalence consumed by StratifiedAlgebras and by the open RealizationAndSimpleMindedCollections (T3.3), 4 clauses: classical tilting `T` → T2.1 `IsClassicalTilting`; `B = End_A(T)ᵒᵖ` Noetherian → `isNoetherianRing_opEnd`; triangle equivalence of bounded categories → T3.0a–T3.0b, `boundedTiltingEquivalence`; image of `B[0]` is `T[0]` → the same declaration. Changes outside the folder: none.
- Overlap check: read RealizationAndSimpleMindedCollections, LocalizationOfDGCategories, StratifiedAlgebras, ArtinAlgebras, NoncommutativeFlatness, DGAInfinity, BridgelandStability; torsion tilts stay with EtaleDualityAndPerverseSheaves §2.3 and BridgelandStability §7.1 (cited); DG Morita theory with DGAInfinity (cited); the classical-generator form of Keller's theorem over a field is §3.1 of the open RealizationAndSimpleMindedCollections, while T3.0a's recognition statement is its specialization to a tilting object with an ordinary endomorphism ring, owned here; nothing else shared.

Source independence: changed passages only; 9 passages compared with 8 sources (AI, K21, CY, Ch, HXZ, JZ, HKM, MPT), none shared; largest share K21, 9 of about 51 locators, read in the author's text; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 states Rickard's derived Morita theorem (1989) and Miyashita's equivalences (1986), the Chen–Ye (2016) and Chen (2023) pseudo-identity factorizations, and the negative answers to Rickard's 1991 question by Hu–Xi–Zhang and Jinbi Zhang (arXiv 2026); Layer 2 is Auslander–Reiten (1991). Rests on the README's references and the texts read.

## Not verifiable

- [AH] Definition 3.2 and Remark 3.3 (T0.0c): the host of the symposium text is in no licence class of the sources service; the criterion itself was checked by computation.
- [KeT] §6.1 and [Ke94] §§6.3, 9.1–9.2: both are image scans on the author's page, read through OCR; the statement of [KeT] §6.1 (flat algebras, one-sided complex against bimodule complex) was read (KeT lines 842–870), its printed pages 20–21 could not be confirmed, and [Ke94] was read by its section headings only.
- [Ri] Theorem 6.4 and [Ri91] Corollary 3.5: publisher pages; the statements are quoted with these numbers by K21 (Theorem 9.2.4) and by HXZ, JZ and CY.
- [Miy86] Theorem 1.16 and [BB]: publisher pages; MPT Propositions 1.2–1.3 attribute the statements to them with these locators.
- [HRS] Chapter I, Proposition 2.1: not readable; BridgelandStability §7.1 cites the same locator for the same statement.
- [AR], [AS], [Bass], [W94], [Ha88], [CPS86]: untouched citations, as in the earlier reviews.

## Source issues

- **Misprint** in MPT at Section 1, the displayed definitions before Proposition 1.2, printed p. 4: the source places the class of modules killed by `Hom_A(T, −)` in `B-Mod` and the class killed by `Tor₁ᴮ(T, −)` in `A-Mod`; it should be `A-Mod` and `B-Mod` respectively; affects nothing.
- **Misprint** in MPT at Definition 1.5, printed p. 6: the costatic condition is written with `Ext` over `B` and `Tor` over `A`; it should be `Extⁱ_A(T, Torⱼᴮ(T, N))`; affects nothing.

## For the human reviewers

- **Scope.** The headline T3.0e rests on two arXiv preprints of August and September 2026, [HXZ] (2608.09062v2) and [JZ] (2608.15031v1), not yet refereed; HXZ's acknowledgements say an AI system suggested the condition of its Lemma 4.3. The README's own obstruction computation was rechecked here.
- **Licence.** [AH] is linked on `www.mathsoc.jp` (README line 490), a host the sources service does not classify; the text was not read.
- **Not tested.** [Ke94] (T3.0c) was not compared for wording: the author's copy is an image scan, read through OCR by its headings only.
