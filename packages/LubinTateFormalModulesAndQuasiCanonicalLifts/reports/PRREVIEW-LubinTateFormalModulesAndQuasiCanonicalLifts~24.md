# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #6704 at 8118a5d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 234 changed lines since `2eed295`. The three new sections (§4.2a, the functional-equation lemma in several variables; §4.2b, the Dieudonné–Dwork lemma in several variables; §4.3a, quasi-logarithms and the Dieudonné module) and the lines that mention them were checked. Every statement and Check in them holds when computed, and their locators agree with Haz79, KR11 and BW16. The two findings are about ownership, not truth. First, once this pull request merges, `main` has two owners for these results: HodgeTateLatticesAndLubinTateLogarithms still claims 3.2–3.4, which are special cases of the new sections, and the lines that make them corollaries are only at the head of #3027. Second, §4.2a sets the multivariate formal inverse function theorem as a target of its own, though FormalLagrangeInversion §3.2 on `main` already states it. There is one small correction and no format note; the status of the link to Katz's paper (K81) is left to the human reviewers.

## R01 (P2) — Once this merges, `main` has two owners for the Dieudonné–Dwork lemma in several variables, the corresponding case of the functional-equation lemma and the quasi-logarithm `g₀`: these new sections, and HodgeTateLatticesAndLubinTateLogarithms 3.2–3.4, which does not cite them

An implementer reading `main` after this merge finds the Frobenius-lift form of Dwork's lemma planned twice. One copy is §4.2b here; the other is HodgeTate 3.3, which TaylorBoundsAndDepthsOnHeightTwoFormalGroups names as its owner. So the single owner this change intends is not in place.

HodgeTate's folder is untouched by this pull request. In its README at this head, the Scope and ownership line (line 760) says it owns "3.1–3.6 (Layer 3)". Its 3.3 (line 621) proves, for complete `K` and the same Frobenius lift `σ`, that `exp(Ψ)` is integral if and only if `Ψ^σ(X^p) − pΨ ∈ p·O[[X]]`: that is the exponential form of §4.2b. Its 3.2 (a) (line 597) is §4.2a (ii) for `f = ℓ₁`, which is exactly the first Check of §4.2a, and its 3.4 (a) (line 643) is the statement in §4.3a (ii) that `g₀` is a quasi-logarithm. TaylorBoundsAndDepthsOnHeightTwoFormalGroups (line 1170) says that the functional-equation lemma, Dwork's lemma in several variables and these quasi-logarithms belong to HodgeTate §§3.1–3.5. Meanwhile this change's Scope and ownership (line 2455) claims "the Dieudonné–Dwork lemma in several variables, quasi-logarithms and the Dieudonné module" for this roadmap. This roadmap is the right owner: HodgeTate already cites §§4.1–4.3 here (its line 762), so a citation in the other direction would close a cycle. The lines that settle this exist only at the head of #3027: the `*Corollary of:*` lines on HodgeTate 3.2, 3.3, 3.4 and 3.5, the paragraph introducing that label, and HodgeTate's supplier entries for §§4.2a, 4.2b and 4.3a (HodgeTate lines 36–43, 675, 705, 733, 772, 847 and 893–896 there). The description leaves them to #3027 ("Some of those cite sections added here, so this part merges first").

The smallest repair is to carry those HodgeTate lines from #3027 into this pull request, so that the general sections land together with their consumer's citation. A shorter alternative is to append one sentence to HodgeTate's ownership line (line 760): "3.2 (a), the first statement of 3.3 and 3.4 (a) are special cases of LubinTateFormalModulesAndQuasiCanonicalLifts §§4.2a, 4.2b and 4.3a, which own the general theorems." Either way, HodgeTate's README joins the folders the description lists.

## R02 (P2) — §4.2a sets the multivariate formal inverse function theorem as one of its own targets, although FormalLagrangeInversion §3.2 on `main` already states it

As written, two roadmaps plan the same theorem, and an implementer of §4.2a would prove FormalLagrangeInversion's `existsUnique_subst_inverse_iff` a second time. In §4.2a (lines 1336–1339), the sentence asserting that `m` series in `m` variables with invertible linear part "has a unique two-sided substitution inverse over that ring" ends with "prove this first". FormalLagrangeInversion §3.2 ("The inverse function theorem", stated in its `Suggested.lean` as `existsUnique_subst_inverse_iff`) states the same theorem over any commutative ring: such a system has a two-sided compositional inverse, which is then unique, if and only if its Jacobian at `0` is invertible. FormalLagrangeInversion is on `main` and cites nothing of this roadmap, so citing it creates no cycle. The pinned libraries have only the one-variable case (Mathlib's `PowerSeries.substInv`; Tau Ceti's `RingTheory/PowerSeries/InverseFunction.lean` is about one-variable evaluation).

The repair is to replace "prove this first (for `m = 1` it is `PowerSeries.substInv`)" with a citation, for example "(FormalLagrangeInversion §3.2; for `m = 1` Mathlib's `PowerSeries.substInv`)". FormalLagrangeInversion §3.2 then also goes into §4.2a's *Needs* line (line 1386), Layer 4's Dependencies, the list "Taken from other owners, not restated" (line 2468), and a new `### From TauCetiRoadmap.FormalLagrangeInversion` entry in the supplier contracts.

## C01 — §4.2b's route rests on `log(1 + X)` and on `exp` and `log` being inverse to each other; Mathlib has both at the pin, but the *Needs* line names only `PowerSeries.exp`

`Mathlib/RingTheory/PowerSeries/Log.lean` has `PowerSeries.log` (the series `log(1 + X)` over `ℚ`-algebras), with `PowerSeries.subst_exp_log` and `PowerSeries.subst_log_exp_sub_one`. The route uses `f = log(1 + X)`, `f(γ − 1) = log γ` and `f^(−1) = exp(X) − 1`. Adding `PowerSeries.log` to §4.2b's *Needs* (line 1426), to Layer 4's Dependencies (line 1588) and to the Mathlib bullet of the supplier contracts (line 2557) would tell an implementer that the logarithm and the two inverse identities already exist.

## Questions for the author

- Does K81, (5.3.1)–(5.3.2), identify the quotient of the quasi-logarithm module by the multiples of `ℓ_F` with the tangent space of the Cartier dual, as §4.3a (i) says (lines 1489–1491)? Or does it identify the quotient with `Ext(G, Ĝ_a)`, so that the identification with `Lie(G^D)` needs a second locator? The statement is the standard Hodge filtration, and it agrees with the height-one case computed below. No legal copy of K81 could be read.

## Verified sound

Previous findings: the previous review, of #3027 at `7a67de5`, read this folder's text as it stands at this head and raised no finding, small correction or format note, so there was nothing to repair. R01 is new because this pull request carries the new sections without #3027's change to HodgeTate.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.2a hypotheses (seeded: not in sample; changed) | Haz79 (2.1)–(2.2), Haz79 line 51–60 | source: `p ∈ 𝔞`, `σ(b) ≡ b^q`, `σ^r(s_i(j,k))𝔞 ⊂ B`; README: same three, `e ≥ 1`, `r ≥ 0` | agree | none |
| §4.2a (i)–(iv) | Haz79 (2.3)–(2.8), Haz79 line 64–95 | (2.5) law, (2.6) `f⁻¹(f̄)`, (2.7) `D(f(h))`, (2.8) `α ≡ β ⟺ f(α) ≡ f(β)` mod `𝔞^r` | agree | none |
| §4.2a first Check | `τ = σ²`, `q = p²`, `s_1 = p⁻¹`; `p = 2, 3` | `σ²(b) ≡ b^(p²)` mod `p`; `D(ℓ₁)` computed to degree 100: only nonzero coefficient `1` at `X` | holds | none |
| §4.2a second Check | type `p − T²`, `q = p` | `(p − T²)⋆g = pg − g^(σ²)(X^(p²)) = p·D(g)` | holds | none |
| §4.2a third Check (and §4.2 Check it cites) | `X + X²/p`, `p = 2, 3, 5` | `D` at `X²`: `1/p`; law `XY`: `−1, −2/3, −2/5`; `p = 2`: `X²Y² = −5/2` | holds | none |
| §4.2a route congruence | `x = y + a`, `a ∈ 𝔞^r`, `p = 2, r = 1` | middle terms in `p𝔞^r`; `a^p ∈ 𝔞^(rp) ⊂ 𝔞^(r+1)`; `2ya + a² ∈ 𝔞²` | holds | none |
| §4.2a substitution inverse (R02) | FormalLagrangeInversion §3.2 on `main` | its statement: inverse exists and is unique iff Jacobian at `0` invertible, any commutative ring; §4.2a: the "if" half | same theorem | R02 |
| §4.2b, `D(log(1+X))` | `p = 2, 3, 5, 7`, degree ≤ 60 | all coefficients `p`-integral; `p = 2` at `X^(2m)`, `m = 1…6`: `−1, 0, −1/3, 0, −1/5, 0`; odd `p`: `0` | holds | none |
| §4.2b equivalence of forms | `p^k/k!`, `p^k/k`, `k < 80` | `v_p ≥ 1` for `p = 2, 3, 5, 7` | holds | none |
| §4.2b both directions (seeded 4.2b) | `γ` integral; quotient in `1 + pO[[X]]` | `D(log γ) = −p⁻¹log(γ^σ(X^p)/γ^p)`; (iii) with `h = γ − 1`; (ii) gives `exp(log γ) − 1 = γ − 1` | holds; derivation visible | none |
| §4.2b Checks 1–2 | `ϑ = X_1`; Artin–Hasse, `p = 2, 3, 5` | `exp` coefficient `1/p!`, `v_p = −1`; AH integral to degree 40; `ϑ(X^p) − pϑ = −pX` exactly | holds | none |
| §4.2b Check 3 (negative control) | `p = 2`, `ζ` of order 3 | `σ`: quotient `≡ 1`; `id`: `1 + (ζ − ζ²)X²`, `ζ + ζ² = 1` in `𝔽₄`, nonzero | holds | none |
| §4.2b locators (seeded) | Haz79 §3 p.75; KR11 Lemma 1, §4 | Haz79 line 107–113: one variable, completed unramified ring, Frobenius; KR11 line 506–510, 752–760 | as cited | none |
| §4.2b vs HodgeTate 3.3 (R01) | main, HodgeTate line 621 | 3.3: `exp(Ψ)` integral iff `Ψ^σ(X^p) − pΨ ∈ pO[[X]]`, complete `K`; §4.2b: same, any `K` | special case, two owners | R01 |
| §4.3a definition (seeded 4.3a) | BW16 Def. 2.3, line 313–329; `c·ℓ_F` | BW16: no constant term, `δg`, `dg` integral, modulo integral; `ℓ_F′ = 1/∂_YF(X,0)` integral, defect `0` | agree | none |
| §4.3a (i) | `Ĝ_m` over `ℤ_p`, `h = 1`; `log(1+X^p)/p` | rank `h − 1 = 0`; difference from `log(1+X)` is `−D(log(1+X))`, integral | consistent; K81 unread | question |
| §4.3a (ii) type and action | `(p,n,π) = (2,2,±2), (3,2,±3), (2,3,2), (2,1,2)`, degree ≤ 12 | `(π − T^n)⋆log_H = πX`; law, `[3]`, `[5]`, `[−1]` integral; `(π − T^n)a = a(π − T^n)` | holds | none |
| §4.3a (ii) basis | same cases | `π⁻¹log_H(X^(q^k))`, `1 ≤ k < n`: derivative, defect, `δ_3` integral; `k = 0`: derivative `1/π` at `X⁰`; BW16 Lemma 2.5 line 345–347 | holds; as cited | none |
| §4.3a Checks 1–2 | `g₀`, `β·ℓ_s`, `β ∈ W(𝔽̄_p)[1/p]` | `g₀` has `1/p` at `X^p`, `ℓ_s` only degrees `p^(2j)`; `(βℓ_s)′(0) = β`; `β(sp)^(−j)` unbounded | holds | none |
| §4.4 locator change "pp.955–958" | BKO21 page heads | Lemma 5.1 under running head 956; "Lubin–Tate by Lemma 5.1(ii)" at line 709, page head 958 | correct | none |
| §4.2b *Needs* (C01) | Mathlib at the pin | `PowerSeries.log` in `RingTheory/PowerSeries/Log.lean` with `subst_exp_log`, `subst_log_exp_sub_one` | present, not named | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.12 | yes, on `main` | yes: commutative formal Lie groups of dimension `n` over a complete noetherian local ring | used only to name the law of (i) |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.7 | yes | yes: Cartier dual `G^D` of height `h` | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.12 | yes | yes: `p`-divisibility and height via the rank of `[p]^*` | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.13 | yes | yes: connected `p`-divisible groups ↔ `p`-divisible formal Lie groups, residue characteristic `p` | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.14 | yes | yes: `t_G` free of rank `dim G` | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.15 | yes | yes: `dim G + dim G^D = h`, giving rank `h − 1` | |
| §4.3a | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes, on `main` | yes: `K̂^ur` complete discretely valued, residue field an algebraic closure | |
| §4.4 | EllipticCurves Layer 1 | yes, on `main` (§§1.10, 1.12) | yes: the elliptic formal group law with `[m]`; degree a positive-definite quadratic form, so `End(W̄)` has no nonzero nilpotents | the law itself is Tau Ceti's `WeierstrassCurve.formalGroup` |
| §4.4 | EllipticCurves Layer 3 | yes, on `main` | yes: `π_q² − [a_q]π_q + [q] = 0` with `a_q = q + 1 − #E(𝔽_q)` | `a_q = 2sp`, `q = p²` gives `(T − sp)²` |
| §4.4 | ModularCurves §§7.1–7.3 | yes, on `main` | yes: PD-1 to PD-6; formal completion with parameter `z = −X/Y` (§7.2); supersingular `Ê₀` of height `2` (PD-5) | Layer 4's §§7C, 7E map to §§7.2, 7.1/7.3 by ModularCurves' former-label table |

- Source locators checked against the text: 10, all in the changed passages: Haz79 §2 (2.1)–(2.8) and §3, p.75 (Haz79 lines 51–113); KR11 Lemma 1 (line 506), §4 (lines 752–760), its citation of Lang ch. 14 p.76 (lines 64, 504); BW16 §2.3 (lines 286–297), Definition 2.3, Proposition 2.4, Lemma 2.5 (lines 318–347); BKO21 pp.956–958. The other targets of the seeded sample lie in untouched, unaffected text.
- Library declarations opened at the pin: Mathlib `PowerSeries.substInv` (`RingTheory/PowerSeries/Substitution.lean`), `MvPowerSeries.subst` (`RingTheory/MvPowerSeries/Substitution.lean`), `PowerSeries.exp`, `PowerSeries.log`, `PowerSeries.derivative`, `PadicInt`, `WittVector`; Tau Ceti `FormalGroup.log` (`RingTheory/FormalGroup/Logarithm/Basic.lean`), `RingTheory/PowerSeries/InverseFunction.lean`, `Algebra/Ring/Frobenius/Lift.lean`.
- Cross-roadmap citations resolved: 10 (the table above), on `main`; also checked HodgeTateLatticesAndLubinTateLogarithms on `main`, at this head and at #3027's head, TaylorBoundsAndDepthsOnHeightTwoFormalGroups, FormalLagrangeInversion §3.2 and AbelianSchemesAndArithmeticModuli §A4.CR.7.2.
- Record: the README at the merge base against the head: 0 layers or items removed, 0 ids retitled, 3 sections added (4.2a, 4.2b, 4.3a); the 13 deleted lines are rewrapped or extended sentences whose content stays.
- Dependency check: `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (the bare `import Mathlib` note is about form and is not a remark). Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean`: 8 warnings, all `declaration uses sorry`. The file is unchanged and the change adds no headline theorem, so the one-tactic probe and the `#check` comparison had nothing new to test.
- Files changed outside the folder: none beyond the folders the pull request lists as its own. The description's sentences on §§4.2a, 4.2b and 4.3a agree with the head. Its ordering sentence is the subject of R01.

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups and HodgeTateLatticesAndLubinTateLogarithms (on `main` and at #3027's head). The shared objects and their owners:
- HodgeTate 3.2 (a), the first statement of 3.3 and 3.4 (a) are shared with §§4.2a, 4.2b and 4.3a. The owner should be this roadmap, but HodgeTate's citation of it is only at #3027's head (R01).
- The Cartier dual, its tangent space and `dim G + dim G^D = h` belong to FiniteFlatGroupsAndIntegralPadicHodgeTheory and are cited.
- The crystalline Dieudonné crystal and its Hodge filtration belong to AbelianSchemesAndArithmeticModuli §A4.CR.7.2. §4.3a states Katz's explicit model by quasi-logarithms over `ℤ`-flat bases, a different statement.
- The multivariate formal inverse function theorem belongs to FormalLagrangeInversion §3.2 (R02).
- AnticyclotomicLocalUnits and BordismFormalGroups share nothing with the change.

The other open pull requests that change this folder: #3027 carries the same text and merges after this one, as its description says; #5417 merges cleanly with this one.

Source independence: changed passages only; 9 passages compared with 3 sources (Haz79, KR11, BW16). Nothing is shared beyond formulas, standard names ("the standard formal `O_K`-module of height `n`") and the forced list of Hazewinkel's ingredients (at most 4 consecutive words). The largest share over the whole README is Y95, with 24 of 116 key citations; in the changed passages it is K81 and BW16, 4 each, and K81 was not read. Contents were not compared, since the change adds sections inside Layer 4 and adds, removes or reorders no layer.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler–Rivoal (2011) use it for mirror maps; §4.3a is Katz (1981) and Hopkins–Gross (1994), as used by Boyarchenko–Weinstein (2016); the layers serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on README references and Haz79, KR11, BW16 as read.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3: the sources service refused the README's link as not shown to be an author's page, and there is no other legal copy.
- HG94, Proposition 13.8: not read; checked through BW16, Lemma 2.5, which attributes it to HG94.
- Haz78, I.2, II.10 and §2: a book with no legal copy; checked through Haz79 §2, which sends the reader to sections 2 and 10 of the book.
- Lan80, chapter 14, p.76: not read; the locator agrees with KR11's citation of it.

## Source issues

- **Misprint** in BKO21 at Lemma 5.1 (ii), p.956: the source pairs trace `2sp` with Honda type `p + sT²` and Lubin–Tate parameter `−sp`; it should be type `p − sT²` and parameter `sp`, since its own proof gives `q`-power Frobenius `sp`; affects nothing.

## For the human reviewers

- Licence: the README links K81 to a file under `web.math.princeton.edu/~nmk/` (References, line 2847), apparently Katz's own page; the sources service could not confirm it as an author page, and the text was not read.
- Not tested: K81 has 4 of the locators in the changed passages (as does BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
