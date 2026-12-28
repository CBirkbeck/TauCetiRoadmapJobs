# Review of SchemeAndStackFoundations (pull request #9840 at fb184d9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `ece7efb`. The one added section, §4.27 (Jouanolou's device), was checked statement by statement, Checks included: its route through §§2.3 and 2.6 and the pinned Mathlib and Tau Ceti, its source locators and the duplication question. Its five clauses and three Checks are true for every scheme and its route closes, so the section is accepted with no findings. There are three small corrections, none blocking: §4.27 is also the id of a different addition in another open pull request; the *Needs:* line leaves out the Tau Ceti declarations the statement is built on; Asok's note proves the device only for separated Noetherian schemes. There are no format notes, and nothing is left for a human to decide.

## C01 — §4.27 is also the id that another open pull request adds to Layer 4, for a different section

TwistedBundlesAndHermitianPencilsPartII (#7915) adds a §4.27 of its own at the end of this roadmap's Layer 4: *Connectedness of zero schemes of regular sections of ample line bundles*. Whichever of the two merges second renumbers its addition and its citations. Here the citations are the uses of §4.27 in CrystalsAndSyntomicWindows: 1.2(i), 1.2(j), the Dependencies of its Layer 1 and its supplier contracts. The description's shared-folder order lists #7915 before this pull request. Two other open pull requests in that list, #8268 and #8589, also append to Layer 4. They use the id §4.26, which `main` already gives to the section on ideal sheaves monomial along a strict normal crossings support. So the free id after §4.26 is wanted by more than one addition.

## C02 — The *Needs:* line of §4.27 leaves out the Tau Ceti declarations its statement is built on, including one that already proves its opening remark

A reader who wants to implement the section cannot tell from its *Needs:* line that most of the carriers already exist at the pin. Three Tau Ceti declarations are involved:

- The non-vanishing locus `X_{s_j}` of a section of an invertible sheaf is `AlgebraicGeometry.Scheme.Modules.nonvanishingLocus`, in `TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.lean`.
- The first half of the second bullet is `TauCeti.AlgebraicGeometry.relativeSpecSymmetricAlgebraPullbackHomEquiv`, in `TauCeti/AlgebraicGeometry/RelativeSpec/SymmetricAlgebra/Basic.lean`. That half says `Spec_X(Sym E)` represents the linear maps `E_T → O_T`. The Tau Ceti declaration says the same for any quasi-coherent sheaf.
- The sentence "This holds for a quasi-compact scheme with an ample invertible sheaf `L`, with the `L_j` powers of `L`" is `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_finset_nonvanishingLocus_eq_of_dvd`, in `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`. For `L` ample in the sense of `LineBundleClass.IsAmple`, whose definition includes quasi-compactness, it gives one power `L^{⊗D}` and a finite cover of `X` by affine non-vanishing loci of sections of it. CrystalsAndSyntomicWindows 1.2(i) uses exactly this sentence.

Adding the three names to the *Needs:* line would record what the section rests on.

## C03 — Asok's note proves the device only for separated Noetherian schemes, while §4.27 states it for every scheme

The citation "Asok 2009, *The Jouanolou–Thomason homotopy lemma*, Proposition 4.3 and Remark 4.4" supports the construction. But the note fixes at the start of its §1 (p. 1) that every scheme in it is separated and Noetherian, and Proposition 4.3 (p. 3) is stated under that convention. §4.27 drops both hypotheses. That is correct: Mathlib's `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` assumes nothing of `X`, and the lifting clause uses only that `T` is affine. Still, a reader who follows the citation finds a narrower statement. One clause after the citation would fix it: "(stated there for separated Noetherian schemes; the route above uses neither hypothesis)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Opening remark: ample sheaf, or quasi-projective over affine, gives the family | `ℙ^m_A`, `O(1)`, `x_j`; Tau Ceti `IsAmple` | `ℙ^m`: `m+1` sections, `X_{x_j} = 𝔸^m` affine; Tau Ceti lemma gives finite affine cover by sections of one `L^{⊗D}` | true | C02 |
| Bullet 1: `F` finite locally free of rank `m` | `m = 0`, `s_0 = 1`; `ℙ¹`, `x_0, x_1` | `F = 0`; `0 → O → O(1)² → F → 0` gives `F ≅ O(2)` (rank 1, det `O(2)`) | true | none |
| Bullet 2: representability and torsor under `F^∨` | `ℙ¹`, point `[1:1]` | `λ = (1,0)`, `(0,1)` both have `λ(s) = 1`; difference `(1,−1)` kills `s = (1,1)`, so factors through `F` | true | none |
| Bullet 3: local product `U × 𝔸^m` | `U ⊂ X_{s_j}` trivialising all `L_i`, `s_i ↦ a_i`, `a_j` unit | `λ_j = a_j⁻¹(1 − Σ_{i≠j} λ_i a_i)`: free coordinates `λ_i`, `i ≠ j` | true | none |
| Bullet 4: `X̃` affine (route) | `ℙ¹`, `x_0, x_1` | `f_0 + f_1 = λ_0x_0 + λ_1x_1 = 1`; `([1:1], λ = (0,1))` lies over `U_0` with `f_0 = 0`, so `D(f_0) ⊊ π⁻¹(U_0)`, as route says | true | none |
| Bullet 5: lifts from affine `T` | `T` affine; `T = ℙ¹` (non-affine) | `H¹(T, g^*F^∨) = 0` by Tau Ceti; for `T = ℙ¹`, `H¹(ℙ¹, O(−2)) = k ≠ 0` and no section exists, so affineness needed | true | none |
| Route: torsor class to `H¹` | §2.3 `NonabelianH1.mk_eq_one_iff`, `equivSheafH`; Tau Ceti `Scheme.Modules.Cohomology` | Tau Ceti's cohomology is Mathlib `Sheaf.H` of the underlying abelian sheaf on the Zariski site: same site, no comparison missing | true | none |
| Route: Mathlib affineness criterion | `isAffine_of_isAffineOpen_basicOpen` at pin | needs `Ideal.span s = ⊤` and affine basic opens: `s = {f_j}`, `Σ f_j = 1` | true | none |
| Check 1 | `X = Spec A`, `m = 0`, `L_0 = O`, `s_0 = 1` | `E = O`, `s = id`, `F = 0`, `X̃ = {λ : λ(1) = 1} = X` | true | none |
| Check 2 | `ℙ^m_A`, `O(1)`, `x_j`; `T`-points | `(M, x)`, `λ_j ∈ Γ(M⁻¹)`, `Σλ_jx_j = 1` corresponds to point of `ℙ^m × ℙ^{m∨}` off `Σx_iy_i = 0` with `N = M⁻¹`; fibre `𝔸^m` | true | none |
| Check 3 | `ℙ¹_A`, `m = 0`, `s_0 = x_0` | `X̃ = D(x_0) ≅ 𝔸¹_A`; `[0:1]` missed for `A ≠ 0`; `F = O_{V(x_0)}(1)` torsion, not locally free | true | none |
| Asok09 Prop 4.3, Rem 4.4 | read printed pp. 3–4 | affine `X̃`, Zariski-locally trivial affine-space fibres; torsor under the bundle of `F`; standing hypothesis separated Noetherian | supports, narrower | C03 |
| Cited §2.6 vanishing | `Spec A`, any quasi-coherent `M` | Tau Ceti instance `subsingleton_cohomology_succ_of_isAffine`: `H^{n+1} = 0` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.27 | §0.1 (this roadmap) | yes | yes: quasi-coherent algebras as sheaves of algebras | own section |
| 4.27 | §0.2 (this roadmap) | yes | yes: relative spectrum affine over the base, closed immersions by quotients | own section |
| 4.27 | §2.3 (this roadmap) | yes | yes: `NonabelianH1.mk_eq_one_iff`, `equivSheafH` | own section |
| 4.27 | §2.6 (this roadmap) | yes | yes: Tau Ceti vanishing on affine schemes named there | own section |
| 4.27 | Mathlib `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` | yes, `Mathlib/AlgebraicGeometry/Morphisms/Affine.lean` | yes | Stacks 01QF |

- Locators checked against the text: Asok09 Definition 4.1 and Proposition 4.3 (printed p. 3), the proof of 4.3 and Remark 4.4 (printed p. 4). Jouanolou 1973 could not be read (below). The sample has fifteen targets; none lies in §4.27 or in a passage the change affects, since §4.27 cites only §§0.1, 0.2, 2.3 and 2.6.
- Library declarations opened at the pins: in Mathlib, `isAffine_of_isAffineOpen_basicOpen` and `IsAffineOpen`. In Tau Ceti: `Scheme.Modules.Cohomology` (Cohomology/Basic.lean), `subsingleton_cohomology_succ_of_isAffine` (Cohomology/Affine.lean), `nonvanishingLocus`, `LineBundleClass.IsAmple`, `InvertibleSheaf.exists_finset_nonvanishingLocus_eq_of_dvd` (LineBundle/), `relativeSpecSymmetricAlgebraPullbackHomEquiv`, `totalSpaceScheme` and `totalSpaceHomEquiv`.
- Cross-roadmap citations: §4.27 cites no other roadmap. Its uses in CrystalsAndSyntomicWindows (1.2(i), 1.2(j), the Dependencies of its Layer 1, its supplier contracts) and in CrystalsAndSyntomicWindowsPartIII ask only for what §4.27 states.
- Duplication: "Jouanolou" was searched across `main` and the 485 open heads. No other roadmap states the device: the other hits are Bertini, resultants, SGA 5, and a remark in MotivesAndAlgebraicCycles. Mathlib has nothing. Tau Ceti has only a matrix identity that mentions "Jouanolou witnesses".
- Merge base against head: no layer or item removed or retitled; 45 lines added and 0 deleted; no fingerprint changes; no list lines added. The Layer 4 Dependencies paragraph already omitted §0.3, which earlier Layer 4 sections need, so it was never exhaustive, and leaving out §0.2 contradicts nothing.
- Dependency check: `depcheck: 167 roadmaps, 1164 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed at this head. My own run of the full gate flagged only the CrystalsAndSyntomicWindows folder, which is this pull request's own roadmap.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` with `lake env lean`: exit 0, 66 warnings, all "declaration uses sorry". The pull request leaves the file unchanged, and §4.27 is no headline, so it owes no signature.
- Filed text: none found.

Downstream use: CrystalsAndSyntomicWindows 1.2(j) (points of a smooth quasi-projective `X/k` lift along a henselian pair), 5 clauses:
- `X` has finitely many sections of invertible sheaves with affine non-vanishing loci that cover it → the opening remark of §4.27, with Tau Ceti `exists_finset_nonvanishingLocus_eq_of_dvd`;
- `Y = X̃` is affine → §4.27, fourth bullet;
- `Y → X` is smooth, so `Y` is smooth over `k` → third bullet, plus Mathlib's composition of smooth morphisms;
- every point with affine source factors through `Y` → fifth bullet;
- the point of `Y` lifts → SchemeAndStackFoundations §0.14.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII, the three closest roadmaps. None owns Jouanolou's device or affine torsors under vector bundles, so the device has one owner, this roadmap (§4.27). The only shared id is §4.27 with #7915 (C01).

Source independence: changed passages only. Six passages of §4.27 were compared with one source, Asok09 (Jouanolou 1973 is unreadable): the hypotheses against Def. 4.1, bullets 1–3 against the proof of 4.3, the affineness route against the same proof, and Check 2 against Prop. 3.1. The longest shared run is four words, forced by the notation. Largest share: Asok09, 2 of the 3 locators the change adds. Contents not compared, since no layer was added, removed or reordered.

Research link: SchemeAndStackFoundations is the shared scheme, stack and cohomology foundation of the arithmetic roadmaps (README Summary). The added §4.27 is Jouanolou's device (Jouanolou 1973, in Thomason's form as Asok 2009 presents it), a standard input of homotopy K-theory and A¹-homotopy theory (Asok09 §1). CrystalsAndSyntomicWindows 1.2(i)–(j) uses it to lift points along henselian pairs.

Scope: mainstream mathematics — §4.27 is Jouanolou's device: Jouanolou 1973, *Algebraic K-theory I*, LNM 341, Springer, pp. 293–316 (venue checked against its Crossref DOI record; the text is paywalled), in Thomason's form (Weibel 1989, Contemp. Math. 83, AMS, as Asok's author-page note cites it). No author matches CBirkbeck.

## Not verifiable

- Jouanolou 1973, Lemme 1.5. The Springer chapter is paywalled; it is recorded as uncertified and cited by its locator. Asok's Corollary 3.2 cites the same lemma for a projective `X` with a very ample sheaf, which agrees with the attribution in §4.27.

## Source issues

- **Error** in Asok09 at the proof of Proposition 4.3, printed p. 4: the source says the locus `f_i ≠ 0` in `X̃` is isomorphic to `U_i × 𝔸^n`; it should be a basic open subset of `π⁻¹(U_i) ≅ U_i × 𝔸^n`, still affine (on `ℙ¹`, `([1:1], λ = (0,1))` lies over `U_0` with `f_0 = 0`); affects the proof.
- **Misprint** in Asok09 at the proof of Proposition 4.3, printed p. 4: the source says `X̃` is cut out by `s = 1` in `Spec_X E` and takes `f_i` in `Γ(X̃, O_X)`; it should be `Spec_X(Sym E)` and `Γ(X̃, O_X̃)`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
