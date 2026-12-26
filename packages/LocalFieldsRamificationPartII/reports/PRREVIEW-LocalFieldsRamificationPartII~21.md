# Review of LocalFieldsRamificationPartII (pull request #9181 at 7699a7e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 123 changed lines since `2f47a83`. The folder's text is the same as at the head the previous review read, so its remarks stand unrepaired; all are small corrections and none blocks. I checked the supplier addition §5.7 *Graded rings of valuations* again, clause by clause, with its route, its four Checks and the new `Suggested.lean` declaration: against §5.3, against the section of this layer that #9170 adds and §5.7 cites by title, against Teissier 2003 at both locators, against the pinned Tau Ceti and Mathlib, and against the roadmaps of this pull request that cite §5.7. Every statement held on the instances computed below and the declaration elaborates. Accepted, with five small corrections and two format notes; one question for the author; nothing for a human to decide.

## C01 — §5.7(b) does not cite Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul`, which proves its rank-one, weight-zero case

An implementer of (b) is not told that the pinned Tau Ceti already carries the unique-sums argument on monoid algebras. `TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean` has `AddMonoidAlgebra.gaussNorm_mul`, for a nonarchimedean real absolute value and `[UniqueSums M]`: this is the multiplicativity of (b) for a rank-one `v` and `γ = 0`. The Krull-valued, weighted statement and the minimality are in neither library, so (b) stays a target. One sentence after the one on `Valuation.gauss` (line 1422) would name the declaration as that special case, and the Needs line (line 1473) would list it.

## C02 — The README's lists do not record §5.7

A reader of the bookkeeping cannot tell who uses §5.7 or where its source is. `## Downstream consumers` (line 1629) has no entry for ResolutionInPositiveCharacteristicPartII (which uses the graded-domain clause of (b) in its 2.2 and the minimality in its 7.4) or for DefectOfValuedFields (whose §2.7 uses (a)). `## References` has no entry for Teissier 2003, cited at lines 1397 and 1461. `### From Mathlib` lacks `AddMonoidAlgebra` and `UniqueSums`, and `### From Tau Ceti` lacks `Valuation.gauss` and `Valuation.le_gauss_iff`, all on §5.7's Needs line; the Layer 5 Dependencies name none of them. A supplier addition may add each of these lines: an entry per consumer naming the clauses used, and the Teissier reference with §2.3 and Proposition 3.5 as ResolutionInPositiveCharacteristicPartII's reference list gives it.

## C03 — The citation of Teissier's Proposition 3.5 in the route of (c) leaves out the step over the residue field

In the route of (c), line 1461, the formula `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` is credited to "Teissier 2003, Proposition 3.5, for the valuation ring of `v`". Proposition 3.5 (p. 19 of the arXiv text) computes the transcendence degree of `gr_ν R` over the residue field of `R`, as the rational rank plus the residue transcendence degree of `κ_ν` over that residue field. For `R` the valuation ring itself the base is `κ_v`, and the proposition gives `trdeg_(κ_v) gr = rr(Γ_v)`; the formula over `k` follows by adding `trdeg_k κ_v`. The statement is true and is the cited section's clause (c); the parenthesis would be exact with "over `κ_v`, then additivity of transcendence degree over `k ⊆ κ_v`", or with a local subring of residue field algebraic over `k` in place of the valuation ring.

## C04 — Two other open pull requests also add a §5.7 at the end of Layer 5

#8690 adds §5.7 *Overrings and convex subgroups* and #9170 adds §5.7 *The graded ring of a valuation and Gauss valuations*. The second to merge renumbers its addition and its citations; for this pull request those are the citations of §5.7 in DefectOfValuedFields and in ResolutionInPositiveCharacteristicPartII. The description says so already.

## C05 — Untouched text: README, §2.1, §§3.4–3.5 and the supplier contracts (lines 593, 1035, 1039, 1067, 1939, 1943, 2008) keep three supplier gaps inherited from main

They are `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7), and `gap:char-p-galois-h2-vanishing` under "What ProfiniteCohomology must provide". Both suppliers are on main. A separate pull request would state each as a new section at the end of SchemeAndStackFoundations Layer 1 and of ProfiniteCohomology Layer 9 and cite it, or state it in this roadmap. This does not block.

## N01 — In (b), `χ` and `γ` each name two objects

`χ` is the basis `χ^m` of `A[M]` (line 1415) and the injective map `χ : M → Γ` of the graded-domain sentence (line 1428); `γ` is a degree in `in_γ` and the weight `γ : M → Γ`. Other letters for the map and the weight would avoid the clash.

## N02 — The README does not name `exists_gaussValuation_addMonoidAlgebra`

The declaration this change adds to `Suggested.lean` appears nowhere in the README; (b) could name it.

## Questions for the author

- Which statement uses clause (c) of §5.7? ResolutionInPositiveCharacteristicPartII says in its summary of suppliers (line 31) and its ownership paragraph (line 751) that it takes transcendence degrees of graded rings from §5.7, but its Needs lines and Dependencies cite only the graded-domain clause of (b); DefectOfValuedFields §2.7 cites (a), and its §8.5 attributes its comparison to clause (c) of the other section of this layer. If a roadmap needs (c), would you name it among the downstream consumers? What stopped me: I searched the roadmaps on main and the open heads I can read, and found no citation of §5.7(c).

## Earlier findings

The previous review of this folder had no finding. Its remarks, at this head, whose folder text is identical to the one it read:
- C01 (`AddMonoidAlgebra.gaussNorm_mul` uncited): not repaired; "For `M = ℕ` this is Tau Ceti's `Valuation.gauss`" is still the only library comparison. C01 here.
- C02 (lists): not repaired. C02 here.
- C03 (two adders of §5.7): still holds. C04 here.
- C04 (inherited gaps, untouched text): not repaired. C05 here.
- N01, N02: not repaired; repeated.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| preamble: additive `gr_v A`, `in_γ`, `sym` | `ℤ`, 5-adic | `gr = 𝔽₅[τ]`; `in_1(5) = τ`; `in_0(5) = 0`; `sym(0) = 0` | agrees with cited section, sign reversed | none |
| (a) passage to `A/supp v`; equality of initial forms | `k[x]` with `v` trivial on `k[x]/(x)`; `k[t]` `t`-adic | `gr = k` both ways; `in_0(1) = in_0(1+t)`, `v(t) = 1 > 0`; `in_0(1) ≠ in_0(1+1)` in char ≠ 2 | holds | none |
| (a) linear independence ⟺ no cancellation | `k[t]`: `(1, 1+t)`; `(1, t)`; `(t, t)` | `v((1+t) − 1) = 1 > 0`, symbols equal; `v(c₀ + c₁t) = min`; `v(t − t) = ∞ ≠ 1` | holds both ways | none |
| (a) polynomial takes least monomial value | `k(s,t)` lex, `P = X + Y²`; zero polynomial | `v(s + t²) = (0,2) = min((1,0),(0,2))`; `∞ = min ∅` | holds | none |
| (a) field case; link to §5.3 | `k(t)` `t`-adic: `t`; `1+t`; `(t, t³)` | `τ` transcendental over `k`; `sym(1+t) = 1`; `sym(t)³ = sym(t³)` with `3·1 − 1·3 = 0` | holds both ways; with residues of units gives §5.3 over trivial `k` | none |
| (b) `v_γ` multiplicative | `ℤ`, `v_3`, `M = ℕ`, `γ(1) = 1`, `f = 3 + X`, `g = 3 − X`; `M = ℤ/2` | `v_γ(f) = v_γ(g) = 1`; `fg = 9 − X²`, `min(2, 2) = 2`; `ℤ/2`: `0 + 0 ≠ ∞` | holds; unique sums needed | none |
| (b) support, restriction, `v_γ(χ^m)` | `ℤ → 𝔽_p` trivial, `γ(1) = 1` | support `pℤ[X]`; `v_γ(a) = v(a) + γ(0) = v(a)`; `v_γ(X) = 1` | holds | none |
| (b) minimality and the bound on `P(x)` | `k[X]`, `w = 2·ord_X`, `γ(1) = 1`; `ℚ_p`, `x = p`, `P = X − p` | `2·ord ≥ ord`; `w(0) = ∞ ≥ min(1, 1) = 1` | holds | none |
| (b) comparison with `Valuation.gauss`, `Valuation.le_gauss_iff` | definition and maximality at the pin, `r = γ(1)` | `sup v(a_i)·r^i` is `min(v(a_i) + i·γ(1))` read additively; `w ≤ v` on constants and `w X ≤ r` ⟺ `w ≤ gauss` | holds | none |
| (b) rank-one case in Tau Ceti | `AddMonoidAlgebra.gaussNorm_mul`, `[UniqueSums M]` | (b) at real-valued `v`, `γ = 0` | special case, uncited | C01 |
| (b) graded domains | `k[s,t]`, `χ(a,b) = a + b√2`; `χ(a,b) = a + b` | `(s+t)(s−t)`: least parts `s·s = s²`, value `2 = 1 + 1`; non-injective `χ`: `s + t` has no single least component | holds; injectivity needed | none |
| (c) ring maps | `k[t] ⊂ k(t)`; `k ⊂ k(t)` trivial on `k`, `t`-adic | `0 ≤ 0` and `1 = 1` over `k`; `1 ≤ 1` | holds | none |
| (c) coarsenings | `k(s,t)` lex → first coordinate; → trivial | `2 ≤ 2` (`Γ = ℤ`, `κ = k(t)`); `2 ≤ 2`; `k` trivially valued under `w` since `v(c) = v(1)` | holds | none |
| (c) equality case | `k(t)` `t`-adic; `k(t)` trivial; `k(s,t)` with `v(s) = 1`, `v(t) = √2`; `K = k` | `ℤ`, `κ = k`, `k[τ^±1]`; `Γ = 0`, `κ = k(t)`; `ℤ + ℤ√2` free of rank 2; `Γ = 0` | holds | none |
| route of (c), Teissier Proposition 3.5 | `R` = the valuation ring | proposition gives `trdeg` over `κ_v` equal to `rr`; formula over `k` adds `trdeg_k κ_v` | true; attribution loose | C03 |
| Checks 1–4 | as stated | `k[τ]`, `k[τ^±1]`, `trdeg 1`; `(1,0)`, `(0,1)` independent, `sym(s)² = sym(s²)`; `(1+χ)(1−χ) = 0`; `v(t) = 1 > 0` | all true | none |
| `exists_gaussValuation_addMonoidAlgebra` | elaborated statement; `M` trivial; `A = 0` | multiplicative form of (b) with maximality; `w = v`; no valuation exists, vacuous | matches (b); not padding | N02 |

- Source locators checked against the text: 2, on the arXiv text math/0303200v1 of Teissier 2003: §2.3 (p. 11, the graded algebra and initial forms) and Proposition 3.5 (p. 19, with Lemmas 3.3–3.4). Both locators are given by ResolutionInPositiveCharacteristicPartII's reference list. No target of the seeded sample lies in changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `Valuation.gauss`, `Valuation.gauss_comap_mapRingHom`, `Valuation.gauss_map`, `Valuation.supp_gauss`, `Valuation.le_gauss_iff` (`TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`); `AddMonoidAlgebra.gaussNorm_mul` (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`).
- Cross-roadmap citations resolved: the section *The graded ring of a valuation and Gauss valuations* at #9170's head (its clauses (a)–(e) read); §5.3 at this head; ClassicalAdicEtaleCohomology §5.3 through that section's clause (e). Consumer citations of §5.7 read in ResolutionInPositiveCharacteristicPartII (lines 31, 169, 171, 197, 751, 814) and DefectOfValuedFields (lines 607, 629, 644, 671, 2031).
- Automatic checks: all passed at this head. My runs: dependency check "166 roadmaps, 922 edges, 0 problem(s)"; section check "0 finding(s) against 2f47a83816fd".
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.
- The change adds 123 lines and alters no old line; nothing changes outside the folders the pull request names; the folder is identical to the one at the previously reviewed head.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | this layer, section *The graded ring of a valuation and Gauss valuations* | yes, at #9170's head | yes: (a) graded domain, symbols, `sym` multiplicative; (b) transfer and `trdeg` inequality; (c) `trdeg` formula; (d) coarsenings by `Valuation.map`; (e) weighted Gauss valuation | cited by title; #9170 is named in the description and precedes in the merge order |
| 5.7 | ClassicalAdicEtaleCohomology §5.3 (comparison in (b)) | yes, on main | yes: the Gauss valuation of radius 1 | comparison only |

Downstream use: ResolutionInPositiveCharacteristicPartII 2.2(a), a weight from a grading with injective `χ`, 3 clauses: graded domain inside a field → §5.7(b), graded domains; valuation by least `χ`-degree, extended to the fraction field → (b), "hence of `Frac A`"; leading component multiplicative → (b).

Downstream use: DefectOfValuedFields §2.7, p-independence of symbols, 2 clauses: `gr_v K` and symbols → cited section (a), restated additively in §5.7's preamble; nonzero pieces are `κ`-lines → §5.7(a), third bullet.

Overlap check: read DefectOfValuedFields (main and this head), RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII and the §5.7 that #9170 adds here; the graded ring of a valuation and its symbols are owned by #9170's section, which §5.7 cites; the rank-one Gauss norm on monoid algebras is Tau Ceti's (C01); nothing else shared.

Source independence: changed passages only. 6 passages compared with 2 texts (Teissier 2003 §2.3, Lemmas 3.3–3.4, Proposition 3.5; the module text of Tau Ceti's Gauss norm on monoid algebras), none shared beyond the standard `ℤ/2` counterexample; largest share temkin17, as before; contents not compared: no layer added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), a tool of the valuative approach to local uniformization; the roadmap's tameness theorem is the input of Temkin 2017. Rests on the README and on Teissier 2003 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- A refereed locator for (b) and for the first two bullets of (c): the section derives them in its route and cites no source for them; I checked the derivations, not a source.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
