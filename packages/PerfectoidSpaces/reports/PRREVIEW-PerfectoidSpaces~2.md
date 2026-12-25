# Review of PerfectoidSpaces (pull request #8415 at 16cd648)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `5006ff2`. It checked the two sections the change adds at the end of Layer P1 (§P1.34, Teichmüller digits and the ideals `([a], p^k)`, and §P1.35, kernels of the Frobenius twists of `θ` beyond perfectoid rings) and the declaration `Perfectoid.mem_span_teichmuller_pow_p_iff`; the folder's text is the one the previous review read, and the statements, routes and Checks were recomputed and hold. There are no findings; two small corrections of the previous review are still open (a narrow internal citation in §P1.34, an unstated "`C` is perfectoid" in §P1.35), its third (the description) is repaired, and there are three format notes on untouched text. Nothing is left for a human to decide.

## C01 — §P1.34 rests its Teichmüller expansion on P1.16's supporting result, which is stated only for the plus ring of a perfectoid pair, while Mathlib states what is used for every perfect ring

Not repaired: the needs line of §P1.34 (line 5172) still reads "P1.16 (*witt-vectors-of-perfect-plus-ring*); Mathlib `WittVector.teichmuller`, …". An implementer who follows it finds a statement that opens "Let `(R, R⁺)` be a nonzero perfectoid Tate pair of characteristic `p`" (line 3945), and the phrase "whose argument uses only the perfectness of the coefficient ring" asks them to re-run that proof for a general perfect `P`. At the pin, `Mathlib/RingTheory/WittVector/Complete.lean` proves, for any perfect ring of characteristic `p`, `WittVector.eq_zero_of_p_mul_eq_zero` (no `p`-torsion), `WittVector.mem_span_p_iff_coeff_zero_eq_zero` (`W(P)/p = P` through the zeroth coordinate) and `WittVector.mem_span_p_pow_iff_le_coeff_eq_zero`, which is the case `a = 0` of §P1.34; uniqueness of the digits follows from the first two. The smallest repair adds these three names to the needs line and says that the case `a = 0` is the third.

## C02 — §P1.35 applies P1.8, P1.17 and P1.18 to `(C, 𝒪_C)` without saying that `C` is a perfectoid field

Not repaired: the needs line (lines 5224–5226) lists P1.8, P1.16, P1.17, P1.18 and no P1.11. Those sections are stated for perfectoid Tate rings and pairs, and the routes use `ker θ_j = (ξ_j)` on `A_inf(C)` and `A_inf(C)/(ξ_i) ≅ 𝒪_C`, so `C` must be perfectoid. P1.11 gives it at once: the value group of an algebraically closed field is divisible, so `C` is not discretely valued; `|p| < 1`; every element of `𝒪_C` has a `p`th root, so Frobenius is surjective on `𝒪_C/p`. The smallest repair adds "`C` is a perfectoid field (P1.11)" to the route of (a) and P1.11 to the needs line.

## N01 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, line 20, imports another roadmap's module

The import is `TauCetiRoadmap.AdicSpacesPartII.Suggested`; a `Suggested.lean` imports only Mathlib and Tau Ceti modules. For a separate pull request.

## N02 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, `letI`/`haveI` in the signatures of nine theorems

`fontaineWintenberger_nonempty`, `isPerfectoidTateRing_rationalLocalization`, `isSousperfectoid_ratLoc`, `isUniform_ratLoc` and the `IsSousperfectoid` theorems `finiteEtale`, `of_finiteEtale`, `of_finite_padic`, `of_etale`, `exists_fibreProduct_etale`. Instance binders or named instances would show these hypotheses in the statement. For a separate pull request.

## N03 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/README.md`, four anchor lines are the target of no link

The anchors `p1-1`, `p1-30`, `p2-3` and `p6-17` are linked from no README of the tree at this head; the other sixteen anchor lines are targets of links. For a separate pull request.

## Earlier findings

The previous review (at `ceecbcd`) had no finding. Its small corrections: C01 not repaired (above, C01); C02 not repaired (above, C02); C03 repaired, the description now reads "`TauCetiRoadmap/PerfectoidSpaces` gains §§P1.34 and P1.35 at the end of its Layer P1, with the declaration of P1.34 at the end of its `Suggested.lean`". Its format note N01 (a closing `Lean:` line for §P1.34) is withdrawn: on an added section such a line would read as a record of finished work, and the sentence in the statement paragraph names the declaration well enough. Its N02–N04 are N01–N03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §P1.34 equivalence | `k = 0`; `a = 0`; `a` a unit; `P = 𝔽_p` | `k = 0`: right side vacuous, `([a], 1) = ⊤`; `a = 0`: digits below `k` zero ⇔ `x ∈ (p^k)`; unit: both `⊤`; `𝔽_p`: `p^kℤ_p` or `ℤ_p` | holds | none |
| §P1.34 digits | `p^n[y] = VⁿFⁿ[y]` | coordinate `n` of `p^n[y]` is `y^{p^n}`, so `x_n = (coeff n)^{1/p^n}`; digits of `[a]u` are `a·u_n`; `x − [a][u_0] ∈ pW` | holds | none (C01) |
| §P1.34 Check 1 | perfection of `𝔽_p[t]`, `x = p[t^{1/p}]`, `a = t`, `k = 2` | `x = V[t]`: coordinates `(0, t, 0, …)`, digits `(0, t^{1/p}, …)`; `t^{1/p} ∈ tP` needs `t^{1/p−1} ∉ P` | true; coordinate variant accepts `x` | none |
| §P1.34 Check 2 | `P = 𝔽_p` | `a = 0`: `p^kℤ_p`; `a ≠ 0` a unit: `ℤ_p` | true | none |
| `Perfectoid.mem_span_teichmuller_pow_p_iff` | elaboration; `simp`; `exact WittVector.mem_span_p_pow_iff_le_coeff_eq_zero x k` | elaborates with all binders in its signature; `simp` leaves goals; the `exact` is a type mismatch | matches README; not padding | none |
| §P1.35(a), `p♭` regular on `R♭` | `p♭a = 0` | lift `r` of `a_{n+1}`: `p^{1/p^{n+1}}r ∈ pR ⇒ r ∈ p^{1−1/p^{n+1}}R ⇒ r^p ∈ p^{p−1/p^n}R ⊆ pR`, so `a_n = 0` | holds | none |
| §P1.35(a), kernel | `θ(x) = 0`; `R = 𝒪_C`; `R = 𝒪_C⟨T⟩` | `x_0♯ ∈ pR`; root closure gives `c_n` with `c_n^{p^n} = x_0♯/p`, `c_{n+1}^p = c_n`, so `x_0 = p♭u`; `x + [u]ξ = x − [x_0] + p[u] ∈ pW` | holds; `𝒪_C`, `j = 0` is P1.18 | none (C02) |
| §P1.35(a), `ξ` regular | `ξw = 0` | zeroth coordinate `−p♭w_0 = 0 ⇒ w_0 = 0 ⇒ w = pw′`, `ξw′ = 0`; `⋂ p^nW = 0` | holds | none |
| §P1.35(b) | `t = ξ, pξ, [p♭]ξ`, `j = 0`; `t = ξ_j s` | `|θ([t_0])| = p^{−1}, 0, p^{−2}`; general: `|θ_j([t_0])| = |p|·|s_0♯|^{p^j}`, equal to `|p|` iff `|s_0♯| = 1` | holds; Check 1 true | none |
| §P1.35(b), failing direction | `|s_0♯| < 1`, `s` a unit of `W(R♭)` | `s_0^N ∈ p♭𝒪_{C♭}` ⇒ `p♭` a unit of `R♭` ⇒ `p = (p♭)♯` a unit of `R` ⇒ `R = 0` | contradiction, as stated | none |
| §P1.35(c), distinct primes | `(i, j) = (1, 0), (0, 1)` | `θ_i(ξ_j) = p − p^{p^{i−j}}`: `|p − p^p| = p^{−1}`, `|p − p^{1/p}| = p^{−1/p}`; formula `p^{−min(1, p^{i−j})}` agrees | holds | none |
| §P1.35(c), quotient | `(i, j) = (1, 0)`; the `min` variant | `ξ − ξ_1 = [p♭]^{1/p}(1 − [p♭]^{1−1/p})`, so `(ξ, ξ_1) = (p, [p♭]^{1/p})`, quotient `𝒪_{C♭}/(p♭)^{1/p}`; `min` would give `/(p♭)` | holds; Check 2 true | none |
| §P1.35(c), divisibility | `ξ_i^a ∣ x`, `ξ_j^b ∣ x` | `x = ξ_i^a y`; `(ξ_j)` prime, `ξ_i ∉ (ξ_j)`, so `ξ_j^b ∣ y` | holds | none |
| §P1.35 examples, Check 3 | unit ball of power-multiplicative `A`; `𝒪_C⟨T⟩` | `u^p ∈ R ⇒ ‖u‖^p ≤ 1`; `p^nR` = ball of radius `p^{−n}`; `p`th powers in `(𝒪_C/p)[T]` have exponents in `pℕ` | root closed; `θ` not surjective | none |
| §P1.35 degenerate | `C` of characteristic `p`; `R = 0`; `p = 2` | `|p| = p^{−1}` excludes characteristic `p`; `R ≠ 0` complete gives `p` a non-unit; at `p = 2`, `−p♭ = p♭` | hypotheses needed and present | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §P1.34 | P1.16 (*witt-vectors-of-perfect-plus-ring* (a)–(b)) | yes | partly | stated for plus rings of perfectoid pairs, used for any perfect ring (C01) |
| §P1.34 | Mathlib `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff`, `WittVector.teichmuller`, `WittVector.coeff`, `frobeniusEquiv` | yes | yes | existence of the expansion modulo `p^{n+1}` |
| §P1.35 | P1.8 | yes | yes, for `𝒪_C` | general `R` uses Mathlib `PreTilt` directly |
| §P1.35 | P1.16 | yes | yes | Witt Frobenius an automorphism, unit criterion |
| §P1.35 | P1.17 | yes | yes | `θ` is `fontaineTheta`, `θ([x]) = x♯` |
| §P1.35 | P1.18, *distinguished-element-criterion* | yes | yes, once `C` is perfectoid | (C02) |
| §P1.35 | Mathlib `PreTilt`, `WittVector.fontaineTheta`, `WittVector.frobeniusEquiv`, `WittVector.teichmuller` | yes | yes | `fontaineTheta` asks `Fact ¬IsUnit (p : R)` and `IsAdicComplete`, given by `R ≠ 0` complete |

The change cites no other roadmap; the citations above are of this roadmap's own sections and of Mathlib.

Downstream use: PressureLawsAndTaggedPacketsPartIII §2.11 reading its 2.4(c)–(d) through `Θ`, 4 clauses: the ideal `([t_0], p^k)` read on digits → §P1.34; `ker θ_j = ξ_j·W(R♭)` with `ξ_j` regular → §P1.35(a); the generator criterion → §P1.35(b); divisibility by products of the `ξ_j` and the quotient by `(ξ_i, ξ_j)` → §P1.35(c). The consumer's supplier list (its lines 597–598) and RelativeFarguesFontaine §3.10's needs line describe both sections as they stand.

Overlap check: read AdicEtaleGeometry, PerfectoidTowers, DiamondsAndVStacks, AdicSpacesPartII, PerfectoidQuotientsPartII by search for Teichmüller digits and root-closed algebras, and AInfCohomology (its `ker θ̃ = (ξ̃)` for `A_inf` of `𝒪_C`, the case `R = 𝒪_C`, `j = −1` of §P1.35(a), in a different normalisation of `ξ`) and PrismaticCohomology §0.65; nothing shared with §§P1.34–P1.35.

- Source locators: the added sections carry none; no source was reopened this round.
- Library declarations opened at the pin: Mathlib `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff` (RingTheory/WittVector/TeichmullerSeries.lean), `eq_zero_of_p_mul_eq_zero`, `mem_span_p_iff_coeff_zero_eq_zero`, `mem_span_p_pow_iff_le_coeff_eq_zero` (RingTheory/WittVector/Complete.lean), `WittVector.fontaineTheta` with its instance hypotheses (RingTheory/Perfectoid/FontaineTheta.lean); no Mathlib or Tau Ceti statement of §P1.34 for `a ≠ 0` or of §P1.35.
- Cross-roadmap: 3 consumer citations (PressureLawsAndTaggedPacketsPartIII §2.11 and its supplier list, RelativeFarguesFontaine §3.10) resolve to §P1.34 and §P1.35.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 101 warnings, all `sorry`.
- Dependency check: `depcheck: 125 roadmaps, 564 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`.
- Record: the change only adds; both sections stand after P1.33 and before the layer's Examples; no layer or item of the README at the merge base is removed or retitled; no unit changes fingerprint; `metadata.toml` has `core = true`.
- Filed text: none found.

Source independence: changed passages only; the added sections cite no source locator and no source was reopened this round; the folder's text is unchanged since the previous review, which compared 6 passages with 1 source (BMS Lemmas 3.2, 3.10, 3.12), none shared; largest share in the README [ECD]; no layer added, removed or reordered, so contents not compared.

Research link: §§P1.34–P1.35 are Witt-vector facts about `A_inf` and Fontaine's `θ` of the kind Bhatt–Morrow–Scholze (2018) §3 prove for perfectoid rings, extended to `p`-root-closed algebras for PressureLawsAndTaggedPacketsPartIII §2.11; rests on the README's Layer P1 and its [BMS] citations.

Scope: mainstream mathematics — the additions are `A_inf` and `θ` facts of Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018) §3 (Lemma 3.2(ii) for `([a], p^k)`, Lemma 3.10(ii)'s argument without Frobenius surjectivity for (a)–(b), Lemma 3.12 for products of Frobenius twists); venue verified from Crossref's record of the DOI; no source by the pull request's author involved.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's fifteen targets lie in untouched text that the change does not affect; they were not re-verified (P1.8, P1.11, P1.16, P1.17 and P1.18 were read for what §§P1.34–P1.35 use).
- No refereed statement of §P1.35(a)–(b) for non-perfectoid `p`-root-closed algebras was looked up this round; the section's own derivation was checked line by line instead.

Automatic checks set aside as false positives: the check for `sorry` in instance bodies, since all seven hits (untouched text) are instances of Prop-valued classes (`IsSerreClass`, `IsTateRing`, `IsPerfectoidTateRing`, `IsPerfectoidField`, `HasPullbacks`, `HasBinaryProducts`), so no data is left as `sorry`; and sixteen of the twenty anchor lines flagged by the process-word scan, which are targets of the README's own links rather than process residue.

## Source issues

- none

## For the human reviewers

- none
