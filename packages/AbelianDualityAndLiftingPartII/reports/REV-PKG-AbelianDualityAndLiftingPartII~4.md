<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8165751077 -->
Review (codex) of 265e022

Verdict: accepted

**Source independence:** 18 passages compared with 4 sources: the nine sampled sections, seven supplier units and two headline docstrings. No non-forced copied prose or reused figure/table was found. Largest share OAI26lib: 34 of 37 distinct result-source module/tag locators in the README references, counting modules once and Stacks tags separately, excluding the provenance manuscript. Its module layout/imports were compared instead of a nonexistent prose contents page: independent. The prerequisite chains 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the main order; the supplier-based extensions 1.6 and 3.7–3.9 have their own dependency route.

**Research link:** OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, assembles UVBC, UVExists, Hilbert and ModelExists in its function-field BSD programme. This is also the README's stated connection. The native routes use Maculan's universal-extension theory and Bouthier–Česnavičius's henselian-stack theorem at the checked locators.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. Native extensions use Maculan, Épijournal 8 (2024), and Bouthier–Česnavičius, Ann. Sci. ENS 55 (2022), whose previous venue verification is retained. The lowest carriers exist at the pins; the assembly establishes the research connection.

**Summary.** Accepted with no blocking findings, one small correction and no format notes. The previous finding is repaired: signed Part I citations now resolve to its eligible new-roadmap pull request, and the renumbered supplier units still provide the required mathematics. The sampled source checks, adversarial computations, filed-text comparison and Lean elaborations support acceptance.

## C01 — Competing supplier additions need their numbers coordinated at merge time.

The additions are correctly numbered against main, but their present numbers also identify different additions at open heads. In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, pull request 9810, line 857, A1.10 is the isomorphism locus of a homomorphism; this package's `additions/addition-1-rigidity-jacobson.md`, line 1, uses it for Jacobson rigidity. In `TauCetiRoadmap/AdicSpacesPartIV/README.md`, pull request 9802, line 6445, F1.19 is the comparison of algebraic and weakly complete Čech cochains, whereas this package's addition 5 uses it for relative weak completeness. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, pull requests 7915 (line 9166) and 9840 (line 9391) use 4.27 for connectedness of zero schemes and Jouanolou torsors, respectively; pull requests 6898 (line 10156) and 8113 (line 10033) use 5.14 for Segre classes and dilatations. This package uses 4.27 for embedded deformations and 5.14 for the Euler sequence.

The second to merge renumbers its addition and its citations. Part I is a supplier, so if its A1.10 reaches main first, this package's rigidity unit takes the next available number. The unrelated revisions do not become mathematical suppliers merely because their numbers coincide. The already applied move of the two Layer 4 additions to 4.27 and 4.28 is correct against main's existing 4.26.

## Verified sound

Reviewed all nine numbered README sections, seven supplier units and the added Lean theorem, seven declarations of `Suggested.lean`, metadata, the manifest and all five numbered filed sections in board issue 45397. No maintainer notes were supplied. The mathematical package files were not changed. The nine seeded targets and changed citations were reopened; for unchanged material the preceding review's computed adversarial rows were retained and checked, rather than relying on its summary assertions.

### Previous remarks and changed passages

| previous remark | status | repaired passage and evidence |
|---|---|---|
| F01, unsigned Part I prerequisites | Repaired | README lines 92–93 now say “by the roadmap's name and the section's number after a section sign.” The Needs paragraphs at lines 210, 327–328, 440, 560 and 669–670 use `AbelianDualityAndLifting §1.1` or signed lists. The three Dependencies paragraphs agree. Part I §§1.1, 1.2 and 2.4 exist at pull request 9810, head `205cb48`; the prescribed section check resolves them there. |
| C01, competing addition numbers | Retained as C01, nonblocking | The new headings are “4.27 Embedded deformations of regularly immersed subschemes” and “4.28 Smoothness of Hilbert schemes at a point and lifting over henselian pairs”. Main has gained 4.26, on monomial ideals. All local references, the cross-reference from addition 3 and the graph-lifting route in addition 1 follow the new numbers. |
| Earlier F02, reduction on spectra | Remains repaired | Addition 1, lines 62–64: “has image `V(I)`, so it is surjective only when `I` lies in the nilradical of `R`”. For dual numbers the image is the entire singleton; for `ℤ_p`, `V(p)` misses `(0)`. The universal-functions hypothesis of the native rigidity theorem is also retained. |
| Earlier C02, model summary | Remains repaired | `Suggested.lean`, lines 35–39, promises a projective `B` with free `H¹` and that “`A` is a retract”, with “`r ∘ i = id_A`”. Lines 141–162 state exactly that. The product isomorphism is used by the README proof route, not asserted as a field of this signature. |

Searching the rest of the package found no remaining unsigned Part I prerequisite, no stale reference to the former 4.26 addition, and no recurrence of the two older repaired claims. The changes affect citations, not hypotheses or mathematical statuses. The obstruction class in the new 4.27 still maps to the smooth-scheme obstruction, its naturality clause still supplies the graph argument, and 4.28 supplies pointwise smoothness and the henselian lift. No route-specific restriction to good primes, computational algorithm, sorry-valued data, `set_option`, hidden instruction or machine path was found in the mathematical files. `core = true` is appropriate.

### Source sample and hypotheses

All nine seeded targets were checked. No locator marked unverified by the author was found. OAI26lib below means the formal source at commit `25d68c0`; FF abbreviates its `AlgebraicGeometry/FunctionFieldBSD` directory and MW its `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer` directory. These code sources have declaration locators, not printed pages. The native extensions 1.6 and 3.7–3.9 are explicitly derived from suppliers, not attributed to the OAI development.

| sampled target | text opened at locator | hypotheses, status and support |
|---|---|---|
| 1.1, relative weak completeness | MW/WeakCompletion.lean: `Growth`, `HasDigits`, `WeaklyComplete`; MW/WeakRing.lean: `Weak`, `bijective_modPower`, `hom_ext`, `weaklyComplete`, `lift`, `inWeak_bijective`, `map`, `isRegular`; MW/Integrality.lean: `WeaklyComplete.of_integral` | Finite generators, degree at most `n+1`, separatedness, arbitrary natural `p`, and the integral/separated target are retained. F1.19 extends the native finitely generated carrier, rather than pretending that it already handles arbitrary algebras and subrings. |
| 1.1, other clauses | FF/WeakCompletion/Defs.lean: `WC`, `WTest`, `DagFinite`; Noetherian.lean: `DagFinite.noetherian`, `DagFinite.wc`, `DagFinite.flat_unit`; WC.lean; FF/InfinitesimalLifting/DagFree.lean: `dagDomain`, `dagFree`; FFree.lean; FF/CrystallineCohomology/Scalar.lean: `Reduction`; HomOver.lean and HomCart.lean: `HomOver`, `comp`, `bc`, `equiv` | The test-ring condition is an alternative, zero or regular `p`; the model uses regularity. Domain/freeness retain the residue-domain, PID and Noetherian assumptions at their respective stages. Reduction means kernel exactly `pR`. Maps are natural additive maps over two bases. |
| 1.2, cocycle form | FF/InfinitesimalLifting/Cocy.lean: `Cocy`, `Triv`, `pull`; UVE.lean: `UVBase`, `Cocy`, `Split`, `IsUniversal`, `UVE` | The transport sign, zero normalisation, linearity on the kernel, all-ring quantification and separate constant-functions clause agree. The other characteristic-zero notion is explicitly distinguished. |
| 1.2, BC and existence | UVFamily.lean: `UVBC`, `nonempty_uve`; UVBCProof.lean; UVSpec.lean: `UVExists`; UVProof.lean; UVConstruct.lean; Coord.lean; FF/Assembly/BirchSwinnertonDyer.lean: `Lift.UVBC.functionBSD`, `Lift.UVExists.functionBSD` | BC assumes a Noetherian domain and constant fibre dimension. The assembly terms at OAI26lib lines 242–257 retain the stated dependency classes. The separate native construction uses the universal extension from AbelianSchemesAndArithmeticModuli A4.2 and a basis; it is not misattributed to the formal source. |
| 1.6 | AbelianSchemesAndArithmeticModuli A4.2 and A4.4; Maculan, arXiv:2212.05848v2, §2.7, Definition 2.19, Theorem 2.20 and Corollary 2.21, printed pp. 12–13 | Linear maps out of the dual of `R¹π_*O_A` classify vector extensions. A free `H¹` supplies a basis of the dual; conversely the coordinate universal property forces that map to be an isomorphism. The argument works on arbitrary affine bases, including disconnected ones, subject to the actual freeness condition. |
| 2.3 | FF/InfinitesimalLifting/Hilbert.lean: `Hensel`, `Unobstructed`, `Hilbert`; Step.lean; FF/CoherentSheaves/HilbertSchemes/Proof.lean: `Good`, `step`, `lift`, instance; assembly `Lift.Hilbert.functionBSD` | Surjectivity, henselianity, Artinian small-extension tests, and the filed Noetherian/PID/flat/projective hypotheses agree. The source's chart proof does not silently supply an actual Hilbert scheme; the package separately gives that route through the additions. |
| 2.3, supplier units | Stacks 02HX, More on Morphisms, Lemma 37.12.1(4), printed p. 39; 0CZU, Quot and Hilbert Spaces, Remark 99.7.9, printed p. 22 | 02HX supplies the pointwise smoothness test in the locally Noetherian finite-type setting. 0CZU supplies the quotient obstruction in Ext¹. The normal-bundle identification, comparison with the smooth-scheme obstruction and naturality are the addition's stated Čech derivation, not a claim that the tag states all those conclusions verbatim. |
| 2.4 | FF/InfinitesimalLifting/Criterion.lean: `Full`, `Full.unob`, `Lifts`, `prodLift`, `criterion`; Artin.lean: `exists_plus`; GraphLift.lean: `graphLift`; Ob2.lean: `ob2_zero`; Separates.lean: `delta`, `Separates`, `dual`, `twist`; Direction.lean: `obstruct`, `full`; Euler.lean | Properness, smoothness and cohomological surjectivity are retained. Rig, the lower bound and Hilbert occur where the source needs them. Separation ranges over all test schemes. The first direction assertion only requires a smooth commutative group; the second uses an abelian variety and acyclicity. Neither requires prime `p` or an immersion. |
| 3.5 | FF/InfinitesimalLifting/ModelProof.lean: `FiberSep`, `of_embedding`, `of_separates`, `lifts_product`, `hensel`, `model_pair`, instance; ModelSpec.lean: `ModelExists`; FF/CrystallineCohomology/Model.lean: `Model`; FF/WeakCompletion/Lift.lean: `WC.smooth_lift`; assembly `Lift.ModelExists.functionBSD` | H1 retains its four classes and internal-source status. Mod retains five classes, prime and regular `p`, weak completeness, dagger-finiteness, and reduction data. Its maps give a retract and impose no compatibility between the two universal vector extensions. The exported product lift and instance are distinguished from the internal lemmas. Assembly lines 360–367 show all five inputs. |
| 3.7 | PELModuli M1.5, M2.4, M2.8, M5.2; SchemeAndStackFoundations 1.31; Bouthier–Česnavičius, arXiv:1908.07480v4, Proposition 2.1.4, printed p. 7 | The level-one Siegel stack uses fibrewise polarisation type, not a chosen trivialisation of the kernel. Its diagonal is finite, hence quasi-affine; smoothness holds after the degree is inverted. The henselian-stack proposition applies to arbitrary pairs. Genus zero is addressed separately. |
| 3.8 | 3.7; AbelianSchemesAndArithmeticModuli A2.3, A2.5, A3.6; AlgebraicModuliForArithmeticGeometry 1.4; pinned `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` | A sufficiently large `p`-multiple of an ample class makes the separator ample without changing its restriction on `p`-torsion. The finite kernel's order, not merely its rational points, is tested. The Noetherian quotient is used for a uniform twist; Noetherianity of `R` is not introduced. |
| 3.9 | 1.6 and 3.8; AbelianSchemesAndArithmeticModuli A2.2, A4.4; SchemeAndStackFoundations 2.6; pinned Nakayama | Finite locally free cohomology commutes with reduction. A lifted basis gives a surjection, it splits, and its finitely generated kernel has zero reduction, hence is zero. This does not require `R` to be Noetherian. The theorem states the retract; the proof obtains it from a product lift. |

Stacks 02VL, Descent, Lemma 35.23.29, printed p. 59, was also opened for the smooth-torsor addition: smoothness is fpqc local on the base. The manuscript OAI26TCD is used only for provenance; it supplies no theorem in this sample. No source needed for these checks was unreadable. The three works cited by the package are recorded in its manifest; Maculan and Bouthier–Česnavičius were consulted to check its suppliers, not inserted as new direct citations into the package.

### Adversarial computations

These computations cover the nine sampled targets, all headline families and all seven additions. The unchanged computed rows from the preceding review are retained below; changed citations and the sampled interfaces were rechecked. Negative controls are compared with the actual hypotheses, not treated as counterexamples after removing them.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1(a), weak sums | `p=0`, `p=1`, zero ring | At `p=0`, all positive-power ideals are zero and the sum is `x₀`; completion is `A`. At `p=1`, the intersection is `A`, so separatedness forces `A=0`, whose only sum is zero. | Boundary cases agree. | None. |
| 1.1(a), weak completeness versus Jacobson membership | `ℤ`, `p=2`; `ℤ_(5)` | Digits `(0,1,0,1,…)` sum to `2/(1−4)=−2/3`, not an integer. In `ℤ_(5)`, `f=T²+1` has `f(2)=5` and derivative `4` invertible mod 5, but no rational root. | Neither the integer ring nor Jacobson membership alone supplies weak completeness. | None. |
| 1.1, reduction and domain clauses | `ℤ_p→ℤ/p`; `ℤ_p→ℤ/p²`; ramified `ℤ_p[t]/(t²−p)` | Kernels of the two maps are `(p)` and `(p²)`; `p` is nonzero in the second quotient. The ramified reduction has nonzero `t` with `t²=0`, although `p` is regular upstairs. | The exact-kernel and residue-domain hypotheses matter. | None. |
| 1.1(c), base-change maps | `𝔾_a`, multiplication by 2 then 3 | `T↦2T↦6T`; after base change to `𝔽₅`, both composites give `T`. Identity gives `T`, zero homomorphism gives `0`. | Composition and naturality have the intended direction. | None. |
| 1.1(d), finite flat versus free | PID; `(2,1+√−5)⊂ℤ[√−5]` | Rank-zero module is zero. The ideal has norm 2, but `a²+5b²=2` has no integer solutions, so the rank-one projective ideal is not principal/free. | Arbitrary domains cannot replace the stated freeness condition. | None. |
| 1.2(a), cocycle sign | A coboundary whose chosen point values along two maps are `0,1,4` | Successive differences are `1,3`; composite difference `4=1+3`. A torsor coordinate `2` becomes `3`, then `6`, equal to `2+4`. | Plus sign in transport agrees with trivialisation. | None. |
| 1.2(b,c), linear splitting | Rank zero; rank one in characteristic `p` | Zero vector kernel is zero. For `q(T)=T^p−aT`, `q(r)−r q(1)=r^p−r≠0` in `𝔽_p[r]`; for a linear map `br`, this difference is zero. | Kernel-linearity excludes the Frobenius impostor. | None. |
| 1.2(d), BC | Complex `[k[t] --t→ k[t]]` in degrees 0 and 1 | `H⁰=0`, so tensoring it with `k` gives zero; specialising the complex at `t=0` gives `H⁰=k`. Generic and special fibre dimensions are 0 and 1. | Constant dimension is a real hypothesis. | None. |
| 1.2(e), 1.6, coordinate existence | Point, elliptic curve, components of dimensions 1 and 2 | `H¹` ranks are respectively 0, 1, and `(1,2)`. A free module has component ranks `(n,n)`, never `(1,2)`. Over the zero ring all these modules are zero. | The all-ring iff retains the global basis requirement. | None. |
| 2.3(b), small extensions | `k[x]/x³→k[x]/x²`; `k[x]/x³→k` | First kernel is `kx²≠0`, killed by `(x)`; second kernel is `(x)` with `(x)·(x)=(x²)≠0`. | Only the first is a small extension of the indicated form. | None. |
| 2.3(c), Hilbert tangent/obstruction | Origin in `𝔸¹`, lifted to `k[ε]`; empty and full closed subschemes | Origin lifts have ideals `(x−aε)`, `a∈k`, tangent dimension 1, `H¹(N)=0`. Empty/full subschemes have normal sheaf zero and zero obstruction; the full lift is the ambient scheme. | Tangent directions and degenerate lifts agree. | None. |
| 2.4(a), primitive obstruction | `e₁∧e₂`, characteristic 2 and 3 | Reduced coproduct is `e₁⊗e₂−e₂⊗e₁`; coefficients are `(1,1)` in characteristic 2 and `(1,2)` in characteristic 3, both nonzero. | No division by 2 or by the degree is being used. | None. |
| 2.4(c), scheme-theoretic torsion | Elliptic `L=O([0])`, `L=O(p[0])`; supersingular fibre | First Mumford kernel is zero; second is `E[p]`, of rank `p²`, even when `E[p](k̄)` has only the identity. | Field points alone would give the wrong separation test. | None. |
| Native separation predicate on wider carriers | Trivial line on constant `S₃`, `p=2`; constant `C₃`, `p=2` | All translation differences are the trivial class. A transposition has square 1 but is not 1, so separation fails for `S₃`; in `C₃`, `z²=1` forces `z=1`, so it holds. | The definition meaningfully admits groups; the abelian theorems do not claim these are abelian schemes. | None. |
| 2.4(c1), Poincaré class | Principally polarised elliptic curve and its dual | Product Mumford map has block matrix `[[0,1],[1,0]]`; square is the identity, determinant `−1`, kernel zero. Restriction of the Poincaré class to either axis is trivial. | Separation does not mean ampleness. | None. |
| 2.4(c2), twisting | Elliptic class of degree 1 plus `p` times degree `n` | Mumford maps are `[1]` and `[1+pn]`; on `E[p]`, both are `[1]` since `[pn]=0`. | Twisting preserves the scheme-theoretic kernel on torsion. | None. |
| 2.4(d), direction and fullness | Smooth plane cubic, char 2; degree 3 line in char 3 | In char 2, degree is 3, kernel rank 9 and its 2-torsion is zero; `dim Lie=dim H¹(O)=1`, so the injective boundary is bijective. Euler gives `H¹(i*T)=0`. In char 3 the same line has `K[3]=E[3]`, rank 9, so the hypothesis fails. | Small primes are handled, not omitted. | None. |
| 3.5 H1 and dual product | `R=ℤ₅`, quotient `𝔽₅`, `E:y²=x³+x` | Discriminant `−64` is 1 mod 5, so the same equation gives a smooth lift. A product lift has dimension 2 and `H¹` rank 2; `(a↦(a,0)↦a)` is the identity. | Lift and retract conclusions are distinct and correctly directed. | None. |
| 3.7, no uniqueness claim | Over `ℤ₅`, `y²=x³+x` and `y²=x³+x+5` | Discriminants are `−64` and `−10864`, both 1 mod 5. Both reduce to the same curve, but their characteristic-zero `j` values are `1728` and `6912/679`, unequal. | Polarised existence does not imply unique lifting. | None. |
| 3.8, positive integer and ample twist | `p=1`; elliptic twist at `p=2` | If `1=0` in the quotient, `I=R`; a henselian pair then forces `R=0`. At `p=2`, degrees `1+2n` are odd and restrict to identity on 2-torsion. | No prime-only hypothesis is hidden. | None. |
| 3.9, wider residue ring | `k=𝔽_p[[x,y]]`; `k=𝔽_p×𝔽_p` | In the first ring, finite projectives are free but `(x,y)/(x,y)²` has dimension 2, so the ring is not a PID. In the second, `𝔽_p×0` has ranks `(1,0)` rather than `(n,n)`. | The free-projective condition is wider than PID and excludes varying ranks. | None. |
| A1.10, lifted law | `m(u,v)=u+v+c` on a dual-number deformation | Unit is `−c`; both associative composites are `u+v+w+2c`. Translation by `c` identifies this with the original group law. | A specified old unit is not incorrectly imposed. | None. |
| A1.10, flatness in (I) | `Spec k→Spec k[ε]/ε²` | After reduction the ring map is `k→k`; before reduction its kernel is `(ε)≠0`. | Removing flatness would make (I) false. | None. |
| A1.10, repaired final sentence | `R=k[ε]/ε²`, `I=(ε)`; `R=ℤ_p`, `I=(p)`; `I=0` | Images are respectively the entire singleton spectrum, the closed point without `(0)`, and all of `Spec R`. The nilradicals are `(ε)`, `0`, and unchanged by choosing `I=0`. | Image equals `V(I)` in each case; F02 is repaired. | None. |
| SSF 4.27, embedded functoriality | Origin in `𝔸¹`, map to `𝔸¹` by `x↦2x`, dual-number displacement `aε` | Normal map is multiplication by 2; displacement becomes `2aε`; both obstruction classes are zero. In characteristic 2 the normal map and induced displacement are both zero. | Variance and small-characteristic convention agree. | None. |
| SSF 4.28, fixed residue smoothness test | `Spec k[t]/t²→Spec k`, `t↦ε` over `k[ε]/ε²` | A proposed lift `t↦ε+aε²` to `k[ε]/ε³` has square `ε²≠0`, so it fails. For `𝔸¹`, the same coordinate lifts freely. | The lifting test distinguishes a singular point from a smooth one. | None. |
| SSF 5.14, Euler map | Two coordinates on `X₀≠0`; one or zero coordinates | Normalised map is `(s₀,s₁)↦s₁−xs₀`, with kernel generated by `(1,x)`. One coordinate gives an isomorphism `O→L` and zero tangent; zero coordinates force the source empty. | Sign, kernel and empty case agree. | None. |
| F1.19, freeness lifting | A finite projective `M` with `M/pM≅kⁿ` | Lifted `Rⁿ→M` has cokernel `C=pC`, hence zero. Splitting yields finite `Q` with `Q/pQ=0`, so `Q=pQ=0` and rank is `n`. | No hidden completeness or Noetherian assumption in this Nakayama step. | None. |
| RD.3.56, root construction | `n=1`, `f=T(T−1)+p(b₀+b₁T)`, `T=1+pU` | `f=p[(b₀+b₁)+(1+pb₁)U+pU²]`; `c=b₀+b₁`, `d=b₁`, `u₀=−c`, `u₁=dc−c²`, degrees 1 and 2, within bound `2m+1`. | No cancellation of a possibly nonregular `p` is required to produce the root. | None. |
| SSF 1.35, smoothness of torsors | Trivial `𝔾_a` torsor; trivial `μ_p` torsor in char `p` | `𝔾_a` has tangent dimension 1 and is smooth. `μ_p` has equation `(t−1)^p=0`, tangent dimension 1 but dimension 0, hence is not smooth. | Smoothness of the entire group is essential. | None. |
| Repaired model summary | An elliptic `A`, with `B_k=A×A` and the two canonical maps | `r(i(a))=r(a,0)=a`, while `dim A=1` and `dim B_k=2`. The signature supplies this retract identity, projectivity and free `H¹`, but no product-isomorphism field. | The revised summary states exactly those conclusions. | None. |
| Changed citations in 2.4 and addition A1.10 | Elliptic graph and its two axes | `H¹(E×E,O)=k²`; restriction to the axes sends `(a,b)` to `(a,b)`, with zero kernel. The two restrictions of the graph obstruction are zero, hence its class is zero. | The naturality input is now 4.27(c), followed by henselian lifting 4.28(b). | Number changes preserve the route. |
| Changed Part I inputs | Elliptic curve versus affine additive group | Elliptic: `rdim=1=h¹`; affine additive group: `rdim=1`, `h¹=0`. | Part I 1.2 assumes an abelian variety; the lower bound is not extended to a nonproper group. | None. |
| Composite parameter in 2.4 and 3.8 | `p=6`, characteristic 2, elliptic line of degree 3 | `K=E[3]` has rank 9; `K[2]=0` but `K[6]=E[3]≠0`. | The stated 6-torsion condition is stronger than testing only the residue characteristic and is used as stated. | None. |

The primitive exterior-algebra argument uses injectivity on basis wedges, not the composite with exterior multiplication, which multiplies by the degree. Terminal and empty Checks stay in the README and do not become admitted Lean targets.

### Supplier and order audit

Every cross-roadmap citation was resolved against main, the eligible new-roadmap heads, or the actual addition supplied here. Part I was read at pull request 9810, `205cb48`; DivisorClassesOnSurfacesOverFiniteFieldsPartII at 8589, `b7db0ce`; and DivisorClassesOnSurfacesOverFiniteFields at 8015, `a9f7fc6`. In the following table, “main” means the cited section was opened in `TauCetiRoadmap/<name>/README.md`, and “addition” means the unit in this package, not an unwritten contract.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting §1.1 | yes, 9810 | yes | Groups over two bases and Cartesian arrows. |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, 8589 | yes | Points, Pic and coherent cohomology. |
| 1.1 | AdicSpacesPartIV §F1.5 | main, line 3526 | yes | Weak completion of a finitely generated algebra over a complete DVR. |
| 1.1 | AdicSpacesPartIV Layer F1, relative weak completeness | addition F1.19 | yes | Arbitrary subring, quotients, universal property, domain and free-module clauses. |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes, 9810 | yes | Groups, the lower bound and `h¹=dim`. |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, 8589 | yes | Native line classes and cohomology. |
| 1.2 | JacobianChallenge §C.2 | main, line 466 | yes | Perfect cohomology complex and constant-rank base change on the reduced base. |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | main | yes | Torsors, `H¹`, affine vanishing and topology comparison. |
| 1.2 | SchemeAndStackFoundations Layer 1, smooth torsors | addition 1.35 | yes | Smooth vector-group torsor over any base. |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | main | yes | Universal functions, invariant forms, dual, linear universal extension and cohomology. |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4 | main | yes | Arbitrary-base finite locally free kernel and classification by linear maps. |
| 1.6 | SchemeAndStackFoundations Layer 1, smooth torsors | addition 1.35 | yes | Smoothness in the coordinate construction. |
| 2.3 | AbelianDualityAndLifting §1.1 | yes, 9810 | yes | Cartesian arrows. |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, 8015 | yes | Projectivity by a finite projective-space embedding. |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | main | yes | Henselian pairs, smooth-stack lifting, Artinian tests and Hilbert schemes. |
| 2.3 | SchemeAndStackFoundations Layer 4, embedded deformations and Hilbert smoothness | additions 4.27, 4.28 | yes | Obstruction, pointwise smoothness and henselian lifting. |
| 2.3(c), tangent comparison | AlgebraicModuliForArithmeticGeometry §8.4 | main, line 9936 | yes | General Hilbert tangent space `Hom(I_Z,O_Z)`. |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes, 9810 | yes | Faithful rows; lower bound; existence, pair, swap and polar clauses. |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | main | yes | Mumford additivity, kernel and exterior cohomology. |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1, Jacobson rigidity | addition A1.10 | yes | Rigidity and lifting group laws; no dependency back on this roadmap. |
| 2.4 | SchemeAndStackFoundations Layers 4 and 5, the three added units | additions 4.27, 4.28, 5.14 | yes | Naturality/comparison of obstructions, henselian graph lifting and Euler sequence. |
| 2.4, comparison only | AbelianSchemesAndArithmeticModuli §§A4.7, A4.8 and A4.12 | main, lines 2000, 2223, 2303 | yes | PD, complete-local and odd-prime finite-level statements have different hypotheses and conclusions. |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes, 9810 | yes | Dual pairs; existence and pairing over a field. |
| 3.5 | JacobianChallenge §C.2 | main | yes | Base change of the acyclic line bundle. |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | main | yes | Henselian permanence and Serre vanishing. |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | main, line 516 | yes | Fixed twists become relatively very ample. |
| 3.5 | AdicSpacesPartIV Layer F1, relative weak completeness | addition F1.19 | yes | Noetherian, domain and free-flat consequences. |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3, weak completeness and henselianity | addition RD.3.56 | yes | Henselianity at arbitrary natural `p`. |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, 8015 | yes | Native projectivity convention. |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | main, lines 1445, 4556 | yes | Idempotents and smooth stacks with quasi-affine diagonal over arbitrary henselian pairs. |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | main | yes | Abelian schemes, polarisations, graph bundle, very ample cube and kernel rank. |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8 and M5.2 | main, lines 1511, 2019, 2145, 3306 | yes | Smooth level-one Siegel stack, finite diagonal and fibrewise polarisation type. No global kernel trivialisation is required. |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 | main | yes | Additivity, polarisation and rank of the kernel. |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | Uniform positive twist over the Noetherian quotient. |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4 | main, lines 909, 1809 | yes | Poincaré class; finite locally free cohomology commuting with arbitrary base change. |
| 3.9 | SchemeAndStackFoundations §2.6 | main | yes | Affine interpretation of the higher direct image. |
| Addition A1.10 | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | main; additions 2, 3 | yes | Invariant differentials, differences of lifts, naturality and Hilbert lifting. |
| Addition A1.10 | JacobianChallenge §C.2 | main | yes | Semicontinuity of `h⁰`. |
| Addition A1.10 | EllipticSurfacesAndUniruledness §0.4 | main, line 263 | yes | Coherent Künneth on the proper abelian fibre. |
| Addition RD.3.56 | AdicSpacesPartIV §F1.19 | addition 5 | yes | Linear-growth sums and Jacobson membership. |
| Addition RD.3.56 | SchemeAndStackFoundations §0.14 | main | yes | Polynomial-root criterion and smooth lifting. |

The within-supplier inputs were read as well: A1.10 uses A0.3 and A1.2; 1.35 uses 1.15; 4.27 uses 2.6, 4.1, 4.2 and 4.6; 4.28 uses 0.14, 1.31, 4.2, 4.14 and 4.27; 5.14 uses 0.3, 4.1 and 5.4; F1.19 uses F1.5. The existing RD.3.38, line 6187, treats finitely generated algebras over a complete DVR, not the arbitrary-subring result of RD.3.56. The last main units are A1.9, SSF 1.34/4.26/5.13, F1.18 and RD.3.55. Seven records have seven supplied units; no existing unit is replaced, and no supplier gap is left.

The prescribed dependency check returned:

```text
depcheck: 168 roadmaps, 1155 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 205cb48); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 151a7047e236 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check emitted an UPWARD or CYCLE line. The signed references are now actually resolved, unlike the exception in the previous text. Part I's references to this Part II are downstream-consumer descriptions, not prerequisite edges. The new units have order 4.27 → 4.28 → A1.10 and F1.19 → RD.3.56, followed by their uses here. The native route runs 1.2 → 1.6 and 3.7 → 3.8 → 3.9.

### Ownership and overlaps

The object search covered the pinned trees, main, the supplied board packages and open roadmap heads using the roadmap service. The board-package index was read before drawing absence conclusions. Main has no folder for this roadmap; no second copy, dropped cited ID or competing revision of this roadmap was found. General universal extensions remain owned by AbelianSchemesAndArithmeticModuli A4.2, while the coordinate-cocycle comparison and the present henselian lifting/model consequences belong here. The weak-completion addition generalises the native finite-type carrier; existing native quotient, Jacobson and finite-type completion results are cited, not claimed afresh.

The closest current scopes were read: CrystalsAndSyntomicWindowsPartIII (9802), CrystalsAndSyntomicWindows (9840), AbelianDualityAndLifting (9810), CrystalsAndSyntomicWindowsPartV (9838), CrystalsAndSyntomicWindowsPartII (9836), and main's TateShafarevichFiniteness, SchemeAndStackFoundations and NeronModelsAndSemistableAbelianVarieties. Part III owns test-ring universality, coordinates, jets and the weak logarithm, and imports the all-ring coordinate extension and model inputs here. The crystals base owns its punctured rings, tangent/Frobenius interfaces and Artin–Schreier class; Part II owns derivations, restricted powers and Cartier/transport interfaces; Part V owns determinant and trace constructions. Part I owns the dual-pair and abelian-group interfaces used here. Néron models extend generic-fibre data and do not duplicate lifting prescribed closed-fibre abelian schemes along henselian pairs; TateShafarevichFiniteness does not own these lifting statements.

Overlap check: read CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows, AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartII, TateShafarevichFiniteness, SchemeAndStackFoundations and NeronModelsAndSemistableAbelianVarieties; shared dual pairs and source group interfaces belong to Part I, standard universal vector extensions to AbelianSchemesAndArithmeticModuli, relative weak completeness to AdicSpacesPartIV, smooth torsors/embedded deformations/Hilbert smoothness/Euler to SchemeAndStackFoundations, and all-ring cocycle universality plus henselian lifting/models to this Part II. The crystals roadmaps consume these objects; C01 concerns numbers, not a second mathematical owner.

### Pinned declarations and elaboration

The prescribed `lake env lean` invocation on `packages/AbelianDualityAndLiftingPartII/Suggested.lean`, from the pinned content checkout, exited 0 with exactly three warnings, all for `sorry`, at lines 107, 121 and 141. No missing Tau Ceti object required building. Appending the rigidity unit to a disposable copy of its supplier's signatures also elaborated: only the existing 21 `sorry` warnings and the added theorem's `sorry` warning. No library file was edited and no Lean process was left running.

All seven package declarations were checked with `#check @name` in one copy, and the appended theorem was checked likewise. The signatures retain Noetherianity where promised, surjectivity, henselianity, positivity and vanishing of `p`, relative ampleness or projectivity, scheme-theoretic separation, the finite-projective freeness condition, and the actual `B` in the base-scheme instance. The added rigidity theorem retains `[IsNoetherianRing R]`, Jacobson containment and both `[IsMonHom]` instances. No binder repair was needed.

For each of the three admitted package theorems and the one supplier theorem, the one-tactic probe tried `rfl`, `infer_instance` and `simp` on a disposable copy; none closed. The nearby library lemmas below supply inputs, not these conclusions. No definition-restatement, boundary-case or Check padding was identified. The native definitions have real bodies, and all seven names attributed to the package occur in its Lean file.

| pinned declaration or carrier opened | file and line at the pin | significance |
|---|---|---|
| `AbelianScheme`, `baseChange` | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`:72, 122 | Proper, smooth, geometrically connected group; no projectivity or polarisation field. |
| `AbelianScheme.prod`, projections and pairing | `TauCeti/AlgebraicGeometry/AbelianScheme/Product.lean`:73, 119, 140 | Native product and retract direction. |
| `LineBundleClass`, `pullback` | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean`:50; `TauCeti/AlgebraicGeometry/LineBundle/Functoriality.lean`:644 | Actual invertible-sheaf classes and pullback, not free predicates. |
| `LineBundleClass.IsRelativelyAmple` | `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`:111 | Ampleness on inverse images of affine opens. |
| `IsProjective` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`:37 | Finite-type quasi-coherent projective bundle embedding; over an affine base this supplies a finite projective-space embedding. |
| `Scheme.Modules.Cohomology`, `cohomologyBaseModule` | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`:73; `TauCeti/AlgebraicGeometry/Cohomology/Module/Base.lean`:48 | Native sheaf cohomology and the correct base-ring action. |
| `HenselianRing` | `Mathlib/RingTheory/Henselian.lean`:80 | Includes the Jacobson condition and simple-root lifting; no implicit Noetherianity. |
| `CategoryTheory.Hom.group` | `Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean`:61 | Makes `z ^ p = 1` the intended torsion condition. |
| `AdicCompletion.flat_of_isNoetherian` | `Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`:375 | Flatness with the stated Noetherian input. |
| `AdicCompletion.faithfullyFlat_of_le_jacobson` | `TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean`:54 | Flatness and Jacobson containment are both required and supplied. |
| `Module.free_of_finite_type_torsion_free` | `Mathlib/LinearAlgebra/FreeModule/PID.lean`:349 | Finite generation over a PID; not arbitrary-domain freeness. |
| `Module.Flat.projective_of_finitePresentation` | `Mathlib/RingTheory/Flat/EquationalCriterion.lean`:286 | Finite presentation supplied by Noetherianity where used. |
| `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` | `Mathlib/RingTheory/Nakayama.lean`:126 | Name still exists, with finite-generation and Jacobson hypotheses. |
| `Ideal.iInf_pow_eq_bot_of_isLocalRing` | `Mathlib/RingTheory/Filtration.lean`:430 | Noetherian local Krull intersection, used stalkwise. |
| `RingHom.henselianRing_of_surjective` | `TauCeti/RingTheory/Henselian/Quotient.lean`:36 | Quotient permanence without an additional kernel relation. |
| `Ideal.henselianRing_radical`, `henselianRing_of_le` | `TauCeti/RingTheory/Henselian/Radical.lean`:35; `TauCeti/RingTheory/Henselian/Ideal.lean`:41 | Radical and smaller-ideal permanence. |
| `TauCeti.henselianRing_iff_forall_comp_surjective` | `TauCeti/RingTheory/Henselian/Section.lean`:158 | Étale lifting characterisation, including recovery of Jacobson containment. |
| `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` | `TauCeti/RingTheory/Henselian/RootCriterion.lean`:90 | Exactly the polynomial criterion in addition 6. |
| `TauCeti.Dagger.weakCompletion` | `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`:222 | Defined for a finitely generated algebra as a subalgebra of completion. |
| `quotientPowEquiv`, `isHausdorff`, `algHom_ext`, `map` | `TauCeti/RingTheory/Dagger/WeakCompletion/Quotient.lean`:158, 179, 192; `TauCeti/RingTheory/Dagger/WeakCompletion/Map.lean`:78 | Quotients, separatedness, uniqueness and functoriality already supplied. |
| `isUnit_one_sub_algebraMap_mul`, `algebraMap_mem_jacobson` | `TauCeti/RingTheory/Dagger/WeakCompletion/Jacobson.lean`:167, 190 | Unit and radical statements already supplied for that carrier. |
| `isNoetherianRing`, `faithfullyFlat_piAdicCompletion` | `TauCeti/RingTheory/Dagger/WeakCompletion/Noetherian.lean`:77; `TauCeti/RingTheory/Dagger/WeakCompletion/FaithfullyFlat.lean`:64 | Valuation-unit-ball and Noetherian hypotheses match the native prime-specific application. |
| `TauCeti.Dagger.IsWeaklyCompleteFG` | `TauCeti/RingTheory/Dagger/IntegralWashnitzer/WeaklyCompleteFG.lean`:66 | Quotient of an integral Washnitzer algebra in finitely many variables. |
| `TauCeti.GroupScheme.mumfordPicardMap` | `TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.lean`:64 | Picard-valued family, not a represented dual or a polarisation carrier. |
| `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` | `TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean`:118 | All scheme-valued points killed by the constant rank. |
| `CommHopfAlgCat.IsShortExact.regularVectorSection` | `TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean`:265 | Affine extension with projective vector module, not universal extension of a proper abelian scheme. |
| `AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app` | `TauCeti/AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean`:33 | Surjective base change and the universal-functions hypothesis; the repaired addition records both. |
| `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents` | `TauCeti/AlgebraicGeometry/AbelianScheme/Rigidity.lean`:84 | Requires reduced base; the addition allows nonreduced Noetherian bases. |
| fpqc effective-epimorphism instance | `Mathlib/AlgebraicGeometry/Sites/Fpqc.lean`:115 | Flat, quasi-compact surjection suffices for descent of the unit section. |

The nearby `CommRing.Pic.mul_eq_tensor` (`Mathlib/RingTheory/PicardGroup.lean`:517) concerns tensor products of invertible modules, not translation differences. `Module.free_of_flat_of_isLocalRing` (`Mathlib/RingTheory/LocalRing/Module.lean`:300) gives a freeness input, not a model. Searches of the actual abelian-scheme, Picard and vector-extension objects found no pinned dual-abelian, polarisation or universal-abelian-vector-extension carrier contradicting the omitted-headline explanation. All seven identifiers attributed to this package in the README match its seven declarations.

### Headlines and downstream use

The opening names four headline families: separating-class lifting (3.8 with filed H1 in 3.5), polarised lifting (3.7), the coordinate-extension iff (1.6), and models (3.9 with filed Mod in 3.5). The statable separating-class results and the projective/free-`H¹`/retract result are in Lean. The module docstring individually names the missing coordinate extension, UVE-bearing model, dual-pair product and polarisation carriers. Their absence is not filled by a `Prop` stand-in. The repaired model summary now agrees with the conclusion actually tested.

Downstream use: universal vector extensions for the crystals route, 6 clauses: abelian scheme and base change → native `AbelianScheme` and Part I §1.1; cocycles/coordinate kernel → 1.2(a–c); linear universal property → 1.2 Comparison and AbelianSchemesAndArithmeticModuli A4.2; coherent base change → 1.2(d), JacobianChallenge C.2 and A4.4; global basis → 1.1(d), 1.6; all base changes and smooth total space → 1.2(c), SSF 1.35. The coordinate carrier remains a README construction, correctly named as missing at the pins.

Downstream use: H1 and arbitrary-henselian separating-class lifting, 7 clauses: pair and surjection → 2.3(a), native `HenselianRing`; abelian scheme → native carrier and Part I §1.1 for the formal route; positive integer zero in the quotient → explicit theorem binders; relative ample class → explicit hypothesis and AlgebraicModuliForArithmeticGeometry 1.4; scheme-theoretic separation → 2.4(c), `SeparatesTorsion`, `SeparatesTorsionOnFibres`; projective lift → 3.7–3.8 through PELModuli M5.2 and SSF 1.31; reduction isomorphism → explicit native base-change conclusion. Both native signatures elaborate without an extra hypothesis.

Downstream use: models for CrystalsAndSyntomicWindows and FunctionFieldLeadingTerms, 7 clauses: weakly complete reduction → 1.1(a,b), F1.19, RD.3.56; dual pair and separator on the product → Part I §§1.1, 2.4 or A2.2 with 2.4(c1); product lift → 3.5(c), 3.8; free `H¹` → 3.9, A4.4 and Nakayama; coordinate extension → 1.6; maps over two bases → 1.1(c); retract identity → 3.5(e), 3.9 and native product morphisms. The native model signature elaborates. The source's UVE-bearing model itself is explicitly not statable at these pins. Part I's new-roadmap pull request supplies the formal interfaces at the head resolved below.

### Fidelity to the filed text

| filed section in board issue 45397 | package location | comparison |
|---|---|---|
| §1: weak completeness, reductions, HomOver, free flat modules | 1.1; F1.19 | Reworded; arbitrary-natural-`p` statements and the prime-specific native comparison remain separate. |
| §2: cocycles, coordinate extensions, BC, UV and comparison | 1.2 | Reworded; the named source classes, proved-source statuses and native comparison route remain. |
| §3: henselian surjections, small extensions, Hilb | 2.3; SSF 4.27 and 4.28 | Reworded. The general tangent clause is carried by citation of AlgebraicModuliForArithmeticGeometry 8.4, while the normal-bundle obstruction uses the stated regular immersion. |
| §4: fullness, criterion, separation, direction | 2.4; A1.10; SSF 5.14 | Reworded; all-scheme torsion tests, arbitrary `p`, named classes and non-uniqueness are preserved. The corrected F02 sentence is commentary beyond the filed rigidity passage, not a change of its statement. |
| §5: H1, product lift, henselianity and Mod | 3.5; RD.3.56 | Reworded; the special cases remain targets with their filed hypotheses and statuses, beside the more general native results. |

All seven filed additions have actual units with the same mathematical owners. Part I's filed §§1, 2 and 4 are its actual §§1.1, 1.2 and 2.4; this follows the same text under its present numbering, not a redirection to a different supplier. The filed end goal, global-function-field BSD and finiteness of the Tate–Shafarevich group given named inputs, remains in the opening. Neither H1 nor H2 is replaced by the new general theorem. No status was weakened and no filed statement was dropped.

Filed text: 5 sections compared; departures: none.

### Source independence, research connection and scope

Source independence: 18 passages compared with 4 sources: the nine sampled sections, seven supplier units and two headline docstrings. No non-forced copied prose or reused figure/table was found. Largest share OAI26lib: 34 of 37 distinct result-source module/tag locators in the README references, counting modules once and Stacks tags separately, excluding the provenance manuscript. Its module layout/imports were compared instead of a nonexistent prose contents page: independent. The prerequisite chains 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the main order; the supplier-based extensions 1.6 and 3.7–3.9 have their own dependency route.

Research link: OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, assembles UVBC, UVExists, Hilbert and ModelExists in its function-field BSD programme. This is also the README's stated connection. The native routes use Maculan's universal-extension theory and Bouthier–Česnavičius's henselian-stack theorem at the checked locators.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. Native extensions use Maculan, Épijournal 8 (2024), and Bouthier–Česnavičius, Ann. Sci. ENS 55 (2022), whose previous venue verification is retained. The lowest carriers exist at the pins; the assembly establishes the research connection.

## Beyond the filed text

The additional targets are arbitrary-ring coordinate existence (1.6), arbitrary-henselian polarised lifting (3.7), the more general separating-class lift (3.8) and model theorem (3.9), together with native acceptance signatures, explicit negative controls and supplier derivations. The filed special statements remain beside them with their statuses. This repair adds no mathematical target: it corrects citation forms and follows two supplier additions to their next free IDs.

## Not verifiable

- The external OAI26lib proof terms were read at commit `25d68c0`, not rebuilt with that development's toolchain. The passing elaborations are the acceptance signatures at the supplied Mathlib and Tau Ceti pins.
- No required sampled source was unreadable. Source code has declaration locators rather than printed pages; the Stacks and two supplier-source pages were read at the printed locators recorded above.
- Automatic checks set aside as false positives: the two unresolved citation leads, SSF 1.35 and RD.3.56, are supplied additions. Same-number sections in unrelated open revisions are not dependencies on those revisions. The claimed present SSF 1.35 collision with DonaldsonThomasTheoryDictionary is refuted by its `packages/DonaldsonThomasTheoryDictionary/additions.json`, which assigns the good-moduli-space unit 1.33; its Segre unit is 5.14. The claimed present SSF 4.28 collision with TwistedBundlesAndHermitianPencilsPartII is refuted by its `packages/TwistedBundlesAndHermitianPencilsPartII/additions.json`, which assigns its two Layer 4 additions 4.26 and 4.27. The verified open-head collisions are C01.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "265e0229fd21f5d201c86c9cd589c384325976ed", "job": "REV-PKG-AbelianDualityAndLiftingPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
