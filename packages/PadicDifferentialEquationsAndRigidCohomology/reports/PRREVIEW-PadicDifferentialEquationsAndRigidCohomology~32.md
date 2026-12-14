# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `72435ad`. The three changed lines replace a citation of EllipticCurves Layer 3 by EllipticCurves §3.3: in step 1 of the proof sketch of §RD.7.11, in the paragraph "What it takes from TauCetiRoadmap" of Scope and ownership, and in the supplier contract. I read §3.3 at this head, where the same pull request divides that layer into sections: it states the criterion used (over a finite field, supersingular if and only if the characteristic divides the Frobenius trace) with hypotheses that cover §RD.7.11, and the pinned Tau Ceti proves it. No finding; two small corrections, both on untouched text and for a separate pull request, and one format note, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: README, §RD.7.11, *Needs:* line (line 13656) omits EllipticCurves §3.3, which step 1 of its proof sketch uses

The *Needs:* line lists only Tau Ceti `WeierstrassCurve.frobeniusTrace` and §RD.1.60, so an implementer who reads the line does not learn that the first step rests on a supplier section, although the supplier contract (line 14527) says §3.3 is "Used in §RD.7.11". The omission is on `main` and is not caused by this change. Adding "EllipticCurves §3.3 *The ordinary/supersingular dichotomy*" to the line would close it.

## C02 — Untouched text: README, §§RD.3.23, RD.3.24 and RD.4.10 (lines 5721, 5738, 6902) and the scope paragraph (line 14321) cite Nagata's theorem as AdicCoefficientsAndComparisons Layer L2, which does not state it

Lines 5721 and 5738 cite "AdicCoefficientsAndComparisons Layer L2, *Nagata compactification over qcqs bases*". No unit of that layer has this title, on `main` or at this head, where the layer is divided into §§L2.1–L2.11 (compactification morphisms, finitely presented and Cartier-boundary compactifications, the proper-support direct image). The existence theorem is EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base* (`nagataCompactification`), which AdicCoefficientsAndComparisons itself cites for it in its own *Needs:* lines. A reader sent to Layer L2 finds refinements of compactifications but not their existence. Citing EtaleCohomologyFoundations §G.2 for the existence in these four places, and in the *Needs:* lines and the contract entry that list §L2 for it, would make the citation resolve; the defect is on `main` and this change does not affect it.

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`). Naming it in step 1 or under "From Tau Ceti" would point an implementer straight to it.

## Verified sound

Previous review (accepted at `e08abbd`, no finding). Its C01, "The scope paragraph still cites EllipticCurves Layer 3 for the criterion": repaired; line 14248 now reads "EllipticCurves §3.3 for the criterion 'supersingular if and only if `p` divides the trace'", so the three citations agree. Its C02 (the *Needs:* line of §RD.7.11): not repaired, in untouched text; C01 above. Its N01: not taken up; N01 above. The 240 lines changed since `e08abbd` are, apart from that one line, `main`'s own text merged in.

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| EllipticCurves §3.3, cited on the three changed lines: over `𝔽_q`, supersingular ⇔ `p ∣ a` | `y²=x³+x`/`𝔽₃`; `y²=x³+1`/`𝔽₇`; `y²+y=x³+x`/`𝔽₂`; `y²+y=x³`/`𝔽₄` | points 4, 12, 5, 9; `a = 0, −4, −2, −4`; `3∣0` SS; `7∤−4` ordinary; `2∣−2` SS; `2∣−4` SS | Agrees with the Checks of §RD.7.11 and of §3.3; none |
| The same, against the wrong variant `a = 0` | `y²+y=x³+x` over `𝔽₂` | `a = −2 ≠ 0` but `2 ∣ −2`, curve supersingular | `a = 0` fails at `p = 2`; the divisibility form is the one cited; none |
| §RD.7.11: SS ⇒ `a² ∈ {0,q,2q,3q,4q}`, `v_p(a) ≥ f/2` | `q = 2, 3, 3, 4`; `y²=x³−x+1`/`𝔽₃` added | `a=−2`: `a²=4=2q`, `v₂=1≥1/2`; 7 points, `a=−3`, `a²=9=3q`; `a=0`; `a=−4`: `a²=16=4q`, `v₂=2≥1` | Holds in each; none |
| §RD.7.11 root valuations of `T² − aT + q` | `T²+3T+3` (`q=3`); `T²+4T+7` (ordinary) | polygon `(0,1),(1,1),(2,0)`: one slope, both roots `1/2`; `(0,1),(1,0),(2,0)`: valuations 1, 0 | Matches the statement and the third Check; none |
| §RD.7.11 hypothesis line: `f = 1`, `p ≥ 5` forces `a = 0` | `p = 3, 5` | `p∣a`, `a² ≤ 4p`: `p=3` allows `a=±3` (9 ≤ 12); `p=5` needs 25 ≤ 20, false | True exactly from `p ≥ 5`; none |
| Supplier contract line: hypotheses cover the use | Tau Ceti `isSupersingular_iff_dvd_frobeniusTrace` | §3.3: finite field `F`, elliptic `E`, `ringChar F ∣ frobeniusTrace E`; §RD.7.11: elliptic `E` over `𝔽_q`, `q = p^f` | Covered; none |
| C02: Nagata's theorem as cited at lines 5721, 5738 | headings of AdicCoefficientsAndComparisons L2 on `main` and at the head; EtaleCohomologyFoundations §G.2 | L2: 10 units on `main`, 11 sections at the head, none titled Nagata; §G.2 heading "Nagata compactification over a qcqs base" | Title belongs to §G.2; untouched text, C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.7.11 (proof sketch, step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (heading added by this pull request; on `main` Layer 3 has no numbered sections) | yes: over a finite field, `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` | the *Needs:* line omits it (C01) |
| Scope and ownership, "What it takes from TauCetiRoadmap" | EllipticCurves §3.3 | yes, at this head | yes, as above | none |
| From TauCetiRoadmap, EllipticCurves entry | EllipticCurves §3.3 | yes, at this head | yes, as above | none |

- Record: 8 layers at the merge base and at the head; 0 headings removed, retitled or added; 0 Lean declarations removed, added or restated. The change edits three citation lines and no statement.
- Source locators checked against a text: 0. No changed line cites a source, and no target of the seeded sample falls in the changed or affected lines.
- Library declarations opened at the pin: 1, `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`).
- Cross-roadmap citations resolved: 3 (table), all to EllipticCurves §3.3 at this head; and, for C02, AdicCoefficientsAndComparisons Layer L2 (`main` and head) and EtaleCohomologyFoundations §G.2.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean` (unchanged): 14 `sorry` warnings, no error, no `set_option`.
- Dependency check output: `depcheck: 24 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description against the head: the description has no entry for this folder, and its opening rule ("Citations elsewhere that name a single section's title or object now name that section") describes the three lines; no section, headline or supplier of this roadmap is removed or added. The other layer citations this README makes of roadmaps the pull request divides (AdicCoefficientsAndComparisons L2, ReductiveGroups Layers 1–3 and Layer 2) name no single section's title. The downstream-use check belongs to full reviews and was not repeated.
- Files changed outside the folder: 92 files against `main`, all under `TauCetiRoadmap/`, all in folders this pull request owns. The one other open pull request that changes this folder merges cleanly with this head.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the only object the change concerns, the supersingularity criterion over `𝔽_q`, is owned by EllipticCurves §3.3; nothing shared.

Source independence: changed passages only; 3 passages (the proof-sketch step, the scope clause and the supplier contract line) compared with 0 sources, since each is a section id beside a one-sentence statement of a standard criterion; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

## Not verifiable

- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): in untouched text and not among the texts held for this roadmap; not opened.

## Source issues

- none

## For the human reviewers

- none
