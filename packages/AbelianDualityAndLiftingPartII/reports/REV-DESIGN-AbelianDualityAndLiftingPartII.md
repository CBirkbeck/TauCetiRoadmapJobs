<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48143#issuecomment-8135585248 -->
Review (codex) of 0480525

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 original sources, OAI26lib and Stacks; no expressive copying found. Largest share: OAI26lib, 29 of 32 source-backed target/tag locators, counting one designated provenance per non-derived plan target and one per Stacks tag; the five derived targets are excluded from that count. Its module organization was compared; the dependency order and added general results give an independent arrangement. Maculan24 and BC22 were additionally read for mathematical and scope corroboration, not counted as original design sources.

**Research link:** The README connects universal vector extensions and weak-completion models to the conditional function-field BSD route of OpenAI (2026), specifically its ModelExists assembly. Maculan (2024), §2.7, places the ordinary vector extension in abelian and rigid geometry; Bouthier–Česnavičius (2022), Proposition 2.1.4, supplies the henselian stack-lifting mechanism used in §3.7.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The parent supplies essential objects and hypotheses through sections that do not yet exist as a roadmap.

   An implementer cannot resolve the objects or the three imported classes on which §§1.1–3.5 depend. In `packages/AbelianDualityAndLiftingPartII/design/README.md`, the conventions at lines 49–78 use AbelianDualityAndLifting 1.1, 1.2 and 2.4, and the ownership paragraph at lines 873–877 says that the named roadmaps state these objects. The supplier entry at lines 935–940 repeats those numbered citations. At the supplied heads, however, AbelianDualityAndLifting has no roadmap README on main or in an open roadmap pull request. Its board package contains `packages/AbelianDualityAndLifting/target.md` and its filed text: the former lists final targets at line 76 and consumers at line 259, but does not define the cited numbered sections. The filed text uses §§1, 2 and 4. This is a known, separately filed owner, not an object whose ownership should be invented here.

   Resolve this dependency against an eligible design or roadmap for AbelianDualityAndLifting, preserve its ownership, and cite the sections it actually gives; make its earlier placement an explicit prerequisite of this design. Until that supplier exists, describe these as planned prerequisites rather than statements already supplied, and do not claim that the present contracts close the route. The seven planned supplier additions do not supply this parent interface. In particular, test the repair by resolving the carrier of a dual pair, the precise lower-bound class and all four used fields of the dual class from the cited parent text; pointing to the broad subject of an existing abelian-scheme roadmap is not the same interface. The filed conditional statements themselves should remain.

2. **F02** (P2) Addition 5 asserts that every element (1-pa) is a unit without assuming weak completeness.

   The planned addition to AdicSpacesPartIV would assert a false ring-theoretic statement. In Addition 5(a), `packages/AbelianDualityAndLiftingPartII/design/README.md`, lines 1085–1088 introduce an arbitrary ring and subring, refer to definitions, and then conclude that `1 − pa` is a unit for every `a ∈ A`. For `A = C = ℤ`, `p = 3`, `a = 1`, the value is `−2`, whereas the units of `ℤ` are `1` and `−1`. This assumption is explicit in OAI26lib, MW/WeakCompletion.lean, `WeaklyComplete.isUnit` (extraction line 496), and correctly retained in this README's §1.1(a)(i). It was also present in Addition 5(a) of the filed text, board issue 45397: the unit conclusion followed the assertion that `A` is weakly complete.

   Replace this clause by: “If `A` is weakly complete over `C` at `p`, then `1 − pa` is a unit for every `a ∈ A`.” Keep the later statements about the weak completion `W` quantified over arbitrary `A`. On the counterexample the added hypothesis is false; on `ℤ₃` the inverse is the convergent sum `Σ 3ⁿ = −1/2`, so the corrected clause gives the intended conclusion. This also restores the filed hypothesis; no change to the generality of the construction of `W` is needed.

3. **F03** (P2) The unsigned parent citations can lose supplier edges when their numbers also name local sections.

   The stated scheduling dependencies are not reliably represented by the citation syntax. The convention at `packages/AbelianDualityAndLiftingPartII/design/README.md`, lines 92–93 deliberately exempts AbelianDualityAndLifting from section signs. Thus the needs of §1.2, line 331, cite `AbelianDualityAndLifting 1.1 and 1.2`; §2.4, line 546, cites `1.1, 1.2 and 2.4`; and §3.5, line 651, cites `1.1 and 2.4`. All these numbers also occur in this README. Under the project's citation rules, such unsigned or singular-opened lists can be read as local ids and omitted as supplier edges. This is independent of whether the parent has subsequently become available.

   Remove the exceptional citation convention and write the resolved parent sections with its full name and `§` or `§§`, for example `AbelianDualityAndLifting §§1.1 and 1.2` if those are its eventual ids. Apply the same change to the needs and dependency paragraphs, including lines 212, 377–379, 563 and 790. Resolve the ids as in R01, then rerun both checks with the signed citations; the repaired graph must actually contain the parent dependency.

**Summary.** The design needs three corrections before acceptance: its parent supplier is still a filed target, Addition 5 loses a weak-completeness hypothesis, and its unsigned parent citations do not reliably express dependency edges. The sampled source signatures support the conditional lifting and model statements, and the added general lifting route has the necessary mathematical suppliers. There are three blocking findings, no small corrections and no format notes.

## Verified sound

I read all nine numbered sections, the conventions, the provenance and ownership sections, all seven proposed additions, and the plan's 34 targets. There was no previous review or maintainer note to reconcile. The design retains general natural-number parameters where the source has them, explicitly adds arbitrary-ring and arbitrary-henselian-pair forms, and distinguishes coordinate vector extensions from the usual Ext-universal extension. I found no computational-algorithm target, copied source passage, sorry'd data, option override or hidden instruction in the reviewed design. The design does not replace the filed conditional headlines by its stronger additions.

The following are computations and counterexamples, not assertions that an example proves the general theorem. The rows cover the seeded sample, the headlines and the affected addition, with further rows for the general supplier statements. The remaining clauses were checked against their definitions, routes and source signatures as described below.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| Cocycle convention; §1.2(a) | `Spec ℤ`, rule zero on nonfields and one on fields, `ℤ → ℚ` | `t_ℚ − φ(t_ℤ) = 1`; transport of `(x,0)` gives `(x,1)`, equal to the chosen section; opposite sign gives `(x,−1)` | Sign witness separates the conventions | None |
| §1.1(a), sums at `p=0,1` | Arbitrary `A`, then `A=ℤ` | At zero, all positive powers give ideal zero and the sum is `x₀`, so `W=A`; at one, `⋂1ⁿA=A`, so separatedness holds exactly for the zero ring and `W=0` | Boundary values retained | None |
| §1.1(a), weak completeness versus units | `ℤ`, `p=3,a=1`; `p=2,a=2` | `1−3=−2` and `1−4=−3`, neither in `{±1}`; for the alternating sequence at two the sum is `2/(1−4)=−2/3` | Both integer nonexamples work | None |
| §1.1(a), weak completeness versus localisation | `ℤ_(p)` and the series with digits at positive square indices | `1−pa` is a local unit for every `a`; square-index digits have unbounded zero gaps and infinitely many ones, hence are not eventually periodic and do not give a rational element | The Jacobson condition alone is insufficient | None |
| §1.1(a), reduction and flatness | `B=ℤ`, `p=2`; `R=𝔽₂` | `B†=ℤ₂`; `B†/2²=ℤ/4`, both have four elements; `R/2²R=𝔽₂`, two elements. `ℤ₂` is torsion-free over `ℤ`, whereas `𝔽₂` is not flat over `ℤ` | Dagger-finite quotient and flatness clauses are properly separated | None |
| §1.1(b), reduction means modulo `p` | `ℤ₂→ℤ/4` at `p=2` | Kernel `4ℤ₂`, versus required `2ℤ₂`; `2` survives in the quotient | The wrong reduction is excluded | None |
| §1.1(c), maps over two bases | Identity bases and `A=B` | The two maps become ordinary `A`-maps; the identity maps to the identity under the Cartesian description and composition gives `id∘id=id` | Directions agree; this boundary computation alone is not a universality test | None |
| §1.1(d), freeness | Zero module, rank one over a PID; ideal `(2,1+√−5)` | Ranks `0,1` agree with free modules. The ideal has norm `2`; `a²+5b²=2` has no integer solution, so it is not principal although locally free of rank one | PID hypothesis is substantive | None |
| §1.2(b),(c), linearity of splitting | Characteristic two, `ψ(t)=t²`, scalar `u` in `𝔽₂[u]` | `ψ(ut)−uψ(t)=(u²−u)t² ≠0`; additivity still gives `ψ(s+t)=ψ(s)+ψ(t)` | Additivity cannot replace scalar linearity | None |
| §1.2 comparison | Elliptic curve, chosen rank-one vector part; split versus universal extension | Universal class induces `k→H¹(E,O)=k`, `1↦1`; split class induces `1↦0`. For the split class, zero cocycle admits splittings `ct` for all `c` | Comparison excludes the zero pushout and pins the dual vector part | None |
| §1.2(d), base change | Complex `R —t→ R`, `R=k[t]`, degrees 0 and 1 | `H⁰=0`, `H¹=R/(t)`; special-fibre `H⁰=k`, whereas `H⁰⊗k=0`; `Tor₁(R/(t),k)=k`. Generic-fibre groups are zero | The constant-rank/freeness input cannot be dropped | None |
| §1.2(e), §1.6, coordinate existence iff freeness | Point, elliptic curve, and `E ⊔ E²` over `k×k` | `H¹=0`, then `k`; on the disconnected base ranks are `(1,2)`, not any constant `(n,n)` | Ordinary UVE exists in the last case, but one global finite coordinate set does not | None |
| §2.3(a), henselian condition | `ℤ_(5)→𝔽₅`, polynomial `T²+1` | `f(2)=0` modulo 5 and `f′(2)=4≠0`; there is no rational root in `ℤ_(5)` | Surjectivity and a Jacobson kernel alone do not imply henselianity | None |
| §2.3(b), small extension | `k[x]/x³→k[x]/x²`; compare the map to `k` | First kernel `(x²)`, maximal ideal times kernel `(x³)=0`; second kernel `(x)`, and `(x)(x)=(x²)≠0` | Small-extension definition distinguishes the maps | None |
| §2.3(c), Addition 2 and Addition 3 | A point in `𝔸¹_k` and lifts over `k[ε]/ε²` | Normal space `k`, `H¹=0`, `H⁰=k`; lifted ideals are `(x−aε)` for `a∈k`. Differences of lifts are `a−b`; scaling the ambient coordinate by `c` sends the difference to `c(a−b)` | Obstruction degree, torsor degree and functorial direction agree | None |
| §2.4(a), primitive obstruction | `V=k²`, basis `e₁,e₂`, characteristics 2 and 3 | Reduced coproduct of `e₁∧e₂` is `e₁⊗e₂−e₂⊗e₁`; coordinates are `(1,1)` in characteristic 2 and `(1,2)` in characteristic 3, both nonzero | Exterior-degree-two injectivity survives characteristic two | None |
| §2.4(b), full embedding | Smooth plane cubic in `ℙ²_k` | `H¹(T_E)=k`; restricted Euler sequence and `H¹(O_E(1))=H²(O_E)=0` give `H¹(T_ℙ²|E)=0`; induced `k→0` is onto | Fullness is correctly a surjectivity condition | None |
| §2.4(c), separation | `L=O(m·0)` on an elliptic curve | `φ_L=[m]`, `K(L)=E[m]`; for `m=1` kernel rank is 1 (trivial group), for `m=p` it is `p²` | The kernel is a group scheme, not just its geometric points | None |
| §2.4(c1) | Poincaré class on `E×E` | Mumford map is the off-diagonal self-duality matrix; determinant `−1`, kernel zero; restriction to `E×0` has degree zero | Separation holds although the class is not ample | None |
| §2.4(c2) | `p=2`, `L=O(0)`, `H=O(0)` | Correct twist `O(3·0)` restricts as `[3]=[1]` on `E[2]`, kernel zero there. Wrong twist `O(2·0)` has kernel `E[2]`, rank 4 | The factor `p` is necessary in the twist rule | None |
| §2.4(d1),(d2), Addition 4 | Coordinates `[1:x]` on `ℙ¹`; tangent coordinates `(a,b)` | Tangent value `b−xa`; kernel generated by `(1,x)`; first-order ratio `(x+εb)/(1+εa)=x+ε(b−xa)` | Euler sign and direction agree with the obstruction map | None |
| §3.5(a),(b), H1 | `p=6`, characteristic two, `L=O(3·0)`; compare `O(0)` | `E[3][6]=E[3]`, rank 9, although `E[3][2]=0`; for `O(0)` the kernel is zero | Composite `p` really tests all `p`-torsion; no primality substitution | None |
| §3.5(c),(e), H2 | `A=E`, `D=E`, `R=ℤ_p`, then the trivial abelian scheme | `i(x)=(x,0)`, `r(x,y)=x`, so `ri(x)=x`; product dimension 2 and `H¹` rank 2. At dimension zero both maps are identities | Retract, not a lift of the given UVE, is the specified model | None |
| §3.5(d), Addition 6 | `p=0`; then root lifting for `f=T(T−1)−p` | At zero the pair is `(A,0)`. With `T=1+pU`, `f/p=U+pU²−1`; formal solution begins `U=1−p+2p²`, leaving an error divisible by `p³` in that equation | Arbitrary-parameter statement and coefficient-growth route agree | None |
| §3.7 | Dimension zero and `y²=x³+x` over `𝔽₅` | Zero-dimensional lift is `Spec R`, degree 1. Elliptic lift has discriminant `−64≡1 mod 5`; second lift with constant term 5 has `−10864≡1 mod 5`, but `j=1728` versus `6912/679` | Existence, not uniqueness, is correct; treat dimension zero before using `d_g` | None; zero case is already a Check |
| §3.8 | Elliptic curve, `L=O((1+pn)·0)`; `p=1` | Isogeny degree `(1+pn)²≡1 mod p`; replacing the initial class by `O(p·0)` leaves kernel `E[p]`, rank `p²`. At `p=1`, `S=0` and henselianity forces `R=0` | Unit-degree argument and boundary case agree | None |
| §3.9 | `R=ℤ_p,k=𝔽_p`; compare `k=𝔽_p×𝔽_p` | Lifted basis map `R²→H¹(B,O)` has cokernel zero and projective kernel `Q=pQ`, hence `Q=0`. Module `𝔽_p×0` has ranks `(1,0)`, unlike a free module's `(n,n)` | Freeness condition is not automatic over disconnected bases | None |
| Addition 1, isomorphism detection | `R=k[ε]/ε²`, map `Spec k→Spec R` | Special-fibre map is identity; original structure-ring map has nonzero kernel `(ε)`; source is not flat | Flatness excludes the obvious false variant | None |
| Addition 1, lifting group laws | Translation of an abelian law by a section `c` reducing to zero | `m(x,y)=x+y+c` has unit `−c`; both associative composites are `x+y+z+2c`, inverse of `x` is `−x−2c` | A lifted multiplication need not have a previously chosen unit; the stated conclusion supplies one | None |
| Addition 5(a) | `A=C=ℤ,p=3,a=1`; corrected case `A=ℤ₃` | `1−pa=−2` is not an integer unit; in `ℤ₃`, `(−2)(−1/2)=1` | Fails as written | R02 |
| Addition 5(c) | `R=ℤ_p`, nonzero factors `pᵃu,pᵇv` | Product valuation `a+b`, so product cannot be zero; modulo `p`, `uv` remains nonzero. Rank-one module lifts to rank one by Nakayama | Domain and freeness arguments use separatedness, regularity and finite generation | None |
| Addition 7 | Trivial torsor under `𝔾_a`, and under `μ_p` in characteristic `p` | First total space is `𝔸¹`, tangent rank 1 and relative dimension 1; second has coordinate equation `(t−1)^p=0`, tangent dimension 1 but dimension 0 | Smoothness of the acting group is substantive | None |

The elliptic sign here uses the supplier's positive self-duality, not the alternative convention identifying a point with `O(a−0)`. For nonreduced test schemes, the ranks `p²` above still detect a nontrivial kernel when geometric rational points do not. All groups used by the statements are commutative group schemes; nonabelian finite groups are outside those carriers.

### Source sample and statuses

All nine seeded targets were checked. No separately flagged unverified locator was found. OAI26lib is cited at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; these are source-file and declaration locators, not theorem or printed-page locators. Here `FF` means the source's `AlgebraicGeometry/FunctionFieldBSD`, `IL` its `InfinitesimalLifting` directory, and `MW` its `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer` directory. Extraction line numbers below are witnesses in this report only.

| Sample | Source read and hypotheses checked | Outcome |
|---|---|---|
| 1.1 | FF/WeakCompletion/Defs.lean, WC/DaggerRing/WTest/DagFinite (lines 22–34); MW/WeakCompletion.lean, Growth/HasDigits/WeaklyComplete (173, 409, 470), isUnit (496); MW/WeakRing.lean, Weak, bijective_modPower, weaklyComplete, lift, inWeak_bijective, isRegular (31, 125, 241, 316, 323, 427); FF/WeakCompletion/Noetherian.lean, DagFinite.noetherian and flat_unit (174, 227); HomOver and HomCart | Definitions, reductions, universal property and maps retain arbitrary `p`; the erroneous abbreviated addition is R02, not an error of the source. |
| 1.2 | IL/Cocy.lean, Cocy/Triv/pull (24, 35, 86); IL/UVE.lean, UVBase/Cocy/Split/IsUniversal/UVE (35–45, 83–96, 101–109, 122–143); IL/UVFamily.lean, UVBC (35–41), nonempty_uve (163); IL/UVSpec.lean, UVExists (18–20) | Scalar linearity, normalization, smoothness, finite coordinates and base-change quantifiers are present. UVBC retains Noetherian domain, projectivity, flatness/smoothness and constant fibre rank. |
| 1.6 | README comparison in §1.2; AbelianSchemesAndArithmeticModuli §§A4.2 and A4.4; Maculan24 §2.7, Definition 2.19, pp. 12–13 | This is explicitly an added deduction, not attributed to a nonexistent OAI declaration. The universal vector part is dual to `R¹π_*O`; over an affine base coordinates exist exactly when this finite projective module is free. |
| 2.3 | IL/Hilbert.lean, Hensel/Unobstructed/Hilbert (22–46); IL/Step.lean (20–28); Stacks Tag 02HX, Lemma 37.12.1, printed p. 39 | Fixed-residue-field small extensions, Noetherian `R`, PID quotient, flatness and projectivity match the conditional Hilbert class. |
| 2.4 | IL/Criterion.lean, Full/Full.unob/Lifts/criterion (35–47, 77–97); IL/Separates.lean, delta/Separates/dual/twist (23–29, 68, 90); IL/Direction.lean, obstruct/full (138–141, 197–204) | Fullness points in the stated direction. Separation quantifies over test schemes. Criterion and fullness keep the named Rig/AVLower inputs; dual and twist use DualTheory. |
| 3.5 | IL/ModelProof.lean, standing instances and FiberSep/of_embedding/of_separates/lifts_product/hensel/model_pair (42–56, 85–89, 109–116, 129, 141–158); FF/CrystallineCohomology/Model.lean (29–41); IL/ModelSpec.lean (20–30) | H1 has positive, not necessarily prime, `p`, Noetherian source and PID quotient. Model has the seven ring conditions and retraction, but no compatibility field tying the lifted extension to the input UVE. The four and five classes are retained. |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8, M5.2; SchemeAndStackFoundations §1.31; BC22 Proposition 2.1.4, printed p. 7 in arXiv v4 (lines 283–298); AbelianSchemesAndArithmeticModuli §§A2.5–A2.6 | The smooth stack has finite, hence quasi-affine, diagonal; essential surjectivity applies to arbitrary henselian pairs. The polarisation degree `d` used by the supplier has kernel rank `d²`. No Noetherian hypothesis is smuggled into this step. |
| 3.8 | §§3.7 and 2.4, AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A3.6, and AlgebraicModuliForArithmeticGeometry §1.4 | Ample twisting uses the stated Noetherian quotient. The finite group scheme argument proves the resulting degree prime to each residue characteristic, including composite `p`. |
| 3.9 | §§1.6, 3.8; AbelianSchemesAndArithmeticModuli §A4.4; SchemeAndStackFoundations §2.6; Nakayama at the pin | Freeness of every finite projective quotient-module, not merely flatness, supplies a lifted basis. Finite projectivity over `R` makes the split kernel finite, so Nakayama applies without `R` Noetherian. |

I also opened the assembly declarations `Lift.UVBC.functionBSD`, `Lift.UVExists.functionBSD`, `Lift.Hilbert.functionBSD` and `Lift.ModelExists.functionBSD` in FF/Assembly/BirchSwinnertonDyer.lean (lines 242–257 and 356–367). The first and third have no class argument; the second uses UVBC, RigidTheory and AVLower; the last uses RigidTheory, AVLower, DualTheory, Hilbert and UVBC. These support the stated statuses as text-level observations about closed terms, not a claim to have rebuilt that development. The internal visibility of H1 and the exported status of `lifts_product` are accurately distinguished.

For the planned additions, Stacks Tag 0CZU, Remark 99.7.9, printed p. 22, gives the Ext¹ obstruction for a quotient; the regular-immersion specialization and comparison with the H² obstruction are supplied by the addition's route, not silently attributed to that remark. Tag 02VL, Lemma 35.23.29, printed p. 59, gives fpqc locality of smoothness, which proves Addition 7. Tag 02HX gives precisely the pointwise criterion used in Addition 3. I found no source erratum at these locators.

### Suppliers, ownership and pins

Every needs line was read. The seven `gaps` entries designate planned additions, not missing deliveries at this stage. Each names an existing supplier and layer: Addition 1 belongs to AbelianSchemesAndArithmeticModuli Layer A1; Additions 2–3 to SchemeAndStackFoundations Layer 4; Addition 4 to its Layer 5; Addition 7 to its Layer 1; Addition 5 to AdicSpacesPartIV Layer F1; Addition 6 to PadicDifferentialEquationsAndRigidCohomology Layer RD.3. Their “home” section numbers describe the subject being extended; the README calls for new sections at the end of those layers and does not appropriate the existing ids. R02 concerns the planned statement itself.

The resolved contracts are as follows. File references in this table are `TauCetiRoadmap/<name>/README.md`, at main unless an open head is stated.

| Supplier | Sections read | What they supply and the boundary checked |
|---|---|---|
| AbelianSchemesAndArithmeticModuli | A0.1 (line 160), A0.3 (284), A1.1 (371), A1.2, A1.3 (414), A2.1 (877), A2.2 (909), A2.3 (951), A2.5 (1025), A2.6 (1055), A3.6 (1386), A4.2 (1716), A4.4 (1801) | Native proper smooth geometrically connected abelian schemes, rigidity, differentials, duality, positive-sign Poincaré pairing, Mumford maps, polarisation degree, graph bundle, kernels, Ext-universal extensions, cohomology and exterior powers. Native abelian schemes do not include a chosen projective embedding. |
| AbelianSchemesAndArithmeticModuli | A4.7 (1996), A4.8 (2219), A4.12 (2299) | PD deformation theory, effectivity over complete Noetherian bases, and prescribed finite-level lifting at odd primes. None states the arbitrary henselian-pair theorem of §3.7. These remain owned there. |
| SchemeAndStackFoundations | 0.14 (1445), 1.15 (3473), 1.31 (4534), 2.3 (4831), 2.6 (4982), 2.9 (5215), 2.10 (5390), 3.8 (7279), 4.1 (7345), 4.2 (7414), 4.6 (7617), 4.14 (8170), 5.4 (9383) | Henselian pairs and permanence, torsors, smooth-stack lifting, coherent cohomology and comparisons, invariant differentials, infinitesimal deformations, coefficient rings, obstruction H², projective Hilbert schemes, and projective bundles. The regular embedded obstruction, Euler sequence and relative weak-completeness statements are not supplied by these section headings alone. |
| JacobianChallenge | C.2, line 466 | Finite-projective complexes, base change and Grauert over a reduced base; the comparison in §1.2 retains the required flatness and rank conditions. |
| AlgebraicModuliForArithmeticGeometry | 1.4, line 516; 8.4, line 9936 | Ample powers with fixed twists and the Hilbert tangent space. Addition 3 cites the latter instead of claiming to construct it again. |
| AdicSpacesPartIV | F1.5, line 3526 | Weak completion in the complete-DVR finite-type setting; Addition 5 extends the coefficient subring and input algebra, while citing the pinned finite-type carrier. |
| PadicDifferentialEquationsAndRigidCohomology | RD.3.38, line 6188 | Henselianity in the finite-type complete-DVR setting; Addition 6 is the general relative statement. |
| EllipticSurfacesAndUniruledness | 0.4 | Coherent Künneth over a field, used on the two axes in Addition 1, with `H⁰=k`. |
| PELModuli | M1.5 (1511), M2.4 (2019), M2.8 (2145), M5.2 (3306) | Polarisation type at level one, finite Isom and diagonal, and smooth Siegel stacks after inverting the largest elementary divisor. The dimension-zero case is separately trivial. |
| DivisorClassesOnSurfacesOverFiniteFields | 10.1 and 10.7; pull request 8015, head a9f7fc6 | The project's projectivity convention and the conditional end goal. This is a new-roadmap dependency, not a dependency on an open revision of main. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartII | 1.1; pull request 8589, head b7db0ce | Points, Picard classes, coherent H¹ and the stated comparison boundaries. The comparison with the external development is not claimed proved here. |
| AbelianDualityAndLifting | No supplied roadmap sections | Filed/triaged owner only; R01 and R03. |

The pinned declarations opened include the following. These references are relative to the named library root, and the line numbers record this review's pin, not proposed permanent locators in the roadmap.

| Pin | File and line | Declaration or definition checked |
|---|---|---|
| Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` | `Mathlib/RingTheory/Henselian.lean:80` | `HenselianRing`, including the Jacobson condition |
| Mathlib | `Mathlib/LinearAlgebra/FreeModule/PID.lean:349` | `Module.free_of_finite_type_torsion_free` |
| Mathlib | `Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean:375` | `AdicCompletion.flat_of_isNoetherian` |
| Mathlib | `Mathlib/RingTheory/Nakayama.lean:126` | `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, still present as an alias |
| Mathlib | `Mathlib/RingTheory/Flat/EquationalCriterion.lean:286` | `Module.Flat.projective_of_finitePresentation`; finite generation over Noetherian rings gives the presentation hypothesis in Addition 5 |
| Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72` | `AbelianScheme` bundles proper, smooth and geometrically connected fibres; it does not bundle projectivity |
| Tau Ceti | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50` | `LineBundleClass` uses the skeleton of invertible sheaves |
| Tau Ceti | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73`, `Morphisms/Projective.lean:37` | `Scheme.Modules.Cohomology` is small-Zariski sheaf cohomology; `IsProjective` uses a finite-type quasi-coherent projective bundle, not a chosen global projective-space embedding |
| Tau Ceti | `TauCeti/RingTheory/Henselian/Section.lean:85`, line 158 | `HenselianRing.comp_bijective` and `henselianRing_iff_forall_comp_surjective` concern sections of étale algebras |
| Tau Ceti | `TauCeti/RingTheory/Dagger/WeakCompletion/Map.lean:78`, line 108; `Jacobson.lean:167`, line 190; `FaithfullyFlat.lean:64` | Functoriality, units and Jacobson containment in the weak completion, and faithful flatness assuming its Noetherianity |
| Tau Ceti | `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222` | `weakCompletion`, under the finite-type algebra instance; no arbitrary-algebra carrier is supplied here |
| Tau Ceti | `TauCeti/RingTheory/Dagger/WeakCompletion/Quotient.lean:158` | `quotientPowEquiv`, followed by separatedness and homomorphism uniqueness |
| Tau Ceti | `TauCeti/RingTheory/Dagger/WeakCompletion/Noetherian.lean:77` | `isNoetherianRing` with complete ultrametric coefficient field and Noetherian unit ball; not an arbitrary coefficient-ring theorem |
| Tau Ceti | `TauCeti/RingTheory/Dagger/IntegralWashnitzer/WeaklyCompleteFG.lean:143` | Noetherianity and `isHausdorff` at line 152 for the stated finite-generation setup |
| Tau Ceti | `TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean:54` | `AdicCompletion.faithfullyFlat_of_le_jacobson`, with flatness as an input |
| Tau Ceti | `TauCeti/RingTheory/Henselian/Quotient.lean:36`, `Radical.lean:35`, `Ideal.lean:41` | Surjective quotient, radical permanence and smaller ideals |
| Tau Ceti | `TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean:118` | `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, on all test schemes, with finite flat commutative group and rank hypothesis |
| Tau Ceti | `TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean:270` | `regularVectorSection`, for the affine Hopf-algebra setup; not the general UVE existence theorem |

Object searches in the pinned libraries and the main/open roadmaps found the existing finite-type weak completion, native abelian schemes, line classes, cohomology, finite-flat affine Hilbert functor and Ext-universal extension. The design cites these and supplies comparison or generalization statements; it does not ask for a second copy of the pinned finite-type weak-completion carrier. No competing owner of the full embedded-lifting criterion or coordinate model class was found. There is no second copy of this roadmap on main, no dropped supplier id identified at the supplied open heads, and no competing open modification of this folder.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, SchemeAndStackFoundations, LocalPurity, and AbelianSchemesWithThetaStructuresAndTheirCohomology; the third closest-roadmap list is empty. Points/Pic/H¹ comparisons belong to DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; projectivity and the end goal to DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.7; generic deformation/Hilbert/torsor theory to SchemeAndStackFoundations, with its planned additions here; relative Picard and Sha/Brauer comparisons remain in PartIII. The twisted-pencil, local-purity and theta/Kuga–Sato scopes do not also own this roadmap's cocycle UVE or henselian model results.

### Mechanical checks and headline coverage

The dependency check returned:

```text
candidate: AbelianDualityAndLiftingPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE was reported. The proposed insertion is not a defect. The zero counts do not resolve the unsigned parent references in R01–R03. No planned addition is classified here as an unresolved supplier section merely because it has not yet been written.

The README's headlines are coordinate UVE existence over arbitrary rings (§1.6), lifting a polarised abelian scheme with invertible degree (§3.7), lifting from a class separating `p`-torsion (§3.8, with the filed H1 in §3.5(b)), and retract models (§3.9, with filed H2/(Mod) in §3.5(e)). The source's UVBC, UVExists and Hilbert classes are intermediate deep targets. This is a design: no `Suggested.lean` is among its deliverables. Consequently there are no sorried declarations, imports, binder scopes or one-tactic padding probes to assess here, and no absent Lean headline is charged to this design. At package stage the native abelian-scheme, finite-projective and henselian carriers must be used to state whatever headlines they support; the external OAI carriers are not imports of the pinned Tau Ceti library.

Downstream use: coordinate UVE existence, 5 clauses: affine ring and native abelian scheme → AbelianSchemesAndArithmeticModuli §A0.1; ordinary universal extension and its vector part → §A4.2; finite-projective H¹ and base change → §A4.4; coordinate comparison with scalar-linear splittings → this README §1.2 Comparison; existence iff the module is free → §1.6. The filed source-specific existence class additionally imports Rig/AVLower through the unresolved parent in R01.

Downstream use: henselian lifting of a separating class, 7 clauses: henselian pair → SchemeAndStackFoundations §0.14; Noetherian quotient, positive `p` vanishing there, and relatively ample bundle → explicit hypotheses of §3.8; Mumford map and scheme-theoretic torsion kernel → AbelianSchemesAndArithmeticModuli §§A2.3 and A3.6; ample twist → AlgebraicModuliForArithmeticGeometry §1.4; unit degree → §3.8(2)–(3) and the pinned killed-by-rank theorem; smooth polarised moduli and lifting → PELModuli §M5.2 and SchemeAndStackFoundations §1.31 via §3.7; projective lifted scheme and reduction isomorphism → §3.7(4)–(5). The exact filed H1 retains its four explicit classes in §3.5(b), including the parent contracts of R01.

Downstream use: retract model, 7 clauses: `(R,pR)` henselian and quotient with finite projectives free → §3.9 hypotheses, or §3.5(d) and Addition 5 for the filed special case; product and separating Poincaré class → AbelianSchemesAndArithmeticModuli §A2.2 and §2.4(c1); lift of the product → §3.8; finite projectivity and reduction of H¹ → AbelianSchemesAndArithmeticModuli §A4.4; freeness over `R` → §3.9 Nakayama argument; coordinate UVE → §1.6; inclusion, projection and `r∘i=id` → §3.9. For the source-specific H2 the seven ring predicates, input extension and five named classes are retained in §3.5(e); no clause promises an isomorphism to the given input extension.

Filed text: 5 numbered sections and their 7 additions compared; departures: R02.

### Source independence and research scope

The wording comparison covered the nine sampled sections plus five further passages: the cocycle-sign convention, Addition 1's group-law route, Addition 2's obstruction comparison, Addition 4's Euler calculation and Addition 6's root-lifting argument. The formal source is code, so matching mathematical identifiers, formulas and hypotheses are unavoidable; I found no copied explanatory passage or substituted-word paraphrase of source prose. The Stacks obstruction and smoothness statements are expressed in this roadmap's setting and words. No source table, figure or exercise list is reproduced.

For the dominant source, the relevant structure is the directory/module organization, not a paper's table of contents: WeakCompletion, InfinitesimalLifting, CoherentSheaves and CrystallineCohomology are interleaved here by required objects. The dependencies force §1.1 before §1.2, §2.3 before §2.4, and those before §3.5; §1.6 follows the coordinate comparison and §§3.8–3.9 follow §3.7. This is not a run of chapters transferred from the accompanying manuscript, which supplies none of these targets. The added arbitrary-henselian-pair route is organized around its conclusion.

Source independence: 14 passages compared with 2 original sources, OAI26lib and Stacks; no expressive copying found. Largest share: OAI26lib, 29 of 32 source-backed target/tag locators, counting one designated provenance per non-derived plan target and one per Stacks tag; the five derived targets are excluded from that count. Its module organization was compared; the dependency order and added general results give an independent arrangement. Maculan24 and BC22 were additionally read for mathematical and scope corroboration, not counted as original design sources.

Research link: The README connects universal vector extensions and weak-completion models to the conditional function-field BSD route of OpenAI (2026), specifically its ModelExists assembly. Maculan (2024), §2.7, places the ordinary vector extension in abelian and rigid geometry; Bouthier–Česnavičius (2022), Proposition 2.1.4, supplies the henselian stack-lifting mechanism used in §3.7.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

Maculan24's first page verifies its author, journal, volume, article 4 and 2024 publication; §2.7, Definition 2.19, gives the universal vector part and linear pushout property over a scheme. The publisher record for [Bouthier–Česnavičius](https://smf.emath.fr/sites/default/files/2022-07/ens_ann-sc_55_791-864__sample.pdf) identifies volume 55 (2022), pages 791–864; the legal arXiv v4 text gives Proposition 2.1.4 on printed page 7. These publications support the underlying mechanisms, not a claim that either paper states the full OAI model class. Their entries were added through the source service; the author's three existing source entries are preserved.

## Beyond the filed text

The additions beyond the five filed sections are §1.6 (coordinate UVE over every ring), §§3.7–3.9 (polarised lifting, separating-class lifting and models over general henselian pairs), the explicit coordinate/Ext comparison and additional discriminating Checks. The comparison was requested informally by the filed motivation; its precise module-isomorphism form and the stronger general theorems are the design's elaboration. The finite-type weak completion is explicitly identified with the pinned carrier. The seven supplier additions themselves were filed, not invented by the design. The original H1 and H2 remain separately stated with their original hypotheses and statuses.

## Filed text

The comparison is with the filed text of board issue 45397. Number changes below track the same content; none re-points a filed mathematical statement to a different owner.

| Filed section | Place in design | Result |
|---|---|---|
| §1, weakly complete rings and maps after base change | §1.1 | Reworded; general natural parameter, relative subring, reductions, flatness and homomorphisms retained; finite-type clauses cited at the pin where already present. |
| §2, cocycles and universal vector extensions | §1.2 | Reworded; all five clauses, BC/UV and their instance assumptions retained; coordinate comparison made explicit. |
| §3, Hilbert lifting | §2.3 | Reworded; small extensions, unobstructedness and Hilb retained with the original base hypotheses. |
| §4, fullness, lifting criterion, separation and direction | §2.4 | Reworded; clauses (a), (b), (c), (c1), (c2), (d1), (d2) retained with their statuses. |
| §5, H1 and models/H2 | §3.5 | Reworded; four-class H1, exported product case, weak-completeness lifting, Model fields and two-field Mod class retained. No compatibility with the given UVE is added. |
| Addition 1 | AbelianSchemesAndArithmeticModuli supplier entry | Moved; Jacobson-radical rigidity and group-law lifting retain (J), (I), (6), (7). |
| Addition 2 | SchemeAndStackFoundations supplier entry, Layer 4 | Moved; embedded obstruction, torsor of lifts, comparison and functoriality retained. |
| Addition 3 | Same supplier, Layer 4 | Moved; tangent space cited to AlgebraicModuliForArithmeticGeometry §8.4 as its owner; pointwise smoothness and henselian lifting retained. |
| Addition 4 | Same supplier, Layer 5 | Moved; Euler sequence and first-order motion retained. |
| Addition 5 | AdicSpacesPartIV supplier entry | NOT CARRIED exactly: the unit clause loses the weak-completeness assumption, R02. Other clauses retain the filed statement. |
| Addition 6 | PadicDifferentialEquationsAndRigidCohomology supplier entry | Moved; arbitrary relative weak completeness implies the henselian property, with the root-lifting route. |
| Addition 7 | SchemeAndStackFoundations supplier entry, Layer 1 | Moved; smoothness of torsors under smooth group schemes retained. |

The end goal is retained in the Summary: finite Sha and the rank and leading-coefficient formula through the named consumers to DivisorClassesOnSurfacesOverFiniteFields. The formal proof statuses have not been downgraded to conjectural assertions. R01 concerns whether the planned parent is available as a supplier now, not permission to erase its filed citations.

## Not verifiable

- Lean elaboration: **not available (this lane does not elaborate; say so in the report)**. No build, `#check` binder probe or one-tactic probe was run. No `Suggested.lean` is part of this design.
- The external formal development was read at its cited commit, not rebuilt. “Closed term” above records the declaration text and its arguments, not independent kernel verification of the whole source repository.
- The source-specific parent interface cannot be checked as a current roadmap because only its filed/triaged target is supplied; R01 states the resulting blocker. The other listed supplier sections were resolved at main or the specified new-roadmap heads.
- The design brief identifies no personal author for this design, so a comparison between that person's identity and the source authors cannot be completed. The sources identify OpenAI, Marco Maculan, Alexis Bouthier and Kęstutis Česnavičius.

Automatic checks set aside as false positives: none. No source request remains outstanding; the initially inaccessible publisher download for Maculan24 was resolved using the same work already in the legal source cache, registered as arXiv v2.

## Source issues

- none

## For the human reviewers

- The design's personal author is not identified in the supplied material, so the personal-mathematics author comparison remains untested. The external formal source is attributed to OpenAI; the two corroborating articles name their authors.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "048052596cd491c743d9eb189d3b7162b29b1d66", "job": "REV-DESIGN-AbelianDualityAndLiftingPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
