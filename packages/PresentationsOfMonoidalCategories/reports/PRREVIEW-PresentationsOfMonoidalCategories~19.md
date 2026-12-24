# Review of PresentationsOfMonoidalCategories (pull request #7890 at 69f3188)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 366 changed lines since `1fa9a99`. This head repairs every remark of the previous review: Layer 7 now cites only declarations the pinned Tau Ceti has, and I checked the new identification of the two partial traces of the braiding against the library's definitions. I recomputed the statements and Checks of the seven new sections and of Layer 7 (all hold), and ran the dependency check, the section check and the elaboration. One finding remains: the comparison theorem of 4.8, for one base ring, can be stated at the pins, but `Suggested.lean` omits it and gives a reason that does not apply to it (R01). There is one format note, and nothing is left for a human to decide.

## R01 (P2) — The comparison theorem of 4.8 over one ring is statable at the pins, but `Suggested.lean` omits it, and the reason its docstring gives does not apply

`Suggested.lean` is the roadmap's acceptance test, and the theorem the change is built around, which the overview calls "the comparison theorem", has no Lean form. The module docstring lists "the comparison of braided categories on generators (4.8)" among the statements "about the constructed category `FSymbols.Model P`". That is right for the form along a ring homomorphism `σ`, which passes through the base-changed model. It is not right for the case `R = R'`, `σ = id`, which is the statement the overview gives: its hypotheses and its conclusion, "an `R`-linear braided equivalence `C ≌ D` sending `S_a` to `T_a`", mention no model. (The docstring's wording follows a suggestion of the previous review, which did not test whether 4.8 can be stated; I tested it now.)

I wrote the statement in the form of the file's own `existsUnique_fSymbols` and `existsUnique_rSymbols`, with no new definition, and it elaborates against the pinned Mathlib with `sorry` as the only warning:

```lean
theorem braidedEquiv_of_generators {D : Type u} [Category.{w} D] ... [BraidedCategory C]
    [BraidedCategory D] {T : ι → D} -- split-family hypotheses on S and on T, as in 2.2
    (N : FusionRules ι) (G : Set ι) (hG : ∀ d, d = N.unit ∨ N.Reach G d)
    (φ : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (S a ⊗ S b ⟶ S c))
    (φ' : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (T a ⊗ T b ⟶ T c)) -- both normalized
    (F : ∀ a b v d, Matrix (N.Left a b v d) (N.Right a b v d) R)
    (Rm : ∀ v w c, Matrix (Fin (N.N v w c)) (Fin (N.N w v c)) R)
    -- hF, hF': for v ∈ G, `F a b v d` expresses the left family in the right one, for φ and for φ'
    -- hR, hR': for v, w ∈ G, `Rm v w c` expresses φ, resp. φ', in the braided basis
    : ∃ (E : C ≌ D) (_ : E.functor.Braided) (_ : E.functor.Linear R),
        ∀ a, Nonempty (E.functor.obj (S a) ≅ T a) := sorry
```

The smallest repair is to state this case in `Suggested.lean`, and to let the docstring say that only the form of 4.8 along a ring homomorphism is not stated, because it passes through the model. The two data statements it rests on (1.5 and the R-symbol half of 4.6) are statable on `FSymbols` and `RSymbols` in the same way as the reductions of 1.4 and 4.4; stating them as well is the author's choice.

## N01 — The first bullet of 7.1 uses cyclicity of the traces, which its *Needs:* line does not name

"Trace on a product" (7.1) follows from the completeness relation, additivity and `tr(g ≫ h) = tr(h ≫ g)`. The pinned Tau Ceti has these as `TauCeti.leftTrace_comm`, `TauCeti.rightTrace_comm`, `TauCeti.leftTrace_sum` and `TauCeti.rightTrace_sum` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Trace.lean`); the *Needs:* line of 7.1 and the "From Tau Ceti" contracts could name them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 third slot (proof) | pentagon at `(A,B,w,v,E)` | `F^{pwv}_E`, `F^{Atv}_E`, `F^{Bwv}_s` third index `v`; `F^{ABw}_q` third `w`; inverting block `F^{pwv}_E` leaves `F^{ABr}_E[(p,i₁,l),(s,m,n)]` | True | none |
| 1.5 first slot (proof) | pentagon at `(w,v,C,D,E)` | `F^{wvC}_q`, `F^{wtD}_E`, `F^{wvr}_E` first index `w`; `F^{vCD}_s` first `v`; inverting `F^{wvr}_E` leaves `F^{pCD}_E` | True | none |
| 1.5 Checks | `ℤ/2`; `(ℤ/2)²`, `G={(1,0)}` | pentagon at `(1,1,1,1)` gives `ω²=1`, so `2` fails; `(−1)^{a₂b₂c₂}`: `c₂=0` gives 1, `(0,1)³` gives `−1` | True | none |
| 2.5 splitting matrix | `Lˢ_x ≫ α ≫ R_{y'}` two ways | `G[x,y']` and `F̄[y',x]`; so `G = F̄ᵀ` | True | none |
| 2.5 `Cᵒᵖ` | Mathlib associator on `Cᵒᵖ` | `Lˢ_x ≫ α = Σ F^op[x,y] Rˢ_y`, so `F^op = F̄ᵀ` | True | none |
| 2.5 Fibonacci Check | `a = φ⁻¹` | `F̄ᵀ = [[a,1],[a,−a]]`; `diag(φ,1)·F·diag(φ⁻¹,1) = [[a,aφ],[φ⁻¹,−a]]`, equal | True | none |
| 2.5 `ℤ/3` Check | `ζ^{a[b+c≥3]}` | `a=1`: `ζ`; `a=2`: `ζ²·ζ² = ζ`; gauge factor `∏_j g(a,j)g(a+j,a)/(g(j,a)g(a,j+a)) = 1` | True | none |
| 2.6 matrix convention | `f ≫ g ≫ φ''_p` | `Σ M(g)[p,p'] M(f)[p',p'']`, so `M(f≫g) = M(g)M(f)` | True | none |
| 2.6 Two edges | `g ≫ L_x` expanded by `F`, then `F̄` | `Σ_l F[x,(f,k',l)] F̄[(f,k,l),x']`; `ℤ/2`, `f=0`: `1·1` | True | none |
| 2.6 Comparison of towers | block `c`, level `m` | `U_c` with `(⊕H_b⊗I)⁻¹U_c` in the commutant `⊕_b I⊗Mat_{N_bc}`; free where `p_{m−1}(b)=0` | True | none |
| 2.6 generating morphisms | closure of `{g : M(S_a◁g) = M(S'_a◁Φg) ∀a}` | closed under `≫`, sums, `−▷V^k` (last edges), `V^k◁−` (first edges, blocks `M(S_b◁g)`) | True | none |
| 2.6 path count Check | Fibonacci, `[[0,1],[1,1]]^n` | `(u,u)` entries `1,0,1,1,2` for `n=0..4` | True | none |
| 4.5 reversal | `β_ba ≫ φ^{ab}_i` | `Σ_j R̄^{ba}[i,j] φ^{ba}_j`, so `R^{rev,ab} = (R^{ba})⁻¹` | True | none |
| 4.5 splitting, `Cᵒᵖ` | `ψ_i ≫ β ≫ φ_{j'}`; Mathlib `β^op_{X,Y} = (β_{Y,X}).op` | `B[i,j'] = R̄^{ab}[j',i]`; Mathlib's structure: `(B^{ba})⁻¹ = (R^{ba})ᵀ` | True | none |
| 4.5 `A₄`, `ℤ/3` Checks | `g=[[1,1],[0,1]]`; `ζ^{a(a+b)}` | `gRg⁻¹ = [[1,−2],[0,−1]]`; hexagon ratio `ζ^{−a²} ≠ 1`, `ζ^{ab}` bicharacter | True | none |
| 4.6 categories | retract `i, r`; tensor | `β_{X,Y} = (X◁i) ≫ β_{X,Y'} ≫ (r▷X)`; hexagon gives `β_{X,Y⊗Z}` | True | none |
| 4.6 R-symbols | forward at `a=v`, then reverse | `R^{vw}` gives `R^{vf}`, `f∈S(G)`, then `R^{ef}`, `e∈S(G)`; Check: `(−1)^{a₁b₂}` is `1,1,−1` | True | none |
| 4.7 | `ℤ/5`, `a↦2a`; semion | `ζ^{4ab} = ζ^{−ab}` (reverse); at `a=b`, `ζ^{4a²} ≠ ζ^{a²}`; `i ≠ −i`, gauge-invariant | True | none |
| 4.8 | `ℤ/2`, `G={1}`; scratch statement | pairs `(1,±1), (−1,±i)` distinct; `σ=id` case elaborates with no new definition | True; statable | R01 |
| 7.1 double braiding | `β_ab ≫ β_ba ≫ φ_i` | `M_c = R̄^{ba}R̄^{ab}`; balancing: `θ_c θ_a⁻¹ θ_b⁻¹` | True | none |
| 7.1 right partial trace | `θ_X = φ_X ≫ u_X⁻¹` with the library's formula for `u_X⁻¹` | after naturality in `φ_X`: `(X◁η) ≫ (β_{X,X}▷Xᘁ) ≫ (X◁ev)`, the inner term of the library's identity | True | none |
| 7.1 left partial trace | `ℤ/n`, bicharacter `c`, pivotal `χ`; symmetric case | `χ(a)⁻¹c(a,a)` on both sides (`θ_ā`); formula independent of `φ`; symmetric `φ=u`: `u_X` both sides | True | none |
| 7.1 twist Checks | `ℤ/3`; Fibonacci | `θ_a = ζ^{−a²}`, `ζ^{−2} = θ_2θ_1⁻²`, with `R`: `ζ² ≠ ζ`; `ζ²−φζ = ζ²+ζ³+ζ⁴ = −1−ζ = ζ³φ` | True | none |
| 7.1 reversal | `ℤ/3`; Fibonacci | `R^{aa} = ζ^{a²} = θ_a⁻¹`; `ζ⁻²−φζ⁻¹ = θ_τ⁻¹φ` | True | none |
| 7.2 formula and Checks | `ℤ/3`, semion, Fibonacci | `ζ^{−2ab}`, with `R`: `ζ^{2ab} = S_{a,−b}`; `θ_1 = i`, `S_11 = −1`; `S_ττ = ζ⁴(1+ζ³φ) = −1` | True | none |
| 7.2 comparison | library definitions | `leftTrace`, `rightTrace` exist at the pin; equal to `Σ_c d_c tr M_c` by the first bullets of 7.1 | True | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PivotalSpherical §3.3 | yes, main | yes | dual bases of a split simple family |
| 2.6 | PivotalSpherical §3.3 | yes, main | yes | the isomorphism `⨁ (S i ⟶ B) ⊗ (T ⟶ F.obj (S i)) ≅ (T ⟶ F.obj B)`; the dual form is the same statement in `Cᵒᵖ` |

- Previous findings: R01 repaired (7.2 "Comparison" now reads "`S_ab` is `TauCeti.leftTrace ((β_ …).hom ≫ (β_ …).hom)`"; no `sMatrix` remains); R02 repaired (7.1 cites `TauCeti.leftTrace_tensorObj`, `TauCeti.rightTrace_tensorObj` and says which partial trace is `θ_X`); C01 answered in the docstring, whose claim on 4.8 is R01; C02, C03, C04, N01, N02 repaired.
- Downstream use: 4.8 at `σ = id`, 8 clauses: `C`, `D` braided linear → Mathlib; split families → PivotalSpherical §3.3; `N`, `G`, `S(G)` → 0.1, 1.4; fusion bases → 2.2; F-condition → 2.2, 1.5; R-condition → 4.2, 4.6; equivalence → 2.3, 4.2; braided, linear → Mathlib `Functor.Braided`, `Functor.Linear`.
- Source locators checked against the text: 6. EGNO Definition 8.1.4, (8.3), printed p. 195; Definition 8.10.1, (8.32), p. 216; Proposition 8.13.8, (8.48), p. 225; Kitaev (211) and (213), p. 82, and (216), p. 83. Of the seeded sample, 1.5, 2.6, 4.5, 4.6, 4.7 and 7.1 lie in changed text; 1.5, 2.6, 4.6 and 4.7 cite no source.
- Library declarations opened at the pins: Tau Ceti `leftTrace`, `rightTrace`, `leftTrace_comm` (`Pivotal/Trace.lean`), `leftTrace_tensorObj`, `rightTrace_tensorObj` (`Pivotal/Tensor.lean`), `balancedOfBraidedPivotal` (`Pivotal/Balanced.lean`), `drinfeldIso_inv_eq` (`Rigid/Drinfeld.lean`), `pivotalExactPairing_evaluation` (`Pivotal/Basic.lean`), `SphericalCategory` (`Pivotal/Spherical.lean`); Mathlib `reverseBraiding`, the braiding on `Cᵒᵖ`, `monoidalCategoryOp`, `AlgEquiv.eq_linearEquivConjAlgEquiv`, `Matrix.transpose_mul`.
- Record: no layer or item of the README at the merge base is removed or renumbered (0 headings removed, 11 added); no file outside the folder changes.
- Automatic checks: all passed. Dependency check: `depcheck: 106 roadmaps, 479 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. Citation signs: 0 problems. `Suggested.lean` elaborates with five `sorry` warnings only.
- Fingerprints: 34 units classified `editorial`; each changed only through the overview's layer guide, so what they require is unchanged. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read OcneanuRigidity, PivotalSpherical, BraidedFusionAndModularData. The S-matrix of a braided spherical fusion category and its modular identities are owned by BraidedFusionAndModularData (1.1, 3.3); its coordinate formula on a model is owned here, as that roadmap's contract "From PresentationsOfMonoidalCategories" delegates. The twist of a braided pivotal category is Tau Ceti's. Nothing else is shared. The open revision of this roadmap by the same author conflicts textually; the description states the order rule.

Source independence: changed passages only; 7 passages compared with 2 sources (EGNO Definitions 8.1.4 and 8.10.1, Proposition 8.13.8; Kitaev (211), (213), (216)), none shared beyond forced formulas; largest share Kitaev; Layer 7 is added, and its contents were compared with Kitaev's Appendix E: independent.

Research link: Layer 7 gives the twist and S-matrix of a model through its F- and R-symbols (Kitaev 2006, (211), (216); EGNO 2015, Proposition 8.13.8), the inputs of BraidedFusionAndModularData's modular identities. 4.8 is the recognition of a braided category from generator data, as in Tuba–Wenzl 2005. Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006); EGNO, AMS Mathematical Surveys and Monographs 205 (2015); and the generator recognition of Tuba–Wenzl, J. reine angew. Math. 581 (2005). Venues verified on the arXiv abstract pages and EGNO's AMS notice; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
