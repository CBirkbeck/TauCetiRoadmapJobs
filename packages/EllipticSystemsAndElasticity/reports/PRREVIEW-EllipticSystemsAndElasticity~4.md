# Review of EllipticSystemsAndElasticity (pull request #7134 at 4279a1f)
**Verdict:** accepted

**Summary.** An incremental re-review of 1 changed line since `78f175a`. Accepted: the only change in the folder is the line `core = true` in `metadata.toml`, which is right for a roadmap in analysis (`math.AP`) and is the line `main` already has; the pull request's own change to the roadmap is still the one sentence of §4.4 and the removed scope bullet, and its new fingerprint record classifies §4.4 as editorial, correctly. No finding and no small correction; two format notes on untouched text, neither blocking. One point on unread sources is left to the human reviewers.

## N01 — Untouched text: `Suggested.lean`, line 5, imports another roadmap's module

The header imports `TauCetiRoadmap.PDE.Suggested` for the Lipschitz-domain predicate and the space `W^{1,p}_Γ`. A roadmap's Lean file is meant to depend on Mathlib and Tau Ceti modules only. The pinned Tau Ceti has `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), which would serve for the predicate. For a separate pull request; this one changes no Lean file, as its description says.

## N02 — Untouched text: `README.md`, §4.4 and elsewhere, cites whole chapters

§4.4 cites "McLean, Chapter 10; Love, §§130–132" for Kelvin's identity; a theorem or equation number would let a reader find the statement. The same holds for the other chapter-level locators (Giaquinta–Martinazzi, Ciarlet, Nečas). For a separate pull request.

## Previous findings

The previous review (of `78f175a`) had no finding and no small correction, and two format notes.

- N01 (import of PDE's module) — not repaired; untouched by this change (N01 above).
- N02 (chapter locators) — not repaired; untouched by this change (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 (the unit whose fingerprint the pull request changes): at `d = 3`, `Γ e_j` is Kelvin's displacement for the point force `e_j` | `ω₃ = 4π`, `d − 2 = 1`; `λ = 2`, `μ = 1`, `ν = λ/(2(λ+μ)) = 1/3` | README: coefficient of `δ_ij/r` is `(λ+3μ)/(8πμ(λ+2μ)) = 5/(32π)`; Kelvin: `(3−4ν)/(16πμ(1−ν)) = (5/3)/(32π/3) = 5/(32π)`; `x_ix_j/r³`: `3/(32π)` on both sides | true | none |
| §4.4, fingerprint kind `editorial` | text of `main` against the head | removed: a sentence comparing the identity with another roadmap's and a list of what the section adds; kept: hypotheses `μ ≠ 0`, `λ + 2μ ≠ 0`, the identity `∫ Γ e_j · Lφ = −φ_j(0)`, the *Needs:* line | what must be proved is unchanged: editorial is right | none |
| `metadata.toml`, `core = true` | topic `math.AP`; the roadmap builds elliptic systems, Korn's inequalities, regularity, Stokes | analysis is a core area; `main` has the same two lines | correct | none |

The rows of the previous review for untouched statements stand as in the previous review, of `78f175a`.

- Change since `78f175a`: one line of `metadata.toml` in the folder (it arrived with the merge of `main`, whose file is identical), and the record file `goals/fingerprint-changes/closed-roadmap-references.toml`, which the pull request adds. README and `Suggested.lean` are unchanged; no section, target, source, *Needs:* line or declaration is added, so there is no supplier citation to tabulate.
- Record: 10 layers at the merge base, 10 at the head; none removed, retitled or added. Against `main` the folder differs by the README alone (1 insertion, 13 deletions).
- Fingerprint record: one entry for this folder, §4.4, `editorial`, read as written by the check; 0 problems.
- Cross-roadmap search: HalfSpaceElasticityAndHertzContact appears in no folder at this head and at no open head.
- Dependency check: `depcheck: 55 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates; 36 `sorry` warnings, no error, nothing else.
- Changes outside the folder against `main`: only the nine other roadmap folders the pull request names as its own and its fingerprint record.
- The pull request's title and description agree with the head for this folder: the sentence of §4.4 is quoted as it stands, the scope bullet is removed, no Lean file changes, and the import the checks report is on `main` as well.
- Source locators checked against the text: 0; the seeded sample has no target in the changed line.

Overlap check: read GeneralEllipticBoundaryProblems, PDE, EllipticProblemsOnNonsmoothDomains; nothing shared (as in the previous review; no other open pull request changes this folder).

Source independence: changed passages only; 0 passages compared with 0 sources, since the change adds no prose (one line of `metadata.toml`); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2, 3 and 10 are the divergence, pressure and Stokes results that Galdi (2011) and Amrouche–Girault (1994) use for steady Navier–Stokes theory; Layers 6–9 state the regularity theory of De Giorgi (1968), Meyers (1963) and Giaquinta–Martinazzi (2012). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. The headline targets are those of Giaquinta–Martinazzi (Edizioni della Normale, 2012), Galdi (Springer, 2011), McLean (Cambridge University Press, 2000) and Ciarlet (North-Holland, 1988); venues as the README lists them, not opened in this review.

## Not verifiable

- §4.4's locators, McLean Chapter 10 and Love §§130–132: no legal copy of either book was available to the previous review, and this one did not look again since the text is unchanged; §4.4 was checked by computation only.

Automatic checks set aside as false positives: one name reported as found nowhere is the module name of PDE's Lean file, which the README's supplier contracts name as the import; it is not a declaration.

## Source issues

- none

## For the human reviewers

- **Not tested.** §4.4's two sources (McLean 2000, Chapter 10; Love 1927, §§130–132) could not be read; the one sentence this pull request adds to §4.4 was checked against the classical formula by computation, not against either text.
