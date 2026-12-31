# Review of PadicFamilies (pull request #10603 at 2673cfe)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `22d6af4`. The previous finding is repaired: ordinary traces preserve the ordinary image but introduce the factor `p^{d(b−a)}`, so their inverse limit is zero; the adjoint compatibilities and twisted towers withstand the local matrix and pairing checks. The changed sections, affected Layer 5 uses, supplier citations, fingerprints, description and automatic checks leave no blocking finding. There is one small correction concerning untouched text, no format notes, and no additional decision for the human reviewers beyond final approval.

## Deferred findings

- D01 — resolved: the note for PadicFamilies.5.5 now gives the trace factor and zero inverse limit, rather than claiming failure to preserve the image.

## C01 — Untouched text: ClassicalSerreModularity §I.1 still forms both ordinary towers using plain traces

The ordinary-control paragraph in `TauCetiRoadmap/ClassicalSerreModularity/README.md`, line 307, defines the limit “under trace” and says “the adjoint-action version has the same assertions”. With the conventions of PadicFamilies §5.5, plain traces on the images of `e` have zero inverse limit: for fixed `a`, its coordinate lies in every `p^{d(b−a)}eH⁰(X(U_a),𝒪)`. The separate pull request already identified in the description should distinguish the two projectors and use §5.5's twisted traces for `M⁺_∞`. This is the previous review's C02, unchanged and nonblocking; it asks for no edit in this pull request.

## Verified sound

Here `g=diag(1,p)`, `h_j=(1,j/p;0,1/p)`, `n_c(j)=(1,0;p^c j,1)`, and `V_c=U_a∩U⁰_c`. Rational matrix tests describe one local factor; global counts multiply over the places above `p`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 inverse-coset action | Singleton central coset `z`; trivial coefficients | Roadmap: `f(xz⁻¹)`; supplier slash: `f(xz⁻¹)` | Same convention | none |
| §5.2 representatives for `g⁻¹` | `p=3`, `c=1,2`; maximal level excluded | Positive levels: 3 representatives `h_0,h_1,h_2`; maximal level: 4 | Level restriction necessary and stated | none |
| §5.2 representatives for `g` | `p=3`, `c=1,2` | Lower entries of `n_c(j)g`: `0,3,6` versus `0,9,18`; each gives 3 cosets | Level dependence retained | none |
| §5.2 pullback commutes with `T₀(p)` and `e` | `a=1,b=2,p=3` | Both composites: `Σ_{j=0}² f(xh_j)`; factorial powers give the same limit | Holds | none |
| §5.2 trace commutes with `T₀(p)⁺` | `(p,a,b)=(2,1,2),(3,1,2),(3,2,3)` | Two coset lists have sizes `16=16`, `81=81`, `81=81`; every coset matches exactly once | Holds; `p=2` tests local algebra only | none |
| §5.2 trace commutes with `e⁺` | Finite coefficients, then complete coefficients | `tr·(T_b⁺)^{n!}=(T_a⁺)^{n!}·tr`; limits give `tr·e_b⁺=e_a⁺·tr` | Holds | none |
| §5.2 new Check on pulled-back forms | `p=3,a=1,b=2,j=2` | `g⁻¹n_2(2)g=n_1(2)=(1,0;6,1)`; both formulas give `3f(xg)` | Holds | none |
| §5.2 failure to preserve the adjoint ordinary image | Primitive ordinary `f` over `𝒪`; `b>a` | `T_b⁺(pullback f)≡0 mod p`; an ordinary primitive vector has nonzero image under invertible `T_b⁺ mod p` | Pullback cannot preserve the whole image | none |
| §5.2 failure of trace commutation with `e` | Perfect finite-level pairings; nonzero adjoint ordinary part | Transposes: `(e_a tr)ᵗ=ιe_a⁺`, `(tr e_b)ᵗ=e_b⁺ι`; these differ by preceding row | Holds with stated hypotheses | none |
| §5.5 adjoint ordinary module notation | A finite-level operator `T` | Action of `e` on the plus module: `lim(T⁺)^{n!}=e⁺`; its image is `im e⁺` | Matches SW p. 34 | none |
| §5.5 normalizer `w_a` | `u=(α,β;γ,δ)∈U_a` | `w_a u w_a⁻¹=(δ,γ/p^a;p^aβ,α)∈U_a`; `w_a²=p^a I` | Holds | none |
| §5.5 twisted pullback | `p=3,a=1,b=2`; `b=a` | `w_b⁻¹w_a=diag(1/3,1)`; at equal levels it is `I` | Formula and identity transition agree | none |
| §5.5 composition of twisted pullbacks | Levels `1,2,3`, `p=3` | `diag(1/3,1)²=diag(1/9,1)`; direct `1→3` gives the same matrix | Defines a tower | none |
| §5.5 exchange of ordinary images by `τ_a` | `g=diag(1,3)`, `a=1,2` | `w_a g w_a⁻¹=diag(3,1)=3g⁻¹`; finite central permutation has invertible factorial limit | Exchanges `im e⁺` and `im e` | none |
| §5.5 twisted Hecke compatibility | `p=3,a=1,b=2,j=2`, `δ=diag(1/3,1)` | `δ n_1(2)=n_2(2)δ=(1/3,0;6,1)`; `δg=gδ` | Termwise equality; away places commute | none |
| §5.5 diamond compatibility | Diagonal `t=diag(u,v)` | `δt=tδ=diag(p^{a−b}u,v)`; away-place components have disjoint support | Preserves the Hecke-module tower | none |
| §5.5 transpose of twisted pullback | Pairing-preserving permutations `τ_a,τ_b` | `(τ_b⁻¹ιτ_a)ᵗ=τ_a⁻¹trτ_b`; both sides are the declared twisted trace | Holds | none |
| §5.5 factorization of trace | Local `p=3,a=1,b=2` | `[U_a:U_b]=27`; `[V_b:U_b]=9`, `[U_a:V_b]=3`; `9·3=27` | Both successive sums give the original trace | none |
| §5.5 diagonal averaging commutes with `T₀(p)` | `t=diag(4,7)`, `p=3`, `j=0,1,2` | Residues permute by `j↦(4/7)j≡j mod 3`; both sums have the same three terms | Holds without normality of `U_b⊂U_a` | none |
| §5.5 intermediate level drop | `(p,a,c)=(3,1,2),(3,1,3),(5,2,3),(3,2,4)` | `h_{j′}⁻¹uh_j∈V_c`: 840 exact tests, zero failures; `j′=(αj+β)/(γj+δ) mod p` | Matrix identity proves claimed level drop | none |
| §5.5 index and trace factor | `d=2,p=3,b−a=0,1,2` | `#(𝒪_F/3)=9`; index and multiplier: `1,9,81` on both sides | Repairs previous R01 | none |
| §5.5 ramified-prime convention | Local ramification `e_v=2,f_v=1`, `p=3`, `b−a=2` | `#(𝒪_v/3)=9`; index `9²=81`, not the uniformiser-level value `3²=9` | Rational-prime level retained | none |
| §5.5 zero inverse limit under plain traces | Fixed `a`; `𝒪` finite over `ℤ₃`, `d=2` | Every coordinate lies in `∩_n 3^{2n}eH⁰_a=0`; compatible zero sequence gives `0` | Holds by separation and finite freeness | none |
| §5.5 both dualities | Zero module; finite-level rank-one paired factors | Duals: `Hom(0,K/𝒪)=0`; `Hom_𝒪(K/𝒪,K/𝒪)=𝒪`; twisted maps are transposes | Limit duality preserved | none |
| Affected §5.4, ordinary level collapse | Ramified local `p=π²`, levels `a=2,1` | `g n(π²) g⁻¹=n(π⁴)` for `g=diag(1,π²)`; with `π` instead the entry is `π³` | Consistent with corrected convention | none |
| Affected §5.6, freeness of both towers | Projective rank `r`; `τ` and diamond inversion/swap | Twisting by the group automorphism preserves projectivity; weight-algebra free rank remains `r` | Twisted transitions preserve the assertion | none |
| Affected §5.7, finiteness | Finite free covering tower of rank `r` | `End_Λ(Λ^r)` has rank `r²`; faithful Hecke image remains finite and torsion-free | Unchanged `M_∞` supplies the same argument | none |
| Affected §5.8, arithmetic weight | `μ=0,1` | Stated and SW Prop. 3.7 weights: `2,3`; the `T_∞` and its first tower are unchanged | No change in specialization | none |
| Affected §5.14, period module | Free rank-one local Hecke factor; unit `u` | A basis change multiplies the generator by `u`; inverse trivialization multiplies by `u⁻¹` | Twisted tower supplies the same conditional period comparison | none |
| C01, untouched ordinary-control sentence | `d=2,p=3`, plain traces on `im e` | Coordinate lies in `3^{2n}𝒪` for every `n`, hence is `0`; intended nonzero ordinary control is lost | Separate correction remains | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes, line 1734 | yes: finite class sets, forms, restriction and trace | Slash uses `φ(gδ⁻¹)`; trivial coefficients give the new formula. |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes, line 2348 | yes: refinement fibres and their representatives | Does not assume normality. |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16a | yes, line 2312 | yes: maximal orders and finite-place splittings | Applied at exponent zero. |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.1 | yes, line 2774 | yes: centre-quotiented class set | The open-level class set remains distinct. |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.6 | yes, line 2874 | yes: split good-place Hecke operators | Its inverse-coset transport is explicit. |
| 5.5 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes, line 1734 | yes: restriction, trace, finite free trivial-coefficient forms | `tr∘res=[U:U′]`. |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes, line 2348 | yes: level-refinement maps and fibres | Same class-set conventions. |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.5 | yes, line 2862 | yes, with the stated central-character comparison | Unit stabilizer orders and the coefficient pairing remain required. |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.4 | yes, line 2850 | yes: neat levels and integral base change | No automatic small-prime neatness assumed. |

- Previous R01 — repaired: §5.5, line 2713, now says “the inverse limit of the `eH⁰(X(U_a), 𝒪)` along the traces is zero”; line 2717 supplies the intermediate-level argument verified above.
- Previous C01 — repaired: the description now says “the trace maps the image of `e`” into the stated power of `p` times that image; the corresponding record note is corrected too (D01).
- Previous C02 — not repaired: the same sentence remains in ClassicalSerreModularity §I.1; it is this report's nonblocking C01.
- Sources: SW §3.1 pp. 28–30, §3.2 pp. 31–37, including Prop. 3.3, Cor. 3.4 and Prop. 3.7, read in the legal Numdam text; 3 affected seeded targets (§§5.4, 5.7, 5.8), plus §§5.2, 5.5, 5.6; the other 12 seeded targets are outside this change.
- Libraries: opened `TauCeti.levelTrace` (TauCeti/GroupTheory/DoubleCoset/WeightedPairing.lean:189), `TauCeti.stabilizerWeightedPairing_levelTrace` (same file:309), and Mathlib `CharacterModule` (Mathlib/Algebra/Module/CharacterModule.lean:42); generic traces and algebraic characters do not supply these arithmetic towers.
- Checks: every worker check passed, including the targeted build and supplier-gap check; fresh dependency output `depcheck: 157 roadmaps, 1120 edges, 0 problem(s)`; fresh section output `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`; direct Lean elaboration and six `#check @name` probes succeeded with only the three existing `sorry` warnings, and no needed binder loss was identified.
- Record: all 186 headings, including 8 layers, and all 6 Lean declarations are preserved; §§5.2 and 5.5 correctly read as `strengthened`; `core = true` is present; no change outside the two authorized folders and their record.
- Filed text: none found.

The README headlines are the locally finite ordinary decomposition, perfect-complex splitting and representative independence; ordinary Hecke control; period freeness and interpolation; eigenvariety construction and classicality; critical eigensymbols; family reciprocity and divisibility; and totally real freeness and control. The changed arithmetic towers have no native carriers at the pins and are explicitly covered by the module docstring's omission of Layer 5 signatures. This change adds no Lean declaration or headline; the three existing algebraic signatures are unaffected.

Downstream use: §5.5's duality, 6 clauses: class sets and level maps → GL2AutomorphicRepresentationsAndTransfer §R17.3.8b; projectors → §§5.2, 0a.2, 0a.14; adjoint pairing → HilbertModularVarietiesAndShimuraCurves §§R18.3.4–R18.3.5 and the finite-central-fibre comparison; twisted transitions → §5.5's explicit conjugations; Hecke action → §5.3; duality of limits → the transpose identities and finite-level duality. Sections 5.6 and 5.14 use the resulting twisted tower; the first tower supplying §§5.7–5.8 is unchanged.

Overlap check: read ModularSymbolsPadicLFunctions (main and #6810), AutomorphicGaloisRepresentations (main and #3027, #4629, #6810), and OrdinaryAutomorphicFormsAndModularityLifting (main, #10191 and this head). Single-weight symbols belong to ModularSymbolsPadicLFunctions; classical Galois comparisons to AutomorphicGaloisRepresentations; ordinary quaternionic towers to PadicFamilies; arithmetic pairing/trace refinements to OrdinaryAutomorphicFormsAndModularityLifting, whose §1.5 agrees with the changed convention. No new competing owner or dropped cited id was found. The #3027 conflicts listed elsewhere do not touch this folder's changed sections; the description already specifies rebasing whichever shared-folder revision merges second. ClassicalSerreModularity's inherited overlap is represented by C01, not a new blocker.

Source independence: changed passages only; 6 passages compared with 1 source, SW pp. 28–35: the action, adjoint projector, plus-module convention, twisted maps, trace compatibility and corrected trace-factor route. No copied prose or reused data found; the forced formulas are shared. SW has both labelled source-locator citations in the two reviewed sections (2 of 2). Arrangement comparison is unnecessary because no layer is added, removed or reordered; its contents page was nevertheless readable.

Research link: Layer 5 develops the nearly ordinary quaternionic towers behind Hida's freeness theorem and Skinner–Wiles' residually reducible modularity argument (1999). The README names this application, and SW §3.2, Proposition 3.3 and Corollary 3.4, supplies the freeness-to-Hecke-finiteness connection.

Scope: mainstream mathematics — the change corrects two sections and adds no section, target or source; Layer 5 rests on Skinner–Wiles, Publ. Math. IHÉS 89 (1999) 5–126 (venue read from the Numdam scan's title page) and Hida 1989; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- SW's slash formula on p. 28 and equation (3.1) on p. 29 are garbled in the text extraction; page-image rendering was unavailable. The convention was cross-checked with SW p. 30, pullback compatibility on p. 31, and GL2AutomorphicRepresentationsAndTransfer §R17.3.8b.

## Source issues

- **Error** in SW at §3.2, p. 35: the source says level trace intertwines both the Hecke action and its adjoint; it should be restricted to the adjoint at `p`; the original action fails when the ordinary part is nonzero at perfect-pairing levels; affects a stated result.

## For the human reviewers

- none
