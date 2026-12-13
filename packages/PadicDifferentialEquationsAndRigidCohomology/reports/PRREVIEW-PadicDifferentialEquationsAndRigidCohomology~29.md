# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. Both changed lines replace a citation of EllipticCurves Layer 3 with EllipticCurves §3.3, in step 1 of the proof sketch of §RD.7.11 and in the supplier contract under "From TauCetiRoadmap". §3.3 exists at this head, where the same pull request divides that layer into sections. It states the criterion used ("supersingular if and only if `p` divides the Frobenius trace", over a finite field) under hypotheses that cover §RD.7.11, and the pinned Tau Ceti proves it. No finding; two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The scope paragraph still cites EllipticCurves Layer 3 for the criterion that the two changed lines now cite as §3.3

The pull request divides EllipticCurves Layer 3 into §§3.1–3.6, and its description says that citations naming a single section's object now name that section. In the paragraph "What it takes from TauCetiRoadmap" under Scope and ownership (line 14110), the citation "EllipticCurves Layer 3 for the criterion 'supersingular if and only if `p` divides the trace'" names the object of §3.3 alone. It still resolves, but it now cites the same fact in a different way from §RD.7.11 and the supplier contract. "EllipticCurves §3.3 for the criterion …" would make the three citations agree.

## C02 — Untouched text: README, §RD.7.11, *Needs:* line (line 13545) omits EllipticCurves §3.3, which step 1 of its proof sketch uses

The *Needs:* line lists only Tau Ceti `WeierstrassCurve.frobeniusTrace` and §RD.1.60, so an implementer who reads the line does not learn that the first step rests on a supplier section. The supplier contract (line 14389) says §3.3 is "Used in §RD.7.11". The omission predates this change. Would "EllipticCurves §3.3 *The ordinary/supersingular dichotomy*" be added to the line?

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`; finite field, `ExpChar F p`, elliptic `W`). Naming it in step 1 or under "From Tau Ceti" would point an implementer straight to it.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| EllipticCurves §3.3, cited on both changed lines: over `𝔽_q`, supersingular ⇔ `p ∣ a` | `y²=x³+x`/`𝔽₃`; `y²=x³+1`/`𝔽₇`; `y²+y=x³+x`/`𝔽₂`; `y²+y=x³`/`𝔽₄` | 4, 12, 5, 9 points; `a = 0, −4, −2, −4`; char 3 `j=0=1728` SS; `𝔽₇`, `j=0`, `7≡1 (3)` ordinary; char 2 `j=0` SS | Criterion and geometric predicate agree in all four; none |
| The same, against `a = 0` (the wrong variant §3.3 warns against) | `y²+y=x³+x` over `𝔽₂` | `a = −2 ≠ 0`, yet `2 ∣ −2` and the curve is supersingular | `a = 0` fails at `p = 2`; divisibility is right; none |
| §RD.7.11: SS ⇒ `a² ∈ {0,q,2q,3q,4q}`, `v_p(a) ≥ f/2` | `q = 2, 3, 3, 4`: curves above and `y²=x³−x+1`/`𝔽₃` | `a=−2`: `a²=2q`, `v₂=1`; `y²=x³−x+1`: 7 points, `a=−3`, `a²=3q`; `a=0`; `a=−4`: `a²=4q`, `v₂=2 ≥ 1` | Waterhouse's list holds in each case; none |
| §RD.7.11 root valuations of `T² − aT + q` | `T²+3T+3` (`q=3`); `T²+4T+7` (ordinary) | polygon `(0,1),(1,1),(2,0)`: one slope, both roots `1/2`; `(0,1),(1,0),(2,0)`: valuations `1, 0` | Agree with the statement and the third Check; none |
| §RD.7.11 hypothesis: `f = 1`, `p ≥ 5` forces `a = 0` | `p = 3, 5` | `p ∣ a`, `a² ≤ 4p`: `p = 3` allows `a = ±3` (`9 ≤ 12`); `p = 5` needs `25 ≤ 20`, false, so `a = 0` | Holds exactly from `p ≥ 5`; none |
| Supplier contract line: hypotheses cover the use | Tau Ceti `isSupersingular_iff_dvd_frobeniusTrace` | binders `[Finite F] [ExpChar F p] (W) [W.IsElliptic]`; §RD.7.11: elliptic `E` over `𝔽_q`, `q = p^f` | Covered; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.7.11 (proof sketch, step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (the same pull request adds the heading; on `main` Layer 3 has no numbered sections) | yes: over a finite field, supersingular ⇔ `ringChar F ∣ frobeniusTrace`, for elliptic `E` | the *Needs:* line omits it (C02) |
| From TauCetiRoadmap, EllipticCurves entry | EllipticCurves §3.3 | yes, at this head | yes, as above | Layer 3 remains a valid id |

- Record: 8 layers at the merge base and at the head; 0 headings removed, retitled or added; 0 Lean declarations removed, added or restated. The change edits two citation lines and no statement.
- Source locators checked against a text: none. Neither changed line cites a source, and the seeded sample names only kinds of statement, none of which falls in the changed lines.
- Library declarations opened at the pin: `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`) and `WeierstrassCurve.IsSupersingular` (`TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular.lean`: torsion over the algebraic closure is trivial).
- Cross-roadmap citations resolved: 2 (table), both to EllipticCurves at this head. The same pull request adds §3.3, so the citation lands with it. The open revisions that also change this folder still read "Layer 3" on those lines and do not touch them.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean` (unchanged): 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 35 roadmaps, 166 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Title and description against the head: 87 README files changed against `main`, as the description says. Its sentence on citations that name a single section explains this folder's two changed lines, with the one missed instance in C01. No section, headline or supplier of this roadmap is removed or added. The downstream-use check belongs to full reviews and was not repeated.
- Files changed outside the folder: only the roadmap folders the brief names as this pull request's own. The other open pull requests that change this folder (two revisions) do not conflict with it here.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the only object the change concerns, the supersingularity criterion over `𝔽_q`, is owned by EllipticCurves §3.3, and CrystallineCohomology consumes it from there too; nothing shared.

Source independence: changed passages only; 2 passages (the proof-sketch step and the supplier contract line) compared with 0 sources, since both consist of a section id and a one-sentence statement of a standard criterion; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights after Kedlaya's slope filtration, local monodromy and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of the slope bounds, after Waterhouse (1969). Rests on the README.

## Not verifiable

- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): untouched by the change and not in the sources cache; not opened.

## Source issues

- none

## For the human reviewers

- none
