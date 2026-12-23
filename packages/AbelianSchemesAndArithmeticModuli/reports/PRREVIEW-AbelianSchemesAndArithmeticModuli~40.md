# Review of AbelianSchemesAndArithmeticModuli (pull request #7682 at ad791f3)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 15 changed lines since `d4b247b`. The one finding of the previous review is repaired: the `*Needs:*` line of A4.1 now cites EtaleCohomologyFoundations §F.4.1, which exists on main and states the lisse fixed-rank systems over `(ℤ_ℓ, (ℓ))` and their twists that A4.1 uses, and the Layer A4 Dependencies and both supplier summaries now name the sections A4.1 cites. No finding and no small correction; one format note, not blocking. Nothing is left for a human to decide.

## N01 — In the Layer A4 Dependencies, "these geometric contracts" now follows the new sentence on A4.1

The sentence "A4.4 uses these geometric contracts on proper `A` over algebraically closed `k`" (line 2406) used to follow the list of §§F.3, F.2 and F.4 directly; with the A4.1 sentence placed between them, "these" reads first as §§F.0.1–F.0.3 and §F.4.1. Moving the A4.1 sentence after the A4.4 one, or writing "the contracts of §§F.2–F.4" there, would remove the ambiguity. Nothing stated is false.

## Previous findings

- R01 — repaired: "EtaleCohomologyFoundations §F.4.1 (lisse fixed-rank systems over `(ℤ_ℓ, (ℓ))` and their twists)" closes the `*Needs:*` line of A4.1 (line 1708); the section check stays clean.
- C01 — repaired: the Layer A4 Dependencies (lines 2404–2405), the boundaries entry (lines 4990–4992) and `### From EtaleCohomologyFoundations` (lines 5251–5254) each name §§F.0.1–F.0.3 and §F.4.1 as used by A4.1.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.1 | SchemeAndStackFoundations §1.1 | yes, on main | yes | unchanged since the previous review: sheaves on a site form a stack |
| A4.1 | EtaleCohomologyFoundations §§F.0.1–F.0.2 | yes, on main (headings "F.0.1 Finite and constructible étale module sheaves", "F.0.2 Finite étale Galois categories and the étale fundamental groupoid") | yes | unchanged citation; finite lisse modules, geometric stalks, monodromy |
| A4.1 | EtaleCohomologyFoundations §F.0.3 | yes, on main | yes | `Λ(1) = Λ ⊗ μ_n`, coefficient reductions; "integral twists are systems realized in F.4" |
| A4.1 | EtaleCohomologyFoundations §F.4.1 | yes, on main, "Normalized bounded constructible systems" | yes | systems over a Noetherian pair `(Λ, I)`; names `(ℤ_ℓ, (ℓ))` with `Λ_n = ℤ/ℓⁿ`; builds "constant/lisse fixed-rank systems, twists" |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A4.1 "lisse `ℤ_ℓ`-sheaf of rank `2g`" against §F.4.1 | pair `(ℤ_ℓ, (ℓ))`; `E/ℂ`, `ℓ = 3`; `g = 0` | levels `Λ_n = ℤ/3ⁿ`; `E[3ⁿ]` free of rank 2 over `ℤ/3ⁿ`, `E[3^{n+1}] ⊗ ℤ/3ⁿ ≅ E[3ⁿ]` via `[3]`; `g = 0`: zero system, rank 0 | a lisse fixed-rank system in §F.4.1's sense; provided | none |
| A4.1 `ℤ_ℓ(1) = lim μ_{ℓ^r}` against §§F.0.3 and F.4.1 | `Λ_r = ℤ/ℓ^r`, `ℓ` invertible on `S`; `ℓ = p` on `Spec 𝔽_p` | `Λ_r(1) = μ_{ℓ^r}` lisse of rank one with reductions `μ_{ℓ^{r+1}} ⊗ ℤ/ℓ^r ≅ μ_{ℓ^r}`; for `ℓ = p`, `μ_p` has trivial étale sheaf, excluded by A4.1's hypothesis | finite levels §F.0.3, the system §F.4.1; hypotheses cover the use | none |
| §F.4.1 invertibility hypothesis against A4.1 | `ringChar(ℤ_ℓ/(ℓ)) = ℓ` | §F.4.1's theorems assume `ℓ` invertible on `X`; A4.1 assumes `ℓ` invertible on `S` | same hypothesis | none |
| Dependencies and contract sentences against the Needs line | the three added passages | each lists §§F.0.1–F.0.3 and §F.4.1 for A4.1, the set the Needs line cites; none adds a section the line lacks | consistent | none |

The rows for untouched statements stand as in the previous review, of `d4b247b`.

- Supplier citations resolved on main: 4 of 4 (first table); EtaleCohomologyFoundations names this roadmap only among its consumers, so the new edge closes no cycle.
- Dependency check: `depcheck: 96 roadmaps, 418 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed at this head. Elaboration of `Suggested.lean` (unchanged): `sorry` the only warning.
- Fingerprint record: 18 units of Layer A4 (the layer, A4.1 and the sixteen further sections that share the Dependencies paragraph), all `editorial`, and the check reads each so. Read at the merge base and at the head: the definition, API, hypotheses and Checks of A4.1 are identical; only its supplier line and the layer's Dependencies paragraph differ, and no statement of A4.2–A4.14 changes. The kind stands.
- Record of the roadmap: no layer, heading or item removed or retitled; no Lean declaration removed, added or restated.
- Seeded sample: none of the fifteen sampled targets lies in or depends on the changed passages; no source locator is added or changed, so none was opened.
- Pull request text against the head: the title and the three bullets of the description (§1.1 for descent, §§F.0.1–F.0.3 and §F.4.1, the aligned Dependencies and supplier summaries, statements unchanged) agree with the diff against main, 16 insertions and 2 deletions in the README.
- Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, ShimuraCompactifications; nothing shared with the changed passages; lisse adic systems are owned by EtaleCohomologyFoundations §F.4.1, which A4.1 now cites. The other open pull request that changes this folder merges with this head without conflict in the folder's files.
- Filed text: none found.

Source independence: changed passages only; 4 passages compared (the supplier line and the three summary sentences, the roadmap's own wording, no source locator in them) with 0 sources, none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap develops abelian schemes over general bases and abelian varieties over fields (Tate modules, duality, polarizations, deformation theory, degenerations) as used in Faltings–Chai 1990 and Deligne 1974, per the README's Summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source; the roadmap's subject is carried by Faltings–Chai, Degeneration of Abelian Varieties (Springer Ergebnisse 22, 1990) and Deligne, Hodge III (Publ. Math. IHÉS 44, 1974), venues as the README's reference list gives them, not reopened for this change.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
