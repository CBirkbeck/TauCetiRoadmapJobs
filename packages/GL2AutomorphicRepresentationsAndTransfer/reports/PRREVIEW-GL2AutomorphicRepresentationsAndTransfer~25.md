# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 70e094a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 124 changed lines since `6efc72c`. The seven new units (R16.2.14–R16.2.16, R16.3.10, R16.3.11, R17.3.13, R17.4.18) were recomputed and hold mathematically, and their supplier and consumer citations resolve. The one finding of the previous review is not repaired: R17.3.13 still defines the field of rationality and proves exact descent for GL₂ without citing AutomorphicFormsOnReductiveGroups §5.7 on main, which owns both. Two small corrections and two format notes also remain, none blocking; nothing is left for a human to decide.

## R01 (P2) — R17.3.13 restates the rationality field and the GL₂ exact descent that AutomorphicFormsOnReductiveGroups §5.7 on main owns

Whoever implements R17.3.13 as written builds a second field of rationality and a second local and finite-adelic descent for GL₂, with nothing identifying them with the ones another roadmap already plans. Since the previous review the section changed only in its code spans; the *Needs:* line (line 2148) still does not name §5.7.

AutomorphicFormsOnReductiveGroups §5.7 defines `rationalityField` "as the fixed field of its isomorphism stabilizer" and calls itself "the common owner of the scalar twist, stabilizer field and Clozel arithmetic finiteness theorem". Its `localExactDescent` gives every irreducible admissible complex representation of `GL_n(F_v)` a model over its rationality field, unique up to homothety, and `glFinitePart_exactDescent` does the same for finite-adelic `GL_n`. R17.3.13 overlaps it in three places: line 2135 defines `Q(π′_f)` again as "the fixed field of the σ∈Aut(ℂ) with `σπ′_f≅π′_f`"; the split-place clause (line 2137) is `localExactDescent` at n = 2 (the source's own Lemma I.2.1 is that statement, with no condition on the central character); and the third Check (line 2146), D = M₂(F), is `glFinitePart_exactDescent` at n = 2 with trivial central character.

The smallest repair: take `Q(π′_f)` to be §5.7's rationality field; at the places where D splits, cite §5.7's `localExactDescent` at n = 2 for existence and uniqueness of the model, keeping the newvector and ±1 descriptions as identifications of that model; say in the third Check that for D = M₂(F) the statement is §5.7's `glFinitePart_exactDescent`; and add AutomorphicFormsOnReductiveGroups §5.7 to the *Needs:* line and to that roadmap's entry under Exact supplier contracts. The models at the places where D ramifies, the Hecke-module clause and the assembly over `D×(A_{F,f})` stay R17.3.13's own.

## C01 — R16.2.15 gives no locator for the Kirillov-model theorem, although the README's own Jacquet–Langlands source states it

A reader cannot tell that the first two bullets of R16.2.15 are classical. Jacquet–Langlands, §2, Proposition 2.9 (UBC retypeset p. 20; jl70-ubc line 1407) gives the containment of the Schwartz functions on F× and the uniform smoothness, and Theorem 2.13 (p. 28; jl70-ubc line 1992) the existence and uniqueness of the Kirillov model. A Source line would do: `[jl70-ubc], §2, Proposition 2.9, p. 20, and Theorem 2.13, p. 28 (UBC retypeset pagination)`.

## C02 — R16.2.15 does not say that its Kirillov map is the one AutomorphicLFunctionsAndLocalFactors AL.2.2 builds inside its proofs

AL.2.2's route says to "construct the `GL₂` Kirillov model and its compactly supported functions in the proof of the existence and dimension statements". R16.2.15's route builds W↦φ_W and the containment of `C_c^∞(F×,ℂ)` independently from SmoothRepresentationsOfLocalGroups SR.5.1, so an implementer could produce two Kirillov maps. One clause in the route, saying that this target states the construction AL.2.2's proofs use, and AL.2.2 on the *Needs:* line, would settle it.

## N01 — Two of the new passages still write TeX-style braces outside code spans

`π^{GL₂(O)}` at the end of the route of R16.3.11 (line 779) and `ψ_{K_q}` in the second Check of R17.4.18 (line 2641). The cases in R17.3.13 are now in code spans.

## N02 — Untouched text: R16.6.7 (lines 1123, 1139 and 1219) has the same braces outside code spans

`|det|_f^{−(k−2)/2}` and `K₁^{pt}`. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R16.2.14 classification, every nonarchimedean F | 𝔽₃((t)); I(ν^{1/2},ν^{−1/2}); I(1,1) | f(bg)=\|a/d\|f(g) there, constants satisfy f(bg)=f(g), so trivial is quotient, St sub; ratio 1∉{1/3,3} | holds | none |
| R16.2.15 Kirillov realization | b=(a u;0 d); spherical α≠β, α=β; St | diag(x,1)b=d·n(xu/d)·diag(xa/d,1); germs c^{v(x)} shift to c·c^{v(x)}, c=q^{−1/2}α; St: \|a\|^{1/2}·\|a\|^{1/2}=\|a\| | holds | C01, C02 |
| R16.2.16 splitting over L of characteristic 0 | ζ=1 trivial character; \|GL₂(𝔽_p)\|; uncountable L | Ind_B(1) nonsplit, quotient St; (p²−1)(p²−p)≡0 mod p; π has countable dimension, so a countable field of definition embeds in ℂ | holds | none |
| R16.3.10 norm twists of the vexing type | θ^σ; x=5, order 8; a(λ)=0 | λ∘N σ-fixed, θ/θ^σ=θ₀/θ₀^σ; θ₀^{−4} of order 2; dimension q−1=4; a(λ)=0 gives n=m | holds | none |
| R16.3.11 selectors, ψ²≠1 | a=1 and a≥2 odd p; St⊗χ; supercuspidal E unramified, ramified; ℚ₂ ψ(5)=i | squaring bijective on 1+p^{a−1} mod p^a; det≡αδ; c(Π′)=a, ≥a+1, 2a(χψ⁻¹)≥2a, 2a(θ) or a(θ)+1 >a(det); ℚ₂: ker ψ=1+16ℤ₂, a=4, a(ψ²)=3, dimension 2 | holds | none |
| R16.3.11 selectors, ψ²=1 | χ₁=χ₂=ψ on O×; χ∘det | twist by ψ̃⁻¹ unramified principal series, one spherical line; χ(det)=ψ(det) on GL₂(O) iff χ\|O×=ψ | holds | none |
| R16.1.3 K₀=K₁·Z(O), used by R16.3.11 (Fixed-space comparison) | g∈K₀(pⁿ), last-row K₁ | g·g₂₂⁻¹ has g₂₂=1; Z(O) acts on K₁-fixed vectors by ψ⁻²(δ), matching ψ(α/δ)ψ⁻¹(det) | holds | none |
| R17.3.13 rational models | ι(a+bj)=a−b̄j; χ∘Nrd; ramified χ_v | ι=j⁻¹·x̄·j is an anti-involution; t(a+bj)t⁻¹=a+(t/t̄)bj, N(−b̄/b)=1; χ_v²=1 gives ±1; diag(u,1)∈K₁ with χ_v(u)=−1 | holds | R01 |
| AutomorphicFormsOnReductiveGroups §5.7 against R17.3.13 | split v; D=M₂(F) | `localExactDescent` at n=2 is the split clause; `glFinitePart_exactDescent` at n=2 contains the third Check | restated | R01 |
| R17.4.18 root numbers | u=χ(ϖ)q^{1/2−s}; K_q split, unramified, ramified; q=3 | L-ratio (1−u)/(1−u⁻¹)=−u; split (−μ(q))²=1; unramified μ(q)²=1 gives −1; ramified −μ(q); −2≡1 mod 3 split, −1 nonsquare | holds | none |
| Downstream-consumer lines added | five consumer READMEs at this head | ids cited in Exotic 1.2–1.4, 5.2, 5.5, 10.5; PLLII 3.3; GL2MLII 0.5, 3.6 and, through its contract, 4.2; Hodge 0.2, 0.5, 10.3, 10.7–10.9; RankOne 3.1, 4.2, 4.3, 6.1 | match | none |

- Previous findings: R01 not repaired (line 2148 unchanged); C01 and C02 not repaired; N01 partly (R17.3.13 repaired, lines 779 and 2641 not); N02 is untouched text.
- Source locators checked against the text: 6 (wal85 Lemma I.1 p. 123, line 93; Lemmas I.2.1 and I.2.2 p. 124, lines 132 and 154; §II.1 and its remark pp. 147–148, lines 830–845; jl70-ubc Proposition 2.9 p. 20, line 1407; Theorem 2.13 p. 28, line 1992).
- Supplier sections opened at this head: AutomorphicFormsOnReductiveGroups §5.7; AutomorphicLFunctionsAndLocalFactors AL.2.2 (Kirillov construction and newvector needs); this README's R16.1.3, R16.2.10 Check, Conventions on K₁.
- Cross-roadmap citations: the five consumers' citations of the seven new ids resolved, section by section; the resolver's three leads (AlgebraicModularFormsAndSerreWeights R15.2, R15.3; `LocallySymmetric.AutomorphicForm`) lie in untouched text.
- Dependency check: `depcheck: 47 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. All 37 changed files are READMEs of the pull request's own roadmap folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` exits 0 with 19 `sorry` warnings and nothing else; the file is unchanged by this pull request.
- Automatic checks: one failed, TeX-style syntax outside code spans, real in two changed lines (N01) and three untouched lines (N02).
- Seeded sample: none of the 13 targets lies in changed text; "Fixed-space comparison" is affected through R16.3.11 and is the row for R16.1.3 above. Pull-request text: its table lists the seven units, and its note on the torus-fixed vector of R17.3.13 agrees with the head.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicSpectralTheory; shared objects: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 the stated target, C02) and the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18). Beyond these lists, the rationality field and GL₂ exact descent are owned by AutomorphicFormsOnReductiveGroups §5.7 (R01).

Source independence: changed passages only; 6 passages compared with 2 sources (R17.3.13's statement, route and ramified clause against wal85 Lemma I.1, Lemmas I.2.1–I.2.2 and §II.1; R16.2.15 against jl70-ubc Proposition 2.9 and Theorem 2.13), none shared; largest share langlands80, 24 of 201 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; R16.2.1 on main cites the same place.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read in this round; the statement was checked against wal85 alone.

## Source issues

- none

## For the human reviewers

- none
