# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. Both changed lines replace a citation of EllipticCurves Layer 3 by EllipticCurves §3.3, in step 1 of the proof sketch of §RD.7.11 and in the supplier contract under "From TauCetiRoadmap". I read §3.3 at this head, where the same pull request divides that layer into sections: it states the criterion used (over a finite field, supersingular if and only if the characteristic divides the Frobenius trace) with hypotheses that cover §RD.7.11, and the pinned Tau Ceti proves it. No finding; two small corrections and one format note, none blocking, all three carried over from the previous review because the folder is unchanged since the head it read; nothing is left for a human to decide.

## C01 — The scope paragraph still cites EllipticCurves Layer 3 for the criterion that the two changed lines now cite as §3.3

The description says that citations naming a single section's object now name that section, unless an entry says otherwise, and it has no entry for this roadmap. In the paragraph "What it takes from TauCetiRoadmap" under Scope and ownership (line 14111), "EllipticCurves Layer 3 for the criterion 'supersingular if and only if `p` divides the trace'" names the object of §3.3 alone. The citation still resolves, but the README now cites one fact in two ways. "EllipticCurves §3.3 for the criterion …" would make the three citations agree.

## C02 — Untouched text: README, §RD.7.11, *Needs:* line (line 13545) omits EllipticCurves §3.3, which step 1 of its proof sketch uses

The *Needs:* line lists only Tau Ceti `WeierstrassCurve.frobeniusTrace` and §RD.1.60, so an implementer who reads the line does not learn that the first step rests on a supplier section, although the supplier contract (line 14389) says §3.3 is "Used in §RD.7.11". The omission is on `main` and is not caused by this change. Adding "EllipticCurves §3.3 *The ordinary/supersingular dichotomy*" to the line, in a separate pull request or this one, would close it.

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`). Naming it in step 1 or under "From Tau Ceti" would point an implementer straight to it.

## Verified sound

Previous review (accepted at `233ef48`, no finding): its C01, C02 and N01 are not repaired, since the folder is identical at this head; they are repeated above. EllipticCurves changed since that head only in *Needs:* lines of §§3.4, 3.5 and Layer 4 sections; §3.3 is unchanged.

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| EllipticCurves §3.3, cited on both changed lines: over `𝔽_q`, supersingular ⇔ `p ∣ a` | `y²=x³+x`/`𝔽₃`; `y²=x³+1`/`𝔽₇`; `y²+y=x³+x`/`𝔽₂`; `y²+y=x³`/`𝔽₄` | points 4, 12, 5, 9; `a = 0, −4, −2, −4`; `3∣0` SS; `7∤−4` ordinary; `2∣−2` SS; `2∣−4` SS | Agrees with the Checks of §RD.7.11 and of §3.3; none |
| The same, against the wrong variant `a = 0` | `y²+y=x³+x` over `𝔽₂` | `a = −2 ≠ 0` but `2 ∣ −2`, curve supersingular (`j = 0` in char 2) | `a = 0` fails at `p = 2`; divisibility form is the one cited; none |
| §RD.7.11: SS ⇒ `a² ∈ {0,q,2q,3q,4q}`, `v_p(a) ≥ f/2` | `q = 2, 3, 3, 4`; `y²=x³−x+1`/`𝔽₃` added | `a=−2`: `a²=4=2q`, `v₂=1≥1/2`; 7 points, `a=−3`, `a²=9=3q`; `a=0`; `a=−4`: `a²=16=4q`, `v₂=2≥1` | Holds in each; none |
| §RD.7.11 root valuations of `T² − aT + q` | `T²+3T+3` (`q=3`); `T²+4T+7` (ordinary) | polygon `(0,1),(1,1),(2,0)`: single slope, both roots `1/2`; `(0,1),(1,0),(2,0)`: valuations 1, 0 | Matches statement and third Check; none |
| §RD.7.11 hypothesis line: `f = 1`, `p ≥ 5` forces `a = 0` | `p = 3, 5` | `p∣a`, `a² ≤ 4p`: `p=3` allows `a=±3` (9 ≤ 12); `p=5` needs 25 ≤ 20, false | True exactly from `p ≥ 5`; none |
| Supplier contract line: hypotheses cover the use | Tau Ceti `isSupersingular_iff_dvd_frobeniusTrace` | §3.3: finite field, elliptic `E`, `ringChar F ∣ frobeniusTrace`; §RD.7.11: elliptic `E` over `𝔽_q`, `q = p^f` | Covered; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.7.11 (proof sketch, step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (heading added by this pull request; on `main` Layer 3 has no numbered sections) | yes: over a finite field, `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` | the *Needs:* line omits it (C02) |
| From TauCetiRoadmap, EllipticCurves entry | EllipticCurves §3.3 | yes, at this head | yes, as above | the scope paragraph still says Layer 3 (C01) |

- Record: 8 layers at the merge base and at the head; 0 headings removed, retitled or added; 0 Lean declarations removed, added or restated. The change edits two citation lines and no statement.
- Source locators checked against a text: 0. Neither changed line cites a source, and no target of the seeded sample falls in the changed or affected lines.
- Library declarations opened at the pin: 1, `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`).
- Cross-roadmap citations resolved: 2 (table), both to EllipticCurves §3.3 at this head, which lands with this pull request.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean` (unchanged): 14 `sorry` warnings, no error.
- Dependency check output: `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description against the head: 87 files changed against `main`, all READMEs, as the description says; no section, headline or supplier of this roadmap is removed or added; the one divergence is C01. The downstream-use check belongs to full reviews and was not repeated.
- Files changed outside the folder: only READMEs of the folders this pull request owns. The two other open pull requests that change this folder do not touch its EllipticCurves citations; one merges cleanly with this head and the other conflicts only in `TauCetiRoadmap/AutomorphicCongruences/README.md`.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the only object the change concerns, the supersingularity criterion over `𝔽_q`, is owned by EllipticCurves §3.3, and CrystallineCohomology cites it from EllipticCurves too; nothing shared.

Source independence: changed passages only; 2 passages (the proof-sketch step and the supplier contract line) compared with 0 sources, since each is a section id beside a one-sentence statement of a standard criterion; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

## Not verifiable

- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): in untouched text and not among the texts held for this roadmap; not opened.

## Source issues

- none

## For the human reviewers

- none
