# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 62 lines changed since `0aacbae`. The four findings of the previous review are repaired: the citations of §§8.2, 9.5, 10.1 and 10.3 now name the sections that state what is used, and §7.1 states and derives the first-block convolution identity `W_Φ(e₁(g)) = Φ(g) W(e₁(g))`, which was recomputed here and holds. There is one small correction (a locator) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The locator for the omission of the Schwartz function points one paragraph too late

The new passage of §7.1 ends "See CFK, Appendix A, pp. 42–43, the paragraph preceding (A.1)" (line 1273). In CFK the statement that the Schwartz function can be dropped for `k > 1`, from `W(u(v)) = ψ(tr v₁) W(I)`, is the first paragraph of p.43 (CFK line 1864); (A.1) stands two paragraphs later, inside the paragraph that introduces `γ_RS` and the subgroup with vanishing (1,2) block (CFK line 1881), and the paragraph before that one is about the global integral. A reader who follows the pointer lands on the wrong paragraph. "CFK, Appendix A, p.43, first paragraph" would be right. CFK gives the statement with references only; the finite-place averaging and the Dixmier–Malliavin argument are this roadmap's route, so "See CFK … for the statement" would also say what the source carries.

## N01 — The route of §7.3 names §7.1, which its *Needs:* line reaches only through §7.2

Line 1345 now says "use the convolution identity of §7.1"; the *Needs:* line (1347) lists §7.2. The order is unaffected, since §7.2 needs §7.1; adding §7.1 would make the line match the route.

## N02 — Two **Checks.** labels in a row in §7.1

The new Checks paragraph (line 1275) is followed directly by the section's existing `**Checks.**` list (line 1279). Its two sentences would read better as the first bullets of that list.

## N03 — Untouched text: unsigned ids and extraction line numbers

Carried from the previous review. The *Needs:* line of §10.8 (line 1792) still writes "AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (…), AL.3.1.2 (…), AL.3.2.1 (…) and AL.3.3.2" without `§§`. The README cites sources by "CFK line N" and the like in 87 places; the theorem, equation and printed page beside each suffice. For a separate change.

## Previous findings

- R01 — repaired: §10.1 (line 1632) now reads "nongeneric almost-everywhere support uniqueness from AutomorphicLFunctionsAndLocalFactors §AL.3.7.2", the strong multiplicity one theorem for isobaric sums.
- R02 — repaired: route, *Needs:* line and Layer 9 Dependencies of §9.5 cite "§§AL.2.4.1, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.2 and AL.3.9.4"; Layer 10 Dependencies lists §AL.3.9.4.
- R03 — repaired: §8.2 *Needs:* adds §AL.3.6.3 "(Rankin–Selberg factors and boundary nonvanishing)"; §10.3 *Needs:* adds §§AL.3.2.1 and AL.3.5.3; Layer 10 Dependencies adds §AL.3.5.3.
- R04 — repaired: the contract reads "Section 5.3g supplies local Fourier inversion on matrix spaces with the self-dual measure. Section 7.1 proves the convolution identity in the (k,c) model"; §7.1 states it and cites AutomorphicFormsOnReductiveGroups §2.7 for Dixmier–Malliavin.
- N01 — repaired: `### From TauCetiRoadmap.AnalyticNumberTheoryPartII` added.
- N02 — partly repaired: the stray articles, "supply" and "§AL.1.3.1" are fixed; the unsigned ids of §10.8 remain (N03 above).
- N03 — not repaired: untouched text (N03 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.1 block identity `e₁(g) u(X) = u(gX) e₁(g)` | block 2×2 product, `k ≥ 2`, any `c` | left: `diag(g,I) + E₁₂(g·X)`; right: `diag(g,I) + E₁₂(gX·I)` | equal | none |
| §7.1 `W_Φ(e₁(g)) = Φ(g) W(e₁(g))` | general `g`; `Φ = 0`; wrong sign of the transform | `∫Φ̂⁻(X)ψ(tr gX)dX·W(e₁(g))`, inversion with self-dual `dX` gives `Φ(g)`; `Φ=0` gives 0; `ψ(+tr YX)` in `Φ̂` would give `Φ(−g)` | holds as written; the sign in `Φ̂⁻` is the one needed | none |
| §7.1 Check `k=2, c=1` | `g ∈ F×`, `x ∈ F` | `diag(g,1)u(x) = u(gx)diag(g,1)`, so `W = ψ(gx)W(diag(g,1))` | agrees | none |
| §7.1 equality `Z_GL(s,ω,W,Φ) = Z_GL(s,ω,W_Φ)` | substitute the identity under the integral | both integrands `W(e₁(g))Φ(g)ω(g)\|det g\|^(s−(kc−2c+1)/2)` | equal where both converge (CFK p.42: `Re s ≫ 0`) | none |
| §7.1 reverse inclusion, finite place | `W` fixed by `u(L)`, `L` a lattice in `Mat_c` | `W = vol(L)⁻¹∫_L W(h u(X))dX`; `vol(L)⁻¹1_L = Φ̂⁻` for `Φ` the inverse transform, a Schwartz–Bruhat function | every `W` is some `W_Φ` | none |
| §7.1 reverse inclusion, archimedean | `Mat_c(F)` as a real vector group acting on the Casselman–Wallach space | §2.7 `dixmierMalliavin`: `v = Σρ(a_i)v_i`, `a_i ∈ C_c^∞`; `C_c^∞ ⊂ S`, so `a_i = Φ̂_i⁻` | every `W` is a finite sum of `(W_i)_(Φ_i)` | none |
| §7.1 item on main "For k>1 the family generated after convolution equals the family without Φ" | head text | head states both inclusions of the spans with the explicit `W_Φ` | restated in stronger form, not removed | none |
| §7.2 route: dz-elimination | CFK p.43–44 | CFK line 1901–1904: conjugation by `w⁻¹(U_((k−2)c,2c)∩U_((k−1)c,c))` with Dixmier–Malliavin, independent of `g` | locator and content agree | none |
| §9.5 strip bounds | Hecke datum `k=1`; Rankin–Selberg datum `k≥2` | §AL.3.9.2 the predicate, §AL.3.9.4 the bounds; both now cited | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `0aacbae`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | AnalyticNumberTheoryPartII §5.3g | yes | yes | Schwartz spaces and the self-dual Fourier transform; wording of the route only changed |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2, AL.2.1.3 | yes | yes | Godement–Jacquet integrals; unchanged items |
| 7.1 | AnalyticNumberTheoryPartII §5.3g | yes | yes | `S(V)`, the self-dual measure for a nondegenerate pairing `B` and inversion `f̂̂(x)=f(−τx)`; `B=tr(YX)` on `Mat_c` |
| 7.1 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | moderate-growth seminorm estimates, Casselman–Wallach globalization, `dixmierMalliavin` for smooth Fréchet representations |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2, AL.2.1.3, AL.2.1.4, AL.3.2.1, AL.3.2.3 | yes | yes | Godement–Jacquet zeta integrals and the Rankin–Selberg integrals and L-factor; unchanged items |
| 7.2 | AnalyticNumberTheoryPartII §5.3g | yes | yes | Fourier inversion for the exchanges of the root-elimination transforms |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.3.2 | yes | yes | §AL.3.3.2 the `GL_n×GL_m` functional equation with sign `ω(−1)^(n−1)` that the `GL₁×GL_k` reduction ends in; §AL.3.3.1 factors under normalized induction |
| 7.2 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | covers Dixmier–Malliavin of §2.7 named in the new route |
| 7.3 | AnalyticNumberTheoryPartII §5.3g | yes | yes | the transform behind the convolution identity of §7.1 that the route now names |
| 7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.11 | yes | yes | §AL.3.2.3 the gcd definition of the local L-factor; §AL.3.3.11 holomorphy of tempered factors on `Re(s)>0` |
| 8.2 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | §2.1 standard intertwiners, §2.3 normalizing factors, §2.5 local–global factorization (named in the route), §2.6 ordered residues |
| 8.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2, AL.3.6.3 | yes | yes | §AL.3.6.3 boundary nonvanishing, for the denominator `L(2s+c−1)` |
| 9.5 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2, AL.1.4.2 | yes | yes | Tate `ε`, `γ`, the rank-one zeta integral and the archimedean factors; unchanged items |
| 9.5 | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.2, AL.3.9.4 | yes | yes | §AL.2.4.1 the global standard L-function, §AL.3.9.2 the strip predicate, §AL.3.9.4 the bounds for Hecke and Rankin–Selberg data |
| 10.1 | SmoothRepresentationsOfLocalGroups Layer SR.4 | yes | yes | §SR.4.1–SR.4.2 the Satake transform and spherical parameters behind the Satake classes of the definition |
| 10.1 | AutomorphicFormsOnReductiveGroups §§2.1–2.7 | yes | yes | §2.2 infinitesimal characters, for the archimedean clause; unchanged item |
| 10.1 | AutomorphicSpectralTheory §§2.1–2.6 | yes | yes | the sections exist; the definition itself uses none of them directly (unchanged item, wider than the statement) |
| 10.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.7.2 | yes | yes | §AL.3.7.2 strong multiplicity one for isobaric sums, now the section the statement names |
| 10.3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.3.3.8, AL.4.1.2 | yes | yes | Tate exponent `s−1/2`; archimedean factors; the bound `q^(−1/2)<\|α\|<q^(1/2)` used for convergence; convergence of partial Euler products |
| 10.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1, AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.3.9.2, AL.3.9.5, AL.3.9.6 | yes | yes | §AL.3.2.1 local integrals and §AL.3.5.3 global unfolding, named in the route |
| 10.3 | AutomorphicFormsOnReductiveGroups §§3.4–3.5 | yes | yes | restricted tensor products and Flath factorization, for `Π=⊗′Π_v` |
| 10.3 | AdelicAlgebraicGroups §§0.1–0.4, 2.2–2.3 | yes | yes | adeles, compatible measures and rational quotients; unchanged item |
| 10.3 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes | yes | pair `L`, `γ`, `ε` of Langlands quotients as products over the blocks, nongeneric quotients included |
| Layer 9 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.6.2, AL.3.9.4 (added) | yes | yes | as for 9.5 |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1, AL.3.5.3, AL.3.9.4, AL.3.9.5, AL.3.9.6 (added) | yes | yes | as for 10.3 |
| Scope and ownership; Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.2, AL.3.9.5, AL.3.9.6; AnalyticNumberTheoryPartII §5.3g | yes | yes | |

- Source locators checked against the text: 2 (CFK Appendix A p.43 first paragraph, CFK line 1864; CFK pp.43–44 dz-elimination, CFK line 1901). Of the seeded sample only "7.5" lies in Layer 7 and none falls in a changed passage.
- Library declarations opened: none (no Lean changed; the file states no declaration).
- Cross-roadmap citations resolved: 26 rows above, headings and statements opened at this head (AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and EndoscopicTransferAndUnitaryTraceComparison, which the pull request also revises) and on `main` (AnalyticNumberTheoryPartII, AutomorphicFormsOnReductiveGroups, SmoothRepresentationsOfLocalGroups, AdelicAlgebraicGroups).
- Record against the merge base: 11 layers, none removed, retitled or added; one contract subsection added.
- Fingerprint record: §7.1 `strengthened` (it now requires the identity and the realization of the model vectors), correct; the other units `editorial`, and the changes read in §§7.2, 7.3, 8.2, 9.5, 10.1, 10.3 alter citations and routes only.
- Dependency check: `depcheck: 55 roadmaps, 198 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: no output, no warning.
- Pull request text: the §7.1 bullet and the Fourier-supplier bullet agree with this head; the only change outside the roadmap folders is the pull request's own fingerprint record. `metadata.toml`: `core = true`.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (at this head, which the pull request also revises); the scopes of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups were not read again, since the change adds no object, so nothing shared; the other open revision of this folder merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 1 source (CFK Appendix A), none shared (the source states the omission in one sentence with references; the derivation here is the roadmap's own); largest share CFK, 146 of about 290 keyed locators; contents not compared (the diff adds, removes and reorders no layer).

Research link: the roadmap plans the doubling constructions of unitary standard L-functions (Eischen–Harris–Li–Skinner 2020) and the generalized doubling method giving weak functorial transfer of non-generic cuspidal representations to GL_N (Cai–Friedberg–Kaplan 2024); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's references give them: EHLS, Forum of Mathematics Pi 8 (2020); CFK22, Geom. Funct. Anal. 32 (2022); GK, J. Eur. Math. Soc. 25 (2023); CFK read as arXiv:1802.02637v5. Venues not re-verified at the publishers in this review of the change.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
