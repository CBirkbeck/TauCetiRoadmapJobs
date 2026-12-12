# Review of MacdonaldParkingFunctions (pull request #5348 at 3c7cd8b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one changed sentence repairs the format note of the previous review and is true: neither the joint inversion of q and t nor the t-only inversion alters the rule that a bracket leaves the outer coefficients alone. There is one small correction, about the pull request's description, not blocking. The Garsia–Haiman–Tesler locators still could not be read; that, a licence question and a credit question are left to the human reviewers.

## C01 — The description speaks only of the last one-sentence change, not of the pull request

A reader of the description learns that the change is "README only" and that "Suggested.lean and metadata remain unchanged". That is true of the last commit, but the pull request as a whole adds a new roadmap folder: `TauCetiRoadmap/MacdonaldParkingFunctions/README.md` (527 lines), `Suggested.lean` (83 lines, 14 declarations) and `metadata.toml`, none of which is on main. A sentence in front would make the text right, for instance: "Adds the new roadmap MacdonaldParkingFunctions (README, Suggested.lean, metadata); it revises no roadmap on main. Latest change: …".

## Previous findings

- R (none) — the previous review, of `d1d1a5c`, carried no finding.
- N01 — repaired: "Neither changes the rule that a bracket fixes the outer F coefficients." (line 88); the sentence now covers both inversions named in the two lines before it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| "Neither changes the rule that a bracket fixes the outer F coefficients" (line 88) | `(q·p_2)[tX]`; joint inversion of the result | bracket: `q·t²·p_2` (not `q²t²p_2`); after `q↦q⁻¹,t↦t⁻¹`: `q⁻¹t⁻²p_2 = (q⁻¹p_2)[t⁻¹X]`, outer `q⁻¹` again untouched | true for the joint inversion | none |
| same sentence, t-only inversion, in `Htilde_μ=t^n(μ)J_μ[X/(1−t⁻¹);q,t⁻¹]` | μ=(2) | `J_(2)` t-inverted: `½(1−t⁻²)(1−q)p_2+½(1+q)(1−t⁻¹)²p_1²`; bracket `p_k↦p_k/(1−t^(−k))` leaves outer factors: `½(1−q)p_2+½(1+q)p_1² = s_2+q·s_11` | true; the expected `Htilde_(2)` | none |
| `Exp[±zX]` identities of the next line (cited by the paragraph) | degree 2 | `h_2=(p_1²+p_2)/2`; `p_k↦−z^k p_k` gives `(z²p_1²−z²p_2)/2 = (−z)²e_2` | match | none |

The rows of the previous review for the untouched statements stand as in that review, of `d1d1a5c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (the changed paragraph) | SymmetricFunctions §§1.4, 4.3–4.5 | yes, on main: §1.4 "The completion and generating series", §4.3 "Plethysm", §4.4, §4.5 "The plethystic exponential" | yes, as in the previous review | the changed sentence itself cites no roadmap |

- Changed passage: one sentence (README line 88); no statement, section number, supplier citation or Lean declaration changed. `Suggested.lean` and `metadata.toml` are identical to `d1d1a5c`.
- Seeded sample (§§1.1, 1.2, 2.1, 2.1a, 2.2, 2.3): none of these sections is touched by the change; nothing to check again.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 58, 63, 68, 76), nothing else.
- Automatic checks: every check passed; the bare `import Mathlib` is noted and not raised.
- Supplier headings opened on main: SymmetricFunctions §§1.4, 4.3, 4.4, 4.5; DAHAQuantumInvariants §1.2.
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials, SymmetricFunctions, DoubleAffineHeckeAlgebras; shared object `J_μ`, owner DAHAQuantumInvariants §1.2, cited; `Htilde_μ`, nabla, the parking carriers and the shuffle theorems are owned here only. No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only: 1 passage (the sentence of line 88) compared with 1 source (Carlsson–Mellit §2.1, as read in the previous review), none shared; largest share Carlsson–Mellit, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. GHT could not be read.
- Research link: The endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), refining the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character of Haiman (2002); rests on the README and on Carlsson–Mellit §§1–2.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: the printed pages (pp. 1–2 for (I.1), p. 9 for (1.8)) and what (I.1), (1.8), (I.7)–(I.8), (1.10), (1.12), Propositions 1.4–1.5 and Theorems 1.2, 2.1 and 4.2 state. The sources service does not classify the journal's host and finds otherwise only a paywalled copy (untouched by this change).
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here (untouched by this change).

## Source issues

- none

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README, Sources and credits); the sources service does not classify that host, so its locators, including printed pp. 1–2 and p. 9, are unchecked.
- Not tested: Macdonald, Ch. VI, p. 362, Example 2 (README line 344) could not be read; the one-row coefficient was checked by computation for n=2 only.
- Credit: the README's authorship paragraph (end of Sources and credits, line 525) names a drafting tool beside the author; whether that line stays is for the project to decide.
