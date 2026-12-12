# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `61d121e`. All six changed lines arrive with the merge of `main`: `*Needs:*` citations of ModularCurves in §§2.1, 3.7, 4.4, 5.1, 5.2 and 5.5 now use that roadmap's section numbers in place of its former lettered labels, and each resolves to a section that states what is used. There is no finding; there is one small correction (a page range in §4.4, in text the change does not touch) and no format note. The status of the link to Katz's paper (K81) is still left to the human reviewers.

## C01 — The page range for the use of BKO21, Lemma 5.1 in §4.4 stops one page short

In §4.4 the citation reads "BKO21, Lemma 5.1 and its application, pp.955–957" (line 1551). The lemma is on p.956, and p.957 applies its part (i), on subgroups being defined over `𝔽_(p²)`. The application §4.4 is about, that the formal group of the lift is Lubin–Tate by part (ii), is on p.958 (BKO21 line 709, under the running head of p.958), so a reader who stops at p.957 does not find it. Writing "pp.955–958" would cover it. The sentence is `main`'s and untouched by this pull request; the point is offered, not required.

## Previous findings

- (The previous report raised no finding R01, R02, ….) C01 of the report before it — repaired: the consumer still reads "§4.2b: the Dieudonné–Dwork lemma in several variables with a Frobenius lift on the valuation ring of a nonarchimedean field of characteristic zero and residue characteristic `p`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.4, supersingular comparison (its *Needs:* now cites ModularCurves §§7.1–7.3) | `p = 2`, `y² + y = x³`; `s = 1`; `a_p = 0` over `ℤ_p` | `#E(𝔽₂) = 2 + 0 + 1 = 3`, `a₂ = 0`; `a₄ = 0 − 4 = −4`, `#E(𝔽₄) = 9 = 5 − 4s`, `s = −1`; `s = 1`: `p² + 1 − 2p = (p − 1)²`; H68 Cor. 4: `h = Σ (−p)^(−ν) x^(p^(2ν))`, parameter `−p` | holds; signs agree with H68 | none |
| §3.7, elliptic deformation comparison (*Needs:* now §§7.1–7.5) | supersingular `E₀`, `k` algebraically closed | ModularCurves 7.4: universal ring `W(k)[[T]]`; 7.5 ST-2: same ring for `E₀[p^∞]`; 7.3 PD-5: `E₀[p^∞]` connected of height 2; §3.5 at `h = 2`: `h − 1 = 1` parameter | consistent | none |
| §5.5, elliptic quotient comparison (*Needs:* now §§0.2, 2.2, 7.2, 7.1) | `H = 0`; `H = G[p]`, ordinary and supersingular | `H = 0`: identity both sides; connected part of `E[p]` has rank `p` (ordinary) or `p²` (supersingular), as PD-2 of 7.1 defines the dichotomy | consistent | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | ModularCurves §§0.2, 0.10 | yes: "0.2 Finite locally free group schemes and Cartier duality", "0.10 Quotients by finite locally free subgroups" | yes | 0.2 is the former 0B by that roadmap's table of former labels |
| §2.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.12–R07.1.13 | yes, both headings | yes, as in the previous review | unchanged |
| §3.7 | ModularCurves §§7.1–7.5 | yes: 7.1 (PD-1 to PD-3), 7.2 formal completion, 7.3 (PD-4 to PD-6), 7.4 universal deformation over `W(k)[[T]]`, 7.5 (ST-1, ST-2) | yes: 7.2, 7.4 and ST-1, ST-2 are named in the statement; PD-5 gives connectedness and height 2 | former 7C, 7D, 7E, 7F; the parts of 7F now in Layers 8.3 and 8.6 (ST-3 to ST-5) are not used by §3.7 |
| §3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.13; EllipticCurves Layer 1 | yes | yes (`BarsottiTate.equivFormalLieGroup`; Weierstrass curves) | unchanged |
| §4.4 | ModularCurves §§7.1–7.3 | yes | yes: 7.2 the formal group of a Weierstrass curve and its `p`-series against Frobenius; 7.1 and 7.3 the supersingular dichotomy | former 7C, 7E = 7.2, 7.1 and 7.3 |
| §4.4 | EllipticCurves Layers 1 and 3 | yes | yes (Layer 3 for the characteristic polynomial of Frobenius) | unchanged |
| §5.1 | ModularCurves §§0.2, 0.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20 | yes: "0.3 Finite quotients and torsors"; "R07.1.20 Schematic closure of generic subgroups over a Dedekind base" | yes | former 0B, 0C |
| §5.2 | ModularCurves §0.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20a | yes: "R07.1.20a Quotients of `p`-divisible groups by finite flat subgroups over a complete DVR" | yes | former 0C |
| §5.5 | ModularCurves §§0.2, 2.2, 7.2, 7.1 (PD-2); EllipticCurves Layer 1 | yes: "2.2 Isogenies and quotients"; PD-2 stands in 7.1 | yes: the quotient `E/H` by a finite locally free subgroup, the completion at the zero section, the connected–étale sequence | former 0B, 2B, 7C, 7E |

- Changed passages: 6 README lines, each a `*Needs:*` citation of ModularCurves; against `main` the folder differs only by the pull request's own 232 lines, so all 6 are `main`'s text. Prose of the same sections and two Dependencies lines still use the former lettered labels (7C, 7D, 7F, 2B, 0B, 0C); each resolves through ModularCurves' table of former labels, so nothing is raised.
- Source locators checked against the text (seeded sample, §4.4, the one sampled target in a changed passage): H70, Theorem 9, pp.240–241 (H70 line 1100) and its use of Lemma 4.2 (line 1119): as cited; H68, Corollary 4, p.212 (H68 line 497): as cited; BKO21, Lemma 5.1, p.956 (BKO21 line 573), applications on pp.957 and 958: see C01.
- Cross-roadmap citations resolved: 14 (the table above), in ModularCurves, FiniteFlatGroupsAndIntegralPadicHodgeTheory and EllipticCurves as they are in this head, where ModularCurves' README equals `main`'s.
- Record: against the merge base, 0 layers or items removed, 0 ids retitled, 3 sections added (4.2a, 4.2b, 4.3a), as before; no layer added, removed or reordered since `61d121e`.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean`: 8 warnings, all `declaration uses sorry`; the file did not change since `61d121e`, so the one-tactic probe and the signature comparison had nothing new to test.
- The pull request's text: its sentence on §4.3a (i) ("for one-dimensional formal group laws over complete noetherian local rings") and its account of §§4.2a, 4.2b agree with the head; the changes since `61d121e` are `main`'s and need no mention. No file outside `TauCetiRoadmap/` differs from `main`, and every other changed folder is one the pull request lists as its own.

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups, and HodgeTateLatticesAndLubinTateLogarithms; AnticyclotomicLocalUnits consumes this roadmap's layers by citation and owns none of its objects; the functional-equation lemma, the Dieudonné–Dwork lemma with a Frobenius lift and the quasi-logarithm basis are shared with HodgeTateLatticesAndLubinTateLogarithms, owner this roadmap (§§4.2a, 4.2b, 4.3a), cited there as corollaries; quotients by finite locally free subgroups are owned by ModularCurves §0.10 and cited; the Cartier dual and the Dieudonné equivalence are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory and cited. No id this README cites is dropped by an open pull request, and this pull request drops none; other open pull requests conflict with this one only in other folders.

Source independence: changed passages only; the changed passages are six citations of another roadmap's section numbers, with no prose drawn from or set beside a source, so 0 passages compared with 0 sources (the statement of §4.4 was read beside H70, H68 and BKO21 at its locators for the sample: none shared); largest share Y95, 24 of 114 locators, as in the previous review; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler and Rivoal (2011) use it; §4.3a (ii) is Hopkins and Gross (1994), Proposition 13.8, used by Boyarchenko and Weinstein (2016); Layers 6–8 serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on the README's references and on Haz79, KR11, BW16 as read in the previous review.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3 (untouched; as in the previous review): no legal copy could be read.
- HG94, Proposition 13.8; Haz78, I.2, II.10 and §2; Lan80, chapter 14, p.76 (untouched; as in the previous review): not read, checked through BW16, Haz79 and KR11 respectively.

## Source issues

- **Misprint** in BKO21 at Lemma 5.1 (ii), p.956: the source says that for trace `±2p` the Honda type is `±x² + p` and the Lubin–Tate parameter `∓p`; it should be type `∓x² + p` and parameter `±p`, since its own proof gives Frobenius `= ±p`; affects nothing.

## For the human reviewers

- Licence: the README links K81 to a file under web.math.princeton.edu/~nmk/ (in its References), apparently Katz's own page; the sources service could not confirm it as an author page, and the text was not read.
- Not tested: K81 shares the largest count of locators in the passages this pull request adds (4, with BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
