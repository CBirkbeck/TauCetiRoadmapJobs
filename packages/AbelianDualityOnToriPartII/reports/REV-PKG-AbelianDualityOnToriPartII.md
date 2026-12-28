<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8140160624 -->
Review (codex) of 78f5aa0

Verdict: needs_changes

**Source independence:** 23 passages compared with 5 sources; no copied prose identified; largest share OAI26lib, 10 of 21 locator-bearing citation groups; contents/module arrangement compared with OAI26lib: dependency-driven, with an independent coefficient and completed-support layer.

**Research link:** The residue character and characteristic-p boundary calculations feed the function-field BSD duality assembly in OpenAI (2026), `CSD/Duality.lean` and ASM. The README and OAI26TCD §13.2.1 relate this goal to Milne's arithmetic duality and Suzuki's curve-cohomology duality; the completed-support addition uses Tate's 1968 residue trace.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's unrefereed laws, pockets and torus-duality assembly. The field is algebraic geometry and arithmetic duality; Tate's residue theory is in Annales scientifiques de l'École normale supérieure, series 4, volume 1 (1968), verified in the article. The native extension uses that theory and pinned Laurent/cohomology APIs.

1. **F01** (P1) The Part I sections needed to define and assemble the headline duality are unavailable.

   The final theorem cannot be implemented from the supplied roadmap dependencies: its trace, pairing, prime-to-characteristic step and assembly are all imported from numbered sections that cannot be opened. In `packages/AbelianDualityOnToriPartII/README.md`, lines 1235–1255 explicitly consume AbelianDualityOnTori §§1.1–1.5, 2.6–2.8, 2.14 and 3.9–3.12; the route of §3.12, lines 1094–1101, specifically needs §§3.11(e) and 3.12(d). There is no `TauCetiRoadmap/AbelianDualityOnTori/README.md` on main or at the indexed open heads. The available `packages/AbelianDualityOnTori/` has its filed text, intake description, sources and reports, but no README or design README defining those sections; no additional board head for it is listed. `merge-order/ORDER.txt`, lines 552–560, places the other family suppliers before this package but contains no AbelianDualityOnTori entry. This is different from the six other family citations, whose numbered statements can be read in their available design READMEs.

   Make the numbered Part I supplier available and place it before Part II, then resolve these citations against that text. In particular, check the actual statements of §2.14, §3.11(e) and §3.12(d), rather than treating the desired contracts in this package as their proofs. Keep the ownership in Part I: duplicating its theory here would not repair the dependency. The mechanical checks below pass, but do not establish the missing supplier contracts.

2. **F02** (P2) The logarithmic derivative is not a modeled law of group schemes.

   The route of §1.2(a) sends an implementer to a construction that cannot produce its logarithmic derivative. In `packages/AbelianDualityOnToriPartII/README.md`, line 490 says “The laws are modeled”; §1.1(e), lines 344–346, defines this construction from a homomorphism of the underlying group schemes. Over `G_p`, every group-scheme homomorphism `𝔾_m → 𝔾_a` is zero: a Laurent polynomial `h(X)` satisfying `h(XY) = h(X) + h(Y)` has every nonconstant coefficient zero by comparing the monomials `X^iY^i`, and its constant coefficient is zero as well. But over the seeded local field `𝔽_p(T)`, `dlog₁(T) = 1`. Thus the modeled candidate gives `0`, while the required law gives `1`.

   Replace that sentence by: “The power law is modeled; dlog, wild and scale are constructed by make from their additive local formulas and their compatibility with seeded ring maps.” This is precisely the distinction in OAI26lib, `CSD/Scalar.lean`, definitions `power`, `dlog`, `wild`, `scale` (extraction lines 41–66): only `power` uses `Law.modeled`; the other three use `Law.make`. The existing seed Check `dlog₁ T = 1`, line 424, verifies the repair. The filed route of §2, board issue 45409, already names both modeled laws and make, so this also restores that route without changing a target.

3. **F03** (P1) The collection-site headline has been replaced without retaining its filed form or its comparison.

   The package promises the filed duality but changes the cohomology theory in its statement without a comparison carrying the trace and pairing. The filed notation, and §§2(b), 3 and 9 of board issue 45409, specify the collection's étale site; §2(b) explicitly uses the bridge of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2(e) to obtain the native cohomology comparison. In `packages/AbelianDualityOnToriPartII/README.md`, lines 72–76 instead put **every** sheaf and cohomology group on Mathlib's site and say “No comparison of sites enters.” The same change is used at lines 494–499 and 558–559; consequently §3.9, lines 950–960, is a native-site theorem, not a retained statement about the filed compact complexes. No target compares the two compact complexes, their connecting maps, calibrated cup classes and extension pairings.

   This is a fidelity finding, not a claim that the native theorem is false. The current supplier does not silently fill the omission: DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864, `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, §1.2, lines 207–209, mentions the collection's `StatementComparison/EtalePullback.lean` but likewise elects to state its own results on Mathlib's site. Preserve the filed collection-site theorem and its status alongside the native version, and provide an explicit comparison, owned and cited at its actual location, sufficient to transport the boundary, trace and pairing clauses. If the accepted design omitted that form, record it as not carried from the filed text and repair that omission; it is not an authorised correction of a false filed statement. A comparison only of unnamed cohomology groups is insufficient: changing a boundary by `−1` changes the loom value from `1` to `−1` in the two-term test below.

4. **F04** (P2) The literature comparison drops concrete assertions made in the filed text.

   A reader cannot recover all the filed comparisons from the shortened bibliography-style description. In §10(d),(e) of the filed text, board issue 45409, Milne's degree-one pairing has divisible kernels, his degree-zero duality uses the completion of H⁰, Suzuki's finite-flat duality has the explicit shift `[−1]`, and his Néron-model comparison has a triangle with the rational Tate module of the divisible part of H¹. In `packages/AbelianDualityOnToriPartII/README.md`, lines 1046–1059, the degree-one assertion and Tate-module term disappear, the completion is omitted, and the shift becomes merely “up to shift.” These are filed statements, even though the section is labelled comparison only.

   Restore those clauses in 3.10(d),(e), retaining their hypotheses and locators: the completed H⁰ under the stated finiteness condition, the divisible kernels of the degree-one pairing, the formula `RΓ(U,N^CD) ≅ RΓ_c(U,N)^SD[−1]`, and the rational Tate-module term of the Néron-model triangle. They are supported by MilneADT III Theorem 9.4(a),(b), p. 297 (extraction lines 10639–10644), and Suz20 Theorems 3.1.3, p. 40 (lines 1856–1863), and 3.4.1(5), p. 61 (lines 2744–2746). A shift is substantive: for a complex with H⁰=ℤ and other cohomology zero, shifting by `[−1]` puts that ℤ in degree 1; leaving the shift unspecified does not retain that assertion.

**Summary.** Changes are needed for four findings: an unavailable Part I supplier, a false modeled-law assertion, replacement of the filed collection-site statements without their comparison, and lost clauses of the filed literature comparison. The six Lean theorem targets elaborate with only `sorry` warnings; the coefficient calculations and the completed-support supplier addition withstand the tests below. There is one small correction concerning competing supplier section numbers, and no format notes.

## C01 — Several distinct supplier additions have the same section number.

The second to merge renumbers its addition and its citations. This package's `additions/completed-compact-cohomology-residue-duality.md`, line 1, uses SchemeAndStackFoundations §3.9, the next free unit after §3.8 on main. The heads of pull requests 8224, 8268 and 8864 also add §3.9, respectively for divisor interpolation, negative twists and kernel bundles, and surjectivity of Pic along flat monomorphisms: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 7265, 7367 and 7341 at those respective heads. These are different statements, not alternative providers of this residue-duality addition. Adjust the later addition's id and every citation when their order is settled; no mathematical change is needed.

## Verified sound

Reviewed all 13 numbered sections, their conventions, examples, routes and dependencies; the one supplier addition; the metadata and five-entry source manifest; and all ten Lean declarations. There is no previous package review to discharge and no maintainer note. This is not a second copy of a roadmap on main. The review found no restricted-prime shortcut, executable algorithm, sorry'd data, `set_option`, or import of a roadmap module. The general coefficient theorem allows arbitrary commutative rings, including the zero ring; the geometric addition allows arbitrary fields, including imperfect ones. `core = true` is appropriate for this algebraic-geometry roadmap.

The following are computations, not claims that numerical tests prove the general theorems. Statements whose suppliers are unresolved remain subject to R01 and R03 even when their formal algebra passes these tests.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 0.11, end convention and kernel; `torusEnds`, `residueDiff`, `residueDiff_eq_zero_iff` | `w=T`, then `w=1`, over `ℤ` and `ℤ/4` | `ι(T)=(T,S⁻¹)` gives `diff(1)=1−1=0`; `ι(1)` gives constant difference `1−1=0`. Conversely a matching pair supported below by `a,b` has coefficients only in `[a,−b]`, hence a finite Laurent polynomial. | Both implications hold; reading the infinity index without negation gives `1` instead of `0`. | None |
| 0.11(a), `residueDiff_surjective` | arbitrary sequence `f`; all-ones sequence; zero ring | Choose `a₀[i]=f(i)` for `i≥0`, `a∞[j]=−f(−j)` for `j>0`, zero otherwise. Difference is `f(i)−0=f(i)` for `i≥0`, and `0−(−f(i))=f(i)` for `i<0`. For the zero ring both sides are the unique zero sequence. | Surjective without a field hypothesis. | None |
| 0.11(b), `torusResiduePairing`, both full-dual theorems | `a=(T⁻¹,0)`, `z=T`; arbitrary linear `φ` | Pairing is `1−0=1=diff(a)(−1)`. Setting `f(i)=φ(T^(−i))` gives `Σ z[j]f(−j)=Σ z[j]φ(T^j)=φ(z)`. Vanishing on all monomials gives every `f(i)=0`, hence the kernel above. | Full dual, not merely continuous forms from one end. | None |
| 0.11(b), descent and base change | `a=ι(1)`, `z=1`, over `ℤ`, then mod `3` | Correct sum `1+(−1)=0`, mapping to `0 mod 3`; wrong plus sign gives `2`, mapping to `2 mod 3`. Multiplication and coefficient extraction commute with the coefficient map. | Sign pinned. | None |
| 0.11(c), twists | `a=(T⁻²,0)`, `i=2` | `diff(ι(T²)a)(0)=1=diff(a)(−2)`; using `+i` on the right gives `0`. | Direction pinned. | None |
| 0.11(d), `wildEnds`, transposition | `p=2,3`, `a=(T⁻¹,0)`, `z=T` | `C₁a=(−T⁻¹,0)`; left and right are `−1`: `1` in `𝔽₂`, `2` in `𝔽₃`. Right side directly is `diff(a)(−p)−diff(a)(−1)=0−1`. | Both small characteristics work. | None |
| 0.11(d), `exists_wildEnds_eq_add_torusEnds_iff` | `a=(1,0)` and `(T⁻¹,0)`; arbitrary `f(0)=0` | First has `diff(0)=1` and cannot be in the image, whose constant difference is `0`. Second has `diff(0)=0` and preimage `−(T⁻¹,0)`. For `i=p^r m≠0`, `p∤m`, put `b(i)=Σ_(s<r)f(p^s m)`; then `b(pi)−b(i)=f(i)`, and at `0` both sides are `0`. | Both directions, including the exceptional index, hold. | None |
| 0.13 | `a=(0,S)`, `z=T=S⁻¹` | Local form is `−dS/S`, residue `−1`; coefficient difference at `−1` is `0−1=−1`. At zero, `(T⁻¹,0)` against `T` gives `1=1`. | Agrees with the curve trace. | None |
| 1.1(b), seed | `T`, `T^p`; square-zero thickening | `π(T)=0`, `π(T^p)=T`, `δ(T)=T`, `dlog(T)=1`; the wrong root map gives `T^p` in the second computation. In `𝔽_p(T)[ε]/ε²`, `ε^p=0`, so a Frobenius decomposition from the single basis element `T` cannot produce `ε`. | Excludes the thickening and wrong root convention. | None |
| 1.1(d), locus | `Spec G_p[X]`, `p=2,3` | At a closed geometric point the Frobenius rank is `p²=4,9`, while one basis element would give `p=2,3`. | Regularity alone is insufficient; the stated locus excludes it. | None |
| 1.1(e), modeled laws | `𝔾_m→𝔾_a` over `G_p`, seeded field `𝔽_p(T)` | Primitive Laurent polynomial gives the zero map; required `dlog(T)=1`. Power law gives `T^p` as required. | The construction of laws is adequate; the scalar route misuses it. | R02 |
| 1.1(f), separatedness | doubled DVR group, generic identification | The two closed sections are distinct (`2` choices) and have one generic restriction (`1` choice); restriction is not injective. For a separated target the equalizer is closed and contains the dense generic point, hence equals the trait. | Standing separatedness excludes the negative control. | None |
| 1.1(g),(h), exactness and tails | `𝔾_a`, Laurent polynomial `T`; zero group | Global section gives end pair `(T,S⁻¹)`, whose compact boundary is `0`; zero group has all point and compact groups `0`. Sheaf exactness is checked on strictly henselian stalks, not global rings. | Compatible with the supplied pocket convention; Part I unavailable. | R01 |
| 1.2(a),(b), Cartier Four | `1∈G_p`; étale extension with `x^p−x+1=0` | On `G_p`, `(C₁b)[0]=b[0]−b[0]=0`, so no preimage of `1`. In the extension, `C₁(x^p)=x−x^p=1`. `HC²(𝔾_a)=0` by affine vanishing at all three terms. | Stalkwise surjectivity correctly distinguished from global surjectivity. | R02 concerns only the route |
| 1.2(c)–(e), residue character | `(1,0)`; zero trace; vector ranks `0,1,2` | `diff(1,0)(0)=1`; an injective `f` gives `f(1)≠0`. Zero trace gives `0` on this nonzero compact class, so fails detection. Rank `0`: both groups `0`; rank `2`: sum of two projection/inclusion matrices is `diag(1,1)`. | Richness is necessary; finite coordinate assembly correct. | R01/R03 for the cohomological provider |
| 1.3 | `p=2`, `c=T`; constants over `𝔽_p` and its algebraic closure | `C₁(T)=0−T=T` in characteristic `2`; constant image over `𝔽_p` is `0`, while over the algebraic closure `e−e^p=c` has a root for every `c`. Geometric `H²(𝔾_m)=0`, so its `p`-torsion is `0`. | Correct geometric qualification; site transport is omitted. | R03 |
| 2.4, exact sequences and Cross | rank `0`; scalar `𝔾_m` test of Cross | Rank `0` gives the zero vector terms. With the correct scalar `J=1`, `C₁(dlog T)=C₁(1)=0`; with `J=0`, the same composition is `π(1)=1`. | Cross has mathematical content; cannot be dropped from the conditional Four. | None |
| 2.5, local identity | `n=1`, `z=T,w=1,L=M=1`, `p=3`; then `L=M=0,z=w=1` | First: left `T(1−1)=0`; right `(T−T³)+(T³−T)=0`. Second: left `1`; right `C₁(1)+1=0+1=1`. | Sign and transpose direction correct. | None |
| 2.5, detection | zero and full kernel of `asOp` on a vector space | For `asOp=0`, annihilating its kernel means the functional is `0`, and the transpose image is `{0}`. For an invertible map, kernel is `{0}` and transpose image is the whole dual. | Both extremes agree with factorisation of characters. | None |
| 2.6(a), shift | zero axes and a unit coordinate `a=T` | Axis value is `p·a`, i.e. `T^p` multiplicatively; replacing it by additive `0` would give the unit `1`, not `T^p`. Frobenius on units gives exactly `T^p`. | Normalization retained. | None |
| 2.6(b), whistle | zero vector, `y=0,a=T`; Frobenius coordinate | `whistle(0,0,T)=dlog T=1`; `dlog(T^p)=0`; `C₁(1)=0`. | Edge, Frobenius and Cartier clauses agree. | None |
| 3.7(a), grid sign | the README's integral two-term grid | `d²ε=dγ+dβ₁=β₂−β₂=0`. Lower/left composite sends `1→γ̄→α`; right/top sends `1→β̄₁→−α`. Thus `1=−(−1)`, whereas omitting the minus sign says `1=−1` in `ℤ`. | Nontrivial sign witness passes. | Also tests the comparison required in R03 |
| 3.7(b),(c), loom | trivial dual pair; formal character value `1/3` | Trivial pair gives `0=−0`. For an input whose dual value is `1/3`, the formula requires `−1/3`, not `1/3`; the grid calculation fixes that choice. | No sign discrepancy in the stated formula. | None |
| 3.8(a), cotype | two short exact sequences: `A¹=ℤ, B⁰=ℤ, E⁰→E¹=id`; then `A′²=ℤ, B′¹=ℤ, E′¹→E′²=id`, with `B′=A` and all other terms zero | Each boundary sends `1→1`; their natural comparison is `1→1→1`, with no extra `−1`. This differs from crossing the grid in 3.7. | Cotype's no-sign convention matches its twice-natural boundary route. | None |
| 3.8(c),(d), characters and watches | `χ(x)=1/3`; rank `0`; test integer `1` | Factorisation uses `ψ=−χ`, so the loom gives `−ψ=1/3=χ`. Rank `0` contributes `0`; multiplication by `1` has kernel and cokernel `0`, so its lock supplies no prime information. | The two minus signs cancel; the prime tests, not the integer-one case, do the work. | R01 for imported locks |
| 3.9 and 3.12, calibration and zero dual pair | `n=1,2,3`, end unit `(T,1)`; `A=D=0` | Orders sum to `1`, hence trace values `0,1/2,1/3` in `ℚ/ℤ`. For global unit `(T,S⁻¹)` the orders sum to `1−1=0`. Zero dual pair gives `HC^i=0`, character group `0`, and kernel `0`, which is divisible. | Quantifiers and normalization agree with Spec.lean. | R01/R03 prevent closing the actual headline |
| 3.9/3.12, all-prime assembly | ordinary and supersingular elliptic fibres, `p=2,3`; group `ℚ` | `deg F·deg V=p²=4,9=deg[p]`, including inseparable degrees. In `ℚ`, every prime-torsion subgroup is `0` but `1≠0`; in a torsion group a nonzero element of order `n` yields one of prime order. | The explicit torsion input is necessary; the route retains it. | R01 |
| 3.10, scope of comparison | `μ_p` over a reduced algebraically closed field versus `R=𝔽_p[ε]/ε^p` | On the field its points are `{1}`; over `R`, `(1+ε)^p=1` and `1+ε≠1`. Finite flat coefficients carry data not represented by treating their reduced points as the torus's smooth coefficient groups. | Literature comparison is not used as a substitute proof. | R04 for omitted filed clauses |
| 3.10, retained degree convention | complex with only H⁰=ℤ | H¹(C[−1])=H⁰(C)=ℤ, while H¹(C)=0. | The explicit filed shift cannot be replaced by an unspecified shift. | R04 |
| supplier 3.9(i),(ii) | `X=ℙ¹`, `S={∞}`, `E=O`; rank `0`; empty `S` on genus-one curve | For `n≥1`, `dim H¹(O(−n∞))=n−1=dim H⁰(Ω(n∞))`. Residue of `t^(−m′−1)t^m dt` at infinity is `−δ_(m,m′)`. Rank `0` gives `0` on both sides. Empty `S` gives quotient dimension `0` against dual dimension `1`, and is excluded. | Quotient, inverse limit and sign pass. | None |
| supplier 3.9(ii), inseparable residue | `k=𝔽_p(s)`, point `T^p−s=0`, form `T^(p−1)dT/(T^p−s)` | At infinity the form is `−u⁻¹/(1−su^p) du`, residue `−1`; hence the finite-point Tate residue is `1`. The inseparable field trace is `0`. | The addition correctly refuses the naive field-trace formula. | None |
| supplier 3.9(iii), completions and additive dual | `k=𝔽₂`, `U=𝔸¹`; `k=𝔽₄` | Full dual of `𝔽₂[t]` has cardinality `2^ℵ₀`; the henselian quotient is countable. In `𝔽₄=𝔽₂(α)`, `α²+α+1=0`, trace values are `Tr(1)=0`, `Tr(α)=1`; the trace pairing matrix on `(1,α)` is `[[0,1],[1,1]]`, determinant `1`. | Completion and trace nondegeneracy are both substantive. | None |

The algebraic cases involving `S₃`, noncompact topological groups, characteristic zero for the Cartier operator, `p=0,1`, or division by `n=0` are outside the actual binders. There is no topology-dependent theorem in Suggested.lean. Negative Laurent exponents and the exceptional coefficient index `0` are explicitly covered above; the zero Laurent polynomial needs no nonzero-order assumption in the kernel argument because only nonzero coefficients are bounded.

**Sources.** All thirteen seeded targets were checked. OAI26lib files were read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; they were fetched through the source service under the existing key, not executed. Locators below refer to the source's file/declaration names; extraction line numbers distinguish the checked passages. For the literature, page numbers are printed page numbers, not extraction page markers.

| target | text opened and support | qualification |
|---|---|---|
| 0.11 | OAI26lib `CSD/Residue.lean`, `diff`, `diagonal`, `sequences`, `anti_spec`, `diff_wild`, `diff_T`; e.g. extraction lines 24–65 | Source coefficients are `𝔽_p`; the README supplies the elementary coefficient proof extending (a)–(c) to every commutative ring. The generality is supported by that proof, not attributed verbatim to the source. |
| 0.13 and addition | Tate 1968 §3 Theorem 2, Theorem 3 and Corollary, p. 155; §4 Theorem 5, p. 158, and Corollary, p. 159; extraction lines 243–265, 343–386 | Rational-point residue and global residue/Serre trace match. The completed-support theorem is derived using inverse limits, not claimed to be Tate's stated theorem. |
| 1.1 | OAI26lib `CSD/Gen.lean`, `Law.lean`, `LawEt.lean`, `PocketLaw.lean`; Gen extraction lines 31–33, 55–102 | Local noetherianity, regularity, seeded strict local rings, stalkwise construction and specialization argument checked. Separated finite-type group schemes are explicit in the package's standing convention. |
| 1.2 | OAI26lib `CSD/Scalar.lean` definitions and `wild_four`, `ga_vanish`; `Residue.lean` `signal_detect`, `signal_source`; `Column.lean` `source`; `High.lean` `laurent_pid`; `EtaleCohomology/QC.lean` | `Syn.Cartier` and `QCEt` are retained in the conditional claims. The modeled/make discrepancy is R02; the native reading of QC is R03. |
| 1.3 | OAI26lib `CSD/WildBr.lean` `wild_br`, `Trace.lean`; SchemeAndStackFoundations §2.16, README line 5694 | Algebraic closure and the p-torsion assertion checked; the native stronger vanishing is already supplied, not newly owned. |
| 2.4 | OAI26lib `CSD/Steps.lean`, the Verschiebung and Frobenius exact sequences | Artin–Schreier, Cartier and restricted-V hypotheses, dual-pair condition for the conditional Four, and global-points formulas agree. The stronger native Cross input is explicitly separately cited. |
| 2.5 | OAI26lib `CSD/Transpose.lean`, local identity and transposition/detection; extraction lines 41–49, 70–89 | The kernel-annihilator argument uses extension of additive characters; no finite-dimensional duality assumption is inserted. |
| 2.6 | OAI26lib `CSD/Shift.lean`, `Whistle.lean` | Local rings, Frobenius change of coordinates, axes, and the `p·a` normalization checked against the formulas. |
| 3.7 | OAI26lib `CSD/Grid.lean`, `Weave.lean`, `Loom.lean`, `Grids.lean` | The abstract diagram, unwind/shuttle data, and negative loom sign match; the integral grid above independently fixes the sign. |
| 3.8 | OAI26lib `CSD/Cotype.lean` private `compare_boundary`, extraction lines 68–110 and 122–159; `Wild.lean`, `Watch.lean`, `Lock.lean` | Read the private twice-natural boundary step itself, not only its caller. The V-watch does not require the extra RV/dual data used to obtain the F-watch. |
| 3.9 | OAI26lib `CSD/Duality.lean` `watch_both`, `test_char`, `duality`, `theory`, extraction lines 110–157; `Spec.lean` lines 44–68; ASM `Flat.Theory.functionBSD`, lines 299–315 | Nine class arguments for the characteristic step and five further arguments for assembly; finite generation is introduced at `duality`, not silently discarded. ASM explicitly supplies fourteen named terms. |
| 3.10 | MilneADT III 5.1 p. 267; 5.6 p. 268; 5.9 p. 270; 5.10–5.11 p. 271; 8.1 p. 289; 8.2 p. 290; 8.5 p. 291; 9.1–9.2 p. 295; 9.4–9.5 p. 297; 9.7 p. 298; II 5.1 p. 197 and 5.2 pp. 199–200; III Appendix B, Proposition B.4 and Corollary B.5, pp. 314–315 | Numbers and pages match. The Appendix B extension assertions are for regular quasi-projective schemes. Height-one, smooth/perfect-base and finite-flat hypotheses were read; II's prime-to-characteristic qualification and III's finiteness conditions are not used to prove the package's characteristic-p theorem. |
| 3.10, continued | Suz20 arXiv v4: Theorem A p. 3; 3.1.3 p. 40; 3.2.1 p. 41; 3.4.1 p. 61; 4.1.4 p. 65; 4.2.2–4.2.3 p. 67; 4.2.5 p. 69; 4.2.8 p. 72; 4.2.10 and Remark 4.2.11 p. 73 | These locators and the perfect-field/finite-field settings match the cited version. Theorem 3.4.1 has the rational Tate-module term; the package omits the filed description of that term (R04). Published-version numbering is not certified here. |
| 3.10, manuscript | OAI26TCD §13.2.1 p. 64, extraction lines 3170–3196 | This is the finite-flat-coefficient comparison route over the good-reduction open; it does not contain the residue/Cartier/loom calculations claimed by this roadmap. |
| 3.12 | No direct OAI theorem in this native, class-free form; checked the named supplier theorems in the table below | It is an additional assembled target. The nine characteristic-step replacements have stated providers; the missing Part I provider prevents verifying the full closure. |

**Pinned library and duplication evidence.** The following declarations were opened, not merely matched by name. Paths beginning Mathlib and TauCeti denote the pinned libraries. Searches by Laurent coefficients, residue pairing, compact support, pockets, biextensions and universal vector extensions found no existing theorem with the six retained conclusions.

| pinned file and line | declaration or definition read | comparison with this package |
|---|---|---|
| `Mathlib/RingTheory/LaurentSeries.lean:100`; `Mathlib/Algebra/Polynomial/Laurent.lean:588` | `LaurentSeries`; `LaurentPolynomial.invert` | Bounded-below series and finite Laurent support; inversion negates the exponent. No two-end quotient theorem. |
| `TauCeti/RingTheory/LaurentSeries/LaurentPolynomial.lean:91`, coefficient formula at 128, finite-support range at 150 | `LaurentPolynomial.toLaurentSeries` | Native end inclusion; the package's `torusEnds` only bundles it with inversion for its headline. |
| `TauCeti/RingTheory/LaurentSeries/Ramified.lean:293`, coefficient formula at 309 | `LaurentSeries.contract` | Native coefficient extraction at modulus `p`; `wildEnds` subtracts identity on each factor. |
| `TauCeti/RingTheory/LaurentSeries/CoefficientDuality.lean:63`, 81, 91, 169 | `residueForm`, `residueForm_single_right`, `residueForm_nondegenerate`, finite-lattice `IsPerfPair` instance | Local residue duality and finite lattice quotients, not the two-end quotient against every Laurent polynomial. A single Laurent series cannot realize the all-ones functional tested above. |
| `TauCeti/FieldTheory/FunctionField/Differential/LocalComponent.lean:219` | `TauCeti.finsum_repartitionDualComponent_eq_zero` | Abstract Weil-differential residue theorem. JacobianChallenge §B.2 supplies its identification with differential residues; the addition does not equate these without that provider. |
| `TauCeti/AlgebraicGeometry/Modules/Differentials/SerreDuality/Quasicoherent.lean:45` | `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent` | Proper integral curve, exact constants, codimension-one DVRs, invertible differentials. These hold for the addition's smooth projective geometrically irreducible curve. This is proper-curve duality, not the added inverse-limit statement. |
| `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252` | `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | Requires quasi-coherent coefficients; the structure sheaf and vector bundles here satisfy that condition. |
| `TauCeti/RingTheory/RegularLocalRing/Basic.lean:159`; `TauCeti/RingTheory/Henselian/Strict.lean:99`; `TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35` | regular-local domain instance; strictly henselian local-ring class; `LaurentPolynomial.instIsPrincipalIdealRing` | Correct inputs for the stated loci, stalks and Laurent PID, respectively. |
| `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`; `EtalePoint.lean:124` | `smallEtaleTopology`; `isConservative_pointSmallEtale` | Actual native site and conservative geometric points; these do not themselves compare the collection's site. |
| `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | `CategoryTheory.Sheaf.H` | Defined as `Ext` from the constant integral sheaf, with sheafification/Ext instances. It is not already the pocket mapping fibre. |
| `Mathlib/Algebra/Homology/HomologySequence.lean:281`; `Mathlib/CategoryTheory/Abelian/Pseudoelements.lean:138` | `ShortComplex.ShortExact.δ`; `Abelian.Pseudoelement` | Native connecting map; pseudo-elements are a quotient of arrows into the object. These support the general grid statement, not its particular conclusion in one tactic. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/RelativeFrobenius/Verschiebung/Basic.lean:112`, 117, 139 | `verschiebungIsogeny`, its composition and degree | Elliptic-curve specialization, not Verschiebung for arbitrary abelian schemes over the torus. |

The nearby dual/coannihilator and perfect-pairing interfaces concern arbitrary linear maps or finite lattice quotients, and do not establish the Laurent-series image and kernel statements without the new constructions. No declaration has the fully qualified name of a declaration in the other readable roadmap Lean files. The advanced carrier families named as unavailable in the module docstring were searched by object: the pinned scheme APIs contain neither the pocket/compact-complex/trace package nor the biextension/row-extension/universal-vector-extension package needed to state the cohomological headlines. Their existence as proposed objects in supplier READMEs does not make them permissible pinned Lean imports.

**Supplier resolution.** “Design” below means the actual `packages/<roadmap>/design/README.md` read in the supplied board tree, not a guessed future theorem. Those six suppliers precede this package in the merge order. “Main” means the supplied main checkout. References by a Layer and a unique title were resolved by that title; the collision in C01 is not a dependency on an unrelated §3.9.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1(a) | Design, line 131 | Yes | General-ring end maps and signs. |
| 0.11 | CrystalsAndSyntomicWindowsPartII §1.2(a), Laurent examples | Design §1.2 | Yes | Unit p-basis coefficient/root formula. |
| 0.13 | NeronModelsAndHeights §1.1(b) | Design §1.1 | Yes | Projective line, torus and ends. |
| 0.13 | SchemeAndStackFoundations Layer 3, completed-support section / §3.9 | Package addition | Yes | Full finite-rank statement; next id on main, collision C01. |
| 0.13 | JacobianChallenge §B.2 | README line 275 | Yes | Residue normalization and Serre trace, including imperfect fields. |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | PR 8864, §1.2 | Yes on native site | Points, strict-local stalks, functoriality; R03 for transport. |
| 1.1 | CrystalsAndSyntomicWindowsPartII §§1.2(a),(b),(e), Laurent examples | Design §1.2 | Yes | Roots, Euler derivation and passage to strict local rings. |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §§1.1(e),(f) | Design, lines 330–349 | Yes | Pockets and compact complexes. |
| 1.1 | AbelianDualityOnTori §§1.1,1.2(b),1.5(b),2.8(c) | No numbered README available | Not resolved | R01. |
| 1.1 | AbelianDualityAndLifting §1.1(a) | Design, line 130 | Yes | Separated finite-type commutative groups. |
| 1.1 | NeronModelsAndHeights §1.1(a) | Design, line 131 | Yes | Torus ends. |
| 1.2 | SchemeAndStackFoundations §§2.6,2.10 | Main, lines 4982,5390 | Yes | Affine vanishing and quasi-coherent topology comparison. |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | PR 7685, §2.27, line 6896 | Yes | Cohomology and strict functoriality, also the iterated-cokernel resolution. |
| 1.2 | CrystalsAndSyntomicWindowsPartII §§2.4,2.7 | Design, §2.4 line 519; §2.7 | Yes | Cartier theorem and étale exactness, with the stated smooth/strictly-henselian hypotheses. |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e) | Design §1.1 | Yes | Compact complex of pocket. |
| 1.2 | AbelianDualityOnTori §§2.6(a),2.7(c),2.8(b),(c),(d),3.10(d) | No numbered README available | Not resolved | R01. |
| 1.3 | SchemeAndStackFoundations §2.16 | Main, line 5694 | Yes | Smooth curve over algebraically closed field; native cohomology. |
| 1.3 | CrystalsAndSyntomicWindows §1.1(f)(ii) | Design §1.1 | Yes | Surjectivity of `x−x^p` on the algebraic closure. |
| 1.3 | CrystalsAndSyntomicWindowsPartII §2.4 | Design, line 519 | Yes | Logarithmic Cartier sequence. |
| 1.3 | AbelianDualityOnTori §3.11(b) | No numbered README available | Not resolved | R01, and R03 for the filed bridge. |
| 2.4 | CrystalsAndSyntomicWindows §§2.3(h),(i),3.4 | Design, lines 720,907 | Yes, conditionally as used | `pc`, lift of Verschiebung, AS exactness; §3.4 takes the degree input. |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§1.1(e),2.4,2.8,3.5(c),(e) | Design; §2.8 line 646, §3.5 line 725 | Yes | dlog, Cross, Cartier, pulse and RV. |
| 2.4 | AbelianDualityAndLifting §§1.1(b),(g),3.5(a),(c),3.6(a) | Design, lines 130,595,668 | Yes | Duality/tangents, Frobenius/Verschiebung and biextensions. |
| 2.4 | AbelianDualityAndLiftingPartII §§1.2(b),(c) | Design §1.2 | Yes | Vector extensions and universality with exact points. |
| 2.5 | CrystalsAndSyntomicWindows §2.3(h) | Design §2.3 | Yes | Vector-part formula for `pc`. |
| 2.5 | CrystalsAndSyntomicWindowsPartII §§1.2(a),2.4,3.5(c) | Design | Yes | Root semilinearity, coordinate Cartier and pulse formulas. |
| 2.5 | AbelianDualityOnTori §2.6(a) | No numbered README available | Not resolved | R01; factorisation of characters. |
| 2.6 | CrystalsAndSyntomicWindowsPartII §§1.2(b),3.5(c) | Design | Yes | Euler derivation and pulse identities. |
| 2.6 | AbelianDualityAndLifting §§3.5,3.6(a),(b) | Design, lines 595,668 | Yes | Frobenius and coordinate bend. |
| 3.7 | AbelianDualityOnTori §§1.1,2.8(b),3.10(c) | No numbered README available | Not resolved | R01; fibre convention, boundaries and cap. |
| 3.7 | AbelianDualityAndLifting §3.6(d) | Design §3.6 | Yes | Row extensions at a point. |
| 3.8 | AbelianDualityOnTori §§2.6(a),(c),2.8(b),(d),3.10(c),(e) | No numbered README available | Not resolved | R01; characters, locks, exact sequences, cap and watches. |
| 3.9 | AbelianDualityOnTori §§1.1(c),(d),1.3(c),1.4(b),1.5(b),2.6(b),(d),2.8(e),3.9(b)–(e),3.10(c),(e),3.11(c),(d),3.12(c) | No numbered README available | Not resolved | R01; these include the actual trace and assembly contracts. |
| 3.9 | AbelianDualityAndLifting §§1.1(b),2.3,2.4,3.5(a),(b),(c),3.6(c),(e) | Design | Yes as named inputs | Conditional class form retained. |
| 3.9 | AbelianDualityAndLiftingPartII §1.2(e) | Design, line 283 | Yes | PID existence by the native universal vector extension. |
| 3.9 | CrystalsAndSyntomicWindows §3.4 | Design, line 907 | Yes, with degree input | AS. |
| 3.9 | CrystalsAndSyntomicWindowsPartII §§2.4,3.5(d),(e) | Design | Yes | Cartier, pulse and RV. |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion above the non-torsion locus | PR 8864, §2.28, line 6774 | Yes | Noetherian underlying space and dimension bound; covers RE on these curves. |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | README line 284 | Yes | Universal constancy of functions for abelian schemes. |
| 3.12 | AbelianDualityOnTori §§2.6(d),2.8(e),3.10(c),3.11(e),3.12(d); route §2.14 and §1.3(d) | No numbered README available | Not resolved | R01. |
| 3.12 | AbelianDualityAndLifting §§2.4,3.5(b),(c), route (b′),(c′) | Design, lines 460,595–643 | Yes | Native duality and degree/adjunction routes discharge the classes used here. |
| 3.12 | AbelianDualityAndLiftingPartII §1.2(e) | Design, line 283 | Yes | No class argument in the native UV route. |
| 3.12 | CrystalsAndSyntomicWindows §3.4 | Design, line 907 | Yes with the degree theorem | Its older R₀ route description does not negate the subsequently available native degree route. |
| 3.12 | CrystalsAndSyntomicWindowsPartII §§2.4,2.8,3.5(d) | Design | Yes | Cartier theorem, Cross for smooth groups and pulse theorem. |
| addition 3.9 | SchemeAndStackFoundations §§2.6,2.10,3.1 | Main, lines 4982,5390,6818 | Yes | Vanishing/comparison and affineness of the open curve. |
| addition 3.9 | JacobianChallenge §B.2 | README line 275 | Yes | Residue trace and proper-curve Serre duality, used before taking the inverse limit. |

The remaining exact-contract clauses about frames and end classes, including CrystalsAndSyntomicWindowsPartVI §1.1(i), were read at lines 363–371 of its design; they fit the signs above. No cycle was found among the available section statements. No cited banned supplier occurs. The unlisted Part I remains a manual dependency failure despite the mechanical output.

Dependency check output:

```text
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 743980a2856c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Overlap.** The three §3.9 sections inspected in C01 do not supply completed-support duality. No open head drops a cited id or changes this roadmap, and no second copy on main was found. Object searches across main and open heads found no completed-support residue-duality or two-end full-dual target. The broader neighboring scopes were read: PR 8864, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and Scope, lines 917 onward; PR 8589, PartII Scope, line 711; PR 7685, RankGapsOnThickCrosses Scope, line 1647; PR 7710, its PartII Scope, line 2096; PR 8224, TwistedBundlesAndHermitianPencilsPartIV Scope, line 1805 (line positions here include the displayed roadmap header). The “looms” in the rank-gap roadmap concern twisted sheaves and jets, not this boundary duality construction.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencilsPartIV; shared sheaves of group points belong to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, Godement cochains to SchemeAndStackFoundations §2.27 added by RankGapsOnThickCrosses, quasi-coherent curve theory to SchemeAndStackFoundations, and residue/Serre trace to JacobianChallenge §B.2. None of the five owns the two-end residue-duality theorem or this completed-support addition. The other two closest-roadmap lists contain no entries.

**Lean acceptance test.** Ran the prescribed `lake env lean` on the package file from the pinned content checkout: exit 0, exactly six warnings that declarations use `sorry`, at lines 76, 82, 88, 95, 114 and 121. No Tau Ceti object file needed rebuilding. All imports exist. Checked `#check @name` for all ten declarations in a separate copy: all seven declarations in the ring section have the expected `CommRing R`, and all prime declarations retain `Fact p.Prime`; no section binder was lost and no statement was changed.

The one-tactic probe tried `simp`, `rfl` and `infer_instance` on each of the six sorried targets in a separate copy. None closed. Reading the pinned near-matches found no single library lemma proving any of them: in particular the local lattice pairing is not the two-end full dual, and general transpose lemmas do not prove the image calculation. None is a boundary case or a restatement of its definition. There is no padding correction.

The four opening headlines are: residue duality and Cartier transposition; the residue character/vector-group duality; the test at p; and calibrated abelian duality with high-degree vanishing. The first is represented by all six theorem targets. The other three are named individually in the module docstring, with the unavailable compact-cohomology, trace, biextension and extension carriers. These are substantial missing constructions, so an artificial structure with arbitrary Prop fields would not repair their absence. No additional statable headline was found.

Downstream use: full residue duality, 5 clauses: arbitrary commutative coefficients → 0.11 and native Laurent carriers; both ends and sign → `torusEnds` and 0.11; surjectivity/kernel → the first four Lean theorems; Cartier transposition → fifth Lean theorem; image criterion → sixth Lean theorem.

Downstream use: test at p, 6 clauses: rich trace and cap → Part I §§3.10(c),(d), unresolved R01; dual pair and Frobenius/Verschiebung → AbelianDualityAndLifting §§1.1,3.5; universal extension and pulse → AbelianDualityAndLiftingPartII §1.2(e), CrystalsAndSyntomicWindowsPartII §3.5(d); vector exact sequences/transposition → 2.4–2.5; F/V watches and their signs → 3.7–3.8; composite lock/high injectivity → 3.9 and Part I §3.10(e), unresolved R01.

Downstream use: calibrated duality, 6 clauses: good frame and calibrated trace → Part I §§1.1,3.11(e), unresolved R01; projective dual pair and finitely generated rational points → 3.9's explicit hypotheses and OAI26lib `Spec.lean` `Duality`; p-test → 3.12(a); tests away from p and all-prime Splits assembly → Part I §§3.12(d),2.6(d), unresolved R01; torsion plus high injectivity → SchemeAndStackFoundations §2.28 and Part I §2.8(e), partly unresolved R01; compatibility with the filed trace and extension pairing → Part I §3.10(c) and the missing comparison, R03.

**Filed text.** Compared all ten numbered sections of the filed text, board issue 45409, including the addition inside §2 and the standing notation/statuses. The following table separates retained clauses from the site-wide departure; merely changing an id to its current owner's id is not counted as a departure.

| filed section, board issue 45409 | package location | result |
|---|---|---|
| §1, local laws | 1.1 | Definitions, specialization and exactness clauses reworded; collection-site form replaced, R03. |
| §2, scalars, character, vectors and addition | 0.11, 0.13, 1.2; supplier addition 3.9 | Coefficient facts and general addition carried; R02 for the altered route, R03 for QC and the site bridge. |
| §3, geometric Brauer group | 1.3 | Vanishing carried as citation of SchemeAndStackFoundations §2.16; filed bridge omitted, R03. |
| §4, two sequences | 2.4 | Conditional statements retained, stronger native Cross theorem added; site convention R03. |
| §5, transposition | 2.5 | Local identity and conditional transposition/detection retained; site convention R03. |
| §6, extension data | 2.6 | Shift, axes, Frobenius and whistle formulas retained. |
| §7, loom | 3.7 | Grid, unwind, shuttle and signed boundary formula retained; site convention R03. |
| §8, cotype and watches | 3.8 | Conditional claims, signs and asymmetric hypotheses retained; site convention R03. |
| §9, fourteen-class duality | 3.9 | Fourteen-class statement, goodness and finite-generation conditions retained, but the collection-site headline replaced, R03. |
| §10, literature comparison | 3.10 | Locators retained, but the degree-one kernel, completion, explicit shift and Tate-module clauses are not fully carried: R04. |

The end goal in the filed “Why it matters” is present in the opening Summary: the function-field BSD rank and leading coefficient formula and finiteness of Ш, through the named downstream programme. No downgrade of the recorded conditional formal status was found apart from the change of object in R03. R02 is also a departure from the filed route's explicit use of make, not a new demand on the formal source.

Filed text: 10 sections compared; departures: R02, R03, R04.

## Beyond the filed text

The package adds the arbitrary-commutative-ring residue theorem in 0.11, its six pinned Lean signatures, the explicit projective-line reading in 0.13, the native class-free assembly in 3.12, stronger native Cross inputs, and computed sign/degeneracy Checks. The general affine-curve addition itself was filed in §2; giving it its own supplier unit is not an added mathematical claim. The additional native assembly is checked above rather than treated as a result of the OAI source in that form.

## Not verifiable

- Part I's numbered contracts cannot be verified in the provided current snapshots; R01 records the exact missing inputs. The native to collection comparison needed for the filed statement is not provided; R03.
- The OAI formal development was read as source text, including the private comparison lemma and the fourteen-term assembly. It was not built, and its full transitive proof dependencies were not independently rechecked. The package's own Lean file was built as described above.
- Suz20 was read in the expressly cited arXiv v4, including every listed locator. The manifest itself says that the published Nagoya numbering was not checked; this review likewise does not certify that different version. No unavailable text is needed for the cited v4 locators, and no unresolved source request remains.

Automatic checks set aside as false positives: the claims that this package's SchemeAndStackFoundations §3.9 is supplied by revisions 8224, 8268 or 8864 are false—their titles and statements differ, as C01 shows. The six family-roadmap absence leads other than Part I resolve to the actual board design READMEs read above. `D.ink` at README line 784 denotes the already described units written additively in a row extension, not an asserted pinned declaration.

**Wording and arrangement.** Compared 23 passages with five sources: the 13 sampled targets, additional definition/route passages in 0.11, 1.1, 1.2, 2.6 and 3.8, the supplier's trace route and the Lean module description. The lexical comparison of the OAI passages found no shared prose run beyond short mathematical phrases; its longest token run was the twelve-token list of class identifiers, whose names are necessarily preserved. The full-dual Lean statements do not reproduce the names and binders of the source's private `diff` lemmas. Tate's residue and dualizing-sheaf statements, Milne's finite-flat sequences, Suzuki's derived comparisons and the manuscript's good-reduction discussion are expressed independently.

Counting locator-bearing attribution groups in the README before its bibliography gives 21 groups: 10 OAI26lib, 6 MilneADT, 2 Tate, 2 Suz20 and 1 OAI26TCD; repeated attributions count again. OAI26lib has no book-style contents page: its module headings and import structure were inspected as its arrangement. Layer 0 isolates the coefficient theorem and the general curve interface, Layer 1 constructs the sheaf laws and character, Layer 2 establishes the two exact sequences, and Layer 3 performs boundary duality and assembly. Dependencies 2.5→1.2/2.4, 3.7→2.4/2.6, 3.8→2.5/3.7 and 3.9→1.3/3.8 force this order. This is not a run of chapters imported from Milne, Suzuki or Tate, and no table, figure or list of exercises is reused.

Source independence: 23 passages compared with 5 sources; no copied prose identified; largest share OAI26lib, 10 of 21 locator-bearing citation groups; contents/module arrangement compared with OAI26lib: dependency-driven, with an independent coefficient and completed-support layer.

Research link: The residue character and characteristic-p boundary calculations feed the function-field BSD duality assembly in OpenAI (2026), `CSD/Duality.lean` and ASM. The README and OAI26TCD §13.2.1 relate this goal to Milne's arithmetic duality and Suzuki's curve-cohomology duality; the completed-support addition uses Tate's 1968 residue trace.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's unrefereed laws, pockets and torus-duality assembly. The field is algebraic geometry and arithmetic duality; Tate's residue theory is in Annales scientifiques de l'École normale supérieure, series 4, volume 1 (1968), verified in the article. The native extension uses that theory and pinned Laurent/cohomology APIs.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "78f5aa0b6a6d44a381ddefa95c79aa843f60c34e", "job": "REV-PKG-AbelianDualityOnToriPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
