# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 84 lines changed since `dd70a50`. All of them arrive with the merge of `main` into the branch: three citations of ModularCurves §0.10 beside §0B, two Tau Ceti file paths that moved (`Hom/Basic.lean`, `Teichmuller/Basic.lean`), the matching import in `Suggested.lean`, and the generated `STATUS.md` and `PROGRESS.md`; the pull request's own change to the folder (§§4.2a, 4.2b, 4.3a, 232 lines against `main`) is as the previous review read it. Each changed passage resolves and is correct; there is no finding, no small correction and no format note. The previous small correction, which lay in the consumer's README, is repaired there. The status of the link to Katz's paper (K81) is still left to the human reviewers.

## Deferred findings

- D01 — resolved: HodgeTateLatticesAndLubinTateLogarithms now carries `*Corollary of:* … §4.2b` on its 3.3 and describes §4.2b with a Frobenius lift over any nonarchimedean field in its overview, Dependencies and supplier contract.

## Previous findings

- C01 — not repaired: deferred (D01); at this head the consumer reads "§4.2b: the Dieudonné–Dwork lemma in several variables with a Frobenius lift on the valuation ring of a nonarchimedean field of characteristic zero and residue characteristic `p`", so D01 is resolved.

(The previous report raised no finding R01, R02, …; its only remark was C01.)

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.1, exact sequence of torsion levels (its *Needs:* now cites ModularCurves §§0B, 0.10) | `Ĝ_m` over `ℤ_p`, `m = n = 1`; general `h, m, n`; `m = 0` | ranks `q^(hm)·q^(hn) = q^(h(m+n))`; `μ_p → μ_(p²) → μ_p`: `p·p = p²`, `A_1 → A_2`, `T ↦ T^p`, free of rank `p`; `m = 0`: `1·q^(hn)` | holds | none |
| §2.1 against ModularCurves §0.10 Check | `𝔾_m/μ_p` over `𝔽_p` | §0.10: `t ↦ t^p`, degree `p`, kernel `μ_p`; §2.1 at `h = 1`, `q = p`: `[p]` of degree `p`, kernel `G[p]` of rank `p` | consistent | none |

The rows of the previous review, of `dd70a50`, for the untouched statements (§§4.2, 4.2a, 4.2b, 4.3a) stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 *Needs:* | ModularCurves §0B | yes, on `main`: the table of former labels maps Layer 0B to §0.2 "Finite locally free group schemes and Cartier duality" | yes: finite locally free commutative group schemes, kernels, exactness of Cartier duality on fppf-exact sequences | — |
| §2.1 *Needs:* | ModularCurves §0.10 | yes, on `main`: "0.10 Quotients by finite locally free subgroups" | yes: the fppf quotient by a closed finite locally free subgroup and exactness of the resulting sequence of fppf sheaves | every closed subgroup when `G` is commutative, which covers `G[π^m] ⊂ G[π^(m+n)]` |
| §2.1 *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.12–R07.1.13 | yes, on `main`: "R07.1.12 Commutative formal Lie groups, their dimension and `p`-divisibility" and "R07.1.13 Connected `p`-divisible groups are `p`-divisible formal Lie groups" | yes: R07.1.12 defines the formal Lie group `Spf Λ⟦X⟧` over a complete noetherian local `Λ`, in dimension one Mathlib's commutative `FormalGroup`; R07.1.13 proves `BarsottiTate.equivFormalLieGroup`, height-preserving, for residue characteristic `p > 0` | §2.1's `R` is complete noetherian local with residue characteristic `p`, so both hypotheses are met; height `h[K:ℚ_p]`: rank of `[p] = [π^e]` is `q^(he) = p^(h[K:ℚ_p])` |
| Layer 2 Dependencies | ModularCurves §§0B, 0.10 | as above | yes | same use |
| Scope and ownership; supplier contracts | ModularCurves §§0B, 0C, 0.10, 2B, 7C–7F | 0.10 as above; the others unchanged since the previous review | yes: the contract's words for §0.10 ("fppf quotients by closed finite locally free subgroups and their exact sequences") match its statement | ModularCurves names this use of 0.10 "by the number" among its consumers' conventions |

- Changed passages: 7 README lines (3 citations of ModularCurves §0.10, 1 contract sentence for it, 2 file paths, 1 Dependencies line), 1 import line, 2 generated files; the README and `Suggested.lean` at this head differ from `main` only by the pull request's own 232 lines, so every one of the 84 lines is `main`'s text.
- Library declarations opened at the pin: `TauCeti.FormalGroupHom`, `.id`, `.comp`, `.map`, `TauCeti.FormalGroupIso`, `.map`, `.IsStrict` in `TauCeti/RingTheory/FormalGroup/Hom/Basic.lean`; `TauCeti.teichmuller` in `TauCeti/RingTheory/Henselian/Teichmuller/Basic.lean`. Both files exist at the pin; the old paths do not.
- Cross-roadmap citations resolved: ModularCurves §0B (§0.2) and §0.10 on `main`; HodgeTateLatticesAndLubinTateLogarithms 3.3, overview, Layer 3 Dependencies and supplier contract for §4.2b at this head.
- Seeded sample: none of its targets (0.1, 2.2, 2.4, 2.5, 3.3, 4.3a, 5.1, 6.1, 6.4, 7.2, 7.3, 7.4, 8.1, 8.4, 8.5) lies in a changed passage; §4.3a stands as verified in the previous review.
- Record: against the merge base, 0 layers or items removed, 0 ids retitled, 3 sections added (4.2a, 4.2b, 4.3a), as before; no layer added, removed or reordered since `dd70a50`.
- Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean` with the new import: 8 warnings, all `declaration uses sorry`; no declaration changed, so the one-tactic probe and the signature comparison had nothing new to test.
- The pull request's text: its sentences on §§4.2a, 4.2b and 4.3a (i) agree with the head; the changes since `dd70a50` are `main`'s and need no mention; no file outside `TauCetiRoadmap/` differs from `main`.

Overlap check: read HodgeTateLatticesAndLubinTateLogarithms, AnticyclotomicLocalUnits, and, as in the previous review, FiniteFlatGroupsAndIntegralPadicHodgeTheory and BordismFormalGroups; AnticyclotomicLocalUnits consumes this roadmap's layers by citation and owns none of its objects; the functional-equation lemma, the Dieudonné–Dwork lemma with a Frobenius lift and the quasi-logarithm basis are shared with HodgeTateLatticesAndLubinTateLogarithms §§3.2–3.4, owner this roadmap (§§4.2a, 4.2b, 4.3a), cited there as corollaries; fppf quotients by finite locally free subgroups are owned by ModularCurves §0.10 and cited; the Cartier dual and the Dieudonné equivalence are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory and cited. Other open pull requests conflict with this one only in other folders.

Source independence: changed passages only; the changed passages are citations of another roadmap, library file paths and generated status text, with no prose drawn from or set beside a source, so 0 passages compared with 0 sources; largest share Y95, 24 of 114 locators, as in the previous review; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler and Rivoal (2011) use it; §4.3a (ii) is Hopkins and Gross (1994), Proposition 13.8, used by Boyarchenko and Weinstein (2016); Layers 6–8 serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on the README's references and on Haz79, KR11, BW16 as read in the previous review.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3 (untouched; as in the previous review): no legal copy could be read.
- HG94, Proposition 13.8; Haz78, I.2, II.10 and §2; Lan80, chapter 14, p.76 (untouched; as in the previous review): not read, checked through BW16, Haz79 and KR11 respectively.

## Source issues

- none

## For the human reviewers

- Licence: the README links K81 to a file under web.math.princeton.edu/~nmk/ (in its References), apparently Katz's own page; the sources service could not confirm it as an author page, and the text was not read.
- Not tested: K81 shares the largest count of locators in the passages this pull request adds (4, with BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
