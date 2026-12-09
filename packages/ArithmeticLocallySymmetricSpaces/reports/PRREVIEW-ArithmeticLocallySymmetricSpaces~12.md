# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at ec19fa8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `dcd4f41`, together with the pull request's title and description. The previous review had no finding; its three small corrections are repaired (the build order and ownership list include ALS.4.14, ALS.4.15 and ALS.6.5; the supplier bookkeeping records AdelicAlgebraicGroups §4.2, KTheoryLowDegrees §11.6, ALS.5a.4 and ALS.F.7; ALS.6.5 cites CG18 Remark 9.3 and ALS.4.14 cites [Kos61]), and no repair introduced a problem. The title and description agree with this head for this roadmap. Accepted with one format note, not blocking; nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The new sentence in *Used from Tau Ceti roadmaps* (line 4796) now says "the additive group of a finite field", but the contract entry (line 5010) still reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`". KTheoryLowDegrees §11.6 concerns homomorphisms into `(k,+)`. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: the build order ends "ALS.4.11–4.15; ALS.5a.5–5a.6; ALS.5b.1–5b.9; ALS.6.1–6.5." and *Owned here* names Kostant's theorem "for split reductive groups", the `PGL₂` boundary vanishing at levels with stabilizers and the low-degree vanishing.
- C02 — repaired: Layer ALS.6 depends on "Layers ALS.0–ALS.4; ALS.5a.4"; Layer ALS.4 on "ALS.F.2, ALS.F.5 and ALS.F.7"; the AdelicAlgebraicGroups contract and the scope paragraph name §4.2; the scope paragraph names KTheoryLowDegrees §11.6.
- C03 — repaired: ALS.6.5 ends "([CG18, §9.1, Remark 9.3, p. 87])"; the route of ALS.4.14 reads "where Kostant's theorem holds ([Kos61])", and [Kos61] is in the References.
- N01 — partly repaired: the scope paragraph says "to the additive group of a finite field"; the contract entry still says "to a finite field of characteristic `p`". Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.6.5, Hecke polynomial identity (statement now carrying the CG18 locator) | `n=2, q=2`; `n=3, q=2` | `(1+t)(1+2t) = 1+3t+2t²` vs `1, [2,1]=3, 2·[2,2]=2`; `(1+t)(1+2t)(1+4t) = 1+7t+14t²+8t³` vs `1, 7, 2·7, 8·1` | agrees |
| ALS.6.5 against CG18 Remark 9.3 | CG18 line 3981–3988; running head line 3958 | source: `GL(3)/ℚ` and `GL(2)` over CM quartic, congruence subgroup property gives `(H¹)_𝔪 = 0`; printed page 87; inside §9.1 (lines 3931–4114) | locator correct |
| AdelicAlgebraicGroups §4.2 contract (new) | `SL₃/ℚ`, `SL₂/F` CM quartic, `S = ∞`; `G_m`; `PGL_n` | `SL₃(ℝ)`, `SL₂(ℂ)²` noncompact, simply connected, absolutely almost simple: hypotheses of *strong-approximation-sufficiency* met; `G_m`, `PGL_n` not simply connected, excluded | contract matches §4.2 at this head |
| KTheoryLowDegrees §11.6 sentence (new, scope paragraph) | §11.6 on `main` | characters `Γ → (k,+)`, `n=3/ℚ` or `n=2` CM quartic, `p > n` unramified, congruence neighbourhood in the kernel; same in the README sentence | matches (contract entry: N01) |
| Build order with ALS.4.14, 4.15, 6.5 | each *Needs* line | 4.14: ALS.4.5, F.5, F.7; 4.15: ALS.4.12 and earlier units of ALS.1–4; 6.5: ALS.6.2, 4.10, 4.9, 3.3, 1.5, 0.7, 5a.4 — all earlier in the listed order | order valid |
| Layer ALS.4 and ALS.6 *Dependencies* | needs of the units in each layer | ALS.4.14 needs F.7 (now listed); ALS.6.5 needs ALS.0.7 and ALS.5a.4 (now "ALS.0–ALS.4; ALS.5a.4") | complete |

The rows for the untouched statements stand as in the previous review, of `dcd4f41`.

- Source locators checked against the text: 1 (CG18 Remark 9.3: section, printed page, content).
- Cross-roadmap citations resolved: AdelicAlgebraicGroups §4.2 (*strong-approximation-sufficiency*, at this pull request's head, whose change to that README since `dcd4f41` does not touch §4.2's statements) and KTheoryLowDegrees §11.6 (on `main`).
- Record kept: against the merge base, 0 headings removed, 3 added, 9 layers unchanged; the ten removed lines are list and dependency lines, each extended.
- Files: 37 changed in the pull request, all `README.md` of its listed roadmap folders; none outside them.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`. The automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged): exit 0, two warnings, both `declaration uses 'sorry'`. The diff changes no Lean statement and none of the three signatures.
- Seeded sample: none of the seven targets lies in a changed passage; "Neat-component group cohomology" (ALS.1.5) is a need of ALS.6.5 and its statement is unchanged.
- Pull request text: title and description read against this head. For this roadmap they state three new units (§ALS.4.14, §ALS.4.15, §ALS.6.5), KTheoryLowDegrees cited for the first time, README files only (37), no Lean change, no supplier statement changed or renumbered: each agrees with the head. The description is cut in the quote; what follows the cut was not read.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing newly shared: strong approximation is owned by AdelicAlgebraicGroups §4.2 and character factorization by KTheoryLowDegrees §11.6, both cited. The eight open revisions conflict with this pull request only in other folders, and the description states the order.

Source independence: changed passages only; 4 passages compared with 1 source (the ALS.6.5 locator sentence, the two KTheoryLowDegrees sentences and the new ownership clause beside CG18 Remark 9.3), none shared; largest share ACC+23, 71 of 253 bracketed locators as counted at `dcd4f41` (two locators added since); no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961) as used for boundary cohomology by Harder–Raghuram (2015). Rests on the README's sources and on CG18 and HR15, read.

## Not verifiable

- [Kos61] (Annals of Mathematics, 1961) was not opened: the new citation in ALS.4.14 carries no theorem number and repeats the one ALS.4.5 already gives.

## Source issues

- none

## For the human reviewers

- none
