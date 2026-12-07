# Review of CyclotomicClassGroupsAndStickelberger (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of 12 changed lines since `a7a9df2`. Accepted: the six changed lines of §4.4 and of the PadicPeriodRings supplier contract narrow the citations of PadicPeriodRings from §§1.7–1.9 and §§2.1–2.8 to §1.9 and §2.8, the sections that state `tateSen_H0`, `tateSen_H1` and `tateSen_character`, and restore the locator "§4.1" into Tate's article; both format notes of the previous review are thereby taken up. No statement, layer or Lean declaration changes. There are no findings, no small corrections and no format notes; nothing is left for a human to decide beyond the usual approval.

## Previous findings

The previous report had no findings (R) and no small corrections; its two format notes are accounted for here.

- N01 — repaired: line 834 now reads "Tate §3, Theorems 1–2, pp.176–177, and §4.1, Theorem 3 and Corollary 2, pp.179–180".
- N02 — repaired: the two *Needs* lines of §4.4 (lines 798, 800), the Check (line 836), the completed-field sentences (lines 834, 844) and the contract paragraph (line 1291) cite PadicPeriodRings §1.9 and §2.8 only.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 Check: L=ℚ₃, L-dimensions of (H⁰,H¹) of C(i), "as in PadicPeriodRings §§1.9, 2.8" | i=0, i=1 | Supplier §1.9: H⁰=K, H¹=K·[log χ] at i=0 → (1,1); both 0 at i≠0 → (0,0). README: (1,1), (0,0) | agree | none |
| §4.4 Needs (line 798): §§1.9, 2.8, `tateSen_H0`, `tateSen_H1`, norm-topology cochains | finite L/ℚ_p; general perfect residue field | §1.9 states the finite-K cases with the norm topology on ℂ_p; §2.8 states the general-base extension and lists both names in its API | resolves | none |
| §4.4 Needs (line 800) and line 844: `tateSen_character` from §2.8 | η(I) infinite; η(I) finite | §2.8 API and supplier Lean statement: H⁰=H¹=0 when the inertia image is infinite, one-dimensional when finite. README: infinite-inertia branch has vanishing H⁰, H¹ | agree | none |
| Supplier contract (line 1291): "§1.9 supplies … for finite extensions of ℚ_p … Its §2.8 supplies … finite or virtually ℤ_p image" | hypothesis on the image | Supplier Lean hypothesis: range finite, or an open subgroup of the range homeomorphic to ℤ_p. README: finite or virtually ℤ_p | agree | none |
| Line 834: splitting uses vanishing of H⁰(G_L,C(1)) and H¹(G_L,C(1)), "from PadicPeriodRings §2.8" | twist i=1; untwisted i=0 | §2.8: i=1≠0 gives H⁰=H¹=0; i=0 gives H¹ one-dimensional, so untwisted vanishing would be false; README says none is used | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved: the 6 changed citations of PadicPeriodRings, read at this head against its §1.9 (heading "Tate cohomology and the cyclotomic Banach calculation") and §2.8 (heading "Tate–Sen cohomology and the character criterion"); no citation of §§1.7–1.9, §§2.1–2.8 or of the former §1.4 or §2 remains in the folder.
- Supplier declarations opened: `tateSen_H0`, `tateSen_H1`, `tateSen_character` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head; the supplier's changes since `a7a9df2` lie in its Layers 3–5 and do not touch §1.9 or §2.8.
- Source locators: none changed apart from the restored "§4.1" of Tate (1967), which is recorded as uncertified; of the seeded sample no section lies in changed text, and none was re-read.
- Record: merge-base README against head: 9 layers, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 53 roadmaps, 237 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean`: exit 0, 21 `sorry` warnings, no other warning or error. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated. The automatic checks all passed.
- Overlaps: no id this README cites is dropped by an open pull request and none is defined only by an open revision; the other open pull requests that conflict with this one do so in other folders' files, and the description states the order (this renumbering first, the others rebased).
- Pull request text: the description's sentence that the reorganisation "updates the affected citations across the roadmaps" covers this folder's whole change; nothing at this head of the folder contradicts the title or description.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared (the change moves no ownership and touches only citations of PadicPeriodRings).

Source independence: changed passages only; the 6 changed lines alter section numbers of a supplier roadmap and one locator, no prose, so 0 passages were compared with 0 sources; largest share sharifi, about 37 of roughly 100 locators by a text count; contents not compared (the diff adds, removes or reorders no layer); Tate 1967 could not be read.

Research link: the README's purpose is Stickelberger's theorem, the Herbrand–Ribet theorem (Ribet 1976, Theorems 1.1 and 1.3) and the vanishing of the ω⁻¹ component of the class group of ℚ(ζ_(p^r)); §4.4's local input is Tate's Hodge–Tate decomposition (Tate 1967) and Conrad's Appendix B. Rests on the README's summary and references.

## Not verifiable

- Tate, "p-Divisible Groups" (1967), §3 Theorems 1–2, pp.176–177, and §4.1 Theorem 3 and Corollary 2, pp.179–180, cited in the changed paragraph of §4.4: paywalled and recorded as uncertified; only the section sign of the locator changed.

## Source issues

- none

## For the human reviewers

- none
