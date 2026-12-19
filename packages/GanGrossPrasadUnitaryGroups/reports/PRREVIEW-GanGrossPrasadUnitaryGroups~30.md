# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 5a7bc3d)
**Verdict:** accepted

**Summary.** An incremental re-review of 34 changed lines since `0aacbae`, all in the README: the citations of AutomorphicLFunctionsAndLocalFactors on the `*Needs:*` lines, routes and Dependencies of §§3.10, 3.11, 5.1a, 5.3 and 6.1 and in the supplier contract are rewritten as section lists with a short gloss, and the contract's opening sentences now name the sections the layers use. All five small corrections of the previous review are repaired, and every section the changed lines cite exists at this head and states what is used. Accepted: no finding, one small correction and two format notes, none blocking. Nothing new is left for a human to decide.

## C01 — The contract still names §AL.3.2.1 and §§AL.3.3.5–AL.3.3.7, which no section lists among its needs

The second sentence of "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 1592) reads "Use §§AL.3.1.2, AL.3.2.1–AL.3.2.3 and AL.3.3.5–AL.3.3.7 for Whittaker realizations, local Rankin–Selberg integrals and test vectors". §§AL.3.3.5, AL.3.3.6 and AL.3.3.7 occur nowhere else in the README, and §AL.3.2.1 only in the contract (lines 1598 and 1600), although §§3.11 and 5.1a identify their λ(s) with its `Ψ₀(s+1/2)`. The order of work is unaffected, since §AL.3.8.1, which those sections list, itself needs §§AL.3.3.5 and AL.3.3.6. A reader of the contract cannot tell which layer uses the test vectors.

Smallest change: add `AutomorphicLFunctionsAndLocalFactors §AL.3.2.1` to the `*Needs:*` lines of §§3.11 and 5.1a, and either add §AL.3.3.6 to that of §5.3 (the spherical value) and drop §§AL.3.3.5 and AL.3.3.7 from the sentence, or say in the sentence which sections use them.

## N01 — A few citations keep the older doubled form

After this change the form "§AL.x Title (AL.x)" remains in: the route of §5.1a (line 980, "§AL.3.2.3 The Rankin–Selberg local L-factor (AL.3.2.3) and The normalized adjacent-rank period (…§AL.3.8.1)"); the `*Needs:*` lines of §§5.1a and 5.3 ("§AL.3.1.4 The invariant Whittaker pairing and its Fourier identity (AL.3.1.4)"); the `*Needs:*` lines of §§2.1a and 3.2a ("§AL.0.3 The local Schwartz–Bruhat space … (AL.0.3.1)", where the contract now says §AL.0.3.1); and the contract ("are The invariant Whittaker pairing and its Fourier identity (AL.3.1.4)", "The local Rankin–Selberg integrals (AL.3.2.1)", "Representation prerequisites, Archimedean Whittaker comparisons (…§AL.R.1)"). They could take the form the other lines now have.

## N02 — Some sections of the same supplier still stand without a sign on `*Needs:*` lines

The contract sentence now writes `§` throughout; on the `*Needs:*` lines "AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.1.1" (§§3.10, 3.11, 5.1a), "AL.4.2.5" and "AL.4.2.6" (§§5.1a, 5.3), and "AL.5.3.3" and "AL.5.1.3" (§6.1) could take `§` or `§§`.

## Questions for the author

- The two questions of the earlier reviews stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (at `0aacbae`) had no finding. Its small corrections and format notes:

- C01 — repaired: the contract sentence no longer names AnalyticNumberTheoryPartII §5.3g nor §§AL.1.3.2, AL.4.2.1, AL.4.2.4, AL.5.1.2, AL.5.3.2; it keeps §§AL.1.3.1, AL.1.4.3, AL.4.2.5, AL.4.2.6, AL.5.1.3, AL.5.3.3.
- C02 — repaired: "Use §AL.0.3.1 for local Schwartz–Bruhat spaces, their self-dual Fourier transforms and tempered distributions in §§2.1a and 3.2a".
- C03 — repaired: "… local Rankin–Selberg integrals and test vectors, and §§AL.3.5.3 and AL.3.6.1 for global unfolding and continuation in §6.1".
- C04 — repaired: the `*Needs:*` line of §6.1 lists "AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3 and AL.3.6.1 (global unfolding and continuation)"; the section check reports no cycle.
- C05 — repaired: the roadmap no longer cites AnalyticNumberTheoryPartII, so the description leaves no new supplier unstated.
- N01 — partly repaired: "Import §§AL.3.2.2, AL.3.2.3 and AL.3.8.1 for …" and "§§AL.3.1.2 and AL.R.1 own" are fixed; some doubled forms remain (N01 above).
- N02 — partly repaired: the contract sentence has the signs; the `*Needs:*` lines do not (N02 above).

## Verified sound

The diff changes no statement; the rows are for statements the changed text cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §AL.3.8.3: `dg^d=c_n dg^AL`, `c_n=κ^(n²)∏(1−q^(−j))` (cited in §§3.11, 5.1a, 5.3, 6.1) | ν(ψ)=0; n=1, q=2; n=2, q=2 | κ=1; n=1: vol(O^×)=1/2; n=2: (1/2)(3/4)=3/8 and #GL₂(𝔽₂)/2⁴=6/16=3/8 | agree with §5.3's "value 1 becomes c_n" | none |
| §AL.3.8.1 against the README's λ(s)=Ψ₀(s+1/2) (contract, line 1598) | exponent of `|det h|` | Ψ₀(s′) has exponent s′−1/2; s′=s+1/2 gives s, the exponent of λ_v(s,W) in §AL.3.8.1 | agree | none |
| §AL.3.5.3 at adjacent rank (new in §6.1's needs) | n−m=1 | projection factor `|det|^(−(n−m−1)/2)` has exponent 0: no projection; integrand `|det|^(s−1/2)` at s+1/2 gives `|det|^s`, as in Z_RS(s,W) | agree | none |
| §AL.3.6.1: Λ(s,π_n×π_m) entire for n≠m (new in §6.1's needs) | ranks n, n+1; equal ranks | n≠n+1, so each constituent pair factor is entire and Z_RS(0,W) is a value, not a residue; n=m would allow poles at 0, 1 | covers the use, constituent by constituent | none |
| §5.3 (sampled; only its citations changed): `∫_H B(σ(t)x,x)dt=C·vol(K_W)B(x,x)` | split case, n=1, q=2, conductor-zero ψ | zhang-period (3.26): λ(s,W°)=vol(K_n)·L(s+1/2); with dg^d, vol=1/2; harris Theorem 2.12 gives the value Δ·𝓛(1/2) outside S | agree with the source locators | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.11, 5.1a, 5.3, 6.1; Dependencies of Layers 3, 5, 6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.2, AL.3.2.3, AL.3.8.1 | yes | yes: convergence and continuity, the local Rankin–Selberg factor, the entire normalized quotient with spherical value 1 | generic irreducible inputs, opposite characters |
| §§3.11, 5.1a, 5.3, 6.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.8.3 | yes | yes: c_n and the (a/b) rescaling law, every local field, q=2 included | — |
| §§3.10, 3.11, 5.1a | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 and §AL.R.1 | yes | yes: Whittaker realization; archimedean Whittaker comparisons | — |
| §§3.10, 3.11, 5.1a | AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.1.1 | yes | yes: tempered regularity on the right half-plane; local Whittaker uniqueness | no sign (N02) |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3 and AL.3.6.1 | yes | yes: unfolding to `∏_v Ψ_v(s)` and continuation, for unitary cuspidal pairs over a number field | applied to the cuspidal constituents of Π_n, Π_(n+1), as §AL.5.1.3 does |
| §6.1 | AutomorphicLFunctionsAndLocalFactors AL.5.3.3, AL.5.1.3 | yes | yes: central and edge values; distinguished mirabolic functionals and norm residues for the same induced Π_m | no sign (N02) |
| §§5.1a, 5.3 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5, AL.4.2.6, §AL.3.1.4 | yes | yes: signed Asai factors, edge regularity, invariant Whittaker pairing | — |
| §§3.10, 3.11, 5.1a | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 (and §SR.5.5 in §3.10, §SR.4.6 in §5.3) | yes | yes (unchanged text; headings confirmed for SR.0.4, SR.2.2) | — |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes: enhanced tempered local correspondence for pure inner forms | unchanged text |
| §§3.10, 3.11, 5.1a, 5.3, 6.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7, §2.23, §4.8 | yes | yes: generic unitary dual, smooth Fréchet globalization, contragredients, completed factorization | unchanged text |
| §6.1 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4, 3.8–3.10; AdelicAlgebraicGroups §2.9 | yes | yes (unchanged text; headings confirmed) | — |
| 5.1a | NoncommutativeGeometry §N1 | yes (on `main`: layer "N1. Universal differential forms and cyclic complexes", section N1.Tensor) | yes: Hausdorff completed projective tensor of Hausdorff locally convex spaces over ℝ or ℂ, canonical bilinear map with dense algebraic image, lift of continuous bilinear maps | unchanged text; the section used is N1.Tensor; NoncommutativeGeometry names this roadmap among N1's consumers |
| Supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes: `S(F)`, tempered distributions, the Fourier transform for the self-dual measure of ψ | cited by §§2.1a, 3.2a |
| Supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1, §§AL.3.3.5–AL.3.3.7 | yes | yes: local integrals; newforms, the unramified test, a ramified test vector | no section's needs cite them (C01) |

- Source locators checked against the text: 3, for the sampled §5.3, the one sampled target in the changed passages (harris Theorem 2.12 at harris line 1289; zhang-period (3.3) at line 678 and (3.26) at line 984; Proposition 4.10 at line 1543). The other sampled targets lie in untouched text.
- Cross-roadmap citations resolved: the 14 rows above, each a heading at this head (or on `main` for roadmaps the pull request does not change).
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks: all passed in the worker's run. Dependency check rerun: `depcheck: 51 roadmaps, 186 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 7bd439154ab7`. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head for this folder; since `0aacbae` only this folder's README changed, and nothing changes outside the roadmap folders the pull request names.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the change adds no object).

Source independence: changed passages only; the changed lines hold citations of roadmap sections with glosses of a few words and no prose taken from a source (17 passages compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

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
