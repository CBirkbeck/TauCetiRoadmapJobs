# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at c636189)
**Verdict:** accepted

**Summary.** An incremental re-review of 50 changed lines since `d4282c2`, all in the README and all citations of AutomorphicLFunctionsAndLocalFactors: the remaining single sections take a `§` sign, the doubled forms "§AL.x Title (AL.x)" become "§AL.x (gloss)", and the Dependencies paragraphs of Layers 3 and 5 now list §§AL.3.2.1–AL.3.2.3, §AL.0.3.1 and §AL.3.3.6 as their sections' `*Needs:*` lines do. The previous small correction and both format notes are repaired; every section the changed lines cite exists at this head and states what is used. Accepted: no finding, no small correction, one format note, not blocking. Nothing new is left for a human to decide.

## N01 — Three mentions in the prose of §3.1 keep the bare form

In the route of §3.1 (line 452) the first mention now reads "AutomorphicLFunctionsAndLocalFactors §AL.1.3.1", while later in the same paragraph "at E=ℂ, AL.1.3.1" and "AL.1.3.1 (3.29) with AL.1.4.3" stand without a sign. They are prose, not a `*Needs:*` line, and the section's `*Needs:*` line lists both sections with the roadmap's name; they could take `§` for uniformity.

## Questions for the author

- The two questions of the earlier reviews stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (at `d4282c2`) had no finding. Its small correction and format notes:

- C01 — repaired: the Dependencies paragraph of Layer 3 reads "§§AL.3.2.1–AL.3.2.3 and AL.3.8.1 (local Rankin–Selberg integrals, convergence, …)" and "§AL.0.3.1 (local Schwartz–Bruhat spaces and tempered distributions)"; that of Layer 5 adds "§AL.3.3.6 (unramified Rankin–Selberg test)".
- N01 — repaired: no citation of the form "§AL.x Title (AL.x)" or "Title (AutomorphicLFunctionsAndLocalFactors §AL.x)" remains; §3.10, §5.1a and the contract write "§§AL.3.1.2 and AL.R.1 (Whittaker realization and archimedean Whittaker comparisons)".
- N02 — repaired: every `*Needs:*` line and Dependencies paragraph writes `§` or `§§` before the supplier's sections; three prose mentions in §3.1 remain (N01 above).

## Verified sound

The diff changes no statement; the rows are for statements the changed text cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract: "§AL.3.3.11 for finite-place tempered genericity and §AL.3.1.1 for local Whittaker uniqueness" (reworded) | GL₁; GL₂: Steinberg, trivial representation, complementary series | GL₁: N trivial, every character generic. GL₂: St infinite-dimensional, generic, tempered; trivial representation not generic, coefficient constant so not tempered; §AL.3.3.11 says tempered ⇒ generic, §AL.3.1.1 dim Hom_N ≤ 1 | the gloss matches both sections; no tempered non-generic instance | none |
| §3.1 route, E=ℂ: conjugate-orthogonal characters `(z/|z|)^κ`, κ even, have factor 1 (line now cites §AL.1.3.1 with a sign) | κ=0, 1, 2; e=i of trace zero | χ(e)²=(i^κ)²=(−1)^κ: κ=0 → 1, κ=2 → 1, κ=1 → −1 (conjugate-symplectic, excluded) | agrees with identity (b) | none |
| §6.1a `*Needs:*`: "§§AL.3.2.2–AL.3.2.3 (local convergence and the Rankin–Selberg local factor)" replaces the two separately named sections | the range's ends and what lies between | AL.3.2.2 "Local convergence and continuity" and AL.3.2.3 "The Rankin–Selberg local L-factor" are consecutive headings; the range holds exactly those two | same two suppliers as before | none |
| Layer 5 Dependencies: §AL.3.3.6 added | §5.3's needs line | §5.3 `*Needs:*` lists §AL.3.3.6; Ψ₀(s′,W°,W′°)=L(s′,π×π′) there, so λ/L=1 at spherical vectors | the paragraph now equals the union of its sections' needs for this supplier | none |
| §7.2 `*Needs:*` (sampled; sign added): §AL.5.3.3 (central and edge values) | adjacent ranks a−b=1; b=0 | §AL.5.3.3: completed `L_E(s,Π_a×Π_b)` holomorphic at 1/2, may vanish, equals 1 for b=0; opposite-parity Asai values at 1 finite and nonzero | what §7.2 uses for the quotient ℒ; the central value is never inverted | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d4282c2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes: conjugate-self-dual Weil–Deligne representations of sign ±1 over a quadratic étale E/F, signed Asai representations | sign added |
| §3.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1 and AL.1.4.3 | yes | yes: rank-one local ε- and γ-factors; the archimedean standard epsilon factor | sign added |
| §3.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5, §AL.1.3.1 | yes | yes, as for §3.1 | sign added |
| §3.10 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2 and AL.R.1 | yes | yes: the Whittaker realization; archimedean Whittaker comparisons | two citations merged into one |
| §3.11a | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11, §AL.3.1.1 | yes | yes: tempered representations of GL_n over a characteristic-zero local field are generic; `dim Hom_N(π,ψ_N)≤1`, independence of ψ | sign added in the route and the needs line |
| §4.3 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | sign added |
| §4.4 | AutomorphicLFunctionsAndLocalFactors §AL.5.3.3 | yes | yes: central value holomorphic, Asai and Hecke edge values finite and nonzero | sign added |
| §5.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5, §AL.4.2.6, §AL.5.3.3 | yes | yes: §AL.4.2.6 gives holomorphy and nonvanishing of the signed Asai factors at 1 and of `L_F(i,η^i)`, dyadic, ramified, split and archimedean included | sign added |
| §5.1a (route) | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2 and AL.R.1 | yes | yes | merged |
| §6.1a | AutomorphicLFunctionsAndLocalFactors §AL.5.3.3, §AL.5.1.3, §§AL.3.2.2–AL.3.2.3 | yes | yes: §AL.5.1.3 states distinguished mirabolic functionals and the Asai residues for isobaric inductions of distinct conjugate-self-dual cuspidal constituents | range of two consecutive sections |
| §6.5 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | sign added |
| §7.2 | AutomorphicLFunctionsAndLocalFactors §AL.5.3.3 | yes | yes | sign added |
| Dependencies of Layers 2–7 | the sections above, with §AL.0.3.1, §§AL.3.2.1–AL.3.2.3, §AL.3.8.1, §AL.3.8.3, §AL.3.3.6, §AL.3.1.4 | yes | yes; each is on a `*Needs:*` line of its layer | Layer 3 and 5 paragraphs now match their sections |
| Supplier contracts (AutomorphicFormsOnReductiveGroups, ArtinRepresentations, NonordinaryCMSpecialValues, AutomorphicLFunctionsAndLocalFactors) | §AL.3.3.11, §AL.3.1.1, §AL.1.3.1 | yes | yes | sign added; the §AL.3.3.11 sentence reworded |
| §3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: tempered representations of all `U(V)` of rank n ↔ pairs `(φ, η)`, `η` a character of `S_φ`, `η(z_φ)` fixing the form; characteristic zero, archimedean included | unchanged item of the changed needs line |
| §3.1 | ModularityAndLanglandsExtensions §3.13 | yes | yes for what the text uses: `S_ϱ=π₀(Cent(ϱ)/Z(Ĝ°)^Γ)` for quasi-split classical groups, compared in §3.1 with `A_φ/⟨z_φ⟩`; the supplier states it at nonarchimedean places | unchanged item |
| §3.1 | ArtinRepresentations §2.4 and §6.3 | yes | yes: higher-rank local constants `ε(V,ψ,dx)` over a nonarchimedean characteristic-zero field; orthogonal local constants | unchanged item |
| §3.1 | NonordinaryCMSpecialValues §1.3 | yes | yes: `ε(1/2,χ,ψ_E)=χ(Δ)` for `χ` trivial on `F^×`, `Tr Δ=0`, any characteristic-zero local `F` | unchanged item |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: property (d), change of Whittaker datum multiplies `η` by `a_i ↦ ω_{E/F}(a)^{dim M_i}` for even n | unchanged item |
| §3.2 | ArtinRepresentations §2.4 | yes | yes, as for §3.1 | unchanged item |
| §3.10 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.11 and AL.3.1.1 | yes | yes: finite-place tempered ⇒ generic; Whittaker uniqueness | unchanged item |
| §3.10 | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2, §SR.5.5 | yes | yes: smooth duals; normalized parabolic induction; unitary principal series of `GL_k` irreducible, tempered, generic | unchanged items |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: its last clause, for `E=F×F` the group is `GL_n(F)` with the singleton correspondence | unchanged item |
| §3.10 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: generic irreducibles of real `GL_n` are the irreducible inductions from essentially tempered blocks; smooth Fréchet globalization | unchanged item |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.2.3 and AL.3.8.1, §AL.3.8.3, §§AL.3.3.11 and AL.3.1.1, §§AL.3.1.2 and AL.R.1 | yes | yes: local Rankin–Selberg integrals, convergence and factor; normalized adjacent-rank period; Haar conversion; genericity; Whittaker realization | last item merged from two citations |
| §3.11 | SmoothRepresentationsOfLocalGroups §SR.0.4 and §SR.2.2 | yes | yes: smooth duals, parabolic induction | unchanged item |
| §3.11 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes, as for §3.10 | unchanged item |
| §3.11a | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2, §SR.2.3, §SR.3.3 | yes | yes: duals, induction, Whittaker functionals, square-integrable and tempered representations | unchanged items |
| §3.11a | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes | yes: `dim Hom_U(i_P σ,ψ)=dim Hom_(U∩M)(σ,ψ)` for σ admissible of finite length, G quasi-split | unchanged item |
| §4.3 | EndoscopicTransferAndUnitaryTraceComparison §11.5, §11.6 | yes | yes: local correspondence; generic global parameters `⊞Π_i`, strong base change, any quadratic `E/F` | unchanged items |
| §4.4 | EndoscopicTransferAndUnitaryTraceComparison §11.6, §11.5 | yes | yes: multiplicity-one `ψ`-part cut out by the product of local characters on `S_ψ` | unchanged items |
| §5.1 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes: base change of the generic parameter, whose Asai signs fix the adjoint factor | unchanged item |
| §5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.2.3 and AL.3.8.1, §AL.4.2.6, §AL.3.8.3, §AL.3.1.4, §§AL.3.3.11 and AL.3.1.1, §§AL.3.1.2 and AL.R.1 | yes | yes; §AL.3.1.4 is the invariant Whittaker pairing with its Fourier identity | needs line unchanged; the route's citation merged to match it |
| §5.1a | SmoothRepresentationsOfLocalGroups §SR.0.4 and §SR.2.2 | yes | yes | unchanged item |
| §5.1a | NoncommutativeGeometry §N1 | yes | yes: Layer N1 opens with the completed locally convex projective tensor product | unchanged item; cites a layer for its first unit |
| §5.1a | AutomorphicFormsOnReductiveGroups §2.7, §2.23, §§2.6–2.7 | yes | yes: SF representations; smooth contragredient and its continuous invariant pairing; archimedean genericity | unchanged items |
| §6.1a | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4 and 3.8–3.10 | yes | yes: cuspidal data on `[G]`; relative characters of Schwartz functions; cuspidal-support projections; Schwartz kernels, uniform bounds, spectral expansion | unchanged item |
| §6.1a | AdelicAlgebraicGroups §2.9 | yes | yes: Artin–Tate convergence factors and Gross's measures | unchanged item |
| §6.1a | AutomorphicSpectralTheory §§2.4, 2.14 | yes | yes: continuation and functional equations of Eisenstein series; `GL_n` isobaric sums | unchanged item |
| §6.5 | EndoscopicTransferAndUnitaryTraceComparison §4.16, §11.15, §11.6 | yes | yes: archimedean Jacquet–Rallis transfer on Schwartz spaces; `I_Π(f′)=κ_{h,ψ}J_σ(f_h)` for tempered distinguished σ; global classification | unchanged items |
| Layer 2 Dependencies | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2, §SR.3.5, §SR.5.6; NoncommutativeGeometry §N1; AutomorphicFormsOnReductiveGroups §2.7, §2.23, §0.1a, §2.11, §2.24; ReductiveGroups Layers 0, 3 and 7; AutomorphicSpectralTheory §2.26 | yes | each heading opened and its subject is the paragraph's gloss; unchanged items, as on the layer's needs lines | only the §AL.0.3.1 item changed |
| Layer 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.5, §§2.1, 2.3, 2.6 and 2.16, §4.12; ArtinRepresentations §§2.4 and 6.3; NonordinaryCMSpecialValues §1.3; SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2, §SR.5.5, §SR.2.3, §SR.3.3; SmoothRepresentationsOfLocalGroupsPartII §3.7; NoncommutativeGeometry §N1; AutomorphicFormsOnReductiveGroups §2.7, §2.23, §§0.1a, 0.3, §§2.6–2.7; AutomorphicSpectralTheory §2.26, §2.27; ReductiveGroupsPartII §RG2.0a.4; GeometryOfNumbersAndQuadraticArithmetic §2.9; MetaplecticAutomorphicForms §3.2a, §3.46, §3.47 | yes | the first five roadmaps as in the rows above; for the others each heading opened and its subject is the gloss | only the AutomorphicLFunctionsAndLocalFactors items changed |
| Layer 4 Dependencies | GlobalNumberFields Layers 4–6 and 8; RestrictedProducts Layers 0–3; AdelicAlgebraicGroups §2.9; AutomorphicFormsOnReductiveGroups §4.8; EndoscopicTransferAndUnitaryTraceComparison §11.5, §11.6 | yes | headings opened (the first two are completed roadmaps); subjects match | only the AutomorphicLFunctionsAndLocalFactors items changed |
| Layer 5 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.6; SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2, §SR.4.6; NoncommutativeGeometry §N1; AutomorphicFormsOnReductiveGroups §2.7, §2.23, §§2.6–2.7, §4.8; AdelicAlgebraicGroups §2.9 | yes | headings opened; §SR.4.6 is spherical matrix coefficients and Whittaker vectors in every residue characteristic | only the AutomorphicLFunctionsAndLocalFactors items changed |
| Layer 6 Dependencies | AutomorphicFormsOnReductiveGroups §4.8; AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4 and 3.8–3.10, §§0.5, 0.11, 4.3, 5.3 and 5.8; AdelicAlgebraicGroups §2.9; AutomorphicSpectralTheory §§2.4, 2.14, §§3.1–3.2, §§6.4–6.5, §2.27, §0.52; EndoscopicTransferAndUnitaryTraceComparison §6.31, §4.15, §4.16, §4.13, §11.6, §11.15 | yes | headings opened; subjects match the glosses | only the AutomorphicLFunctionsAndLocalFactors items changed |
| Layer 7 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §11.6; AdelicAlgebraicGroups §2.9; AutomorphicLFunctionsAndLocalFactors §AL.5.3.3 | yes | yes | sign added on the last |

- Source locators checked against the text: 0 new; the diff changes no source locator. Of the sampled targets only §7.2 lies in a changed passage, and its change is the sign on its supplier citation (row above).
- Cross-roadmap citations resolved: the 46 rows above; 18 section headings of AutomorphicLFunctionsAndLocalFactors opened at this head (that folder is unchanged since `d4282c2`), and §§AL.3.3.11, AL.3.1.1, AL.4.2.5, AL.4.2.6, AL.5.1.3 and AL.5.3.3 read in full. Of the other suppliers, 72 section or layer headings in 17 roadmaps were opened at this head, and the statements of the 28 sections cited by the changed sections' `*Needs:*` lines were read.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks: all passed in the worker's run. Dependency check rerun: `depcheck: 51 roadmaps, 186 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 7bd439154ab7`. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head for this folder (section-level citations of AutomorphicLFunctionsAndLocalFactors, no heading or declaration changed); since `d4282c2` the other changes are in ModularityAndLanglandsExtensions and TwistedAutomorphicDescents, folders of this pull request with reviews of their own.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the change adds no object).

Source independence: changed passages only; the 25 changed lines hold citations of roadmap sections with glosses of a few words and no prose taken from a source (25 passages compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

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
