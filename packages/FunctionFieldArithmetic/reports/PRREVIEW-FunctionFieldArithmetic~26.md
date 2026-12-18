# Review of FunctionFieldArithmetic (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `3102341`. What I checked: the rewritten FunctionFieldArithmeticPartII entry under Downstream consumers, against PartII §§10.14 and 10.17 at this head and against §4.11, the section the entry cites; §4.11's Checks recomputed; its Feng–Yun–Zhang locator read in the source; ClassFieldTheory §7.2, which this pull request rewords and §4.11 rests on; the merge-base layers, the dependency direction and the elaboration of `Suggested.lean`. Accepted: no findings and no small corrections, one format note (not blocking), nothing left for a human to decide. The previous review had no findings; its one format note is the one below, as this head is the head it read.

## N01 — The consumer entry names PartII §10.14 only, while PartII §10.17 also takes the character from §4.11

PartII §10.17 at this head says that FunctionFieldArithmetic §4.11 gives `η_(F′/F)`. The entry (README lines 3692–3694) sends a reader to §10.14 alone. The sentence is true as it stands; "which its §§10.14 and 10.17 take at the function field of a double cover" would name both places.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed consumer entry: PartII §10.14 takes §4.11's `η_{E/F}` at the function field of a double cover | PartII §10.14 (statement and *Needs*), §10.17, PartII's own supplier paragraph; §4.11 last paragraph | §10.14 identifies its η with §4.11's `η_(F′/F)`, *Needs* lists §4.11; §4.11 says §10.14 is its case `E` = function field of the cover | agree | none |
| "a double cover" (ramified allowed) against §4.11's generality | PartII's finite flat cover with reduced branch divisor; §4.11's `E` any separable quadratic extension or `F × F` | §4.11: unramified exactly at places unramified in `E`; PartII §10.14: residue quadratic character on units at branch points, ±1 at split/inert | consistent | none |
| §4.11 Check: constant extension `F ⊗ 𝔽_{q²}` | idele with `ord = 1` at one place of degree 1 and one of degree 2 | degree 1: inert, −1; degree 2: split, +1; product −1; `(−1)^(deg x) = (−1)^3 = −1` | holds | none |
| §4.11 Check: `F(√t)/𝔽_q(t)`, product formula at the principal idele `t` | q = 3, 5, 7 | `N(√t) = −t`, so components at 0 and ∞ are `η(−1) = (−1)^((q−1)/2)`: −1·−1, 1·1, −1·−1; other places unit and unramified: 1 | product 1 for each q | none |
| §4.11: value at `t − c` | q = 5, c = 1, 2, 4 | `t ≡ c`; c = 1, 4 squares: split, +1; c = 2 nonsquare: inert, −1 | as stated | none |
| §4.11 split algebra `E = F × F` | every place | `E_v = F_v × F_v`, norm `(x,y) ↦ xy` onto, `η_v = 1`; ClassFieldTheory §7.2 split case gives 1 | trivial both sides | none |
| §4.11 coefficients of characteristic 2 | `R = 𝔽₂` | `−1 = 1` in `R`, so η would be trivial; §4.11 restricts the Hecke reading to characteristic ≠ 2 | excluded as stated | none |
| §4.11 on ClassFieldTheory §7.2 as reworded by this pull request | §7.2 at head: definition, kernel, split case, reciprocity item | norm character of a quadratic étale algebra over a local field of either characteristic, kernel the norm group, `localArtinMap` nontrivial iff non-norm: what §4.11's route uses | still supplied | none |
| §4.11 locator: Feng–Yun–Zhang §2.1, p. 8 | fyz lines 336, 344, 371–372, 326, 387 | printed page 8; η quadratic character of `F′/F`; χ on `F′` restricting to `η^n`; `F′` a field or `F×F`; characteristic ≠ 2 | supports the sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, FunctionFieldArithmeticPartII entry | FunctionFieldArithmeticPartII §10.14 | yes, at head | yes: takes §4.11's `η_(F′/F)` for the function field of `X′` | a consumer citation; PartII is later in the merge order |
| Downstream consumers, FunctionFieldArithmeticPartII entry | §4.11 of this roadmap | yes | yes: the quadratic character of a quadratic étale `F`-algebra | §4.11's suppliers ClassFieldTheory §7.2 and ArithmeticGaloisDuality §R02.3.2 exist at head |

- Merge-base record: 8 layers at `3102341`, none removed, retitled or added at the head; no heading changed; `Suggested.lean` unchanged.
- Seeded sample: of the 15 sampled targets only §4.11 lies in text the change cites, and it is checked above; the other 14 are in untouched text the change does not affect.
- Source locators checked against the text: 1 (Feng–Yun–Zhang §2.1, printed p. 8).
- Cross-roadmap citations resolved: 5 (PartII §§10.14, 10.17; ClassFieldTheory §§7.2, 11.3; ArithmeticGaloisDuality §R02.3.2). ClassFieldTheory names §4.11 only as a counterpart and consumer, so no cycle.
- Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: 16 warnings, each "declaration uses `sorry`", no other message. No declaration changed, so no signature was compared again.
- Other open pull requests changing this folder: #6714's copy of the folder is identical to this head; #5417 adds one line to `metadata.toml` and merges cleanly here.
- Pull request text: the table row for this folder ("*Downstream consumers*; the credit for the quadratic character in §10.17") matches the change. The downstream-use check belongs to a full review and was not run.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors, ArithmeticGaloisRepresentations; the function-field quadratic character is owned by §4.11 here, the number-field one by ClassFieldTheory §11.3, the local norm character by ClassFieldTheory §7.2; nothing else shared.

Source independence: changed passages only; 2 passages compared (the new consumer entry, §4.11's Feng–Yun–Zhang sentence) with 1 source (fyz §2.1), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §4.11's quadratic character is the η of the Siegel–Eisenstein series and its coefficient formula in Feng, Yun, Zhang (2021), §2.1, and PartII §10.14 uses it for a ramified double cover. Rests on the README's overview and fyz §2.1.

Scope: mainstream mathematics — the change adds no target or source. Headline sources: Yoshida, Ann. Fac. Sci. Toulouse Math. 17 no. 2 (2008), and Morris, Canad. J. Math. 34 no. 1 (1982), both verified from the first page of the cached copies. Rosen, GTM 210, Springer (2002), and Harder, Ann. of Math. 100 (1974), are as the README gives them. Feng–Yun–Zhang arXiv v4 thanks a referee.

## Not verifiable

- Feng–Yun–Zhang's journal venue: the cached arXiv version does not print it.

## Source issues

- **Misprint** in fyz at Remark 2.1, p. 8: the source says "then" twice in a row in the sentence on the trivial and the constant double covers; it should be written once; affects nothing.

## For the human reviewers

- none
