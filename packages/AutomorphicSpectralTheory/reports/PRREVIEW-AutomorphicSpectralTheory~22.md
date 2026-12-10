# Review of AutomorphicSpectralTheory (pull request #4856 at c55486b)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 75 lines changed since `3ada124`: the new sections §0.52, §2.26 and §2.27 and the list lines added with them. Three findings, each a one-sentence repair: §0.52 deduces admissibility of an irreducible unitary Hilbert representation at a finite place from a supplier section that proves it only for irreducible smooth representations; a Check of §2.26 calls the trivial representation of every noncompact `G(k)` non-tempered, which fails for `GL₁`; and the regularity condition `A_M^w=A_G` in the elliptic decomposition of §2.27 excludes the `SL₂(ℝ)` example of its own Check. Two small corrections and two format notes (carried) do not block; nothing is left for a human to decide.

## R01 (P2) — §0.52 obtains admissibility at a finite place from a section that states it only for irreducible smooth representations

Everything in §0.52 rests on `dim π^K<∞` ("`π` is irreducible, hence admissible; this is what makes smooth endomorphisms trace class", line 784), and the *Needs:* line (794) gives SmoothRepresentationsOfLocalGroups SR.3a.1 for it. That section's item "Irreducible representations are admissible" is about an irreducible smooth `V`. Here `π` is a topologically irreducible unitary representation on a Hilbert space, and that its smooth vectors are admissible (or even algebraically irreducible) is a separate theorem, Bernstein's, which passes the uniform bound of SR.3a.2 to the Hilbert corner `H^K`; a dense finite-codimensional subspace argument from SR.3a.1 alone does not give it. The theorem is stated on `main` as SmoothRepresentationsOfLocalGroupsPartII §2.6 (*unitary-irreducibles-admissible*), whose own text says reductivity enters "through uniform admissibility". So an implementer of §0.52 has no cited input for its first step at finite places.

That roadmap cites this one (its *Needs:* line naming §7.0b), so citing its §2.6 here would make the two cite each other. The smallest repairs that keep one direction: either make it a hypothesis at finite places ("`π` irreducible unitary with admissible smooth vectors"; the consumer, which already cites SmoothRepresentationsOfLocalGroupsPartII, supplies it from §2.6 there), or keep the deduction and name what it uses: SR.3a.2 (uniform admissibility) with the passage of the bound to `H^K` written as a step of this section. The same sentence in the supplier contract (line 3878) and the Layer 0 Dependencies (line 803) follows.

## R02 (P2) — The last Check of §2.26 is false for groups that are noncompact only through their centre

"The trivial representation of a noncompact `G(k)` has the constant coefficient `1`, which is not `≪Ξ_G` because `Ξ_G(a_n)→0`: it is not tempered" (line 1809). For `G=GL₁`, `G(k)=k^×` is noncompact, `P_min=G`, `Ξ_G=1`, and the trivial character satisfies `|1|≤Ξ_G`: it is tempered. The roadmap says so itself two sections later: the `GL₁` Check of §2.27 takes `X_temp(G)` to be the whole unitary dual of `k^×`. The same holds for every `G` anisotropic modulo its centre (`D^×`). The `a_n` of the sentence exist only for `PGL₂`.

Repair: restrict the sentence, for instance "The trivial representation of `PGL₂(k)` has …", or "of a `G(k)` that is not compact modulo its centre has the constant coefficient `1`, which is not `≪Ξ_G` because `Ξ_G` tends to zero along `M_min^+` modulo the centre".

## R03 (P2) — In the elliptic decomposition of §2.27 the condition `A_M^w=A_G` is not the regularity condition, and it excludes the section's own `SL₂(ℝ)` example

In §2.27 `A_M` is the split central torus of `M` (representations are "square-integrable modulo `A_M(k)`", measures are fixed "on `A_M(k)`"). With that meaning the condition "with `A_M^w=A_G`" (line 1824) fails for `G=SL₂`, `M` the diagonal torus and `w` the nontrivial Weyl element: `w` inverts `A_M=𝔾_m`, so `A_M^w=μ₂` (points `{±1}`), while `A_G=1`. The statement would then give `R_ell` spanned by the discrete series only, and `D₁⁺` and `D₁⁻` would lie in neither summand, so the claimed complement fails; and the fourth Check of the section says that `D₁⁺−D₁⁻`, which comes from exactly this `w`, is elliptic. The condition meant (and the one for which the source's formula `|det(1−w)|` on `𝔞_M/𝔞_G` is nonzero) is on the real vector spaces: `w` fixes only `𝔞_G` in `𝔞_M`. On `SL₂`: `𝔞_M=ℝ`, `w=−1`, fixed space `0=𝔞_G`, `det(1−w)=2`.

Repair: write `𝔞_M^w=𝔞_G` (the section already writes `i𝔞*_{M,k}`), or "`w` has no nonzero fixed vector in `𝔞_M/𝔞_G`".

## C01 — §0.52 takes a Schwartz algebra on a local group from a section that constructs the adelic one

The fourth item of §0.52 (line 782) uses "the Schwartz algebra of rapidly decreasing functions on `G(F)` of AutomorphicFormsOnReductiveGroups §0.3 at an infinite place". That section constructs `AdelicSchwartzFunction(G)` for a group over a number field, with the archimedean group `G∞` as a factor; a connected reductive group over `F=ℝ` or `ℂ` is not given there as such a factor. One clause would say what is meant: the same seminorms `sup_g H(g)^r|L(u)R(v)f(g)|` on `G(F)`, with the norm of a faithful representation as height, and the integrability of `H^{−r}` proved there for `G∞`.

## C02 — The source locator of §0.52 covers `C_c^∞` test functions, not the Schwartz algebra

[BP15] §2.2 states that `π(f)` is a smooth endomorphism for `f∈C_c^∞(G(F))` (any irreducible unitary `π`) and for `f` in the Harish-Chandra algebra when `π` is tempered. The fourth item of §0.52 states it for the rapidly decreasing algebra and every irreducible unitary `π` at an infinite place. That is true (every `L(u)R(v)f` is integrable, so `π(u)π(f)π(v)=π(L(u)R(v)f)` up to the usual anti-involution, bounded in operator norm by an `L¹` seminorm), but it is the section's own derivation; saying so beside the locator (line 792) keeps a reader from looking for it in the source.

## N01 — The orbit step in the route of §4.22 is a pinned Mathlib theorem that the route could name

The route (line 2617) obtains the homeomorphism `Γ_H\H→[H]` "by the Baire category theorem". That step is Mathlib's `isOpenMap_smul_of_sigmaCompact` (`Mathlib.Topology.Algebra.Group.OpenMapping`). Naming it on the *Needs:* line would tell an implementer the step is already in the library.

## N02 — The Layer 4 Dependencies paragraph does not mention the elliptic theory that §§4.21–4.22 use

Line 2634 says only "Compact quotient kernels use the measurable kernel and trace API". A clause naming PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1 for §§4.21–4.22 would keep the paragraph in step, as the Layer 0 and Layer 2 paragraphs now are for the new sections.

## Previous findings

The previous review (at `3ada124`) had no finding (no R-numbered point). Its other remarks:

- N01 — not repaired (text untouched): "by the Baire category theorem", now at line 2617; carried above.
- N02 — not repaired (text untouched): "Compact quotient kernels use the measurable kernel and trace API", now at line 2634; carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.52 trace formula `tr(π(g)T)=Σ_j⟪y_j,π(g)x_j⟫` | rank one `T_{x,y}`, conjugate-first form; `GL₁`, `χ` | `π(g)T_{x,y}z=⟪y,z⟫π(g)x`, trace `⟪y,π(g)x⟫` (§0.9 Check: `tr(v↦⟪u,v⟫w)=⟪u,w⟫`); `GL₁`: `T_{c,1}z=cz`, trace `χ(g)c`; terms `≤‖x_j‖‖y_j‖` | true | none |
| §0.52 standing hypothesis (admissible at finite places) | SR.3a.1 item versus Hilbert `π` | SR.3a.1: irreducible smooth `V`; needed: `dim H^K<∞` for topologically irreducible unitary `H`, stated only in SmoothRepresentationsOfLocalGroupsPartII §2.6 | not supplied | R01 |
| §0.52 Checks 1, 3, 4 | compact `G`; `f=vol(K)⁻¹1_K`; trivial action on `ℓ²` | finite-dimensional, matrix trace; `π(f)=e_K`, trace `dim π^K`; identity is `G×G`-fixed, trace `Σ1=∞` | true | none |
| §2.26 `Ξ` for `PGL₂`, `a_n=diag(ϖ^n,1)` | Macdonald formula at trivial Satake parameter | `q^{−n/2}((n+1)q−(n−1))/(q+1)=q^{−n/2}(1+n(q−1)/(q+1))`; `δ_B(a_n)=q^{−n}`; ratio linear in `n` | true | none |
| §2.26 convergence Check | `vol(Ka_nK)=(q+1)q^{n−1}` | `Σ_n(q+1)q^{n−1}·q^{−n}(1+cn)²·n^{−d}≍Σn^{2−d}`, finite iff `d>3` | true | none |
| §2.26 uniform bound | `e,e′∈π^{K′}`; archimedean `K`-types | `dim span(Ke)≤[K:K∩K′]`, so `C=[K:K∩K′]`, no dependence on `π`; real case `Σ_ρ d(ρ)²c(ρ)^{−k}<∞` gives `‖Δ_K^n·‖` ([BP15] (2.2.2), (2.2.6)) | true | none |
| §2.26 Check 4 (trivial representation) | `PGL₂`; `GL₁`; `D^×` | `PGL₂`: `Ξ(a_n)→0`, `1` not `≪Ξ`; `GL₁`: `Ξ=1`, `1≤Ξ`, tempered | false as stated | R02 |
| §2.27 inversion | compact `G`; `GL₁`; measure scaled by `c` | `d(π)=dim π/vol`, `Σ_π d(π)χ_π=δ_e`, Peter–Weyl; `π(f)↦cπ(f)`, quotient measure `↦c`, `d(σ)↦c⁻¹d(σ)` | true | none |
| §2.27 `μ(π)=d(σ)μ_M(σ)` against §2.2 and source | `GL₂` unramified, `z` of modulus one | §2.2: `μ⁻¹=c(z)c(z⁻¹)`, so `μ` is the squared modulus of `(1−z)/(1−q⁻¹z)`, `0` at `z=1`; source: `d(σ)j(σ)⁻¹`, `j=μ⁻¹` | agree | none |
| §2.27 elliptic condition | `SL₂`, `M=T`, `w≠1` | torus: `A_M^w=μ₂≠1=A_G`; vector space: `𝔞_M^w=0=𝔞_G`, `det(1−w)=2`; Check 4 needs `w` regular | misstated | R03 |
| §2.27 Check 4 | `i_B(sgn)`, `i_B(1)` on `SL₂(ℝ)` | `i_B(sgn)=D₁⁺⊕D₁⁻`, `R(w)=±1` on summands, virtual `D₁⁺−D₁⁻`, sum induced; `i_B(1)` irreducible, `R(w)` scalar, `W₀(σ)≠1` | true | none |
| Description: New units row and counts | table; diff against `main` | row "§0.52, §2.26, §2.27, §4.21, §4.22" = the five added headings; 42 files: 38 `README.md`, 4 `Suggested.lean`, none of the Lean files here | agrees | none |

The rows for the untouched statements stand as in the previous review, of `3ada124`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.52 | NoncommutativeGeometry N1 | yes, N1.Tensor | yes: completed projective tensors of locally convex spaces over `ℂ` | on `main`; cited here on `main` already |
| §0.52 | AutomorphicFormsOnReductiveGroups §0.3 | yes | partly: adelic algebra with archimedean factor | C01 |
| §0.52 | AutomorphicFormsOnReductiveGroups §2.2 | yes | yes: analytic admissibility of irreducible unitary representations of real groups | |
| §0.52 | SmoothRepresentationsOfLocalGroups SR.3a.1 | yes | no: irreducible smooth only | R01 |
| §2.26 | SmoothRepresentationsOfLocalGroups SR.3.3 | yes | yes: tempered by exponents, agreeing with the `L^{2+ε}` condition | |
| §2.26 | AutomorphicFormsOnReductiveGroups §2.4 | yes | yes: `IsTempered` by `L^{2+ε}` coefficients | |
| §2.26 | AutomorphicFormsOnReductiveGroups §2.24 | yes (added by this pull request) | yes: `cartan_integral`, density `≤2^{−dim 𝔫}e^{2ρ₀(Y)}` | |
| §2.26 | ReductiveGroupsPartII RG2.4.4 | yes | yes: `G=KZK` for a special point | |
| §2.27 | SmoothRepresentationsOfLocalGroups SR.3.3 | yes | yes: square-integrable, tempered, formal degree | |
| §2.27 | AutomorphicFormsOnReductiveGroups §2.4 | yes | yes: real tempered and discrete series | |

- Source locators checked against the text, all in [BP15] (arXiv v3): §1.5 with Proposition 1.5.1 (i), (v), (vi) and the definition of `𝒞(G)` (bp-arch lines 1080–1160); §2.2 (lines 1771–1901); §2.6 with Theorem 2.6.1, printed pp.58–60 (lines 2224–2331); §2.7, pp.61–63 (lines 2334–2424); §7.2, pp.180–181 (lines 6775–6833). Each supports the statement cited, except as in C02. All these locators were given by the consumer's README on `main`.
- Seeded sample: of the 15 targets only §2.2 and §0.48 are touched (cited by §2.27); §2.2's `μ_M=j⁻¹` was compared with the new `μ(π)`. The others lie in untouched text. The README flags no locator as unverified.
- Placement of the additions: §0.52 directly after §0.51 and before the Layer 0 Examples; §§2.26–2.27 directly after §2.25 and before the Layer 2 Examples; the tokens `0.52`, `2.26`, `2.27` do not occur in the README on `main`. The five changed old lines each gain one sentence at their end, inside the Dependencies, the downstream consumers and the supplier contracts; one reference entry added. No heading removed, no layer changed.
- Consumer side resolved: GanGrossPrasadUnitaryGroups cites §0.52, §2.26 and §2.27 in its *Needs:* lines and its supplier contract, for what these sections state.
- Dependency check: `depcheck: 33 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged): two `sorry` warnings (lines 42 and 84), nothing else.
- Description read at its live text for what it says of this roadmap (New units row, the GanGrossPrasadUnitaryGroups bullet, the note on targets resting on a cited source, first-cited roadmaps, the #3027 bullet): no sentence contradicted by this head. NoncommutativeGeometry, SmoothRepresentationsOfLocalGroups and ReductiveGroupsPartII are suppliers on `main` already.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared with the new sections. SmoothRepresentationsOfLocalGroupsPartII §2.6 owns the admissibility of irreducible unitary representations at finite places (R01); the other open change to this README is #3027's §4.5a and its supplier row, which the description states.

Source independence: changed passages only; 6 passages compared with 1 source ([BP15] §§1.5, 2.2, 2.6, 2.7, 7.2), none shared beyond formulas and standard names; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The pull request's live head is later than `c55486b`; this review reads `c55486b` and did not compare the two.
- The description's statements about the other 37 folders: each has a review of its own; not recounted here.
- [Art05] §21, p.135, the locator of the untouched §2.2: not reopened this round.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
