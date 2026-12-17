# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #6704 at 098b1a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 251 changed lines since `2eed295`. The three new sections (§4.2a, §4.2b, §4.3a) and the lines that mention them were checked again, with the two repairs made since the previous review: §4.2a now cites FormalLagrangeInversion §3.2 for the formal inverse function theorem instead of setting it as a target, and §4.2b names Mathlib's `PowerSeries.log` with its two inverse identities. Both repairs are correct, the statements and Checks hold when computed, and no finding remains; the earlier finding on double ownership with HodgeTateLatticesAndLubinTateLogarithms is deferred, since only that folder can settle it. Accepted, with one small correction (the description does not mention the new supplier) and no format note; the status of the link to Katz's paper (K81) is left to the human reviewers.

## Deferred findings

- D01 — stands

## C01 — The description says this folder's text is carried unchanged from #3027 and does not name its new supplier, FormalLagrangeInversion

A reader of the description cannot tell that this roadmap gains a supplier, nor that its text now differs from the copy in #3027, which they would need to know when #3027 is rebased onto this part. The description says "The text is carried unchanged from #3027, except in nine roadmaps", and LubinTateFormalModulesAndQuasiCanonicalLifts is not among the nine listed. At this head §4.2a cites FormalLagrangeInversion §3.2 (statement, *Needs* line, Layer 4 Dependencies, the list of what is taken from other owners, and a new `### From TauCetiRoadmap.FormalLagrangeInversion` entry), and §4.2b, the Dependencies and the Mathlib contract name `PowerSeries.log`, `PowerSeries.subst_exp_log` and `PowerSeries.subst_log_exp_sub_one`; the README of this folder at #3027's head has neither (no occurrence of "FormalLagrangeInversion").

Text that would be right: "except in ten roadmaps", with the added sentence "In LubinTateFormalModulesAndQuasiCanonicalLifts, §4.2a cites FormalLagrangeInversion §3.2 for the formal inverse function theorem in several variables, which becomes a supplier of this roadmap, instead of setting it as a target, and §4.2b names Mathlib's `PowerSeries.log` with its two inverse identities."

## Questions for the author

- Does K81, (5.3.1)–(5.3.2), identify the quotient of the quasi-logarithm module by the multiples of `ℓ_F` with the tangent space of the Cartier dual, as §4.3a (i) says, or with `Ext(G, Ĝ_a)`, so that the identification with `Lie(G^D)` needs a second locator? The statement is the standard Hodge filtration and agrees with the height-one Check; no legal copy of K81 could be read.

## Verified sound

Previous findings (the review at `8118a5d`):

- R01 — not repaired: deferred (D01).
- R02 — repaired. §4.2a now reads "has a unique two-sided substitution inverse over that ring (FormalLagrangeInversion §3.2, the formal inverse function theorem; for `m = 1` it is Mathlib's `PowerSeries.substInv`)"; the citation is also in the *Needs* line, the Layer 4 Dependencies, the list of what other owners supply and a new supplier-contract entry. "prove this first" is gone.
- C01 — repaired. §4.2b's *Needs* names `PowerSeries.log`, `PowerSeries.subst_exp_log` and `PowerSeries.subst_log_exp_sub_one`; so do the Dependencies (`PowerSeries.log`) and the Mathlib contract.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.2a hypotheses and (i)–(iv) (seeded sample) | Haz79 (2.1)–(2.8) | Haz79 lines 51–60: `p ∈ 𝔞`, `σ(b) ≡ b^q`, `σ^r(s_i(j,k))𝔞 ⊂ B`; lines 64–96: (2.5) law, (2.6), (2.7), (2.8), proof in [7] §§2, 10 | agree with README | none |
| §4.2a substitution inverse (repair of R02) | FormalLagrangeInversion §3.2 on `main`; `m = 1`, `X + X²/p` over `ℚ` | §3.2: two-sided inverse exists, unique, iff Jacobian at `0` a unit, any commutative ring; `b_1` unit of `S` is a unit of `Q` | the "if" direction covers the use | none |
| §4.2a first Check | `τ = σ²`, `q = p²`, `s_1 = p⁻¹`; `p = 2, 3, 5` | `D(ℓ₁)` to degree `p⁴`: only nonzero coefficient `1` at `X` | holds | none |
| §4.2a third Check | `X + X²/p`, `p = 2, 3, 5` | `D(g)` at `X²`: `1/2, 1/3, 1/5` (no subtraction since `p² > 2`) | holds | none |
| §4.2b, `D(log(1+X))` | `p = 2, 3, 5`, degree ≤ 40 | min `v_p` of coefficients `0`; at `X^(pm)`, `m = 1…4`: `p = 2`: `−1, 0, −1/3, 0`; `p = 3, 5`: `0, 0, 0, 0` | holds as stated | none |
| §4.2b equivalence of forms | `p^k/k!`, `p^k/k`, `1 ≤ k < 60`, `p = 2, 3, 5` | minimum `v_p = 1` for both | holds | none |
| §4.2b Checks 1–2 | `ϑ = X_1`; Artin–Hasse, `p = 2, 3, 5` | `v_p(1/p!) = −1`; `ϑ(X^p) − pϑ = −pX` exactly (`−2X, −3X, −5X`) | holds | none |
| §4.2b Check 3 | `p = 2`, `ζ` of order 3 in `𝔽₄` | `ζ − ζ² = ζ + ζ + 1 = 1 ≠ 0`; with `σ`: `ζ^p − ζ^p = 0` | holds | none |
| §4.2b locator and *Needs* (repair of C01) | Haz79 §3; Mathlib at the pin | Haz79 lines 107–113, page headed 75: one variable, completed unramified ring, Frobenius, (2.6)+(2.7); `log`, `subst_exp_log : (exp A).subst (log A) = 1 + X`, `subst_log_exp_sub_one : (log A).subst (exp A − 1) = X` | as cited; names exist | none |
| §4.3a (ii) type | `(p, s) = (2, 1), (2, −1), (3, −1)`, `n = 2` | `π·log_H − log_H(X^(q^n))`: `2X, −2X, −3X`, i.e. `πX` | holds | none |
| §4.3a (i), height-one Check | `X + Y + XY` over `ℤ_p` | rank `h − 1 = 0`; `log(1+X^p)/p − log(1+X) = −D(log(1+X))`, integral (row above) | consistent; K81 unread | question |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2a | FormalLagrangeInversion §3.2 | yes, on `main` (`existsUnique_subst_inverse_iff`) | yes: existence and uniqueness of the two-sided inverse iff the Jacobian at `0` is invertible, over any commutative ring | FormalLagrangeInversion cites nothing of this roadmap |
| §4.2a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.12 | yes, on `main` | yes: commutative formal Lie groups, dimension, `p`-divisibility | names the law of (i) only |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.7 | yes | yes: Cartier dual of a `p`-divisible group | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.12 | yes | yes: `p`-divisibility and height | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.13 | yes | yes: connected `p`-divisible groups are `p`-divisible formal Lie groups | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.14 | yes | yes: the dimension of a `p`-divisible group | |
| §4.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.15 | yes | yes: `dim G + dim G^D` is the height | gives rank `h − 1` |
| §4.3a | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes, on `main` | yes: completed maximal unramified base change | |
| §4.4 | EllipticCurves Layers 1 and 3 | yes, on `main` | yes: Layer 1 gives the elliptic formal group (§1.10) and the degree form with `deg(1 − π_q) = #E(𝔽_q)`; Layer 3 gives the Frobenius trace and `π_q² − [a_q]π_q + [q] = 0` | at `a_q = 2sp`, `q = p²` the relation is `(π_q − [sp])² = 0`; the Needs line is unchanged by this pull request |
| §4.4 | ModularCurves §§7.1–7.3 | yes, on `main` | yes: §7.1 the `p`-divisible group and Frobenius, §7.2 the formal completion at the zero section with its parameter, §7.3 supersingular curves (PD-4, PD-5: height two) | the Dependencies line writes §§7C, 7E, which the supplier's table of former labels maps to §§7.2 and 7.1, 7.3 |

- Source locators checked against the text: Haz79 §2 (2.1)–(2.8) and §3, p.75 (Haz79 lines 51–113), reread at this head; the locators of KR11, BW16 and BKO21 in the changed passages are unchanged since the previous review, which read them. The other targets of the seeded sample lie in untouched, unaffected text.
- Library declarations opened at the pin: Mathlib `PowerSeries.log`, `PowerSeries.subst_exp_log`, `PowerSeries.subst_log_exp_sub_one` (`Mathlib/RingTheory/PowerSeries/Log.lean`).
- Cross-roadmap citations resolved: 10 (the table above), on `main`; FormalLagrangeInversion's `Suggested.lean` statement of §3.2 read.
- Record: the README at the merge base against the head: 0 layers or items removed, 0 ids retitled; 3 sections (4.2a, 4.2b, 4.3a) and one supplier-contract heading added; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 40 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean`: 8 warnings, all `declaration uses sorry`. The file is unchanged and the change adds no headline theorem, so the one-tactic probe and the `#check` comparison had nothing new to test.
- Files changed outside the folder: none beyond the folders the pull request lists as its own; HodgeTateLatticesAndLubinTateLogarithms is untouched (D01).
- The description's sentences on §§4.2a, 4.2b and 4.3a agree with the head; C01 is the one omission.

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups, HodgeTateLatticesAndLubinTateLogarithms and FormalLagrangeInversion. The formal inverse function theorem in several variables: owner FormalLagrangeInversion §3.2, now cited. The Cartier dual, its tangent space and `dim G + dim G^D = h`: owner FiniteFlatGroupsAndIntegralPadicHodgeTheory, cited. HodgeTate 3.2 (a), 3.3 and 3.4 (a) against §§4.2a, 4.2b, 4.3a: D01. AnticyclotomicLocalUnits and BordismFormalGroups share nothing with the change. Two pull requests add §§4.2a and 4.2b to this roadmap (#3027 and this one, the same text): the second to merge renumbers its addition and its citations, or, as the description says, drops these files once `main` is merged into it.

Source independence: changed passages only; the two passages changed since the previous review cite no source and were compared with FormalLagrangeInversion §3.2 (a citation, own wording); §4.2a reread beside Haz79 §2: nothing shared beyond formulas and the forced list of ingredients; the previous review compared 9 passages with 3 sources (Haz79, KR11, BW16), none shared. Largest share over the whole README: Y95, 24 of 116 key citations; contents not compared, since the change adds, removes or reorders no layer. K81 was not read.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler–Rivoal (2011) use it; §4.3a is Katz (1981) and Hopkins–Gross (1994), as used by Boyarchenko–Weinstein (2016); the layers serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on the README's references and Haz79 as read.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3: no legal copy could be read (the README's link was not confirmed as an author's page).
- HG94, Proposition 13.8: not read; BW16, Lemma 2.5 attributes the statement to it.
- Haz78, I.2, II.10 and §2: a book with no legal copy; Haz79 §2 sends the reader to sections 2 and 10 of the book.
- Lan80, chapter 14, p.76: not read; the locator agrees with KR11's citation of it.

## Source issues

- **Misprint** in BKO21 at Lemma 5.1 (ii), p.956: the source pairs trace `2sp` with Honda type `p + sT²` and Lubin–Tate parameter `−sp`; it should be type `p − sT²` and parameter `sp`, since its own proof gives `q`-power Frobenius `sp`; affects nothing.

## For the human reviewers

- Licence: the README links K81 to a file under `web.math.princeton.edu/~nmk/` (References), apparently Katz's own page; this could not be confirmed as an author page, and the text was not read.
- Not tested: K81 has 4 of the locators in the changed passages (as does BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
