# Review of PerfectoidSpaces (pull request #8415 at ceecbcd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `5006ff2`. It checked the two sections the change adds at the end of Layer P1 (§P1.34, Teichmüller digits and the ideals `([a], p^k)`, and §P1.35, kernels of the Frobenius twists of `θ` beyond perfectoid rings) and the new declaration `Perfectoid.mem_span_teichmuller_pow_p_iff`. Both statements are true as written: the degenerate cases, the Checks and the routes were recomputed, and the route of §P1.35(a) was compared with the argument of BMS Lemma 3.10(ii). The declaration elaborates and matches the README, and neither statement is already stated in another roadmap or in the pinned libraries. There are no findings; there are three small corrections (a narrow internal citation in §P1.34, an unstated "C is perfectoid" in §P1.35, and one sentence of the description) and four format notes, three of them on untouched text; nothing is left for a human to decide.

## C01 — §P1.34 rests its Teichmüller expansion on P1.16's supporting result, which is stated only for the plus ring of a perfectoid pair, when Mathlib states what is used for every perfect ring

An implementer who follows the needs line to P1.16 finds a narrower statement than the one §P1.34 uses, and the phrase "whose argument uses only the perfectness of the coefficient ring" asks them to re-run that proof. The supporting result *witt-vectors-of-perfect-plus-ring* in P1.16 opens with a nonzero perfectoid Tate pair of characteristic `p`. At the pin, `Mathlib/RingTheory/WittVector/Complete.lean` proves the following for any perfect ring of characteristic `p`: `WittVector.eq_zero_of_p_mul_eq_zero` (`W(P)` is `p`-torsion free), `WittVector.mem_span_p_iff_coeff_zero_eq_zero` (`W(P)/p = P` through the zeroth coordinate) and `WittVector.mem_span_p_pow_iff_le_coeff_eq_zero`. The last of these is exactly the case `a = 0` of §P1.34. The uniqueness of the digits follows from the first two. The smallest repair adds these three declarations to the needs line and says that the case `a = 0` is `WittVector.mem_span_p_pow_iff_le_coeff_eq_zero`.

## C02 — §P1.35 applies P1.8, P1.17 and P1.18 to `(C, 𝒪_C)` without saying that `C` is a perfectoid field

Those three sections are stated for perfectoid Tate rings, so the route of (a), (b) and (c) (which uses that `ker θ_j = (ξ_j)` on `A_inf(C)` and that `θ_i` identifies `A_inf(C)/(ξ_i)` with `𝒪_C`) needs `C` to be perfectoid. Neither the statement nor the needs line provides this. P1.11 gives it at once: the value group is divisible, so `C` is not discretely valued; `|p| < 1`; and every element of `𝒪_C` has a `p`-th root, so Frobenius is surjective on `𝒪_C/p`. P3.7's `isPerfectoidField_of_isAlgClosed` states it in Lean, but in a later layer. The smallest repair adds "`C` is a perfectoid field (P1.11)" to the route of (a) and P1.11 to the needs line.

## C03 — The description says nothing else changes in the supplier folders, but PerfectoidSpaces' `Suggested.lean` also gains a declaration

The description reads "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". At this head, `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean` gains `Perfectoid.mem_span_teichmuller_pow_p_iff` at its end. Would read: "(new sections at the end of a layer, cited from this roadmap, and in PerfectoidSpaces the declaration `Perfectoid.mem_span_teichmuller_pow_p_iff` for §P1.34 at the end of its `Suggested.lean`; nothing else in those folders changes)".

## N01 — §P1.34 names its Lean declaration inside the statement paragraph rather than on a closing `Lean:` line

The Conventions say that a subsection carried by declarations of `Suggested.lean` ends with a `Lean:` line, as P1.17 and P1.18 do. Would move the sentence to a closing line `Lean: Perfectoid.mem_span_teichmuller_pow_p_iff`.

## N02 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, line 20, imports another roadmap's module

The import is `TauCetiRoadmap.AdicSpacesPartII.Suggested`; a `Suggested.lean` imports only Mathlib and Tau Ceti modules. For a separate pull request.

## N03 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, `letI`/`haveI` in the signatures of nine theorems

These are `fontaineWintenberger_nonempty`, `isPerfectoidTateRing_rationalLocalization`, `isSousperfectoid_ratLoc`, `isUniform_ratLoc` and the `IsSousperfectoid` theorems `finiteEtale`, `of_finiteEtale`, `of_finite_padic`, `of_etale` and `exists_fibreProduct_etale`. Instance binders or named instances would show these hypotheses in the statement. For a separate pull request.

## N04 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/README.md`, four anchor lines are the target of no link

The anchors before P1.1, P1.30, P2.3 and P6.17 (`p1-1`, `p1-30`, `p2-3`, `p6-17`) are linked from nowhere in this README or in any roadmap on main. The other sixteen anchor lines are targets of the README's own links. For a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §P1.34 equivalence | `k = 0`; `a = 0`; `a` a unit; `P = 𝔽_p` | `k = 0`: RHS vacuous, `([a], 1) = ⊤`; `a = 0`: digits `< k` vanish ⇔ `x ∈ (p^k)`; unit: both `⊤`; `𝔽_p`: `p^kℤ_p`, `ℤ_p` | holds | none |
| §P1.34 in coordinates | `[a]·(u_n) = (a^{p^n}u_n)`; `x_n = (coeff n)^{1/p^n}` | `coeff n ∈ a^{p^n}P ⇔ x_n ∈ aP` (P perfect); ideal mod `p^k` = `{coeff n ∈ a^{p^n}P, n < k}` | holds | none |
| §P1.34 Check 1 | `P` = perfection of `𝔽_p[t]`, `x = p[t^{1/p}]`, `a = t`, `k = 2` | `p[y] = V[y^p]`: coordinates `(0, t, 0, …)`, digits `(0, t^{1/p}, …)`; `t^{1/p} = t·u` forces `u = t^{1/p−1} ∉ P` | true; coordinate variant accepts `x` | none |
| §P1.34 Check 2 | `P = 𝔽_p` | `a ∈ {0} ∪ 𝔽_p^×`: `([0], p^k) = p^kℤ_p`, unit `a` gives `ℤ_p` | true | none |
| `Perfectoid.mem_span_teichmuller_pow_p_iff` | `#check` of the signature; `simp`, `aesop` | binders `p`, `Fact`, `CommRing`, `CharP`, `PerfectRing`, `a`, `k`, `x` present; both probes leave goals | matches README; not padding | none |
| §P1.35(a) | `R = 𝒪_C`; `R = 𝒪_C⟨T⟩`; `p♭`-torsion | `p♭a = 0`: lift `r` has `r^p ∈ p^{p−1/p^n}R ⊆ pR`, so `a_n = 0`; root closure: `a♯ ∈ pR ⇒ p♭ ∣ a` | holds; `𝒪_C`, `j = 0` is P1.18 | none (C02) |
| §P1.35(a), `ξ` regular | `ξw = 0` | `p♭w_0 = 0 ⇒ w_0 = 0 ⇒ w = pw′`, `W(R♭)` `p`-torsion free, `⋂ p^nW = 0` | holds | none |
| §P1.35(b) | `t = ξ, pξ, [p♭]ξ` at `j = 0`; `t = ξ_j` | `|θ([t_0])| = p^{−1}, 0, p^{−2}`; for `ξ_j`, `|t_0♯| = p^{−p^{−j}}`, so `|θ_j([t_0])| = p^{−1}` | holds; Check 1 true | none |
| §P1.35(b), failing direction | `|s_0♯| < 1`, `s` a unit of `W(R♭)` | `s_0^N ∈ p♭𝒪_{C♭}` ⇒ `p♭` unit in `R♭` ⇒ `p = (p♭)♯` unit in `R` ⇒ `R = 0` | contradiction, as stated | none |
| §P1.35(c), distinct primes | `(i, j) = (1, 0), (0, 1)` | `|θ_1(ξ_0)| = |p − p^p| = p^{−1}`; `|θ_0(ξ_1)| = |p − p^{1/p}| = p^{−1/p}`; formula `p^{−min(1, p^{i−j})}` agrees | holds | none |
| §P1.35(c), quotient | `(1, 0)`; the `min` variant | `ξ − ξ_1 = [p♭]^{1/p}(1 − [p♭]^{1−1/p})`, so `(ξ, ξ_1) = (p, [p♭]^{1/p})`, quotient `𝒪_{C♭}/(p♭)^{1/p}`; `min` gives `/(p♭)` | holds; Check 2 true | none |
| §P1.35(c), divisibility | `ξ_0²ξ_1 ∣ x` | `W(𝒪_{C♭})` a domain (Mathlib `WittVector.instIsDomain`), `(ξ_0)` prime, `ξ_1 ∉ (ξ_0)`: cancel | holds | none |
| §P1.35 examples, Check 3 | `𝒪_C⟨T⟩` | Gauss norm multiplicative: `u^p ∈ R ⇒ ‖u‖ ≤ 1`; `p`-th powers in `(𝒪_C/p)[T]` have exponents in `pℕ`, so `T` is none | `θ` not surjective; (a) applies | none |
| §P1.35 degenerate | `C` of characteristic `p`; `R = 0`; `p = 2` | `|p| = p^{−1}` excludes char `p` (else `ξ_j = p` for all `j`); `R ≠ 0` gives `Fact ¬IsUnit p`; at `p = 2`, `−p♭ = p♭` | hypotheses needed and present | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §P1.34 | §P1.16 (*witt-vectors-of-perfect-plus-ring* (a)–(b)) | yes | partly | stated for plus rings of perfectoid pairs; used for any perfect ring (C01) |
| §P1.34 | Mathlib `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff` | yes | yes | existence of the expansion; uniqueness is a Mathlib TODO there |
| §P1.34 | Mathlib `WittVector.teichmuller`, `WittVector.coeff`, `frobeniusEquiv` | yes | yes | |
| §P1.35 | §P1.8 | yes | yes, for `𝒪_C` | general `R` uses Mathlib `PreTilt` directly |
| §P1.35 | §P1.16 | yes | yes | Witt Frobenius an automorphism; the unit criterion holds for any coefficient ring |
| §P1.35 | §P1.17 | yes | yes | `θ` is `fontaineTheta` |
| §P1.35 | §P1.18, *distinguished-element-criterion* | yes | yes, once `C` is perfectoid | (C02) |
| §P1.35 | Mathlib `PreTilt`, `WittVector.fontaineTheta`, `WittVector.frobeniusEquiv`, `WittVector.teichmuller` | yes | yes | `fontaineTheta` needs `Fact ¬IsUnit (p : R)`, `IsAdicComplete`: given by `R ≠ 0` `p`-complete |

Downstream use: PressureLawsAndTaggedPacketsPartIII §2.11 reading its 2.4(c)–(d) through `Θ`, 5 clauses: `R♭` perfect of characteristic `p` → Mathlib `PreTilt`; the ideal `([t_0], p^k)` read on digits → §P1.34; `ker θ_j = ξ_j·W(R♭)` with `ξ_j` regular → §P1.35(a); generator criterion (2.4(d)'s `≥ 1/p` equals `= |p|` because `|θ_j([t_0])| ≤ |p|` on `ker θ_j`) → §P1.35(b); divisibility by products of the `ξ_j` → §P1.35(c). The consumer's supplier list (lines 597–598) describes both sections as they stand.

Overlap check: read PerfectoidTowers, AdicEtaleGeometry, DiamondsAndVStacks, AdicSpacesPartII, PerfectoidQuotientsPartII (the closest lists), and AInfCohomology, PerfectoidSpacesPartII, PerfectoidQuotients (with its §0.8 added here) and PrismaticCohomology §0.65; nothing shared with §§P1.34–P1.35. AInfCohomology §AI.0.1's `ker(θ∘φ^{−1}) = (ξ̃)` for perfectoid `S` meets §P1.35(a) only at `R = 𝒪_C`, `j = −1`, and each statement holds in generality the other lacks.

- Source text read at its locators: BMS (arXiv v3) Lemma 3.2(ii) p. 19, Lemma 3.10 with proof and Remark 3.11 pp. 22–23, Lemma 3.12 pp. 23–24, Lemma 3.23 p. 27; the venue Publ. Math. IHÉS 128 (2018), 219–397, from Crossref's record of the DOI.
- Library declarations opened at the pin: Mathlib `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff` (RingTheory/WittVector/TeichmullerSeries.lean), `eq_zero_of_p_mul_eq_zero`, `mem_span_p_iff_coeff_zero_eq_zero`, `mem_span_p_pow_iff_le_coeff_eq_zero` (WittVector/Complete.lean), `WittVector.frobeniusEquiv` (WittVector/Frobenius.lean), `frobeniusEquiv` (FieldTheory/Perfect.lean), `WittVector.fontaineTheta` with its instance hypotheses (Perfectoid/FontaineTheta.lean), `WittVector.instIsDomain` (WittVector/Domain.lean); no Mathlib or Tau Ceti statement of §P1.34 for `a ≠ 0` or of §P1.35.
- Cross-roadmap: 2 consumer citations (PressureLawsAndTaggedPacketsPartIII §2.11 and its supplier list) resolve to §P1.34 and §P1.35; 9 roadmaps read for overlap.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 101 warnings, all `sorry`; the new theorem (line 1537) elaborates with every binder in its own signature.
- Dependency check: 105 roadmaps, 471 edges, 0 problems. Section check: 0 findings against `5006ff2`.
- No unit of the folder changes fingerprint; the change only adds, and no layer or item of the README at the merge base is removed or retitled.
- Filed text: none found.

Source independence: changed passages only; 6 passages (the statement and route of §P1.34, the routes of §P1.35(a)–(b) and (c), two Checks) compared with 1 source (BMS Lemmas 3.2, 3.10, 3.12) and the Mathlib module docstring of `TeichmullerSeries.lean`, none shared (the route of §P1.35(a) follows BMS Lemma 3.10(ii)'s argument in its own words); the added sections cite no source locator; largest share in the README [ECD], about 443 of 1,700 bracketed citations; no layer added, removed or reordered, so contents not compared.

Research link: §§P1.34–P1.35 are the Witt-vector facts about `A_inf` and Fontaine's `θ` that BMS (2018) §3 develops for perfectoid rings (Lemmas 3.2, 3.10, 3.12), extended to `p`-root-closed algebras for PressureLawsAndTaggedPacketsPartIII §2.11; rests on the README's Layer P1 and BMS read at those lemmas.

Scope: mainstream mathematics — the additions are `A_inf` and `θ` facts of Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018) §3 (Lemma 3.2(ii) for `([a], p^k)`, Lemma 3.10(ii)'s argument without Frobenius surjectivity for (a)–(b), Lemma 3.12 for products of Frobenius twists); venue verified from Crossref's record of the DOI; no source by the pull request's author involved.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's fifteen targets lie in untouched text that the change does not affect; in this review of a change they were not re-verified (P1.16 and P1.18 were read only for what §§P1.34–P1.35 use).
- No refereed statement of §P1.35(a)–(b) for non-perfectoid `p`-root-closed algebras was found (BMS Lemma 3.10 assumes Frobenius surjective); the section's own derivation was checked line by line instead.

Automatic checks set aside as false positives: the check for `sorry` in instance bodies, since all seven hits (untouched text) are instances of Prop-valued classes (`IsSerreClass`, `IsTateRing`, `IsPerfectoidTateRing`, `IsPerfectoidField`, `HasPullbacks`, `HasBinaryProducts`), so no data is left as `sorry`; and sixteen of the twenty anchor lines flagged by the process-word scan, which are targets of the README's own links (for instance `#p5-13-1`, `#p1-32-split-tate-rings`) rather than process residue.

## Source issues

- none

## For the human reviewers

- none
