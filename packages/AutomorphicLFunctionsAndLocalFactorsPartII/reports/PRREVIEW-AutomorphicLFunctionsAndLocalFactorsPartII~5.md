# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `6efc72c`. I checked the new §10.8 (statement, Checks, the Whittaker-model route and its *Needs:* line) against Jacquet–Liu and Henniart at the cited locators, the supplier sections the route names as they are on `main`, the additions to the Dependencies, Downstream consumers, Scope and supplier contracts, and the pull request's text. The route now proves every case, including the supercuspidal one, without passing through §10.2, and no finding remains. There are two small corrections and one format note, none blocking; the second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

Earlier findings, at this head:

- R01 — repaired: the route of §10.8 now reads "every `v` in the compact induction `V₀ = ind_(ZN)^P(ω_π ψ_N)` is the restriction to `P` of exactly one `W_v`" and concludes on the double cosets `N α^t P`; §10.2 is no longer on its *Needs:* line.
- R02 — not repaired: deferred (D01)
- C01 — repaired: the statement carries "(for `n ≥ 2`, HEN02 §1.9, first Corollaire, p.592)".
- N01 — repaired: the contract reads "(HEN02 §5.1(b), p.601)".
- N02 — not repaired, untouched text: carried as N01 below.

## C01 — JL18 states Lemmas 3.2 and 3.3 without proof; both are quoted from Chen, not only "the latter"

A reader sent to "JL18, Lemmas 3.2–3.3, p.9, the latter after Chen" for the step that carries the theorem (equal γ-factors against rank `t` give agreement on `N α^t P`) finds two statements and no argument. JL18 p.9 attributes Lemma 3.2 to Chen 2006, Lemma 3.1, and Lemma 3.3 to Chen 2006, Proposition 3.1, and proves neither (JL18 lines 408–414); the completeness step in the proof of Lemma 2.4, p.8, is likewise referred to Henniart 1993, §3, and Chen 2006, §2 (JL18 lines 343–345). The statements are at the generality used here and the route's own description of the argument (functional equation of rank `t` plus completeness) is right, so nothing stated is affected. Would the sentence say "both quoted there, without proof, from Chen 2006, Lemma 3.1 and Proposition 3.1", with Chen's paper added to the references as the place of the proof?

## C02 — Untouched text: README §10.2, the *Needs:* line (line 1672) omits the supercuspidal converse theorem its cited proof uses, which §10.8 now provides

The support statement of §10.2 cites HEN02 Proposition 1.9 and its proof in §§5.2–5.3. For supercuspidal π that proof (HEN02 §5.3, p.602; HEN02 lines 652–655) uses Théorème 1.4, the supercuspidal local converse theorem, which is the supercuspidal case of §10.8. The *Needs:* line of §10.2 lists §6.6, EndoscopicTransferAndUnitaryTraceComparison §10.29, §5.2, Layer AL.3 and §SR.3.3 only. Since the route of §10.8 no longer uses §10.2, adding "§10.8 (supercuspidal case)" to that line creates no cycle. This is for a separate pull request.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

108 lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8 route, step 1: `ε(s, π × χ, ψ) = ε(s, χ, ψ)^n ω_π(c_χ)` | n = 1, π = abs^z, ψ unramified, a(χ) = m | left: ε(s+z, χ) = q^(−mz)·ε(s, χ); right: abs(ϖ^m)^z = q^(−mz) | equal; sign of c_χ right | none |
| same, ramified α of small conductor | stationary phase at x = c, χ(1+y) = ψ(cy) | ε(χα) ∝ α⁻¹(c)χ⁻¹(c)ψ(c); c = c_χ⁻¹ gives α(c_χ) | agrees with Jacquet–Shalika's ω(c)⁻¹ | none |
| step 1: "these values generate `F^×`" | ϖ^m u and ϖ^(m+1), u a unit | quotients give every unit and ϖ | true | none |
| step 1 against EndoscopicTransferAndUnitaryTraceComparison §10.27 | b = 1, π′ = 1 | §10.27: L = 1 on both sides, ε = ∏ ε(s, χα_i, ψ), ∏α_i = ω_π | route's formula follows with AL.1 | none |
| step 2: extension to generic τ | τ generic of rank t ≤ n−1 | support consists of supercuspidals of ranks ≤ t ≤ n−1; §10.29 γ is the product | hypothesis covers them | none |
| step 3: `W_v` from `V₀` | JL18 Props 2.1–2.2, p.5 (lines 190–212) | ind_(ZU)^P ω ψ_U inside W(π,ψ) restricted to P; restriction injective; W_v(gp) = W_(ρ(p)v)(g) | matches | none |
| double cosets `N α^t P` | n = 2; n = 3 | n = 2: NP and NwB, Bruhat for GL₂; n = 3: 3 = order of S₃/S₂ cosets; JL18 Lemma 3.4 last-row criterion | disjoint, exhaustive | none |
| agreement on `N α^t P`, 1 ≤ t ≤ n−1 | JL18 Lemma 3.3, p.9: hypothesis H_t = all generic τ of rank t, equal central characters | same hypotheses as the route after steps 1–2; ranks in Lemma 2.4 are n−t′−1, t′ ≤ n−2, i.e. 1..n−1 | supported; proof is Chen's | C01 |
| conclusion "models meet, so coincide" | W_v = W′_v ≠ 0 in Ind_N^G ψ_N | two irreducible submodules with nonzero intersection are equal (AL.3.1.1, AL.3.1.2) | π ≅ π′ | none |
| §10.8, n = 1 | χ′χ⁻¹ = μ, q = 3 | γ(0, 1) = 0; μ ramified: monomial ε; μ unramified, μ(ϖ) = 2: γ(0, μ) = −6/5 | μ = 1 forced | none |
| §10.8 Check 1 | GL₂ over ℚ₃, trivial and Steinberg, χ = 1 | both γ(s+½, 1)γ(s−½, 1); only Steinberg generic | genericity needed | none |
| §10.8 statement against HEN02 §1.9 | n ≥ 2, generic, supercuspidal twists r ≤ n−1, no central-character hypothesis | HEN02 first Corollaire, p.592: same | matches | none |
| §10.2 support statement (no longer used by §10.8) | π supercuspidal | HEN02 §5.3 uses Théorème 1.4; absent from line 1672 | untouched | C02 |

- Earlier findings: R01, C01, N01 repaired; R02 deferred as D01; N02 carried.
- Source locators read: JL18 §1 p.2 (line 41), Propositions 2.1–2.2 p.5, Theorem 2.3 pp.6–7, Lemma 2.4 pp.7–8, Lemmas 3.2–3.4 and the decomposition p.9, proof of Theorem 1.3 p.10; HEN02 §5.3 p.602. JL18's printed page numbers agree with the cited ones. Of the seeded targets none lies in the changed or affected text; they were not re-read.
- Cross-roadmap citations resolved on `main`, 13: EndoscopicTransferAndUnitaryTraceComparison §§6.1, 10.23, 10.26, 10.27, 10.28, 10.29, 10.30; AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.2, AL.3.2.1, AL.3.3.2 (its functional equation has the sign and Weyl element of JL18 (2.2)); SmoothRepresentationsOfLocalGroups §SR.5.1 *schwartz-submodule*; SmoothRepresentationsOfLocalGroupsPartII §3.7. LocalLanglandsCorrespondenceForG2 at this head cites §10.8.
- Library: `Suggested.lean` is unchanged (38 lines, no named declaration); §10.8 is not a headline of the overview and has no carrier at the pins.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 47 roadmaps, 184 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits with no output; no declaration to probe.
- Record: 11 layers at the merge base, none removed or retitled; the head adds §10.8 and the SmoothRepresentationsOfLocalGroupsPartII contract. The pull request's text agrees with the head for this folder (the sentence on §10.8's sources and route, the first citation of SmoothRepresentationsOfLocalGroupsPartII, the overlap note). Changes outside the folder are the pull request's own 36 other folders.
- Downstream use: LocalLanglandsCorrespondenceForG2's determination of bounded 7-dimensional Weil–Deligne parameters by twisted γ-factors, 5 clauses: Weil–Deligne carrier → EndoscopicTransferAndUnitaryTraceComparison §10.26; block form → its §10.23; Galois-side pair γ → its §10.30; equality implies isomorphism → §10.8; genericity of the associated representation → §SR.5.2, EndoscopicTransferAndUnitaryTraceComparison §6.1, SmoothRepresentationsOfLocalGroupsPartII §3.7.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (on `main` and at this head), AutomorphicSpectralTheory (on `main`) and ExceptionalThetaCorrespondencesForG2 (on `main`); one object shared with the change, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. The open pull requests that also change this roadmap's folder merge cleanly or conflict only in other folders.

Source independence: 6 passages compared with 2 sources (the statement, the three route steps, the double-coset sentence and the references entry against JL18 §§1–3 and HEN02 §§1.9, 5.3), changed passages only; none shared. Largest share CFK, 148 of 323 source-key mentions. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- Chen 2006 (the proofs of JL18 Lemmas 3.2–3.3 and of the completeness step): not in the manifest and not read; the statements were checked in JL18 only.
- Henniart 1993 and Jiang–Nien–Stevens 2015, Corollary 2.7: not read; the route's own central-character argument was checked by computation instead.
- CFK22, KAP23, YAM14, GARRETT: settled as uncertified; the change does not touch them.

## Source issues

- none

## For the human reviewers

- none
