# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at 1664d81)

**Verdict:** accepted

**Summary.** No blocking defect. The sampled locators, the three headline routes and the two supplier additions (AutomorphicLFunctionsAndLocalFactors §AL.4.1.3, ReductiveGroups §9D.10) were checked against the sources and the cited sections, and they hold. What remains is small: §9D.10 collides with the §9D.10 that #3027 adds, two passages of the pull-request description are wrong, the page numbers are those of the arXiv versions but the references do not say so, and two locators are incomplete. The README already corrects two errors in its sources; they are recorded under Source issues.

## C01 — ReductiveGroups §9D.10 collides with the §9D.10 added by #3027

This pull request and #3027 both add a section numbered §9D.10 to `TauCetiRoadmap/ReductiveGroups/README.md` (here "Inner twists over an arbitrary field", placed after §9D.9 and before the Examples). The second to merge renumbers its addition and its citations. If this pull request merges second, the change is: the heading becomes the next free number, and so do the nine citations of §9D.10 in `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/README.md` (lines 232, 236, 245, 278, 282, 449, 545, 1189 and 1268).

## C02 — The merge-order block of the description misstates the dependence on #3027

The description says: "It cites roadmaps on main by the numbering of open pull requests that revise them, which must merge first: #3027". The README cites no id that depends on #3027. The ReductiveGroups sections it cites (§§3.1, 3.3, 3.5, 4.1, 4.3, 7.1–7.3, 9B.6, 9D.1) are all on main. §9D.10 is added by this pull request, and no open pull request drops a cited id. The only link to #3027 is the id collision of C01. Smallest change: replace the sentence with one saying that #3027 also adds a ReductiveGroups §9D.10 and that whichever merges second renumbers its addition.

## C03 — The validation paragraph of the description describes a Lean file the head does not have

The description says "the targeted Lake build succeeds with `sorry` as the only warning" and "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". At the head, `Suggested.lean` declares nothing: its namespace is empty, and its docstring says that no headline theorem can be stated at the pins. It elaborates with no warning at all. Smallest change: say that `Suggested.lean` declares nothing, explains why in its docstring, and elaborates without warnings.

## C04 — The page numbers are those of the arXiv versions, but the references do not say so

The References (lines 1367–1390) list both a journal version and an arXiv version for Kaletha's *Rigid inner forms*, Kaletha's *Rigid inner forms vs isocrystals*, Gan–Gross–Prasad, Mok and Hansen–Kaletha–Weinstein. Only the Gross–Reeder entry says which pagination is cited. The cited pages are the arXiv ones. For example, Kaletha's Corollary 5.4 is on p. 34 of arXiv v5, while the Annals article runs from p. 559 to p. 632. Likewise, Mok's (2.2.9) and Theorem 2.5.4 are on pp. 14 and 36 of arXiv v5. The source line of the new §AL.4.1.3 (`TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, line 2132) has the same problem: it cites "Mem. Amer. Math. Soc. 235 (2015), §2.5, … pp. 35–36" with these arXiv pages. Smallest change: add "page numbers are those of the arXiv version" to each of these five entries, as the Gross–Reeder entry does, and cite Mok in §AL.4.1.3 as arXiv 1206.0882v5.

## C05 — §4.1 gives no locator for the group π₀(S_φ) of pure inner twists

Line 781 cites "Kaletha, *Rigid inner forms*, (1.1), p. 1, p. 2, and §5.4, p. 41" for the four groups. In Kaletha, (1.1) on p. 1 is the group S̄_φ = π₀(S_φ/Z(Ĝ)^Γ), and p. 2 introduces pure inner twists. The group π₀(S_φ) of (b) first appears in diagram (1.2) on p. 3, which §5.3 already cites. Smallest change: add "(1.2), p. 3" to the locator at line 781.

## C06 — §7.2 gives no locator for Mok's definition of Ψ₂

Line 1079 supports "The discrete parameters `Ψ₂(G)` are the elliptic ones in `Ψ(G)`" with "Mok, Definitions 2.4.3 and 2.4.5, pp. 23–24". Those two definitions define the L-homomorphism ψ̃ and the set Ψ(U, ξ_χκ). Mok defines Ψ₂ (the parameters whose ψ^N is elliptic) in Definition 2.4.7 on p. 25. Arthur's outline (p. 7, also cited there) characterizes Ψ₂ by the finiteness of S_ψ. Smallest change: add "Definition 2.4.7, p. 25" to the Mok locator.

## Verified sound

| target | README claim | other side (computed, or source read) | verdict |
|---|---|---|---|
| §0.1 and Conventions | ‖Art(ϖ)‖ = q under the arithmetic Artin map | ℚ₃: ‖Art(3)‖ = 3; principal idele 2 over ℚ: 2·1·½ = 1 with the inverted archimedean map, 4 without; Haines §4, p. 9 read | agrees |
| §0.4 | semisimplicity in ᴸG does not depend on K | the transition map has finite kernel, and over ℂ a unipotent element of finite order is 1; Haines §4, p. 9; Borel §8 unread | agrees |
| §1.1 | equivalent inner twists can induce different Ψ₀ | G_m: id gives +1 and inversion −1; GL₃ transpose-inverse gives (a,b,c) ↦ (−c,−b,−a); Kaletha p. 2 | agrees |
| §1.2 | D^× is inner but not pure for GL₂; both inner forms of PGL₂ are pure | H¹(F,GL₂) = H¹(F,SL₂) = 1 and H¹(F,PGL₂) = ℤ/2; Kaletha p. 2, Fact 5.1 p. 28; Gan–Gross–Prasad §9, p. 30 | agrees |
| §1.3 | conjugators range over G(F̆), not G(F^nr) | G_m/ℚ₃ with b = 1, 4: Lang on O_F̆ˣ joins them; over F_n the norm would give 4ⁿ = 1 | agrees |
| §1.5 | classes match B(F,G)_basic; GL₂/ℝ gives ℍˣ | J = [[0,1],[−1,0]]: the fixed points of the twisted conjugation are ℍˣ; isocrystals §4, p. 12; Kottwitz §§2.3–2.6, pp. 8–9 | agrees |
| §1.6 (headline) | H¹(Γ,u) = 0; H²(Γ,u) is ℤ̂, ℤ/2 or 0 | H²(Γ,u_{E/F,n}) = ℤ/(n,[E:F]); over ℂ, u = 1; Kaletha Theorem 3.1, pp. 10–11 (no ℂ case there) | agrees |
| §1.7 | H¹(u→W,Z→G) is finite; inflation–restriction sequence | SL₂/ℝ, Z = μ₂: one class over SL₂, two over SU(2) (Kaletha remark, p. 15); (3.5), Fact 3.4, Propositions 3.5–3.6 | agrees |
| §1.8 | the left kernel is the image of H¹(F,G_sc) | SU(2)/ℝ, Z = 1: both classes pair trivially, π₀(Z(Ĝ̄)⁺) = 1; Kaletha Corollary 5.4, p. 34 says "trivial" | README right; see Source issues |
| §2.2 | unique standard P_J with J Galois-stable | quasi-split U(3): Galois swaps α₁ and α₂, so the stable J are ∅ and {α₁,α₂}, giving the Borel and ᴸG | agrees; Borel §3 unread |
| §2.4 | for D^× only ᴸG is relevant | the maximal split torus of D^× is central, so there is no proper F-parabolic; Haines §4, p. 9; Kaletha Lemma 5.7, p. 44 | agrees |
| §3.2 (headline) | ρ(w) = φ(w,d(w)) and Ad(ρ(w))N = ‖w‖N | q = 3: d(Fr) = diag(√3, 1/√3) and Ad·e = 3e; Gross–Reeder Proposition 2.2, p. 10 (geometric Fr) gives the same ρ | agrees |
| §3.3 | Fargues–Scholze Definition VIII.1.1, p. 278 | printed on p. 278 as a section of Ĝ(Λ) ⋊ W_E; the README passes to conjugacy classes | agrees |
| §4.1 | S♮_φ = S_φ/(S_φ ∩ Ĝ_der)° | Ĝ_sc → Ĝ_der identifies the fixed Lie algebras, so the identity components match; Klein four: S⁺_φ = Q₈ | README right; see Source issues |
| §4.2 (headline) | essentially tempered iff some central twist is tempered | GL₂, χ‖·‖^s ⊕ χ‖·‖^{−s} with s ≠ 0: unbounded in PGL₂, so neither; the polar splitting of torus cocycles is Galois-equivariant | agrees |
| §5.3 | the Klein-four packets have sizes 4 and 1 | Q₈ has four characters trivial on its centre and one 2-dimensional irreducible; Kaletha (1.1) p. 1, (1.2) p. 3, (5.7) p. 41, p. 43 | agrees |
| §6.1 | φ_ψ(x) = ψ(x,d(w)); no relevance condition | Arthur, *Unipotent*, p. 25 drops relevance and p. 26 has φ_ψ via diag(\|w\|^½, \|w\|^−½); Mok (2.2.9)–(2.2.10), pp. 14–15 | agrees |
| §7.1 | strings are peeled from the top exponent | exponents {1,0,0,−1}: remove {1,0,−1}, of length 3 = 2e+1, leaving {0}; Mok pp. 15–17 and (2.3.6), p. 18 | agrees |
| §7.2 | parity from types and (−1)^{b−1}; Asai for m = 1 | SO₃: 2·χ ∈ Ψ, χ ⊞ χ′ ∉ Ψ; As⁺ = L(χ\|_F), As⁻ = L(χ\|_F ω); Mok Theorem 2.5.4(a), p. 36: η = (−1)^{N−1}κ | agrees |
| §7.3 | χ = \|·\|^{it} localizes to ‖·‖^{−it} at every place | finite places: χ_v(ϖ) = q^{−it} = ‖Fr‖^{−it}; real places: recGL(χ_v)^∨ = ‖·‖^{−it}; Mok pp. 18–19 | agrees |
| §AL.4.1.3 (added) | inert Asai factors; their product is the Rankin–Selberg factor | e_i⊗e_j ↔ e_j⊗e_i has characteristic polynomial λ² − α_iα_j; α = (2,3): (1−4X²)(1−6X²)²(1−9X²); Flicker p. 297; Mok pp. 35–36 | agrees |
| §9D.10 (added) | c_{ηψ}(σ) = ψ⁻¹(c_η(σ))·c_ψ(σ); the SL_p test | (ηψ)⁻¹σ(ηψ) = ψ⁻¹Int(c_η)ψ·Int(c_ψ); λ^p t = 1 forces t ∈ F^p, so diag(t,1,…,1) is not central times SL_p(F) | agrees |

- Seeded sample: 15 targets. Fourteen have at least one locator checked against the source text, and all of those hold. §2.2 rests on Borel alone (see Not verifiable).
- Sources read at the cited places: kaletha-rigid, kaletha-rigid-isocrystals, kottwitz-bg-all-fields, haines-stable-bernstein, gross-reeder, ggp, mok-unitary, fargues-scholze, arthur-unipotent-conjectures, Arthur's outline, hkw-kottwitz and flicker-twisted-tensors. For dillery-rigid-function-fields, only the section titles were checked.
- Cross-roadmap citations: the section citations to 14 roadmaps, including both supplier additions and SchemeAndStackFoundations through §9D.10, all resolve. The layer citations (ClassFieldTheory Layers 5, 8 and 9; ProfiniteCohomology Layer 7; NilpotentOrbits Layer 2) carry the cited topics.
- Named labels: the 9 labels of ReductiveGroupsPartII cited by the README (the eight §RG2.5 labels and *steinberg-quasi-split* in §RG2.1.1) and the 3 labels of SmoothRepresentationsOfLocalGroups (*whittaker-functionals*, *wd-raw-parameters*, *classical-llc-normalization*) exist. SR.5.2's `rec` sends uniformizers to arithmetic Frobenius, as §7.3 uses.
- Library names: the 32 Mathlib and Tau Ceti names in the README exist at the pin with the stated meaning. Examples: `weilDegree_eq_ofAdd_one_iff` (degree 1 iff arithmetic Frobenius); `localWeilArtinEquiv` needs `CharZero`, as the README says.
- Lean: `Suggested.lean` elaborates with no error and no warning; it has no declaration, no `sorry` and no `set_option`.
- Supplier order: every internal *Needs:* line points to an earlier section, and every external one to a section on main or added here. The dependency check prints `depcheck: 25 roadmaps, 109 edges, 0 problem(s)`.
- Outside the roadmap folder, the diff touches only the two supplier READMEs (+20 and +65 lines, insertions only, each at the end of a subsection or layer).

Downstream use: Hansen–Kaletha–Weinstein, Theorem 1.0.2 (p. 5), 6 clauses: the refined local Langlands hypothesis → §§1.6–1.8 and §5.3(d), as data; the discrete φ with Q̄_ℓ coefficients → §§3.1 and 4.1, after fixing Q̄_ℓ ≅ ℂ; ρ ∈ Π_φ(G_b) → §§1.3 and 5.2; δ_{π,ρ} as a representation of S_φ → built by the consumer from §5.3 and §4.1 (S♮_φ = S_φ for discrete φ); r_μ → ReductiveGroups Layer 10; the shtuka cohomology Mant_{b,μ} → not in this roadmap.

Downstream use: Mok, Theorem 2.5.2 (p. 35), 5 clauses: Ψ₂(U_{E/F}(N), ξ_χκ) → §7.2; the localizations ψ_v → §7.3; the local packets and their pairings → EndoscopicTransferAndUnitaryTraceComparison §11.0d; the global component group, the product pairing and ε_ψ → §11.0e there; L²_disc → AutomorphicSpectralTheory Layer 4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 (*l-group*) | on main | yes: pinned Ĝ over ℤ; `WeilLGroup` = Ĝ(R) ⋊ W | — |
| Conventions | LanglandsParameterStacks §0.1 | on main | yes: lifts over η ↔ crossed cocycles | — |
| Conventions | SmoothRepresentationsOfLocalGroups SR.0.4 | on main | yes: admissible smooth representations | — |
| Conventions | AutomorphicFormsOnReductiveGroups §2.4 | on main | yes: `IrrAdmissible(G)` | — |
| 0.1 | ClassFieldTheory Layer 9 | on main ("the local Weil group") | yes: W_F of a local field, under Tau Ceti's names | — |
| 0.3 | ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*), §RG2.5.2 (*l-group*) | on main | yes: Ĝ over ℤ, Γ-action factoring through a finite quotient (`galoisActionOnPoints_finite`), ᴸG | — |
| 0.4 | ReductiveGroups §4.1 | on main | yes: Jordan decomposition | — |
| Layer 0 Examples | ReductiveGroupsPartII §RG2.5.1 (`galoisAction_unitary`) | on main | yes: the quasi-split unitary Galois action | Check only |
| 1.1 | ReductiveGroups §9D.10 | added in this pull request | yes: inner twists, equivalence, H¹(F, G_ad), quasi-split inner form | the number is also taken by #3027 (C01) |
| 1.1 | ReductiveGroups §7.2 | on main | yes: absolute root datum with Galois action | — |
| 1.1 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*), §RG2.5.2 (*l-group-change-of-pinning*) | on main | yes: Ψ₀(G) with Γ-action; ᴸG canonical up to Ĝ-conjugacy | — |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | on main | yes: H¹ of profinite Γ on a discrete group, twisting bijection | no characteristic hypothesis, so every local field |
| 1.2 | ReductiveGroups §9D.10 | added in this pull request | yes: H¹(F, G_ad) classifies inner twists | — |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44 | on main | yes: B(G); B(G)_basic ≅ π₁(G)_Γ; decent representatives; J_b; basic; surjectivity for Z(G) a torus | every nonarchimedean local field |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | on main | yes: H¹(L, H) = 1 for L with algebraically closed residue field, imperfect L included | covers F̆ in characteristic p |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.2 | on main | yes: H¹ and twisting; Tate–Nakayama for tori over ℝ | §1.2 needs characteristic 0, which ℝ has |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | on main | yes: π₁(G) = X_*(T)/Q^∨ with Γ-action | — |
| 1.4 | ReductiveGroups §4.3 | on main | yes: tori and their lattices | — |
| 1.4 | ClassFieldTheory, as the namespace of Tau Ceti `TauCeti.ClassFieldTheory.WeilGroupReal`, `.j` | at the Tau Ceti pin | yes: W_ℝ = ℂˣ ∪ jℂˣ and j | a library declaration, not a roadmap section |
| 1.6 | ArithmeticGaloisDuality §R02.1.2, §R02.1.5, §R02.4.2 | on main | yes: Tate's inverse-limit theorem; extensions by H², Z¹; local pairings at real and complex places | — |
| 1.6 | ClassFieldTheory Layers 5 and 8 | on main | yes: local duality and Brauer invariant; local existence | — |
| 1.6 | ProfiniteCohomology Layer 7 | on main | yes: coinduced modules and Shapiro's lemma | — |
| 1.6 | ReductiveGroups §9D.1 | on main | yes: groups of multiplicative type | — |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11 | on main | yes: twisting; abelianization, surjectivity from a fundamental torus; Kottwitz's map | characteristic 0 there and in §1.7 |
| 1.7 | ReductiveGroups §9D.10 | added in this pull request | yes: inner twists and their H¹(F, G_ad) classes | — |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11 | on main | yes: Tate–Nakayama; Kneser and abelianization; Kottwitz's pairing for Z = 1 | characteristic 0 there and in §1.8 |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | on main | yes: unbalanced cochain products | — |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes: Z(Ĝ) and π₁; duals of isogenies, giving Ĝ̄ | — |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18 | on main | yes: κ on basic classes | carries the case of characteristic p |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | on main | yes: Kottwitz's map | used in characteristic 0 only, as the README says |
| 1.9 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*) | on main | yes: X^*(Z(Ĝ)) = π₁(G) Γ-equivariantly | — |
| 1.9 | ReductiveGroups §9D.1 | on main | yes: characters of diagonalizable groups | — |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | on main | yes: `LLevi` = M̂(R) ⋊ Γ | — |
| 2.1 | ReductiveGroups §7.3 | on main | yes: parabolics and Levi decompositions | — |
| 2.2 | FlagVarieties §3.1, §3.2 | on main | yes: unique standard representative (type); pointwise self-normalization | — |
| 2.2 | ReductiveGroups §7.3 | on main | yes: Levi complements | — |
| 2.2 | ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*) | on main | yes: pinned Γ-action permuting simple roots | — |
| 2.3 | FlagVarieties §2.2, §3.1 | on main | yes: subgroups containing B ↔ subsets of S; the type | FlagVarieties §2.2 consumes its own gap on main |
| 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | on main | yes: conjugacy of Borel subgroups; Galois datum; every parabolic is P_G(λ) | — |
| 2.3 | ModularCurves §0.5 | on main | yes: descent of closed subschemes along affine flat surjections | — |
| 3.1 | LanglandsParameterStacks §0.1 | on main | yes: section ↔ cocycle equivalence | — |
| 3.1 | ExceptionalThetaCorrespondencesForG2 §0.7 | on main | yes: complex parameters of split groups | Check only; in the supplier contracts |
| 3.2 | NilpotentOrbits Layer 2 | on main | yes: Jacobson–Morozov in the group (§2.1), triples with fixed e conjugate | — |
| 3.2 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | on main | yes: `LLevi` | — |
| 3.2 | ExceptionalThetaCorrespondencesForG2 §0.7 | on main | yes: r_LP(w) = φ(w, diag(\|w\|^−½, \|w\|^½)) | Check only; q = 3 gives 3N on both sides |
| 3.2 | LanglandsParameterStacks §1.13 | on main | yes: Ad(φ₀(w))(w·N) = q^{−deg w}N, geometric degree | Check only; geometric Frobenius gives q⁻¹N on both sides |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*) | on main | yes: Galois and Weil forms over any R | — |
| 3.3 | LanglandsParameterStacks §0.1, §0.2 | on main | yes: cocycle form; tame unipotent GL₂ over ℚ_ℓ, relatively discrete coefficients | §0.2 in Checks only |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | on main | yes: closed subgroups, quotients, identity component and π₀ | — |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes: Z(Ĝ); Ĝ_sc → Ĝ_der | — |
| 4.1 | ExceptionalThetaCorrespondencesForG2 §0.8 | on main | yes: raw and fixed-split component groups | Check only |
| 4.1 | ModularityAndLanglandsExtensions §3.13 | on main | yes: S_ϱ = π₀(Cent(ϱ)/Z(Ĝ°)^Γ) | Check only |
| 4.2 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*) | on main | yes: Z(Ĝ) and its identity component | — |
| 4.2 | ReductiveGroups §4.3 | on main | yes: tori, for Ĝ/Ĝ_der | — |
| 4.2 | ClassFieldTheory, as the namespace of Tau Ceti `TauCeti.ClassFieldTheory.IsBoundedParameter` | at the Tau Ceti pin | yes: boundedness of a parameter, archimedean and nonarchimedean | a library declaration, not a roadmap section |
| 4.2 | ExceptionalThetaCorrespondencesForG2 §0.7 | on main | yes: tempered means bounded Weil image | Check only |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) | on main | yes: generic characters, Whittaker data and functionals for quasi-split G | — |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | on main | yes: `HasWhittakerModel` on globalizations; smooth Fréchet representations | — |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | on main | yes: relative root subgroups U_a(K) (*rational-points-root-datum*) | — |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4 | on main | yes: admissible representations | — |
| 5.2 | AutomorphicFormsOnReductiveGroups §2.4 | on main | yes: `IrrAdmissible(G)` | — |
| 5.3 | ModularityAndLanglandsExtensions §3.13 | on main | yes: extended parameters (ϱ, χ_ϱ) | Check only |
| 5.3 | ExceptionalThetaCorrespondencesForG2 §0.8 | on main | yes: enhancements for split forms | Check only |
| 6.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | on main | yes: `rec` (*classical-llc-normalization*) | Check only; not on the *Needs:* line |
| 6.1 | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: the trivial GL₂(ℝ) module has parameter \|·\|^½ ⊕ \|·\|^−½ | Check only; not on the *Needs:* line |
| 6.2 | ReductiveGroups §9B.6 | on main | yes: orthogonal groups and the Dickson invariant | — |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | on main | yes: automorphic representations; cuspidal occurrences | — |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | on main | yes: isobaric sums; strong multiplicity one for them | — |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | on main | yes: symplectic or orthogonal type, exactly one | — |
| 7.2 | ModularityAndLanglandsExtensions §3.8 | on main | yes: Ψ₂(G) of quasi-split classical G | Check only |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | added in this pull request | yes: factorization, dichotomy at s = 1, independence of S | As⁺ pole ↔ conjugate orthogonal, as in Mok Theorem 2.5.4(a) |
| 7.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0e | on main | yes: discrete global unitary parameters | Check only |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | on main | yes: `rec`, uniformizer ↦ arithmetic Frobenius | — |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: `recGL`, commuting with contragredients | — |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | on main | yes: local and global classifications, unitary and symplectic or orthogonal | — |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 (*dual-of-weil-restriction*) | on main | yes: the L-group of Res_{E/F}GL_m | supplier addition |
| AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 | on main | yes: Satake factor, partial products, \|α_i\| < q^½, pole of L^S(π×π^∨), no zero on Re(s) ≥ 1 | same roadmap |
| 9D.10 | SchemeAndStackFoundations §§1.13–1.16 | on main | yes: torsors, `innerForm`, `twistingBijection`, forms by H¹ | supplier addition |
| 9D.10 | ModularCurves §0.5 | on main | yes: effective descent along affine flat maps, Galois descent included | — |
| 9D.10 | ReductiveGroups §§9D.3–9D.5, 9D.8 and Layer 7 | on main | yes: split model, G_ad = G/Z(G), splitting over F^sep, Aut with inner and outer parts | same roadmap |

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison and ExcursionOperatorsAndSpectralActionPartII on main; no copy was available here of the open #4856 and #5417 versions or of GanGrossPrasadUnitaryGroups. Owners of shared objects read: ReductiveGroupsPartII §RG2.5 (dual group, L-group), ReductiveGroups §§9D.3–9D.8, EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.6, 11.0d–11.0e, BunGAndNewtonStrata §§1.12, 1.18, 1.44, and HodgeClassesForJacquetLanglands §8.1 (inline Asai convention). No second plan of this subject was found.

Source independence: compared nine passages with their sources: §1.4 with Kottwitz §2.3, p. 8; §1.6 with Kaletha §3.1, p. 10; §1.7 with Kaletha §3.2, p. 12; §3.2 with Gross–Reeder Proposition 2.2, p. 10; §4.1(c) with Kaletha, isocrystals, §4, p. 13; §6.1 with Mok pp. 14–15 and Arthur pp. 25–26; §7.1 with Mok pp. 16–17; §AL.4.1.3 with Flicker p. 297 and Mok pp. 35–36. No sentence follows a source's wording. The most-cited source, Kaletha's *Rigid inner forms* (about 30 locators), shapes only Layer 1, whose order (u, then rigid twists, then duality) is also the logical one. The eight layers do not follow its table of contents.

Research link: the objects are those of Kaletha's rigid inner forms (Ann. of Math. 2016), Hansen–Kaletha–Weinstein's Kottwitz conjecture (Forum Math. Pi 2022) and the endoscopic classifications of Mok (2015) and Arthur (2013). The README names Hansen–Kaletha–Weinstein, Lust–Stevens and Jiang–Zhang as prospective consumers; no roadmap on main consumes it yet.

## Not verifiable

- Borel, *Automorphic L-functions*, is cited by section only, and no copy was available. It supports §0.4 (§8), §§2.1–2.3 (§3), §§2.4 and 3.1 (§8.2) and §4.2 (§10). §2.2 rests on it alone; the others also have a checked locator.
- Arthur, *The endoscopic classification*, §1.4 of the monograph (§§7.1, 7.2): the monograph was not available. The locators to the author's outline were checked.
- Journal paginations (Annals, JEMS, Astérisque, Mem. AMS, Forum Math. Pi): only the arXiv versions were read (see C04).
- #3027: no copy was available. Its §9D.10 is known only from the index of open pull requests, so its content and placement were not compared with this addition.
- GanGrossPrasadUnitaryGroups (#4856): no copy was available, so its ownership against §§5.1–5.3 was not checked.
- Lust–Stevens and Jiang–Zhang are cited without locators in Downstream consumers and were not checked.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the pairing of H¹(u→W, Z→G) with π₀(Z(Ĝ̄)⁺) has trivial left kernel for every F; it should be trivial only for p-adic F or tori, while over ℝ the image of H¹(ℝ, G_sc) pairs trivially, e.g. both classes of SU(2) with Z = 1; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says S_φ modulo the image of [S_φ ∩ Ĝ_sc]° differs slightly from Kottwitz's S_φ/[S_φ ∩ Ĝ_der]° when Z(G) is disconnected; it should be that the two quotients coincide, since Ĝ_sc → Ĝ_der matches the identity components of the fixed points; affects nothing.

## For the human reviewers

- ReductiveGroups §9D.10 states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 states in characteristic 0 (H¹(F, G_ad), quasi-split inner form, composition cocycle). The README calls §1.6 a special case; §1.6 could later cite §9D.10.
- §AL.4.1.3 takes continuation and nonvanishing on Re(s) = 1 of the Asai L-functions from the literature as a hypothesis (Langlands–Shahidi, via Flicker p. 297). No roadmap on main owns that theory; the dichotomy rests on it.
- HodgeClassesForJacquetLanglands §8.1 defines conjugate-orthogonal inline by the pole of L^S(s, σ_E, As⁺), which is the convention of §AL.4.1.3. Once this merges, it could cite §AL.4.1.3.
- The merge order with #3027 needs a decision, since whichever merges second renumbers its §9D.10 (C01, C02).
