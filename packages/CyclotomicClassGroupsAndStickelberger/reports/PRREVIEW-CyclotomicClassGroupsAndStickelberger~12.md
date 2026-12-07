# Review of CyclotomicClassGroupsAndStickelberger (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `ffd6ddd`. Accepted: the six changed lines of §4.4 and of the PadicPeriodRings supplier contract only re-point citations of PadicPeriodRings from its former §1.4 and §2 to §§1.7–1.9 and §§2.1–2.8, and each new citation resolves, at this head, to the section that states `tateSen_H0`, `tateSen_H1` and `tateSen_character` with the hypotheses this roadmap quotes. No statement, layer or Lean declaration changes. There are no findings and no small corrections; two format notes, neither blocking; nothing is left for a human to decide beyond the usual approval.

## N01 — One replacement turned a locator into Tate's paper from "§4.1" into "§§4.1"

In the paragraph of §4.4 after the constant-target Hom decomposition (line 834), the source list now reads "Tate §3, Theorems 1–2, pp.176–177, and §§4.1, Theorem 3 and Corollary 2". That is a section of Tate's article, not of PadicPeriodRings, and it is a single section: restore "§4.1".

## N02 — The new ranges are wider than the sections that state the results (optional)

`tateSen_H0` and `tateSen_H1` for finite extensions of ℚ_p are stated in PadicPeriodRings §1.9 (§§1.7–1.8 are its inputs and are on its own *Needs* line), and the general-base forms and `tateSen_character` in §2.8, as this README's own contract paragraph says ("Its §2.8 supplies…", line 1291). The two *Needs* lines of §4.4 (lines 798 and 800), the Check (line 836) and the sentence on the completed-field input (line 844) could cite §1.9 and §2.8 alone; the present ranges are not wrong, since they contain those sections.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 Check: L=ℚ₃, L-dimensions of (H⁰,H¹) of C(i), "as in PadicPeriodRings §§1.7–1.9, 2.1–2.8" | i=0, i=1 | Supplier §1.9: H⁰=K, H¹=K·[log χ] at i=0 → (1,1); both 0 for i≠0 → (0,0). README: (1,1), (0,0) | agree | none |
| §4.4 Needs (line 798): `tateSen_H0`, `tateSen_H1`, norm-topology cochains | finite L/ℚ_p; general base | §1.9 states finite-K cases with norm topology on ℂ_p; §2.8 items 1–2 state general perfect-residue case; both names declared in the supplier's Lean file | resolves | none |
| §4.4 Needs (line 800) and line 844: `tateSen_character` from §§2.1–2.8 | η(I) infinite; η(I) finite; η unramified with η(Frob)=1+p | §2.8 item 3: H⁰=H¹=0 when η(I_K) infinite, one-dimensional when finite; README: "infinite-inertia branch… vanishing H⁰ and H¹" | agree | none |
| Supplier contract (line 1291): "§§1.7–1.9 supplies… Its §2.8 supplies… finite or virtually ℤ_p image" | former §1.4 vs head | Former §1.4 held tate_finiteCochainControl, tate_cocycleLimit and Tate's calculation; head §§1.7, 1.8, 1.9 hold exactly these. §2.8 item 3: image finite or containing open ℤ_p | faithful re-pointing | none |
| §4.4 constant-target comparison Check, G=μ_(p∞) (cites the changed passage) | G=μ_(p∞); G=ℚ_p/ℤ_p | dim G=1, dim Gᵛ=0, h=1: Hom(T_pG,C)=Lie(G)^∨⊗C(−1)=C(−1), one twist −1; ℚ_p/ℤ_p: dim 0, Hom = Lie(Gᵛ)⊗C = C | agree with README | none |
| §4.4 local algebraicity and weights (seeded sample; Conrad Appendix B) | ψ=χ_p over ℚ_p | Conrad: arithmetic Artin, exponents −n_τ, V_σ=C(w_σ), w_σ=n_i. χ_p: n=1, ψ(Art(u))=u⁻¹, weight 1. README Check: weight one, u⁻¹ | agree | none |

- Source locators checked against the text: 3 (brian-conrad: Definition B.1 at printed p.32, line 1421; Lemma B.2 at p.33, line 1454; Proposition B.3 at pp.33–34, lines 1472–1484; formula (B.1) line 1467). Of the seeded sample only §4.4 lies in changed text; the other fourteen sampled sections are untouched and unaffected and were not re-read.
- Cross-roadmap citations resolved: 6 changed citations of PadicPeriodRings, each read at this head (§1.7, §1.8, §1.9, §2.8 and the Layer 2 headings 2.1–2.8); no citation of the former §1.4 or §2 remains in the folder.
- Library declarations opened: `tateSen_H0`, `tateSen_H1`, `tateSen_character`, `residueInertia` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head (supplier declarations, unchanged by the pull request).
- Record: merge-base README against head: 9 layers, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean`: exit 0, 21 `sorry` warnings, no other warning or error. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated; the automatic checks all passed.
- Other open pull requests that also change this README (#4172, #4355, #4396, #4628, #4629, #4687) leave the six lines changed here as on `main`; within this folder the changes do not touch the same lines. The description names the first five as overlapping.
- Pull request text: the description's sentence that the reorganisation "updates the affected citations across the roadmaps" is all this folder's change is; nothing in the head of this folder contradicts the title or description. The downstream-use check belongs to a full review and was not run.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared (each imports sections of this roadmap by number, none of them §4.4, and the change moves no ownership).

Source independence: changed passages only; 3 passages of §4.4 compared with 1 source (brian-conrad, Appendix B), none shared beyond formula (B.1), which the mathematics forces; largest share sharifi, about 37 of roughly 100 locators by a text count; contents not compared (the diff adds, removes or reorders no layer); Tate 1967 could not be read.

Research link: the README's purpose is Stickelberger's theorem, the Herbrand–Ribet theorem (Ribet 1976, Theorems 1.1 and 1.3) and the vanishing of the ω⁻¹ component of the class group of ℚ(ζ_(p^r)); §4.4's local input is Tate's Hodge–Tate decomposition (Tate 1967) and Conrad's Appendix B. Rests on the README's summary and references.

## Not verifiable

- Tate, "p-Divisible Groups" (1967), §3 Theorems 1–2, pp.176–177, and §4.1 Theorem 3 and Corollary 2, pp.179–180, cited in the changed paragraphs of §4.4: the text is paywalled and recorded as uncertified; the locators are untouched by this change (apart from N01) and agree with the supplier's own citation of §3.3, Theorems 1 and 2, pp.176–177.

## Source issues

- none

## For the human reviewers

- none
