# Review of AbelianSchemesAndArithmeticModuli (pull request #7682 at d4b247b)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 5 changed lines since `784cd2c`. The change is the `*Needs:*` line of A4.1; each of the four supplier sections it now cites exists on main and states what A4.1 uses, the dependency and section checks are clean, and the `editorial` classification holds. One finding: A4.1 asserts that the Tate system is a lisse `ℤ_ℓ`-sheaf of rank `2g`, a notion whose owner is EtaleCohomologyFoundations §F.4.1, and the line that now claims to list exactly what the section needs stops at the finite-level sections. One small correction, not blocking; nothing is left for a human to decide.

## R01 (P2) — The new `*Needs:*` line of A4.1 cites only finite-coefficient sections, but A4.1 asserts a lisse `ℤ_ℓ`-sheaf, which none of them defines

The work on A4.1 is scheduled from this line, so an implementer who has §§F.0.1–F.0.3 in hand has finite lisse `Λ`-modules for one fixed finite `Λ` and no carrier for the clause "a lisse `ℤ_ℓ`-sheaf of rank `2g`" (README line 1687); the likely outcome is a second, local definition of lisse adic sheaves next to the supplier's. A6.28(a) (line 3619) then uses "lisse `ℤ_ℓ`-sheaves on `S`" as the target category of `T_ℓ` with A4.1 as its only reference.

How I know: EtaleCohomologyFoundations §F.0.1 defines "finite lisse" as locally constant with finite module fibres over a fixed coefficient ring; §F.0.2 gives the monodromy equivalence for finite lisse `Λ`-modules; §F.0.3 closes with the sentence that integral twists are systems realized in F.4. The systems over the pair `(ℤ_ℓ, (ℓ))`, with levels `ℤ/ℓⁿ`, reduction isomorphisms as data and "constant/lisse fixed-rank systems, twists", are EtaleCohomologyFoundations §F.4.1. The same holds for `ℤ_ℓ(1) = lim μ_{ℓ^r}` in AbelianTate.dualPairing: §F.0.3 gives each `μ_{ℓ^r}` and the reductions, §F.4.1 the system. The line on main did not supply this either; the new line is the first to say that it lists what the construction needs, and it is otherwise right.

Smallest change: add `EtaleCohomologyFoundations §F.4.1 (lisse fixed-rank systems over (ℤ_ℓ, (ℓ)) and their twists)` to the line, written with the roadmap's name and its own sign. Layer A4 already takes §F.4 for A4.4, so no new supplier roadmap appears; rerun the check of the sections' needs after the edit, and regenerate the fingerprint record's entry, since the digest of A4.1 moves again. The alternative, if A4.1 is meant to stay at finite level, is a clause in A4.1 saying what "lisse `ℤ_ℓ`-sheaf" abbreviates there (each `A[ℓ^r]` finite lisse and free of rank `2g` over `ℤ/ℓ^r`, with `A[ℓ^{r+1}] ⊗ ℤ/ℓ^r ≅ A[ℓ^r]`); that changes the section's own text and would have to be classified accordingly.

## C01 — Layer A4's Dependencies and the supplier contracts do not name the sections A4.1 now cites

A reader who goes from A4.1's line to the Layer A4 `### Dependencies` paragraph (line 2394) finds EtaleCohomologyFoundations §§F.3, F.2 and F.4 only, and the entry for that roadmap under the boundaries list (line 4987) and `### From EtaleCohomologyFoundations` (line 5243) give §F.0.2 as "used in A6.25" alone; §§F.0.1 and F.0.3 appear nowhere but in A4.1. Nothing stated is false. A sentence in each place naming §§F.0.1–F.0.3 (and §F.4.1 after R01) as used by A4.1 would make the three agree; the Dependencies paragraph is part of every A4 section's fingerprint, so that edit needs its own entries in the record.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.1 | SchemeAndStackFoundations §1.1 | yes, on main, "Descent of quasi-coherent modules and of sheaves" | yes | `sheaf_stack`: `U ↦ Sh(C/U)` and its abelian version are stacks for any site; the small étale site is an instance |
| A4.1 | EtaleCohomologyFoundations §F.0.1 | yes, on main | yes | finite lisse = locally constant with finite fibres; geometric stalks; pullback and étale descent; no invertibility assumed |
| A4.1 | EtaleCohomologyFoundations §F.0.2 | yes, on main | yes | `EtaleFundamentalGroup`, monodromy equivalence for finite lisse `Λ`-modules on connected `X`, field case `Gal(Ω/K)` |
| A4.1 | EtaleCohomologyFoundations §F.0.3 | yes, on main | yes for finite levels | `Λ(1) = Λ ⊗ μ_n`, coefficient reductions; integral twists referred to F.4 (R01) |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A4.1 rank `2g` against §F.0.1 finite lisse levels | `E/ℂ`, `ℓ = 3`; `g = 0` | `#E[3^r] = 9^r = (3^r)^2`, level free of rank 2 over `ℤ/3^r`; `g = 0`: `A[ℓ^r]` trivial, rank 0 | consistent with the Checks of A4.1 | none |
| A4.1 `ℤ_ℓ(1) = lim μ_{ℓ^r}` against §F.0.3 | `Λ = ℤ/ℓ^r`, `n = ℓ^r`; `Λ = ℤ/p` on `Spec 𝔽_p` | `Λ(1) = ℤ/ℓ^r ⊗ μ_{ℓ^r} = μ_{ℓ^r}`, rank one when `ℓ` invertible; `ℓ = p`: `Λ(1) = 0` | A4.1 assumes `ℓ` invertible on `S`, so §F.0.3's lissity hypothesis holds; the limit itself is §F.4.1 | R01 |
| A4.1 fibre with `π₁`-action against §F.0.2 | `Spec ℝ` with `Spec ℂ`; separably closed point | `π₁ = Gal(ℂ/ℝ)` of order 2 acting on `E[ℓ^r](ℂ)`; trivial group at a separably closed point | matches "continuous `Gal(K^{sep}/K)`-action" levelwise | none |
| A4.1 "lisse `ℤ_ℓ`-sheaf" against the cited sections | `(ℤ_ℓ, (ℓ))` | §F.0.1: one fixed `Λ`; §F.4.1: `Λ_n = ℤ/ℓⁿ` with reduction isomorphisms | not provided by the cited sections | R01 |
| A4.1 base change and gluing against §1.1 | étale cover `U → S` | sheaves on `S_et` = descent data on `U`; holds for sets and abelian groups | provided | none |

- Supplier citations resolved on main: 4 of 4 (table above); EtaleCohomologyFoundations and SchemeAndStackFoundations are both on main and were already suppliers of this roadmap.
- Dependency check: `depcheck: 76 roadmaps, 272 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 784cd2cc8ac9`.
- Fingerprint record: one unit, A4.1, `editorial`. Read at the base and at the head: definition, API, hypotheses and Checks are word for word the same; only the supplier line differs, and none of SchemeAndStackFoundations §§1.1a–1.32 that it no longer cites concerns torsion, lisse sheaves or Tate modules. The kind stands.
- Record of the roadmap: no layer, heading or item removed or retitled; `Suggested.lean` unchanged (the worker's targeted build passed at this head; the one-tactic probe was not repeated for an unchanged file).
- Seeded sample: none of the fifteen sampled targets lies in or depends on the changed line; no source locator is added or changed, so none was opened.
- Pull request text against the head: "cites the entirety of layer 1", the three supplier groups and "construction and statements are unchanged" all agree with the diff; the head merges cleanly with main.
- Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, ShimuraCompactifications (ownership lines for Tate modules only); nothing shared with the changed line; lisse adic systems are owned by EtaleCohomologyFoundations §F.4.1 (R01).
- Downstream use: not repeated (a review of a change that alters no statement).
- Filed text: none found.

Source independence: changed passages only; 1 passage compared (the four-line supplier line, the roadmap's own wording, no source locator in it) with 0 sources, none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap develops abelian schemes over general bases and abelian varieties over fields (Tate modules, duality, polarizations, deformation theory, degenerations) as used in Faltings–Chai 1990 and Deligne 1974, per the README's Summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source; the roadmap's subject is carried by Faltings–Chai, Degeneration of Abelian Varieties (Springer Ergebnisse 22, 1990) and Deligne, Hodge III (Publ. Math. IHÉS 44, 1974), venues as the README's reference list gives them, not reopened for this change.

## Filed text

Filed text: none found.

## Not verifiable

- Whether adding §F.4.1 to A4.1 keeps the section-level needs acyclic was not run, since this review edits nothing; Layer A4 already cites §F.4 for A4.4 and EtaleCohomologyFoundations cites this roadmap only as a consumer.

## Source issues

- none

## For the human reviewers

- none
