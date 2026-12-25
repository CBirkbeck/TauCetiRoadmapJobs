# Review of ExponentialRieszBasesAndKadec (pull request #3378 at 14d7848)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 75 lines changed since 339fbfe, which add credits to six outside Lean developments and the `core = true` key; no statement, route or Lean declaration changed. Each new sentence about PaperLib, formal-papers-2024, lean-CKMA and hgt was checked against the named file and declaration and holds, including the constants. There are two small corrections (one carried from the previous review, one on the form of two `*Needs:*` lines) and two format notes, none blocking; three points are left for the human reviewers.

## C01 — The route of 1.1 is not "the same route" as Heil's, and his proof of (d) ⇒ (a) is on p. 78

Carried from the previous review; the sentence stands unchanged in 1.1 (README line 73): "the statement here allows any index type, with the same route". Heil's proof of (d) ⇒ (a) of Theorem 11.9 (p. 78) starts from an orthonormal basis indexed like the given sequence and defines `S x = ∑ ⟨x, eₙ⟩ xₙ`; for an arbitrary index type no Hilbert basis indexed by `ι` is available before the theorem is proved, and the README's route rightly builds the synthesis operator on `ℓ²(ι)` and takes the polar decomposition instead. A reader who opens Heil to follow "the same route" finds a different argument that does not cover the stated generality.

Smallest change: replace "with the same route" by a clause such as "Heil's proof of (d) ⇒ (a) (p. 78) starts from an orthonormal basis indexed by the same sequence; for a general index type the route below constructs it", and let the range "(pp. 75–77)" in the References read "(pp. 75–78)".

## C02 — Two `*Needs:*` lines cite sections of SamplingAndDiscreteFourierAnalysis without a section sign

The `*Needs:*` line of 4.1 (line 430) reads "SamplingAndDiscreteFourierAnalysis 6.1 (`IsBandLimited`), 6.2", and that of 4.2 (line 455) "SamplingAndDiscreteFourierAnalysis 6.1". The repository's tools read an id that carries no sign of its own after a bare opener as possibly this roadmap's own, and would drop it without warning if this roadmap ever gained a section of that number, losing the supplier edge. Nothing is lost today (this roadmap has no Layer 6, and both sections exist on main: 6.1 "Band-limited functions and sampling sums", 6.2 "The energy identity"), so this does not block.

Smallest change: write "SamplingAndDiscreteFourierAnalysis §§6.1 and 6.2" in 4.1 and "SamplingAndDiscreteFourierAnalysis §6.1" in 4.2, keeping the parenthesised names after the list.

## N01 — The references do not list the primary papers

Carried from the previous review, unchanged at this head: the headline theorems are credited only through a 2026 preprint and a 2023 survey. Kadec's 1964 note, Ingham's and Paley–Wiener's originals and Young's book would be useful entries, cited by locator.

## N02 — The new credit sentences describe the state of outside repositories and will date

"No `sorry`", "Landau's density bounds are stated there with `sorry`" and "new here" (Layer 2, line 181; Prior formalization) are true of the repositories as read for this review, but describe a moment. They would stay true longer as "at the time of writing" facts kept only in the Prior formalization paragraph, or with the word "new" replaced by what differs (the constants, the endpoint `L = 1/4`, the Banach-space form).

## Previous findings

The previous review, of 339fbfe, had no finding. Its small correction and format note:

- C01 — not repaired: "the statement here allows any index type, with the same route" (line 73); References still "(pp. 75–77)". Written again above as C01.
- N01 — not repaired: References list [AA], [B], [H], [JS] only. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1, new sentence (PaperLib proves the equivalence) | `exists_isRieszBasis_iff_exists_hilbertBasis_equiv` opened; `IsRieszBasis`, `IsRieszSequence` opened | LHS `∃ A B`, `0 < A ≤ B`, two-sided bounds on finitely supported `c`, dense span; RHS `∃ e V, v i = V (e i)` | is 1.1; true as written |
| 1.2, new sentence (Hilbert-space Riesz-basis consequence) | `IsRieszBasis.of_perturbation_synthesis_bound` at `μ = 0`, `lam = r` | condition `r < 1`; bounds `A(1 − r)²`, `B(1 + r)²` | equals the Riesz constants 1.2 gives; hypothesis is a Riesz basis, not dense span: true |
| Layer 2, new sentence and PaperLib bullet | PaperLib on `[0, T′]`, `T′ = 2T`; `γ = 1`, `γT = 3.2, 6, 6.09, 6.2, 10` | lower `(2T′/π)(1 − (2π/(T′γ))²) = (4T/π)(1 − π²/(γT)²)`; upper `4√2(2T′ + 4π/γ)/π = (4√2/π)(4T + 4π/γ)`, factor 1.8006; 2.2 vs PaperLib: 0.280/0.147, 5.626/5.545, 5.689/5.691, 5.761/5.867, 6.987/11.476 | constants as stated; neither lower constant dominates (crossover `γT = π⁴/16 ≈ 6.09`) |
| hgt bullet | `ingham_inequality`, `inghamConst` opened | `(4T/π)(1 − ∑_{n≥0} 2/(b²(n+1)² − 1))`, `b = 2Tg/π`, hypothesis `π < Tg`, integral over `−T..T` | as stated |
| 3.1, new sentence (PaperLib for `L < 1/4`) | `kadec_synthesis_perturbation_bound` with `x j = j`, Bessel bound `2π` | RHS `(1 − cos δπ + sin δπ)·√(2π)·(∑|c|²)^{1/2} = (1 − cos πL + sin πL)‖∑ cₙ e_n‖` | is 3.1 for `0 ≤ L < 1/4` (hypothesis `δ < 1/4` strict) |
| 3.2, new sentence | `isRieszBasis_kadec_quarter`; lean-CKMA `kadec_oneQuarter` | bounds `2π(cos δπ − sin δπ)²`, `2π(2 − cos δπ + sin δπ)²` on `Icc (−π) π`; CKMA concludes `IsL2RieszBasis` with no constants | same bounds as 3.2; CKMA without bounds: true |
| 3.3, new sentence | lean-CKMA `kadec_oneQuarter_sharp` | `∀ c > 1/4, ∃ samples, |samples k − k| < c ∧ ¬ IsL2RieszBasis` on `[−1/2, 1/2]` | does not give `L = 1/4`; 3.3's family has `|λₙ − n| = 1/4`: true |
| formal-papers-2024 bullet | `isRieszBasis_expUnitLp_kadec_quarter` | bounds `(cos δπ − sin δπ)²`, `(2 − cos δπ + sin δπ)²` on `L²(0, 1)` | equal 3.2's bounds divided by `2π`, as [AA, Theorem 1.1] |

The rows for the untouched statements stand as in the previous review, of 339fbfe.

- Outside declarations opened (repository main branches, read for this review): 10 files, 11 declarations; each named file exists and each named declaration is in it; `sorry` count 0 in nine files, 2 in lean-CKMA `NonuniformSampling.lean` (both Landau bounds), as the README says. Licence files: Apache-2.0 in formal-papers, formal-papers-2024 and lean-CKMA; none found in hgt, as the README says.
- Counts in the Prior formalization paragraph: six developments listed; three with Ingham-type inequalities (PaperLib, the Meyer-spaces repository, hgt).
- `Suggested.lean` is unchanged since 339fbfe; it elaborates with nine `sorry` warnings and nothing else.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 134 roadmaps, 643 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No fingerprint change. No change outside the folder against the base.
- `metadata.toml`: `topic = "math.CA"`, `core = true`; the roadmap is analysis, so the key is right.
- Cross-roadmap citations of the changed passages: none (the sections 1.1–3.3 that gained a sentence cite no other roadmap on their `*Needs:*` lines). SamplingAndDiscreteFourierAnalysis §§6.1, 6.2, 6.4 resolved again on main for C02.
- Pull request text against this head: the description's Prior work paragraph names the same six developments, declarations and files as the README; no sentence contradicted.
- Overlap check: read SamplingAndDiscreteFourierAnalysis, PowerSpectraAndWienerKhinchin, BanachSpaceTheory; shared: band-limited functions, owner SamplingAndDiscreteFourierAnalysis §6.1 (cited here); the summable small perturbation theorem, owner BanachSpaceTheory §3.1 (cited; 1.2 is a different hypothesis). The diff adds no object.
- Filed text: none found.

Source independence: changed passages only; 8 added passages compared with the docstrings of 11 declarations in 4 outside repositories, none shared; largest share [AA], 6 of 14 locators, unchanged; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 3–4 state Kadec's 1/4 theorem (1964) and its sharpness, which Alemany–Asipchuk 2026 extend to unions of intervals and Bailey 2010 to several dimensions; Layer 2 is Ingham's inequality as surveyed by Jaming–Saba 2023; rests on the README's sources, read.

Scope: mainstream mathematics — Kadec's theorem: Bailey, J. Math. Anal. Appl. 367 (2010); Ingham: Jaming–Saba, Adv. Pure Appl. Math. 15 (2024); Riesz bases and Paley–Wiener stability: Heil, A Basis Theory Primer, Birkhäuser 2011. Venues verified in the Crossref records of the published versions; the README cites their arXiv or manuscript versions. No cited author or repository owner is the pull request's author.

## Not verifiable

- The outside repositories were read at their main branches on the day of this review, not at the snapshots the description names; "no `sorry`" for PaperLib as a whole was checked in the five files cited only.
- atlas-lean and the Meyer-spaces repository (bullets unchanged by this diff apart from dropped commit ids) were not opened, as in the previous review.
- The sources [AA], [B], [H], [JS] were not read again: the diff changes no locator.

## Source issues

- none

## For the human reviewers

- Scope: the source with most locators, [AA] (arXiv:2611.33606v1), is an unrefereed preprint of November 2026 carrying an AI-assistance declaration; the theorems it is cited for are classical (Kadec 1964, Young's book), which the README does not cite.
- Prior formalization: PaperLib (`google-deepmind/formal-papers`, Apache-2.0) already proves 1.1, 3.1 for `L < 1/4` and 3.2 with the same bounds (README lines 507–528); whether these stay targets to be proved afresh or are ported is not decided in the README.
- Licence: `Suggested.lean` shares the names `IsRieszBasis` (PaperLib, atlas-lean, the Meyer-spaces repository; different signatures) and nearly `kadec_one_quarter` (lean-CKMA `kadec_oneQuarter`); hgt has no licence file and atlas-lean's is given only as "its own"; the README says nothing is taken from them.
