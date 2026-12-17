# Review of FunctionFieldArithmetic (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `3102341`. What I checked: the rewritten FunctionFieldArithmeticPartII entry under Downstream consumers, against PartII §10.14 and §10.17 at this head and against §4.11, the section it cites. I recomputed §4.11's quadratic-character Checks and the PartII §10.14 sign Checks against §4.11's split/inert rule, read the Feng–Yun–Zhang locator of §4.11 in the source, and also checked the merge-base layers, the dependency direction, the elaboration of `Suggested.lean`, and the copy of this folder in the other open pull request that changes it. Accepted: there are no findings and no small corrections, only one format note (non-blocking), and nothing is left for a human to decide.

## N01 — The new consumer entry names only PartII §10.14, but PartII §10.17 also takes the character from §4.11

After this pull request, PartII §10.17 says that FunctionFieldArithmetic §4.11 supplies `η_(F′/F)`. The entry at lines 3692–3694 points readers only to §10.14. "which its §§10.14 and 10.17 take at the function field of a double cover" would list both places.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed consumer entry: PartII §10.14 takes §4.11's `η_{E/F}` at the function field of a double cover | PartII §10.14 and §10.17 at head; §4.11 final paragraph | §10.14 identifies its η with §4.11's `η_(F′/F)` for the function field of `X′`, and its *Needs* lists §4.11; §4.11 says the same | agrees on both sides | none |
| "a double cover" (not étale) against §4.11's generality | PartII's ramified cover `s²=t` over `𝔽₃`, branch `{0,∞}` | §4.11 allows any separable quadratic `E`; at 0 the residue −1 gives −1 and residue 1 gives +1, so ramified there, matching "unramified exactly at unramified places" | consistent | none |
| §4.11 Check: constant extension `E=F⊗𝔽_{q²}` | `deg v = 1, 2`; idele with `ord = 1` at a degree-1 place and at a degree-2 place | `deg v=1`: field, η(ϖ)=−1; `deg v=2`: split, +1; product −1 = `(−1)^(deg x) = (−1)^3` | holds | none |
| §4.11 Check: `F(√t)/𝔽_q(t)`, triviality on the principal idele `t` | q = 3, 5 | `−t = N(√t)` at 0 and ∞, so `η_0(t)=η_∞(t)=η(−1)`: q=3: (−1)(−1)=1; q=5: (1)(1)=1; other places are units, unramified: 1 | product 1 both q | none |
| PartII §10.14 sign Checks against §4.11's split/inert rule | `s²=t` over `𝔽₃` at t=1, t=−1, `t²−t−1`, `t²+1` | 1 is a square: +1; 2 is not a square: −1; `N(t)=−1`, not a square in `𝔽₃`, so t is not a square in `𝔽₉`: −1; `N(t)=1`: +1 | agree | none |
| §4.11 degenerate algebra `E = F × F` | split at every v | `E_v = F_v×F_v`, norm onto, `η_v = 1` everywhere; ClassFieldTheory §7.2 split case also gives 1 | trivial on both | none |
| §4.11 coefficient ring in characteristic 2 | `R = 𝔽₂` discrete | `{±1}` collapses to 1, so η would read as trivial; §4.11 limits the Hecke reading to `char R ≠ 2` | excluded as stated | none |
| §4.11 locator: Feng–Yun–Zhang §2.1, p. 8 | fyz lines 336, 344–375; §1.3 lines 308–326 | printed page 8; η the quadratic character of `F′/F`; Hecke χ of `F′` restricting to `η^n`; q odd, `F′` a field or `F×F` | supports the sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, FunctionFieldArithmeticPartII entry | FunctionFieldArithmeticPartII §10.14 | yes, on main and at head | yes: identifies its η with §4.11's `η_(F′/F)` for the function field of `X′` | consumer citation; PartII is at position 432 in the merge order, after this roadmap at 400 |
| Downstream consumers, FunctionFieldArithmeticPartII entry | §4.11 (this roadmap) | yes | yes: the quadratic character of a quadratic étale `F`-algebra, field case included | §4.11 cites ClassFieldTheory §7.2 and ArithmeticGaloisDuality §R02.3.2, both present at head |

- Merge-base record: the README at `3102341` has 8 layers, and the head removes or retitles 0 of them. Headings changed: 0. `Suggested.lean` declarations changed: 0 (the file is unchanged).
- Seeded sample: only §4.11 falls in text the change cites, and I checked it (table above). The other 14 sampled targets are in untouched passages that the change does not affect, and I did not re-check them.
- Source locators checked against the text: 1 (Feng–Yun–Zhang §2.1, p. 8).
- Library declarations opened at the pin: `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv` (TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean) and `TauCeti.ClassFieldTheory.characterConductorExp` (TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean, on `Kˣ →ₜ* ℂˣ`, matching "for R = ℂ").
- Cross-roadmap citations resolved: 5 (PartII §§10.14 and 10.17; ClassFieldTheory §§7.2 and 11.3; ArithmeticGaloisDuality §R02.3.2). ClassFieldTheory's mention of §4.11 is a consumer note, so there is no cycle.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 warnings, every one "declaration uses `sorry`", and no other message.
- Other open pull requests that change this roadmap: #6714's copy of this README is identical to this head, and both #6714 and #5417 merge cleanly with this one. The downstream-use check belongs to a full review and was not run.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors and GlobalFields (main; the open lists name AlgebraicCurves and AutomorphicLFunctionsAndLocalFactors). The function-field quadratic character is owned by §4.11 here. AutomorphicLFunctionsAndLocalFactors only uses a quadratic idele-class character, and ClassFieldTheory §11.3 owns the number-field one. Nothing else is shared.

Source independence: changed passages only. I compared 2 passages (the new consumer entry and §4.11's Feng–Yun–Zhang sentence) with 1 source (fyz §2.1) and found no shared wording. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §4.11's quadratic character is the character `η` in the Euler product `L_n(s)` of the Feng–Yun–Zhang coefficient formula (Feng, Yun, Zhang 2021, §2.1), the roadmap's fourth headline. PartII §10.14 uses it for the Yun–Zhang (2019) ramified double cover, Appendix A. This rests on the README's overview and on fyz §2.1.

Scope: mainstream mathematics — the change adds no target or source. Headline sources: Yoshida, Ann. Fac. Sci. Toulouse Math. 17 no. 2 (2008), and Morris, Canad. J. Math. 34 no. 1 (1982), both verified from the first page of the cached copies. Rosen, GTM 210, Springer (2002), and Harder, Ann. of Math. 100 (1974), are as the README gives them. Feng–Yun–Zhang arXiv v4 thanks a referee.

## Not verifiable

- Feng–Yun–Zhang's journal venue: the cached arXiv v4 does not print it, and I did not look for the publisher's page.

## Source issues

- **Misprint** in fyz at Remark 2.1, p. 8: the source writes the word "then" twice in a row in the sentence on the trivial and the constant double covers; it should be written once; affects nothing.

## For the human reviewers

- none
