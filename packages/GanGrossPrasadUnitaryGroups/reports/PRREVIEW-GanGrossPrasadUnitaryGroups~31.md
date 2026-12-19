# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at d4282c2)
**Verdict:** accepted

**Summary.** An incremental re-review of 28 changed lines since `5a7bc3d`, all in the README: the remaining citations of AutomorphicLFunctionsAndLocalFactors on the `*Needs:*` lines and routes of §§2.1a, 3.2a, 3.10, 3.11, 5.1a, 5.3 and 6.1 and in the supplier contract take the form "§id (gloss)", §§3.11 and 5.1a now list §AL.3.2.1, and §5.3 lists §AL.3.3.6. The previous small correction is repaired, and every section the changed lines cite exists at this head and states what is used. Accepted: no finding, one small correction and two format notes, none blocking. Nothing new is left for a human to decide.

## C01 — The Dependencies paragraphs of Layers 3 and 5 do not list the sections their `*Needs:*` lines now cite

The `*Needs:*` lines of §§3.11 and 5.1a now cite "AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.2.3 and AL.3.8.1" (lines 786 and 986) and that of §5.3 cites §AL.3.3.6 (line 1040), but the Dependencies paragraphs of Layer 3 (line 828) and Layer 5 (line 1110) still read "§§AL.3.2.2, AL.3.2.3 and AL.3.8.1" and name neither §AL.3.2.1 nor §AL.3.3.6. The Layer 3 paragraph also keeps "§AL.0.3 The local Schwartz–Bruhat space S(F), … (AL.0.3.1)", the whole group, where §3.2a now cites §AL.0.3.1. A reader who takes a layer's suppliers from its Dependencies paragraph gets a list that differs from the one its sections state. The order of work is unaffected: §AL.3.8.1 already rests on §AL.3.3.6, and §AL.3.2.2 on §AL.3.2.1.

Smallest change: in line 828 write "§§AL.3.2.1–AL.3.2.3 and AL.3.8.1" and "§AL.0.3.1 (local Schwartz–Bruhat spaces and tempered distributions)"; in line 1110 write "§§AL.3.2.1–AL.3.2.3 and AL.3.8.1" and add "§AL.3.3.6 (unramified Rankin–Selberg test)".

## N01 — A few citations keep the older doubled form

The form "§AL.x Title (AL.x)" or "Title (… §AL.x)" remains in the `*Needs:*` line of §3.10 (line 762, "Representation prerequisites, Archimedean Whittaker comparisons (…§AL.R.1)", which §§3.11 and 5.1a now write "§§AL.3.1.2 and AL.R.1"), in the route of §5.1a (line 980, "its Archimedean Whittaker comparisons (…§AL.R.1)"), in the Dependencies paragraphs of Layers 3, 5 and 6 (lines 828, 1110, 1162), and in the contract (line 1596, "§AL.3.3.11 Regularity of tempered local factors on the right half-plane (AL.3.3.11)" and "Local Whittaker uniqueness (…§AL.3.1.1)"). They could take the form the changed lines now have.

## N02 — Single sections of the same supplier still stand without a sign outside the changed lines

The changed `*Needs:*` lines now write `§` throughout. Elsewhere "AutomorphicLFunctionsAndLocalFactors AL.4.2.5", "AL.4.2.6", "AL.5.3.3", "AL.5.1.3", "AL.1.3.1 and AL.1.4.3", "AL.3.3.11" and "AL.3.1.1" remain without one: on the `*Needs:*` lines of §§3.1, 3.2, 4.3, 4.4, 5.1, 6.1a and 7.2 and in the Dependencies paragraphs of Layers 3 to 7 (for example lines 464, 502, 894, 922, 962, 1367). They could take `§` or `§§`.

## Questions for the author

- The two questions of the earlier reviews stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (at `5a7bc3d`) had no finding. Its small correction and format notes:

- C01 — repaired: the contract reads "Use §AL.3.1.2 for Whittaker realizations, §§AL.3.2.1–AL.3.2.3 for the local Rankin–Selberg integrals and factors in §§3.11 and 5.1a, and §AL.3.3.6 for the spherical test in §5.3"; those sections' `*Needs:*` lines list them. The Dependencies paragraphs lag (C01 above).
- N01 — partly repaired: the `*Needs:*` lines of §§2.1a, 3.2a, 3.11, 5.1a, 5.3 and most of the contract are fixed; some doubled forms remain (N01 above).
- N02 — partly repaired: the lines of §§3.10, 3.11, 5.1a, 5.3 and 6.1 have the signs; other lines do not (N02 above).

## Verified sound

The diff changes no statement; the rows are for statements the changed text cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.3 route: "normalized spherical value 1 from §AL.3.3.6" (new clause) | adjacent ranks n, n+1; conductor-zero ψ; spherical W° with value 1 at 1 | §AL.3.3.6: Ψ₀(s′,W°,W′°)=L(s′,π×π′); s′=s+1/2 gives λ(s,W°)=L(s+1/2), so λ/L=1, the value §AL.3.8.1 states | agree | none |
| §§3.11, 5.1a: λ(s)=Ψ₀(s+1/2) of §AL.3.2.1 (newly in their needs) | n−m=1, j=0 | Ψ₀ exponent of `|det g|` is s′−(n−m)/2=s′−1/2; j=0 so no `Mat_{j,m}` integral; s′=s+1/2 gives exponent s, as in λ_v(s,W) | agree | none |
| §5.3 with §AL.3.8.3: value 1 becomes c_n=vol(GL_n(O_K)) | κ=1; n=1, q=2; n=2, q=2 | n=1: 1−1/2=1/2=vol(O^×); n=2: (1/2)(3/4)=3/8=#GL₂(𝔽₂)/2⁴=6/16 | agree with the contract's Checks | none |
| Contract: "§§AL.3.2.1–AL.3.2.3 … in §§3.11 and 5.1a, and §AL.3.3.6 … in §5.3" | each named section's `*Needs:*` line | §3.11 line 786 and §5.1a line 986 list §§AL.3.2.1–AL.3.2.3; §5.3 line 1040 lists §AL.3.3.6; §§AL.3.3.5, AL.3.3.7 cited nowhere | sentence true at this head | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5a7bc3d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§2.1a, 3.2a | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes: `S(F)` (locally constant compactly supported functions, or Mathlib's `SchwartzMap`), tempered distributions, the `F^×`-action | either characteristic and ℝ, ℂ |
| §§3.10, 3.11, 5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.11 and AL.3.1.1 | yes | yes: tempered regularity with its genericity clause; local Whittaker uniqueness | sign added |
| §§3.11, 5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.2.3 and AL.3.8.1 | yes | yes: the integrals Ψ_j, convergence and continuity, the local factor, the entire normalized quotient | range covers AL.3.2.1, AL.3.2.2, AL.3.2.3, all present |
| §§3.11, 5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2 and AL.R.1 | yes | yes: Whittaker realization; archimedean Whittaker comparisons | — |
| §5.1a | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3 and AL.3.8.1 (route), §AL.4.2.6, §AL.3.1.4 | yes | yes: local factor, normalized period, edge regularity, invariant Whittaker pairing and Fourier identity | — |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes | yes: `Ψ₀(s,W°,W′°)=L(s,π×π′)` for finite F, ψ of conductor O, spherical vectors with value 1 | hypotheses match §5.3's conductor-zero character |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5, §AL.4.2.6, §AL.3.1.4 | yes | yes (as in the previous review; only the sign and gloss changed) | — |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §AL.5.3.3, §AL.5.1.3 | yes | yes: central and edge values; distinguished mirabolic functionals and norm residues | sign added |
| Supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2, §§AL.3.2.1–AL.3.2.3, §AL.3.3.6, §AL.R.1, §AL.3.1.4, §AL.3.2.1 | yes | yes | each is now cited by a section's needs |
| §2.1a | AutomorphicFormsOnReductiveGroups §§0.1a, 2.7 and §2.23 | yes | yes: archimedean test functions with their fixed-support topology; smooth Fréchet representations of moderate growth and globalization; smooth contragredients and equivariant bilinear forms | unchanged by the diff; on main |
| §2.1a | SmoothRepresentationsOfLocalGroups §SR.0.4 and §SR.2.2 | yes | yes: admissibility, smooth duals and coefficients; modulus character, Jacquet functors and parabolic induction | unchanged by the diff; on main |
| §2.1a | ReductiveGroups Layers 0, 3 and 7 | yes | yes: points of the group, closed subgroups and quotients, Borel subgroups, parabolics and Levi decompositions | whole layers, as before the diff |
| §3.2a | AutomorphicFormsOnReductiveGroups §§0.1a, 0.3 | yes | yes: archimedean test functions; Schwartz functions on the group with their seminorms | unchanged by the diff |
| §3.2a | AutomorphicSpectralTheory §2.26 | yes | yes: Harish-Chandra's Ξ function and tempered matrix coefficients, local field of characteristic zero | read at this head, which the pull request changes |
| §3.10 | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 and §SR.5.5 | yes | yes: smooth dual, parabolic induction, unitary principal series of GL_k | §SR.5.5 is for finite extensions of ℚ_p, the finite places where §3.10 uses it |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: tempered representations of all U(V) of rank n ↔ pairs (φ, η), characteristic zero, archimedean or not, p = 2 included | read at this head, which the pull request changes |
| §3.10 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: the generic unitary dual at the archimedean places; Casselman–Wallach globalizations | gloss "archimedean genericity" added |
| §3.11 | SmoothRepresentationsOfLocalGroups §SR.0.4 and §SR.2.2 | yes | yes: smooth dual and parabolic induction | — |
| §3.11 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: as for §3.10 | — |
| §3.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.8.3 | yes | yes: `dg^d=c_n dg^AL`, `c_n=κ^(n²)∏(1−q^(−j))`, and λ(s,W) in `dḡ^d` is c_n times the supplier's | — |
| §5.1a | SmoothRepresentationsOfLocalGroups §SR.0.4 and §SR.2.2 | yes | yes: smooth dual and parabolic induction | — |
| §5.1a | NoncommutativeGeometry §N1 | yes | yes: completed locally convex projective tensor products over ℝ or ℂ (the part "N1.Tensor") | on main |
| §5.1a | AutomorphicFormsOnReductiveGroups §2.7, §2.23 and §§2.6–2.7 | yes | yes: globalization, smooth contragredient pairing, archimedean genericity | — |
| §5.1a | AutomorphicLFunctionsAndLocalFactors §AL.3.8.3 | yes | yes: the c_n conversion of the route | — |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.4.6 | yes | yes: spherical matrix coefficients and Whittaker vectors of unramified groups, every p including 2, unramified unitary groups included | covers §5.3's nonsplit dyadic case |
| §5.3 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes: completed smooth factorization, local invariant pairings, uniform decay, for every number field and inner form | used for the global corollary only, as the line says |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3 and AL.3.8.1, §AL.3.8.3 | yes | yes: convergence, local factor, normalized period with spherical value 1, c_n conversion | — |
| §6.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes: as for §5.3 | — |
| §6.1 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4 and 3.8–3.10 | yes | yes: cuspidal data on the full quotient; relative characters of Schwartz functions; cuspidal-support projections; Schwartz kernels, uniform bounds, spectral expansion | §§3.4, 3.9, 3.10 are bold-label units; on main |
| §6.1 | AdelicAlgebraicGroups §2.9 | yes | yes: Gross's local factors, hyperspecial volumes and Artin–Tate convergence factors for a connected reductive group over a number field | on main |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3 and AL.3.8.1, §AL.3.8.3, §§AL.3.5.3 and AL.3.6.1 | yes | yes: local theory as above; global unfolding to `∏_v Ψ_v(s)`; continuation and the pole criterion for unitary cuspidal pairs | — |

- Source locators checked against the text: 0 new; none of the sampled targets (2.3, 2.4, 2.6, 3.1, 3.2, 3.3, 3.5, 4.1, 4.2, 5.4, 6.2, 6.3a, 6.5, 7.1, 7.2) lies in a changed passage, and the diff changes no source locator.
- Cross-roadmap citations resolved: the 31 rows above; 22 section headings of AutomorphicLFunctionsAndLocalFactors and 26 of the other eight suppliers (AutomorphicFormsOnReductiveGroups, SmoothRepresentationsOfLocalGroups, ReductiveGroups, AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, EndoscopicTransferAndUnitaryTraceComparison, NoncommutativeGeometry, AdelicAlgebraicGroups) opened at this head.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks: all passed in the worker's run. Dependency check rerun: `depcheck: 51 roadmaps, 186 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 7bd439154ab7`. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head for this folder; the roadmap does not cite AnalyticNumberTheoryPartII; since `5a7bc3d` only this folder's README changed.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the change adds no object).

Source independence: changed passages only; the 14 changed lines hold citations of roadmap sections with glosses of a few words and no prose taken from a source (14 passages compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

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
