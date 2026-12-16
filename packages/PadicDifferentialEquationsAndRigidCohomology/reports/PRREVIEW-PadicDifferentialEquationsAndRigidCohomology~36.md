# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 35 lines changed since `279a23c`, all of them in the generated `STATUS.md` and `PROGRESS.md` that the merge of `main` brought in; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to this folder is still the three citations of EllipticCurves §3.3, which resolve at this head and state the criterion used. No finding; two small corrections and one format note, all three carried from the previous review, on text this pull request does not touch, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the *Needs:* line of §RD.7.11 (README line 13656) omits EllipticCurves §3.3, which step 1 of its proof sketch uses

The line lists only Tau Ceti `WeierstrassCurve.frobeniusTrace` and §RD.1.60, so an implementer who reads it does not learn that the first step rests on a supplier section, although the supplier contract (line 14527) says §3.3 is "Used in §RD.7.11". The omission is on `main` and is not caused by this change. Adding "EllipticCurves §3.3 *The ordinary/supersingular dichotomy*" to the line would close it.

## C02 — Untouched text: §§RD.3.23 and RD.3.24 (README lines 5721, 5738) cite Nagata's theorem as AdicCoefficientsAndComparisons Layer L2, which does not state it

Both lines cite "AdicCoefficientsAndComparisons Layer L2, *Nagata compactification over qcqs bases*". No heading of that layer has this title at this head, where the layer is divided into §§L2.1–L2.11; the existence theorem is EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base*. A reader sent to Layer L2 finds refinements of compactifications but not their existence. Citing EtaleCohomologyFoundations §G.2 for the existence there, and wherever else the README lists Layer L2 for it, would make the citation resolve; the defect is on `main` and this change does not affect it.

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`). Naming it in step 1 or under "From Tau Ceti" would point an implementer straight to it.

## Previous findings

- The previous review (accepted at `279a23c`) had no finding (no R01). Its C01, C02 and N01 concern untouched text, are not taken up at this head, and are written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| EllipticCurves §3.3, cited by the three lines this pull request changes: over `𝔽_q`, supersingular ⇔ `p ∣ a` | `y²=x³+x` over `𝔽₃`; wrong variant `a = 0` on `y²+y=x³+x` over `𝔽₂` | `x=0`: 1 point, `x=1`: 0, `x=2`: 2, plus ∞: 4 points, `a=0`, `3∣0`; over `𝔽₂`: 5 points, `a=−2≠0`, `2∣−2` | Agrees with the first Check of §RD.7.11; the divisibility form, not `a = 0`, is what §3.3 states; none |
| §RD.1.2 item `F{T}^op ≅ F{T}` for `−∂`, which the merged status text reports on | relation `T·a = aT + ∂a`; opposite product `x⋆y = yx` | `a⋆T = Ta = aT + ∂a = T⋆a + ∂a`, so `T⋆a = a⋆T + (−∂)(a)` | The opposite ring satisfies the defining relation for `−∂`; README statement (line 1827) true; none |

The rows of the previous review, of `279a23c`, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.7.11 (proof sketch, step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (README line 889) | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | the *Needs:* line omits it (C01) |
| Scope and ownership, "What it takes from TauCetiRoadmap" | EllipticCurves §3.3 | yes, at this head | yes, as above | none |
| From TauCetiRoadmap, EllipticCurves entry | EllipticCurves §3.3 | yes, at this head | yes, as above | none |

- Change since `279a23c`: `STATUS.md` (28 lines) and `PROGRESS.md` (7 lines), both generated and identical to `main`'s copies; `README.md` and `Suggested.lean`: 0 lines. Against the merge base the folder differs by the same 6 README lines as before; 8 layers, 0 headings and 0 Lean declarations removed, added or restated.
- Source locators checked against a text: 0. No changed line cites a source, and no target of the seeded sample falls in a changed or dependent passage.
- Library declarations opened at the pin: 1, `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`). The opposite-ring isomorphism the status text links is not in the pinned Tau Ceti; the status file reports a later library commit and is not this pull request's text.
- Cross-roadmap citations resolved: 3 (table), all to EllipticCurves §3.3 at this head; for C02, the headings of AdicCoefficientsAndComparisons Layer L2 and EtaleCohomologyFoundations §G.2 at this head.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no `set_option`.
- Dependency check output: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description against the head: the description has no entry for this folder, and its general rule ("Citations elsewhere that name a single section's title or object now name that section") still describes the three lines; no section, headline or supplier of this roadmap is removed or added.
- Files changed outside the folder: 104 files against `main` in 91 folders, all under `TauCetiRoadmap/` and all folders this pull request owns. The one other open pull request that changes this folder merges cleanly with this head; two further open pull requests conflict with this one only in other folders.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the only object the change concerns, the supersingularity criterion over `𝔽_q`, is owned by EllipticCurves §3.3; nothing shared.

Source independence: changed passages only; 3 passages (the proof-sketch step, the scope clause and the supplier contract line) compared with 0 sources, since each is a section id beside a one-sentence statement of a standard criterion; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

## Not verifiable

- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): in untouched text and not among the texts held for this roadmap; not opened.

## Source issues

- none

## For the human reviewers

- none
