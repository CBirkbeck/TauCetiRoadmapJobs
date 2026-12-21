<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7927433415 -->
Review (codex) of ad84bdb

Verdict: needs_changes

**Source independence:** 20 passages compared (the fifteen sampled targets and five additional passages in §§3.5,4.5,6.3,10.6,10.7), using twelve source keys and the supplier texts for the three supplier-based sampled targets; no copied prose or reused table was established. Before References, OAI26TCD has the largest share, 26 of 104 source-key occurrences. Its contents were read: the roadmap's classical Layers 1–5, planar input, rank obstruction, geometric construction, assembly and statement-file layer do not map one-to-one onto its sections. The rank-obstruction → construction → assembly order is forced by the Needs lines, not merely borrowed from its contents.

**Research link:** The targets concern divisor Tate and function-field BSD, connected in Tate (1966), Milne (1986), Geisser (2021) and Geisser–Suzuki (2020); the crystalline variational route uses Morrow (2019). This is supported by the opened source statements and the README's stated assembly, rather than inferred from the roadmap's name.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. Tate's Séminaire Bourbaki account (1966) and Milne's American Journal of Mathematics 108 (1986), verified in the sources, supply the classical context; native schemes, cohomology and abelian varieties connect the lowest layers to the pins.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The volume formula requires the invariant differential to be nonvanishing throughout U.

   The definition in §5.3, `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, lines 885–902, permits any nonzero invariant top form and then asserts independence of that form. This makes both the asserted independence and the displayed volume formula false. GS20, §2, printed p. 5 (lines 188–201), requires the form to trivialize the determinant of invariant differentials on U; Proposition 4.2 explicitly retains that choice of U and form. That condition is missing here.

   Take a constant elliptic curve E₀ over 𝔽_q, K = 𝔽_q(t), B = ℙ¹, U = 𝔸¹, and a constant differential ω₀. Write N = #E₀(𝔽_q). The Lie quotient has measure q⁻¹, and E₀(K_∞) has measure N/q, giving volume N. Replacing ω₀ by tω₀ multiplies the numerator by |t|_∞ = q; the adelic denominator is unchanged, since |t|₀|t|_∞ = 1. Thus the volume becomes qN, whereas the claimed expression remains q·P(q⁻¹) = N. For q = 2 and trace 1 these are 4 and 2. Require ω to generate the determinant line on U, shrinking U when necessary, and assert independence among those forms. With U = 𝔾_m both ω₀ and tω₀ satisfy the condition: the two omitted-place factors cancel, and both volumes are N²/q. The final all-place BSD statement needs no restriction.

2. **F02** (P2) The two supplier additions are described but have not been added as supplier units.

   The proofs of §§5.2 and 10.2 still depend on sections that the suppliers do not contain. The full proposed statements now appear in the contracts, at README lines 1800–1818 and 1882–1903, and in the plan, but the package contains neither `additions.json` nor the two corresponding units under `additions/`. On main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md:6669` opens its last Layer 2 section, §2.25; `TauCetiRoadmap/JacobianChallenge/README.md:1040` opens the last Layer E section, §E.7. Neither contains the advertised new section. The broad Layer 2 and Layer E references on the Needs lines at 1329–1330 and 874–875 do not supply these results.

   Re-raised: F04. The repair report treats the unit files as outside the design lane. That reason does not satisfy the requirement that a supplier addition be part of this change, with no outstanding supplier gap. Materialize the two already written statements as the prescribed addition records and units, and cite their exact section ids on the Needs lines. This requires no new mathematical plan. Coordinate the §2.26 numbering as in C01.

3. **F03** (P2) The filed consequence about every root-of-unity eigenspace is absent.

   The filed text §14(c), board issue 40539, includes semisimplicity at roots of unity. Section 2.1, line 249, addresses only the generalized 1-eigenspace, and §2.4 addresses the crystalline eigenvalue q. Neither the README nor the plan carries the other roots-of-unity consequence. OAI26TCD, Corollary 14.1, printed p. 74, and its finite-extension argument on pp. 75–76 (lines 3679–3687 and 3741–3744) supply it.

   Add the consequence, under the same SurfaceTate(p) hypothesis: for every smooth projective geometrically connected variety over a finite field and every ℓ distinct from p, Frobenius on the twisted degree-two cohomology is semisimple on every generalized eigenspace belonging to a root of unity. Cite §3.3 after finite extension and §2.1. This is genuinely more than the presently stated eigenvalue-1 clause: a nonsplit smooth quadric has Frobenius swapping its two geometric rulings, with eigenvalues 1 and −1; after the quadratic extension its square is the identity. In characteristic-zero coefficients, the derivative of T^m at a root ζ is mζ^(m−1) ≠ 0, so a nontrivial Jordan block cannot disappear on passing to the m-th power. Keep the existing eigenvalue-1 target too.

4. **F04** (P2) The generic price and covering construction in §6.3 already has an earlier owner.

   Section 6.3, lines 1007–1032, defines packets, asymptotic covering, and the five price laws without citing the roadmap that owns those objects. Open pull request 6991, `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md:775–790`, §8.4, defines the same packets, dual tests, asymptotic order and price laws for arbitrary fields and sets of sites. Its scope also assigns dual-test prices to that roadmap. It is an earlier supplier in the permitted order.

   The characteristic-p formulation here is a specialization, not a separate generic construction: all entries are short, and in a finite-dimensional coefficient space the annihilator test is exactly membership in the span. For Q = {e₁} in 𝔽₂², e₁ passes both tests and e₂ fails both, witnessed by the functional e₂*. The extra m = 0 case here is automatic: if z is a restriction of s, the single packet (1,z) represents every power using one word, and 1 ≤ 2^(εn). Cite ArithmeticTensorPricesPartII §8.4 for the generic objects and laws, retain this specialization and its equivalence proof, and retain the precise characteristic-p Euclidean-wire existence input (P_L). Do not identify it with geometric prices or infer its existence from the characteristic-zero theorem of that supplier.

5. **F05** (P2) The adic and Kummer packages omit the compatibility laws that determine their pullbacks.

   Section 10.1, lines 1293–1302, allows a module that is an inverse limit together with linear maps called pullbacks, but does not require the projections to commute with those maps. It also does not specify that the Kummer coefficient maps induce the ordinary pullback of units. These are clauses of the filed text §1(d)–(e), board issue 40539, and of OAI26CC, `TateDivisorsSurface.lean`, fields `Adic.smul`, `Adic.pullZ_proj`, `Kummer.canonical` and `Kummer.picIso_cl` (lines 185–195 and 266–275). Consequently the package definition is weaker than the filed one, and does not justify the pullback-compatible uniqueness claimed in §10.2(a).

   State the projection/scalar and projection/pullback equations, fix the coefficient maps by pullback of units, and identify the Picard isomorphism with the extension class attached to the line's gluing cocycle. Calling a map linear does not fix it: on H²(ℙ¹, ℤ_ℓ(1)) = ℤ_ℓ, the zero map and identity send 1 to 0 and 1 respectively and are both linear. The omitted projection equation rejects the former for the identity morphism with canonical coefficients. Likewise canonical unit pullback sends an ℓ²-th root ζ to ζ, rather than to 1. The transition relation already appears explicitly in the Check of §10.2; it need not be rediscovered or replaced.

**Summary.** Four of the five previous findings are repaired; the supplier-addition finding is only partly repaired. Five P2 findings remain: a missing normalization hypothesis in the volume formula, unmaterialized supplier additions, two omissions from the filed specification, and duplicated ownership of dual-test prices. There is one small correction and no format notes.

## C01 — Three additions compete for SchemeAndStackFoundations §2.26.

The universe-comparison addition uses the next free id on main. Open pull request 7673 adds a different §2.26, the ℓ-adic Kummer sequence, at `TauCetiRoadmap/SchemeAndStackFoundations/README.md:6696`; open pull request 7685 adds integral-morphism étale direct images under that id at line 6854 of its head. Those sections do not supply the universe comparison. The second and subsequent changes to merge must renumber their additions and their citations. No existing section should be renumbered, and this roadmap should not acquire a dependency on either unrelated addition merely because the number matches.

## Previous findings and the repaired passages

The earlier findings were checked individually before reviewing the changed material. The repair report calls them F01–F05; its references to R01–R05 concern the earlier report's table, not this report's numbering.

| Earlier finding | Status | Repaired passage and verification |
|---|---|---|
| F01, disconnected pencil centre | Repaired | §3.5(c) writes “L″ = π^*M + Σ_i a_i·O(E_i)”, with one E_i for each component Z_i. The four-point conic intersection has Picard rank 5, not 2; the individual restriction coefficients are 1/4. |
| F02, formal BSD inputs | Repaired | §10.8 says “given `(P_L)` … (R) … §10.7 (a) and (b)”; §§6.3, 10.6 and 10.7 now define those inputs. The formal theorem is kept separately from §§5.4 and 10.5. |
| F03, function-field package clauses | Repaired | §10.4 now states the Family0 and Dual quantifiers and “den ≠ 0”, with a right half-plane on which “L(s) ≠ 0”, convergence, every-model height limits, and volume and restriction data. The model remains proper without silently adding flatness. The same omission pattern elsewhere is R05. |
| F04, supplier additions | Partly repaired | The contracts now say “Addition §2.26, Universe invariance of sheaf cohomology” and “Addition §E.8, Abelian varieties in Jacobians of curves”, followed by statements and routes. They have not become addition units: R02. |
| F05, ample versus very ample | Repaired | §3.5(b) again says “ample”; §3.5(c) is the pencil case. The route chooses n prime to p with O(nY) very ample and uses the cyclic cover, norm and injectivity of pullback. A principal theta divisor with h⁰ = 1 no longer has to furnish a pencil in its own linear system. |

The changed portions were checked against their sources and suppliers, rather than accepted from the repair report. The coefficient, exceptional-component and missing-package-law patterns were also searched in the remaining text. No maintainer notes were supplied for this round.

## Verified sound

The design contains ten layers. Both the README and plan were read, including the proposed supplier statements and their prerequisites. The following tables record finite checks and source comparisons; they do not purport to prove the deep theorems or to independently certify the external Lean development.

### Adversarial computations

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §§1.1–1.2, twist and cycle class | ℙ¹/𝔽_q, its hyperplane; empty scheme | c₁(1) = 1 in ℤ_ℓ; twisted Frobenius = 1, untwisted = q; empty source and target = 0 | Conventions agree; the untwisted fixed-space variant fails. |
| §1.3, disconnected base change | ℙ¹ over 𝔽_(q²), regarded over 𝔽_q | Geometric H²(1) = ℤ_ℓ²; F(a,b) = (b,a); invariants = {(a,a)} ≅ ℤ_ℓ | Arithmetic and geometric Picard ranks are not conflated. |
| §1.4, dimension at most one | Closed points of degrees 2 and 3 on a curve; a point | deg(D₃ − D₂) = 1; trace(c₁(D₃ − D₂)) = 1; H² of the point = 0 | A degree-one divisor is enough; no rational point is inferred. |
| §2.1, pole order | ℙ² and ℙ¹ × ℙ¹ | P₂(T) = 1 − qT and (1 − qT)²; pole orders 1 and 2; Picard ranks 1 and 2 | Matches. |
| §§2.2–2.3, Artin–Tate normalization | ℙ² | Brauer group has order 1; discriminant 1; α = 0; normalized leading term = 1 = RHS | Matches, including the sign. |
| §2.4, duality and crystalline twist | Two disjoint geometric points; ℙ¹ | Degree-zero pairing matrix I₂ and trace (a,b) ↦ a+b; on the hyperplane F = pσ and F^f = q | Distinguishes trace from a projection and p-Frobenius from q-Frobenius. |
| §3.1, weak Lefschetz | A smooth quadric surface in ℙ³ | H² ranks 1 → 2; h ↦ (1,1) | Injective, not surjective in this degree. |
| §3.2, field extensions | ℙ¹ over 𝔽_p(t); purely inseparable degree p | Pic ⊗ ℚ_ℓ → H²(1) sends 1 to 1; push-pull multiplies by p, invertible in ℚ_ℓ | No separability or good-prime shortcut is introduced. |
| §3.3, divisor Tate | ℙ²/𝔽₂, ℓ = 3 | Integral map ℤ₃ → ℤ₃ and rational map ℚ₃ → ℚ₃ both send 1 to 1 | Characteristic 2 is included. |
| §3.4, reduction in dimension | ℙ³ and a surface | Cup with h sends h to h²; surface exponent is 0, giving identity | No negative exponent at the boundary. |
| §3.5(c), blow-up | Two conics over 𝔽₅ meeting at (±1,±1,1) | Four reduced centres; Picard rank 1+4=5; deg(E_i restricted to Y)=1, deg(O(Y) restricted to Y)=4 | Repaired F01 gives coefficient 1/4 for each component. |
| §3.5(b), ample route | Principal theta divisor; a double cover branched over a smooth conic in characteristic ≠2 | h⁰(Θ)=1, so dim|Θ|=0; pullback hyperplane on the quadric is (1,1); norm-pullback multiplies by 2 | The repaired cover route avoids requiring a pencil in |Θ|. |
| §4.1, points and duals | Zero abelian variety | A(K)=0, A^∨=0, Néron model is the base | Group, dual and model conventions agree. |
| §4.2, local restrictions | Zero abelian variety | H¹(K,0)=0; every local restriction has zero domain; Ш=0 | No nonzero group is manufactured by the intersection of kernels. |
| §4.3, local factors | Split multiplicative, nonsplit multiplicative, additive elliptic reduction | P_v(T)=1−T, 1+T, 1 respectively | Signs distinguish the two toric cases; not 1−q_v T. |
| §4.4, regulator convention | Rank 0; rank 1 with degree pairing b | det(empty)=1; natural-height determinant=(log q)b, degree determinant=b | Factor (log q)^r has the stated direction. |
| §§4.5, 5.4, constant BSD example | Constant elliptic curve over 𝔽₂(t), trace 1, base ℙ¹ | #E(𝔽₂)=2; rank=0; Ш has order 1; L(1)=1/2; q^χ/(#tors·#dual tors)=2/4 | Leading-value formula agrees. |
| §5.1, Brauer/Ш comparison | E₀ × ℙ¹ | Br=0, Ш=0, both orders 1 | Matches. |
| §5.2 and proposed §E.8 | An elliptic curve | Γ=A^∨, Jac(Γ)=A^∨, A→Pic⁰(A^∨) is biduality; kernel=0 | Correct rank-one case; actual supplier unit still required. |
| §5.3, volume | Constant elliptic curve, U=𝔸¹, ω₀ and tω₀ | vol=N and qN; alleged RHS=N for both; at q=2,N=2: 2 and 4 versus 2 | Fails: R01. With U=𝔾_m both give N²/q. |
| §6.1, spectral normalization | Binary wire between points distance a | F(w)=a log₂2=a; at a=0, F(w)=0 | Scaling convention agrees, including coincident sites. |
| §6.2, planar input | Unit square | V₁=2; side Φ=2^(1/2); diagonal Φ=2^(√2/2)≈1.633≤2 | Matches the supplier conversion. |
| §6.3, characteristic-p span | Q={e₁}⊂𝔽₂²; targets e₁,e₂ | Annihilators of Q pair 0 with e₁; e₂* pairs 1 with e₂; span membership is true,false | Same generic object as the earlier owner: R04. |
| §6.3, m=0 and zero price | z≤s; a unit-distance wire | Packet (1,z) gives one word at every n; 1≤2^(εn). Zero price gives 0 rather than required wire value 1 | m=0 does not distinguish the two definitions; wire law excludes the zero price. |
| §7.1, rank normalization | diag(π₅,π₆) and diag(π₈,π₈) on dimension 32, each π_j on dimension 16; tensor projectors | Extension errors total (8−5+8−6)/32=5/32; normalized tensor rank jk/256 for ranks j,k in dimension 16 | Normalizations agree. |
| §7.2, charge | ℤ/27 with subgroup {0,9,18} | Charged characters=24; charge 9 is not charged; identity map has normalized rank 1 | The proper-charge and rank-loss conditions are substantive. |
| §8.1, bands | μ₃ and charges 1,2 | Product charge 1+2=0 mod 3; S₃ is not an allowed commutative band | Nonabelian substitution is excluded. |
| §8.2, cross and infinitesimal data | k[x,y]/(x²,y²), N=xE₂₁+xyE₁₂ | N²=0; (I+N)⁻¹=I−N; xy restricts to 0 on both reduced branches | The cross retains information lost by its branches. |
| §8.3, root stacks and sources | A μ₃-gerbe and its weight-one line; trivial finite monodromy | L³≅O gives numerical c₁(L)=0; rank L=1; trivial rank-r representation gives O^r | Torsion numerical class is not rank zero. |
| §8.4, Frobenius charge | p=2, n=5 | 2⁻¹ mod 5=3; 3·2=1 mod 5; surface Frobenius multiplies rank by 4 | Inverse charge convention agrees. |
| §§8.5–9.1, rank-test constants | q=4,t=16,A=C=1 | d=2^56, R=4^26=2^52, qR=2^54≤d, s=2^8; error=2^−44≤t^−10=2^−40; R^10=2^520 | Bounds have compatible directions; logarithmic workspace growth versus st is sufficient eventually. |
| §10.1, packages | n=0; identity on ℙ¹ | μ_(ℓ⁰)=μ₁=0; on integral H², zero and identity maps send 1 to 0 and 1 | Boundary Check holds; omitted compatibility is R05. |
| §10.4, continuation and volume data | Zero abelian variety | Euler product=1; (num,den)=(1,1) gives 1, (0,1) gives 0 and fails; χ=0, regulator=1 | Repaired clauses exclude the wrong continuation. |
| §10.4, local variable | Any place v | t=q_v^(1−s) gives t/q_v=q_v^(−s) | Matches the Euler-factor variable. |
| §10.6, resolution inputs | Unit ideal; nodal curve away from its node | Blow-up of unit ideal is identity; exceptional support empty; normalization is an isomorphism on the smooth open | Supported condition has the intended boundary value. |
| §§10.7–10.8, formal BSD | Zero abelian variety | Ш=0, rank=0, regulator=1, L=1, order=0, leading coefficient=1 | Named-input theorem has a nonvacuous normalization. |
| Filed §14(c) | Nonsplit smooth quadric | F=[[0,1],[1,0]], eigenspace dimensions at 1 and −1 both 1, F²=I | Missing target R03, not a counterexample to its truth. |
| Proposed universe comparison | Small étale site of a separably closed point | H⁰(G)=G, H⁰(G↑)=G↑; Hⁱ=0 on both sides for i>0 | The stated comparison passes this universe-sensitive boundary case. |
| Proposed Jacobian embedding | Abelian surface, very ample curve Γ | Γ²≥10; genus=1+Γ²/2≥6; dim A=2<dim Jac(Γ) | The addition is a closed-immersion result, not an isomorphism claim. |

### Source sample and locators

All fifteen seeded targets were compared with the cited text or the supplier that supplies their statement. “Read” below means that the statement and relevant surrounding hypotheses were inspected, not that a cited proof was independently formalized. KT03 remains uncertified by the operator's prior disposition; GAB83 remains waived. Neither was requested again. No additional author-marked unverified locator requiring a new source request was found.

| Target | Text opened | Outcome |
|---|---|---|
| 1.4 | FunctionFieldArithmetic §0.2; EtaleCohomologyFoundations §0.11 | Degree-one divisor and curve trace suffice; no rational point hypothesis is silently added. |
| 2.1 | MIL86 Proposition 0.3, p. 300, and Remark 8.5, p. 347; MOR19 Proposition 4.1; TAT66 Theorem 5.2, p. 436; MIL75 Theorem 4.1, p. 525 | Generalized eigenvalue, pole and Picard-rank distinctions agree. The older characteristic restriction is not presented as the all-characteristic proof. Some scanned formulas have incomplete OCR; see Not verifiable. |
| 2.4 | MIL86 Corollary 1.12, p. 309, Theorem 1.14 and Proposition 1.15, p. 310; MIL88 §8, p. 100; MOR19 Proposition 4.1 | The later correction to the off-slope argument is relevant and recorded. |
| 3.2 | AMB18 §§1.2.2–1.2.3, pp. 1–2; KAH23 Theorem 1 and Proposition 3, pp. 7–8 of the cited preprint | Finite-generation and extension hypotheses agree; published renumbering is not assumed. |
| 3.3 | GEI21 Corollary 5.4, pp. 21–22; OAI26TCD Corollary 14.1, pp. 74–76 | Reduction and divisor consequences supported; extra filed root-of-unity clause is R03. |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a; JacobianChallenge §§E.3–E.4; NeronModelsAndSemistableAbelianVarieties §§1.1,1.9 | Points, dual and Néron mapping-property interfaces resolve. |
| 5.3 | GS20 §2, pp. 5–6; Proposition 3.2, pp. 6–7; Propositions 4.1–4.4, pp. 8–10; Corollary 4.5, p. 11 | R01 is the omitted condition on the differential. KT03 itself was not read. |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15 | Nonnegative scaling, including scale zero, agrees. |
| 6.2 | ArithmeticTensorPrices §§8.5,9.2,9.3 | Geometric price to planar spectral input is supplied there. |
| 8.2 | OAI26TCD Definitions 3.5–3.6, pp. 19–20 | Cross, frames and letters retain their nilpotent structure. |
| 8.3 | OAI26TCD Definitions 3.7–3.10, pp. 20–21 | Root stacks, étale monodromy and source-bundle constructions agree at the stated hypotheses. |
| 8.5 | OAI26TCD Theorem 5.1, p. 25 | Constants and simultaneous-rank-test conclusion match. |
| 9.1 | OAI26TCD §12.4, p. 61 | The planar input and three named joints are preserved. |
| 10.1 | OAI26CC, TateDivisorsSurface.lean, Lines.Picard, Et.InverseImage, Et.Adic and Et.Kummer | Source fields were read, including lines 82–149, 173–195 and 254–279; R05 records missing defining laws. |
| 10.4 | OAI26CC, FunctionFieldBSD.lean, Family0, Dual, Model, NT, Continuation, VolumeData and Restrictions | Quantifiers and nonvanishing conditions now agree; source ranges 244–310, 490–557, 659–670 and 686–719. |

Additional repaired passages were compared with MOR19 Corollary 1.5, pp. 8–9; OAI26lib Schanuel/TensorPrice/Basic.lean and FunctionFieldBSD/SpectralPrices/Spec.lean; Resolution/Statement.lean and FunctionFieldBSD/Resolution/Spec.lean; FunctionFieldBSD/LFunctions/KatoTrihan.lean and TateShafarevich/Spec.lean. These checks verify the *forms of the named inputs*. They do not turn those inputs into hypotheses-free theorems in the pinned libraries.

### Ownership, pins and supplier resolution

The board package index was read before absence claims. The closest roadmaps' scope and ownership sections were read at main or at the supplied open heads. There is no confirmed second copy of this roadmap on main, no dropped-id finding, and no competing revision of this roadmap requiring a rebase. The §2.26 collisions are C01, not evidence that either other addition supplies this comparison.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, LefschetzPencilsAndVanishingCycles, ArithmeticTensorPrices and MordellLawrenceVenkateshPartII. Placed tensors and wires belong to SpectralPointsOfPlacedTensors; geometric prices and their spectral conversion to ArithmeticTensorPrices; generic dual-test prices to ArithmeticTensorPricesPartII (R04); Lefschetz pencils to LefschetzPencilsAndVanishingCycles. The pointed gerbe/rank-test assembly here is distinct from the integral block-approximation tests of RankTestsAndBlockApproximation and the twisted-bundle route of TwistedBundlesAndHermitianPencils. PlanarPricesInPositiveCharacteristic owns planar existence, not this surface assembly. No additional common owned object was established with MordellLawrenceVenkateshPartII.

The object searches used the roadmap service for main and open work, and the pinned files for library declarations. In particular, existing general Tate-predicate and fibred-surface comparisons in MotivesAndAlgebraicCycles §7.2 are imported; the present all-abelian-varieties assembly and explicit formula are not a second plan of that section. The pin contains the following actual carriers; their existence does not supply the proposed comparison theorems.

| Pinned declaration or object | File and line opened | What it supplies, and its limit |
|---|---|---|
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext from the constant lifted integer sheaf; does not itself compare different coefficient universes. |
| AlgebraicGeometry.Scheme.smallEtaleTopology | Mathlib/AlgebraicGeometry/Sites/Etale.lean:51 | The induced small étale topology. |
| CategoryTheory.sheafCompose | Mathlib/CategoryTheory/Sites/Whiskering.lean:53 | Composition of sheaves with an appropriate functor. |
| CategoryTheory.IsGrothendieckAbelian | Mathlib/CategoryTheory/Abelian/GrothendieckCategory/Basic.lean:71 | The categorical condition used by the proposed comparison. |
| AddCommGrpCat.uliftFunctor | Mathlib/Algebra/Category/Grp/Basic.lean:491 | Additive counterpart of the universe-lifting functor. |
| Tate–Shafarevich kernel construction | Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean:72 | Intersection of restriction kernels for a topological representation and field family; not the missing abelian-variety coefficient construction. |
| ord | Mathlib/AlgebraicGeometry/OrderOfVanishing/Basic.lean:55 | Its junk values include zero at the zero function or wrong codimension; the roadmap uses nonzero elements at actual places. |
| meromorphicOrderAt | Mathlib/Analysis/Meromorphic/Order.lean:50 | Meromorphic order; the continuation clauses cannot be dropped. |
| Additive Haar measure | Mathlib/MeasureTheory/Measure/Haar/Basic.lean:516 | Haar normalization via a positive compact set, not the global adelic normalization of §5.3. |
| SkeletonInvertibleSheaf | TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50 | Native line-bundle classes. |
| Abelian variety | TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:78 | Proper, geometrically integral group scheme data; not an arbitrary proper group scheme. |
| Ideal-sheaf blow-up | TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:125 | Relative Proj construction and its structure morphism. |
| IsFunctionField | TauCeti/FieldTheory/FunctionField/Basic.lean:52 | Finite over a transcendental rational subfield; does not alone say the finite field is the full constant field. |
| Place and degree | TauCeti/FieldTheory/FunctionField/Place/Basic.lean:123, :723 | Native places and their degrees. |
| CoordTensor and restrictLE | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99, :251 | Coordinate tensors and restriction; not planar price existence. |
| Asymptotic spectrum | TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32 | Multiplicative, additive, normalized monotone spectrum. |
| Finite-field Brauer triviality | TauCeti/Algebra/BrauerGroup/Trivial.lean:242 | Triviality over the finite field, not arbitrary surfaces over it. |

The changed sections' cross-roadmap citations and the proposed additions' prerequisites resolve as follows. A “yes” records the cited statement's availability and compatible hypotheses; it does not certify every step of the consumer's proof.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes | yes | Gysin/projection and push-pull, README:511. |
| 3.5 | CrystallineCohomology §CR.3.2 | yes | yes | Base change, README:2776. |
| 3.5 | CrystallineCohomology §CR.3.3 | yes | yes | Chern classes, README:2918. |
| 3.5 | CrystallineCohomology §CR.3.4 | yes | yes | Frobenius compatibility, README:3132. |
| 3.5 | EtaleCohomologyFoundations §F.7 | yes | yes | Weak Lefschetz, README:2075. |
| 3.5 | SchemeAndStackFoundations §0.12 | yes | yes | Ample line bundles, README:1292. |
| 3.5 | SchemeAndStackFoundations §0.14 | yes | yes | Associated projective constructions, README:1445. |
| 3.5 | SchemeAndStackFoundations §0.15 | yes | yes | Very ample embeddings, README:1492. |
| 3.5 | SchemeAndStackFoundations §3.5 | yes | yes | Norms, README:7078. |
| 3.5 | SchemeAndStackFoundations §4.13 | yes | yes | Bertini over an infinite field, README:8027. |
| 3.5 | SchemeAndStackFoundations §4.19 | yes | yes | Alterations, README:8813. |
| 3.5 | SchemeAndStackFoundations §5.1 | yes | yes | Divisor-class framework, README:9154. |
| 3.5 | SchemeAndStackFoundations §5.7 | yes | yes | Blow-up summands, README:9668. |
| 5.2 | JacobianChallenge §E.3 | yes | yes | Dual and Poincaré bundle, README:955. |
| 5.2 | JacobianChallenge Layer E, proposed §E.8 | no unit | no available contract | Full proposal here; R02. |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | Images, including imperfect fields, README:2782. |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Complete reducibility, README:2835. |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes | yes | Placement at the supplied open head. |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes | yes | Tensor operations at that head. |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | Grouping/restriction at that head; price ownership still R04. |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer cycle class, README:1832. |
| 10.2 | SchemeAndStackFoundations §2.1 | yes | yes | Sheaf cohomology and pullback, README:4650. |
| 10.2 | SchemeAndStackFoundations Layer 2, proposed §2.26 | no unit | no available contract | Neither colliding open addition states this comparison; R02. |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes | yes | Mapping property, README:156. |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | Special fibres/components, README:663. |
| 10.6 | SchemeAndStackFoundations §4.13 | yes | yes | Normalization/regular curves, README:8027. |
| 10.6 | StableReduction §4.1 | yes | yes | Blow-up projectivity, README:813. |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | Global Néron models over Dedekind bases, README:416. |
| proposed 2.26 | SchemeAndStackFoundations §2.1 | yes | yes | Cohomology. |
| proposed 2.26 | SchemeAndStackFoundations §2.2 | yes | yes | Čech-to-cohomology machinery, README:4740. |
| proposed 2.26 | SchemeAndStackFoundations §2.5 | yes | yes | Sheafification/site machinery, README:4827. |
| proposed E.8 | JacobianChallenge §D.8 | yes | yes | Jacobian, README:816. |
| proposed E.8 | JacobianChallenge §E.1 | yes | yes | Theorem of the square, README:902. |
| proposed E.8 | JacobianChallenge §E.2 | yes | yes | Projectivity, README:935. |
| proposed E.8 | JacobianChallenge §E.3 | yes | yes | Dual abelian variety, README:955. |
| proposed E.8 | JacobianChallenge §E.4 | yes | yes | Biduality, README:976. |
| proposed E.8 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing, README:4948. |
| proposed E.8 | SchemeAndStackFoundations §2.20 | yes | yes | Serre duality, README:6140. |
| proposed E.8 | SchemeAndStackFoundations §4.13 | yes | yes | Bertini over infinite fields, README:8027. |

Other supplier sections opened include MotivesAndAlgebraicCycles §§0.4,2.2,2.4,2.7,7.2; EtaleCohomologyFoundations §§0.11,F.0.4,F.3,F.4.2,F.4.4–F.4.6,F.6,F.7; WeilConjectures §§1.4,3.2; DeligneWeightsAndPurity §§7.12,8.3,9.6,9.12; LefschetzPencilsAndVanishingCycles §§3.4,3.5,5.11; CrystallineCohomology §§CR.3.5,CR.4.7,CR.4.8; PadicDifferentialEquationsAndRigidCohomology §RD.7.7; PurityForFlatCohomology §7.4; NeronModelsAndSemistableAbelianVarieties §§1.11,2.3,5.6; ArithmeticGaloisRepresentations §6.3; HeightsRationalPointsAndObstructions §§0.10,0.19,0.21,1.10,1.11; AdicCoefficientsAndComparisonsPartII §0.11; AsymptoticSpectra §§1.2,3.1; AlgebraicModuliForArithmeticGeometry §§4.1–4.3; its PartII §§1.2,2.12; and ReductiveGroupsPartII §RG2.3.7. Their subjects and standing hypotheses were compared with the respective uses. No further upward ownership edge was established.

### Mechanical checks and Lean acceptance-test scope

The dependency command returned:

```text
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 273 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The broad supplier-layer edges passing these checks do not materialize the missing units in R02.

This is a design, with no `Suggested.lean`. Elaboration: **not available (this lane does not elaborate)**. No one-tactic probe, `#check` binder comparison or Lean import test was run; there are no sorried declarations in this deliverable to probe. Thus there is no claim of a passing Lean acceptance test, and no padding correction. The overview names four headlines: divisors and one-cycles over finitely generated fields, including integral divisor Tate over finite fields; Brauer finiteness, the zeta pole and Artin–Tate for one surface; Ш finiteness and the BSD leading value for all abelian varieties over global function fields; and SurfaceTate(p) from the planar input and three joints. The future acceptance test must address these, preserving the separate statement-file headlines of §§10.3 and 10.8. No conclusion about which complete signatures will elaborate is claimed without that package-stage file. The proposed names for the two supplier results are not declarations at the pins. External `Comparator` names are source locators, not claims that Mathlib or Tau Ceti exports them.

### Downstream use

The three statements selected are the surface headline of §§9.1 and 10.3, its general divisor consequence §3.3, and the function-field BSD headline §§5.4 and 10.8. They are the end results named by the overview and filed text, rather than arbitrary intermediate API claims.

Downstream use: surface divisor Tate, 7 clauses: smooth projective geometrically connected surface over 𝔽_q → §1.1 and §9.1; ℓ≠p and twisted fixed target → §§1.1–1.2; planar geometric-to-spectral implication → §6.2 and ArithmeticTensorPrices §9.3; rank obstruction → Layer 7; geometric gerbe construction → §§8.1–8.4; rank-test construction → §8.5; package realization and comparison → §§10.1–10.3, with R02 and R05 blocking the stated package interface.

Downstream use: divisor Tate in characteristic p, 5 clauses: finitely generated base → §3.2 and AMB18 §§1.2.2–1.2.3; smooth projective variety → §§3.1,3.4; proper extension → §3.2(b); rational and integral cycle forms → §§1.1–1.2 and MotivesAndAlgebraicCycles §7.2; dependence on SurfaceTate(p) → §3.3. The extra filed root-of-unity consequence needs R03.

Downstream use: function-field BSD, 8 clauses: exact finite constant field and places → §4.1 and FunctionFieldArithmetic §0.2; abelian variety/dual → §4.1 and JacobianChallenge §§E.3–E.4; local restrictions and Ш → §§4.2,10.4; L-function/continuation → §§4.3,10.4; degree height and regulator → §4.4; Ш finiteness → §§5.1–5.2 and proposed JacobianChallenge §E.8 (R02); leading coefficient and local volume → §§5.3–5.4 (R01); formal antecedents (P_L), (R), KatoTrihan and MinSha → §§6.3,10.6–10.8. The formal theorem retains those antecedents; it is not replaced by the published-route theorem.

### Filed text

Each row refers to the filed text, board issue 40539. “Reworded” preserves its hypotheses and status; a chain of explicitly stated implications is identified where used. No new correction to a filed statement is silently presumed.

| Filed section | Design location | Comparison |
|---|---|---|
| 1 | §§10.1–10.2 | Reworded, but the adic/Kummer defining compatibility clauses are NOT CARRIED: R05. |
| 2 | §10.2 | Reworded; standard existence and comparison retained, with missing supplier unit R02. |
| 3 | §10.4 | Reworded; repaired F03 carries the full model, family, height, continuation and restriction clauses. |
| 4(a)–(c) | §§6.1–6.2 | Reworded/cited: ArithmeticTensorPrices §§8.5,9.3 supply the geometric-price conversion. |
| 4(d) | §6.3 | Reworded; named input (P_L) restored by F02; generic ownership correction R04 does not alter its hypothesis. |
| 5 | §10.6 | Reworded; (R), (R₀) and the implication restored by F02. |
| 6 | §§7.1–7.3 | Reworded; the named rank-obstruction joint retains its status. |
| 7 | §§8.1–8.4 | Reworded; the geometric joint retains its status. |
| 8 | §8.5 | Reworded; the rank-test joint retains its status and bounds. |
| 9 | §§1.3–1.4,9.1,10.2 | Reworded; component and low-dimensional assembly retained. |
| 10 | §1.2 | Cited: MotivesAndAlgebraicCycles §7.2, with the cycle-map conventions of §1.1. |
| 11 | §10.3 via §6.2 and §9.1 | Carried by composition: the filed geometric input gives the spectral input used by the surface assembly. |
| 12 | §10.7(a)–(b) | Reworded; the two formal joints and their dependencies restored by F02. The published route (c) is additional. |
| 13 | §10.8 | Reworded; the formal BSD headline restored by F02, separately from §10.5. |
| 14 | Layers 2–5 | Mostly reworded/cited; the root-of-unity semisimplicity clause is NOT CARRIED: R03. |

Filed text: 14 sections compared; departures: R03, R05.

### Beyond the filed text

The design develops the general classical comparison library in Layers 1–5, including the crystalline comparison and variational route, the all-place BSD normalization and its published proof route (§§5.4,10.5,10.7(c)), and the two general supplier comparisons described in the contracts. The extra generality is welcome where supported; it does not replace the filed conditional headlines. R01 concerns an added normalization claim, and R02 concerns the missing delivery of the two proposed additions.

### Source independence and scope

Source independence: 20 passages compared (the fifteen sampled targets and five additional passages in §§3.5,4.5,6.3,10.6,10.7), using twelve source keys and the supplier texts for the three supplier-based sampled targets; no copied prose or reused table was established. Before References, OAI26TCD has the largest share, 26 of 104 source-key occurrences. Its contents were read: the roadmap's classical Layers 1–5, planar input, rank obstruction, geometric construction, assembly and statement-file layer do not map one-to-one onto its sections. The rank-obstruction → construction → assembly order is forced by the Needs lines, not merely borrowed from its contents.

Research link: The targets concern divisor Tate and function-field BSD, connected in Tate (1966), Milne (1986), Geisser (2021) and Geisser–Suzuki (2020); the crystalline variational route uses Morrow (2019). This is supported by the opened source statements and the README's stated assembly, rather than inferred from the roadmap's name.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. Tate's Séminaire Bourbaki account (1966) and Milne's American Journal of Mathematics 108 (1986), verified in the sources, supply the classical context; native schemes, cohomology and abelian varieties connect the lowest layers to the pins.

## Not verifiable

- KT03 is settled as uncertified: its full text was not read. GS20 was read for the stated normalization and its use of Kato–Trihan. GAB83 is settled as waived. Neither is a new request for references.
- Some mathematical symbols in the scanned TAT66 and MIL86/MIL88 extractions are incomplete. The surrounding numbered statements and later corrections were readable; the report does not certify every scanned formula solely from OCR.
- The external OpenAI Lean collection was read as source text at the cited declarations; it was not built, and its proof terms were not independently audited. Named-input status has therefore been preserved, not weakened or upgraded.
- Elaboration, binder retention and the one-tactic probe are unavailable in this design lane. The native declarations listed above were inspected by reading the pinned files.
- No independent source text beyond the supplied legal cache was needed. No new missing-reference request was filed.

Automatic checks set aside as false positives: external `Comparator` identifiers are source locators, not missing pinned declarations; an open revision defining a different §2.26 does not supply the universe comparison. The absent JacobianChallenge §E.8 is not set aside: it is part of R02. Passing broad-layer dependency checks do not discharge that finding.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, printed p. 8: the source chooses a smooth pencil in the ample divisor's own linear system; it should justify this step or pass through an appropriate cover; affects the proof.
- **Error** in MOR19 at Corollary 1.5, proof, printed p. 9: the source uses one exceptional-divisor coefficient for the blown-up centre; it should allow an independent coefficient for each connected component; affects the proof.
- **Gap** in MIL86 at Proposition 1.15, printed p. 310: the source's argument omits the off-slope kernel and cokernel comparison; it should include that comparison; affects the proof; corrected in print at MIL88 §8, printed p. 100.

## For the human reviewers

- OAI26CC and OAI26lib are external formalizations, not pinned libraries. The TateDivisorsSurface.lean header identifies Apache-2.0 licensing (OAI26CC lines 5–8). When signatures are written, review any reuse of names, binders and expressions against the applicable licence.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ad84bdb8f76fd5fb628895ddd2dfa23f85358558", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
