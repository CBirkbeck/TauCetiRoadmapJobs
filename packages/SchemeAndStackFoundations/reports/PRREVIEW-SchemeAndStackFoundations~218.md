# Review of SchemeAndStackFoundations (pull request #9840 at aac8f86)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `ece7efb`. The one added section, §4.27 (Jouanolou's device), was checked again clause by clause, Checks included, with its route through §§2.3 and 2.6 and the pinned libraries, its source locators, the duplication question and the uses in CrystalsAndSyntomicWindows at this head; every statement holds for an arbitrary scheme and the route closes, so the folder is accepted with no findings. The folder's text is the one the previous review read, so its three small corrections stand unrepaired, none blocking: §4.27 is also the id of a different addition in another open pull request; the *Needs:* line omits the Tau Ceti declarations the statement is built on; Asok's note proves the device only for separated Noetherian schemes. There are no format notes, and nothing is left for a human to decide.

## C01 — §4.27 is also the id that another open pull request adds to Layer 4, for a different section

TwistedBundlesAndHermitianPencilsPartII (#7915) adds its own §4.27 at the end of this roadmap's Layer 4, *Connectedness of zero schemes of regular sections of ample line bundles* (after a §4.26 of its own, which differs from the §4.26 on `main`). The second to merge renumbers its addition and its citations; here those are the citations of §4.27 in CrystalsAndSyntomicWindows (1.2(i), 1.2(j), the Dependencies of its Layer 1 and its supplier contracts). The description's shared-folder order puts #7915 before this pull request, so as things stand this one is renumbered.

## C02 — The *Needs:* line of §4.27 leaves out the Tau Ceti declarations its statement is built on, one of which already proves its opening remark

An implementer cannot tell from the *Needs:* line that most carriers of the section exist at the pin:

- the non-vanishing locus `X_{s_j}` is `AlgebraicGeometry.Scheme.Modules.nonvanishingLocus` (`TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.lean`);
- the first half of the second bullet, that `Spec_X(Sym E)` represents the linear maps `E_T → O_T`, is `TauCeti.AlgebraicGeometry.relativeSpecSymmetricAlgebraPullbackHomEquiv` (`TauCeti/AlgebraicGeometry/RelativeSpec/SymmetricAlgebra/Basic.lean`), for any quasi-coherent sheaf;
- the sentence "This holds for a quasi-compact scheme with an ample invertible sheaf `L`, with the `L_j` powers of `L`" is `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_finset_nonvanishingLocus_eq_of_dvd` (`TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`): for an ample class it gives one exponent `D` and a finite affine open cover whose members are non-vanishing loci of sections of `L^{⊗P}` for every positive multiple `P` of `D`.

Adding the three names to the *Needs:* line would record what the section rests on.

## C03 — Asok's note proves the device only for separated Noetherian schemes, while §4.27 states it for every scheme

The citation "Asok 2009, *The Jouanolou–Thomason homotopy lemma*, Proposition 4.3 and Remark 4.4" supports the construction, but the note's opening convention (printed p. 1) is that "scheme" means separated Noetherian scheme, and Proposition 4.3 (p. 3) stands under it. §4.27 is right to drop both hypotheses: Mathlib's `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` assumes nothing of the scheme, and the lifting clause uses only that `T` is affine. A reader who follows the citation still finds a narrower statement; a clause after it would say so, for instance "(stated there for separated Noetherian schemes; the route above uses neither hypothesis)".

## Verified sound

Earlier remarks at this head: C01, C02 and C03 of the previous review are not repaired (the folder's text is unchanged since the head that review read: "*Needs:* §0.1, §0.2, §2.3, §2.6; Mathlib …" and "Proposition 4.3 and Remark 4.4)." stand as they were); each is carried above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Opening remark: ample sheaf, or quasi-projective over affine, gives the family | `ℙ^m_A`, `O(1)`, `x_j`; Tau Ceti ample class | `m+1` sections, `X_{x_j} ≅ 𝔸^m_A` affine, cover; Tau Ceti lemma: finite affine cover by loci of sections of `L^{⊗P}`, `D ∣ P` | true | C02 |
| Bullet 1: `F` locally free of rank `m` | `m = 0`, `s_0 = 1`; `ℙ¹`, `(x_0, x_1)`; one section `x_0` on `ℙ¹` | `F = 0`; `0 → O → O(1)² → F → 0`, `F ≅ O(2)`, rank 1; without cover `F = O(1)|_{V(x_0)}`, torsion | true under the covering hypothesis | none |
| Bullet 2: representability, torsor under maps `F_T → O_T` | `ℙ¹` at `[1:1]` | `λ = (1,0)` and `(0,1)` both give `λ(s) = 1`; difference `(1,−1)` kills `s = (1,1)`, factors through `F` | true | none |
| Bullet 3: local product, `π` affine smooth surjective | `U ⊂ X_{s_j}`, all `L_i` trivial, `s_i ↦ a_i`, `a_j` a unit | `λ_j = a_j⁻¹(1 − Σ_{i≠j} λ_i a_i)`; `m` free coordinates | true | none |
| Bullet 4: `X̃` affine | `ℙ¹`, `(x_0, x_1)` | `f_0 + f_1 = 1`; `([1:1], λ = (0,1))` lies over `X_{x_0}` with `f_0 = 0`: `D(f_0) ⊊ π⁻¹(X_{x_0})`, basic open of an affine, as the route says | true | none |
| Bullet 5: lifts from affine `T` | `T` affine; `T = X = ℙ¹`, `g = id` | `H¹(T, g^*F^∨) = 0`; on `ℙ¹` a section would make `O → O(1)²` split, impossible (`Hom(O(1), O) = 0`), so affineness of `T` is needed | true | none |
| Route: torsor class in `H¹`, vanishing | §2.3 `NonabelianH1.mk_eq_one_iff`, `equivSheafH`; Tau Ceti `Scheme.Modules.Cohomology` | Tau Ceti cohomology is Mathlib `Sheaf.H` of the underlying abelian sheaf on the small Zariski site; instance gives `H^{n+1} = 0` on affine `X` | closes | none |
| Route: Mathlib affineness criterion | `isAffine_of_isAffineOpen_basicOpen` at the pin | hypotheses: `Ideal.span s = ⊤`, each `X.basicOpen i` affine; met by `{f_j}`, `Σ f_j = 1`; no hypothesis on `X` | closes | none |
| Check 1 | `Spec A`, `m = 0`, `s_0 = 1` | `E = O`, `s = id`, `F = 0`, `X̃ = {λ(1) = 1} = X` | true | none |
| Check 2 | `T`-points of `ℙ^m_A` | `(M, x)`, `λ_j ∈ Γ(M⁻¹)`, `Σ λ_j x_j = 1` forces `λ_j` to generate `M⁻¹`: a point of `ℙ^m × (ℙ^m)^∨` off `Σ x_i y_i = 0`; converse by trivialising `M ⊗ N` | true | none |
| Check 3 | `ℙ¹_A`, one section `x_0` | `λ(x_0) = 1` solvable exactly on `D(x_0)`, uniquely: `X̃ = 𝔸¹_A`, misses `[0:1]` for `A ≠ 0` | true | none |
| Asok09, Prop. 4.3 and Rem. 4.4 | read at printed pp. 3–4 (Asok09 lines 104–127) | same `E`, `s`, `F`; `X̃` affine, torsor under the bundle of `F`; standing convention separated Noetherian (Asok09 line 14) | supports, narrower | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.27 | §0.1 (this roadmap) | yes | yes: quasi-coherent algebras as sheaves of algebras | own section |
| 4.27 | §0.2 (this roadmap) | yes | yes: morphism properties of relative spectra | own section |
| 4.27 | §2.3 (this roadmap) | yes | yes: `NonabelianH1.mk_eq_one_iff`, `equivSheafH` | own section |
| 4.27 | §2.6 (this roadmap) | yes | yes: names the Tau Ceti vanishing on affine schemes | own section |
| 4.27 | Mathlib `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`, `AlgebraicGeometry.IsAffineOpen` | yes (`Mathlib/AlgebraicGeometry/Morphisms/Affine.lean`, `Mathlib/AlgebraicGeometry/AffineScheme.lean`) | yes | Stacks 01QF |

- Source locators checked against the text: 3 in Asok09 (Definition 4.1, Proposition 4.3 with its proof, Remark 4.4); the locators of §4.27 are those CrystalsAndSyntomicWindows 1.2(i) gives. Jouanolou 1973 not readable (below). None of the fifteen sampled targets lies in §4.27 or in a passage the change affects (§4.27 cites only §§0.1, 0.2, 2.3, 2.6, all unchanged, and no existing passage cites §4.27).
- Library declarations opened at the pins: Mathlib `isAffine_of_isAffineOpen_basicOpen`, `IsAffineOpen`; Tau Ceti `Scheme.Modules.Cohomology` (Cohomology/Basic.lean), `subsingleton_cohomology_succ_of_isAffine` (Cohomology/Affine.lean), `nonvanishingLocus`, `exists_finset_nonvanishingLocus_eq_of_dvd` (LineBundle/), `relativeSpecSymmetricAlgebraPullbackHomEquiv`.
- Cross-roadmap: §4.27 cites no other roadmap. Its 8 citations in CrystalsAndSyntomicWindows at this head (1.2(i), 1.2(j), Layer 1 Dependencies, supplier contracts) ask only for what it states.
- Duplication: the device was searched by object ("Jouanolou", "torsor under a vector bundle") on `main`, at the open heads and in both pinned libraries. UnstableMotivicHomotopyTheory (open) only uses that such torsors are trivial over affine bases, via the same §§2.3 and 2.6; SchemeKTheoryOperations §6 mentions the device to say it avoids it; Tau Ceti has only a matrix identity whose docstring mentions Jouanolou witnesses. No second owner.
- Merge base against head: 45 lines added, 0 removed; no layer or item removed or retitled; numbering of existing units untouched; §4.27 stands after §4.26, the last unit of Layer 4, before its Examples; no record line; no list line added; no fingerprint change.
- Dependency check: `depcheck: 167 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The citation-sign check reports 0 problems. The worker's automatic checks all passed at this head.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` with `lake env lean`: exit 0, 66 warnings, all "declaration uses sorry". The file is unchanged by the pull request; §4.27 is no headline and owes no signature.
- Pull request's text: the description says the diff outside the new folder adds §4.27 at the end of Layer 4 of this roadmap and nothing else there; the head agrees.
- Filed text: none found.

Downstream use: CrystalsAndSyntomicWindows 1.2(j) (points of a smooth quasi-projective `X/k` lift along a henselian pair), 5 clauses: a finite family of sections with affine non-vanishing loci covering `X` → opening remark of §4.27 (Tau Ceti `exists_finset_nonvanishingLocus_eq_of_dvd`); `Y = X̃` affine → bullet 4; `Y → X` smooth, so `Y` smooth over `k` → bullet 3 and Mathlib's composition of smooth morphisms; every point from an affine scheme factors through `Y` → bullet 5; the point of `Y` lifts → SchemeAndStackFoundations §0.14.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared (none owns Jouanolou's device or affine torsors under vector bundles; the only shared id is §4.27 with #7915, C01).

Source independence: changed passages only; 6 passages of §4.27 compared with 1 source (Asok09: hypotheses against Definition 4.1, bullets 1–3 and the affineness route against the proof of 4.3, the torsor clause against Remark 4.4, Check 2 against §3), none shared beyond runs of four words that the notation forces; largest share Asok09, 2 of the 3 locators the change adds; contents not compared (no layer added, removed or reordered); Jouanolou 1973 could not be read.

Research link: SchemeAndStackFoundations is the shared scheme, stack and cohomology foundation of the arithmetic roadmaps (README Summary). The added §4.27 is Jouanolou's device (Jouanolou 1973, in Thomason's form as Asok 2009 presents it), a standard tool of K-theory and A¹-homotopy theory (Asok09 §1); CrystalsAndSyntomicWindows 1.2(i)–(j) uses it to lift points along henselian pairs.

Scope: mainstream mathematics — §4.27 is Jouanolou's device: Jouanolou 1973, Lecture Notes in Mathematics 341 (*Higher K-Theories*), Springer, pp. 293–316, venue verified from its Crossref record (text paywalled); Thomason's form after Weibel 1989 as Asok's author-page note cites it. A repair-free addition of a published statement; no cited author matches CBirkbeck.

## Not verifiable

- Jouanolou 1973, Lemme 1.5: the Springer chapter is paywalled and recorded as uncertified; cited by its locator. Asok's Corollary 3.2 attributes the projective case to the same lemma, in agreement with §4.27.

## Source issues

- **Error** in Asok09 at the proof of Proposition 4.3, printed p. 4: the source says the locus where `f_i` is nonzero in `X̃` is isomorphic to `U_i × 𝔸^n`; it should be a basic open subset of `π⁻¹(U_i) ≅ U_i × 𝔸^n`, still affine (on `ℙ¹`, `([1:1], λ = (0,1))` lies over `U_0` with `f_0 = 0`); affects the proof.
- **Misprint** in Asok09 at the proof of Proposition 4.3, printed p. 4: the source says `X̃` is cut out by `s = 1` in the relative spectrum of `E` and takes `f_i` among the sections of `O_X` over `X̃`; it should be the relative spectrum of `Sym E` and sections of the structure sheaf of `X̃`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
