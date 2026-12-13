# Review of AutomorphicCongruences (pull request #5289 at 1e7b061)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `26362ff`, so this round reads the pull request's title and description, which did change, against this head. Both describe the change to this roadmap correctly, and the title's count of 49 agrees with the description's own breakdown and with a recount of the gap tokens removed since the merge base. No findings; one small correction (the twenty supplier gaps inherited from `main`), no format notes, nothing for a human to decide.

## C01 — Twenty supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. This pull request adds none and closes one (the `p = 3` freeness, now PadicLocalLanglandsForGL2Qp §6.12). The repair for each is the same: state it in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## Previous findings

The previous review, of `26362ff`, had no findings (no R-numbered point). Its one small correction:

- C01 (earlier) — not repaired: the twenty inherited gap declarations stand (20 distinct tokens in the README at this head); written again as C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Example beside the §6.12 citation: for even `k` and odd `p` no scalar semisimplification `χ̄⊕χ̄` has determinant exponent `k − 1` | `p = 3, 5, 7`; `k` even | `2a mod (p−1)` takes values `{0}`, `{0,2}`, `{0,2,4}`; `k−1` is odd, so `1`, `{1,3}`, `{1,3,5}`: no common value | true; it does not replace the §6.12 freeness, as the sentence says | none |
| PadicLocalLanglandsForGL2Qp §6.12 hypotheses against this roadmap's import sentence | `p = 3`; `ρ̄ = χ₁ ⊕ χ₂` split; `(χ ∗; 0 χ)` nonsplit | `End` of dimension 2 or 4 (split), 2 (self-extension): both excluded by `End ρ̄ = 𝔽`; `ω² = 1` so one cyclotomic exclusion covers both orientations | import sentence and supplier agree (fixed determinant, fixed type, generic points) | none |
| Title: "Close 49 declared supplier gaps" | the description's bullets; gap tokens at the merge base and at the head | bullets: 35 citations (26 new units + 9 on `main`) + 2 + 2 + 5 + 4 + 1 = 49; tokens removed: 5+1+1+7+6+2+8+4+2+1+3+3+5 = 48 in thirteen READMEs, plus the one of VectorBundlesAndIsocrystalsPartII = 49 | agrees | none |
| Description: counts for the whole change | units in the table, files, folders | units 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 suppliers; 24 READMEs + 5 `Suggested.lean` = 29 files in 24 folders | agrees with the head | none |
| Description: this roadmap | diff of the folder against the merge base | 22 lines of the README (10 added, 12 removed): six citations of §6.12 replacing `gap:paskunas-p3-freeness`, the contract paragraph become an import, the anchor line before §2.15 removed; no heading, layer or declaration changed | the table row "PadicLocalLanglandsForGL2Qp … AutomorphicCongruences (§6.12)" and the note on the unlinked anchor agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `26362ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 (no section changed since `26362ff`; cited by the description) | PadicLocalLanglandsForGL2Qp §6.12 | yes (added by this pull request; unchanged since `26362ff`) | yes: fixed-determinant freeness and reducedness at `p = 3` | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §5.8 | yes | yes: (iii), the determinant splitting | — |

- Change since `26362ff`: 0 lines in the folder. Outside it, eleven files of ten other folders of the pull request changed; of the suppliers this roadmap cites only PadicLocalLanglandsForGL2Qp is among them, in two sentences of its §0.2, which this roadmap does not cite (it cites §§5.5, 5.7–5.9, 5.11, 6.1, 6.6 and 6.12).
- Seeded sample: none of the fifteen targets lies in a changed passage (there is none); no locator is flagged as unverified by a change.
- Supplier text reread at this head: the statement, source line, *Needs:* line and Checks of PadicLocalLanglandsForGL2Qp §6.12, and its consumer line naming §§3.1, 3.5, 3.7 and 3.8 of this roadmap.
- Record: against the merge base no heading removed or added, 9 layers unchanged; `Suggested.lean` unchanged, declares nothing, so there is no declaration for a `#check` or a one-tactic probe.
- Library declarations opened: none (the change to this folder names none).
- Automatic checks: all passed on this folder at this head; `depcheck: 36 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line; `lake env lean` on `Suggested.lean` exits 0 with no message; every file changed outside this folder lies in a folder the pull request names as its own; a trial merge of this head with `main` is clean.
- Pull request text: read whole, as it stands on the pull request at this head (title, prose, tables, notes for review). Its title says 49 and its citation bullet 35 (26 + 9), where an earlier copy said 47 and 33 (26 + 7); the two citations added since, of ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 by PotentialAutomorphyDworkMotivesPartII, are named in the bullet. It says that the change revises roadmaps on `main` by citations and new units, names this roadmap as the consumer of §6.12, states the removed anchor line, and states the change to PadicLocalLanglandsForGL2Qp §0.2. The open revision that divides layers into sections conflicts in this README, and the description gives the rule (whichever merges second takes `main` in).
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII; shared objects: the `p = 3` type-module freeness, owner PadicLocalLanglandsForGL2Qp §6.12; Nakamura's universal zeta morphism, owner this roadmap §3.7.

Source independence: changed passages only; no passage changed since `26362ff`, so none compared in this round (the earlier review of `70e695e` compared 4 changed sentences with 2 sources, none shared); largest share FW, 44 of 178 linked locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, used by Fouquet–Wan (2021) for their universal-family and pointwise main conjectures (§§4.3, 4.5); the change supplies its `p = 3` input through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. Rests on README §§3.1, 3.7 and FW p. 24.

## Not verifiable

- The twisting proposition of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin that Nakamura's proof of Theorem 4.7 cites is not among the cached texts; the passage from fixed to free determinant stands as checked earlier against PadicLocalLanglandsForGL2Qp §5.8(iii).
- The description's statements about the other folders of the pull request (beyond the counts above and the list of what changed since `26362ff`) belong to the reviews of those folders and were not checked here.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none
