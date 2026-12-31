# Review of LieSuperalgebras (pull request #10635 at 236c4a7)
**Verdict:** needs changes

**Summary.** Needs changes, for three reasons, none of which is a false statement: every statement I recomputed is correct, including all the bracket relations and form values of §3.5 (checked by machine for n = 1, 2, 3) and every Check. The three findings are that no target carries a source locator, that the Lean file states the osp(2|2n) classification without its uniqueness half, and that §0.3 plans the signed exchange of graded tensor factors without citing Mathlib's `TensorProduct.gradedComm` or the open MonoidalSupercategories roadmap, which owns the same structure. There are two small corrections and three format notes; nothing is left for a human beyond the usual check of the sources, which I could not read.

## R01 (P2) — No statement of the README carries a source locator, so none of its results can be checked against the literature it lists.

The seven works under References are each attached to a topic at most ("Kac modules and typical weights", "The construction in §5.5"), and two of them (Cheng–Wang, Musson) to nothing. Between the Summary and the References there is not one theorem, proposition, section or page number: not for the simplicity criteria of §1.2, the Poincaré–Birkhoff–Witt theorem of §2.2, the simplicity of the families in §§3.3–3.4, the two types of §3.7, the classification of §4.4, the criterion of §5.2, the construction of §5.5 or the generators of §3.5. A reader who wants to confirm that §5.2 is Kac's theorem with Kac's hypotheses, or that the generators of §3.5 are those of Zhang–Gould up to the stated normalisation, has to find the place in each source unaided, and a reviewer cannot tell a result taken from the literature from one derived here.

The repair is one locator per result, in parentheses at the claim: the theorem or proposition number in Kac 1977 for §1.2, §3.3, §3.4 and §3.7 and for the classification of §4.4; the theorem of Kac 1978 for §5.2 and the character formula of §5.6; the section of Scheunert for §2.2; the equations of Zhang–Gould 1990 for §3.5; the section of Gould 1989 for §5.5; and a place in Cheng–Wang or Musson wherever they are the source used (otherwise say what they are listed for). Where a statement is the roadmap's own derivation and not in a source (the third criterion of §1.2, the list of §3.6, the scaling argument of §5.3), say so in a clause.

## R02 (P2) — The Lean file states the classification for osp(2|2n) without uniqueness, so its acceptance test for that family does not test a classification.

§4.4 proves that every finite-dimensional simple module is isomorphic to exactly one `V(Λ)` or `ΠV(Λ)`, for both families, and the Summary names this as a headline. For gl(m|n) `Suggested.lean` has existence, exhaustion and `GlAction.Simple.iso_of_highest`. For osp(2|2n) it has `exists_osp_simple` and `OspAction.Simple.exists_highest` only (lines 226–235): nothing says that two simple `OspAction`s with highest weight vectors of the same weight and parity are isomorphic, and there is no `OspAction.Iso`. The statement is writable at the pins: I added, to a copy of the file, a theorem with hypotheses `hA : A.Simple`, `hB : B.Simple`, `hv : A.Highest l w p v`, `hw : B.Highest l w p x` and conclusion a linear equivalence commuting with `P`, `a`, `Ω`, `ψ` and `φ`, and it elaborates with `sorry` as its only warning.

Add `OspAction.Iso` and `OspAction.Simple.iso_of_highest` in the shape of the gl ones. The other half of "exactly one" (a simple module has only one highest weight and one parity: `A.Highest a b p v` and `A.Highest a' b' p' v'` in a simple `A` force `a = a'`, `b = b'`, `p = p'`) is in the Lean file for neither family; it would be natural to add it for both at the same time.

## R03 (P2) — §0.3 plans the signed exchange of tensor factors and its coherence without citing Mathlib, which has the exchange, or MonoidalSupercategories, which owns the symmetric monoidal structure on superspaces.

§0.3 asks to prove that `v ⊗ w ↦ (−1)^([v][w]) w ⊗ v` is an even isomorphism with square one satisfying the hexagon identities, and the Mathlib entry of the supplier contracts says "All signs … are targets here". The pinned Mathlib has this map and its involutivity: `TensorProduct.gradedComm` and `TensorProduct.gradedComm_symm` in `Mathlib/LinearAlgebra/TensorProduct/Graded/External.lean`, for families graded by any index with a map to `ZMod 2`, and `GradedTensorProduct` for the signed product of §0.3's first formula. The open roadmap MonoidalSupercategories (its Conventions and §0.1) owns "superspaces and superalgebras beyond Mathlib": the category of ℤ/2-graded modules with exactly this braiding as a symmetric monoidal category, together with the identification of an internally graded module with a graded object. As the text stands, an implementer of §0.3 proves the braiding and its hexagons a second time on another carrier, and the two roadmaps each own the same structure. The pull request's description states the boundary; the README does not name the other roadmap at all.

The smallest repair has two parts. Under "From Mathlib", cite `TensorProduct.gradedComm`, `TensorProduct.gradedComm_symm` and `GradedTensorProduct`, and state the exchange of §0.3 as their transport to an internal grading by `ZMod 2` (the target that remains is the transport, the action of `S_N` on tensor powers and the bases of `S^N` and `Λ^N`). In Scope and ownership, name MonoidalSupercategories §0.1 as the owner of the symmetric monoidal category of superspaces; then either cite that section for the hexagon identities (it becomes a supplier, and the description names it as one), or keep the hexagons here and say in one sentence that §0.3 owns only the formulas on internally graded spaces that the modules of Layer 1 use, so that the two texts do not both claim the category.

## C01 — §4.1 rebuilds the simple modules of the symplectic Lie algebra by restriction from gl_2n, although the pinned Tau Ceti has the theorem of the highest weight for semisimple Lie algebras.

The Summary says the ordinary theory "is already in the library in the form needed here", but the route of §4.1 for `sp_2n` (existence inside a `gl_2n`-module, necessity by `sl_2`, uniqueness by a diagonal submodule) uses only the `gl_n` classification, the simplicity of `sp` and complete reducibility. At the pin, `TauCeti/Algebra/Lie/HighestWeight/Existence.lean` has `TauCeti.exists_isHighestWeightVector_and_isDominantIntegral_of_irreducible` and `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, and `TauCeti/Algebra/Lie/HighestWeight/FiniteDimensional.lean` has `TauCeti.exists_isDominantIntegral_nonempty_lieModuleEquiv_irreducibleQuotient`, for any Lie algebra with nondegenerate Killing form, a Cartan subalgebra and a base. The statement of §4.1 in the coordinates `(λ | ω)` is a fair target; it would help an implementer if the route and the Tau Ceti contracts named these declarations, leaving as the work the identification of the diagonal Cartan subalgebra, the base `ε_i − ε_(i+1)`, `2ε_n` and the dominance condition `λ_1 ≥ … ≥ λ_n ≥ 0`.

## C02 — In the worked example "A family on a fixed space", "For these ω" can be read as the excluded integers, for which the sentence is false.

The preceding sentence ends with the integers `0, …, 2n` other than `n`, at which the weight is not typical; for those `ω` the module `V(0,…,0 | ω)` is a proper quotient of the Kac module and is not `Λ(K^(2n))`. Write "For typical ω".

## N01 — The README writes its mathematics in TeX between dollar signs throughout (about 1900 delimiters, from the first line of the Summary on); the house style is Unicode, with ASCII in code spans and displays as indented code blocks.

## N02 — `Suggested.lean` uses the namespace `LieSuperalgebras` where the form is `TauCetiRoadmap.LieSuperalgebras`; five theorems have no docstring (`SuperBracket.ι_injective`, `GlAction.Simple.exists_highest`, `GlAction.Simple.iso_of_highest`, `exists_osp_simple`, `OspAction.Simple.exists_highest`); and the module docstring does not say which results of the README are left out of the file and why (for instance the Kac module itself and the restriction theorem of §5.3).

## N03 — The README never names the Lean declarations (`SuperBracket`, `GlAction`, `OspAction`, `glAtypicality`), so §3.2, §3.5 and §3.6 cannot be matched to their formal counterparts without opening the file; a name in each of those sections would do.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 graded ⇔ P-stable; Check | K^(1\|1), line through e₁+e₂ | P(e₁+e₂)=e₁−e₂, not in the line | true | none |
| 0.2 supertranspose | matrix units, both parities | (X^T)_ba=(−1)^([a]([a]+[b]))X_ab; twice gives (−1)^[X]; str(id)=m−n | true | none |
| 0.3 S^N, Λ^N | V=K^(0\|1), N=2 | exchange on v⊗v is −1; S²=0, Λ^N a line | true | R03 (citation) |
| 0.4 dual basis of dual basis | a odd | ((−1)^[a]x_a, x^a)=(−1)^[a]·(−1)^[a]=1 | true | none |
| 1.1 three equal odd elements | Jacobi at x=y=z=q; char 2 with 3≠0 | 2[q,[q,q]]=[[q,q],q]=−[q,[q,q]], so 3[q,[q,q]]=0; polarisation gives 2×Jacobi | true; Lean needs only 3≠0 | none |
| 1.2 three criteria | I₁=0; I₁ projecting onto L₊ | [I₁,L₋]=[L₊,L₋]=L₀; I₁=0 gives [I₀,L₁]=0 | true | R01 |
| 1.4 double dual | x odd, v either parity | x·ev_v=(−1)^[x]ev_(xv); with (−1)^[v] the map commutes with x | true | none |
| 1.6 tensor of simples | a=0 (so_1), K alg. closed | K⊗S=S simple; Burnside needs alg. closed, stated | true | none |
| 2.2 PBW; Check | L=⟨z,q⟩, [q,q]=2z | q²=z; basis z^k, z^k q; odd exponent ≤1 | true; Lean has 2≠0, 3≠0 | R01 |
| 2.4 Casimir | [y,C] with structure constants | [y,x^a]=−(−1)^([y][a])Σc_ab x^b; the two double sums cancel | true for (x^a,x_b)=δ | none |
| 3.1 θ and Killing form | E_iμ, E_μi; m=n | E_μi^T=−E_iμ so θ(E_μi)=+E; Killing=−2str·str at m=n | true | none |
| 3.2 line χ_s | X_aa on χ_s | acts by (−1)^[a]s; str[X,Y]=0 | true | none |
| 3.3 simplicity | sl(1\|1), psl(1\|1), sl(1\|2) | centre a·1_m⊕b·1_n acts by a−b, zero only if (m−n)a=0; psl(1\|1) abelian | true as stated (m≠n; n≥2) | R01 |
| 3.4 osp simple | M=1,2,3,4; osp(1\|2) | dim 3\|2; M=2: [ψ_i,φ_j]=a_ij−δ_ijΩ spans L₀ | true | R01 |
| 3.5 generators | n=1,2,3 by machine | all 7 bracket families hold; span 8, 19, 34; rank of a_ij 3, 10, 21; (ψ_i,φ_j)=δ, (Ω,Ω)=−1, (a_ii,a_jj)=δ; form invariant | true | R01 |
| 3.6 item 5 and coordinates | gl(2\|2), osp(2\|2), general | (ρ,β_r)=0,−1,1,0 and 0,2; (ρ,ε_i−δ_μ)=m+1−i−μ; (ρ,δ±ε_i)=2n+1−i, i−1 | true; Lean indices shifted correctly | none |
| 3.7 type II ⇒ L₀ semisimple | central z | acts by c on L₁, 2c on L₀; [z,z]=0 forces c=0, z=0 | true | R01 |
| 4.4 classification; twists | gl(1\|1); θ-pullback | dim 1 iff λ+ω=0; E_ii acts by −ω′_(m+1−i)=λ_i | true | R01, R02 |
| 4.5 components; Check | natural module, m≥2 | lowest component (0\|1,0,…), dual (0\|0,…,−1) | true | none |
| 5.1 chain | gl(2\|1), osp(2\|2) | factors λ₂+ω, λ₁+ω+1; −λ−ω, λ−ω+2 | true | none |
| 5.2 criterion (headline) | natural gl(m\|n), osp(2\|2n) natural | (Λ+ρ,ε_m−δ₁)=0; osp n=1: −1, 1 typical, dim 4; n≥2: (δ−ε₂)=0 | true | R01 |
| 5.3 restriction | g=2^level | gXg⁻¹ = X, X/2, 2X on L₀, L₊, L₋ | true | R01 |
| 5.4 Casimir and Γ | μ=Λ−β; gl(1\|1) | C=Σhh+2h_ρ+2Σx_(−α)x_α; ½(β,2Λ−β+2ρ)=(Λ+ρ,β); Γ=λ+ω | true | none |
| 5.5 submodule model | weight of T₊⊗V₀(Λ−2ρ₁) | Λ−2ρ₁+2ρ₁=Λ; (ρ₁,α)=0 keeps dominance | true | R01 |
| 5.6 gl(2\|1) list | j=0,1; adjoint of sl(2\|1) | 4(j+1); (j+1)+j=2j+1; (j+1)+(j+2)=2j+3; adjoint 2+4+2=8 | true | none |
| Worked: osp(2\|2)≅sl(2\|1) | [ψ_i,φ_j], [Ω,ψ_k], [a₁₂,ψ₂] | 2E_ij+2δ_ijE_(1̄1̄) both sides; E_k1̄; 2E_11̄ | true | none |
| Lean `finrank_eq_iff` (both) | top = level zero by 4.5 | 2^(mn), 2^(2n) = 2^d; factors as in 3.6 with indices from 0 | agrees with README | none |

- Source locators checked against the text: 0 (the README has none; R01).
- Library declarations opened at the pin: 22 (14 of Tau Ceti, 8 of Mathlib), all present where the README places them; `LieAlgebra.hasTrivialRadical_iff_isKilling` confirms the equivalence the Conventions claim.
- Cross-roadmap citations on needs lines: none (every needs line cites Mathlib, Tau Ceti or this roadmap), so there is no table of supplier citations.
- Dependency check: `depcheck: 158 roadmaps, 1084 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (10). One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: no theorem closes; nothing is padding.
- Downstream use: classification (§4.4), 5 clauses: Lie superalgebra → §1.1; graded module, simple → §1.3, Lean `GlAction`, `OspAction`; finite-dimensional, K algebraically closed of characteristic zero → Mathlib; dominant weight → `TauCeti.IsGlDominantIntegral`, Conventions; uniqueness → §4.4, Lean for gl only (R02).
- Downstream use: Kac's criterion (§5.2), 4 clauses: Kac module → §4.3 (README only; Lean states it through dimensions); `(Λ+ρ,β)` → §3.6, `glAtypicality`; positive odd roots → §3.6; simplicity → §1.3.
- Overlap check: read UnitaryLieSuperalgebras, MonoidalSupercategories, RepresentationTheory/LieHighestWeight; UnitaryLieSuperalgebras and this roadmap agree on ownership (it owns star operations, forms and tensor-power constituents); the signed symmetric monoidal structure on superspaces is shared with MonoidalSupercategories, owner MonoidalSupercategories §0.1 (R03); ordinary highest-weight theory is the library's (C01).
- Filed text: none found.

Source independence: 0 passages compared with 0 sources (no text could be read legally); no source has a share of the locators, since there are none; contents not compared. The layer order (graded linear algebra, algebras and modules, enveloping algebras, families, highest weights, typical weights) is forced by the needs lines.
Research link: the classification and the typicality criterion are Kac's theorems (Kac 1977, 1978); the README's consumer UnitaryLieSuperalgebras uses them for the star representations of Gould and Zhang (1990). Rests on the README's references and its downstream section.
Scope: mainstream mathematics — Kac, Advances in Mathematics 26 (1977); Kac, Springer Lecture Notes in Mathematics 676 (1978); Cheng–Wang, AMS Graduate Studies in Mathematics 144 (2012). Venues verified by resolving the three DOIs to Elsevier, Springer and the AMS; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Kac 1977, Kac 1978, Scheunert 1979, Gould 1989, Zhang–Gould 1990, Cheng–Wang 2012, Musson 2012: no legal copy could be read (publisher pages are paywalled or refused the request), so no statement was compared with its source, in substance or in wording.
- The sampled targets (0.1, 1.2, 1.4, 1.6, 3.2, 3.4, 3.5, 4.4, 4.5, 5.1–5.6) were therefore checked by recomputation only; the rows above give the values.

Automatic checks set aside as false positives: the scan for leftover work markers flagged the word of three equal letters x in §2.2, which is the cube of a basis vector in the confluence argument and not a marker.

## Source issues

- none

## For the human reviewers

- Not tested: no cited source could be read, and the README has no locators, so wording and arrangement were not compared with Kac 1977 or any other source.
- The pull request's description offers an expert reader (an author of two cited papers) for the mathematics; whether to take that up is yours to decide.
