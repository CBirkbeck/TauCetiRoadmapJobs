# Review of AutomorphicCongruences (pull request #5289 at 96926fa)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `70e695e`, so this round checks the pull request's title and description against this head. Both describe the change to this roadmap correctly, and the description now states the removal of the anchor line before §2.15, which the previous review asked for. No findings; one small correction (the twenty supplier gaps inherited from `main`), no format notes, nothing for a human to decide.

## C01 — Twenty supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. This pull request adds none and closes one (the `p = 3` freeness, now PadicLocalLanglandsForGL2Qp §6.12). The repair for each is the same: state it in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## Previous findings

The previous review, of `70e695e`, had no findings (no R-numbered point). Its small corrections:

- C01 (earlier) — not repaired: the twenty inherited gap declarations stand (20 distinct tokens in the README at this head); written again as C01 above.
- C02 (earlier) — repaired: the description now has the note "An unlinked anchor in AutomorphicCongruences … the change removes the anchor line before the heading of its §2.15 … no roadmap links to it"; a search of `main` and every open head finds no link to it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8, `p = 3`: PadicLocalLanglandsForGL2Qp §6.12 with §5.8(iii) is the input of Nakamura's Theorem 4.7 | `p = 3`, `End ρ̄ = k`, `ρ̄` not a twist of `(ε ∗; 0 1)` | `ω² = 1` at `p = 3`, so `(1 ∗; 0 ε)` is excluded too and §5.8 applies; §6.12 fixes determinant `ψε`, §5.8(iii) adds the determinant variable | consistent, as in the review of `70e695e` | none |
| Description: counts for the whole change | files, folders, title | 24 READMEs + 3 `Suggested.lean` = 27 files changed; 12 suppliers + 13 consumers − 1 in both = 24 folders; 32 citations + 2 stated in the consumer = the title's 34 | agrees with the head | none |
| Description: this roadmap | diff of the folder against the merge base | 22 lines of the README (10 added, 12 removed): six citations of §6.12 replacing `gap:paskunas-p3-freeness`, the contract paragraph become an import, the anchor line removed; no heading, layer or declaration changed | row "PadicLocalLanglandsForGL2Qp §6.12 … AutomorphicCongruences" and the anchor note agree | none |
| Anchor line before §2.15 | links in any roadmap | 0 links on `main`, 0 at the open heads | removal harmless, and stated | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70e695e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 (no section changed since `70e695e`; cited by the description) | PadicLocalLanglandsForGL2Qp §6.12 | yes (added by this pull request; unchanged since `70e695e`) | yes: fixed-determinant freeness and reducedness at `p = 3` | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §5.8 | yes | yes: (iii), the determinant splitting | — |

- Change since `70e695e`: 0 lines in the folder; the supplier folders this roadmap's changed sentences cite (PadicLocalLanglandsForGL2Qp, KatoEulerSystems, LocalGaloisDeformationRings, CompletedCohomologyAndLocalGlobalCompatibility, SmoothRepresentationsOfLocalGroups, SelmerIwasawaCohomology) are also unchanged since then.
- Seeded sample: none of the fifteen targets lies in a changed passage (there is none); no locator is flagged as unverified by a change.
- Supplier text reread at this head: the statement and hypotheses of PadicLocalLanglandsForGL2Qp §6.12, and its consumer line naming §§3.1, 3.5, 3.7 and 3.8 of this roadmap.
- Record: against the merge base no heading removed or added, 9 layers unchanged; `Suggested.lean` unchanged, declares nothing, so there is no declaration for a `#check` or a one-tactic probe.
- Library declarations opened: none (the change names none).
- Automatic checks: all passed on this folder at this head; `depcheck: 35 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line; `lake env lean` on `Suggested.lean` exits 0 with no message; every file changed outside this folder lies in a folder the pull request names as its own; a trial merge of this head with `main` is clean.
- Pull request text: read whole, as it stands on the pull request (title, prose, tables, notes for review). Title and description say that the change revises roadmaps on `main` by citations and new units, name this roadmap as the consumer of §6.12, and state the removed anchor line; the open revision that divides layers into sections conflicts in this README, and the description gives the rule (whichever merges second takes `main` in).
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII; shared objects: the `p = 3` type-module freeness, owner PadicLocalLanglandsForGL2Qp §6.12; Nakamura's universal zeta morphism, owner this roadmap §3.7.

Source independence: changed passages only; no passage changed since `70e695e`, so none compared in this round (the review of `70e695e` compared 4 changed sentences with 2 sources, none shared); largest share FW, 44 of 178 linked locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, used by Fouquet–Wan (2021) for their universal-family and pointwise main conjectures (§§4.3, 4.5); the change supplies its `p = 3` input through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. Rests on README §§3.1, 3.7 and FW p. 24.

## Not verifiable

- The twisting proposition of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin that Nakamura's proof of Theorem 4.7 cites is not among the cached texts; the passage from fixed to free determinant stands as checked in the previous review against PadicLocalLanglandsForGL2Qp §5.8(iii).
- The description's statements about the other folders of the pull request (beyond the counts above) belong to the reviews of those folders and were not checked here.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none
