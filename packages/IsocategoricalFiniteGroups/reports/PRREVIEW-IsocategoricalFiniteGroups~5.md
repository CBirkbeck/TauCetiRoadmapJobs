# Review of IsocategoricalFiniteGroups (pull request #7021 at 8b49b62)
**Verdict:** needs changes

**Summary.** Changes are needed for two cocycle issues: the parabolic formula required from the cited source fails the cocycle identity, and the coboundary convention must be reconciled with Mathlib before the stated grouplikes are correct. Both previous blocking findings are repaired. There are three small corrections and one format note; no additional scope or licence decision is needed from the human reviewers.

## R01 (P2) — The parabolic cocycle calculation required in §3.2 is false as printed in the cited source

An implementer cannot prove the required “cocycle and restriction calculations of Lemma 4.2” in `TauCetiRoadmap/IsocategoricalFiniteGroups/README.md`, line 324, using [EG]'s displayed formula on the whole parabolic. In arXiv v1, equations (8)–(9), printed p. 10, identify the character-valued function with the additive covector `χ(u,v) = (u₁₁v₁₁,u₂₂v₂₂,u₃₃v₃₃)`. They set `β̃(u₁l₁,u₂l₂)=χ(u₁,l₁u₂l₁⁻¹)`.

Take `n=3`, `l=I+E₁₂`, `u=E₁₁`, and `v=E₂₂`. The conjugation action on forms is `l·B=l⁻ᵀBl⁻¹=lᵀBl`. Thus `diag(l·u)=(1,1,0)` and `diag(l·v)=(0,1,0)`. At the triple `(l,u,v)`, the cocycle identity gives `β̃(l,u)+β̃(lu,v)=e₂*`, whereas `l·β̃(u,v)+β̃(l,uv)=0`. This is within the required range `n≥3`.

Keep the nonvanishing target, but replace the instruction to reproduce that calculation with the full cochain expression `z(pq)/(z(p)z(q)^p)`, identify its values in `Y*`, and prove its cocycle law there. Retain the diagonal formula only for restriction to `U×U`. The omitted correction is already visible here: the full expression gives `β̃(l,u+v)=e₂*`. Record the source error and this negative control beside the repaired calculation.

## R02 (P2) — The coboundary sign in §1.3 is incompatible with §1.4 under the cited Mathlib convention

The equation “`d z(g)=J^gJ⁻¹`” in `TauCetiRoadmap/IsocategoricalFiniteGroups/README.md`, line 169, does not produce the grouplikes “`z(γ)⁻¹γ`” required at line 193 when `d` is the differential of the named supplier. Mathlib's `groupCohomology.d₁₂`, in `Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`, line 123, gives `d z(x,y)=z(x)z(y)/z(x+y)` for trivial multiplicative coefficients. The calculation in [EG], proof of Theorem 1.3, printed p. 8, instead uses its inverse.

For an explicit distinction, take `A^∨=(ℤ/4)²`, `J(x,y)=i^(x₁y₂)`, and a quotient generator acting on cochains by `T(x₁,x₂)=(x₁+x₂,x₂)`. This shear preserves the nondegenerate alternating form. With `ζ=exp(πi/4)` and `z(x)=ζ^(−x₂²)`, the native differential equals `J(Tx,Ty)/J(x,y)`. At `x=y=(0,1)`, the coefficient of `Δ^J(z⁻¹g)` is `−i`, while that of `(z⁻¹g)⊗(z⁻¹g)` is `i`. The order-two worked example cannot distinguish these inverse conventions.

Define the source's differential explicitly as the inverse of Mathlib's, or write the choice using the native differential as `d z(g)=(J^gJ⁻¹)⁻¹`. Keep the displayed grouplikes and modified-product formulas with that choice, and include this order-four check so the conversion is fixed.

## C01 — The existence contract is now an immediate consequence of the explicit-family contract

`exists_nonrigid` in `TauCetiRoadmap/IsocategoricalFiniteGroups/Suggested.lean`, line 179, closes in one tactic from the preceding theorem:

```lean
exact ⟨AffineSymplectic 3, inferInstance, inferInstance,
  affineSymplectic_nonrigid 3 (by decide)⟩
```

This elaborates against the pin and leaves no independent proof obligation. Mark the retained existence statement as a consequence/sanity check of the family theorem, rather than counting it as another deep contract.

## C02 — The supplier paragraph assigns twisted group algebras to the wrong section

In `TauCetiRoadmap/IsocategoricalFiniteGroups/README.md`, line 522, the supplier paragraph says §7.2 supplies projective representations and twisted group algebras. `TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`, line 1092, places projective representations and factor sets in §7.2; its twisted group algebra is in §7.3, line 1153. Cite §§7.2–7.3 if both are consumed, or describe §7.2 as supplying projective representations and factor sets. The actual §3.3 projective-representation citation resolves correctly.

## C03 — The description does not say that the pull request adds a new roadmap

The opening sentence, “This roadmap retains the full Etingof–Gelaki classification, rigidity, affine pseudosymplectic and ordinary Hopf-isomorphism scope,” describes the repair history without stating the change against main. Add: “This pull request adds the new IsocategoricalFiniteGroups roadmap, including its README, Suggested.lean and algebra metadata.” No existing roadmap sections or declarations are removed against the base.

## N01 — Name the remaining Hopf-isomorphism headlines in the module docstring

The docstring of `TauCetiRoadmap/IsocategoricalFiniteGroups/Suggested.lean`, lines 21–25, explains the missing classification carriers. Also name §§4.2–4.3 and the missing twisted-Hopf/categorical-isomorphism carriers, so those headline omissions have the same explicit account.

## Verified sound

Scope evidence: the targets are algebraic theorems about representation categories and finite groups. The [publisher's record for EG](https://academic.oup.com/imrn/article-abstract/2001/2/59/684050) verifies IMRN 2001(2), 59–76, and its classification, rigidity, affine-group and Hopf-isomorphism applications. EGNO's author-hosted book verifies AMS, Mathematical Surveys and Monographs 205 (2015); §9.18.1 places these results alongside Davydov and Izumi–Kosaki. EG's bibliography verifies EG1, Mathematical Research Letters 5 (1998), and EG2, IMRN 2000(5), for the support lemmas. None of the mathematical source authors is Jin-Cheng Guu/jcguu95; the same contributor's supplier roadmaps cite published mathematics. The lowest rung uses native `FDRep`, monoidal equivalences, finite groups and group cohomology.

Previous review, finding by finding:

- R01 repaired: §3.3 now says “Consume `TauCeti.GLSymplecticFin.isSimpleGroup_quotient_center_of_two_le`” and names the centre and order declarations. Their pinned statements cover `n≥3` over `ZMod 2`; model transport and extension transport remain local targets.
- R02 repaired: §0.1 now cites `MotivesAndAlgebraicCycles` §6.8 and says “A torsor under a finite group over algebraically closed `k` has a `k`-point.” The cited section represents tensor isomorphisms by an affine faithfully flat torsor.
- C01 repaired as requested: §1.1 names `TriangularHopfClassification` §§2.1 and 2.3 and the shared support lemmas. The open-supplier exception permits the needed local statements here; it does not supply an import of that open roadmap.
- C02 repaired: EG1 is explicitly arXiv v1, Theorem 2.2; EG2 is explicitly arXiv v2, Lemma 3.2/Corollary 3.3. Both passages were read.
- C03 repaired: the second support lemma now specifies “for `(H_J,Δ^J)`” and explains inverse and successive twisting.
- N01 substantially repaired: the unverifiable-locator narration is removed; the remaining explanation distinguishes admitted signatures from proofs. The previous explicit-family question is answered by the actual matrix action and `affineSymplectic_nonrigid`.

The table records tests, including the failures; a successful test is evidence for that instance, not a proof of an admitted theorem.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions: skew form | cyclic `C₂`; `(C₄)²` | cyclic alternating pairing `1`; `R(x,y)=i^(x₁y₂−x₂y₁)` has zero radical | excludes degenerate form; permits exponent four | none |
| 0.1 isocategorical and rigid predicates | trivial group | one simple object; `Σ dim²=1`; any equivalent finite-group category has group order `1` | intended trivial case | none |
| 0.1 reflexivity, symmetry, transitivity | identity, inverse, composite | tensorators `1`, inverse tensorators, composite tensorators; all strong | native constructions, already proved | none |
| 0.1 symmetric reconstruction | finite-group torsor over algebraically closed `k` | torsor fibre nonempty; residue extension `k`; chosen point identifies both fibres | added supplier sufficient | previous R02 repaired |
| 0.1 fusion-ring comparison and D₈/Q₈ distinction | two order-eight groups | both fusion dimensions `1,1,1,1,2`; involution counts `5` and `1` | fusion rings alone do not decide equivalence | none |
| Scalar normalization Check | conjugation on complex scalars | `F(i·id)=−i·id`; inverse scalar transport returns `i·id` | semilinear normalization is expressly a target | none |
| 0.2 Hopf-twist criterion | `J=1`; `G=S₃` | coproduct `g↦g⊗g`; grouplikes exactly the six group elements | Hopf isomorphism recovers group at trivial twist | none |
| 1.1 minimal R-support | trivial twist; nondegenerate form on `C₂²` | tensorand-span dimensions `1` and `4`; corresponding dual-pairing ranks `1` and `4` | correct minimal support, after replacement | none |
| 1.1 relative twist and symmetric residual | commuting supported twists | `R_res=(J′)₂₁ J₂₁⁻¹ J(J′)⁻¹=1` | residual symmetric under stated conventions | previous C03 repaired |
| 1.1 symmetric-twist coboundary | `J=Δ(x)(x⁻¹⊗x⁻¹)` | counit `ε(x)⁻¹`; normalized `ε(x)=1` gives `1` | EG2 Corollary 3.3 applies | none |
| 1.2 odd-primary reduction | odd-order symplectic abelian support | `J′(x,y)=R(x/2,y)`; `J′/J′₂₁=R` | invariant odd twist changes no coproduct | none |
| 1.2 square order, not elementary | `(C₄)²` | order `16=2⁴`, exponent `4`, nondegenerate alternating pairing | excludes elementary-only shortcut | none |
| 1.3 character and cocycle construction | three quotient elements | `d b̃=(J^{gh}/J)/((J^g/J)(J^{gh}/J^g))=1`; `δ_K²z=1` | character and cocycle after fixing convention | R02 |
| 1.3 independence | replace `z(g)` by `z(g)a(g)` | new/old `b̃=a(gh)/(a(g)g·a(h))` | inverse coboundary; class unchanged | none |
| 1.3–1.4 coboundary/grouplike compatibility | `(C₄)²`, shear, `x=y=(0,1)` | native `d z=i`; coproduct coefficient `−i`; tensor-square coefficient `i` | conventions disagree | R02 |
| 1.4 modified group and extension | normalized `b̃=1`; general cocycle | product `γδ`; associator ratio `b(g,h)b(gh,t)/(g·b(h,t)b(g,ht))=1` | original extension recovered; associativity correct | none |
| 1.4 grouplikes after sign correction | same order-four shear, `z=ζ^(x₂²)` | coproduct coefficient `−i`; tensor-square coefficient `−i` | corrected convention agrees | R02 |
| 1.5 construction/exhaustion and quotient | D₈, trivial and Klein-four supports | output orders both `8`; both output groups D₈; one class under specified relation | no unsupported injective parametrization | none |
| Worked D₈ Check | all eight elements, all products | `64/64` product comparisons; image size `8`; five nonidentity involutions | displayed isomorphism and support distinction hold | none |
| 2.1 strong rigidity | `C₃`; `S₃` | cyclic alternating forms trivial; normal `C₃` has no nondegenerate alternating form | only trivial admissible support | none |
| 2.1 `odd_rigid` | orders `1,3,9` | `4∤1,3,9`; nontrivial support would have order divisible by `4` | rigidity criterion applies | none |
| 2.1 `twice_odd_rigid` | orders `2,6` | `v₂(2)=v₂(6)=1`, versus admissible nontrivial support valuation at least `2` | rigidity criterion applies | none |
| 2.1 `simple_rigid` | `C₂`, `C₃`, `A₅` | cyclic forms trivial; `A₅` normal subgroup orders `1,60`, latter nonabelian | covers abelian and nonabelian cases | none |
| 2.1 `d8_q8` | `DihedralGroup 4`, `QuaternionGroup 2` | orders `8,8`; Q₈ order-four subgroups cyclic; involutions `5,1` | rigidity plus nonisomorphism distinguishes them | none |
| 2.2 `prime_to_char` and same-order adapter | `p=2`, odd orders; distinct orders `3,5` | rigidity on both sides; FP dimensions `3≠5`, so both equivalence assertions false | source same-order condition correctly adapted | none |
| 3.1 affine twist | basis pair `(e,0),(0,e*)` | `J=−1`, `J₂₁=1`, `R=−1`; diagonal `R=1` | detects symplectic pairing | none |
| 3.1 natural action | `n=1`, shear `[[1,1],[0,1]]` | `e₂↦e₁+e₂`, whereas trivial action gives `e₂`; composition `(gh)v=g(hv)` | specified matrix action, not arbitrary action | none |
| 3.1 affine carrier and finite instance | ranks `0,1,3` | orders `1`, `4·6=24`, `64·1451520=92897280` | semidirect product has correct factors | none |
| 3.2 parabolic cocycle | `n=3`, shear and `E₁₁,E₂₂` | cocycle sides `e₂*` and `0`; corrected `β̃(l,u+v)=e₂*` | printed formula fails on P | R01 |
| 3.2 restriction nonvanishing | subgroup generated by `E₁₁` | `β̃(u,u)=e₁*`; normalized coboundary there is `2a=0` | restriction obstruction survives correction | none |
| 3.2 invariant H¹ | `n=3`, all `168` elements of `GL₃(2)` | `Hom(U,Y)` has `18` coordinates; equivariance constraints have rank `18`; invariant dimension `0` | Lemma 4.5 test passes | none |
| 3.3 characteristic kernel | `n=3`; excluded `n=2` | `|Sp₆(2)|=1451520>64`; `Sp₄(2)≅S₆` not simple | order argument and rank threshold agree | previous R01 repaired |
| 3.3 extension transport | split versus nonzero class | transported `0` remains `0`; automorphism transports nonzero class to nonzero | cannot identify split and nonsplit groups | none |
| 3.3 Weil representation | one translation and one modulation | `XZ=−ZX`; degree `2^n`, at `n=3` degree `8` | projective, not ordinary commuting translation action | none |
| 3.3 `affineSymplectic_nonrigid` | `n=3` | split affine group order `92897280`; modified group same order, extension classes `0` and `b≠0` | actual-family acceptance signature | R01 affects cited proof route |
| 3.3 `exists_nonrigid` | witness `AffineSymplectic 3` | goal becomes preceding theorem with `3≤3=True` | one-tactic consequence | C01 |
| 3.4 E and T | `n=1`, Heisenberg D₈ | `|E|=8`, `|T|=8·4/2=16`; centre order `4` | T is not extraspecial | none |
| 3.4 automorphism model | `n=1` | inner group order `4`, symplectic quotient order `6`, automorphism group order `24` | intrinsic affine model has expected order | none |
| 3.4 pseudosymplectic subgroup | `q(x,y)=xy` on `𝔽₂²` | `|O(q)|=2`; preimage order `4·2=8`, versus affine order `24` | proper orthogonal preimage | none |
| 4.1 gauge relation | unit `x`, normalized twist J | `Ad(x):H^J→H^{J^x}`; new map `f∘Ad(x)⁻¹` has source `H^{J^x}` | type and direction match supplier | none |
| 4.1 trivial categorical isomorphisms and finiteness | trivial group; `S₃`, trivial twist | one gauge class for trivial group; six automorphisms before gauge for `S₃` | finite boundary cases | none |
| 4.2 ordered factorization criterion | `J₂=1`; `J=1` | product becomes `J`, respectively `(f⁻¹⊗f⁻¹)(J₂)`; order retained in general | both reductions match EG Theorem 5.2 | none |
| 4.3 strong rigidity and triangular structures | `G₁=C₂`, trivial twists | only admissible support `1`; corresponding R-matrix `1⊗1` preserved | canonical twisted triangular structures are the data | none |
| Source Fourier conversion | `C₃`, normalized cochain values `(1,2,1)` | `J(1,1)=4`; displayed inverse transform evaluates to `J(2,2)=1/2` | inverse character needed in idempotents | source issue only |
| Source gauge normalization | trivial group algebra, `J=1`, gauge unit `x=2` | `J^x=1/2`; counit `1/2≠1` | arbitrary invertible gauge is insufficient | source issue only |
| Supplier pointer in C02 | InductionRestriction §§7.2–7.3 | §7.2 factor sets; §7.3 basis product `e_g e_h=α(g,h)e_{gh}` | pointer, not mathematics, needs correction | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §4.1 | yes, line 822 | yes | comparison for one symmetric fibre |
| 0.1 | MotivesAndAlgebraicCycles §6.8 | yes, line 1304 | yes | tensor-isomorphism torsor; local algebraic-closure argument supplies a point |
| 0.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes, line 229 | yes | ordinary twists and module equivalences |
| 0.2 | NonsymmetricTannakaReconstruction §2.2 | yes, line 551 | yes | reconstruction compatible with fibres |
| 0.2 | NonsymmetricTannakaReconstruction §4.2 | yes, line 842 | yes | finite fibre functors as cocycle twists |
| 0.2 | NonsymmetricTannakaReconstruction §4.3 | yes, line 871 | yes | finite dual of twisted group algebra |
| 1.1 | HopfBraidingAndDoubles §1.1 | yes, line 77 | yes | ordinary R-matrix, triangularity and transport |
| 1.1 | QuasiHopfAlgebrasAndTwists §2.1 | yes, line 206 | yes | successive and inverse twisting |
| 1.1 | QuasiHopfAlgebrasAndTwists §2.2 | yes, line 229 | yes | counit-normalized gauge comparison |
| 1.1, ownership | TriangularHopfClassification §2.1, #6876 | yes, line 184 | yes | general finite R-pairing; required finite application is stated locally under open-supplier rule |
| 1.1, ownership | TriangularHopfClassification §2.3, #6876 | yes, line 215 | yes | symmetric-twist theorem; coordination now named |
| 2.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, line 139 | yes | positive dimension character and category dimension; local order adapter retained |
| 3.3 | InductionRestriction §7.2 | yes, line 1092 | yes | projective representations and factor sets; C02 concerns the final supplier paragraph |
| 4.2 | QuasiHopfAlgebrasAndTwists §2.2 | yes, line 251 | yes | exact gauge comparison, with correct inner-conjugation direction |

- Sources: all 15 seeded targets, §1.4, EG's supporting numbered results and equations, EG1 Theorem 2.2, EG2 Lemma 3.2/Corollary 3.3, and EGNO §9.18.1 checked in four legal texts; two indirect sources remain uncertified.
- Pinned definitions opened: Mathlib `FDRep` (RepresentationTheory/FDRep.lean:64), `Functor.Monoidal` and `Equivalence.inverseMonoidal` (CategoryTheory/Monoidal/Functor.lean:387,1136), `d₁₂` (RepresentationTheory/Homological/GroupCohomology/LowDegree.lean:123).
- Pinned suppliers opened: Tau Ceti symplectic `isSimpleGroup_quotient_center_of_two_le` (LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Simple.lean:92), `mem_center_iff` (Symplectic/Center.lean:118), `Matrix.card_symplecticGroup_field` (LinearAlgebra/SymplecticGroup/Card.lean:67); Mathlib group-extension TODO (GroupTheory/GroupExtension/Defs.lean:42) and group-cohomology exact sequence/naturality (RepresentationTheory/Homological/GroupCohomology/LongExactSequence.lean:80,96).
- Citation audit: 14 entries above, including the two explicit ownership cross-references; each supplier section was opened on main or the stated open head. The low-degree cohomology sequence is present in Mathlib.
- Automatic checks: every worker check passed, including targeted build, dependency, section and supplier-gap checks; no failed check was set aside. Independently rerun output: `depcheck: 63 roadmaps, 225 edges, 0 problem(s)`; `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: original file elaborated with exactly seven `sorry` warnings; all 17 `#check @name` signatures compared against the README, with no lost hypotheses. Six admitted targets resist the one-tactic probes; the existence statement closes as in C01.
- Change audit: new folder at the merge base, no second copy on main, no dropped ids, no other-folder changes, no fingerprint changes; algebra metadata has `core = true`.

Headline coverage: the construction/exhaustion classification (§1.5), rigidity criteria (§2.1), prime-to-characteristic comparison (§2.2), explicit nonrigid affine family (§§3.2–3.3), and ordinary Hopf-isomorphism criterion with strong rigidity (§§4.2–4.3). The rigidity, field-comparison and affine-family consequences have native Lean signatures. Full support/transgression/modified-group and twisted-Hopf comparison carriers remain unstated constructions; the docstring explains the former, and N01 asks it to name the latter. No replacement free predicate or sorry'd data is used.

Downstream use: classification, 7 clauses: finite group → Mathlib group structures; normal abelian square-order support → §§1.1–1.2; invariant nondegenerate form → Conventions/§1.1; cochain class → §1.3 (R02); modified extension → §1.4; tensor equivalence → §§0.1–0.2; exhaustion and quotient → §1.5. The assembled carriers are not declared at the pins.

Downstream use: explicit affine counterexample, 6 clauses: natural symplectic action → §3.1 and pinned GLSymplecticFin; finite split group → AffineSymplectic/affineSymplecticFintype; modified group → §1.4; nonzero class → §3.2 (R01); nonisomorphism → §3.3's characteristic-kernel/extension transport; isocategorical → §1.5. The actual-family consequence elaborates at the pin with exactly the stated `3≤n` hypothesis.

Downstream use: Hopf-isomorphism criterion, 5 clauses: ordinary twists → QuasiHopfAlgebrasAndTwists §§2.1–2.2; categorical-isomorphism data → §4.1; ordered pullback/product → §4.2; triangular factorization → §4.2 using the support reduction; automatic preservation under strong rigidity → §§2.1 and 4.3. The missing assembled carriers, rather than an arbitrary stand-in, explain the absent formal criterion.

Overlap check: read TriangularHopfClassification, HopfCentralQuotients, FusionArithmeticAndLifting, FiniteGroupDoubleSubcategories, ExteriorBosonizationTensorCategories, QuasiHopfAlgebrasAndTwists, HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction. General twists belong to QuasiHopfAlgebrasAndTwists, R-matrices to HopfBraidingAndDoubles, and quasi/weak reconstruction to TensorFibreFunctorsAndReconstruction; this roadmap consumes them. General minimal-support pairing and symmetric-twist comparison are located in open TriangularHopfClassification §§2.1/2.3 and expressly stated here for the finite cocommutative application under the open-supplier rule. The other four scopes add no second owner of this finite-group classification. Repository-wide object searches, including the open-head search service and pinned libraries, found no existing isocategorical classification declaration.

Source independence: 22 passages compared with four sources; no copied expression identified beyond forced mathematical formulas and terminology. Largest share EG, 27 of 33 source citations before the bibliography. Contents compared with EG: independent; its general §2 is consumed from suppliers, its §§1 and 3 supply Layer 2's rigidity/comparison, and its §6 is integrated with §4 in Layer 3. The support→classification→applications order follows §§1.1–1.5, 2.1, 3.3 and 4.1–4.3's dependencies.

Research link: Etingof–Gelaki (2001), Theorems 1.2, 1.3 and 5.2, connect finite-group tensor equivalence to triangular Hopf-algebra isomorphisms. EGNO (2015), §9.18.1, incorporates the classification and counterexamples in fusion-category theory alongside Davydov and Izumi–Kosaki; this link rests on the source texts read.

Scope: mainstream mathematics — finite-group tensor equivalence and Hopf classification: Etingof–Gelaki, IMRN 2001(2), 59–76 (publisher record); Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (author-hosted title/copyright pages). These algebraic research targets begin at native representation categories; no mathematical source author matches jcguu95.

## Not verifiable

- Published numbering of EG and EG1 was not compared; the roadmap explicitly cites the arXiv versions that were read.
- Radford [R], Journal of Algebra 157 (1993), 285–315: the source service reached the paywalled DOI landing page; checked only its indirect use in EG Proposition 3.3.
- Landazuri–Seitz [LS], Journal of Algebra 32 (1974), 418–443: the source service returned uncertified/paywalled; checked only EG §6 item 2, expressly outside the roadmap's proof targets.

## Source issues

- **Error** in EG at equations (8)–(9) and Lemma 4.2, printed pp. 10–11: the source says the diagonal carry formula defines a cocycle on the full parabolic; it should retain the additional conjugation correction from the cochain ratio; affects the proof.
- **Error** in EG at §2.2, printed p. 5: the source says the character-evaluation and displayed idempotent formulas are inverse; it should use inverse character values in the Fourier idempotent; affects the proof.
- **Misprint** in EG at the paragraph after Definition 5.1, printed p. 13: the source says the trivial triple has entries one, J, and f; it should have trivial twist and subgroup, hence entries one, one, and f; affects nothing.
- **Misprint** in EG at §6 item 1, printed p. 14: the source says it constructs a projective Weil representation of ASp; it should say APs, as Proposition 6.1 subsequently constructs; affects nothing.
- **Gap** in EG at §6 item 2, printed p. 15: the source says the projective degree bound for Sp immediately gives the affine-group bound; it should justify the restriction to translations and the symplectic subgroup; affects the proof.
- **Error** in EG2 at §2, printed p. 2: the source says every invertible gauge element preserves normalized twists; it should require counit one, as EG Remark 2.2 notes; affects a stated result.

## For the human reviewers

- none
