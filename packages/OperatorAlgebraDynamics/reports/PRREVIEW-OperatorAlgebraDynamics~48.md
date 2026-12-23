# Review of OperatorAlgebraDynamics (pull request #6798 at d529692)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 161 changed lines since `be860fc`. The four new or changed D9 sections were recomputed and read against Bravyi–Hastings–Michalakis at every locator, and both findings of the previous review are repaired: the weighted norm and the Lieb–Robinson bound are now stated (the constants `C_LR=2`, `v_LR=2a/μ` were rederived and hold), and the decay class is defined. One finding remains, introduced by the repair: the inequality `M_λ(Φ)≤N_μ(Φ)` asserted for interval-supported interactions on ℤ is false without translation invariance. There are one small correction and one format note, neither blocking; nothing is left for a human to decide.

## R01 (P2) — For interval-supported interactions on ℤ, `M_λ(Φ)≤N_μ(Φ)` fails without translation invariance, and at `λ=μ` no bound holds at all

D9.LiebRobinson says (line 3816) "For interactions supported on intervals of ℤ, |Z|−1≤diam Z yields M_λ(Φ)≤N_μ(Φ) when 0<λ≤μ." A reader comparing the two hypotheses would use it to pass from the per-site bound to D9.Core's norm. But D9.Core's `M_λ` is a sum over n of suprema over sites (`∑_n exp(λn) sup_x ∑_(X∋x,|X|=n+1)‖Φ(X)‖`), while `N_μ` is a supremum over sites of a sum, and D9.Core does not assume translation invariance; the suprema for different n may sit at different sites.

Instance: `Φ({0})` of norm 1, `Φ({10,11})` of norm `e^(−μ)/2`, all other terms zero. At u=0 the weighted sum is `1·1·e⁰=1`; at u=10 or 11 it is `(e^(−μ)/2)·2·e^μ=1`; so `N_μ(Φ)=1`. But `M_λ(Φ)=1+e^λ·e^(−μ)/2>1` for every λ. At `λ=μ` it is worse: put on pairwise disjoint intervals `I_n` of n+1 sites terms of norm `e^(−μn)/(n+1)`; then `N_μ=1` and `M_μ=∑_n 1/(n+1)=∞`.

What is true: for translation-invariant Φ supported on intervals the inner sum does not depend on x, and `M_λ≤N_λ≤N_μ` for `0<λ≤μ`. Without invariance, each term gives `sup_x ∑_(X∋x,|X|=n+1)‖Φ(X)‖ ≤ N_μ·e^(−μn)/(n+1)`, hence `M_λ(Φ) ≤ N_μ(Φ)·∑_(n≥0) e^(−(μ−λ)n)/(n+1)` for `0<λ<μ` only. The smallest repair is to add "translation-invariant" to the sentence, or to replace the inequality by the second form with `λ<μ`.

## C01 — The quasi-locality target of D9.SpectralFlow names "a specified superpolynomial decay function" without saying what is bounded

In "Establish quasi-locality of both U_s and U_s† under uniform bounds N_μ(H_s)≤a and N_μ(H′_s)≤J on their chosen local decompositions, with a specified superpolynomial decay function" (lines 3904–3907) the inequality is left to the reader, and `N_μ` is a norm of interactions, not of the per-cube local decompositions that D9.LiebRobinson asks to keep apart from it. The source's statement (Lemma 7.2, (7.14)–(7.15), p. 37) is `‖[U_sO_AU_s†,O_B]‖ ≤ h(dist(A,B))·|A|·‖O_A‖·‖O_B‖` and the same for `U_s†O_AU_s`, for `0≤s≤1`, with h decaying faster than every power. Writing that line, with h depending only on μ, a, J and γ, and "interactions Φ_s, Φ′_s with H_s=H_(Φ_s)" in place of "local decompositions", would fix the quantifiers.

## N01 — D9's closing `### Dependencies` paragraph and the abbreviation "BHM"

The `### Dependencies` paragraph that now closes D9 lists only what D9.Core needs, so it does not say that D9.SecondOrder and D9.SpectralFlow rest on D9.LiebRobinson; one sentence would. The sections cite "BHM v1", an abbreviation the References entry (Bravyi–Hastings–Michalakis) does not carry.

## Previous findings

- R01 (norm and commutator bound unstated) — repaired: "N_μ(Φ) = sup_(u∈Λ) Σ_(Z∋u) ‖Φ(Z)‖ |Z| exp(μ diam Z)" and "‖[τ_t(O_A),O_B]‖ ≤ C_LR |A| ‖O_A‖ ‖O_B‖ exp(−μ(dist(A,B)−v_LR |t|))" for disjoint nonempty supports, with `C_LR=2`, `v_LR=2a/μ`; both rederived (table, rows 1–2). The comparison of norms it asked to be stated is now stated, and is the subject of R01 above.
- R02 (decay class undefined) — repaired: "The decomposition is (J,μ,α)-decaying when ‖O_(r,x)‖ r^α exp(μr)≤J for every r,x", with `K≤c₁(μ)`, the reading of −1 and the fixed-D exponents `α,β≥2D+2` now stated.
- C01 (gap hypothesis) — repaired: "fix γ>0 … every eigenvalue of H_s lies in I(s)=[a(s),b(s)] or has distance at least γ from I(s)", "supp χ⊂(−γ,γ)".
- C02 (TeX labels) — repaired: printed definition, lemma, equation and page numbers, all checked.
- C03 (entropy credited to Mathlib) — repaired: "Tau Ceti native QuantumSpin … and the matrix entropy identities named above".
- C04 (description) — repaired: the description now states the shortened needs paragraph, the new reference and the order D9.Core → D9.LiebRobinson → D9.SecondOrder, D9.SpectralFlow.
- N01 (layer needs line, placement) — repaired: the parent line names external prerequisites only, and the new sections precede Examples and Dependencies.

## Verified sound

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D9.LiebRobinson bound, `C_LR=2`, `v_LR=2a/μ` | iterated commutator; chain `Z_1..Z_n` from A to B; t=0; a=0 | chain sum ≤ `|A|aⁿe^(−μ dist)` (`dist≤∑diam Z_i`); total `2|A|‖O_A‖‖O_B‖e^(−μ dist)(e^(2a|t|)−1)`; t=0 gives 0 ≤ right side | holds | none |
| 2 | Disjointness in row 1 | `A=B={x}`, `O_A=σ₁`, `O_B=σ₃`, t=0 | `‖[σ₁,σ₃]‖=2`; n=0 term `2‖O_A‖‖O_B‖` not covered by `e^(2a|t|)−1=0` | hypothesis needed; present | none |
| 3 | `M_λ≤N_μ` on intervals of ℤ, `0<λ≤μ` | `Φ({0})=1`, `Φ({10,11})=e^(−μ)/2`; disjoint `I_n`, norm `e^(−μn)/(n+1)` | `N_μ=1`, `M_λ=1+e^(λ−μ)/2>1`; second: `N_μ=1`, `M_μ=∑1/(n+1)=∞` | false | R01 |
| 4 | No general comparison: squares on ℤ², long pairs on ℤ | r×r squares, `e^(−3μr)`; pairs `{x,x+n}`, `n⁻²` | squares: `N_μ≤∑r⁴e^(−μr)<∞`, `M_λ` term `≥e^(λ(r²−1)−3μr)→∞`; pairs: `M_λ=e^λπ²/3`, `N_μ=∑4n⁻²e^(μn)=∞` | holds | none |
| 5 | Decay class and Lemma 6.2 collar bound | source (4.8), (6.6) | README `‖O_(r,x)‖r^αe^(μr)≤J`; `c₀(q+j)q⁴K²‖O‖e^(−μj)`, `α≥6`, `K≤c₁`: same as source | agrees | none |
| 6 | D9.SecondOrder, D=2 and fixed D | source Lemma 6.1; D=2 in the D-formulas; D=1 | D=2: `α,β≥6`, `r¹`, `(q+j)¹q⁴` as source; per-site sum `∑p^D·p^D·p^(−α)` converges iff `α≥2D+2`; `‖S_B‖≤cq^DK` gives `q^(2D)` | consistent; fixed D is a target, as the text says | none |
| 7 | D9.SpectralFlow filter | `F=i(sign/2−∫₀ᵗφ)`, kernel `e^(iωt)` | `F′=i(δ−φ)`, `−iωF̂=i(1−χ)`, `F̂=−(1−χ(ω))/ω=−1/ω` for `|ω|≥γ`; F odd, imaginary, A†=−A | holds | none |
| 8 | `P′=[A,P]`, `U′=AU` and the sampled **Check** | `H_s=[[0,s],[s,1]]`, `P=diag(1,0)` | `A₀₁=−1/(0−1)=1`, `A₁₀=−1`; `AP−PA=[[0,−1],[−1,0]]`; perturbation theory `P′₁₀=1/(0−1)=−1`; `(U†PU)′=U†(−AP+[A,P]+PA)U=0`; `U′=iDU`, `D=iA` gives `−[A,P]` | holds | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D9 (parent), D9.Core | CStarAlgebras §2.1 | yes, main | yes: state extension | heading "2.1 State extension (C2.1)" |
| D9 (parent), D9.Core | CStarAlgebras §2.2 | yes, main | yes: irreducible representations | heading "2.2 … (C2.2)" |
| D9 (parent), D9.Core | CStarAlgebras §5.1 | yes, main | yes: C*-norms on tensor products | heading "5.1 … (C5.1)" |
| D9 (parent), D9.Core | CStarAlgebras §5.2 | yes, main | yes: tensoring maps and functionals | heading "5.2 … (C5.2)" |
| D9 (parent), D9.Core | CStarAlgebras §5.4 | yes, main | yes: inductive limits | heading "5.4 … (C5.4)" |

D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow cite no other roadmap.

- Source locators checked against the text: 9, all in Bravyi–Hastings–Michalakis arXiv:1001.0344v1 (bhm lines 723–743 Definitions 4.1–4.2, printed p. 18; 1252–1289 Lemmas 6.1–6.2 and (6.2)–(6.6), p. 30; 1390–1418 (6.20)–(6.26), p. 33; 1473–1491 (7.2)–(7.4), p. 34; 1496–1534 Lemma 7.1, (7.5)–(7.8), p. 35; 1588–1613 (7.12)–(7.17), Lemma 7.2, p. 37; 259–260 the remark that arbitrary D is a straightforward generalization).
- Library: `Matrix.vonNeumannEntropy` and the entropy identities are named in the body of D9.Core (lines 3677–3692) and in the Tau Ceti supplier contract, so "named above" resolves.
- Cross-roadmap citations resolved: 5 (CStarAlgebras on main). Ownership: no other roadmap on main or open states a Lieb–Robinson bound; the consuming roadmap of the same pull request cites D9.Core, D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow and defines none of them again.
- Record: no layer or item of the README at the merge base is removed; the former D9 text stands whole under D9.Core. Fingerprint record: D9 `strengthened`, which is right (three new targets).
- Dependency check: `depcheck: 95 roadmaps, 408 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/OperatorAlgebraDynamics/Suggested.lean`: 18 `declaration uses sorry` warnings, nothing else; the file is unchanged by the pull request.
- Title and description: read against the head; the paragraph on this roadmap agrees with it.
- Seeded sample: "Check" is row 8; the saddle flow, D5.Fields and the concrete Cuntz families lie in text the change neither touches nor affects.
- Filed text: none found.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; nothing shared.

Source independence: changed passages only; 6 passages compared with 1 source (bhm Definition 4.2, Lemmas 6.1, 6.2, 7.1, equations (7.12)–(7.13), Lemma 7.2), none shared beyond forced formulas; largest share williams-cpcsa-draft31, about 34 of about 90 locators; contents not compared, no layer being added, removed or reordered.

Research link: the new D9 sections state the locality estimates and exact quasi-adiabatic band transport that Bravyi–Hastings–Michalakis (2010) use for stability of topological order, resting on the Lieb–Robinson bounds of Hastings–Koma (2006) and Nachtergaele–Sims; D9.Core is Bratteli–Robinson's thermodynamic limit. Rests on the README and the text read.

Scope: mainstream mathematics — the three sections the pull request adds are stated in Bravyi–Hastings–Michalakis, J. Math. Phys. 51, 093512 (2010), venue read from the arXiv record's journal reference; mathematical physics with theorems; no cited author matches the pull request's author; lowest rung is Tau Ceti's QuantumSpin API at the pin.

## Filed text

Filed text: none found.

## Not verifiable

- The fixed-dimension estimates of D9.SecondOrder (`α,β≥2D+2`, `r^(D−1)`, collar `(q+j)^(D−1)q^(2D)`) are stated by no source; the exponents were traced through the source's two-dimensional proof and are consistent, and the text marks them as targets, but no proof was read.
- Hastings–Koma (2006) and Nachtergaele–Sims, which the source cites for the Lieb–Robinson bound, were not opened; the bound was rederived instead.

## Source issues

- **Misprint** in bhm at Section 7.1, text after equation (7.3), p. 34: the source says oddness of F makes D_s anti-Hermitian; it should be Hermitian, F being odd and purely imaginary and D_s carrying a factor i; affects nothing.
- **Error** in bhm at Lemma 7.1, equations (7.7)–(7.8), p. 35: the source evaluates the filter integral as the transform at E_j−E_i and concludes ∂P=i[D,P]; with that transform the sign is reversed, and it should read ∂P=−i[D,P], with U′=−iDU; affects the proof.

## For the human reviewers

- none
