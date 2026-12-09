# Review of CongruenceSpectralGap (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `6efc72c`. The change replaces four declared supplier contracts with citations of AutomorphicFormsOnReductiveGroups §4.7 and AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10, AL.3.6.4 and AL.3.9.7, which the same pull request adds. Each cited section exists at this head, makes the statement this README attributes to it, and needs nothing from this roadmap. No finding; three small corrections (§0.5a still sets as its own work facts §4.7 now supplies, the ownership list omits §4.7, and eight open pull requests edit the same *Needs:* lines with no stated order) and two format notes. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — Section 0.5a still sets as its own work three facts that AutomorphicFormsOnReductiveGroups §4.7 now states

An implementer of 0.5a would prove again what the cited supplier already provides. The route paragraph (line 152) still says "prove c_N>0 and use restriction multiplied by sqrt(c_N)". The second and third API bullets (lines 159–160) state that the extension is onto and that R(k)P_a=P_(a·det(k)⁻¹)R(k). §4.7's `principalLevel_isometry` gives a constant c_N>0 with ‖φ‖²=c_N Σ_a‖(Res φ)_a‖² and Res onto. Its `principalLevel_equivariant` gives the support rule R(k)P_a=P_(ad⁻¹)R(k) and the SL₂(ℤ)/Γ(N) action on the identity component. The contract paragraph (line 886) likewise says that 0.5a "fixes the scalar normalization".

The smallest change would be to write "take c_N>0 and the onto isometry from §4.7" in the route paragraph and to attribute the two bullets to §4.7 in place ("by §4.7, …"). That leaves 0.5a its own work: matching dxdy/y² on Γ(N)\ℍ with §0.1's μΓ(N), and transporting the closed operator and its domains through §0.2.

## C02 — The ownership list does not say that AutomorphicFormsOnReductiveGroups §4.7 owns the principal-level comparison

A reader of Scope and ownership cannot find who owns the principal-level isometry that §0.5a now consumes. The AutomorphicFormsOnReductiveGroups bullet (line 830) names only §4.5's "level-one adelic comparison". The AutomorphicLFunctionsAndLocalFactors bullet (line 831) was updated for the same change. Would add to line 830: "and its §4.7 the principal-level comparison at K(N), N≥1".

## C03 — Eight open pull requests edit the two *Needs:* lines this one rewrites, and the description states no order

#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each change §2.0's *Needs:* line (line 348 at the merge base), where the title of AutomorphicSpectralTheory §7.0b becomes "Unitary induction classification". #4628 and #4629 also change §2.1's *Needs:* line (line 370). This pull request rewrites both lines, so whichever merges second has a textual conflict there. The description says the new units "sit at the ends of layers or groups, away from existing text". That holds for the supplier units, not for this consumer's edits. A sentence giving the order would settle it, for example that the later of the two is rebased, keeping both the new AL ids and the renamed §7.0b title.

## N01 — The changed passages keep extraction line numbers next to the published locators

§2.0 (lines 327 and 329) and the AL.3.3.9 contract (line 908) cite "rs96 line 3181", "line 3254, line 3302 and line 3339". A reader holding the paper cannot use these. The appendix, equation, lemma and page locators beside them are enough, so the "rs96 line N" parts can go.

## N02 — Untouched text: README.md carries the same extraction line numbers in 27 other lines

The Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A separate pull request could drop these the same way.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5a scalar ↔ AFRG §4.7 `principalLevel_isometry` | N=1; N=2 | N=1: ‖1‖²=c₁·π/3 on both sides; N=2: one component (ℤ/2)ˣ={1}, ‖1‖²=c₂·2π on both | agree | C01 wording only |
| §0.5a component action ↔ §4.7 `principalLevel_equivariant` | N=5, det k=2; N=3, k=diag(1,−1) | N=5: indicator of component 1 ↦ component 3=1·2⁻¹ in both; N=3: d=2=d⁻¹ swaps 1,2 in both | agree | none |
| §0.5a identity-component action ↔ §4.7 | det k≡1, γ∈SL₂(ℤ), γ≡k mod N | (g_z,k)=γ(γ⁻¹g_z,γ⁻¹k), γ⁻¹k∈K(N), so R(k)φ ↦ φ(γ⁻¹z) on both sides | agree | none |
| §0.5a Casimir sign ↔ §4.7 `principalLevel_casimir` | F=1, F=y² | R(Ω)y²=y²·∂ᵧ²y²=2y², so −R(Ω)y²=−2y²=Δy²; §4.7's y^s rule at s=2 gives s(s−1)=2; opposite sign gives +2y² | agree | none |
| §2.0 block factors ↔ AL.3.3.9(ii)–(iii) | Steinberg a=2, e=1, x=0; single block z=p^(−1/2) | factor ((1−T)(1−p⁻¹T))⁻¹, linear coefficient 1+p⁻¹ = h-sum p·p⁻²+p²·p⁻²; z-block: log coefficient 1/a, exp gives 1,1,1 | agree | none |
| §2.0 self-twist order ↔ AL.3.3.9(i) | e=2 | (1−T²)⁻¹: coefficients 1,0,1; log coefficients 0,1 in degrees 1,2 | agree | none |
| §2.0 global positivity ↔ AL.3.6.4 | GL₁, χ of conductor 4, self-pair; 1×χ | self-pair: factor at 2 is (1−2^(−s))⁻¹, L_f=ζ, b(2)=1, residue 1>0; cross pair: b(3)=χ(3)=−1, excluded by self-pair hypothesis | agree | none |
| §2.0 unramified transport ↔ AL.3.3.10(i) | ramified (1−T)⁻¹, conductor exponent 2, η(p)=−1 | (1+T)⁻¹; epsilon multiplier (−1)²=1; linear coefficient 1→−1 in both | agree | none |
| §2.0 twist at q ↔ AL.3.3.10(iv) | q=5, χ=(·/5); q=3; m=1,2 | τ=√5; m=1: ‖ε(1/2)‖=√5·5^(−1/2)=1; m=2: multipliers 1,a/b,b/a,1, ‖ε(1/2)‖=5²·5⁻²=1; q=3: χ(−1)=χ(2)=−1, no even twist | agree | none |
| §2.1 functional equation ↔ AL.3.9.7 | Λ=N^(s/2)A(s)L(s), N=fq^d | dual shifts −conj μⱼ−μₖ form the same multiset, so A^dual=A; Λ=WΛ^dual(1−s) gives Lχ=τπχ(f)τ(χ)^d N^(−s)G(s)Lχ̄(1−s) | agree | none |
| §2.1 root number, conductor ↔ AL.3.9.7 | m=2; m=1, π trivial | m=2: ‖W‖=f^(1/2)·q²·(fq⁴)^(−1/2)=1, conductor fq⁴; m=1: τ(χ)q^(−1/2), AL.3.9.7's own Check | agree | none |
| §2.1 coefficients b(n)χ(n) | n=q^j; n=p^a, p≠q | χ(q^j)=0 matches L_q=1; b(p^a)χ(p)^a is the η(p)T substitution | agree | none |
| `congruence_eigenvalue_bound` (unchanged) | Γ(1); r=1/5; E(z,3/2) | first level-one Maass eigenvalue ≈91.14≥0.21; 1/4−1/25=21/100; E(z,3/2) has eigenvalue −3/4 but is unbounded, excluded by `hbdd` | holds | none |
| `hyperKloosterman_bound` (unchanged) | 𝔽₂, k=2, r=1; k=1 | one tuple, sum ψ(0)=1≤2√2≈2.83; k=1: ‖ψ(r)‖=1≤1·(#F)⁰=1, equality | holds | none |
| `gauss_power_even_average_bound` (unchanged) | q=5, k=1, r=1; q=3 | ‖τ((·/5))‖=√5≈2.24≤4·1·1+1=5; q=3: empty sum 0 | holds | none |

- Change read: 32 lines of README.md only. Suggested.lean and every heading are unchanged. Nothing changes outside `TauCetiRoadmap/`. The other 36 changed folders are the pull request's own. The previous review (of a40d0b8) had no finding to repair.
- Record: comparing the merge-base README with the head, 0 layers, headings or items are removed or retitled. Only the four contract paragraphs and the citations of them change. The README has no section anchors.
- Cross-roadmap citations resolved at this head: 5 new ones, AFRG §4.7 (README line 890 there) and AL.3.3.9, AL.3.3.10, AL.3.6.4 and AL.3.9.7 (lines 1497, 1527, 1740, 1914). Each was read in full. Their *Needs:* lines cite nothing of this roadmap; AFRG line 1544 and AL line 2520 name it only as a consumer. No slug of the four closed contracts remains anywhere in the tree.
- Library at the pin: `TauCeti.LFunctions.AnalyticLFunctionData` (`TauCeti/NumberTheory/LFunctions/Data/Basic.lean`, whose `HasDirichletAgreement` asks a(1)=1, met by b(1)=1) and `LSeries.wienerIkehara` (`TauCeti/NumberTheory/LSeries/WienerIkehara/SharpCutoff.lean`).
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`. AFRG and AutomorphicLFunctionsAndLocalFactors are both on main.
- Gate rerun at this head: every counter 0 except outside-folder=36, which lists exactly the pull request's own folders. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79). The elaborated signatures match the README; the file is unchanged.
- Open pull requests on this README: #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict on lines 348 and 370 (C03); #2772 and #4770 merge cleanly. The board plan still lists six gaps. Four are now supplier citations; form-rayleigh-core is still stated; all-level-spectral-realization is owned by §0.5c (untouched).
- Seeded sample: of its targets, only §§2.0–2.1 lie in the change, and their sources are uncertified (below). The others are neither changed nor affected.

Downstream use: prime-twist functional equation (§2.1), 7 clauses: unitary cuspidal π on GL_m/ℚ → ArithmeticLocallySymmetricSpaces ALS.F.6; local genericity → AL.3.4.2; b≥0, b(1)=1, positive residue → AL.3.6.4 with AL.3.3.9; transport at p≠q → AL.3.3.10(i); L_q=1 and ε_q → AL.3.3.10(iv); entire finite-order completion, equation against the dual, conductor fq^d, root number → AL.3.9.7; gamma factor A → AL.1.4.2; Σ_(n≤x) b(n)∼cπx → AL.3.6.4 residue with `LSeries.wienerIkehara`.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms, and for the changed passages AutomorphicFormsOnReductiveGroups and AutomorphicLFunctionsAndLocalFactors. The principal-level isometry is owned by AFRG §4.7; self-pair positivity by AL.3.3.9 and AL.3.6.4; twist laws by AL.3.3.10; the analytic card by AL.3.9.7. The three closest roadmaps cite this one and own none of these.

Source independence: changed passages only, 9 compared. They cite only rs96 and lrs95, both uncertified with no text held, so none could be set beside its source. Their wording follows the supplier sections. Largest share: lrs95, 28 of 82 source mentions above the References. Contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ. They go through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- rs96 (uncertified, no text held): §2.0 and the AL.3.3.9 contract, Appendix §5.2, (5.4)–(5.14), Lemma 5.1, manuscript pp.52–55.
- lrs95 (uncertified, paywalled): §2.0, §2.1 and the AL.3.3.10 contract, Lemma 2.1 pp.392–394 and §2.1 pp.391–392.
- Commits after 34bb553 (the pull request's head is now 2a9f340) were not read.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (so that the review covers everything that would merge) counts, when the checks are rerun by hand, the 36 other roadmap folders this pull request changes as outside changes; each is one of the pull request's own roadmap folders, with a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link with "manuscript".
