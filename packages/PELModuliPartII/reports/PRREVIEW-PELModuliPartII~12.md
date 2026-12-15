# Review of PELModuliPartII (pull request #6292 at c7f9a4f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 555 changed lines since `c50442c`. I checked the new §7.11 and the new Layer 10 (§§10.1 and 10.2) against BHKRY20 §§1.7, 2.1–2.4 and 3.1–3.9 and How15 §§2.1–2.6 and 3.3, recomputed their Checks, resolved every supplier citation of the changed sections, and reread the two earlier changes (§0.1 and §7.10). The statements agree with the sources and the Checks are correct. One finding blocks: the route of §7.11(b)–(e) rests on the geometry of the wedge local model and of its Krämer resolution, which no section of this roadmap or of a supplier states. There are four small corrections and two format notes, none blocking; nothing is left for the human reviewers.

## R01 (P2) — The route of §7.11(b)–(e) transfers properties of the wedge local model that no section states

An implementer of §7.11 is sent to §7.5 to transfer "the geometry of the wedge local model, normal and Cohen–Macaulay with Cohen–Macaulay special fibre, geometrically normal for n≥3" and, for the Krämer resolution, "fibre ℙ^(n−1) over each of them and a smooth exceptional divisor" (Route of §7.11, line 1437). None of this is a target anywhere. §7.8 states that the wedge model is flat with isolated singularities and that the Krämer enhancement is regular with semistable reduction, for n≥3 a blowup; §§5.6–5.7 give the Krämer charts and regularity. Normality, the Cohen–Macaulay property, the description of the singular point as the one where the uniformizer kills the Lie quotient, and the projective-space fibre appear in no section of this roadmap or of a cited supplier, and the *Needs:* line of §7.11 names nothing that provides them. The locators given for (b)–(e), BHKRY20 Theorems 2.3.2–2.3.4, state the results but prove them by reference to Pappas's and Krämer's local-model theorems (BHKRY20, proofs of Theorems 2.3.2 and 2.3.3, pp. 20–21), so the citation does not replace the input.

The smallest repair is to state the local-model input as part of a target, in §7.8 or in §7.11 itself, with a locator a source already in the References gives: Kraemer03 Theorem 3.2 (Pappas), p. 3, has, for signature (n−1,1), that the wedge local model is normal, Cohen–Macaulay, flat and smooth outside one point y of the special fibre, and the Theorem of Kraemer03's introduction has that the resolution is an isomorphism outside y with fibre a projective space of dimension n−1 over y. The two fibre properties then follow in a line each and can be said in the route: the special fibre is cut out by the uniformizer, a nonzerodivisor on a Cohen–Macaulay scheme, so it is Cohen–Macaulay; for n≥3 it has dimension n−1≥2, is smooth outside the rational point y and satisfies S₂, so it is geometrically normal. For n=2 the route already gives the chart xy−p.

## C01 — §7.10 compares localizations with §7.2 only for ν prime to a, but its first Check and the end of its route still read as covering every ν

Raised at the previous head and unchanged. The Check "At a self-dual unramified inert place localization is the smooth Layer 7 model" (line 1415) is not restricted to ν of residue characteristic prime to a, while the API bullet above it (line 1409) now is, and §7.2 takes a prime to p. The last sentence of the route proves "finite flatness and the stated regular loci" from semi-global models that the route provides only for such ν. Restricting the Check to ν prime to a and saying in the route what holds above the primes dividing a (outside the comparison, or a chosen prime to the residue characteristics where regularity is asserted, as RSZ21 Remark 3.7(iii), p. 12, permits) would settle it. §7.11 is not affected: there a=ℤ.

## C02 — The module docstring of `Suggested.lean` says each headline is listed, and the compactification headline is not

The Summary now has a fourth headline, the canonical toroidal compactifications of the wedge and Krämer models over the ring of integers of an imaginary quadratic field (§10.2), and the docstring of `Suggested.lean` still says "each headline is listed here with the carrier it lacks" over five groups that end with §§9.1 and 9.5–9.10. The statement is not statable at the pins for the reason the third group gives (no abelian schemes with an `O_F`-action over a base, no Deligne–Mumford stacks). One more bullet naming §§7.11 and 10.2 with those carriers makes the docstring true again.

## C03 — The description does not say that §7.10's comparison with the semi-global models is now restricted

The description lists PELModuliPartII §7.10 only among the sections that "gain an existing" need. The change also narrows a statement: the API bullet "Localization at ν is the corresponding semi-global functor" becomes "Localization at ν, for ν of residue characteristic prime to a, is the corresponding semi-global functor of §7.2", and the route is restricted in the same way. A sentence under "Notes for review" would do: "PELModuliPartII §7.10 identifies the localization of the global model with the semi-global model of §7.2 only at places ν of residue characteristic prime to the polarization ideal a of the CM factor, where §7.2 is defined; it now needs §§7.2 and 6.7."

## C04 — Three supplier gaps the roadmap already had on `main` remain: gap:zink-display-equivalence, gap:unitary-multichain-stabilizer and gap:bad-prime-projectivity

They are not new and do not block. The new §7.11 reaches gap:unitary-multichain-stabilizer through §7.5. The repair is the usual one: state each as a new section at the end of the supplier layer it names (PELModuli Layer M2, ReductiveGroupsPartII after §RG2.3.5, ShimuraCompactifications Layer 7, a roadmap this pull request already revises), cite those sections, and drop the contracts under `## Exact supplier contracts`.

## N01 — TeX-only subscripts outside code spans in §0.1 and §7.11

`κ_{X^∨}` in the new sentence of §0.1 (line 178) and `M₀×_{O_F}N_Pap`, `M₀×_{O_F}N_Kra` in §7.11(a) and its route (lines 1425 and 1437) do not render. Code spans, as Layer 10 uses for the same products, would.

## N02 — The From FiniteFlatGroupsAndIntegralPadicHodgeTheory contract does not name §R07.1.43

§0.1 takes its quasi-polarizations, multipliers, Rosati involutions and adjoints from that section; the contract still describes Layer R07.1 only as finite flat group schemes and p-divisible groups.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11(c): Sing is where i(δ)=0 on Lie A | p∤D; p∣D with π=(1+δ)/2 | p∤D: δ unit, i(δ)=0 impossible, structure action impossible (root π̄≠π); p∣D: i(δ)=2i(π)−1=0 ⇔ i(π)=1/2=π | equivalence holds; matches BHKRY20 Thm 2.3.2(2), How15 Thm 2.1.4(3) | none |
| §7.11 Check 2: characteristic polynomial does not detect Sing | n=2, u↦0, v↦u | characteristic polynomial T², map nonzero; (T−δ)^(n−1)(T−δ̄)≡T^n mod 𝔭 | correct | none |
| §7.11 Check 3 and (e): Exc is a divisor | n=2; general n | dim M_Kra=n; fibre over 𝔭 has dim n−1; ℙ^(n−1) over a point has dim n−1 | correct; BHKRY20 Thm 2.3.4(2)–(3) | none |
| §7.11(a): two open and closed substacks with one generic fibre are equal | a component with empty generic fibre | excluded: M₀ finite étale and N_Pap flat, so each component is flat and meets the generic fibre | route sound; BHKRY20 Lemma 2.2.2 and p. 22 | none |
| §7.11(a) route: condition at one ℓ from the others | ℓ ramified odd; ℓ=2 | determinant class at ℓ fixed by product formula; unimodular lattices conjugate at split, unramified and nondyadic ramified places; 2 unramified since D odd | HermitianFormsAndLattices §§3.2, 4.2 cover it | none |
| §7.11(b),(e) route: local-model input | wedge model normal, CM; fibre ℙ^(n−1) | stated in Kraemer03 Thm 3.2 and its introduction; in no README section | unowned | R01 |
| §10.1(a): Sym_Φ free of rank one | 𝔫=ℤ[π], t=π+π̄=1; ℚ(i), t=0 | relations 2(1⊗π)−t(1⊗1), π⊗π−ππ̄(1⊗1); the x=π, μ=ν=π relation is t·r₂−ππ̄·r₁; t=1: ℤ, 1⊗1=2χ₀; t=0: ℤ⊕ℤ/2 | correct | none |
| §10.1: formula for Q_{E⊗L} | c=Σsᵢ⊗xᵢ, pairs i≠j | P(γh_ij sᵢ,s_j)⊗P(γh_ji s_j,sᵢ)=P((γ+γ̄)h_ij sᵢ,s_j)=P(h_ij sᵢ,s_j) | equals BHKRY20 (3.4.3) | none |
| §10.1 Check 3: O_F with xȳ and 2xȳ | L=O_F | P(γs,s)²=P(s,s) since γ+γ̄=1; form 2xȳ gives 2λ_E, degree 4 | correct | none |
| §10.1 Check 4 and (f): τ for n=2 | 𝔫=ℤ[π] | Tr(μν̄) is 1 on χ₀=1⊗π, 2 on 1⊗1, 2ππ̄=(1+D)/2 on π⊗π; exponent 2μμ̄>0 | τ(1,1)=t², τ(π,π)=t^((1+D)/2); correct | none |
| §10.1(c) and Check 2: cusp labels | h_F=1, n=3; F=ℚ(√−3) | r∈Q_Φ(𝔸_f) acts by 1 on W/J^⊥ and by one scalar on W₀ and J^⊥/J, so 𝔫 and L_0 are invariants; μ₆×μ₆ has order 36 | matches BHKRY20 Lemma 3.1.4 | none |
| §10.1: ω_Φ uses the conjugate quotient of 𝔪⊗O | D invertible | Lie A/P has conjugate action, so it receives the quotient of 𝔪⊗O by the image of π⊗1−1⊗π̄; dual to the structure quotient of 𝔫⊗O | agrees with BHKRY20 §3.5 and Prop. 3.5.1 (𝔡·(Lie E)^∨) | none |
| §10.2 Check 1: boundary nonempty for n≥3 | n=3 | Tr h has signature (4,2) in 6 variables, isotropic by Meyer; Tr h(x,x)=2h(x,x) | correct | none |
| §10.2 Check 2: empty boundary for n=2 | F=ℚ(√−15), Λ=O_F⊕𝔟 | isotropy needs 2∈N(F^×); (2,−15)₃=(2/3)=−1; −15≡1 mod 8 so 2 splits | anisotropic; BHKRY20 Remark 3.7.2 | none |
| §10.2(c): boundary meets every fibre component of M_Pap*, n≥3 | a connected component C with Stein factorization over O′ | fibres over primes of O′ connected and normal, hence irreducible; ∂∩C proper and flat, so it surjects onto Spec O′ | correct; BHKRY20 proof of Cor. 3.7.3 | none |
| §10.2(i): sign of Ψ | s∈y^⊥ and s∈y, J=i and −i | Ψ(s,Js)=Tr(iδ⁻¹)·h=(2/√D)h>0 on y^⊥; −(2/√D)h>0 on y | positive, as the route says | none |
| §10.2(i): fibre of ω_Φ | y∈𝒟_Φ | Hom(W₀⊗_Fℂ, y_F) is BHKRY20's Hom(W₀(ℂ)/ε̄W₀(ℂ), pr_ε(y)) | agrees with §3.5, p. 51 | none |
| §10.2(a)–(h) against BHKRY20 Thm 3.7.1 and How15 Thm 2.5.2 | clause by clause | properness and smoothness over O_F[1/D] from How15; (1)–(7) of Thm 3.7.1; FJ coefficients §3.8 | README adds nothing the sources lack except the general Ω of (g), obtained by gluing | none |
| §7.10 first Check | inert v₂ and split v₁∣a over one p | §7.2 undefined at ν over v₂; API bullet silent there | reads too widely | C01 |
| §0.1 biduality sentence (sampled target 0.1) | rank-one window, P=S·e | κ_{P^∨}(e*)=e***; (κ_P)^∨(e***)=e* | identity holds; Mih19 p. 41 | none |
| Headlines in `Suggested.lean` | five groups of the docstring and §10.2 | none statable; §10.2 lacks the carriers of the third group and is not listed | docstring incomplete | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes, at this head | yes | N02 |
| §0.1 | PELModuli §M2.15 | yes, main | yes for displays, their duals, base change and the functor BT over rings of characteristic p; the equivalence over rings with p nilpotent is the gap §0.1 names on its needs line | untouched line of §0.1; the gap is on `main` already |
| §0.1 | HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes, main | yes: strict O_K-action, the structure map on the Lie algebra | untouched line |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §7.6 | yes, main | yes: the Dieudonné-module convention and hermitian isocrystals of polarized groups with action, over 𝔽̄_p | untouched line; cited on the needs line only |
| §0.1 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” | yes, main | yes: W_O(A) for every O-algebra A with ghost components w_n | untouched line |
| §0.1 | VectorBundlesAndIsocrystals Layer 1, “Finite isocrystals over the completed maximal unramified coefficient field”, “Mixed-characteristic supplier comparison”, “Dieudonné–Manin classification of finite isocrystals” | yes, main | yes: the three titled units are in Layer 1 (headings and openings read) | untouched line |
| §7.10 | PELModuli §§M4.5–M4.6 | yes, main | yes: normalization at higher p-level, finite, normal and flat, at a good prime with hyperspecial base level | untouched line |
| §7.10 | SchemeAndStackFoundations Layer 1 | yes, main | yes: descent, algebraic spaces and stacks | untouched line |
| §7.10 | IgusaVarietiesAndTorsionConcentration §0.31 | yes, main | yes: Drinfeld level structures at a split place of signature (1,n−1) under the matching condition, regular over an unramified base | untouched line |
| §7.10 | EndoscopicTransferAndUnitaryTraceComparison §10.2 | yes, main | yes: Drinfeld level covers of strict O-module deformation rings are regular and generically étale | untouched line |
| §7.11 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, main | yes: integral Tate modules | |
| §7.11 | HermitianFormsAndLattices §3.2 | yes, main | yes: existence and uniqueness by local determinant classes and signatures with the product formula | |
| §7.11 | HermitianFormsAndLattices §4.2 | yes, main | yes: unimodular lattices conjugate at split, unramified and nondyadic ramified places | |
| §7.11 | SchemeAndStackFoundations §0.17 | yes, main | yes: depth, Cohen–Macaulay, Serre's conditions | the local-model input itself is R01 |
| §7.11 | SchemeAndStackFoundations Layer 1 | yes, main | yes | |
| §10.1 | ShimuraCompactifications §0.8 | yes, main | yes: relative torus embedding of a cone | |
| §10.1 | ShimuraCompactifications §0.21 | yes, main | yes: character decomposition with invertible weight pieces | |
| §10.1 | AbelianSchemesAndArithmeticModuli §A1.3 | yes, main | yes: O_S→π_*O_A an isomorphism universally, which gives the uniqueness of rigidified isomorphisms | |
| §10.1 | AbelianSchemesAndArithmeticModuli §§A1.3a, A4.7a | yes, main | yes: Serre tensor and its Lie algebra (headings and openings read) | |
| §10.1 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A3.9 | yes, main | yes: dual and Poincaré bundle, biextension identities, polarizations, Rosati (headings and openings read) | |
| §10.1 | GeometryOfNumbersAndQuadraticArithmetic §2.7 | yes, main | yes: hermitian lattices | |
| §10.1 | SchemeAndStackFoundations §1.19 | yes, main | yes: Deligne–Mumford stacks | |
| §10.2 | ShimuraCompactifications §§6.1, 6.4, 6.5, 6.6, 6.8 | yes, main | yes: §6.4 has the data c, c^∨, τ, φ and positivity as §10.1 reads them; §6.8 extension of homomorphisms over a normal base | |
| §10.2 | ShimuraCompactifications §§9.1–9.4 | yes, at this head | yes (headings and openings read) | added by this pull request |
| §10.2 | ShimuraCompactifications §9.5 | yes, at this head | yes: (b) has exactly the hypotheses λ_A∘c^∨=c∘φ and symmetry of τ, and the principal case | |
| §10.2 | ShimuraCompactifications §9.6 | yes, at this head | yes: (a), (b1), (b2) and (b4) as the route of (i) uses them | |
| §10.2 | PELModuli §M2.10 | yes, main | yes for the Kodaira–Spencer map of an abelian scheme; its isomorphism is at good primes, and the route takes the criterion off Sing from How15 Prop. 2.2.1 | |
| §10.2 | ShimuraVarieties §§0.5, 5.10 | yes, main | yes: component decomposition; main theorem of complex multiplication | |
| §10.2 | AdelicAlgebraicGroups §3.4 | yes, main | yes: arithmetic quotients compact iff the derived group is anisotropic | |
| §10.2 | AbelianSchemesAndArithmeticModuli §A0.3 | yes, main | yes: item (4), the scheme of homomorphisms for A projective and B quasi-projective | |
| §10.2 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes, main | yes: Artin approximation | |
| §10.2 | NeronModelsAndSemistableAbelianVarieties §3.10 | yes, main | yes | |
| §10.2 | ComplexComparisonPartII C-1.1 | yes, main | yes: analytification carries proper morphisms to proper ones | |
| §10.2 | ComplexComparisonPartII C0.3, C0.4, C0.7 | yes, main | yes (headings and openings read) | |
| §10.2 | ComplexManifolds §1.6 | yes, at this head | yes: injective holomorphic map of equal dimension is a biholomorphism onto an open subset | added by this pull request |
| §10.2 | SchemeAndStackFoundations §§1.14, 1.19, 1.20, 1.21, 4.8, 4.9 | yes, main | yes (headings read) | |

- Source locators checked against the text: 31. BHKRY20: §1.7; §2.1, (2.1.1)–(2.1.5); Remarks 2.1.3–2.1.4; Prop. 2.2.1; Lemma 2.2.2; Thms 2.3.2–2.3.4; Defs 3.1.1–3.1.2, (3.1.1)–(3.1.5), Remark 3.1.3, Lemma 3.1.4; §3.2; §3.3, Remarks 3.3.1–3.3.2, Prop. 3.3.3; §3.4, (3.4.3), Prop. 3.4.4; §3.5, Prop. 3.5.1; Thm 3.7.1, Remark 3.7.2; §3.8, Remark 3.8.1. How15: Prop. 2.1.2, Thm 2.1.4, Prop. 2.2.1, Lemmas 2.3.5–2.3.6, §2.4, Prop. 2.5.1, Thm 2.5.2, Def. 2.6.1, Props 2.6.2–2.6.3, §3.3. Kraemer03: Thm 3.2 and the Theorem of the introduction. Pages agree with those cited.
- Library declarations opened at the pin: `TauCeti.Hodge.MixedHodgeStructure` (`TauCeti/Geometry/Hodge/Mixed/Basic.lean`), a structure as the contract describes.
- Cross-roadmap citations resolved: 37 rows above; every cited section exists on `main` or at this head.
- Record kept: the 10 layers of the README at `c50442c` are all at the head with their titles; no heading and no Lean declaration is removed; Layer 10 is new.
- Earlier remarks: C01 of the previous review not repaired (C01 here); its C02 unchanged (C04); its N01 and N02 unchanged (N01, N02).
- Overlap check: read GrossZagierAndArithmeticHeightsPartII (its Scope and §§12.5, 12.14 at this head), and searched IgusaVarietiesAndTorsionConcentration, ShimuraVarietiesPartII and every roadmap on `main` and in open pull requests for compactifications of the wedge or Krämer models; nothing shared: PELModuliPartII owns §7.11 and Layer 10, GrossZagierAndArithmeticHeightsPartII consumes them, ShimuraCompactifications Layer 7 stays at good primes. The other open pull request changing this folder merges cleanly with this one.
- Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no messages; the file is unchanged and states nothing. No file outside the folders the pull request owns is changed.
- Downstream use: not run (review of a change). The consumer of Layer 10, GrossZagierAndArithmeticHeightsPartII §§12.5, 12.14 and 12.15, is at this head and cites §§7.11, 10.1 and 10.2.

Source independence: changed passages only; 9 passages compared with 3 sources (BHKRY20, How15, Kraemer03), none shared beyond formulas and standard terms; largest share LL22, 44 of about 324 citations of source keys; contents of Layer 10 compared with BHKRY20 §3 and How15 §2: independent (§10.1 gathers BHKRY20 §§3.1 and 3.3–3.5, §10.2 gathers §§3.2 and 3.7–3.9 with How15 §§2.3–2.6 and 3.3; no one-to-one run).

Research link: Layer 10 states the toroidal compactifications of Howard (2015) and Bruinier–Howard–Kudla–Rapoport–Yang (2020), which the latter use for the modularity of unitary generating series and the divisors of Borcherds products; Layers 6–7 build the Rapoport–Smithling–Zhang models used by Li–Zhang (LZ22). README summary and the sources read.

## Not verifiable

- Pappas's theorem on the wedge local model in its original source (the reference of BHKRY20 Theorem 2.3.2 and Kraemer03 Theorem 3.2): not in the References and not read; R01 names only the locator in Kraemer03, which was read.
- The analytic comparison of §10.2(i) with Lan's comparison of analytic and algebraic compactifications, to which How15 §3.3, p. 28, refers: that source is not cited by the README and was not read; the route was checked against ShimuraCompactifications §9.6 as stated at this head.
- The seeded sample other than §0.1 lies in text this pull request does not change and was not rechecked.

## Source issues

- none

## For the human reviewers

- none
