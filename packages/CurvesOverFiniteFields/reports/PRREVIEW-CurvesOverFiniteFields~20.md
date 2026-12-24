# Review of CurvesOverFiniteFields (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review: since `7bbc75a`, whose review accepted the folder with no remark, the folder changed by one line, `core = true` in `metadata.toml`, which is `main`'s line brought in by a merge and is right for a number-theory roadmap. The pull request's own change to the folder is still the six citations of EllipticCurves §§3.2, 3.3 and 3.5, which were opened again at this head and state what is used. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review (of `7bbc75a`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

Supplier citations of the folder's change against `main` (the diff since `7bbc75a` touches no section; these are the five README lines and one docstring the pull request changes, with the cited sections read again at this head, where the README of EllipticCurves is unchanged since `7bbc75a`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, the `g = 1` item: supersingular is `p ∣ a` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | — |
| 2.4 *Needs:*: the trace recursion | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `t 0 = 2`, `t 1 = a_q`, `t_{n+2} = a_q·t_{n+1} − q·t_n` | — |
| 4.1 and the docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` | EllipticCurves §3.3 | yes | yes, as the first row | docstring only; the statement is unchanged |
| 4.2: the zeta function of a Weierstrass curve | EllipticCurves §3.5 | yes | yes: the zeta function of `E/𝔽_q` and its trace sequence | — |
| LMFDB table, row `ec` `a_p` | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − #E(F)` | — |

Adversarial table (the diff since `7bbc75a` changes no statement; the row is a statement the pull request's changed text cites, on instances not used before):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.1's `a = q + 1 − N_1` with EllipticCurves §3.2, §3.3's `p ∣ a`, and 2.4's counts through §3.5's recursion | `y² = x³ + x` over `𝔽₅` and over `𝔽₃` | `𝔽₅`: `N₁ = 4`, `a = 2`, `5 ∤ 2` (ordinary); `t₂ = 4 − 10 = −6`, roots `1 ± 2i` give `−6`; `N₂ = 32`, `4 ∣ 32`. `𝔽₃`: `N₁ = 4`, `a = 0`, `3 ∣ 0` | recursion and root formula agree; `p ∣ a` and `a = 0 ∨ 2v_p(a) ≥ r` agree at `r = 1` | none |

The rows for untouched statements stand as in the previous review, of `7bbc75a`.

- Folder against `7bbc75a`: 1 changed line (`core = true` in `metadata.toml`), identical to the file on `main`; the topic is `math.NT` and the roadmap builds arithmetic of curves over finite fields, a core area. Against the merge base (`b25317f`): 12 lines (five citations in the README, one docstring), the same 4 layers, no heading and no Lean declaration removed or restated.
- Pull request text: the title and description were read against this head. For this folder the sentence "In the other changed READMEs only citations change, or names and numbers that belong to one" holds: the six changed lines are citations that name one section each; the layer citations of EllipticCurves that remain (the *Needs:* line of 4.1, Layer 4's Dependencies, the supplier contract) each use several sections, so "the rest stay layer citations" holds. "EllipticCurves: 3 → 6" agrees with §§3.1–3.6 at this head. Outside `TauCetiRoadmap/` the pull request changes only its fingerprint-change record.
- Cross-roadmap citations resolved: the six changed ones (EllipticCurves §3.2 once, §3.3 three times, §3.5 twice), each opened at this head; FunctionFieldArithmetic, whose README `main` changed since `7bbc75a`, still has §§5.1, 5.3 and 5.4 under their titles.
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 106 roadmaps, 497 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file and the pins are unchanged since `7bbc75a`, so the elaborated signatures are those already compared with the README.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none. The ids two pull requests both add (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are in other folders; this roadmap cites neither ReductiveGroups nor those sections (its citations of SchemeAndStackFoundations are of Layers 2 and 5).
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives; nothing shared that the change introduces (the changed lines are citations and a metadata key, and own nothing).
- Filed text: none found.

Source independence: changed passages only; the one line changed since `7bbc75a` is a metadata key, and the six lines the pull request changes are citations of a sibling roadmap's sections that cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

Scope: mainstream mathematics — arithmetic geometry; the pull request adds no target. Headlines: Serre, C. R. Acad. Sci. Paris 296 (1983), in Serre's Collège de France publication list; Ihara, J. Fac. Sci. Univ. Tokyo 28 (1981), from citing articles; Waterhouse, Ann. Sci. ÉNS (4) 2 (1969), on Numdam; Stichtenoth, Springer 2009, unopened.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (1.1–1.4, 1.8, 1.9, 1.11, 2.1–2.3, 3.1, 3.2, 3.4, 3.5, 4.2) lies in text unchanged since `7bbc75a` and was not re-checked against its sources; of it, only the citation in 4.2 that the pull request changes was re-read, against EllipticCurves.
- The locators the README's references call uncertified are untouched and were not reopened.
- The fingerprint changes: no fingerprint report was available for this head, so the kinds the pull request's record gives were not checked, and the description's counts (2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed.
- The description's entries for other roadmaps were read only where they bear on this folder (EllipticCurves).

## Source issues

- none

## For the human reviewers

- none
