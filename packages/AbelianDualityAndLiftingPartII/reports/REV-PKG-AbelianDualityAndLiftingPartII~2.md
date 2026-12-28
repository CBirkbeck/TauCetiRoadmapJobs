<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8141763099 -->
Review (codex) of b14b5e8

Verdict: needs_changes

**Source independence:** 18 passages compared with 4 sources, comprising the nine sampled sections, seven supplier units and two headline docstrings; no non-forced copied prose or reused table/figure found. Largest share OAI26lib: 34 of 37 distinct result-source module/tag locators in the README references, counting modules once and Stacks tags separately, excluding the provenance-only manuscript. Its module layout/imports, rather than a nonexistent prose contents page, were compared: independent. The dependencies 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the main order; 1.6 and 3.7–3.9 provide a separate supplier-based route.

**Research link:** OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, assembles UVBC, UVExists, Hilbert and ModelExists in its function-field BSD programme. This is the README's stated connection. The native routes also apply Maculan's universal-extension theory and Bouthier–Česnavičius's henselian-stack theorem at the locators checked above.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. Native extensions use Maculan, Épijournal 8 (2024), and Bouthier–Česnavičius, Ann. Sci. ENS 55 (2022), whose venue verification in the previous review is retained. The lowest carriers exist at the pins; the assembly establishes the research connection.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The repaired Part I citations suppress the section validation that these dependencies require.

   An implementer needs these dependencies to be recorded and validated in the same form as the other suppliers. In `packages/AbelianDualityAndLiftingPartII/README.md`, the Conventions at lines 92–94 expressly exempt Part I from section signs: “by the roadmap's name before each number, with no sign.” The five Needs paragraphs use that exception at lines 211, 328–329, 441, 561 and 670–671; the three Dependencies paragraphs repeat it at lines 371–374, 572–574 and 816. These are real prerequisites: for example, 1.2 uses Part I's abelian-scheme carrier and lower bound, and 2.4 uses its duality class. The cited Part I package at head `738bf9c86` does have §§1.1, 1.2 and 2.4, at lines 140, 305 and 472. But it is not a supplier the section validator can resolve in the supplied content snapshot. With the README as written, the prescribed section check reports zero findings; changing only those bare citations to signed citations exposes all nine Part I references as unresolved in that snapshot. Thus the zero result does not validate them. This is the citation defect introduced by the repair, separate from the previously settled question of who can make Part I eligible.

   Restore `AbelianDualityAndLifting §1.1`, `AbelianDualityAndLifting §§1.1 and 1.2`, and the analogous signed lists in all eight paragraphs, and remove the exception from the Conventions. Keep their targets and mathematical ownership unchanged. Do not hide a temporarily unavailable supplier by changing the citation syntax: report that availability separately until the board can resolve it. On the inspected Part I text, the repaired citations still select exactly the groups, lower bound and duality statements intended; in the supplied content snapshot their unresolved status is accurately visible. No edit of Part I or of the merge order is requested here.

2. **F02** (P2) Reduction along an ideal in the Jacobson radical can be surjective on spectra.

   The explanation of why a stronger rigidity theorem is needed incorrectly excludes nilpotent reductions, including the Artinian case treated in the same addition. In `packages/AbelianDualityAndLiftingPartII/additions/addition-1-rigidity-jacobson.md`, line 61 says that “the reduction `Spec R/I → Spec R` is not surjective.” Take `R = k[ε]/(ε²)` and `I = (ε)`: all the standing ring hypotheses hold, both spectra have one point, and the reduction is surjective. For `I = 0` it is the identity. The cited pinned theorem really does require surjectivity (`TauCeti/AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean`, lines 33–36), but the new theorem's hypotheses neither imply nor exclude it.

   Replace that sentence by: “The reduction need not be surjective: `Spec 𝔽_p → Spec ℤ_p` misses the generic point, so (1) also treats reductions outside this surjective-base-change theorem.” This holds both for the dual-number counterexample, where the map is surjective, and for the nonnilpotent example, where it is not. The rigidity statement and its proof route need no change.

**Summary.** The package needs changes in two places: the repaired Part I dependencies must retain their section signs, and a sentence about reduction maps is false for nilpotent ideals. The nine sampled targets, the native headline signatures and the seven supplier additions otherwise survived the checks described below. There are two small corrections and no format notes; the earlier supplier-availability finding is not re-raised.

## C01 — The supplier addition numbers still collide with independent additions.

The numbers are free on main, so the package need not invent different numbers now. They nevertheless require coordination at merge. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, the inspected open heads use §4.26 for monomial ideals (pull request 7690, line 9130), blow-up embeddings (7915, line 9108), fixed-determinant deformations (8268, line 9336), and Bertini (8589, line 9117). Pull request 7915 also uses §4.27 for connectedness of zero schemes, line 9166. Pull requests 6898 and 8113 use §5.14 for Segre classes, line 10156, and dilatations, line 10033. These are different from this package's embedded deformations, Hilbert smoothness and Euler sequence. Part I's package at `738bf9c86` also assigns AbelianSchemesAndArithmeticModuli §A1.10 to the isomorphism locus of a homomorphism; see its `packages/AbelianDualityAndLifting/README.md`, lines 997–998 and 1153, versus this package's rigidity unit, line 1.

The second to merge renumbers its addition and its citations. In particular, the unrelated open revisions defining the same numerals are not suppliers of this package's units. This carries forward the earlier C01 and includes the additional collision reported in the repair.

## C02 — The module summary describes a stronger model conclusion than its signature states.

In `packages/AbelianDualityAndLiftingPartII/Suggested.lean`, lines 35–38 say that the product is the reduction of the model. The actual conclusion at lines 151–157 gives a projective `B`, free `H¹`, and a retract of `B_k` onto the first factor; it does not include `B_k ≅ A × D`. This actual conclusion agrees with the target paragraph of README 3.9, lines 767–775. The stronger property belongs to its proof route, lines 782–784. Change the module-summary bullet to describe the retract conclusion, as the theorem's own docstring already does. No mathematical target or signature needs changing.

## Verified sound

The review covered all nine numbered README sections, all seven supplier units and the rigidity declaration, the seven declarations of `Suggested.lean`, metadata and sources, and all five numbered sections of the filed text in board issue 45397. No maintainer notes were supplied. The mathematical package files were not edited. The previous report's computed adversarial rows were used only for unchanged material; the sampled targets, repair passages and supplier citations were read again.

### Previous remarks and the repair

| previous remark | present status | passage and independently checked evidence |
|---|---|---|
| F01, unavailable Part I | Partly repaired; remaining eligibility issue settled as not actionable in this package, not re-raised | The replacement Needs text now names the interfaces explicitly: “AbelianDualityAndLifting 1.1” (line 211), “AbelianDualityAndLifting 1.2” (line 329), and “AbelianDualityAndLifting 2.4” (line 561). Part I's actual package at `738bf9c86` was opened and supplies those sections and its rigidity convention. Main and the indexed open content roadmaps still do not supply that folder in this snapshot, and the supplied order lacks Part I. Acceptance/porting of that other package cannot be accomplished by editing this one without violating the filed allocation. The new syntax problem is R01, not a renewed demand to edit another package. |
| C01, addition-number collisions | Not repaired, appropriately awaiting merge-time renumbering | The units still begin “### 4.26 Embedded deformations of regularly immersed subschemes”, “### 4.27 Smoothness of Hilbert schemes at a point and lifting over henselian pairs”, and “### 5.14 The Euler sequence and first-order motions of maps to projective space”. Those are the next numbers available on main. The competing texts were reopened; current C01 records them. |
| N01, allegedly garbled Maculan entry | Disputed correctly; no present defect | `sources.toml` has only OAI26lib, OAI26TCD and Stacks, ending at line 56. No Maculan entry or `venue` value exists to repair. Nothing is requested about a nonexistent line 63. |

The repair changes five Needs paragraphs, three dependency paragraphs and one convention, not the mathematics. Every changed citation was resolved against Part I's package text; the same unsigned pattern was searched throughout the README, giving exactly these eight paragraphs and the convention. The sign exception is the only new pattern found. No route-specific prime restriction, computational algorithm, sorry-valued data, `set_option`, hidden instruction or machine path was found in the mathematical files. `core = true` is appropriate.

### Source sample and hypotheses

All nine seeded targets were checked. No locator marked unverified by the author was found. OAI26lib below means the formal source at commit `25d68c0`; FF abbreviates its `AlgebraicGeometry/FunctionFieldBSD` directory and MW its `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer` directory. These code sources have declaration locators, not printed pages. The native extensions 1.6 and 3.7–3.9 are explicitly derived from suppliers, not attributed to the OAI development.

| sampled target | text opened at locator | hypotheses, status and support |
|---|---|---|
| 1.1, relative weak completeness | MW/WeakCompletion.lean: `Growth`, `HasDigits`, `WeaklyComplete`; MW/WeakRing.lean: `Weak`, `bijective_modPower`, `hom_ext`, `weaklyComplete`, `lift`, `inWeak_bijective`, `map`, `isRegular`; MW/Integrality.lean: `WeaklyComplete.of_integral` | Finite generators, degree at most `n+1`, separatedness, arbitrary natural `p`, and the integral/separated target are retained. F1.19 extends the native finitely generated carrier, rather than pretending that it already handles arbitrary algebras and subrings. |
| 1.1, other clauses | FF/WeakCompletion/Defs.lean: `WC`, `WTest`, `DagFinite`; Noetherian.lean: `DagFinite.noetherian`, `weaklyComplete`, `flat_unit`; WC.lean; FF/InfinitesimalLifting/DagFree.lean: `dagDomain`, `dagFree`; FFree.lean; FF/CrystallineCohomology/Scalar.lean: `Reduction`; HomOver.lean and HomCart.lean: `HomOver`, `comp`, `bc`, `equiv` | The test-ring condition is an alternative, zero or regular `p`; the model uses regularity. Domain/freeness retain the residue-domain, PID and Noetherian assumptions at their respective stages. Reduction means kernel exactly `pR`. Maps are natural additive maps over two bases. |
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

These are mathematical computations, not a deduction of truth from a `sorry` build. The table covers the sample, every headline, the seven additions and both findings. Each negative control is evaluated against the hypotheses actually stated.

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
| A1.10, final sentence | `R=k[ε]/ε²`, `I=(ε)`; `R=ℤ_p`, `I=(p)` | First image is the entire one-point spectrum; second image is the closed point, missing `(0)`. | “Is not surjective” fails; “need not be” is correct. | R02. |
| SSF 4.26, embedded functoriality | Origin in `𝔸¹`, map to `𝔸¹` by `x↦2x`, dual-number displacement `aε` | Normal map is multiplication by 2; displacement becomes `2aε`; both obstruction classes are zero. In characteristic 2 the normal map and induced displacement are both zero. | Variance and small-characteristic convention agree. | None. |
| SSF 4.27, fixed residue smoothness test | `Spec k[t]/t²→Spec k`, `t↦ε` over `k[ε]/ε²` | A proposed lift `t↦ε+aε²` to `k[ε]/ε³` has square `ε²≠0`, so it fails. For `𝔸¹`, the same coordinate lifts freely. | The lifting test distinguishes a singular point from a smooth one. | None. |
| SSF 5.14, Euler map | Two coordinates on `X₀≠0`; one or zero coordinates | Normalised map is `(s₀,s₁)↦s₁−xs₀`, with kernel generated by `(1,x)`. One coordinate gives an isomorphism `O→L` and zero tangent; zero coordinates force the source empty. | Sign, kernel and empty case agree. | None. |
| F1.19, freeness lifting | A finite projective `M` with `M/pM≅kⁿ` | Lifted `Rⁿ→M` has cokernel `C=pC`, hence zero. Splitting yields finite `Q` with `Q/pQ=0`, so `Q=pQ=0` and rank is `n`. | No hidden completeness or Noetherian assumption in this Nakayama step. | None. |
| RD.3.56, root construction | `n=1`, `f=T(T−1)+p(b₀+b₁T)`, `T=1+pU` | `f=p[(b₀+b₁)+(1+pb₁)U+pU²]`; `c=b₀+b₁`, `d=b₁`, `u₀=−c`, `u₁=dc−c²`, degrees 1 and 2, within bound `2m+1`. | No cancellation of a possibly nonregular `p` is required to produce the root. | None. |
| SSF 1.35, smoothness of torsors | Trivial `𝔾_a` torsor; trivial `μ_p` torsor in char `p` | `𝔾_a` has tangent dimension 1 and is smooth. `μ_p` has equation `(t−1)^p=0`, tangent dimension 1 but dimension 0, hence is not smooth. | Smoothness of the entire group is essential. | None. |
| Repaired dependency convention | Present citations versus signed versions, same targets | Present prescribed check: 0 findings. Signed variants: 9 unresolved Part I citations, at the five Needs paragraphs. Part I's actual package has all three target IDs. | Syntax was suppressing availability validation, not changing the intended mathematics. | R01. |

The terminal and empty examples were kept as sanity checks in the README, not reproduced as admitted Lean padding. No unused side condition was deleted from a filed statement. The primitive exterior-algebra argument uses injectivity on basis wedges, not the composite with exterior multiplication, which would multiply by the degree and fail in small characteristic.

### Supplier and order audit

The table gives the supplier text actually read. Line numbers for roadmaps on main refer to `TauCetiRoadmap/<name>/README.md`; the two DivisorClasses suppliers were read at the stated open heads. “Addition” refers to the unit supplied by this package, not an assumed future delivery. Part I was read as a board package at `738bf9c86`; this establishes its mathematical contents but does not assert that it is already an eligible content dependency.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, pull request 8589, `b7db0ce` | yes | Native points, line classes and coherent cohomology, with the formal-source comparison explicitly not asserted. |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, line 3526 | yes | Finitely generated algebras over a complete DVR, presentations and the degree-growth description. |
| 1.1 | AdicSpacesPartIV Layer F1, §F1.19 | addition 5, line 1 | yes | Arbitrary-subring completion and the domain/free-module clauses. |
| 1.1 | AbelianDualityAndLifting 1.1 | package, line 140 | yes | Groups and base-change maps; signed citation required by R01. |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, pull request 8589 | yes | Pic and `H¹(O)` on the native carriers. |
| 1.2 | JacobianChallenge §C.2 | yes, line 466 | yes | Perfect cohomology complex, base change, semicontinuity and constant-rank consequence. |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9, 2.10 | yes, lines 3473, 4831, 4982, 5215, 5390 | yes | Geometric torsors, cohomology classification, affine vanishing and quasi-coherent topology comparison. |
| 1.2 | SchemeAndStackFoundations Layer 1, §1.35 | addition 7, line 1 | yes | Smooth total space of the vector torsor. |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2, A4.4 | yes, lines 284, 414, 877, 1716, 1805 | yes | Functions, invariant forms, dual, linear universal extension, cohomology and base change. |
| 1.2 | AbelianDualityAndLifting 1.1 | package, line 140 | yes | Native abelian schemes versus the formal source's projective ones. |
| 1.2 | AbelianDualityAndLifting 1.2 | package, line 305 | yes | Lower bound and equality of dimension with `h¹`. |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2, A4.4 | yes | yes | No Noetherian or domain restriction in the required universal extension/cohomology statements. |
| 1.6 | SchemeAndStackFoundations Layer 1, §1.35 | addition 7 | yes | A vector-group torsor is smooth, including over a non-Noetherian base. |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, pull request 8015, `a9f7fc6`, line 1550 | yes | Projectivity via a finite projective-space embedding. |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2, 4.14 | yes, lines 1445, 4534, 7414, 8170 | yes | Henselian pairs, smooth-stack lifting, Artinian extensions and Hilbert schemes. |
| 2.3 | SchemeAndStackFoundations Layer 4, §§4.26, 4.27 | additions 2 and 3 | yes | Embedded obstruction and pointwise smoothness followed by henselian lifting. |
| 2.3 | AbelianDualityAndLifting 1.1 | package, Conventions and line 140 | yes | Cartesian arrows; the formal source's base-change convention is retained. |
| 2.3(c), tangent comparison | AlgebraicModuliForArithmeticGeometry §8.4 | yes, line 9936 | yes | General Hilbert tangent space `Hom(I_Z,O_Z)`, not only regularly immersed subschemes. |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6, A4.4 | yes, lines 951, 1386, 1805 | yes | Mumford additivity, finite kernel and exterior cohomology. |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1, §A1.10 | addition 1 | yes, apart from R02's commentary | Jacobson rigidity and lifting of group laws; no cycle back to this roadmap. |
| 2.4 | SchemeAndStackFoundations Layer 4, §§4.26, 4.27 | additions 2 and 3 | yes | Obstruction comparison/naturality and graph lifting. |
| 2.4 | SchemeAndStackFoundations Layer 5, §5.14 | addition 4 | yes | Euler sequence and first-order motion of coordinates. |
| 2.4 | AbelianDualityAndLifting 1.1 | package, line 140 | yes | Dual pairs and faithful rows. |
| 2.4 | AbelianDualityAndLifting 1.2 | package, line 305 | yes | `h¹=dim` on abelian varieties. |
| 2.4 | AbelianDualityAndLifting 2.4 | package, line 472 | yes | Existence, pair, swap and polar labels all exist with the used contents. |
| 2.4, comparison only | AbelianSchemesAndArithmeticModuli §§A4.7, A4.8, A4.12 | yes, lines 1996, 2219, 2299 | yes | PD lifting, complete Noetherian formal effectivity and odd-prime finite-level lifting are different results. |
| 3.5 | JacobianChallenge §C.2 | yes, line 466 | yes | Perfect complex and base change used for acyclicity. |
| 3.5 | SchemeAndStackFoundations §§0.14, 2.6 | yes, lines 1445, 4982 | yes | Henselian permanence and Serre vanishing. |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, line 516; fixed twists at line 541 | yes | Proper Noetherian setting for a sufficiently positive fixed twist. |
| 3.5 | AdicSpacesPartIV Layer F1, §F1.19 | addition 5 | yes | Noetherian/domain/free-flat consequences with their hypotheses. |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3, §RD.3.56 | addition 6 | yes | Henselianity from relative weak completeness for arbitrary natural `p`. |
| 3.5 | AbelianDualityAndLifting 1.1 | package, line 140 | yes | Dual pairs and projective source carriers. |
| 3.5 | AbelianDualityAndLifting 2.4 | package, line 472 | yes | Existence and pair clauses for the field model. |
| Conventions / named classes | AbelianDualityAndLifting Conventions, §1.2(b), §2.4 | package, lines 126, 305, 472 | yes | Rig, lower bound and sixteen-statement class, including the distinction between assumptions and their assembled source instances. |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, pull request 8015 | yes | Projectivity convention over the affine base. |
| 3.7 | SchemeAndStackFoundations §§0.14, 1.31 | yes | yes | Lifting idempotents and objects of smooth stacks with quasi-affine diagonal. |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6, A3.6 | yes, lines 160, 371, 1025, 1058, 1386 | yes | Degree versus kernel rank, graph bundle, relatively very ample cube and finite locally free sections. |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8, M5.2 | yes, lines 1511, 2019, 2145, 3306 | yes | Smooth level-one moduli, finite diagonal, fibrewise type and genus-zero case. |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A3.6 | yes | yes | Additivity, polarisations, and kernel rank `χ²`. |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | Uniform ample twist over the Noetherian quotient. |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2, A4.4 | yes, lines 909, 1805 | yes | Poincaré class and finite locally free cohomology with arbitrary base change. |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | Affine interpretation of higher direct images. |
| Addition A1.10 | SchemeAndStackFoundations §§3.8, 4.1, 4.26, 4.27 | yes, lines 7279, 7345; additions 2 and 3 | yes | Invariant differentials, differences of lifts, obstruction comparison and Hilbert lifting. |
| Addition A1.10 | JacobianChallenge §C.2 | yes, line 466 | yes | Upper semicontinuity of `h⁰`. |
| Addition A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, line 263 | yes | Coherent Künneth over a field; the proper abelian fibre meets the hypotheses. |
| Addition RD.3.56 | AdicSpacesPartIV §F1.19 | addition 5 | yes | Linear-growth sums and Jacobson membership. |
| Addition RD.3.56 | SchemeAndStackFoundations §0.14 | yes | yes | Polynomial-root characterisation and smooth-algebra lifting. |

The within-supplier inputs were also read: A1.10 uses A0.3 and A1.2; SSF 1.35 uses 1.15; SSF 4.26 uses 2.6, 4.1, 4.2, 4.6; SSF 4.27 uses 0.14, 1.31, 4.2, 4.14 and the new 4.26; SSF 5.14 uses 0.3, 4.1, 5.4; F1.19 uses F1.5. RD.3.38, line 6187, treats finitely generated dagger algebras over complete DVRs and does not already state the arbitrary-subring result. The existing last units are A1.9, SSF 1.34/4.25/5.13, F1.18 and RD.3.55. No existing unit is renumbered or replaced by these additions. There are seven records and seven actual units, with no undeclared gap token or “must provide” contract.

The prescribed dependency check returned:

```text
depcheck: 178 roadmaps, 1072 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither emitted an UPWARD or CYCLE line. Their result does not establish Part I availability; R01 explains that limitation. The separately tested signed form produced nine unresolved Part I references at README lines 211, 328, 329, 441, 561 (three), 670 and 671. The resolved mathematical dependency chain has SSF 4.26 before 4.27 before A1.10, F1.19 before RD.3.56, then this roadmap's embedded lifting and models. The alternate native chain is 1.2 → 1.6 and 3.7 → 3.8 → 3.9. No addition depends back on Part II.

### Ownership and overlaps

Ownership was searched by object in the pinned trees, main, the board package READMEs and the indexed open roadmaps using the roadmap service. The board-package index was read before drawing any absence conclusion. Part I was subsequently read at the repair's named board head. Main has no competing copy of this roadmap. No open revision drops a cited ID, no conflicting head revises this roadmap, and no mathematical duplicate of its cocycle comparison or henselian model result was identified.

The closest scopes were read at their current heads: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864), PartII (8589), the base roadmap (8015), TwistedBundlesAndHermitianPencilsPartII (7915), PartV (8268), and main's TateShafarevichFiniteness, SchemeAndStackFoundations and AbelianSchemesWithThetaStructuresAndTheirCohomology. The DivisorClasses family owns the points/Picard/Jacobian and final Tate–Shafarevich/BSD interfaces. The TwistedBundles roadmaps own their pencil and covering constructions. The theta-family roadmap owns its theta/Kuga–Sato family and refers standard abelian theory to its suppliers. TateShafarevichFiniteness does not own these henselian lifting statements. Other board hits, including SheafConvolutionOnAbelianVarieties and AbelianSchemesAndArithmeticModuliPartII, explicitly import `E(A)` and its Poincaré connection; they do not own this coordinate-cocycle comparison.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartV, TateShafarevichFiniteness, SchemeAndStackFoundations, and AbelianSchemesWithThetaStructuresAndTheirCohomology; shared points/Pic/cohomology interfaces belong to DivisorClassesOnSurfacesOverFiniteFieldsPartII and the pins, global projectivity terminology to DivisorClassesOnSurfacesOverFiniteFields, torsors/deformations/Hilbert/Euler foundations to SchemeAndStackFoundations, standard abelian and universal-extension theory to AbelianSchemesAndArithmeticModuli, and the coordinate comparison and lifting/model consequences to this Part II. C01 concerns numerals, not shared mathematical ownership.

### Pinned declarations and elaboration

`Suggested.lean` was elaborated from the pinned content checkout with `lake env lean` on the package file. Exit status was 0, with exactly three warnings, all for `sorry`, at lines 106, 120 and 140. No missing Tau Ceti object required a build. The rigidity addition, appended to a disposable copy of its supplier's signatures, also elaborated with only `sorry` warnings. No library files were edited.

All seven package declarations were inspected with `#check @name`, and the addition was checked likewise. The three predicates retain their base and test objects. All required theorem binders survive: the appropriate Noetherian hypothesis, surjectivity, henselianity, positivity/vanishing of `p`, projectivity or relative ampleness, the separator, and the universal finite-projective-freeness condition. The base-scheme instance has a real body and refers to the actual `B`. No change was required by the binder check.

The one-tactic probe was run on every admitted theorem: the three package theorems and the added rigidity theorem. `rfl`, `infer_instance` and `simp` did not close any of them. Relevant exact-lemma candidates were read at the pin; none gives these lifting conclusions. The failing experimental simplifier run on the model also encountered a transparency diagnostic in the cohomology expression; the unchanged target elaborates. This is not a failure of the package or evidence of padding. No padding deletion is requested.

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
| `AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app` | `TauCeti/AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean`:33 | Surjective base change; R02 distinguishes its range correctly. |
| `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents` | `TauCeti/AlgebraicGeometry/AbelianScheme/Rigidity.lean`:84 | Requires reduced base; the addition allows nonreduced Noetherian bases. |
| fpqc effective-epimorphism instance | `Mathlib/AlgebraicGeometry/Sites/Fpqc.lean`:115 | Flat, quasi-compact surjection suffices for descent of the unit section. |

The nearby `CommRing.Pic.mul_eq_tensor` (`Mathlib/RingTheory/PicardGroup.lean`:517) concerns tensor products of invertible modules, not translation differences. `Module.free_of_flat_of_isLocalRing` (`Mathlib/RingTheory/LocalRing/Module.lean`:300) gives a freeness input, not a model. Searches of the actual abelian-scheme, Picard and vector-extension objects found no pinned dual-abelian, polarisation or universal-abelian-vector-extension carrier contradicting the omitted-headline explanation. All seven identifiers attributed to this package in the README match its seven declarations.

### Headlines and downstream use

The opening names four headline families: separating-class lifting (3.8 with filed H1 in 3.5), polarised lifting (3.7), the coordinate-extension iff (1.6), and models (3.9 with filed Mod in 3.5). The statable separating-class results and the projective/free-`H¹`/retract result are in Lean. The module docstring individually names the missing coordinate extension, UVE-bearing model, dual-pair product and polarisation carriers. Their absence is not filled by a `Prop` stand-in. C02 only aligns the model summary with the conclusion actually tested.

Downstream use: universal vector extensions for the crystals route, 6 clauses: abelian scheme and base change → native `AbelianScheme` and Part I §1.1; cocycles/coordinate kernel → 1.2(a–c); linear universal property → 1.2 Comparison and AbelianSchemesAndArithmeticModuli A4.2; coherent base change → 1.2(d), JacobianChallenge C.2 and A4.4; global basis → 1.1(d), 1.6; all base changes and smooth total space → 1.2(c), SSF 1.35. The coordinate carrier remains a README construction, correctly named as missing at the pins.

Downstream use: H1 and arbitrary-henselian separating-class lifting, 7 clauses: pair and surjection → 2.3(a), native `HenselianRing`; abelian scheme → native carrier and Part I §1.1 for the formal route; positive integer zero in the quotient → explicit theorem binders; relative ample class → explicit hypothesis and AlgebraicModuliForArithmeticGeometry 1.4; scheme-theoretic separation → 2.4(c), `SeparatesTorsion`, `SeparatesTorsionOnFibres`; projective lift → 3.7–3.8 through PELModuli M5.2 and SSF 1.31; reduction isomorphism → explicit native base-change conclusion. Both native signatures elaborate without an extra hypothesis.

Downstream use: models for CrystalsAndSyntomicWindows and FunctionFieldLeadingTerms, 7 clauses: weakly complete reduction → 1.1(a,b), F1.19, RD.3.56; dual pair and separator on the product → Part I §§1.1, 2.4 or A2.2 with 2.4(c1); product lift → 3.5(c), 3.8; free `H¹` → 3.9, A4.4 and Nakayama; coordinate extension → 1.6; maps over two bases → 1.1(c); retract identity → 3.5(e), 3.9 and native product morphisms. The native model signature elaborates. The source's UVE-bearing model itself is explicitly not statable at these pins. Part I's package supplies the described formal interfaces; its separate eligibility remains as recorded above.

### Fidelity to the filed text

| filed section in board issue 45397 | package location | comparison |
|---|---|---|
| §1: weak completeness, reductions, HomOver, free flat modules | 1.1; F1.19 | Reworded; arbitrary-natural-`p` statements and the prime-specific native comparison remain separate. |
| §2: cocycles, coordinate extensions, BC, UV and comparison | 1.2 | Reworded; the named source classes, proved-source statuses and native comparison route remain. |
| §3: henselian surjections, small extensions, Hilb | 2.3; SSF 4.26 and 4.27 | Reworded. The general tangent clause is carried by citation of AlgebraicModuliForArithmeticGeometry 8.4, while the normal-bundle obstruction uses the stated regular immersion. |
| §4: fullness, criterion, separation, direction | 2.4; A1.10; SSF 5.14 | Reworded; all-scheme torsion tests, arbitrary `p`, named classes and non-uniqueness are preserved. R02 concerns commentary added beyond the filed rigidity passage. |
| §5: H1, product lift, henselianity and Mod | 3.5; RD.3.56 | Reworded; the special cases remain targets with their filed hypotheses and statuses, beside the more general native results. |

All seven filed additions have actual units with the same mathematical owners. Part I's filed §§1, 2 and 4 are its actual §§1.1, 1.2 and 2.4; this follows the same text under its package numbering, not a redirection to a different supplier. The filed end goal, global-function-field BSD and finiteness of the Tate–Shafarevich group given named inputs, remains in the opening. Neither H1 nor H2 is replaced by the new general theorem. No status was weakened and no filed statement was dropped.

Filed text: 5 sections compared; departures: none.

### Source independence, research connection and scope

Source independence: 18 passages compared with 4 sources, comprising the nine sampled sections, seven supplier units and two headline docstrings; no non-forced copied prose or reused table/figure found. Largest share OAI26lib: 34 of 37 distinct result-source module/tag locators in the README references, counting modules once and Stacks tags separately, excluding the provenance-only manuscript. Its module layout/imports, rather than a nonexistent prose contents page, were compared: independent. The dependencies 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the main order; 1.6 and 3.7–3.9 provide a separate supplier-based route.

Research link: OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, assembles UVBC, UVExists, Hilbert and ModelExists in its function-field BSD programme. This is the README's stated connection. The native routes also apply Maculan's universal-extension theory and Bouthier–Česnavičius's henselian-stack theorem at the locators checked above.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. Native extensions use Maculan, Épijournal 8 (2024), and Bouthier–Česnavičius, Ann. Sci. ENS 55 (2022), whose venue verification in the previous review is retained. The lowest carriers exist at the pins; the assembly establishes the research connection.

## Beyond the filed text

The package adds the arbitrary-ring criterion 1.6, arbitrary-henselian polarised lifting 3.7, the more general separating-class theorem 3.8 and model theorem 3.9; it also adds the native acceptance signatures, explicit convention/negative-control Checks and more detailed supplier routes. Those generalisations are reviewed above. The repair adds the citation-sign exception, addressed by R01. The source-to-native identifications remain with the named owners and are not claimed to have been proved by this package.

## Not verifiable

- Part I's promotion to an eligible content supplier and the repair's claim about a newer board-main order cannot be established from the supplied content/order snapshot. Its package text at `738bf9c86` was readable and was checked. The earlier not-actionable decision is respected; this report does not assert that the promotion has occurred.
- OAI26lib's proof terms were read at the recorded commit, not rebuilt against its own toolchain. The tested elaboration is the package's acceptance test at the supplied pins, not a reproduction of the external formalisation.
- Automatic checks set aside as false positives: same-number SSF sections attributed to unrelated open revisions do not make those revisions suppliers; the package provides its own units. The alleged current SSF §1.35 collision with DonaldsonThomasTheoryDictionary was not confirmed: its `packages/DonaldsonThomasTheoryDictionary/additions/good-moduli-space.md`, line 1, uses §1.33. Its Segre unit does use §5.14 and is covered by C01. No mathematical ownership conflict follows from either lead.

## Source issues

- none

## For the human reviewers

- Part I's package at `738bf9c86` contains the required interfaces, but the supplied content snapshot and merge order do not yet include it. Its separate acceptance/porting remains a sequencing matter; see README's Part I contract at lines 926–937.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b14b5e8655db731a64d18b195c5e246df57d018c", "job": "REV-PKG-AbelianDualityAndLiftingPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
