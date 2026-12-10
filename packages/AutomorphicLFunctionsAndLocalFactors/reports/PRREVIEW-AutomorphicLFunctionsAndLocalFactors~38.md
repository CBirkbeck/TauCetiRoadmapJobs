# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `3ada124`: the new unit AL.3.1.4 (the invariant Whittaker pairing and its Fourier identity), its sentence in the downstream consumers and its reference entry. The unit's three statements agree with Zhang's text at the locators given and with the values computed for `k=1` and `k=2`, so there is no finding. One small correction (the Summary and the Conventions list the characteristic-zero exceptions and now omit AL.3.1.4) and three format notes, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## C01 — The Summary and the Conventions list two characteristic-zero exceptions, and AL.3.1.4 is now a third

A reader of the Conventions concludes that every local statement of AL.0–AL.3 other than AL.3.3.9 and AL.3.3.11 covers local fields of positive characteristic. The Conventions (line 37) say "The exceptions are Block factors and positivity of the self-pair factor (AL.3.3.9) and Regularity of tempered local factors on the right half-plane (AL.3.3.11), stated in characteristic zero", and the Summary (line 3) names the same two subjects. The new AL.3.1.4 (line 1352) opens "Let `F` be a local field of characteristic zero", as its source does (Zhang works at the places of a number field), and it is neither of the two.

Add it to both sentences: in the Conventions, for example, "… and The invariant Whittaker pairing and its Fourier identity (AL.3.1.4), stated in characteristic zero as its source states it"; in the Summary, "and on the invariant Whittaker pairing" beside the two subjects named there. The description's sentence on "the exception of the new §§AL.3.3.9 and AL.3.3.11" then names AL.3.1.4 as well.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The description already states the order (#3027 is rebased on this pull request), so nothing is asked here. (Carried from the previous round.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check (line 1366) arrives at the same equation, so no wrong form of the Fourier identity fails it. A Check that could fail would be `k=2`: there `N°` is trivial, `F_{W,W′}(u)=∫ψ(au)W(diag(a,1))conj(W′(diag(a,1)))da/|a|`, and Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`; with the measure `ζ_F(1)da/|a|` on `F^×` the right side would be off by `ζ_F(1)`.

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet (line 1360) speaks of "the open set of regular characters" of `N_ab`. A clause would fix the meaning: the characters nontrivial on every simple root group, equivalently the orbit of `ψ_N` under `A_k`, which is the set of the `ψ_t`.

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 and the reference list cite the published Duke article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried from the previous rounds.)

## Previous findings

The previous report (of `3ada124`) had no finding and no small correction; its one format note is carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.1.4, `ϑ(W,W)=vol(GL_k(O_F))L(1,π×π^∨)`, unnormalized measures | `k=1`; `k=2`, Satake `α,β` | `k=1`: `(1−q⁻¹)(1−q⁻¹)⁻¹=1=|W(1)|²`. `k=2`: `(1−q⁻¹)Σ_m q^(−m)|s_m(α,β)|²=(1−q⁻¹)(1−q⁻²)L(1,π×π^∨)`; `vol(GL₂(O))=(1−q⁻¹)(1−q⁻²)` | holds | none |
| The same, against Zhang (3.3), stated there for `dg=ζ_F(1)∏dx_ij/|det g|^n` | normalized against unnormalized measure | both sides gain one factor `ζ_F(1)` (left through `GL_{k−1}`, right through `vol(GL_k(O))`); general `k`: `∏_(j<k)(1−q^(−j))·L/ζ_F(k)` | equivalent | none |
| AL.3.1.4, `F̂_{W,W′}(ψ_t)=δ_{B_k}(t)⁻¹W(t)conj(W′(t))` | `k=1`; `k=2`, `t=diag(t₁,t₂)` | `k=1`: `|χ(t)|²W(1)conj(W′(1))=ϑ(W,W′)`. `k=2`: inversion gives `φ(t₁/t₂)`, `φ(a)=W(a)conj(W′(a))/|a|`; `δ_B(t)=|t₁/t₂|`, `|ω(t₂)|=1` | holds | none |
| AL.3.1.4, `δ_{B_k}` against Zhang's `|δ_n(t)|`, `δ_n(a)=∏a_i^(n+1−2i)` | `k=2` | `|a₁a₂⁻¹|=|t₁/t₂|`, the modulus of the upper triangular Borel | agrees | none |
| AL.3.1.4, `F_{W,W′}∈L²(N_ab)` for tempered `π` | `k=2` | `|W(diag(a,1))|≪|a|^(1/2)(1+|log|a||)` near 0, so `φ` is bounded by a power of the logarithm there and rapidly decaying at infinity: `φ∈L²(F)` | holds | none |
| Check 2 of AL.3.1.4, the volume-one variant | `GL₁(O_F)` given volume 1 | `Σ_m q^(−m)|s_m|²=(1−q⁻²)L(1,π×π^∨)` (Cauchy identity, `αβ·conj(αβ)=1`) | holds | none |
| Description, "61 new units in 13 supplier roadmaps" | the table of new units | 3+3+13+11+1+5+8+7+2+4+1+1+2 = 61 over 13 rows; this roadmap's 11 are the 11 headings the head adds | agrees | none |

The rows for the untouched statements of the folder stand as in the previous review, of `3ada124`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (sentence added for AL.3.1.4) | GanGrossPrasadUnitaryGroups §§5.1a and 5.3 | yes, at this head | yes: the *Needs:* lines of §5.1a and §5.3 cite AL.3.1.4, and its contract imports the pairing, the unramified value and the Fourier identity as AL.3.1.4 states them | a consumer, not a supplier; the *Needs:* line of AL.3.1.4 cites only sections of this README, all of which exist under the titles given |

- Source locators checked against the text: 3, all in Zhang (arXiv v4): equation (3.2), printed p.13 (`zhang-period` line 656–672); the absolute convergence for generic unitary representations and the unramified value (3.3), printed p.14 (line 675–678); Lemma 4.9, printed pp.30–31 (line 1523–1542). The unnormalized measures are those of the "Change of measures" paragraph, p.29 (line 1437), which governs Lemma 4.9.
- The supplier addition: AL.3.1.4 stands after the last unit of its group AL.3.1 and before AL.3.2, with the next free number; no other open pull request adds an AL.3.1.4; the README on `main` of GanGrossPrasadUnitaryGroups gives both locators (its entry `zhang-period`), and declared the statement as a contract of this roadmap; no record line; the reference entry and the consumers' sentence name only what the unit cites and who uses it.
- No unit that AL.3.1.4 needs (AL.3.1.1, AL.3.1.2, AL.3.2.3, AL.3.3.5, AL.3.3.6, AL.R.1) cites AL.3.1.4, so its forward references create no cycle.
- Description read from the live pull request: the table row, the bullet on GanGrossPrasadUnitaryGroups' seven contracts and the bullet on targets resting on a cited source each name AL.3.1.4; none is contradicted by the head. The live branch has moved past `c55486b`; this folder and GanGrossPrasadUnitaryGroups are unchanged between the two.
- Seeded sample (the Check for the theta-Mellin formula, in AL.3.4): it lies in untouched text, verified in an earlier round; not repeated. The README flags no locator as unverified.
- Dependency check: `depcheck: 33 roadmaps, 166 edges, 0 problem(s)`. The worker's automatic checks all passed; `lake env lean` on `Suggested.lean` gave the 14 `sorry` warnings and no error. No Lean statement changed.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The invariant Whittaker pairing is stated in no other roadmap on `main` or open: GanGrossPrasadUnitaryGroups, which declared it as a contract on `main`, cites AL.3.1.4 at this head. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 3 passages compared with 1 source (the definition of `ϑ`, the unramified value and the Fourier bullet of AL.3.1.4 with Zhang at (3.2), (3.3) and Lemma 4.9), none shared beyond the formulas; largest share Zhang, 3 of the 3 locators of the changed passages. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The Fourier identity of AL.3.1.4 for `k≥3`: Zhang takes it from Lapid–Mao (his reference [33], Corollary 2.8, Lemma 3.2, Proposition 3.4), which was not opened; the identity was computed here for `k=1` and `k=2` only.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads and from the description; none was opened this round.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
