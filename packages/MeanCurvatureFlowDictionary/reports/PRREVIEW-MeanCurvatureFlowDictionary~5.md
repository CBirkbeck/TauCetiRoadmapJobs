# Review of MeanCurvatureFlowDictionary (pull request #6329 at c0977d2)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 27 lines changed since `77f6fb6` and of the pull request's title and description. The three small corrections of the previous review are repaired and the repairs hold: 1.4 and 4.1 now take immersions of manifolds without boundary, as Varifolds §3.2a requires, and the regularity clause of 5.6 is reduced to what the arrival time equation gives (H = 1/|∇u| where u is C² with ∇u ≠ 0). There is one small correction (one sentence of the description claims more than the README does) and two format notes carried from the previous review, none blocking. Nothing new is left for a human to decide beyond the two preprint-only sources.

## C01 — The description says no library or roadmap on main defines any of these objects apart from the Gaussian area; the README names several that are defined elsewhere

The description says "Apart from the Gaussian area in dimensions 1 ≤ k ≤ N, no library and no roadmap on main defines these objects." A reader takes from this that everything else in the list is new, but the README's own scope says otherwise under "Cited, not redefined" (lines 1502–1506): curve-shortening flow of embedded curves on surfaces, with its planar shrinkers and translators, is RiemannianGeometry R4.9.6 and R4.9.6b, "the case n = 1 of 1.1 and 2.5", and Tau Ceti's `TauCeti.Manifold.parabolicRescale` is the intrinsic counterpart of the parabolic rescaling of 1.2. The description's next sentences already account for the area measure of Varifolds §3.2a.

Text that would be right: "Apart from the Gaussian area in dimensions 1 ≤ k ≤ N (Varifolds §6.3b) and curve-shortening flow on surfaces, the case n = 1 of 1.1 and 2.5 (RiemannianGeometry R4.9.6 and R4.9.6b), no library and no roadmap on main defines these objects." The rest of the description (the list of contents, the four headline statements, the six suppliers, the dependencies paragraph, the summary block) agrees with this head.

## N01 — Two sections use a section their *Needs:* line does not list

Carried from the previous review, unchanged at this head. 4.4 states White's form of cyclicity in the terms of GeometricCurrents G4e and G4f, which its *Needs:* line (line 937) omits; 5.6 describes Lee–Zhu's domains as weakly mean convex "(6.1)", a forward reference its *Needs:* line (line 1127) omits. Each would be listed as used by the recorded form, or the commentary, only.

## N02 — A docstring of `Suggested.lean` still attributes the area-ratio bound to 1.5

Carried from the previous review, unchanged. The docstring of `entropy_le_div_of_measure_ball_le` (line 151) says "with the area-ratio bound of 1.5"; in the README the bound is that of Varifolds §6.3b, with 1.5 for n = 0 and n > N (4.1).

## Previous findings

The previous review, of `77f6fb6`, had no findings (no R-numbered point). Its small corrections and format notes at this head:

- C01 (description described an earlier head) — repaired: the description now has "Varifolds §6.3b, on main, states the Gaussian area for 1 ≤ k ≤ N; 1.5 cites it and extends…", lists GeometricCurrents in both places, and names 1.6, 2.6, 3.7, 5.6, limit flows and locally smooth convergence.
- C02 (5.6 regularity clause not at its locator) — repaired: "where u is C² with ∇u ≠ 0 and solves it, the level sets of u have H = −div(∇u/|∇u|) = 1/|∇u|"; the Lee–Zhu locator now covers only the two clauses it supports.
- C03 (1.4 and 4.1 without "no boundary") — repaired: "For an immersion f of an n-manifold without boundary into ℝ^N" (1.4) and "A smooth family of immersions F_t of an n-manifold without boundary" (4.1).
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.

No repair introduced a new problem.

## Verified sound

| statement | instances tried | values computed (README / source, supplier or Lean) | result | change |
|---|---|---|---|---|
| 5.6 arrival time, the reduced clause | ρ = u − t in the conventions' level-set equation; ball B̄_R(0), u = (R² − \|x\|²)/(2n) | ∂_tρ = −1 = \|∇u\| div(∇u/\|∇u\|) ⇒ −div(∇u/\|∇u\|) = 1/\|∇u\|; ball: ∇u = −x/n, div(−x/\|x\|) = −n/\|x\|, H = n/\|x\| = 1/\|∇u\|; conventions' witness sphere H = n/R agrees | holds | none |
| 5.6, the clauses left at the Lee–Zhu locator | LeeZhu2024 lines 34–43, 180–202 | §1: unique C^(1,1) solution on a smooth compact mean-convex domain; §2.1: separation of variables v = u − t, level sets of u are the flow; Thm 2.2(1): unique C^(1,1) viscosity solution, (2): non-fattening | locator supports what is attributed | none |
| 1.4 entropy of an immersion | Varifolds §3.2a opened on main; f(z) = z² on S¹; a manifold with boundary | §3.2a: Σ "without boundary", C¹ immersion, A_f = f_*vol_f; A_f = 2H¹⌞S¹, λ(f) = 2λ(S¹); with boundary A_f is no longer invoked | hypothesis now matches the supplier | none |
| 4.1 bounded area ratios of a family of immersions, headline 1 | same supplier hypothesis; plane; n = 0 | family (A_(F_t)) defined for each t under §3.2a's hypothesis; plane sup = 1; ω₀ = 1; the four Lean theorems are about measures and untouched | holds | N02 |

The rows of the previous review for the untouched statements stand as in the previous review, of `77f6fb6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | Varifolds §3.2a | yes (main) | yes: A_f for a C¹ immersion of a manifold without boundary; A_f = Hᵏ⌞f(Σ) for embeddings | hypothesis now carried |
| 1.4 | Varifolds §2.3 | yes (main) | yes: weight Hᵏ⌞Σ | unchanged |
| 4.1 | Varifolds §3.2a | yes (main) | yes | hypothesis now carried |
| 4.1 | Varifolds §6.3b | yes (main) | yes: Gaussian area for 1 ≤ k ≤ N, area-ratio bound Λ/ω_k | unchanged |
| 5.6 | none (5.3, 2.2 and 6.1 are this roadmap's) | — | — | 6.1 not in the *Needs:* line (N01) |

- Source locators checked against the text this round: 3 (Lee–Zhu §1, §2.1, Theorem 2.2), the locators of the changed passage of 5.6; the seeded sections 1.1, 1.6, 2.4, 3.1, 3.4, 4.2–4.4, 5.1, 5.3, 5.5, 6.1, 6.3 are untouched by the diff, and 4.1 and 5.6 were checked where the diff falls. The README flags no locator as unverified.
- Library declarations opened at the pin: none needed; the diff changes no Lean statement and names no library declaration.
- Cross-roadmap citations resolved on main: Varifolds §3.2a, §6.3b, §2.3; RiemannianGeometry R4.9.6, R4.9.6b (for C01); none missing. The worker's resolver lists no citation or Lean name found nowhere.
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing is changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else; the file is unchanged since `77f6fb6`, so the one-tactic probe and the `#check` comparison of the previous review stand.
- Pull request text: title and every sentence of the description's prose and summary block read against the head (contents list, four headlines, six suppliers and the `### From` headings, imports of `Suggested.lean`, 34 sections); one sentence overclaims (C01).
- No layer is added, removed or reordered by the diff; the arrangement comparison of the previous review stands.

Overlap check: read Varifolds, MinimalSurfaces and SingularRicciFlows (main) as in the previous review, and the overlap facts at this head (no open pull request changes this roadmap, no cited id dropped); shared: the Gaussian area of a measure, owned by Varifolds §6.3b for 1 ≤ k ≤ N and cited from there, with 1.5 owning only k = 0 and k > N; nothing else shared.

Source independence: changed passages only: 1 passage (the rewritten sentences of 5.6) compared with 1 source (Lee–Zhu §1, §2.1, Theorem 2.2), none shared beyond the equation and the phrase "unique C^(1,1) viscosity solution", which the mathematics forces; largest share Daniels-Holgate, 23 of about 180 locators; contents compared with Daniels-Holgate §§2–6: independent (as in the previous review; no layer changed).

Research link: Layers 1–4 are the vocabulary of the generic-flow theorems of Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) and of Lotay–Schulze–Székelyhidi (2024); Layer 5 that of Hershkovits–White (2020) and Lee–Zhu (2026); Layer 6 that of Haslhofer–Kleiner (2017) and Daniels-Holgate (2022). Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (Mem. AMS 1994): paywalled, recorded as uncertified; cited for attribution only and not opened.
- Lee–Zhu footnote 3 (cited in 2.3): the extraction of that page is OCR and the footnote's text is not legible in it.
- The description's sentence on AI assistance (the number of review and red-team rounds) is not something the folder shows; not checked.

## Source issues

- **Misprint** in LeeZhu2024 at §2.1, before Definition 2.3, p. 5: the source says the generalized cylinders S^(n−k)(√(2(n−k))) × ℝᵏ run over k = 0, …, n; it should be k = 0, …, n − 1, since k = n gives radius 0; affects nothing.

## For the human reviewers

- Two sources are preprints only: Lahiri (arXiv:1705.08789), cited for the equivalent formulations in 3.1, and Ilmanen's lectures (arXiv:2601.21952), cited for the subsolution form in 5.2–5.4. Every definition they support also has a refereed source.
