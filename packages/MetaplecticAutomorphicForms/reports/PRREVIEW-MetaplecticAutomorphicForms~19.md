# Review of MetaplecticAutomorphicForms (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 37 lines changed since `49e29ba`: the two new units 3.46 and 3.47 and the list lines that go with them. Four findings, all in those two units: the convergence clause of 3.46 is false in one of the two adjacent ranks it covers; its deduction cites no provider for the tempered bound and names a decomposition that does not give it; 3.47 leaves unfixed three normalisations on which its signs and signatures depend; and its proof input cites two sections of this roadmap that do not state what it takes from them. Two small corrections and three format notes (two carried), none blocking; nothing is left for a human to decide.

## R01 (P2) — The convergence clause of 3.46 fails when `U(V)` is the larger group, and omits the case its consumer uses

3.46 ends "the integrals over `U(V)` of the oscillator matrix coefficients against tempered matrix coefficients, in equal rank and in adjacent rank, converge absolutely" (line 1165), and the hypothesis line says "equal or adjacent ranks" (line 1167). Neither says which of `n`, `n′` is larger, so the clause covers `n = n′ + 1`, where it is false.

Take `V` of signature `(1,1)` and `V′` a line. On the mixed model `S(ℂ)` attached to an isotropic line of `V`, the torus `b ∈ (0,1]` acts by `Φ(w) ↦ χ(b)·b·Φ(wb)` (Xue23 (3.1) with `r = 0`, `n′ = 1`), so for the Gaussian `Φ(w) = exp(−π|w|²)`, which is an eigenvector of the maximal compact subgroup, `|⟨ω(k₁bk₂)Φ, Φ⟩| = b/(1+b²)`. For the spherical tempered principal series the spherical coefficient is `Ξ`, with `Ξ(b) ≥ c·b(1+|log b|)`, and the Haar density in Cartan coordinates is comparable to `b^{−2}` near 0. The integrand is therefore at least `c(1+|log b|) d^×b` near `b = 0`: the integral diverges. In general the exponent of `a_i` is `n′ − n + 2i − 1`, positive for all `i ≥ 1` exactly when `n ≤ n′`. Xue's Lemma 3.2 and Proposition 3.4 integrate over the group of the smaller or equal dimension (Xue23 lines 457–462, 519–524: "Assume that `n ≥ n′`", integral over `U(V′)`).

The smallest change: say "for `n′ = n` or `n′ = n + 1`" in the last sentence and in the hypothesis line (the ranks of 3.47). The locator "Lemmas 3.1–3.4" also covers Lemma 3.3, the integral over `U(V′)` of two tempered matrix coefficients against the oscillator of `U(V′)` paired with a Hermitian line, in any rank. 3.46 does not state it, and it is the integral that GanGrossPrasadUnitaryGroups §3.8 uses for its integrated seesaw form; add it as a second convergence clause.

## R02 (P2) — The deduction in 3.46 names no provider for the tempered bound and the Cartan integration formula, and the decomposition it names does not give the estimate

The *Needs:* line of 3.46 (line 1171) lists 0.18, 2.3, 3.3 and 3.3b. The convergence statement also needs the bound of a tempered matrix coefficient by `Ξ` with a continuous seminorm, `Ξ ≪ δ^{1/2}ℓ^d` on the positive chamber, and the Haar density `≪ δ^{−1}` in Cartan coordinates `KA⁺K` (Xue23 (3.6)–(3.8), lines 438–454). None of the four sections states these, so an implementer has no cited source for half of the argument. AutomorphicSpectralTheory §2.26 states all three, for every reductive group over a local field of characteristic zero, and is already a supplier of this roadmap.

The proof input (line 1169) says the matrix coefficients "are such overlaps after the Iwasawa decomposition of the Siegel parabolic". The reduction that works is the Cartan decomposition for a minimal parabolic: on `A⁺` the action is a dilation times the factor `∏a_i^n ∏b_j^{n′−2r}` of Xue23 (3.1), and the two compact factors are absorbed by the uniform boundedness principle. The power factor is what makes the integral converge: for `a_i ≤ 1` the overlap bound alone is `p(Φ)p(Φ′)`, and `δ^{−1/2}(a)` times a power of the logarithm is not integrable.

The smallest change: add AutomorphicSpectralTheory §2.26 to the *Needs:* line, to the Layer 3 dependencies sentence and to the contract row; and replace the last clause of the proof input by the Cartan decomposition, the half-density factor (3.3b gives it) and the uniform bound over the compact group.

## R03 (P2) — 3.47 does not fix the additive character, the Whittaker datum or the signature of a skew-Hermitian space, and each changes the sign or the signature it asserts

Parts (1)–(3) of 3.47 (line 1180) are sign statements, true for one set of normalisations and false for the others. Three are missing.

*The character `ψ_ℂ`.* The symbol appears once in the README, in `ε(φ_i ⊗ χ_V^{−1}, conj(ψ_ℂ))`, and is not defined. For `χ_κ(z) = (z/|z|)^κ` with `κ` odd, AutomorphicLFunctionsAndLocalFactors AL.1.3.1 (the rule `ε(s, ω, ψ_β) = |β|^{s−1/2}ω(β)ε(s, ω, ψ)`) and AL.1.3.5(iv) (`i^{|κ|}` for `e(z+z̄)`) give `ε(1/2, χ_κ, ψ′) = (−i)^κ i^{|κ|} = sgn κ` for `ψ′(z) = exp(2π(z − z̄))`, and `−sgn κ` for its conjugate. Xue's translation needs `+1` for `κ_i > 0`: the pairs `(p_i, q_i)` are kept for `κ_i > 0` and exchanged for `κ_i < 0` (Xue23 lines 731–738). The only definition in this pull request, in GanGrossPrasadUnitaryGroups §3.8, is `ψ_C(z) = exp(2π(z − conj z))`, with which `conj(ψ_C)` gives `−sgn κ` and reverses every `η′(a_i)` of part (1). Write the character out in 3.47, as the one for which `χ_κ` has factor `sgn κ`, and add that value as a Check.

*The Whittaker datum.* EndoscopicTransferAndUnitaryTraceComparison §11.5 defines the labels `(φ, η)` for a fixed Whittaker datum and says, in its property (d), that for even `n` the other datum multiplies `η` by `−1` on every generator of odd dimension. 3.47 names no datum. For `n′ = 2` and `φ′ = e₁ ⊕ e₂`, the label `η′ = (1, −1)` gives `p′ = 2` by part (3); the same representation has label `(−1, 1)` for the other datum, and part (3) then gives `p′ = 0`. Xue fixes the datum determined by the character of `ℂ` trivial on `ℝ`, and carries it to `U(V′)` through `U(V′) = U(−iV′)` (Xue23 lines 117–136). Say so.

*The signature of `V′`.* `V′` is skew-Hermitian and `(p′, q′)` is never defined. In the source it is the signature of the Hermitian space `−iV′` (Xue23 lines 127–131, 580); with `iV′` instead, `p′` and `q′` exchange, and `(−1)^{n(n+1)/2 − q′}` and the count of part (3) change. GanGrossPrasadUnitaryGroups §3.8 has the clause ("`(p′,q′)` is the signature of `-iB`"); 3.47 needs it too. The sentence of 3.46 "a Hermitian `V′` is treated through the skew-Hermitian space `−iV′`" then gives the wrong signature: for Hermitian `H` of signature `(p, q)`, the skew-Hermitian space `−iH` has `−i(−iH) = −H`, of signature `(q, p)`. It should be `iH`.

## R04 (P2) — The proof input of 3.47 cites 3.6 and 3.35 for statements they do not make

The proof input (line 1184) reads "Induction on `n` through the tempered induction compatibility of 3.6 and the discrete-series lifts of 3.35". Section 3.6 is the finite length of theta modules, with the archimedean Howe theorem for Harish-Chandra modules; it states no compatibility of theta lifts with parabolic induction. Section 3.35 computes the lifts of holomorphic discrete series of `SL₂(ℝ)` to `O(4,2)` and `O(0,6)`; it says nothing about unitary groups. So the two inputs that carry the theorem have no owner: the induction principle for real unitary theta lifts, and the equal-rank and almost-equal-rank lifts of limits of discrete series of `U(p,q)`. Xue takes both from Paul's two papers (the induction principle and Theorem 6.1 of the first, Theorem 3.4 of the second; Xue23 lines 569–570, 590, 625–626, 704, 755–756) and the dictionary between Paul's parameters and the labels `(φ, η)` from Mœglin–Renard and Ichino (lines 674–676).

The smallest change: state in the proof input that these three inputs are Paul's theorems and the parameter dictionary, as Xue23 §3.2 cites and translates them (pp. 1010–1017), or add them as targets; keep 3.6 in the *Needs:* line for the finite length of the big theta module only, and drop 3.35.

## C01 — "the partial Fourier transform of 2.3" in 3.46 points at a section that has none

Section 2.3 defines the Leray quadratic form of three Lagrangians. The partial Fourier transform at the real place is AnalyticNumberTheoryPartII §5.3g, which the supplier contracts already list, and the intertwiners between Schrödinger models are the operators of 2.4. Cite those in the sentence (line 1165) and in the *Needs:* line in place of 2.3.

## C02 — The description does not say that this README's references gain Xue23

The Sources note of the description says, of MetaplecticAutomorphicForms, that §3.45 cites Li and §3.45b cites Atobe–Gan and that "both are added to that README's references". The head also adds the entry Xue23, cited by §§3.46–3.47, which the note leaves out. The locators themselves were given by GanGrossPrasadUnitaryGroups on `main`, so only the reference entry needs a mention.

## N01 — The third Check of 3.45 (line 1131) uses 3.18, which the *Needs:* line does not list; "3.18 (Check only)" would record it. Carried, untouched text.

## N02 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library. Carried, untouched text.

## N03 — Two wordings in the new units: in 3.47(3), "each contributing `(t, t)`" reads as `(t, t)` per pair, while `p′ = t + …` needs `t` to be the number of pairs, each contributing `(1, 1)`; in the locator of 3.46, the fourth item is Proposition 3.4, not a lemma.

## Questions for the author

- Does Xue23 (3.12) carry a bar on the additive character? The extraction I read loses bars, and the publisher's file could not be downloaded in this round; R03 rests on the computed value `sgn κ` and on Xue's rule on p. 1015, not on reading the bar.
- Carried: which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and that of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Previous findings

- The previous report had no finding (no R item) and accepted. Its notes at this head:
- N01, N02 — not repaired: N01, N02 here.
- Question on the GS23b pages — open: carried above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 3.46 overlap bound `∫|Φ(x)||Φ′(λx)|dx ≤ ∏min(1,λ_j⁻¹)p(Φ)p(Φ′)`, `p = π^m sup|Φ|∏(1+x_j²)` | one variable; split coordinates `A = {λ_j<1}`, `B = {λ_j≥1}`; `m = 0` | `≤ ‖F‖₁∏_B λ_j⁻¹‖G‖₁`, `‖F‖₁ ≤ π^{|A|}M(Φ) ≤ p(Φ)`, `‖G‖₁ ≤ π^{|B|}M(Φ′) ≤ p(Φ′)`; `m=0`: `|Φ||Φ′|` both sides | true |
| 3.46 Check, sharpness for a Gaussian | `Φ = Φ′ = exp(−x²)`, one variable | `∫exp(−(1+λ²)x²)dx = (π/(1+λ²))^{1/2} ~ π^{1/2}λ⁻¹` | true: no decay faster than `λ⁻¹` |
| 3.46 convergence clause | `n ≤ n′`; `V` of signature `(1,1)`, `V′` a line (`n = n′+1`) | exponent of `a_i`: `n′−n+2i−1`; at `(2,1)`: `b·b(1+|log b|)·b⁻² = 1+|log b|` against `d^×b`, divergent | false for `n = n′+1` (R01) |
| 3.46 splitting characters `χ_V|ℝ^× = sgn^{n′}`, `χ_{V′}|ℝ^× = sgn^n` | Xue23 lines 318–320; exponents `ν′ ≡ n′`, `ν ≡ n` from lines 633–643, 677, 728–731 | `κ_i + ν′ − ν′ + ν = κ_i + ν`; `χ_i ⊗ χ_V⁻¹ = χ_{κ_i}` | agrees with the source |
| 3.47(1) sign `ε(φ_i ⊗ χ_V⁻¹, ·)` | `χ_κ`, `κ = ±1`; `ψ′(z) = exp(2π(z−z̄)) = e((−i)z + conj)` and its conjugate | `ψ′`: `(−i)·i = 1`, `i·i = −1`; conjugate: `i·i = −1`, `(−i)·i = 1`; Xue p. 1015 needs `+1` at `κ > 0` | `ψ_ℂ` undefined; sign reversed under the consumer's definition (R03) |
| 3.47(2), new generator, and its first Check | `n = 0`, `V′` a line with `−iV′` of signature `(1,0)` or `(0,1)` | `(−1)^{0−q′} = 1, −1`; part (3): `p′ = 1` iff `η′ = 1`; with `iV′`: values exchanged | consistent for `−iV′` only (R03) |
| 3.47(3) signature count | `n′ = 2`, `φ′ = e₁ ⊕ e₂`, `η′ = (1,1), (1,−1), (−1,1)` | `p′ = 1, 2, 0`; `(1,1)` is the generic label on `U(1,1)`; `(1,−1) ↔ (−1,1)` under the other Whittaker datum | depends on the datum (R03) |
| 3.47(2), component group when `χ_V ⊂ φ` | `θ(φ) = φχ_V⁻¹χ_{V′} ⊕ χ_{V′}` | `χ_{V′}` already a summand of `φχ_V⁻¹χ_{V′}`: no new generator; multiplicity up by one | agrees with Xue23 (3.15) |
| 3.47(4) converse | Xue23 Lemma 3.5 (lines 594–610) | hypothesis: a conjugate self-dual character of sign `(−1)^{n′−1}`; conclusion `θ(π) = π′ ⊗ det^k` | agrees |
| 3.47 second Check | one `i` with `η′(e_i) ↦ −η′(e_i)` | the indicator of `η′(e_i) = (−1)^{i−1}` changes by `±1`, so `p′` does | true |
| 3.47 proof input, sections 3.6 and 3.35 | both sections read | 3.6: finite length, Howe's theorem; 3.35: `SL₂(ℝ)` to `O(4,2)`, `O(0,6)` | neither states what is taken (R04) |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.47 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes, at this head | partly | labels `(φ, η)` for a fixed Whittaker datum, real labels in (f); 3.47 names no datum (R03); §11.5 has `n ≥ 1`, the Check of 3.47 uses `n = 0` |
| 3.47 | AutomorphicLFunctionsAndLocalFactors AL.1.3 | yes | yes | AL.1.3.1 change of additive character, AL.1.3.5(iv) characters of `ℂ^×` |
| Layer 3 Dependencies (added sentence) | the same two sections | yes | yes | true of 3.47; 3.46 cites no other roadmap, though it needs AutomorphicSpectralTheory §2.26 (R02) |
| supplier contracts (added row) | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes | names only what 3.47 uses |
| Downstream consumers (added line) | GanGrossPrasadUnitaryGroups §3.8 | yes, at this head | yes | its *Needs:* line cites §3.46 and §3.47; its integrated form needs the case R01 asks for |

- Source locators checked against the text: 2 (Xue23 §3.1, pp. 1003–1009; §3.2 with (3.11)–(3.15) and Lemma 3.5, pp. 1010–1013), each statement read at its place; printed page numbers read from the running heads.
- Library declarations opened at the pin: none; the change touches no Lean statement and cites no declaration.
- Cross-roadmap citations resolved: 5 (the table above), and AutomorphicSpectralTheory §2.26 for R02.
- In-roadmap sections read for the new *Needs:* lines: 0.18, 2.3, 2.4, 2.5, 3.3, 3.3b, 3.4, 3.5, 3.6, 3.35.
- Record: against the merge base no layer, item or heading is removed or retitled; six units added (2.8a, 3.45, 3.45a, 3.45b, 3.46, 3.47). The two new units stand at the end of Layer 3, after 3.45b and before its Examples, with no record line.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass. `Suggested.lean` is unchanged from `main` and elaborates with four `sorry` warnings and nothing else.
- Pull request text: the table row (§§3.46, 3.47), the paragraph on the conflict with #3027 at the end of Layer 3, and the Sources note were read against the head; one omission (C02). Seeded sample: none of the fifteen targets lies in the changed passages or cites them.

Overlap check: read this roadmap at the head of #3027 for the end of Layer 3 (the conflict and its order are stated in the description), AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups; the real mixed-model estimates and the real tempered theta lifts are owned here alone, and GanGrossPrasadUnitaryGroups §3.8 cites them; nothing else shared.

Source independence: changed passages only; 6 passages (the statement, proof input and Checks of 3.46; parts (1)–(3), part (4) and the proof input of 3.47) compared with 1 source, Xue23 §§3.1–3.2, none shared beyond formulas and standard names. Largest share BFH90, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1); 3.45a and 3.45b are inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12); 3.46–3.47 are the theta inputs of Xue's proof of the tempered local Gan–Gross–Prasad conjecture for real unitary groups (2023, §3). Rests on the README, GS23b and Xue23.

## Not verifiable

- Xue23, the bar on the additive character in (3.12), the exponent of (3.14) for `n > 0` and the discriminant relation after (3.12): the text read is an OCR extraction that garbles these three displays, and the file at the linked address did not download in this round. The exponent was checked at `n = 0` only, against the signature rule of p. 1013.
- Paul's two papers, Mœglin–Renard and Ichino's preprint, which Xue23 §3.2 cites for the statements of 3.47: not among the texts held for this roadmap and not cited by the README; read only through Xue's account.
- GS23b, published version (Forum Math. Pi 11, e28): not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- The seeded sample's fifteen targets lie in untouched text and were not checked against their sources in this incremental round.

## Source issues

- none

## For the human reviewers

- none
