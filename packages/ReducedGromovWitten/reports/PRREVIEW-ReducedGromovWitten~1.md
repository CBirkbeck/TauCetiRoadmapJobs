# Review of ReducedGromovWitten (pull request #10665 at ffe8f22)
**Verdict:** needs changes

**Summary.** Changes are needed, on two points of ownership and none of truth: the mathematics that was checked (the Kool–Thomas construction, the dimension formula, the K3 and abelian cases, the kernel criterion of 4.3, the reduction lemma of 4.1) is correct as stated, but §1.1 uses the Picard scheme and §1.2 uses relative de Rham cohomology with its Hodge filtration and Griffiths transversality without citing the roadmaps on main that own them. There are three small corrections and four format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## R01 (P2) — §1.1 rests on the Picard scheme of the surface, which its `*Needs:*` line does not cite and which AlgebraicModuliForArithmeticGeometryPartII already owns

The second paragraph of §1.1 (lines 48–51) algebraizes the open and closed components "by the Picard scheme, including the finite decomposition at fixed numerical degree". The `*Needs:*` line of §1.1 (lines 55–56) cites AlgebraicGromovWittenTheory, ComplexComparisonPartII §C5.4 and ComplexKahlerGeometry §§6.3–6.4; none of them constructs a Picard scheme, so an implementer of §1.1 is scheduled before the object exists, or builds a second one. On main, AlgebraicModuliForArithmeticGeometryPartII §2.1 represents the Picard functor of every proper scheme over a field by a group scheme locally of finite type, and its §2.5 proves that the numerically trivial part is open, closed and of finite type, which is exactly the finiteness of the set of integral classes over one numerical class. That roadmap precedes this one in the merge order.

The smallest change: add `AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.5` to the `*Needs:*` line of §1.1 and a `### From AlgebraicModuliForArithmeticGeometryPartII` entry to the supplier contracts. §4.4 (lines 264–266) uses "the relative Picard stack" of a family over a smooth base; either cite its owner there too or say in §4.4 that the relative object is constructed in that section from §4.2.

## R02 (P2) — §1.2 uses relative de Rham cohomology, its Hodge filtration, the Kodaira–Spencer cup product and Griffiths transversality with no supplier, although GaussManinAndKatzPCurvature Layer 3 owns them

§1.2 (lines 62–67) compares the line-bundle obstruction with the derivative of the projection of the flat class "by de Rham comparison and Griffiths transversality", asks for "the relative cup product, trace and base-change maps", and extends a calculation of K3Surfaces to all smooth projective surface families. Its `*Needs:*` line (line 76) cites SchemeAndStackFoundations §§2.20 and 4.6 (duality; deformations of line bundles) and K3Surfaces §3.1, which is the analytic Kuranishi family and integral local system of a K3 surface. None provides algebraic `H²_dR` of a family with its Hodge filtration, so the statement "the zero scheme of the projected class" has no carrier. On main, GaussManinAndKatzPCurvature §3.1 defines relative algebraic de Rham cohomology, the Hodge filtration and flat base change for an arbitrary morphism, and its §3.4 proves that the graded Gauss–Manin map is cup product with the Kodaira–Spencer class and proves Griffiths transversality, for a smooth family over a base smooth over a third scheme. The same objects are used again, uncited, in the family statements of §3.1 ("a flat class of type (1,1)") and §4.4 ("locally constant integral Hodge class").

The smooth-base hypothesis of that §3.4 does not cover the square-zero base `Spec(ℂ ⊕ V^∨)`, so what is special to this roadmap is the horizontal lift of the class over that base and the computation of its zero scheme (Kool–Thomas Lemma 2.1). The smallest change: cite `GaussManinAndKatzPCurvature §§3.1 and 3.4` on the `*Needs:*` lines of §§1.2, 3.1 and 4.4 and in the supplier contracts, and reduce the first paragraph of §1.2 to the part those sections do not state, namely the flat lift and the projected class over the square-zero base.

## C01 — Most sections give no locator, and three results have no source in the reference list

Only §2.1, §2.3 and §4.1 carry a locator. The others are in the cited sources and I checked each: §1.2 is Kool–Thomas Lemma 2.1 and §1.3 is their Proposition 2.2; the composite of §2.2 is their Lemma 2.5 with the paragraph after (21); the independence statement of §2.4 is their footnote 8; the family invariance of §3.1 is their Remark 3.1; §4.2 is Schürg–Toën–Vezzosi §§2–3 (Proposition 3.6 and Remark 3.8) with Schürg Proposition 4.5. Adding these makes each section checkable.

Three things have no source at all in `## References`: the invariant `R_{g,β}` of §3.2 with its sign `(−1)^g` and the Katz–Klemm–Vafa formula named in the Summary; the formula of §2.4 that writes a virtual class through the Fulton class and the virtual tangent class (Kool–Thomas refer for it to Siebert and to Pidstrigach); and the references to Bloch's results on de Rham classes that Kool–Thomas use for Lemma 2.1 and Proposition 2.2, which §1.3 replaces by a determinant-line argument. Add the entries with locators.

## C02 — Schürg's Theorem 2.10 is not stated in the form §4.1 gives

§4.1 (line 201) says it proves "the reduction lemma of Schürg, Theorem 2.10, in the following form", with a vector bundle `U` and a map `U[1] → E` carrying a null-homotopy. The source's Theorem 2.10 is about a morphism of obstruction theories to a smooth stack `Y`, removes the pulled-back fibre of `F → L_Y`, and gets the null-homotopy from its Lemma 2.9; its hypothesis is a Tor-amplitude bound on a cofibre, which here becomes the surjectivity onto `U^∨`. The README's form is true (I checked `h⁰`, `h⁻¹` and the amplitude directly) and is the more convenient one. Say that it is a restatement, and cite Lemma 2.9 with Theorem 2.10.

## C03 — The two theorems of `Suggested.lean` do not test the roadmap, and its docstring does not say which headline theorems cannot be stated

`k3Dimension` closes by unfolding `reducedDimension` and `ring` (I ran it), so it computes a small value. `splitObstruction` is a statement about three arbitrary complex vector spaces whose conclusion is linear algebra on its hypothesis; it names none of the roadmap's objects. Neither asks an implementer for the roadmap's mathematics. The pinned Tau Ceti has a K3 predicate and files on stable maps of curves but no stable-map stack with a perfect obstruction theory or virtual class, so the headline theorems (the reduced obstruction theory of §2.3, the surjectivity for K3 classes and `R_{0,β} = 1` of §3.2, the reduction of §4.3) are not statable. The smallest repair: mark the two declarations as sanity checks in their docstrings, and have the module docstring name those headline theorems and the missing carrier.

## N01 — Mathematics is written with `$…$` and `$$…$$` throughout (about 160 places, from the Conventions on), with TeX macros such as `\mathbb`, `\overline`, `\operatorname`. The house style is Unicode, with code spans or indented blocks for displays.

## N02 — §1.1 (line 40) cites AlgebraicGromovWittenTheory through a link to its pull request. Cite it by name and section, as the `*Needs:*` line already does.

## N03 — Three `*Needs:*` lines cite whole layers where sections are used: `StableReduction Layer 2` in §2.1 (the relative dualizing sheaf is its §2.3), `VirtualFundamentalClass Layers 6–7` in §2.3, and `VirtualFundamentalClassPartII Layer 8` in §4.4. Naming the sections lets the work be scheduled in parts.

## N04 — `k3Dimension` has no docstring. The README has no Checks; the `(−2)`-curve value `R_{0,β} = 1` and the dimension `g + n` of §3.2 would serve as two, and so would the `xy = a` sign `dx/x = −dy/y` of §2.1.

## Questions for the author

- Which published source states the partial reductions of §4.3 for a subspace `U ⊆ H⁰(K_S)` and the construction of §4.4 on a quasi-projective surface with independence of the compactification? I found neither in the four references (Schürg and Schürg–Toën–Vezzosi reduce by all of `H²(𝒪_S)`; Pridham's §2.5 treats proper morphisms to a proper target). Both follow from §4.1 and the route given, and I found no error in them, but a locator would let them be checked.
- §4.2 builds derived mapping stacks, descent for perfect complexes and the determinant on perfect complexes inside one section. The open roadmap DonaldsonThomasTheoryDictionary has a section on the derived stack of perfect complexes (its §4.4). I did not read it closely enough to say whether the two overlap; is one meant to cite the other?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `v = g−1−K_S·β+n+p_g` | ℙ² line, g=0,n=0; K3; abelian surface | ℙ²: −1+3+0=2 (dual plane); K3: g+n; abelian: g+n; matches Kool–Thomas (17) | true | none |
| 1.1 determinant line, `c₁ = image class` | embedded curve; degree-m cover | `c₁(det Rf_*𝒪_C)=f_*[C]`; cover gives m[image]; nonzero effective class has positive ample degree, so not torsion | true | R01 |
| 1.2 zero scheme is the reduced origin | `V` with `c_β|_V` iso; p_g=0 | section of `H²(𝒪)⊗𝒪_B`, value 0 at origin, derivative iso ⇒ ideal = maximal ideal; p_g=0: B a point | true (Kool–Thomas Lemma 2.1) | R02, C01 |
| 1.3 maps to `S_B/B` are `M` | Artinian test base | line bundle extends ⇒ obstruction `φ∘c_β` vanishes ⇒ ideal of origin killed | true (Proposition 2.2) | C01 |
| 2.1 dual semiregularity, node sign | `xy=a` | `d(xy)=0` gives `dx/x=−dy/y`; complex in degrees 0,1 dualises to `[−1,0]`; (14)–(15) read | true | none |
| 2.2 composite is dual of `c_β|_V` | linear model | `sr∘ks=e` iso ⇒ `o=(o−ks e⁻¹ sr o)+ks e⁻¹ sr o`, intersection 0 | true (Lemma 2.5) | C01 |
| 2.3 cone is perfect in `[−1,0]`, rank v | p_g=0; p_g=1 | cone adds `p_g` to rank: `g−1−K·β+n+p_g`; (19)–(21) read | true (Theorem 2.4) | none |
| 2.4 ordinary = `c_top`(trivial) ∩ reduced | p_g=0; p_g>0 | p_g=0: equal; p_g>0: top Chern class of trivial bundle 0, so ordinary class 0 | true | C01 |
| 3.1 Hodge bundle, selection rule | g=0; n=0 | rank g; `λ_0=1`; `λ_g` has degree g = v on K3 with n=0 | true | R02 |
| 3.2 K3: `c_β` onto, also `β²=0` | β with `β·H>0`; elliptic fibre class | Serre pairing on `H¹(Ω)` perfect, `β≠0` ⇒ onto `H²(𝒪)=ℂ`; dimension g+n | true | C01 |
| 3.2 `(−2)`-curve, `R_{0,β}=1` | `C≅ℙ¹`, `N=𝒪(−2)` | `h⁰(N)=0`, `h¹(N)=1`, reduced obstruction 0, one reduced point, trivial automorphisms: 1 | true | none |
| 3.2 abelian surface; ℙ² | p_g=1, K=0; p_g=0 | same pairing argument, rank g+n; ℙ²: `H¹(T)=0→0`, nothing changes | true | none |
| 4.1 reduction lemma | `U=0`; rank 1; subbundle | `h⁰` unchanged, `h⁻¹` still onto, amplitude needs dual surjection; rank rises by `rk U` | true | C02 |
| 4.2 derived Picard stack | K3; `h^{0,2}=0` | tangent `RΓ(𝒪_S)[1]`, fibre of cotangent map `H²(𝒪_S)^∨[1]` in degree −1; zero when `p_g=0` | true | C01 |
| 4.3 kernel criterion | embedded curve; double cover; contracted component | at immersive point `θ=a dx∧dy ↦ −a∘f·dy⊗dt`, zero iff `a∘f=0`; contracted: `df=0`; multiplicity not seen | true | none |
| 4.4 open surfaces | two compactifications | `H⁰(K)` birational invariant; locus missing boundary is open; obstruction complex depends on the open surface only | no error found | question |
| `splitObstruction` | `V=W=0`; `ks` not injective impossible | hypothesis forces `ks` injective, `sr` surjective; complement as above | true | C03 |
| `k3Dimension` | g=0,n=0 | `0−1+0−0+1=0`; closes by unfold and `ring` | true, padding | C03 |

Downstream use: existence of the reduced class under the cup-product condition (Summary; Kool–Thomas Theorem 2.4), 6 clauses: stable-map stack and ordinary theory → AlgebraicGromovWittenTheory §§3.1, 4.1–4.3; class `β` integral → §1.1; `c_β` onto → Conventions; family `S_B` and its Hodge locus → §1.2 (carrier missing: R02); cone and map to the cotangent complex → §§2.1–2.3; cycle → §2.4 with VirtualFundamentalClass §§7.3–7.4.
Downstream use: `R_{g,β}` for K3 (the open roadmap KatzKlemmVafa cites §3.2 on its needs lines), 4 clauses: K3 predicate → pinned Tau Ceti `IsK3`, K3Surfaces §0.1; reduced class → §2.4; Hodge bundle and `λ_g` → §3.1; sign `(−1)^g` → §3.2. Not statable in Lean: no stable-map stack with virtual class at the pin.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicGromovWittenTheory §§3.1–3.5, 4.1–4.5 | yes (open head) | yes | numerical class there, refined here |
| 1.1 | ComplexComparisonPartII §C5.4 | yes | yes | Chern normalisation |
| 1.1 | ComplexKahlerGeometry §§6.3–6.4 | yes | yes | |
| 1.2 | SchemeAndStackFoundations §§2.20, 4.6 | yes | yes | obstruction in `H²(𝒪)⊗I` |
| 1.2 | K3Surfaces §3.1 | yes | in part | analytic, K3 only: R02 |
| 2.1 | StableReduction Layer 2 | yes | yes | §2.3 is what is used |
| 2.1 | VirtualFundamentalClass §§3.3–3.5 | yes | yes | |
| 2.3 | VirtualFundamentalClass Layers 6–7 | yes | yes | |
| 2.4 | VirtualFundamentalClass §§7.3–7.5, 8.3 | yes | yes | Fulton-class formula is this roadmap's |
| 3.1 | AlgebraicGromovWittenTheory §§5.1–5.2 | yes (open head) | yes | |
| 3.1 | VirtualFundamentalClass §§9.2–9.6 | yes | yes | |
| 3.1 | MotivesAndAlgebraicCycles §2.6 | yes | yes | |
| 3.2 | K3Surfaces §§0.1, 1.1, 2.1, 4.1 | yes | yes | |
| 4.1 | DerivedModuleAlgebra §§0.4–0.6, 0.8–0.10 | yes | yes | |
| 4.1 | EnhancedDerivedSheaves §§0.1, 0.3–0.4 | yes | yes | |
| 4.1 | VirtualFundamentalClass §§6.1–6.5 | yes | yes | |
| 4.2 | VirtualFundamentalClassPartII §§9.1–9.3 | yes | yes | |
| 4.4 | ResolutionOfSingularitiesCharacteristicZero §§5.5, 6.2 | yes | yes | |
| 4.4 | VirtualFundamentalClassPartII Layer 8 | yes | yes | |

- Source locators checked against the text: 6 of 6 given (Kool–Thomas (14)–(15), (19)–(21), Theorem 2.4, §3.1; Schürg Theorem 2.10, §4), and 7 further places located for C01.
- Library declarations opened: the K3 predicate `IsK3` in `TauCeti/AlgebraicGeometry/K3Surface/Basic.lean`; no obstruction theory or virtual class found in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 19 of 19 exist (17 on main, 2 at the open head of AlgebraicGromovWittenTheory).
- Dependency check: `depcheck: 165 roadmaps, 1145 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with AlgebraicGromovWittenTheory read at the head of the open pull request that adds it.
- Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; no `set_option`, no sorried data. One-tactic probe run on a scratch copy: `k3Dimension` closes, `splitObstruction` does not close in one step.
- The pull request changes nothing outside the folder; `metadata.toml` has `core = true` for an algebraic-geometry roadmap. Title and description agree with the head.
- Filed text: none found.
- Overlap check: read AlgebraicGromovWittenTheory (excludes reduced theories in its scope), VirtualFundamentalClassPartII (owns obstruction theories of spaces of maps, cited), KatzKlemmVafa (cites this roadmap's §§1.2–2.4 and 3.2, owns stable pairs); nothing shared. Picard scheme: owner AlgebraicModuliForArithmeticGeometryPartII (R01). Relative de Rham cohomology: owner GaussManinAndKatzPCurvature (R02).

Source independence: 9 passages compared with 2 sources (Kool–Thomas, Schürg), none shared; largest share Kool–Thomas, 4 of 6 locators; contents compared with Kool–Thomas: independent (§§1.2–1.3, Layer 2 and §3.1 follow its §§2.1, 2.2 and 3.1 only as the needs 1.2 → 1.3 → 2.2 → 2.3 → 2.4 → 3.1 force; §1.1, §3.2 and Layer 4 are not from it).

Research link: The reduced class of Kool–Thomas (2014) and its K3 case, with the Hodge integrals `R_{g,β}`, are the Gromov–Witten side of the Katz–Klemm–Vafa formula; Layer 4 is the derived-determinant construction of Schürg–Toën–Vezzosi and Schürg (2012). Rests on the README's Summary and on the sources read.

Scope: mainstream mathematics — algebraic geometry; headline Theorem 2.4 of Kool–Thomas, Algebraic Geometry 1 (2014) 334–383 (journal reference on its arXiv listing); Layer 4 on Pridham (arXiv listing: to appear in Forum Math. Sigma) with the preprints of Schürg and Schürg–Toën–Vezzosi (no journal reference on their listings). No author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The journal publication of Schürg–Toën–Vezzosi: its arXiv listing gives no journal reference, and I did not open a publisher's page.
- Whether §§4.3–4.4 appear in refereed literature: not found in the four references (see the questions).

## Source issues

- **Misprint** in Schürg, More reduced obstruction theories, at the abstract, p. 1: the source says the surjectivity condition is on a map from `H¹(C, f^*T_S)` given by cup product with β; it should be the map from `H¹(S, T_S)`, as in its Proposition 4.5; affects nothing.

## For the human reviewers

- none
