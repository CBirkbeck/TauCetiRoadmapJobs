# Review of BeilinsonFlach (pull request #4458 at c874316)

**Verdict:** needs changes

**Summary.** Needs changes, for two supplier defects; no stated formula was found false. The complex Rankin–Selberg L-function whose non-vanishing is the hypothesis of the Layer 6 theorems is cited to ModularForms, which contains no Rankin–Selberg material, and the Kuga–Sato compactification behind the syntomic/étale Abel–Jacobi square is credited to ModularCurves and ModularCurvesPartII, which do not state it (WeightsInEtaleCohomology §5.2 does). The formulas, ranges, signs and hypotheses checked against KLZ15, KLZ17, LZ16 and LLZ14 agree with the sources. There are eight small corrections and two format notes, none blocking, and one licence point for a human.

## R01 (P1) — The complex L-function `L(f,g,χ,s)` of §§4.2, 6.3, 6.4 and 7.2 has no provider: ModularForms, which is cited for it, has no Rankin–Selberg theory

The hypothesis of the Layer 6 headline theorems is `L(f,g,χ⁻¹,1+j)≠0` (§6.3) and `L(E₀,ρ,1)≠0` (§6.4), and the critical interpolation of §4.2 and of §7.2 compares p-adic values with these complex values. An implementer therefore needs the Dirichlet series with its removed Euler factors, its continuation to the critical points, the Rankin–Selberg integral against the nearly holomorphic Eisenstein series, and Shimura's algebraicity (KLZ17 §2.7 and Theorem 2.7.2); §6.4 also needs `L(E₀,ρ,s)=L(f,g,s)` for coprime conductors (KLZ17 Remark 2.7.1). None of these is a target here, and the two places that name a supplier name one that does not have it.

The `*Needs:*` line of §2.1 (line 208) reads "ModularForms' Petersson pairing and Rankin–Selberg theory" and that of §4.2 (line 369) "ModularForms' Rankin–Selberg formula". In `TauCetiRoadmap/ModularForms/README.md` on main the word "Rankin" occurs twice, both times as the author R. A. Rankin of a paper on Poincaré series; there is no Rankin–Selberg integral, convolution L-function or unfolding. The global `GLₙ×GLₘ` theory is owned by AutomorphicLFunctionsAndLocalFactors, Layer AL.3 (§AL.3.5 unfolding, §AL.3.6 functional equation), which this README does not cite.

Smallest change: in §2.1, make the classical statement a target with its locator (definition of `L(f,g,χ,s)` as in KLZ17 §2.7, the integral formula and Theorem 2.7.2, and Remark 2.7.1's comparison with the automorphic L-function), deriving it from AutomorphicLFunctionsAndLocalFactors AL.3 with the classical–adelic dictionary, and replace the two ModularForms citations by that target; add the corresponding `### From` entry. The docstring item of `Suggested.lean` for §§6.3–6.4 would then also name this L-function among the missing carriers.

## R02 (P2) — The Kuga–Sato fibre powers and their smooth projective compactification are credited to ModularCurves and ModularCurvesPartII, which state neither; WeightsInEtaleCohomology §5.2 owns them

The commutative syntomic/étale Abel–Jacobi square of §1.2 holds because the `(f,g)`-eigenspaces lift to the cohomology of a product of compactified Kuga–Sato varieties, which is projective (proof of KLZ15 Proposition 5.4.1); §0.2 says as much ("on the projective eigensummands"). The supplier contract "From ModularCurves and ModularCurvesPartII" (line 637) lists "Kuga–Sato powers, compactifications" among what those roadmaps supply. Neither README mentions Kuga–Sato varieties or fibre powers of the universal curve (searched for "Kuga", "fibre power", "self-product": no occurrence in ModularCurves, one unrelated in PartII). An implementer is left to build `W_r` again, and it already has an owner: WeightsInEtaleCohomology §5.2 "Classical Kuga–Sato and Hilbert projector comparisons" specifies the smooth projective compactification `W_r` of the r-fold fibre power with its boundary resolution, good-prime model and Scholl projector, and §5.5 the classical compactification. That roadmap is on main and earlier in the merge order.

Smallest change: cite WeightsInEtaleCohomology §§5.2 and 5.5 in the `*Needs:*` lines of §§0.2 and 1.2 and in the supplier contracts for the compactified fibre powers, remove them from the ModularCurves entry, and say in one clause how §0.2's Lieberman projector on the open fibre power relates to the Scholl projector there (the same idempotent restricted to the open part, or a comparison target).

## C01 — Four locators into KLZ17 and KLZ15 point at the wrong place

In §0.1 (lines 76 and 97) the symmetric tensors and Clebsch–Gordan maps are cited to "KLZ17 §2.4"; in arXiv v6 that section is "Degeneracy maps and Hecke operators". `TSym` is §2.2, the Clebsch–Gordan map §3.2, and its Iwasawa-theoretic form §5.1. In §3.1 the Sources line gives "§§4.1–4.3, 5.1–5.7", but Kings' moment comparison used in the text is Theorem 4.4.4 in §4.4. In §4.1 "§§9.1–9.6": §9 has subsections 9.1–9.5. In §0.3 the unit-root splitting is cited to "KLZ15 §§4.5, 6.4"; it is Definition 6.5.5 in §6.5.

## C02 — "Remark 8.1.4's identity" should be written out: as printed in arXiv v6 it has the wrong power of ℓ

§3.2 asks to "Prove Remark 8.1.4's identity comparing Q_ℓ with P_ℓ". With `Q_ℓ` as in Theorem 8.1.3(a) and `P_ℓ` the Euler factor of `M(f⊗g)(1)`, expanding both sides gives `X·Q_ℓ(X) = (ℓ−1)(1−ℓ^(k+k′)ε_f(ℓ)ε_g(ℓ)X²) − ℓ·P_ℓ(X)`; the remark prints `ℓ^(k+k′+2)`. I checked both exponents on rational test values (ℓ=3,5,7; (k,k′)=(0,0),(2,1),(1,3)): `k+k′` holds, `k+k′+2` fails, and at `k=k′=0` only the former agrees with the weight-two norm relation displayed in LLZ14 §6.4. The README's Check (`Q_ℓ ≡ −X⁻¹P_ℓ` modulo `ℓ−1`) is true for either. State the identity in the README with the exponent `k+k′` so the target is not the misprinted one.

## C03 — §1.2 states exponential-subspace membership and the Abel–Jacobi square without `p∤N`

§1.2 carries no hypothesis on p, yet "local membership in the Bloch–Kato exponential subspace" and the square are KLZ15 Proposition 5.4.1 and KLZ17 §3.3, both under `p∤N` with f, g newforms (the syntomic realization needs the smooth `ℤ_p`-model). For general N the source gives only `H¹_g` (KLZ17 Proposition 3.3.3). Add `p∤N` and newforms to that sentence, and state the `H¹_g` membership for the general case if it is wanted in Layer 3.

## C04 — `rigid-syntomic-etale-period` is a contract CohomologyComparisonsPartII consumes, not one it supplies

§0.2 and the supplier contracts cite "CohomologyComparisonsPartII … and its `rigid-syntomic-etale-period` supplier contract" for the syntomic/étale period. In that README the entry stands under "From TauCetiRoadmap.CohomologyComparisons" and asks CohomologyComparisons §4.8 for the period on projective horizontal pairs. Cite the owner (CohomologyComparisons §4.8, with PartII's statement of the domain) so the dependency points at the roadmap that proves it.

## C05 — The MR04 link is labelled "author-hosted" but is on a third party's page

The reference for Mazur–Rubin, *Kolyvagin systems*, links a PDF under another mathematician's personal directory (`~christophe.cornut`), who is not an author. Cite the memoir by its own data (Mem. Amer. Math. Soc. 168 (2004), no. 799) with the section numbers, or link a page of one of the authors.

## C06 — In §6.2, Ω is a scalar and 11.6.2 is a proposition

"Retain the period lattice Ω of Definitions 11.6.1–11.6.3": in KLZ17 §11.6, Ω is the non-zero scalar by which the integral Coleman map `Col^(f,ξ)` differs from `Col^(f)`; the lattice is `Hom_O(F^(−+)M_O(f⊗g)*,O)` with generator ξ; and 11.6.2 is a Proposition. Suggested wording: "retain the generator ξ of Definition 11.6.3 and the resulting scalar Ω".

## C07 — Mathlib's `DividedPowerAlgebra` exists at the pin and is not mentioned

The Mathlib contract lists `SymmetricPower` and plans to construct `TSym` as the invariant submodule "and its divided-power operations". The pinned Mathlib has `DividedPowerAlgebra` (`Mathlib/RingTheory/DividedPowerAlgebra/Init.lean`), the universal divided power algebra of a module; on a finite free module its degree-k part is `TSym^k` (KLZ17 §2.2 uses exactly this to sheafify). Name it in the contract and make the comparison `TSym^k ≅ Γ^k` on locally free modules the target, so the divided-power structure is not built a second time.

## C08 — RigidAnalyticGeometry is cited for meromorphic functions it does not contain

§7.2's `*Needs:*` line has "RigidAnalyticGeometry's identity principle and meromorphic functions". That README proves the identity principle but the word "meromorphic" does not occur in it. Either state the meromorphic functions on `V₁×V₂` with simple poles along `{0,…,2t−2}` (LZ16 §9.3) as part of the §7.2 target, or cite a roadmap that has them.

## N01 — A Mathlib pull-request number and "merged" in the supplier contract

"The merged Mathlib PR #26192 and its linked Zulip discussion fix that API choice" (line 631) dates the text; the link to the file at the pinned commit two lines above already identifies the API.

## N02 — Several supplier citations carry no section

For example "PadicFamilies' ordinary towers, classical control", "ModularForms' Eisenstein series and q-expansion theory", "ModularCurvesPartII's ordinary locus and canonical subgroup", "PhiGammaModulesAndIwasawaCohomology's trianguline regulator". Section ids, as given elsewhere in the README, would let a reader check them; R01 and R02 arose from two such citations.

## Questions for the author

- §2.2 defines `L_p`, `E(f)`, `E*(f)`, `E(f,g,s)` "exactly" as in KLZ17 Theorem 2.7.4, which assumes `p≥5`, while the hypotheses listed for the regulator formula are those of KLZ15 Theorem 6.5.9 (`p∤N_fN_g`, no bound on p; KLZ15 Theorem 3.5.3 has none either). Is the étale formula of §2.2 meant for all `p∤N_fN_g` or for `p≥5`? I could not tell which from the README.
- §2.2 ends "At an excluded vanishing Euler factor, export the undivided equality". By weights the only factors of `E(f,g,1+j)` that can vanish are `1−β_fα_g/p^(1+j)` and `1−β_fβ_g/p^(1+j)` at `j=k=k′`, which enter through the depletion identity (KLZ15 Lemma 6.5.8), so an undivided form looks provable; but KLZ15 states no such result and KLZ17 excludes `j=k=k′` in §10.2. Is this an addition to the sources? If so it deserves its own statement and a Check.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 divided-power Check | a=b=1; a=2,b=1 | `v^[1]v^[1]=2v^[2]`; binomial(3,2)=3; KLZ17 (2.2.1) `(m+n)!/m!n!` | agrees | locator: C01 |
| 0.1 CG target and twist | det H = ℤ_p(1) | `det^(−j)` = twist −j; KLZ15 Def. 5.1.1 target `TSym^k⊗TSym^k′⊗det^(−j)` | agrees | none |
| 0.2 projector, period domain | KLZ15 §3.2, Prop. 5.4.1 proof | square needs projective Kuga–Sato product; contract names wrong supplier | supplier defect | R02, C04 |
| 0.3 convolution polynomial | P=1−aX, Q=1−bX | `P⋆Q=1−abX`, `PQ=1−(a+b)X+abX²`; KLZ15 Def. 2.5.3 uses ⋆ | agrees | locator: C01 |
| 1.1 Eisenstein symbols | KLZ15 §4, KLZ17 §3.1 | class in `H¹(Y₁(N),TSym^k H(1))`, N≥4 in KLZ17, N≥5 in KLZ15 Thm 4.1.1 | consistent (fine level) | none |
| 1.2 degree and twist | k=k′=j=0; general | `H¹(…(1))` → CG (−j) → Δ_* (+2,+1) = `H³(…(2−j))`; KLZ15 Def. 5.3.1 same | agrees | C03 (p∤N) |
| 2.1 normalizations | KLZ15 §§3.5, 6.1; KLZ17 §2.7 | η paired to 1 with ω of conjugate form; Gauss sums `G(ε_f⁻¹)G(ε_g⁻¹)` in KLZ15 only | agrees | R01 (complex L) |
| 2.2 regulator formula and Checks | (0,0,0); (2,1,1) | `(−1)^(k′−j+1)k′!·binomial(k,j)` = −1; −2; KLZ17 Thm 3.3.4 same expression | agrees | questions |
| 3.2 class, moments, Q_ℓ | ℓ=3,5,7 numeric | denominators `(−1)^j j!·binomial(k,j)binomial(k′,j)`, four p-factors, `c²−c^(2j−k−k′)ε⁻¹ε⁻¹` match Thm 8.1.3(b); `XQ_ℓ ≡ −P_ℓ` mod ℓ−1 true | agrees | C02 |
| 3.3 smoothing | LLZ14 Lemma 6.8.9, Cor. 6.8.10 | conductor of `ε_fε_g` ∤ `mp^∞`, height-one primes not containing p, class in `H¹_Iw⊗ℚ` | agrees | none |
| 4.2 Hida function | KLZ17 Thm 7.7.2 | target `(I_a⊗̂Λ_g⊗̂Λ_Γ)⊗ℤ[μ_N]`, specialises to Thm 2.7.4 | agrees | R01 |
| 5.1 reciprocity | KLZ17 Thm 10.2.2 | `λ_N(a)⁻¹(−1)^(1+j)(c²−c^(−(k+k′−2j))ε⁻¹ε⁻¹)L_p(a,g,1+j)`; density set omits j=k=k′ | agrees | none |
| 4.1 congruence ideal (touched by 5.1) | KLZ17 §13 | image of modular forms, fractional, unit at arithmetic points; twist `1+k+ε_N` | agrees | C01 |
| 6.1 hypotheses, core ranks | rank T=4, c-eigenspaces 2+2 | χ = rank T^(c=−1) − rank T⁻: T^(∅): 2−1=1; T^(f): 2−2=0 | agrees | none |
| 6.2 bounds | KLZ17 Thms 11.4.3, 11.6.4, 11.6.6 | H² correction unit under NEZ; rank ≤ ord of L_p; length ≤ v(L_p/Ω) | agrees | C06 |
| 6.3 critical range and Check | (r,r′)=(2,1),(4,2),(3,3) | {0}; {1,2}; empty; geometric: empty; {0} | agrees with Def. 11.7.1 | R01 |
| 6.4 elliptic–Artin | KLZ17 Thm 11.7.4 | six hypotheses (i)–(vi) all present; weights (2,1), j=0; `E[p^∞]⊗ρ* ≅ T^∨(1)` | agrees | R01 |
| 7.1 Coleman class | LZ16 Def. 4.6.3, Thm 5.4.2 | noble = p-regular + non-critical; order λ₁+λ₂, h ≥ ⌊λ₁+λ₂⌋; factor `1−p^j/(a_p(F)a_p(G))` | agrees | none |
| 7.2 geometric L-function | LZ16 Def. 9.1.1, Thm 9.3.2 | domain k≥0, k′≥−1, (k+k′+1)/2 ≤ j ≤ k; slice j=k−t; `ε_Fε_G` nontrivial, not p-power order | agrees | C08 |

Downstream use: three-variable reciprocity (§5.1, KLZ17 Theorem B), 7 clauses: Hida families → PadicFamilies §§4.1–4.2, IntegralIwasawaTheory §9.0; class → §3.2; big logarithm → PadicFamilies §4.6; η_a, ω_g, I_a → §4.1; λ_N → §2.1; smoothing factor → §3.2; L_p(a,g) → §4.2.
Downstream use: Bloch–Kato vanishing (§6.3), 7 clauses: newforms → ModularForms; T and filtration → PadicFamilies control, §6.1; Hyp 11.1.1, Hyp(BI) → §6.1; critical τ → Conventions; `L(f,g,χ⁻¹,1+j)` → no provider (R01); H¹_f → SelmerIwasawaCohomology; duality → SelmerIwasawaCohomology, ArithmeticGaloisDuality.
Downstream use: elliptic curve with odd Artin twist (§6.4), 6 clauses: E₀ and Selmer → EllipticCurves; ρ and lattice → ArithmeticGaloisRepresentations; modularity → EllipticCurveModularity, SerreModularityByCompatibleSystems S7; big image → §6.4; `L(E₀,ρ,1)` → no provider (R01); transport to `T^∨(1)` → §6.4.

- Source locators checked against the text: about 46 (KLZ15 11, KLZ17 26, LZ16 7, LLZ14 2); 4 wrong (C01), 1 source misprint (C02).
- Library declarations opened at the pins: `SymmetricPower` (`Mathlib/LinearAlgebra/TensorPower/Symmetric.lean`), `DividedPowerAlgebra` (`Mathlib/RingTheory/DividedPowerAlgebra/Init.lean`), `TauCeti.ContCohomology.H1` (`TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.lean`); the Mathlib commit in the README's link is the pinned one.
- Cross-roadmap citations resolved: 27 roadmaps exist on main; about 38 section ids resolved at this head; 2 unsectioned citations fail (R01, R02), 1 points at a consumer's contract (C04), 1 names absent content (C08).
- Dependency check output: `depcheck: 51 roadmaps, 267 edges, 0 problem(s)`; no upward or cyclic edge. AutomorphicCongruences appears only as a consumer and as the owner of the CM comparisons.
- Targeted build of the `Suggested` module: succeeded, no warnings. The file has one import and a docstring, no declarations, so there was nothing for the one-tactic probe or the signature comparison; no `set_option`, no sorried data.
- Headlines (§2.2, §5.1, §§6.3–6.4, §§7.1–7.2): none statable at the pins; the pins have no modular Galois representations, syntomic cohomology, Hida families or Artin-twisted L-functions. The docstring names each.
- Changes outside the folder: only the two folders the pull request declares (AutomorphicCongruences, EulerSystemsAndKolyvaginSystems). Title and description agree with the head.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences, and by object PadicFamilies, WeightsInEtaleCohomology, AutomorphicLFunctionsAndLocalFactors; Siegel units — PadicFamilies §4.0.1 and KatoEulerSystems Layer 0 (cited); Hida's Rankin–Selberg function — this roadmap §4.2, with AutomorphicCongruences requesting only its CM normalization; CM/Shapiro specialization — AutomorphicCongruences §2.15; Greenberg descent — EulerSystemsAndKolyvaginSystems §§8.40–8.41; Kuga–Sato compactification — WeightsInEtaleCohomology §5.2 (R02); global Rankin–Selberg L-function — AutomorphicLFunctionsAndLocalFactors AL.3 (R01). Open pull requests were searched for Beilinson–Flach, Rankin–Eisenstein and Eisenstein-symbol objects; none adds an owner.

Source independence: 12 passages compared with 4 sources, none shared beyond formulas and forced lists of hypotheses; largest share KLZ17, 41 of 79 source mentions; contents compared with KLZ17: independent (Layer 3 merges its §§4–6, 8.1 and 11.4, Layers 0 and 2 come from KLZ15, Layer 7 from LZ16; the order of Layers 2–6 is forced by the `*Needs:*` lines of §§5.1 and 6.2).

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); they feed the Castella–Wan and Fouquet–Wan arguments in AutomorphicCongruences. Rests on the README and the sources read.

## Not verifiable

- Mathlib pull request 26192 and its Zulip thread: not opened; only the file at the pinned commit was read.
- The Kings, Bannai–Kings, Hida and Loeffler (image theorem) papers: cited in the README only through KLZ15 and KLZ17; their texts were not read.
- LLZ14 in the Annals pagination: read as arXiv:1212.4056v2, whose numbering of Lemma 6.8.9 and Corollary 6.8.10 agrees with the citations of them in KLZ17.
- MR04: not read; no statement of this README rests on it directly.

## Source issues

- **Misprint** in KLZ17 at Remark 8.1.4, arXiv v6 p. 41: the source says the comparison of Q_ℓ with the Euler factor P_ℓ has a term with ℓ to the power k+k′+2; it should be ℓ to the power k+k′, as Theorem 8.1.3(a) and the weight-two case in LLZ14 force; affects nothing.

## For the human reviewers

- Licence: the MR04 reference links a PDF of Mazur–Rubin's memoir on a non-author's personal page and calls it "author-hosted" (`TauCetiRoadmap/BeilinsonFlach/README.md`, References). The other four sources are arXiv or the publisher's site.
