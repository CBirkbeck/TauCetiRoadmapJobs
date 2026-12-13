# Review of MetaplecticAutomorphicForms (pull request #4856 at e1c1e9f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `edc08cd`: the repairs of 3.46 and 3.47 and the list lines that go with them. The four findings of the previous review are repaired, and the repairs were recomputed: the convergence exponent of 3.46 and its negative control, the epsilon sign of 3.47(1), and the dependence of 3.47(3) on the Whittaker datum. No finding remains; one small correction (the consumer's wording in GanGrossPrasadUnitaryGroups now disagrees with 3.46–3.47) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — GanGrossPrasadUnitaryGroups, in this pull request, still quotes 3.46 and 3.47 as they were before the repair

A reader who takes the normalisation of 3.47 from its consumer gets the opposite sign. GanGrossPrasadUnitaryGroups §3.8 (line 694 of its README at this head) fixes `ψ_C(z) = exp(2π(z − conj z))`, the character of 3.47, and then reads the equal-rank signature from `θη(e_i) = ε(φ_iχ_A⁻¹, conj(ψ_C))η(e_i)`. With 3.47(1) as it now stands the factor is `ε(1/2, ·, ψ_ℂ)`, and for `χ_κ`, `κ` odd, the two differ by `−1` (`sgn κ` against `−sgn κ`, the third Check of 3.47). The consumer contract of the same README (line 1578) also still says that 3.46 gives convergence "in equal and adjacent ranks" and cites "Lemmas 3.1–3.4", where 3.46 now has `n′ = n` or `n + 1` over `U(V)`, the line case over `U(V′)`, and Proposition 3.4.

Nothing in this folder needs to change. The repair is in the other folder, which has its own review: drop `conj` in §3.8, and restate the contract line with the two convergence clauses of 3.46.

## N01 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library. Carried, untouched text.

## N02 — Two wordings in the repaired units. In 3.46, "the same holds" for the integral over `U(V′)` refers back to "a product of continuous seminorms of the four vectors", but that integral has six vectors. In 3.47, the proof input names Paul, Mœglin–Renard and Ichino only through Xue23 §3.2; reference entries for Paul's two papers (J. Funct. Anal. 159 (1998), 384–431; Proc. Amer. Math. Soc. 128 (2000), 3129–3136, as Xue's bibliography gives them) would let an implementer find the theorems.

## Questions for the author

- Carried: which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and that of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Previous findings

- R01 — repaired: "for `n′ = n` or `n′ = n + 1`, the integral over `U(V)` … converges absolutely", and a second clause "for `V` a Hermitian line and every `n′`, for the integral over `U(V′)`" (Xue23 Lemma 3.3).
- R02 — repaired: the *Needs:* line, the Layer 3 dependencies and a contract row cite AutomorphicSpectralTheory §2.26; the proof input uses `KA⁺K`, "the half-density factor of 3.3b" and the uniform boundedness principle.
- R03 — repaired: "`ψ_ℂ(z) = exp(2π(z − z̄))`", "`ε(1/2, φ_i ⊗ χ_V^{−1}, ψ_ℂ)`", the Whittaker datum determined by `ψ_ℂ`, "`(p′, q′)` the signature of the Hermitian space `−iV′`"; 3.46 now says `iV′`. Two Checks added.
- R04 — repaired: the proof input names Paul's equal-rank and almost-equal-rank theorems, his induction principle and the Mœglin–Renard/Ichino dictionary "as Xue23 §3.2 cites"; 3.6 is kept for finite length only; 3.35 is dropped.
- C01 — repaired: "a partial Fourier transform at the real place (AnalyticNumberTheoryPartII §5.3g; 2.4 for the intertwiners between Schrödinger models)"; 2.3 left the *Needs:* line.
- C02 — repaired: the description now says "§§3.46–3.47 cite Xue … and also at §2.1, p. 998, and pp. 1012–1017; the three are added to that README's references".
- N01 — repaired: the *Needs:* line of 3.45 has "3.18 (Check only)".
- N02 — not repaired: N01 here.
- N03 — repaired: "its `t` pairs … each pair contributing `(1, 1)`"; "Lemmas 3.1–3.3 and Proposition 3.4".
- Question on Xue23 (3.12) — settled by computation: `ε(1/2, χ_κ, ψ_ℂ) = sgn κ` agrees with Xue's rule on p. 1015, which is derived there through (2.3). Question on GS23b — open, carried above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 3.46 first convergence clause, `n′ = n` or `n + 1`, over `U(V)` | `δ(a) = ∏a_i^{2n−4i+2}` from the restricted roots of `U(p,q)`; `i = 1`; `n′ = n, n+1, n−1` | exponent `n′ + (n−2i+1) − (2n−4i+2) = n′−n+2i−1`; at `i=1`: `1, 2, 0` | true for `n′ ≥ n`; boundary `0` at `n′ = n−1` |
| 3.46 second clause, `n = 1`, over `U(V′)`, two tempered coefficients | factor `∏a_i^n = ∏a_i`; `Ξ² ≪ δℓ^{2d}`; density `≪ δ⁻¹` | `∏a_i · δ · δ⁻¹ ℓ^{2d} = ∏a_i ℓ^{2d}` against `d^×a` on `(0,1]^r` | convergent; Xue23 Lemma 3.3 (line 491–503) |
| 3.46 third Check (negative control) | `V` of signature `(1,1)`, `n′ = 1`, Gaussian `exp(−π|w|²)` | `∫_ℂ b·exp(−π(1+b²)|w|²)dw = b/(1+b²)`; `δ^{1/2} = b`; density `b⁻²`; product `1/(1+b²) d^×b` | divergent at `0`; exponent `1−2+2−1 = 0` |
| 3.46, Hermitian `V′` through `iV′` | Hermitian `H` of signature `(p,q)` | `−i(iH) = H`, signature `(p,q)`; with `−iH`: `−i(−iH) = −H`, `(q,p)` | `iH` is right |
| 3.47(1) sign `ε(1/2, χ_κ, ψ_ℂ)` | `κ = 1, −1, 3, −3`; `ψ_ℂ(z) = e(βz + conj)`, `β = −i` (`βz + conj = 2 Im z`) | `(−i)^κ i^{|κ|}`: `1, −1, 1, −1`; `β = i`: `−1, 1, −1, 1`; Xue p. 1015: `+1` for `κ > 0` | `sgn κ`, as stated |
| 3.47(3) and its fourth Check | `n′ = 2`, `φ′ = χ_1 ⊕ χ_2`, `η′ = (1,−1)`, `(−1,1)` | `p′ = 0 + 2 = 2`; `p′ = 0`; other datum multiplies by `ω_{ℂ/ℝ}(−1)^{1} = −1` on each generator | depends on the datum, as the Check says |
| 3.47(2) and its first Check | `n = 0`, `−iV′` of signature `(1,0)`, `(0,1)` | new generator `(−1)^{0−q′} = 1, −1`; (3): `p′ = 1, 0` | consistent |
| 3.47(3), pairs removed | `t` pairs not of sign `(−1)^{n′−1}` | signature `(t, t)` in total, `(1,1)` per pair; `p′ + q′ = 2t + (n′ − 2t)` | consistent |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.45 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.5 | yes | yes | eigendistributions on `S(F)`; the line gained only "3.18 (Check only)" |
| 3.46 | AnalyticNumberTheoryPartII §5.3g | yes, on main | yes | partial transforms along an orthogonal decomposition, archimedean places included; its `ψ_ℝ` is the conjugate of the `ψ` of 3.46 |
| 3.46 | AutomorphicSpectralTheory §2.26 | yes, at this head | yes | `δ^{1/2} ≪ Ξ ≪ δ^{1/2}ℓ^d` on the positive chamber, density `≪ δ⁻¹`, tempered bound by `Ξ` with `‖Δ_K^n e‖`; connected reductive groups over `ℝ` |
| 3.47 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes, at this head | yes | fixed Whittaker datum; (b) determinant twists, (c) tempered induction, (d) change of datum for even `n`; it has `n ≥ 1`, the first Check uses `n = 0` |
| 3.47 | AutomorphicLFunctionsAndLocalFactors AL.1.3 | yes | yes | AL.1.3.1 (3.29) `ε(s, ω, ψ_β) = |β|^{s−1/2}ω(β)ε(s, ω, ψ)`; AL.1.3.5(iv) `i^{|k|}` for `e(z + z̄)` |
| Layer 3 Dependencies (changed sentence) | the four sections above | yes | yes | true of 3.46–3.47 |
| supplier contracts (added row) | AutomorphicSpectralTheory §2.26 | yes | yes | names only what 3.46 uses |

- Source locators checked against the text: 4 in Xue23 (§2.1, p. 998, lines 116–136; Lemmas 3.1–3.3 and Proposition 3.4, pp. 1003–1009, lines 297–530; (3.11)–(3.15) and Lemma 3.5, pp. 1010–1013; the translation, pp. 1012–1017), printed pages read from the running heads. The seeded sample's target 3.46 lies in the change and was checked there; the other fourteen lie in untouched text.
- Library declarations opened at the pin: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 7 (the table), and GanGrossPrasadUnitaryGroups §3.8 with its contract lines (C01).
- In-roadmap sections read for the changed *Needs:* lines: 2.4, 3.3b, 3.6, 3.18, and the third Check of 3.45.
- Record: against the merge base no layer, item or heading is removed or retitled; the six added units stand as in the previous review.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings and nothing else.
- Pull request text: the Sources note, the table row (§§3.46, 3.47) and the paragraph on the conflict with #3027 were read against the head; nothing contradicted.

Overlap check: read this roadmap at the head of #3027 for the end of Layer 3 (the conflict and its order are stated in the description), AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups; the real mixed-model estimates and the real tempered theta lifts are owned here alone, and GanGrossPrasadUnitaryGroups §3.8 cites them; nothing else shared.

Source independence: changed passages only; 6 passages (the convergence clauses, proof input and third Check of 3.46; the normalisation sentence, proof input and two new Checks of 3.47) compared with 1 source, Xue23 §§2.1, 3.1–3.2, none shared beyond formulas and standard names. Largest share BFH90, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1); 3.45a and 3.45b are inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12); 3.46–3.47 are the theta inputs of Xue's proof of the tempered local Gan–Gross–Prasad conjecture for real unitary groups (2023, §3). Rests on the README, GS23b and Xue23.

## Not verifiable

- Xue23, the displays (3.12) and (3.14): the text read is an OCR extraction that loses bars and exponents there. The sign of 3.47(1) was checked by computation against p. 1015, and the exponent of (2) at `n = 0` only.
- Paul's two papers, Mœglin–Renard and Ichino's preprint, which the proof input of 3.47 names: not among the texts held for this roadmap; read only through Xue's account in §3.2.
- GS23b, published version: not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- The fourteen seeded targets outside the changed passages were not checked against their sources in this incremental round.

## Source issues

- none

## For the human reviewers

- none
