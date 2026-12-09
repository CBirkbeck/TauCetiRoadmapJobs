# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 124 changed lines since `6efc72c`. The seven new units (R16.2.14–R16.2.16, R16.3.10, R16.3.11, R17.3.13, R17.4.18) were checked by computation, against their suppliers on main and against the five consumers that cite them, and all seven hold mathematically. The one finding is that R17.3.13 defines the field of rationality and proves exact descent for GL₂ again, without citing AutomorphicFormsOnReductiveGroups §5.7 on main, which owns both. There are two small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — R17.3.13 restates the rationality field and GL₂ exact descent that AutomorphicFormsOnReductiveGroups §5.7 on main already owns

As written, whoever implements R17.3.13 builds a second field of rationality and a second proof of local and finite-adelic descent for GL₂, and nothing identifies them with the ones the library already plans.

AutomorphicFormsOnReductiveGroups §5.7, unchanged at this head, calls itself "the common owner of the scalar twist, stabilizer field and Clozel arithmetic finiteness theorem below, for arbitrary number fields". It defines `rationalityField`. Its `localExactDescent` gives every irreducible admissible representation of `GL_n(F_v)` a model over its rationality field, unique up to homothety, and its `glFinitePart_exactDescent` does the same for finite-adelic `GL_n`. R17.3.13 overlaps it in three places. Line 2135 defines Q(π′_f) afresh as "its field of rationality, the fixed field of the σ∈Aut(ℂ) with σπ′_f≅π′_f". The split-place clause (line 2137) is `localExactDescent` at n = 2, extended to L ⊇ Q(π′_v); its newvector and one-dimensional descriptions follow from uniqueness up to homothety. The third Check (line 2146), the case D = M₂(F), is `glFinitePart_exactDescent` at n = 2 restricted to trivial central character. The Needs line (line 2148) does not list §5.7.

The smallest repair has four parts. Take Q(π′_f) to be §5.7's rationality field. At places where D splits, cite §5.7's `localExactDescent` at n = 2 for the existence and uniqueness of the local model, keeping the newvector description as the identification of that model. Say in the third Check that for D = M₂ the statement is §5.7's `glFinitePart_exactDescent`. Add AutomorphicFormsOnReductiveGroups §5.7 to the Needs line and to that roadmap's entry under Exact supplier contracts. The models at places where D ramifies, the Hecke-module clause and the assembly over `D×(A_{F,f})` remain R17.3.13's own.

## C01 — R16.2.15 states the Kirillov-model theorem with no locator, although the README's own Jacquet–Langlands source states it

A reader cannot tell that the first two bullets of R16.2.15 are classical rather than new. Jacquet–Langlands prove them over every nonarchimedean local field. Proposition 2.9 (UBC retypeset p. 20; jl70-ubc line 1407) gives the containment of `C_c^∞(F×)`, uniform smoothness and vanishing for |x| large. Theorem 2.13 (p. 28; jl70-ubc line 1992) gives the existence and uniqueness of the Kirillov model. The repair is a Source line: `[jl70-ubc], §2, Proposition 2.9, p. 20, and Theorem 2.13, p. 28 (UBC retypeset pagination)`.

## C02 — AutomorphicLFunctionsAndLocalFactors AL.2.2 already builds the GL₂ Kirillov model inside its proofs, and R16.2.15 does not say it is the same construction

AL.2.2.1's route says to construct the GL₂ Kirillov model and its compactly supported functions in the proofs of the newvector existence and dimension theorems. R16.2.15's route builds the map W↦φ_W and `C_c^∞(F×,ℂ) ⊂ K(π,ψ)` independently, from SmoothRepresentationsOfLocalGroups SR.5.1, so the library would carry two Kirillov maps. Would one clause in R16.2.15's route serve? It would say that the target states the construction AL.2.2's proofs use, and add AL.2.2 to the Needs line.

## N01 — The new text writes TeX-style sub- and superscripts outside code spans

The cases are `π^{GL₂(O)}` in the route of R16.3.11 (line 779), `π′_{f,L}` in R17.3.13 (lines 2136 and 2137) and `ψ_{K_q}` in the second Check of R17.4.18 (line 2641). Code spans would fix all of them.

## N02 — Untouched text: R16.6.7 (lines 1123, 1139 and 1219) has the same TeX-style braces outside code spans

The cases are `|det|_f^{−(k−2)/2}` and `K₁^{pt}`. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R16.2.14 classification over every nonarchimedean F | F=𝔽₃((t)); I(ν^{±1/2}); I(1,1); finite-order χ | ν(t)=1/3; constants lie in I(ν^{−1/2},ν^{1/2}), so its dual has St sub, trivial quotient; ratio 1∉{1/3,3}; \|χ(ϖ)\|=1≠q^{±1} | holds | none |
| R16.2.15 Kirillov realization | b=(a u;0 d); spherical α≠β and α=β; St | diag(x,1)b=d·n(xu/d)·diag(xa/d,1); germs c^{v(x)}, c=q^{−1/2}α, q^{−1/2}β; α=β: (T−c)f=c·c^{v(x)}, Jordan block; St acts by \|a\| | holds | C01, C02 |
| R16.2.16 L-coefficient splitting | trivial character, ζ=1; index of 1+pM₂(ℤ_p); L=ℂ | invariant form: μ(O)=qμ(p)=qμ(O), so μ=0, no retraction; (p²−1)(p²−p)≡0 mod p; ℂ case is SR.3a.1 on G/ϖ^ℤ | holds | none |
| R16.3.10 norm twists of the vexing type | general θ₀, λ; x=5, ord θ₀=8, a(λ)=2 | λ∘N is σ-fixed, so θ/θ^σ=θ₀/θ₀^σ; θ₀^{−4} has order 2, m=1, n=2; cuspidal type has dimension 4; dual lattice O(λ⁻¹∘det) | holds | none |
| R16.3.11 principal-series selectors | ℚ₇, cubic ψ; ℚ₂, ψ(5)=i; St⊗χ; supercuspidal | ψ(α/δ)=ψ(det)ψ⁻²(δ) since det≡αδ mod pᵃ; c(Π′)=a, ≥a+1, ≥2a, ≥a+1; ℚ₂: a=4, a(ψ²)=3, multiplicity 2; ℚ₇: 1, conductor 2 | holds | none |
| R16.1.3 K₀=K₁·Z(O), used by R16.3.11 (Fixed-space comparison) | n=0, n≥1 | K₀(pⁿ)/K₁(pⁿ)≅(O/pⁿ)ˣ via δ; a scalar z has δ=z; at n=0 both are GL₂(O) | holds | none |
| R17.3.13 rational models | Gelfand pair (D_v×,K_v×); χ∘Nrd; ramified χ_v at split v | t(a+bj)t⁻¹=a+(t/t̄)bj and N(−b̄/b)=1, so t exists; χ_v²=1 gives ±1; χ_v(u)≠1 on diag(u,1)∈K₁ | holds | R01 |
| AFRG §5.7 against R17.3.13 | split v; D=M₂(F) | localExactDescent at n=2 gives the split clause; glFinitePart_exactDescent at n=2 contains the third Check | restated | R01 |
| R17.4.18 root numbers | K_q split, unramified, ramified; q=3, μ=1 and μ(3)=−1; N deleted | V/ker N carries χ(ϖ)q^{1/2−s}, so ε=−χ(ϖ)q^{1/2−s}; unramified −1; ramified −μ(q); split (−μ(q))²=1; with N deleted, 1 | holds | none |
| Downstream-consumer lines added | five consumer READMEs at this head | citing sections: Exotic 1.2–1.4, 5.2, 5.5, 10.5; PLLII 3.3; GL2MLII 0.5, 3.6, 4.2 (through its contract); Hodge 0.2, 0.5, 10.3, 10.7–10.9; RankOne 3.1, 4.2, 4.3, 6.1 | match | none |

- Source locators checked against the text: 6 (wal85 Lemma I.1 p. 123, line 93; Lemmas I.2.1–I.2.2 p. 124, lines 132, 154; §II.1 and remark pp. 147–148, lines 830–846; ip23 §3.2, arXiv v2 lines 638–699; jl70-ubc Proposition 2.9 p. 20 and Theorem 2.13 p. 28, for C01).
- Supplier sections opened on main: 15 (SR.2.1; SR.2.3 *whittaker-functionals*; SR.3a.1 three targets; SR.5.1 two targets; SR.5.2 *segment-representations*; RG2.4.4; CFT Layers 7 (`artinMap_norm`) and 9; AGR §§2.7, 3.5; AL.2.1.4, AL.2.1.5, AL.2.2.1–AL.2.2.4; AFRG §5.7).
- Cross-roadmap citations resolved: every supplier citation of the seven units, all on main; the resolver's other leads (AlgebraicModularFormsAndSerreWeights R15.2/R15.3; `LocallySymmetric.AutomorphicForm`) lie in untouched text and resolve there.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`; the new ids collide with no id at the heads of the nine other open pull requests that change this README; no file outside the pull request's roadmap folders changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` exits 0 with 19 `sorry` warnings only; the file is unchanged by this pull request, and the flagged signature of `chevalley_power_congruence` keeps `0 < n`, so no binder is lost.
- Automatic checks: the one failure, TeX-style syntax, is real in four changed lines (N01) and three untouched lines (N02).
- Seeded sample: 0 of 13 targets lie in changed or affected text; R16.3.11 relies on R16.2.7's "Fixed-space comparison" only for K₀=K₁·Z(O), checked in the table.
- Ownership: 0 of the 41 open new-roadmap pull requests state a Kirillov model, the GL₂ classification, vexing types, rational models or Steinberg root numbers; on main, no other roadmap states the complex GL₂ classification in positive characteristic.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (on main, and its open revisions #3027, #2772, #4172, #4186, #4189), EndoscopicTransferAndUnitaryTraceComparison and AutomorphicSpectralTheory. Shared objects: the GL₂ Kirillov model, built inside AL.2.2's proofs and stated by R16.2.15 (C02; AL.2.2 owns the construction, this roadmap the stated target); the standard ε-factors, owned by AL.2.1.5 and consumed by R17.4.18. A search by object beyond these lists found the rationality field and GL₂ exact descent, owned by AutomorphicFormsOnReductiveGroups §5.7 (R01).

Source independence: changed passages only; 6 passages compared with 3 sources (R17.3.13's statement, route and ramified clause against wal85 Lemma I.1, Lemmas I.2.1–I.2.2 and §II.1; R17.3.13 against ip23 §3.2; R16.2.15 against jl70-ubc Proposition 2.9 and Theorem 2.13); none shared. Largest share: langlands80, 27 of 236 bracketed source citations. Arrangement not compared, since no layer is added, removed or reordered. bh06, cited by R16.2.14, could not be read.

Research link: the roadmap builds the local theory behind Jacquet–Langlands (1970) global transfer, Langlands–Tunnell (Langlands 1980) and Rohrlich–Tunnell (1997) characteristic-two modularity. The new R17.3.13 supplies Waldspurger's (1985) rational models, which Ichino–Prasanna (2023) use for Hodge classes. Rests on the README overview, wal85 §II.1 and ip23 §3.2.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: the Springer monograph has no legal open copy in the sources cache; R16.2.1 on main cites the same locator.
- [ip23] printed page 19: only arXiv v2 could be obtained, where §3.2 agrees (arXiv pp. 15–17); the publisher's PDF host is not in a licence class the sources service accepts.

## Source issues

- none

## For the human reviewers

- none
