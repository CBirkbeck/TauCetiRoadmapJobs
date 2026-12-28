<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8143309035 -->
Red team round 1 pass a (claude) of ec12e3d

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (the statements of 1.1, 2.2(c), 4.4(a), 4.4(c), 4.4(d), 4.4(e) and the definitions of test and dagger-finite rings against the docstrings and statements of OAI26lib's `WeakUniversality.lean`, `TinyExact.lean`, `HasLog.lean`, `Arc.lean`, `Interpolate.lean`, `Defs.lean`; the manuscript contact against OAI26TCD Definition 13.10; the reference entry against Stacks 01Q3 (5)), none shared beyond a formula and standard names; largest share OAI26lib, 26 of 29 locator groups; contents compared with OAI26lib's folders: independent (one folder serves Layer 1 and the supplier addition, another is divided over Layers 2, 3 and 4 by what the weak logarithm needs, and 4.4 needs 2.2 and 3.3 by its own route).

**Research link:** The layers feed the crystal of a universal vector extension and the syntomic window comparison of OpenAI's 2026 formal proof of the Birch and Swinnerton-Dyer formula over global function fields; this rests on the README's Summary and on OAI26lib, where weak universality is a class with a closed instance.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried” by the OpenAI mathematics collection, covers the unrefereed formal source here. OAI26lib carries weak universality, tiny points, coordinates and weak logarithms; the added statements are deductions using those notions. The field is arithmetic algebraic geometry, the assembly supplies the BSD connection, and the pinned libraries provide scheme, group and cohomology foundations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and two format notes, none blocking. Every stated
result I could recompute holds on the instances below; every library declaration named exists at the
pins; every cited section of a roadmap on main, and of the family's accepted designs, exists and states
what is used. Two supplier units that other board packages write (Jouanolou's device, and weak
completeness relative to a subring) could not be opened from this head and are listed under
`## Not verifiable`.

## C01 — The scope section hands "good test rings" to CrystalsAndSyntomicWindowsPartIV, while this roadmap defines them and supplies them

A reader who asks where the notion of a good test ring lives gets two answers. In the last bullet of
"It leaves to named roadmaps" (line 907) the README leaves to CrystalsAndSyntomicWindowsPartIV "the
crystal of a universal vector extension, its data and laws, and the good test rings over which they are
stated". But the Conventions define the notion here (line 66: weakly complete at `p` with `p` a
nonzerodivisor), 4.4(c) uses that definition, and the Downstream consumers list "good test rings (the
Conventions above)" as what CrystalsAndSyntomicWindowsPartIV and CrystalsAndSyntomicWindowsPartVI take
from this roadmap (lines 860 and 866). The filed text agrees with the Conventions: its paragraph "Owned
elsewhere" (board issue 45403) says the data of the crystal and their laws are Part IV's and that the
good test rings over which they are stated are defined in this part's Notation; the design of
CrystalsAndSyntomicWindowsPartVI cites the notion as this roadmap's convention.

The smallest change: in that bullet, leave to CrystalsAndSyntomicWindowsPartIV only the crystal, its
data and its laws, and say that the good test rings over which they are stated are those of the
Conventions here.

## N01 — A Mathlib instance is named without its namespace in a docstring

The docstring of `Points` in `Suggested.lean` cites "Mathlib's `Hom.commGroup`"; the declaration is
`CategoryTheory.Hom.commGroup` (`Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean`). Write the full
name, as the README does for the other Mathlib carriers.

## N02 — A second section is planned for the end of the same layer of AdicSpacesPartIV

AdicSpacesPartIV on main ends Layer F1 at §F1.18, so §F1.19 is the next free id and the unit carries it
correctly. The accepted design of AbelianDualityAndLiftingPartII also plans a section at the end of
Layer F1 (weak completeness relative to a subring). The second to merge renumbers its addition and its
citations; nothing is to be changed here.

## Verified sound

**Counts.** Declarations read: 18 of 18 (`Suggested.lean`, whole file). README targets read: 7 sections
(1.1, 1.5, 2.2, 3.3, 3.6, 4.4, 4.7) with all their clauses, and the unit added to AdicSpacesPartIV.
Locators verified: 29 groups in the README (26 OAI26lib, 2 OAI26TCD, 1 Stacks); of the OAI26lib groups,
the declarations of 21 files were opened and found by name, the other files (listed under
`## Not verifiable`) were not opened. Checks tested: 26 (22 of the README, 4 of the unit), all recomputed. Sibling citations checked: 27
(table below). Library declarations opened at the pins: 22.

**Declarations of `Suggested.lean`.** The file has no `variable`, `include` or `set_option`; every
binder stands in each signature, so no hypothesis can be lost. Context of all: `namespace
TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII`, `noncomputable section`, `universe u`, `open
CategoryTheory AlgebraicGeometry`, `open scoped MonObj`.

| declaration | kind, binders that carry hypotheses | README | compared |
| --- | --- | --- | --- |
| `Points` | abbrev; `K R : Type u`, `[Algebra K R]`, `G : Over (Spec K)` | Conventions | morphisms `Spec R → G` over `Spec K`; agrees |
| `Points.map` | def; `φ : R →ₐ[K] T` | Conventions | composition with `Spec φ`; agrees |
| `dualMap` | def; `φ : R →ₐ[K] T` | 2.2(b), `φ[ε]` | `x + yε ↦ φx + φy·ε`; agrees |
| `scaleEps` | def; `r : R` | 2.2(b), `ε ↦ rε` | `ε ↦ inr r`, `(inr r)² = 0`; agrees |
| `evalEps` | def; `a : R`, `ha : a * a = 0` | Conventions, `ev_a` | `x + yε ↦ x + ya`; agrees |
| `TangentBasis` | structure; `[GrpObj G]`, `I : Type u`; 7 fields | 2.2(b) | the five properties of `jet` the README lists (additive, injective, onto the kernel of reduction, natural, linear) plus reduction to `1`; no `sorry`'d field |
| `TangentBasis.tiny` | def; `ha : a * a = 0` | 2.2(b) | `G(ev_a)(jet v)`; agrees |
| `IsTrivialMod` | def; all `K`-algebras `T : Type u` | 2.2(c) | agrees; equivalent to dying in `G(R/aR)` |
| `TangentBasis.isTrivialMod_iff_exists_tiny` | theorem; `[IsCommMonObj G]`, `ha` | 2.2(c), clauses 1 and 2 | agrees |
| `TangentBasis.tiny_eq_tiny_iff` | theorem; `[IsCommMonObj G]`, `ha` | 2.2(c), clause 3 | `a • v = a • w`; agrees |
| `IsWeaklyComplete` | def; `p : ℕ` | Conventions | separation and sums of sequences of linear growth over `ℤ`; at `p = 0` every ring, at `p = 1` only `0`, as the supplier's Checks say |
| `IsTestRing` | def | Conventions | weakly complete and (`p = 0` or `IsRegular p`); not `TauCeti.IsTestRing`, as said |
| `IsArcLiftable` | def; `T P : Type u`, kernel `≤ span {p}` | 4.4(d) | agrees |
| `TangentBasis.IsWeakLog` | def; exponent `2 * m + 2`, tiny point at `p ^ (m + 1)` | 4.4(a) | agrees; `x ^ p ^ (m + 1)` is `p^(m+1)·x` |
| `TangentBasis.exists_isWeakLog` | theorem; `hp : p.Prime`, `hG`, `hR : IsTestRing p R`, `hx` | 4.4(f) existence | agrees |
| `TangentBasis.IsWeakLog.unique` | theorem; `hR`, every `p` | 4.4(f) uniqueness | agrees; `p = 0`: both are `0`; `p = 1`: `R = 0` |
| `TangentBasis.IsWeakLog.mul` | theorem; `[IsCommMonObj G]`, every `p`, every `R` | 4.4(f) additivity | agrees |
| `TangentBasis.IsWeakLog.map` | theorem; `φ : R →ₐ[K] T` | 4.4(f) naturality | agrees |

Generality: the README's Conventions say that 2.2(c) and 4.4(f) hold for every commutative group object
of `Over (Spec K)` with a tangent basis, and the Lean states exactly that. I traced the routes of
2.2(a), 2.2(c), 2.2(d), 2.2(e), 2.2(f), 4.4(b), 4.4(c), 4.4(e) and 4.4(f) for such an object: the only
scheme-theoretic input is the gluing of 2.2(a), which holds for every scheme, and the logarithmic
derivative enters only through `jet(cLog_δ x) = G(e_δ)(x) − G(c)(x)`, whose right side reduces to `0`.
All auxiliary rings (the joint quotient inside `R × R`, `R/Ann(a)`, `R/d²R`, `(R[X])†`) stay in the
universe of `R`.

**Headline theorems and padding.** Headlines: weak universality (1.1, 1.5), points near zero (2.2(c)),
the weak logarithm (4.4(f)). The second and third are stated. The first is named in the module
docstring as not statable, with the missing carrier (universal vector extensions in cocycle form, and
the family's projective abelian schemes as a class of group objects); neither exists at the pins (I
searched the pinned Tau Ceti for a vector-extension or cocycle-splitting carrier and found none).
One-tactic probe on the six theorems: none follows by one tactic or one library lemma; the two
shallowest (`IsWeakLog.mul`, `IsWeakLog.map`) still need the homomorphism and functoriality of
`Points.map` and the additivity of `tiny`, none of which the library has, and both are clauses of the
headline as filed. No `example`, no `#check`, no `True`, no `sorry`'d data.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions Check, `𝔾_m` over `ℤ/4`, `a = 2` | `v = 0, 1` | `1 + 2·0 = 1`, `1 + 2·1 = 3`; `(1+2v)(1+2w) = 1 + 2(v+w) + 4vw` | holds | none |
| Normalisation Check, `x = 4 ∈ 𝔾_m(ℤ_3)` | `m = 0, 1, 2` | `4³ = 64 = 1 + 3·21`; `4⁹ = 262144 = 3236·81 + 28`, `28 = 1 + 9·3`; `4²⁷ ≡ 433³ ≡ 568 = 1 + 27·21 (mod 729)`; `log 4 ≡ 3 − 9/2 + 9 ≡ 12 − 18 ≡ 21 (mod 27)`; rescaled `3v`: `1 + 81 ≡ 1 ≠ 28` | holds, three levels agree (`21 ≡ 3 mod 9`, `≡ 0 mod 3`) | none |
| 1.1 Checks | `p = 0`; `A = Spec K` | `⋂ 0ⁿA = 0`, sum `x₀`; dagger-finite at `0` = finitely generated ring; only point `0`, so `c = 0`, `f = 0` | holds | none |
| 1.5 route | step (2): `J·K = K`; step (5): pushouts | `1 = Σ a_j f_j` puts `Spec K₀` inside the open locus; maps `B → T` over `i∘s`, `B₀ → T` over `i∘s₀`, `B₁ → T` over `i∘s₁` correspond | sound; testers of CrystalsAndSyntomicWindows §1.2(d) ask nothing of `K` | none |
| 1.5 Checks | `K = 𝔽_p(t)`; `K = ℚ` | `B†/pB† = B/pB` finitely generated, a field finitely generated as a ring is finite; `p` a unit gives `⋂ pⁿR = R = 0` | holds | none |
| 2.2(a) | `C₀ = R/(ker f + ker g)`; joint quotient | kernel of `R → A ×_(C₀) B` is `ker f ∩ ker g`; `(0,b)` and `(a,0)` meet in `0` | holds for every scheme (two closed pieces, structure sheaf a fibre product) | none |
| 2.2(b) laws of `tiny` | the four ring identities | `ev_a∘(ε ↦ rε) = ev_(ar)`; `φ∘ev_a = ev_(φa)∘φ[ε]`; `ev_0 =` reduction; `ev_ε∘c′ = id` | hold | none |
| 2.2(c) theorem | `a = 0`; `𝔾_a`; `𝔾_m` over `ℤ/4`; `ℤ/8` with `a = 2` | `ker q = Ann(a)·ε`; `ker f ∩ ker j = 0`; `ℤ/8`: units `{1,3,5,7}` of type `ℤ/2 × ℤ/2`, `aR` cyclic of order `4` | both directions hold; `a² = 0` needed | none |
| 2.2(d) | (i) `a = p·b`; (ii) `p = 0` | `a² = b·(pa)`; `φ(a)·p·v = 0`; at `p = 0`, `0⁰·x = x`, trivial modulo `0` | holds | none |
| 2.2(e) | `d = 1`; `R = ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | zero ring; `2·φ(y) = 0`, `y ≠ 0` in `R/2 = 𝔽₂[y]` | (iv) needs regularity, as stated | none |
| 2.2(f) | `𝔾_m`, `ℤ[[t]]`, `x = 1 + dt`, `v = t` | `d/(1+dt) − d = −d²t/(1+dt)`; `e_δ(d²) = d²` since `δ` kills integers | holds | none |
| 4.4(b)(i) and 4.7(i) | `(p,m) = (2,1), (2,3), (3,2), (2,2)`; `ℤ`, `p = 3`, `m = 1` | `2∣2`, `4∣8`, `3∣9`, `3 = 1 − 2·(−1)` a unit; `2 ∤ 3` in `ℤ` | holds; Jacobson radical needed | none |
| 4.4(b)(ii) | `R = ℤ_p`, `z = X²` | `L(2X) = 2·p/2 = p`, `p·p = z(p) − z(0)` | holds | none |
| 4.4(c), 4.4(e) | `d = p·t` | `ρ(d) = p²`, `λ(d) = 0`; `ker q ⊂ dS ⊂ pS` | holds | none |
| 4.4(f) existence | the chain of congruences | `d·L(δw_i) = e·(ρw_i − λw_i)`, `d² = e·p·d`, cancel the regular `e` | holds | none |
| 4.4(f) uniqueness, 4.7(ii) | `p = 0`; `ℚ`; `ℤ/4` at `2` | `0 ∣ v` forces `v = 0`; over `ℚ` only `T = 0`; `1 + 2^(m+1)·2 = 1` in `ℤ/4` | separation and regularity needed, as stated | none |
| 4.4(g) | (i) with `D = p^(m+1)` | `tiny_(φa)(D·φv) = tiny_(Dφa)(φv) = tiny_D(φa·φv)` | holds | none |
| 4.4 torsion Check | `−1 ∈ 𝔾_m(ℤ₂)` | `(−1)^(2^(m+1)) = 1 = tiny_d(0)` | holds; matches the `p = 2` Check of HeightsRationalPointsAndObstructions §1.16 | none |
| Comparison | `n = 2`, `n ≥ 3`, ramified `O` | `n(m+2) − ord_p(n) − (2m+2) = (n−2)(m+2) + 2 − ord_p(n) ≥ 2n − 2 − ord_p(n) > 0`; `e > e/(p−1)` exactly for `p > 2` | holds for odd `p` | none |
| 3.6 | `K = 0`; a field | every module is `0 = Kⁿ`; every module free | both sides hold | none |
| AdicSpacesPartIV §F1.19 Checks | `ι` a point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ → R′†` bijective for `R′` weakly complete; kernel `R`, cokernel `0`; `A† = A`; only the zero ring | hold | none |
| §F1.19 (iii), general `F` | `F` an infinite direct sum on `Spec R`; filtered colimits | both complexes commute with filtered colimits on a finite cover, so the statement reduces to finite type | consistent | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes, accepted design | yes | (a): commutative groups over a base, projective abelian schemes |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes, accepted design | yes | (a)(i)–(iii): weak completeness, `A†`, dagger-finite rings, `R′†` dagger-finite |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes, accepted design | yes | (b), (c): vector extensions, normalised cocycles, splittings, universality for a class |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes, accepted design | yes | (d) testers with no hypothesis on `K`; (h)(i), (ii) with `K` dagger-finite in (ii); (i) lifting |
| 1.1 | SchemeAndStackFoundations §0.8 | yes, main | yes | *rational_point_component* |
| 1.1 | SchemeAndStackFoundations Layer 4 | layer on main; the section is not | not verifiable | the unit on Jouanolou's device is written by another board package |
| 1.1 | AdicSpacesPartIV Layer F1 | yes, main; the section is this package's unit | yes | §F1.19 (i), with (ii) as Tau Ceti's |
| 1.5 | AbelianDualityAndLifting 1.1 | yes | yes | abelian schemes |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | `K₀†` dagger-finite, extension of `s₀` |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes | yes | testers |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | yes, main | yes | *flat_proper_fibre_loci*, *rational_point_component*, *finite_presentation_limits* (closed immersions, smoothness, properness descend) |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes | (g): tangent modules |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (a), (g): tangent maps, tangent bases |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, accepted design | yes | (c)–(e): edges, fixed points, `dlog_D = G(edge_D) − G(edge_0)`, `x⁻¹Dx` on `𝔾_m` |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes, main | yes | finite pinching for `B → C` onto and `A′ → C` finite; unique map from a Ferrand square |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | (b) reductions, (d) free flat modules, principal ideal domains |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e): the fields of a model that 3.3(c) lists are fields there |
| 3.3 | AdicSpacesPartIV Layer F1 | layer on main; the section is not | not verifiable | planned by AbelianDualityAndLiftingPartII (its design, Addition 5, clauses (b), (c)) |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (a), (e), (f), (g): lifts, dimensions, tangent sequence, coordinates, extension of a basis for smooth `G` |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (f), (g) |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 4.4 | AbelianDualityAndLifting 1.1; AbelianDualityAndLiftingPartII 1.1 | yes | yes | `1 − pr` a unit; `p` regular on `A†`; complete rings are weakly complete |
| 4.4 | CrystalsAndSyntomicWindows 1.2, 1.6, 2.3, 1.1 | yes | yes | (i) lifting with kernel in the radical of `pR`; derivations with `d(C) ⊂ C` extend; (g); 1.1(e), (f)(i) for `W(R)` |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | yes | yes | through 2.2(f) |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b and 1.16 | yes, main | yes | identity charts; unique logarithm, denominators dividing `n`, radius `r > e/(p−1)` |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | (a)(i): `p` in the Jacobson radical, separation |

Also named in the text of 2.2(c): ReductiveGroupsPartII §RG2.0.3, on main, "integral points and
congruence subgroups"; it is cited for the name only.

**Library declarations at the pins.** Tau Ceti: `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`,
`TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (hypotheses
`I * I ≤ J`, `J ≤ I` and lifting along `R → R/J`, all satisfied at `aR ⊇ 0` with `a² = 0`),
`TauCeti.HopfAlgebra.congruenceCotangentHom`, `TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ`
(`(p : R) ∈ I`, conclusion at `I ^ (n + 1)`), `TauCeti.IsTestRing`, `TauCeti.Dagger.weakCompletion` (any
commutative base and parameter, the algebra of finite type), `TauCeti.Dagger.weakCompletion.quotientPowEquiv`,
`.algHom_ext`, `.quotientAlgEquiv` (under noetherianity of the weak completion, as the unit says),
`AdicCompletion.faithfullyFlat_of_le_jacobson`, `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`
(finite type, as the unit says), `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `.topHomologyIso`.
Mathlib: `DualNumber.lift`, `TrivSqZeroExt.fstHom`, `TrivSqZeroExt.inlAlgHom`, `Ring.jacobson`, `AdicCompletion.flat_of_isNoetherian`, `CategoryTheory.Hom.commGroup`,
`CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`. No pinned declaration states 2.2(c) or 4.4(f) for
groups that are not affine; the affine statements are cited as comparisons, not restated.

**The supplier addition.** The unit stands in the form of §F1.18, the last unit of Layer F1 on main
(heading, bold title with a label, statement, `*Needs:*`, Checks), carries no record line and no gap,
and cites one source, Stacks Tag 01Q3 condition (5), with the locator this README gives. Its labels
(*weak-completion*, *weak-completion-presentation* (b) and (d), *dagger-algebra*, *dagger-analytification*
in §F1.8, *weak-formal-scheme*) exist on main with the content used. Sections F1.17 and F1.18 have no
declarations in the supplier's Lean file, so none is owed. Clause (i) is the consumer's formulation and
(iii) the general one; both are in the addition as the filed text has them.

**Sources.** Stacks, Tag 01Q3: condition (5) reads as cited (Stacks line 1951). OAI26TCD: §13.3.1 and
Definition 13.10 are on printed page 68 and concern curves in a smooth commutative formal group over a
finite field with a `p`-typical projector and operators `V`, `F` (OAI26TCD lines 3399–3407). OAI26lib,
opened at the commit the references give: the class `WeakUniversality` with its one field (hypotheses
`DagFinite p K`, a universal vector extension, `WTest p R`, `s`), and its instance `weakUniversality`,
which takes no argument; `WC`, `WTest`, `DagFinite`; the structure `UVE` (abelian, relative dimension
`n`, `E` smooth, universal for all rings over every `s`); `Probe`; `ChartGAGA.Theorem` with its three
clauses, of which `projective` is (i) and `glue`, `solve` are (ii); `Faint`, `exists_tiny`,
`tiny_eq_iff`; `First` and its lemmas; `cLog`, `jet_cLog`, `cLog_first`; `weight_dvd`,
`primitive_moment`; `Arc`, `exists_arc` (prime `p`, good test ring); `ArcLiftable`, `interpolate`;
`HasLog`, `exists_log` (prime `p`, arc-liftable, test ring, faint modulo `p`), `unique` (test ring),
`add`, `map`; `hasLog_tiny`, `hasLog_jet`, `faint_jet_iff`, `hasLog_snd`, `faint_i_iff`,
`arcLiftable`; `Coord.exists_of_ffree`, `exists_coord`, `exists_coordB`, `exists_of_aBasis`. Each agrees
with the README's statement and status.

**Policy.** The pull request changes only this package's folder, with the unit under `additions/`. No
process words, pull-request numbers, machine paths or extraction line numbers in the README, the unit
or the Lean file; `theorem` throughout; no `set_option`; no algorithm.

**Dependency check.**

```
depcheck: 178 roadmaps, 1062 edges, 0 problem(s)
```

**Section check.**

```
sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Settled earlier and not raised again.** The family's suppliers are cited on the `*Needs:*` lines by
name and unsigned id; the last repair found the signed form refused while those roadmaps cannot be read
from main, and left the correction to the port. I could not show that reason wrong. The home of
Jouanolou's device was settled by the same repair (the filed adder has no design; the citation follows
the section to the package that writes it).

**Ownership.** Searched by object in the roadmaps on main and the open roadmaps: congruence subgroups
(ReductiveGroupsPartII, Tau Ceti, both cited), Ferrand pushouts (cited), the formal logarithm (cited),
weak completions (AdicSpacesPartIV §F1.5, cited as a comparison). No other roadmap states tiny points,
the weak logarithm, probes of abelian schemes or weak universality; no declaration of the Lean file
shares a fully qualified name with another roadmap's.

**Fidelity to the filed text** (board issue 45403). Compared section by section: the preamble (scope,
statuses, owned elsewhere, notation), §1 with its steps (a)–(g), its addition and its Check, §2 (a)–(f)
with its Check, §3 (a)–(d), §4 (a)–(g) with the Comparison, the manuscript contact and its Check. Every
statement is carried with its hypotheses and its status. Three places differ in form and are carried:
`tiny_ε(v) = jet(v)` is written `tiny_ε(c∘v) = jet(v)`, which is what the filed line means; the route of
4.4(c) cites CrystalsAndSyntomicWindows §1.6 and AbelianDualityAndLiftingPartII §1.1(a) for the two
facts the filed route argued inline (same owners, the statements used unchanged); the name-only
citation of ReductiveGroupsPartII §RG2.0.3 stands in the text of 2.2(c) and in the supplier contracts,
not on the `*Needs:*` line. The addition filed "at AdicSpacesPartIV §F1.8" is the unit at the end of
Layer F1, where additions go. 1.5, 3.6 and 4.7 are added targets beside 1.1, 3.3 and 4.4, which stay
targets.

Filed text: 4 sections and the preamble compared; departures: none

## Not verifiable

- The unit on Jouanolou's device at the end of SchemeAndStackFoundations Layer 4, which 1.1(a) uses:
  SchemeAndStackFoundations on main does not contain it, and the package of CrystalsAndSyntomicWindows
  that the README names as its writer is not in this head (only that roadmap's accepted design is, and
  the design still attributes the unit to a roadmap that has no design). The contract's summary of the
  unit could therefore not be compared with the unit.
- The section on weak completeness relative to a subring that 3.3(c) uses: only the design of
  AbelianDualityAndLiftingPartII (its Addition 5, clauses (a)–(c)) could be read, not a written unit.
- OAI26lib files not opened: `WeakUniversality`'s assembly term in `Assembly/BirchSwinnertonDyer.lean`,
  `Relation.lean`, `Discrepancy.lean`, `H1.lean`, `Split.lean`, `Noetherian.lean`, the Milnor files,
  `Point.lean`, `TanOver.lean`, `Model.lean`, `FFree.lean`, and the files behind clause (iii) of the
  addition (`ProjectiveComparison.lean` to `TwistAcyclic.lean`, the `Scaling` files). Their locators are
  taken as the README gives them.
- Elaboration: I ran no Lean. That the file elaborates, and the elaborated types, are the earlier
  rounds' evidence; I compared the source text of each signature with the README.
- Whether weak universality could be stated at the pins through a longer encoding (a structure for
  vector extensions with coordinates, cocycles, splittings and a predicate for the family's abelian
  schemes) was not tested by elaboration; I accept the docstring's account that the carrier is missing.

## Questions for the author

- In the route of AdicSpacesPartIV §F1.19, for `p` neither prime, `0` nor `1`, noetherianity of `B†` is
  "obtained from the faithful flatness of the `p`-adic completion of `B` over it". Flatness of the
  completion over `B†` is usually deduced from noetherianity of `B†`, so the order of the argument is
  not visible. Is the intended route the decomposition of `B†` at a composite `p` into the dagger rings
  at its prime factors? I could not open the library's `Noetherian.lean` to see. The statement itself is
  not in doubt at `p` prime, `0` and `1`.

## Source issues

- none

Source independence: 9 passages compared with 3 sources (the statements of 1.1, 2.2(c), 4.4(a), 4.4(c), 4.4(d), 4.4(e) and the definitions of test and dagger-finite rings against the docstrings and statements of OAI26lib's `WeakUniversality.lean`, `TinyExact.lean`, `HasLog.lean`, `Arc.lean`, `Interpolate.lean`, `Defs.lean`; the manuscript contact against OAI26TCD Definition 13.10; the reference entry against Stacks 01Q3 (5)), none shared beyond a formula and standard names; largest share OAI26lib, 26 of 29 locator groups; contents compared with OAI26lib's folders: independent (one folder serves Layer 1 and the supplier addition, another is divided over Layers 2, 3 and 4 by what the weak logarithm needs, and 4.4 needs 2.2 and 3.3 by its own route).

Research link: The layers feed the crystal of a universal vector extension and the syntomic window comparison of OpenAI's 2026 formal proof of the Birch and Swinnerton-Dyer formula over global function fields; this rests on the README's Summary and on OAI26lib, where weak universality is a class with a closed instance.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried” by the OpenAI mathematics collection, covers the unrefereed formal source here. OAI26lib carries weak universality, tiny points, coordinates and weak logarithms; the added statements are deductions using those notions. The field is arithmetic algebraic geometry, the assembly supplies the BSD connection, and the pinned libraries provide scheme, group and cohomology foundations.

## For the human reviewers

- Licence: the Lean statements of 2.2(c) and 4.4(f) parallel `tiny_eq_iff`, `exists_tiny`, `exists_log`, `HasLog.unique/add/map` of github.com/openai/math (`CrystallineCohomology/TinyExact.lean`, `HasLog.lean`; Apache-2.0), on Mathlib carriers and under other names.
- Merge order: CrystalsAndSyntomicWindowsPartVI stands before this roadmap in `merge-order/ORDER.txt`, and its design cites this roadmap's §1.1(a) and its convention of good test rings.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec12e3dc6fc6a88ad1b4ac6736ed846b50f33d8b", "job": "RT-CrystalsAndSyntomicWindowsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
