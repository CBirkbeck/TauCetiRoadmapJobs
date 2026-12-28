# Review of QuasiregularMaps (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 73 lines changed in the folder since `cc81feb`. The only change to the roadmap's text is the hypothesis `1 ≤ K` in the locality statement of §2.5 with its Check, which came in with the merge of `main` and is correct; the pull request's own text in this folder is as the previous review read it, and the one small correction of that review (a sentence of the description about the Lean files) is repaired. Accepted: no finding and no small correction; one format note, carried over and not blocking. Nothing is left for a human to decide.

## N01 — Bare names of library declarations in code font, and the form of the pinned results

README §§1.1, 2.9, 3.2, 5.1 and 5.2 still write `minimalStretch`, `IsQuasiregularOn`, `formalDeriv`, `IsACLOn`, `IsACLpOn` and `isACLpOn_iff_exists_hasWeakFDerivOn` without a namespace (lines 170, 581, 725, 949–957, 1022). Since the pull request removed their declarations from `Suggested.lean`, a bare name there reads as a claim that the file declares it; the `*In Tau Ceti:*` lines give the full names. In `Suggested.lean` the two `#check`s of §3.2 (lines 65 and 74) stand under no layer comment. Several lines the pull request adds exceed the wrap of the surrounding prose (for example 215 and 843).

## Previous findings

The previous report had no finding. Its remarks:

- C01 (the description's sentence "Lean files change in docstrings only, except six") — repaired: "Six Lean files change. One is `QuasiregularMaps/Suggested.lean`, whose change is described with that roadmap above: it replaces four admitted theorems with checks of the Tau Ceti declarations that prove them and removes five helper definitions."
- N01 (bare names, layer comment, long lines) — not repaired: written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.5, locality: for `K ≥ 1`, continuous `f` is `K`-quasiregular iff every point has an open `U` with `f|_U` `K`-quasiregular | `M = ℝ`, `f = id`, `K = 1` and `K = 1/2`; `M = ∅`, `K = 0` and `K = 1`; `t ↦ |t|` on `ℝ`, `K = 1` | id, `K = 1`: true, true. id, `K = 1/2`: false, false (`1 ≤ 1/2` fails on every `U`). `∅`, `K = 1`: true, true. `|t|`: `1 ≤ −1` fails on `t < 0`, on `M` and on every `U ∋ −1` | Pass | none |
| §2.5, the new Check: `1 ≤ K` cannot be dropped | `M = ∅`, `K = 0` | local side: vacuously true; global side: false, since §2.1 puts `1 ≤ K` in the definition. Without the hypothesis the equivalence reads true ⇔ false | Pass | none |
| §2.5, "the hypothesis is automatic when `M` is non-empty" | `M ≠ ∅`, a point `x`, its `U` | `f|_U` `K`-quasiregular contains `1 ≤ K` by the definition of §2.1; so the local side already gives it | Pass | none |
| §2.5, `K_O(f) = max(1, sup_i K_O(f|_{U_i}))` (same paragraph, unchanged) | `M = ∅`, empty cover; `M = ℝ`, cover `{ℝ}`, `f = id` | `∅`: left `1` (§2.3), `sup ∅ = 0`, `max(1, 0) = 1`. `ℝ`: `1 = max(1, 1)` | Pass | none |
| §5.3, `isQuasiregularOn_iff_isACLpOn` (the one statement of `Suggested.lean`; untouched, re-elaborated) | elaborated type read; `n = 0` | type as before: `1 ≤ K →` (`IsQuasiregularOn K G f ↔ IsACLpOn f n G ∧ ∀ᵐ …, ‖formalDeriv f x‖ ^ n ≤ K * det`); `n = 0`: `1 ≤ K` on both sides | Pass | none |

The rows for the statements the change does not touch stand as in the previous review, of `cc81feb`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction to an open `U` and locality of the class for an open cover, with gluing of the weak differentials |
| 2.5 | DifferentialGeometry 12.1 | yes | yes | Riemannian metrics; used for the restricted metric on `U`; the citation is unchanged by this diff |

- What changed: the README by 10 lines, all in §2.5 and all brought by the merge of `main` (the same text is on `main`); `STATUS.md` and `PROGRESS.md` are generated. `Suggested.lean` is unchanged since `cc81feb`.
- Sources: the change adds no locator and no source; the seeded sample does not fall in the changed passage (§2.5), and §2.1, which the changed text cites, is unchanged.
- Library: `TauCeti.Manifold.Orientation.restrict` opened at the pin in `TauCeti/Geometry/Manifold/Orientation/OpenSubset.lean`; the four `#check`ed declarations print their signatures.
- Automatic checks: dependency output `depcheck: 157 roadmaps, 1026 edges, 0 problem(s)`; section output `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`; the targeted build passed.
- Elaboration of `Suggested.lean`: one `sorry` warning (line 96), nothing else.
- Record: no heading, layer or item removed or retitled against the merge base; `core = true` present.
- Fingerprints: every unit of the folder is classified, and the check reads each as the record says. §2.5 is recorded `editorial`: against `main`, which has the `1 ≤ K` text already, only the roadmap's opening differs. The strengthened units are those of Layer 1 whose supplier of `J(A)` changed, as before.
- Filed text: none found.

Overlap check: read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps, TeichmullerGeometry; nothing shared. The linear Jacobian, which SobolevMapsBetweenManifolds §6.1 also states, is taken here from the pinned Tau Ceti. One other open pull request is listed as changing this folder; its head merges cleanly with this one.

Source independence: changed passages only; 2 passages (the locality sentence and its Check) compared with 1 source (MartioRickmanVaisala1969, Definition 2.20 and its surroundings), none shared; largest share MartioRickmanVaisala1969; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The description's table row for this roadmap ("accepted, then changed", 0 blocking, 1 small) reports the history of earlier reviews, which the files at this head do not show.
- Rickman1993 and Vaisala1971 are settled as uncertified; their texts were not read (the change adds no citation of them).

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders listed `goals/GRH-items.md` and `goals/LMFDB-items.md`. Both are generated files, which the merge commit regenerated; the generator run at this head reports them in sync, `main` has since made the same refresh itself, and the merge of this head into `main` as it is now leaves both files exactly as `main` has them (the only file under `goals/` that the merge changes is the pull request's own fingerprint record). The pull request therefore contributes no change to them.

## Source issues

- none

## For the human reviewers

- none
