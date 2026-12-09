# Review of CongruenceSpectralGap (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `6efc72c`. The change replaces four declared supplier contracts with citations of AutomorphicFormsOnReductiveGroups §4.7 and AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10, AL.3.6.4 and AL.3.9.7, which the same pull request adds. This folder has not changed since the head the previous review read, but the AL.3.3.9 and AL.3.9.7 texts have, so each cited section was read again at this head: each still makes the statement this README attributes to it and needs nothing from this roadmap. No finding; three small corrections (all carried over from the previous review, one of them now narrower) and two format notes. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — Section 0.5a still sets as its own work three facts that AutomorphicFormsOnReductiveGroups §4.7 now states

An implementer of 0.5a would prove again what the cited supplier already provides. The route paragraph (line 152) still says "prove c_N>0 and use restriction multiplied by sqrt(c_N)". The second and third API bullets (lines 159–160) state that the extension is onto and that R(k)P_a=P_(a·det(k)⁻¹)R(k). §4.7's `principalLevel_isometry` gives a constant c_N>0 with ‖φ‖²=c_N Σ_a‖(Res φ)_a‖² and Res onto. Its `principalLevel_equivariant` gives the support rule R(k)P_a=P_(ad⁻¹)R(k) and the SL₂(ℤ)/Γ(N) action on the identity component. The contract paragraph (line 886) likewise says that 0.5a "fixes the scalar normalization".

The smallest change would be to write "take c_N>0 and the onto isometry from §4.7" in the route paragraph and to attribute the two bullets to §4.7 in place ("by §4.7, …"). That leaves 0.5a its own work: matching dxdy/y² on Γ(N)\ℍ with §0.1's μΓ(N), and transporting the closed operator and its domains through §0.2.

## C02 — The ownership list does not say that AutomorphicFormsOnReductiveGroups §4.7 owns the principal-level comparison

A reader of Scope and ownership cannot find who owns the principal-level isometry that §0.5a now consumes. The AutomorphicFormsOnReductiveGroups bullet (line 830) names only §4.5's "level-one adelic comparison", while the AutomorphicLFunctionsAndLocalFactors bullet (line 831) was updated for the same change. Would add to line 830: "and its §4.7 the principal-level comparison at K(N), N≥1".

## C03 — Seven open pull requests besides #4629 edit a *Needs:* line this one rewrites, and the description gives an order for #4629 only

The description now says this pull request is rebased on #4629 before either merges, which settles that pair. #4172, #4186, #4189, #4349, #4355, #4396 and #4628 also change §2.0's *Needs:* line (line 348 at the merge base; read at the heads of #4172 and #4628), and #4628 changes §2.1's (line 370) as well. This pull request rewrites both lines, so whichever merges second has a textual conflict there. For those seven the description says only that the new units "sit at the ends of layers or groups, away from existing text", which holds for the supplier units and not for this consumer's edits. One sentence would do: the later of the two is rebased and keeps both edits to each line.

## N01 — The changed passages keep extraction line numbers next to the published locators

§2.0 (lines 327 and 329) and the AL.3.6.4/AL.3.3.9 contract paragraph (line 908) cite "rs96 line 3181", "line 3254, line 3302 and line 3339". A reader holding the paper cannot use these. The appendix, equation, lemma and page locators beside them are enough, so the "rs96 line N" parts can go.

## N02 — Untouched text: README.md carries the same extraction line numbers in 27 other lines

The Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A separate pull request could drop these the same way.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5a scalar ↔ AFRG §4.7 `principalLevel_isometry` | N=1 | one component SL₂(ℤ)\ℍ, ‖1‖²=c₁·π/3 on both sides; §4.7 text identical to the previously reviewed head | agree | C01 wording only |
| §0.5a component action ↔ §4.7 `principalLevel_equivariant` | N=5, det k=2; N=3, k=diag(1,−1) | N=5: indicator of component 1 ↦ component 1·2⁻¹=3 in both; N=3: d=2=d⁻¹ swaps 1 and 2 | agree | none |
| §0.5a Casimir sign ↔ §4.7 `principalLevel_casimir` | F=y² | R(Ω)y²=y²∂ᵧ²y²=2y²=s(s−1)y² at s=2; −R(Ω)y²=−2y²=Δy² | agree | none |
| §2.0 logarithmic coefficient ↔ AL.3.3.9(iii) | one block z=p^(−1/2), e=1; Steinberg a=2 | p^a·p^(−a)/a=1/a, exponential 1,1,1/2+1/2=1; Steinberg: h=1 gives q·q⁻²=q⁻¹, h=2 gives 1, sum 1+q⁻¹ | agree | none |
| §2.0 supercuspidal self-pair ↔ AL.3.3.9(i) | e=2 | (1−T²)⁻¹: coefficients 1,0,1; only degrees divisible by e, as §2.0 says | agree | none |
| §2.0 global positivity ↔ AL.3.6.4 | GL₁, χ of conductor 4 | factor at 2 is (1−2⁻ˢ)⁻¹, L_f=ζ, b(2)=1, residue 1>0; pair 1×χ has b(3)=−1, excluded | agree | none |
| §2.0 unramified transport ↔ AL.3.3.10(i) | (1−T)⁻¹, exponent 2, η(p)=−1 | (1+T)⁻¹; multiplier (−1)²=1; linear coefficient 1→−1 on both sides | agree | none |
| §2.0 twist at q ↔ AL.3.3.10(iv) | m=1,2; q=3 | m=2 multipliers 1,a/b,b/a,1, product 1; ‖ε(1/2)‖=q^(m²/2)·q^(−m²/2)=1; q=3 has no even nonprincipal χ | agree | none |
| §2.1 root number, conductor ↔ AL.3.9.7 | general m; m=2 | ε(s)=τπχ(f)τ(χ)^d(fq^d)^(−s) gives W=τπχ(f)τ(χ)^d(fq^d)^(−1/2); ‖W‖=f^(1/2)q^(d/2)(fq^d)^(−1/2)=1; m=2: conductor fq⁴ | agree | none |
| §2.1 hypotheses ↔ AL.3.9.7 | q∤fπ; m≥2 | q∤fπ ⇔ π_q unramified (AL's hypothesis); AL states m≥1, wider than §2.1's m≥2; χ(q^j)=0 matches L_q=1 | agree | none |
| `hyperKloosterman_bound` (unchanged) | 𝔽₂, k=1 and k=2, r=1 | k=1: ‖ψ(1)‖=1≤1·2⁰=1; k=2: one tuple, ψ(0)=1≤2√2≈2.83 | holds | none |
| `gauss_power_even_average_bound` (unchanged) | q=5, k=1, r=1; q=3 | ‖τ((·/5))‖=√5≈2.24≤4·1·1+1=5; q=3: empty sum 0≤2k·3^((k−1)/2)+1 | holds | none |
| `congruence_eigenvalue_bound` (unchanged) | r=1/5 | 1/4−(1/5)²=21/100, the stated constant; file and statement byte-identical to `main` | holds | none |

- Previous review (of 34bb553): no finding to repair. `TauCetiRoadmap/CongruenceSpectralGap/` is identical at 34bb553 and at this head, so its three small corrections and two format notes stand, C03 narrowed by the description's new sentence on #4629.
- Change read: 32 lines of README.md only. `Suggested.lean` and every heading are unchanged, so no layer or item is removed or retitled against the merge base. Nothing changes outside `TauCetiRoadmap/`; the other 36 changed folders are the pull request's own.
- Cross-roadmap citations resolved at this head: AFRG §4.7 (unchanged since 34bb553) and AL.3.3.9, AL.3.3.10, AL.3.6.4, AL.3.9.7, each read in full. Since 34bb553, AL.3.3.9 gained a paragraph on Bernstein's classification and two SmoothRepresentationsOfLocalGroups citations, and AL.3.9.7 fully qualified its library names; parts (i)–(iii) and the card's data are unchanged. None of their *Needs:* lines cites this roadmap.
- Library at the pin: `TauCeti.LFunctions.AnalyticLFunctionData` (`TauCeti/NumberTheory/LFunctions/Data/Basic.lean`) and `TauCeti.LSeries.wienerIkehara` (`TauCeti/NumberTheory/LSeries/WienerIkehara/SharpCutoff.lean`) exist. LFunctions §0.1 and ZerosOfLFunctions §0.3 and Layer 3 exist on main.
- Dependency check: `depcheck: 47 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks rerun at this head: every counter 0 except the count of files changed outside the folder (36, exactly the pull request's own folders). Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79). The elaborated signatures match the README; the file is unchanged.
- Declared contracts: `gap:form-rayleigh-core` is still stated in the README (line 876, untouched); the four the change closes no longer appear as slugs anywhere in the README.
- Seeded sample: of its targets only §2.1 lies in the change (with §2.0 behind it), and its sources are uncertified (below). The others are neither changed nor affected.

Downstream use: prime-twist functional equation (§2.1), 7 clauses: unitary cuspidal π on GL_m/ℚ → ArithmeticLocallySymmetricSpaces ALS.F.6; local genericity → AL.3.4.2; b≥0, b(1)=1, positive residue → AL.3.6.4 with AL.3.3.9; transport at p≠q → AL.3.3.10(i); L_q=1 and ε_q → AL.3.3.10(iv); entire finite-order completion, equation against the dual, conductor fq^d, root number → AL.3.9.7; gamma factor A → AL.1.4.2.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms, and for the changed passages AutomorphicFormsOnReductiveGroups and AutomorphicLFunctionsAndLocalFactors. The principal-level isometry is owned by AFRG §4.7; self-pair positivity by AL.3.3.9 and AL.3.6.4; twist laws by AL.3.3.10; the analytic card by AL.3.9.7. The three closest roadmaps own none of these.

Source independence: changed passages only, 9 compared. They cite only rs96 and lrs95, both uncertified with no text held, so none could be set beside its source; their wording follows the supplier sections. Largest share: lrs95, 28 of 82 source mentions above the References. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- rs96 (uncertified, no text held): §2.0 and the AL.3.3.9 contract paragraph, Appendix §5.2, (5.4)–(5.14), Lemma 5.1, manuscript pp.52–55.
- lrs95 (uncertified, paywalled): §2.0, §2.1 and the AL.3.3.10 contract paragraph, Lemma 2.1 pp.392–394 and §2.1 pp.391–392.
- Of the seven pull requests in C03, the README was read at the heads of #4172 and #4628; for the other five the conflict in this README is as the overlap listing reports it.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (so that the review covers everything that would merge) counts, when the checks are rerun by hand, the 36 other roadmap folders this pull request changes as outside changes; each is one of the pull request's own roadmap folders, with a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link.
