# Review of SemiInfiniteHighestWeightCategories (pull request #5553 at 915c94b)
Folder: `TauCetiRoadmap/RepresentationTheory/SemiInfiniteHighestWeightCategories/`
**Verdict:** accepted

**Summary.** Accepted: no finding. Both ownership findings of the previous review are repaired (§0.3 now applies MotivesAndAlgebraicCycles §5.2 to a fibre functor it constructs, and §0.2 cites NonsymmetricTannakaReconstruction §1.4 for the ind-completion of comodules), and every sampled statement was read at its locator in Brundan–Stroppel, Coulembier, Raedschelders–Van den Bergh and Mazorchuk–Miemietz and agrees with it; the Checks I recomputed are true. There is one small correction and one format note, neither blocking; the merge order relative to the open NonsymmetricTannakaReconstruction pull request and the licence of the lecture notes [E] are left to the human reviewers.

## C01 — §6.4 states the Mazorchuk–Miemietz construction only for a finite-dimensional algebra, and gives the later section as the reason

In §6.4 (line 345) the text says "Use the finite-dimensional algebra case of [MM, §2] needed for §6.5. The extension to basic linear categories with countably many objects and finite-dimensional projectives and injectives lies outside this target." A reader who wants `C(A)` for a locally unital `A` finds no owner for it, here or elsewhere, although the source's §2 (MM lines 72–84 of the preprint text) builds `C(A)` and proves Proposition 1 and Corollary 2 in exactly that generality; only its §3, with Theorem 4, assumes finitely many objects (MM line 315). The roadmap already carries the needed carrier: an essentially finite-dimensional pointed locally unital algebra in the sense of §0.3 is such a category.

The smallest change would be to state the construction, the two orders and the essentially finite highest weight structures of §6.4 for a basic essentially finite-dimensional locally unital algebra with a filtration as in [MM, §2], and keep the finite-dimensional case as the one §6.5 uses. If the restriction is deliberate, the sentence would say that the general case is outside this roadmap without resting it on what §6.5 needs.

## N01 — The balanced tensor product that §0.5 takes from Tau Ceti is not named
The *Needs:* line of §0.5 (line 75) lists "Tau Ceti balanced tensor products", but the Tau Ceti contract (line 408) covers §§0.1–0.2 only. The pinned library has `TauCeti.BalancedTensorProduct` (used in `TauCeti/Algebra/Homology/BalancedTor/Basic.lean`), for unital rings; naming it in the contract, with the sentence that the locally unital quotient is built in §0.5, would let a reader see what is reused.

## Verified sound

Previous findings at this head. R01 (reconstruction duplicated): repaired; §0.3 item 1 now reads "Apply MotivesAndAlgebraicCycles §5.2 to obtain the coalgebra, the equivalence with finite-dimensional right comodules and the natural identification of the underlying vector-space functor with `ω`", with the section in the *Needs:* line and a contract entry. R02 (ind-completion with two owners): repaired; §0.2 reads "apply NonsymmetricTannakaReconstruction §1.4 to identify the ind-embedding with the inclusion of finite-dimensional comodules into all comodules", with the *Needs:* line, a contract entry and the dependency in the description. C01 (docstring): repaired, four theorems named with the missing carrier of each. C02 (declarations fixing no object): repaired, the six declarations and three examples are gone. C03 ("unchanged"): repaired, "The new `Suggested.lean` builds". N01–N03: repaired (no roadmap import; every Lean name appears in the README; the summary states §3.4 and §4.3 with hypotheses).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2 envelopes, Ext comparison | CI Thm 2.2.1, Lemma 1.3.2, Thm 2.3.1 (CI lines 141, 311, 342) | colim Ext = Ext into colim for filtered diagrams; comod extension full in Comod | agrees | none |
| 0.3(1) fibre functor (sample) | simple `L_c`; object of length n | `Hom(L_c,I_b)=δ_{bc}𝕜`; `dim ω(X)=length X`; exact and nonzero on nonzero objects, so faithful | hypotheses of MotivesAndAlgebraicCycles §5.2 met; coalgebra is the pointed one | none |
| 0.3(2)–(4) (sample) | BS Lemmas 2.4, 2.16, 2.19, Cor. 2.20, Lemma 2.22 (BS lines 678, 904, 956, 975, 1009) | `A=(⊕Hom(P_i,P_j))ᵒᵖ`; enough projectives ⇔ `Ae_j` finite-dimensional; rows and columns of Cartan matrix finite ⇔ `P(b)`, `I(a)` finite length | agrees | none |
| 0.5 coend and cohom (sample) | `c_{rs}=[v^s⊗v_r]`; two evaluations `ev_θ`, `ev_φ` | `(ev_θ*ev_φ)(c_{rs})=Σ_u θ_{ur}φ_{su}=(φθ)_{sr}`; coaction coassociative: both `Σ v^t⊗w⊗c_{tu}⊗c_{us}` | agrees with BS (2.13)–(2.14), Lemmas 2.9–2.11 | none |
| 1.2 Check | `𝕜[x]/(x²)`, one negative stratum | `Δ₋=L`, kernel of `P↠L` is `L` in the same stratum | weak inequality needed; true | none |
| 2.2 three flags (sample) | BS Defs 3.35, 3.52, Thms 3.37, 3.39, 3.56; Check: `L^{(ℕ)}` and `⊕_i L_i` | first: `Ext¹=0`, `dim Hom(L,V)=∞`, fails; second: Hom dimensions 1, passes, infinite length | agrees | none |
| 2.5 Check and [E] locators | `𝔰𝔩₂`, `λ=−1`, nonintegral `λ` | `s·(−1)=−1`; `λ−s·λ=(λ+1)α` in root lattice iff `λ∈ℤ`; Lemma 15.3, Cor. 15.7, Lemma 15.9, §§16.2–16.3, Cor. 20.5(ii) exist as cited | true | none |
| 2.6 deletion (sample) | CI Lemma 3.2.4 (CI line 564); quiver `1⇄2` of 6.6 | quotient lfhw with images of (co)standards; `Ext²(L₂,L₂)`: 1 before deleting label 1, 0 after | agrees; no Ext invariance, as stated | none |
| 2.7 `refinedLE` | Lean type against BS Cor. 3.67 (BS line 2532) | `ρ b<ρ c ∨ (ρ b=ρ c ∧ inside b c)` on both sides | match | none |
| 3.1 Donkin definition | RV Def. 2.11.2 (RV line 842) | `π(λ)` finite; `C(π)` finite-dimensional, dual quasihereditary | agrees | none |
| 3.3 heredity cochains (sample) | RV Def. 2.11.1, Prop. 2.11.5; order `ℤ`; uncountable discrete labels | `(C_n/C_{n−i})^*` = annihilator of `C_{n−i}`; `ℤ` has no refinement of type `ω`; countable union of finite stages has countably many simples | agrees; README's lower-finiteness caveat is right | none |
| 3.4 comparison (headline, sample) | finite lower set `π`; CI Thm 3.1.3 | Serre subcategory on `π` is `comod C(π)` (BS Lemma 2.25); finite abelian iff `C(π)` finite-dimensional; highest weight iff dual quasihereditary | sound | none |
| 3.5 Check | dual numbers | Donkin `Δ=P/rad P`, dim 1; Dlab–Ringel `Δ=P`, dim 2 | agrees with RVGL2 Ex. A.3, A.8, Thm A.14 | none |
| 4.1 tiltings, boundedness (sample) | BS Thms 4.2, 4.18, Cor. 4.19, Def. 4.20, Lemma 4.21 | bottom `Δ_ε(b)`, top `∇_ε(b)`, stratum image `P_λ(b)` or `I_λ(b)`; matrix (4.11) row and column finite | agrees; `IsTiltingBounded` matches | none |
| 4.2 three constructions (sample) | BS Defs 4.24, 4.26, 4.33 | `A_T` opposite of `⊕Hom(T_i,T_j)`; coend = continuous dual of `End(T)ᵒᵖ`; multiplicities nonzero and finite | agrees | none |
| 4.3 table (headline, sample) | BS Thms 4.25, 4.27, 4.34, Cors 4.29–4.30, 4.35 | `FT=P'`, `F∇=Δ'`, `FI=T'`; `GT=I'`, `GΔ=∇'`, `GP=T'`; `F*⊣F`, `G⊣G*` | agrees | none |
| 4.4 stratum equivalences (sample) | BS (4.21)–(4.22), Cors 4.12, 4.32, Lemma 4.41 | `+`: `j'(i')^!Fij_*`, `j_*` exact; `−`: `j'(i')^*Gij_!`, `j_!` exact; models `Hom(jT_λ,−)`, `Hom(−,jT_λ)^*` | agrees; README's domain `𝓕(∇_ε)→𝓕(Δ'_{−ε})` corrects a slip in (4.22) | none |
| 4.5 rigidity and Check (sample) | BS Def. 4.36, Thms 4.37, 4.42; two-vertex cycle, `rad²=0` | `P(1)=[1/2]`, socle `L(2)`, so `P(1)≅I(2)`, `ν` swaps; `T_ε(b)=T₊(ν⁻¹b)` at negative sign | agrees | none |
| 5.1 based algebras (sample) | BS Defs 5.1, 5.12, 5.20, Thms 5.9, 5.17 | basis `yx`, vanishing unless `ρ(b)≤ρ(a)`, (εS9) basic stratum algebra | agrees | none |
| 5.3 three-factor bases (headline) | BS (S6)–(S7), Thms 4.45, 5.23, 5.24(1), Cor. 5.25(1); `Y(b,a)⊂Hom(T_b,T_a)` | nonzero needs `(T_b:Δ(a))≠0`, so `ρ(a)<ρ(b)`, i.e. `ρ(b)<ρ(a)` in the opposite order | agrees | none |
| 5.4 Check | `𝕜×𝕜`, one special index | `H` a basis, outer sets `{1}`; `ē_λ=1` not primitive, so (S7) fails and Def. 5.26 applies | true | none |
| 6.1 essential order (sample) | CI Def. 4.1.3, Lemma 4.1.4, Prop. 4.1.5 | generated by occurrences in `Δ(λ)` and `∇(λ)`; `≤` extends `≤e` | agrees | none |
| 6.2 upper finite rigidity (sample) | C §1.2.7 (1.1), §4.3.1; `λ` maximal for the first order | `[P(λ):L(λ)]=Σ_μ[Δ₂(μ):L(λ)]²=1`, so `P(λ)=Δ₂(λ)` | agrees | none |
| 6.3 zigzag | vertex `i` | `P(i)`: head `L(i)`, middle `L(i−1)⊕L(i+1)`, socle `L(i)`; standards `[i/i−1]`, `[i/i+1]`; kernel of `P(i)↠Δ(i)` is `Δ(i+1)` | sound | none |
| 6.4 matrix entries | positions `(i,i+1)`, `j−i≥N`, `i−j≥N` | `A/I_{N−1}`, `0`, `0`; MM §2 matrix | agrees | C01 on generality |
| 6.5 symmetry (sample) | MM Thm 4; `𝕜[t]/(t^m)`, `I_j=(t^j)`; `m=2` | positions `(i,j)`,`(j,i)` hold `A/I_s`, `I_{N−s}`; trace pairs `A/(t^j)` with `(t^{m−j})` perfectly; `m=2`: dims 2,1,1,0 = zigzag | agrees | none |
| 6.6 lemma and Check (headline) | quiver `1⇄2`, return path at 2 zero | `P(1)=[1/2/1]`, `P(2)=[2/1]`; `Ext²(L₁,L₁)=0`, `dim Ext²(L₂,L₂)=1`; `e₂Ae₂=𝕜` | agrees with CI Lemma 4.2.3, Prop. 4.2.2, Thm 4.2.1 | none |
| `SignedProjectiveAxiom`, three flag structures, `CoactionFactorsThrough` (Lean) | elaborated types against §§1.2, 2.2, 0.1 | `ρ b ≤ ρ c` on kernel factors; `a<b` cokernels; zero intersection as a factorisation property; range of coaction inside `M⊗D` | match | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | NonsymmetricTannakaReconstruction §1.4 | open pull request adding that roadmap, at its head | yes | `exists_ind_equivalence_comoduleCat`, restriction along `Ind.yoneda`, compactness, union of finite subcomodules |
| 0.3 | MotivesAndAlgebraicCycles §5.2 | on main | yes | `coalgebra_reconstruction`: any field, faithful functor to `FGModuleCat` preserving finite limits and colimits |
| 0.3 | ArtinAlgebras §§0.1–0.3, 1.5, 2.2 | on main | yes | Krull–Schmidt, projective covers, duality |
| 0.4 | StratifiedAlgebras Layer 0 | on main | yes | S0.4, strata at `isoModSerre` |
| 1.1, 1.2 | StratifiedAlgebras Layers 0–1 | on main | yes | S0.3, S1.2 (strict inequality), S1.3 |
| 1.3 | StratifiedAlgebras Layers 2–3 | on main | yes | S2.3, S3.1 |
| 2.4 | StratifiedAlgebras Layer 8 | on main | yes | S8.1 |
| 2.5 | LocallyAnalyticRepresentationsOfLocalGroups §§4.1–4.4 | on main | yes | category O for all weights, Verma heads, restricted duality |
| 2.5 | LieHighestWeight §§3.1, 7.1 | on main | yes | PBW; centre and Harish-Chandra |
| 2.5 | StratifiedAlgebras Layers 1, 8 | on main | yes | S1.1, S8.1 |
| 2.7, 3.1, 3.3, 5.4, 6.5 | StratifiedAlgebras Layer 2 | on main | yes | S2.1–S2.3 |
| 3.2, 4.1 | StratifiedAlgebras Layer 3 | on main | yes | S3.1 |
| 3.5, 6.1, 6.2 | StratifiedAlgebras Layer 4 (and 2) | on main | yes | S4.1–S4.3 |
| 4.3 | StratifiedAlgebras Layer 5 | on main | yes | S5.1–S5.3 |
| 4.3, 4.4 | GrothendieckEulerForms §0.5 | on main | yes | exact structure on extension-closed subcategories |
| 4.5 | ArtinAlgebras §2.2 | on main | yes | duality |

- Source locators checked against the text this round: 87 (BS 60, CI 13, RV 6, MM 3, C 2, RVGL2 3), plus the five locators into [E].
- Library declarations opened at the pin: `TauCeti.Comodule.convolutionActionEquiv` (`TauCeti/Algebra/Coalgebra/Comodule/Convolution/Finite.lean`), `TauCeti.Comodule.Hom.convolutionLinearEquiv` (`Convolution/Module.lean`), `TauCeti.FGComoduleCat.equivalenceFGModuleCat` (`Convolution/DualCoalgebra.lean`), `TauCeti.IsEssentialMono` (`TauCeti/CategoryTheory/Injective/Envelope.lean`, uniqueness only, no existence in a Grothendieck category), `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`, `TauCeti.VermaModule`, `TauCeti.irreducibleQuotient`, `TauCeti.vermaCentralCharacter_eq_iff`, the comodule `EnoughInjectives` instance; Mathlib `Set.Finite.lowerClosure` (`Mathlib/Order/UpperLower/LocallyFinite.lean`), `isoModSerre`, `isGrothendieckAbelian_ind` (`Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Indization.lean`), `CategoryTheory.Filtration`. No quasihereditary or stratified-category carrier in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 16 rows above, 15 on main and one at the head of the open pull request that adds its roadmap.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no upward or cyclic edge. The automatic checks all passed.
- Elaboration of `Suggested.lean`: clean, no warning (the file has no `sorry`: its one theorem, `refinedLE_trans`, is proved, and the README marks it as a check of the order). The elaborated type of each of the 12 declarations was compared with its README statement; the binders reported as dropped are only renamed universe levels. No sorried theorem to probe with one tactic.
- Headline theorems (§3.4, §4.3, §5.3, §6.6): none statable at the pins without a long encoding of strata, standards and quasiheredity; the module docstring names each with its missing carrier.
- Pull request text read against the head: title, 35 sections, the dependency on the NonsymmetricTannakaReconstruction pull request and the toolchain (`v4.37.0-rc1`) all agree.

Overlap check: read StratifiedAlgebras, TiltingTheory, AffineHighestWeightCategories, NonsymmetricTannakaReconstruction, MotivesAndAlgebraicCycles §5.2; reconstruction from a fibre functor is owned by MotivesAndAlgebraicCycles and cited; the ind-completion of comodules is owned by NonsymmetricTannakaReconstruction and cited; the finite theory stays with StratifiedAlgebras, the graded affine theory with AffineHighestWeightCategories (which names semi-infinite Ringel duality as not a prerequisite); a search of all roadmaps for quasihereditary coalgebras, heredity cochains, Schurian categories, tilting-boundedness and injective envelopes in ind-categories found no other owner.

Downstream use: the comparison of §3.4 (from the summary and the Raedschelders–Van den Bergh consumers), 7 clauses: algebraically closed field → Conventions; lower finite poset → Mathlib `LocallyFiniteOrderBot`; locally finite category → §0.3; lower finite highest weight → §2.1 with StratifiedAlgebras Layer 2; finite comodules → Tau Ceti `FGComoduleCat`; realization → §0.3(1) with MotivesAndAlgebraicCycles §5.2; `C(π)` and the Donkin condition → §§3.1–3.2.

Downstream use: lower-to-upper Ringel duality of §4.3, 5 clauses: tilting generator → §§4.1–4.2; locally unital `A_T` → §§0.3, 4.2; upper finite `(−ε)`-stratification → §2.1; the two ascending flag categories → §2.2 (`LowerAscendingCostandardFlag`, `UpperAscendingFlag`); the equivalence and object identifications → §4.3. Not written in Lean: no carrier for a stratified category at the pins, as the docstring says.

Source independence: 26 passages compared with 7 sources, none shared beyond formulas and forced lists of hypotheses; largest share BS, 41 of 72 bracketed citations; contents compared with BS: independent (Layers 0, 1–2, 4, 5 run in the order of its §§2–5, which the *Needs:* lines force since strata need the Serre quotients of §0.4, tiltings the flags of §2.2 and bases the tiltings of §4.1; Layer 3, Layer 6 and §§2.4–2.6 come from other sources, and its §§4.2, 4.7, 5.5 and 6 are not taken).
Research link: Layers 1–5 are the framework and theorems of Brundan–Stroppel (2024); Layer 3 is the quasihereditary coalgebra language in which Raedschelders–Van den Bergh (2017) state their Manin Hopf algebra theorem; §§6.1, 6.2 and 6.6 are Coulembier's (2020) uniqueness results. Rests on the README's references and the texts read.

## Not verifiable

- The published Memoirs version of [BS] and the journal versions of [RV], [CI], [C], [MM]: not read; all locators were checked in the arXiv versions the README says it cites.
- The two works under [D]: not opened; they are named only as the sources Raedschelders–Van den Bergh give for their Theorems 2.11.3–2.11.4, which their bibliography confirms.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in BS at Lemma 2.22, p. 19: the source says the envelope is a "Cartan-finite" Schurian category; it should be "Cartan-bounded", the property defined in the preceding paragraph; affects nothing.
- **Misprint** in BS at Definition 3.52, p. 43: the source says the objects with an ascending flag form a full subcategory of the category itself; it should be a full subcategory of its ind-completion; affects nothing.
- **Misprint** in BS at (4.22), p. 63: the source says the functor goes from finite standard flags to finite costandard flags of the dual; it should be from costandard flags to standard flags, as the next sentence's identifications show; affects nothing.
- **Misprint** in BS at §4.6, the paragraph after (S), p. 69: the source says quasi-Frobenius implies weakly symmetric implies symmetric; it should be the reverse chain; affects nothing.
- **Gap** in BS at Lemma 2.4, p. 13: the source says an essentially small category is equivalent to all modules over a locally unital algebra; it should drop essential smallness there, since the category of all modules is not essentially small; affects nothing.
- **Gap** in RV at Proposition 2.11.5, proof, p. 19: the source says any partial order on a countable set refines to a total order of the type of the natural numbers; it should be: any lower finite partial order on a countable set; affects the proof.

## For the human reviewers

- Merge order: §0.2 depends on NonsymmetricTannakaReconstruction §1.4, which exists only in open pull request #3786 (by another author, adding that roadmap); this pull request cannot merge before it.
- Licence: [E] is a set of course lecture notes on MIT OpenCourseWare, cited in §2.5 for comparison only; its locators were read and are correct, but I did not settle the courseware licence.
- Not tested: the wording and contents comparison with [BS], the source of 41 of 72 bracketed citations, used arXiv v4; the published Memoirs text was not read.
