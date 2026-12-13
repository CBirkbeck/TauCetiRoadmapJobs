# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The five rewritten citations (§4.31, §6.3, §8.5 and the Dependencies of Layers 6 and 8) now name EllipticCohomology E5.1 and E2.2–E2.3. At this head, E5.1 constructs the stable J-homomorphism bo→bgl₁(S), and E2.2 and E2.3 hold what were items 2 and 3 of Layer 2, so each citation means what it meant before. I also checked the seeded target §4.31 against its sources and resolved every supplier citation in the changed lines. No finding. There is one small correction and two format notes, none blocking. The only point for the humans is that the source with the largest share of locators could not be read.

## C01 — Untouched text: the README keeps 21 supplier gaps inherited from `main`

These are in the README's *Needs* lines (for example §4.31, §6.3, §8.5 and §8.6) and in `## Exact supplier contracts`, under "From TauCetiRoadmap.EllipticCohomology" and its neighbours. The merge base has the same 21 distinct `gap:` tokens and "must provide" contracts. This pull request moves none of them: the changed lines in §6.3, §8.5 and the Dependencies of Layers 6 and 8 keep `gap:all-height-morava-realization` exactly where it was. For a separate pull request, the repair is the same for each gap: state it as a new section at the end of the named layer of its supplier (or here, when the supplier cannot own it), then cite that section.

## N01 — The same EllipticCohomology units are now cited in two forms

The changed lines cite "E5.1" and "E2.2–E2.3". Untouched citations of the same objects keep the older forms:
- §4.32's *Needs* (line 1100) and the scope paragraph (line 2265, "EllipticCohomology E5 owns the stable J-homomorphism") cite the J-homomorphism by layer.
- The EllipticCohomology contract (line 2454) cites "E2 items 2–3".

All of these resolve, but a reader may take them for different units. It would help to use one form, for example "E5.1" for the J-homomorphism and the units spectrum.

## N02 — Untouched text: locators carry line numbers of text extractions

The README has 203 locators of the form "<source id> line N" on 136 lines. For example, §4.31 has "(thom line 400, §3, Definition 3.1, …; akq line 186, §2.1, pp.5–6, …)". These point into files that readers do not have. Every such locator also gives a theorem, section or page, so dropping "line N" loses nothing.

## Verified sound

Previous findings: the previous review of this folder had no finding. Its two untouched-text remarks, on the inherited gaps and on extraction line numbers, are not repaired, because that text is untouched; they are C01 and N02 above.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.31 *Needs* → EllipticCohomology E5.1 (J-homomorphism) | Möbius class; p=2 | π₁BO=ℤ/2→π₀GL₁S={±1}: Möbius↦−1=1−2; Thom over S¹, monodromy −1: π₀=ℤ/2=𝔽₂ | E5.1 supplies the sign map; consistent with HF₂ |
| §4.31 statement, p-complete (sample) | p=2, 3; connected cover | p=3: 1−3=−2∈ℤ₃^×, π₀=ℤ₃/3=𝔽₃; Ω²S³⟨4⟩ has π₀=π₁=0, π₂=ℤ/2, so π₀ Thom=ℤ_p | agrees with thom Theorems 5.1, 5.7 |
| §4.31, integral sign map | localization at 3 | Ω²S³: −1 a 3-local unit, π₀=ℤ_(3)/2=0; cover: H^even(S³⟨3⟩;ℤ_(3))=0, twist null, π₃⊇ℤ/3≠π₃Hℤ_(3)=0 | "after 2-localization" is needed and is stated |
| §4.31 Check on S³⟨4⟩ | target K(ℤ,3) and K(ℤ_p,3) | π₄=π₄S³=ℤ/2, π₂=π₃=0; with K(ℤ_p,3): π₂F=coker(ℤ→ℤ_p)=ℤ_p/ℤ≠0 | Check true |
| §6.3 *Needs* → E2.2–E2.3 | h=1, k=𝔽_p; h=2; n=3 | E2.2: π₀=W(𝔽_p)=ℤ_p; h=2: W(k)[[u₁]]; n=3 lies outside E2.2, covered by the inherited gap in the same clause | same as merge base "Layer 2 items 2–3" (items 2, 3 = headings 2.2, 2.3) |
| §8.5 *Needs* → E2.2–E2.3 | H=1; p=2 over 𝔽₄; p=3 over 𝔽₉ | transfer=id at H=1; height 2 lies inside E2.2; \|GL₂(𝔽₃)\|=8·6=48; G₂₄=12·2; other heights via inherited gap | meaning unchanged |
| Layers 6, 8 Dependencies | union of section needs | each lists E2.2–E2.3 as §6.3 and §8.5 do; §4.31's E5.1 is inside Layer 4's "EllipticCohomology E5, … and the stable J-homomorphism" | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.31 | EllipticCohomology E5.1 | yes, "5.1 MString, units and the J-homomorphism (E5.1)" | yes | bo→bgl₁(S) whose infinite loop map classifies the universal stable spherical fibration; gl₁, E∞ Thom spectra |
| §4.31 | EllipticCohomology Layer 5 | yes | partly | units and Thom spectra in E5.1; module-colimit interface is the inherited gaps named in the same line |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes | yes | Layers 3–7 at this head |
| §4.31 | BordismFormalGroups F6.1 | yes, "6.1 Spectral Bousfield localization (F6.1)" | yes | |
| §6.3 | EllipticCohomology E2.2–E2.3 | yes | heights 1–2 | all heights: inherited gap in the same clause, unchanged from main |
| §6.3 | EllipticCohomology Layer 2 | yes | yes | |
| §6.3 | RefinedTraceMethods §2.3, §2.9 | yes | yes | "Postnikov bounds and the Tate fixpoint lemma"; "TC, its fiber formula and arithmetic completion" |
| §6.3 | KTheoryFiniteLocalFields §§1.6, 6.5a | yes | partly | spectral étale descent and detection are inherited gaps |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | circle Tate construction and (X^t𝕋)^∧_p≃(X^tC_p)^h(𝕋/C_p) |
| §8.5 | RefinedTraceMethods §4.10 | yes | yes | "K-theory as tensor unit and the Dennis trace" |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | §7.7 "Transfer maps and the projection formula" |
| §8.5 | EllipticCohomology E2.2–E2.3 | yes | height 2 | other heights via inherited gap |
| Layers 6, 8 Dependencies | EllipticCohomology E2.2–E2.3 | yes | as above | |

- Source locators checked against the text: 6. These are thom Definition 3.1 (p.10), Theorem 3.5 (p.11), Theorem 5.1 (p.19), Theorem 5.7 (p.21) and the §5.2 setup (thom lines 400, 434, 768, 847), and akq §2.1, pp.5–6 (akq lines 186–221).
- Cross-roadmap citations resolved at this head: 14, covering every item in the changed *Needs* and Dependencies lines. EllipticCohomology E2.2/E2.3 at the merge base are items "2." and "3." of Layer 2, so the rewrite does not change meaning.
- Record: no heading of this folder is removed or added; the ten layers keep their ids and titles; `Suggested.lean` is unchanged (no declaration removed, added or restated).
- Automatic checks: every check passed; the only note is the bare `import Mathlib`, which is form only.
- Dependency check, my run: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. The file is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The dropped `[TopologicalSpace X]` on the James definitions is harmless, because those carriers are algebraic.
- Downstream-use check: not run (incremental review).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods and BordismFormalGroups. The change adds no object. Morava E realization and the J-homomorphism are owned by EllipticCohomology (E2, E5.1), and the other three cite that owner too. No id this README cites is dropped by an open pull request. One open pull request, which closes 17 declared supplier gaps, rewrites the same five lines differently ("E2 items 2–3 and 6", "Layer 5 … item 1–3"). This description fixes no order against it, says that whichever merges second rebases onto the first, and names the clash of the new EllipticCohomology units.

Source independence: changed passages only. I compared 7 passages with 2 sources: the five changed citation lines, plus the §4.31 statement and route against thom §5 and akq §2.1. No wording is shared beyond the forced notation. The largest share of locators is lmmt, 92 of 197, which could not be read (settled as uncertified). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the headline targets come from published results: Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024); the redshift results of Yuan (2024) and Burklund–Schlank–Yuan (2022); and the CMNN descent and vanishing theorems (2020, 2024). §4.31 is the Hopkins–Mahowald theorem in the form of Antolín-Camarena–Barthel (2014). This rests on the README overview and on thom §5, which I read.

## Not verifiable

- lmmt, the source with the largest share of the README's locators, is cited by locator only (settled as uncertified).
- Fourteen of the fifteen seeded targets lie in untouched text that the change does not affect, so I did not reread them; §4.31 was checked.
- The description's tree-wide counts ("UNRESOLVED 3188 → 3142", "446 unresolved and 2 cycles") span every folder of the pull request and were not recomputed. Its count of 87 changed READMEs agrees with this head.

Automatic checks set aside as false positives: the citation resolver reported three Lean names in the James paragraph of Layer 4 as found nowhere (an existence of a CW structure, and the weak and the homotopy equivalence of the James map). They are this roadmap's own theorems, declared in `Suggested.lean` in its James reduced product namespace.

## Source issues

- **Misprint** in akq at §2.1, p.5: the source says the Thom spectrum of the sign twist over the double loops of the 3-connected cover of S³ is integral Hℤ; it should say Hℤ_(2), since 3-locally the twist is null and π₃ contains ℤ/3; affects nothing.

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (92 of 197). It is cited by locator only (settled as uncertified), so the wording and arrangement checks could not compare the roadmap with it.
