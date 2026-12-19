# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 79dc593)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `7bd4391`. The change replaces whole-layer citations of AutomorphicLFunctionsAndLocalFactors §AL.3 by its sections in twenty lines of the README; each of the fifteen sections now cited was opened at this head and states what the citing passage takes from it, with hypotheses that cover the use. Accepted: no finding, two small corrections (both about the global unfolding and continuation sections that §6.1 uses) and two format notes, none blocking. Nothing new is left for a human to decide.

## C01 — The route of §6.1 uses AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3 and AL.3.6.1, and its `*Needs:*` line no longer covers them

On `main` the `*Needs:*` line of §6.1 cited the whole of §AL.3, which contained the global unfolding and the continuation. At this head the route says "use §§AL.3.5.3 and AL.3.6.1 for global unfolding and continuation" (line 1120), while the `*Needs:*` line (line 1132) lists only §§AL.3.2.2, AL.3.2.3, AL.3.8.1 and AL.3.8.3 of that layer. A reader of the needs alone no longer sees that `Z_RS(s,W)` "continued from Re(s)≫0" rests on the global theory. The order of work is not affected: AutomorphicLFunctionsAndLocalFactors §AL.5.1.3, which the line does list, itself needs §§AL.3.5.3 and AL.3.6.1. The same holds for §6.1a, whose route uses the entireness and functional equation of the global Rankin–Selberg functions and reaches them only through §6.1 and §AL.5.1.3.

Smallest change: add `AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3 and AL.3.6.1` to the `*Needs:*` line of §6.1 (and, if wished, §AL.3.6.1 to that of §6.1a).

## C02 — The supplier contract cites §§AL.3.3.5–AL.3.3.7 for "global unfolding", which is §AL.3.5.3

In the section "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1592) the new list reads "§§AL.3.1.2, AL.3.2.1–AL.3.2.3 and AL.3.3.5–AL.3.3.7 for Whittaker realizations, Rankin–Selberg integrals, test realization and global unfolding". The first three groups match (the Whittaker realization; the local integrals, their convergence and the local factor; newforms and the unramified and ramified tests), but none of the listed sections is global: the unfolding is §AL.3.5.3 (Global Rankin–Selberg unfolding) and the continuation §AL.3.6.1, both of which §6.1 uses and neither of which this section names. On `main` the bare "AL.3" covered them.

Smallest change: "…and AL.3.3.5–AL.3.3.7 for Whittaker realizations, Rankin–Selberg integrals and test realization, and §§AL.3.5.3 and AL.3.6.1 for global unfolding and continuation".

## N01 — Three of the rewritten citations read oddly after the substitution

Line 1598 opens "In §AL.3.2.2 import Local convergence and continuity (AL.3.2.2), The Rankin–Selberg local L-factor (… §AL.3.2.3) and The normalized adjacent-rank period (… §AL.3.8.1)", which places all three inside §AL.3.2.2 ("Import §§AL.3.2.2, AL.3.2.3 and AL.3.8.1: …" would say what is meant). Line 1451 has a stray comma in "§§AL.3.1.2 and AL.R.1, own the Whittaker realization". Throughout, the form "§AL.3.2.2 Local convergence and continuity (AL.3.2.2)" gives the id twice.

## N02 — Untouched text: on the `*Needs:*` lines of §§3.10, 3.11, 5.1a, 5.3 and 6.1 some sections of the same supplier still stand without a sign

For example "AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.1.1 (finite-place genericity)" (line 762) and "AutomorphicLFunctionsAndLocalFactors AL.5.3.3", "AL.5.1.3", "AL.4.2.5", "AL.4.2.6" (lines 1040, 1132). The change gave the neighbouring citations the form `AutomorphicLFunctionsAndLocalFactors §AL.3.8.3`; these could take `§§AL.3.3.11 and AL.3.1.1`, `§AL.5.3.3` and so on in a separate change.

## Questions for the author

- The two questions of the earlier review stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (of another pull request, at `8a7eb93`) had no finding, no small correction and no format note to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.11 and contract (line 1598): λ(s,W)=Ψ₀(s+1/2,W_(n+1),W_n) of §AL.3.2.1 | adjacent ranks, n−m=1, j=0 | supplier exponent s′−(n−m)/2 at s′=s+1/2: (s+1/2)−1/2=s; §AL.3.8.1 has `|det h|^s` | agree | none |
| Contract for §AL.3.8.3 (line 1600): c_n=κ^(n²)∏(1−q^(−j)), spherical value becomes vol(GL_n(O)) | n=1,q=2,ν=0; n=2,q=2; ν=1,q=3,n=1 | 1/2; (1/2)(3/4)=3/8=6/16=#GL₂(𝔽₂)/2⁴; 3^(−1/2)·(2/3)=2·3^(−3/2); same formula in the supplier | agree | none |
| Contract for §AL.3.1.4 (line 1608): ϑ_k(W,W)=vol(GL_k(O_K))L(1,π×π^∨), Fourier identity with δ_B⁻¹ | k=1 unramified χ; k=2, t=diag(t₁,t₂) | (1−q⁻¹)(1−q⁻¹)⁻¹=1=W(1)conj(W(1)); δ_B(t)⁻¹=`|t₁/t₂|⁻¹`, as supplier's k=2 Check | agree | none |
| Contract for §AL.3.3.11 with §AL.3.1.1 (line 1596): tempered irreducibles of GL_k(K) generic, functional unique up to scalar | k=1; trivial character of GL₂ (not tempered) | k=1: N trivial, π* one-dimensional; trivial character has no ψ_N-functional and is excluded by temperedness; supplier states genericity for characteristic zero | agree | none |
| Contract for §§AL.3.2.2, AL.3.2.3, AL.3.8.1 (line 1598): quotient entire, no common zero, spherical value 1, tempered convergence Re(s)>−1/2 | two unramified characters; Steinberg pair | L=(1−αβq^(−s))⁻¹, Ψ₀/L=1 at W°; St: L(s,St) poles on Re=−1/2, so s=0 inside region, −1/2 excluded | agree with supplier's API and Checks | none |
| §6.1 route: global unfolding and continuation from §§AL.3.5.3, AL.3.6.1 | n=m=1 over ℚ (supplier's Check); adjacent rank | Λ=Γ_ℝ(s+2i)ζ(s+2i), poles −2i, 1−2i; n≠m: entire, so Z_RS continues to s=0 | sections state what is used; needs line omits them | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2, §AL.R.1 | yes | yes: orbit-function realization with its four laws; archimedean one-dimensionality and globalization comparison | |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.3.1.2, AL.R.1 | yes | yes: convergence and continuity; entire quotient with a nonzero test at each point; nonzero continuous adjacent functional; c_n>0 | |
| Layer 3 Dependencies | the same, and §AL.0.3 with (AL.0.3.1) | yes | yes | |
| §5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.3.1.4, AL.3.1.2, AL.R.1 | yes | yes: positive invariant pairing and Fourier identity for tempered inputs, characteristic zero | |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.3.1.4 | yes | yes: spherical value 1 and its conversion to ∏(1−q^(−j)), every q including 2 | |
| Layer 5 Dependencies | the same sections | yes | yes | |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3; in the route §§AL.3.5.3, AL.3.6.1 | yes | yes: unfolding to ∏Ψ_v for unitary cuspidal inputs over a number field; continuation, entire for n≠m | route sections absent from the needs line (C01) |
| §6.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3 | yes | yes for the local integrals; the global continuation comes through §6.1 and §AL.5.1.3 | C01 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3 | yes | yes | |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.R.1 | yes | yes | stray comma (N01) |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1–AL.3.2.3, AL.3.3.5–AL.3.3.7, AL.3.1.4, AL.3.3.11, AL.3.1.1, AL.3.8.1, AL.3.8.3, AL.R.1 | yes | yes, except "global unfolding", which is §AL.3.5.3 | C02 |
| §3.10 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes: admissibility, smooth duals and coefficients for the finite-place representations of the proposition | citation untouched by the change |
| §3.10 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes | yes: modulus character, Jacquet functors and normalized parabolic induction | citation untouched by the change |
| §3.10 | SmoothRepresentationsOfLocalGroups §SR.5.5 | yes | yes: unitary principal series of GL_k irreducible, tempered, generic, with k! Jacquet pieces (k=3 gives the 6 of the non-example Check) | citation untouched by the change; used by the Check |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: enhanced tempered correspondence for quadratic field extensions, characteristic zero, every rank; §3.10 specializes its prediction to E=F×F, where packets are singletons | citation untouched by the change |
| §3.10 | AutomorphicLFunctionsAndLocalFactors AL.3.3.11, AL.3.1.1 | yes | yes: tempered representations of GL_n(F) are generic (characteristic zero); dim Hom_N(π,ψ_N)≤1, nonarchimedean | citation untouched by the change; no sign before the ids (N02) |
| §3.10 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: Whittaker models and the generic unitary classification of GL_n over ℝ, ℂ; Casselman–Wallach globalization | citation untouched by the change |
| §3.11 | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 | yes | yes: smooth dual; normalized parabolic induction | citation untouched by the change |
| §3.11 | AutomorphicLFunctionsAndLocalFactors AL.3.3.11, AL.3.1.1 | yes | yes: finite-place genericity of tempered representations and Whittaker uniqueness | citation untouched by the change (N02) |
| §3.11 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: archimedean genericity on the globalizations | citation untouched by the change |
| §5.1a | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 | yes | yes: smooth dual and coefficients; parabolic induction | citation untouched by the change |
| §5.1a | NoncommutativeGeometry §N1 | yes | yes: Hausdorff completed projective tensor with its universal property for continuous bilinear maps, over ℝ and ℂ | citation untouched by the change; N1 is a layer, of which the tensor part is used |
| §5.1a | AutomorphicFormsOnReductiveGroups §2.7, §2.23, §§2.6–2.7 | yes | yes: Casselman–Wallach globalization and its topology; smooth contragredient with its continuous invariant pairing; archimedean genericity | citation untouched by the change |
| §5.1a | AutomorphicLFunctionsAndLocalFactors AL.4.2.6, AL.3.3.11, AL.3.1.1 | yes | yes: L_E(s,M_n⊗M_(n+1)) holomorphic and nonzero at 1/2 for bounded parameters, split E included; genericity | citation untouched by the change (N02) |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.4.6 | yes | yes: spherical matrix coefficients and Whittaker vectors for unramified groups, unramified unitary groups included, every p including 2 | citation untouched by the change |
| §5.3 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes: completed smooth factorization of a cuspidal π and local invariant pairings normalized at spherical vectors, for the global corollary | citation untouched by the change |
| §5.3 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5, AL.4.2.6 | yes | yes: signed Asai factors for quadratic étale E/F, dyadic F included; their regularity at s=1 and of L(s,η^i) at s=i | citation untouched by the change (N02) |
| §6.1 | AutomorphicLFunctionsAndLocalFactors AL.5.3.3, AL.5.1.3 | yes | yes: L_E(1/2,Π_a×Π_b) holomorphic, opposite-parity Asai values at 1 finite nonzero; mirabolic functionals with finite-S Asai normalization for the same Π_m | citation untouched by the change (N02) |
| §6.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes: factorization of the Petersson product on pure tensors with one constant c_π>0 | citation untouched by the change |
| §6.1 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4, 3.8–3.10 | yes | yes: L² decomposition by cuspidal data; relative characters; continuous cuspidal-support projections on S, C, T; Schwartz kernels, bounds and spectral expansion | citation untouched by the change |
| §6.1 | AdelicAlgebraicGroups §2.9 | yes | yes: Artin–Tate convergence factors and the resulting measures for connected reductive H over a number field | citation untouched by the change |
| §6.1a | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4, 3.8–3.10 | yes | yes: the spaces T, C, S, their χ-components and projections, as the statement of §6.1a names them | citation untouched by the change |
| §6.1a | AutomorphicLFunctionsAndLocalFactors AL.5.3.3, AL.5.1.3 | yes | yes: central and edge values; distinguished mirabolic functional β and its norm residue | citation untouched by the change (N02) |
| §6.1a | AdelicAlgebraicGroups §2.9 | yes | yes: the measures of the two periods | citation untouched by the change |
| §6.1a | AutomorphicSpectralTheory §§2.4, 2.14 | yes | yes: continuation and functional equations of Eisenstein series, regular on the unitary axis; GL_n isobaric sums | citation untouched by the change |
| Layer 3 Dependencies | ArtinRepresentations §§2.4, 6.3 | yes | yes, by its heading: higher-rank local constants and root numbers; orthogonal local constants | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | AutomorphicFormsOnReductiveGroups §§0.1a, 0.3, 2.6–2.7, 2.23 | yes | yes, by its heading: archimedean test functions; Schwartz functions on the group; generic unitary dual and globalization; smooth contragredients | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.4.3, AL.3.1.1, AL.3.3.11, AL.4.2.5 | yes | yes, by its heading: ε- and γ-factors of characters; archimedean epsilon factor; Whittaker uniqueness; tempered regularity and genericity; signed Asai factors | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | AutomorphicSpectralTheory §§2.26, 2.27 | yes | yes, by its heading: Ξ function and tempered matrix coefficients; Harish-Chandra Plancherel formula | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.1, 2.3, 2.6, 2.16, 4.12, 11.5 | yes | yes, by its heading: Lie orbital integrals and descent; real and p-adic character theory; Shalika germs; quasi-character transfer; enhanced tempered correspondence | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §2.9 | yes | yes, by its heading: signed hermitian forms over a local field | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | MetaplecticAutomorphicForms §§3.2a, 3.46, 3.47 | yes | yes, by its heading: split étale Hermitian spaces; mixed-model overlap estimates; real tempered theta lifts | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | NoncommutativeGeometry §N1 | yes | yes, by its heading: completed locally convex projective tensors | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | NonordinaryCMSpecialValues §1.3 | yes | yes, by its heading: the local Fröhlich–Queyrut theorem | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | ReductiveGroupsPartII §RG2.0a.4 | yes | yes, by its heading: Hermitian forms over quadratic étale algebras and unitary group schemes | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.2.2, SR.2.3, SR.3.3, SR.5.5 | yes | yes, by its heading: duals; parabolic induction; Whittaker functionals; tempered representations; unitary principal series of GL_k | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 3 Dependencies | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes | yes, by its heading: Rodier's heredity of genericity | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | AdelicAlgebraicGroups §2.9 | yes | yes, by its heading: Artin–Tate convergence factors and Gross's measures | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | AutomorphicFormsOnReductiveGroups §§2.6–2.7, 2.23, 4.8 | yes | yes, by its heading: genericity and globalization; smooth contragredients; completed smooth factorization and local pairings | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.3.11, AL.3.1.1, AL.4.2.5, AL.4.2.6, AL.5.3.3 | yes | yes, by its heading: tempered genericity; Whittaker uniqueness; signed Asai factors and their edge regularity; central and edge values | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes, by its heading: generic global classification of unitary groups | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | NoncommutativeGeometry §N1 | yes | yes, by its heading: completed projective tensors | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 5 Dependencies | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.2.2, SR.4.6 | yes | yes, by its heading: duals; parabolic induction; spherical matrix coefficients and Whittaker vectors, every residue characteristic | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | AdelicAlgebraicGroups §2.9 | yes | yes, by its heading: Artin–Tate convergence factors | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes, by its heading: completed smooth factorization, local pairings, uniform decay | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.4.2.5, AL.5.1.3, AL.5.3.3 | yes | yes, by its heading: signed Asai factors; mirabolic functionals and norm residues; central and edge values | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | AutomorphicSpectralTheory §§0.52, 2.4, 2.14, 2.27, 3.1–3.2, 6.4–6.5 | yes | yes, by its heading: convolution operators; Eisenstein continuation; isobaric sums; Plancherel formula; Arthur truncation; automorphic and truncated kernels | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 2.15a, 3.1, 3.3–3.4, 3.8–3.10, 4.3, 5.3, 5.8 | yes | yes, by its heading: symbol algebras and pullback; cuspidal data; relative characters; support projections; Schwartz kernels; multipliers; isolation | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |
| Layer 6 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§4.13, 4.15, 4.16, 6.31, 11.6, 11.15 | yes | yes, by its heading: Jacquet–Rallis fundamental lemma, transfer at finite and archimedean places, geometric comparison; global classification; local relative characters | untouched citation, collected from the needs of the layer's sections; heading resolved on main and its title compared with the gloss |

- Source locators checked against the text: 0; the diff changes no source locator and no statement, and the sampled targets it touches (§§3.10, 5.1a, 5.3) change only in their citations of the supplier, which were resolved instead.
- Cross-roadmap citations resolved: 15 sections of AutomorphicLFunctionsAndLocalFactors (§§AL.R.1, AL.3.1.1, AL.3.1.2, AL.3.1.4, AL.3.2.1–AL.3.2.3, AL.3.3.5–AL.3.3.7, AL.3.3.11, AL.3.5.3, AL.3.6.1, AL.3.8.1, AL.3.8.3), each a heading at this head with the title the README gives it; the needs of §§AL.5.1.3 and AL.5.3.3 read for C01. No citation of the bare §AL.3 remains.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks: all passed in the worker's run. Dependency check rerun: `depcheck: 50 roadmaps, 183 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 7bd439154ab7`. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: the title and description agree with the head for this folder (whole-layer §AL.3 citations replaced by the sections used); nothing changes outside the roadmap folders the pull request names.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the change adds no object).

Source independence: changed passages only; the diff adds citations and no prose taken from a source (20 changed lines compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read (first question; untouched text).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
