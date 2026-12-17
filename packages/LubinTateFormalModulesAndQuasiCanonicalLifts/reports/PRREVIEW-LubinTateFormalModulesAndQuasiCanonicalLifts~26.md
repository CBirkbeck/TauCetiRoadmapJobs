# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #6704 at cdbdb5a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `098b1a9`, so this round read the pull request's title and description against the head. They now describe this folder's change correctly: the three new sections (§§4.2a, 4.2b, 4.3a), the new supplier FormalLagrangeInversion, Mathlib's `PowerSeries.log` in §4.2b, and the difference from the copy in #3027; the small correction of the previous review is repaired. No finding, no small correction and no format note; the earlier finding on double ownership with HodgeTateLatticesAndLubinTateLogarithms stays deferred, since only that folder can settle it, and the status of the link to Katz's paper (K81) is left to the human reviewers.

## Deferred findings

- D01 — stands

## Questions for the author

- Does K81, (5.3.1)–(5.3.2), identify the quotient of the quasi-logarithm module by the multiples of `ℓ_F` with the tangent space of the Cartier dual, as §4.3a (i) says, or with `Ext(G, Ĝ_a)`, so that the identification with `Lie(G^D)` needs a second locator? The statement is the standard Hodge filtration and agrees with the height-one Check; no legal copy of K81 could be read.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: the description now reads "except in thirteen roadmaps" and says "In LubinTateFormalModulesAndQuasiCanonicalLifts, §4.2a cites FormalLagrangeInversion §3.2 … so that FormalLagrangeInversion becomes a supplier of this roadmap, and §4.2b names Mathlib's `PowerSeries.log`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.2b route, `D(log(1+X))` (cited by the description: "§4.2b is derived from §4.2a") | coefficient at `X^(pm)`, `p = 2, 3`, `m = 1…4` | `((−1)^(pm+1) − (−1)^(m+1))/(pm)`: `p = 3`: `0, 0, 0, 0`; `p = 2`: `−1, 0, −1/3, 0`; at `X^n`, `p ∤ n`: `±1/n ∈ ℤ_(p)` | README's values (`0` for odd `p`; `0`, `−1/m` for `p = 2`) hold | none |
| §4.2a substitution inverse (description: "cites FormalLagrangeInversion §3.2") | FormalLagrangeInversion §3.2 on `main` (55977ff) | §3.2: two-sided inverse exists and is unique iff `J(g)(0)` invertible, any commutative ring; README uses the "if" direction with `b_1` invertible over `S ⊂ Q` | covers the use | none |
| Title: "19 sections in twelve roadmaps" | count from the description's list | 5 + 3 + 2 + 9 × 1 = 19 sections; 3 + 9 = 12 roadmaps; 3 more with citations only; 15 folders = the 15 the pull request changes | agrees | none |
| Description: "except in thirteen roadmaps" | names listed after the sentence | 13 named, this roadmap among them | agrees | none |
| Description: "§4.3a (i) is stated for one-dimensional laws over complete noetherian local rings" | README §4.3a (i) | "complete noetherian local ring", one-variable law `F`; source generality (any dimension `d`, rank `h − d`) recorded in the locator | agrees | none |

The rows for the untouched statements stand as in the previous review, of `098b1a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2a | FormalLagrangeInversion §3.2 | yes, on `main` | yes: existence and uniqueness of the two-sided inverse iff the Jacobian at `0` is invertible, over any commutative ring | no section changed this round; row kept for the citation the description names |

- The pull request's text against the head: 7 sentences about this folder checked (the three sections and their sources; §4.3a (i) generality; §4.2b derived from §4.2a; the FormalLagrangeInversion and `PowerSeries.log` sentence; Layer 4 Dependencies, supplier contracts and the list of what other owners supply name them, README lines for each found; folder also changed by #3027 and #5417); all agree. Headings added 4, removed 0; Lean declarations unchanged: nothing left unstated.
- Library declarations opened at the pin: Mathlib `PowerSeries.log`, `PowerSeries.subst_exp_log`, `PowerSeries.subst_log_exp_sub_one` (`Mathlib/RingTheory/PowerSeries/Log.lean`).
- Cross-roadmap citations resolved: 1 this round (FormalLagrangeInversion §3.2 on `main`); the tools report no citation found nowhere and no cited id dropped by an open pull request.
- Folder diff since `098b1a9`: 0 lines; no seeded-sample target falls in a changed passage.
- Dependency check: `depcheck: 39 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean`: 8 warnings, all `declaration uses sorry`.
- Files changed outside the folder: only the folders the pull request lists as its own; HodgeTateLatticesAndLubinTateLogarithms is untouched (D01).

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups, HodgeTateLatticesAndLubinTateLogarithms and FormalLagrangeInversion (scopes as in the previous review; nothing in them bears on an unchanged folder). The formal inverse function theorem in several variables: owner FormalLagrangeInversion §3.2, cited. The Cartier dual and `dim G + dim G^D = h`: owner FiniteFlatGroupsAndIntegralPadicHodgeTheory, cited. HodgeTate 3.2–3.4 against §§4.2a, 4.2b, 4.3a: D01. Two pull requests add §§4.2a and 4.2b to this roadmap (#3027 and this one, the same text): the second to merge renumbers its addition and its citations, or, as the description says, #3027 drops these files once `main` is merged into it.

Source independence: changed passages only; no passage changed since `098b1a9`, so 0 passages compared this round; the previous reviews compared 9 passages with 3 sources (Haz79, KR11, BW16), none shared. Largest share over the whole README: Y95, 24 of 116 key citations; contents not compared, since the change adds, removes or reorders no layer. K81 was not read.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler–Rivoal (2011) use it; §4.3a is Katz (1981) and Hopkins–Gross (1994), as used by Boyarchenko–Weinstein (2016); the layers serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on the README's references and Haz79 as read.

Scope: mainstream mathematics — Lubin–Tate, Bull. SMF 94 (1966); Honda, J. Math. Soc. Japan 22 (1970); Gross, Invent. Math. 84 (1986); Yu, Compositio Math. 96 (1995); Burungale–Kobayashi–Ota, Ann. of Math. 194 (2021); venues read from the title pages of the cached copies; no source by the pull request's author.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3: no legal copy could be read (the README's link was not confirmed as an author's page).
- HG94, Proposition 13.8: not read; BW16, Lemma 2.5 attributes the statement to it.
- Haz78, I.2, II.10 and §2: a book with no legal copy; Haz79 §2 sends the reader to sections 2 and 10 of the book.
- Lan80, chapter 14, p.76: not read; the locator agrees with KR11's citation of it.

## Source issues

- **Misprint** in BKO21 at Lemma 5.1 (ii), p.956: the source pairs trace `2sp` with Honda type `p + sT²` and Lubin–Tate parameter `−sp`; it should be type `p − sT²` and parameter `sp`, since its own proof gives `q`-power Frobenius `sp`; affects nothing.

## For the human reviewers

- Licence: the README links K81 to a file under `web.math.princeton.edu/~nmk/` (References), apparently Katz's own page; this could not be confirmed as an author page, and the text was not read.
- Not tested: K81 has 4 of the locators in §4.3a (as does BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
