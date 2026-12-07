# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `a7a9df2`: accepted, with no finding. The earlier finding is repaired: the three passages it named now cite PadicPeriodRings §§6.1, 7.3, 6.1–6.3, 7.1–7.4, 4.1–4.3 and 1.4, 2.2–2.4, and each number was read against that roadmap at this head and holds what is cited. Two small corrections and two format notes remain, none blocking; the first correction is a fourth passage, the PadicPeriodRings bullet of the supplier contracts, that still uses the former numbering. Nothing is left for a human to decide.

## C01 — The PadicPeriodRings bullet of the supplier contracts still cites that roadmap by its former section numbers

A reader who follows the bullet under "From AbelianSchemesAndArithmeticModuli, CrystallineCohomology, PadicPeriodRings and the further foundational roadmaps" (lines 9019–9029) lands on other mathematics, and the bullet now disagrees with the scope bullet for the same roadmap (lines 8779–8784), which this head corrected. It says "Sections 1.3 and 2 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`", "Section `3` supplies the principal `O_C` envelope" and "Sections 4.1–4.3 supply the crystalline and semistable carriers, actions, period maps, invariant functors, rational predicates, fixed fields, regularity and underlying fundamental exact sequence". At this head PadicPeriodRings §1.3 is unit-filtration reciprocity, Layer 3 is the de Rham period rings and §§4.1–4.3 are the divided-power envelope; `periodTraceIdeal` and `senTowerEstimates` are stated in §1.4 (general base: §§2.2, 2.4), `senUpperBreaks` and the geometric reciprocity input in §2.3, the envelope in §§4.1–4.3, the carriers and period maps in §§5.1–5.6, the invariant functors in §§6.1–6.3, and the predicates, fixed fields, regularity and fundamental sequence in §§7.1–7.4.

The smallest change is the numbers the scope bullet already uses: "Sections 1.4 and 2.2–2.4 supply …", "Section 2.3 owns the separate geometric reciprocity input", "Sections 4.1–4.3 supply the principal `O_C` envelope …", "Sections 3.1–3.3, 5.1–5.6, 6.1–6.3 and 7.1–7.4 supply the crystalline and semistable carriers …". The opening "§§1–4 supply `C_p`, `A_inf`, `θ`, `B_dR^+`, `B_dR`, … `tateSen_H0` and `tateSen_H1`" still covers its content (§§1.1–1.2, 1.6, 1.9, 2.8, 3.1–3.3), and could be narrowed to those.

## C02 — The description says stale references in supplier tables and prose were corrected; in this folder one supplier-contract bullet was not

The description's paragraph "Current consumer-review repairs" says: "corrected stale bare and backtick-qualified references in supplier tables, Needs lists and prose". At this head the bullet of C01 keeps the former numbers. The sentence becomes true once C01 is applied; nothing else in the description is contradicted by this folder's change, which is citations only (no section, headline theorem, Lean declaration or supplier added or removed).

## N01 — A stray space remains before the semicolon in "3.1–3.3 ; §R07.P2"

In §R07.3.6 (lines 4550, 4569), §R07.3.14 (line 4835) and the *Needs:* line at 5840 the roadmap's own name was removed as suggested; "…, 3.1–3.3; §R07.P2" would read as the other lists do.

## N02 — Some citations still name every successor of a former section where one section holds the object

The fundamental sequence is now cited from §7.4. `B_st` is still cited from "§§3.1–3.3, 5.1–5.6" (lines 5126, 5159, 6521) and is §5.5; `tateSen` and `PadicFieldCompletion` from "§§2.1–2.8" (line 1325) and are §2.8 and §2.1. The citations are correct; narrowing is offered, not required.

## Questions for the author

- PadicHodgeTheory at this head derives crystalline ⇒ de Rham from its own semistable ⇒ de Rham argument (the description says so, naming its §3.5), while §R07.P5 here proves `crystalline_isDeRham` for finite `K/ℚ_p` and the scope and supplier-contract bullets say §R07.P5 gives the implication. Which roadmap owns it at finite `K`, and does the other cite it? I did not read PadicHodgeTheory §3.5 in full, and the sentences here are untouched.
- Untouched text: the *Construction* of §R07.3.0 cites Brinon–Conrad "§§4.3–4.4, pp. 49–55"; PadicPeriodRings §§5.1 and 7.1 cite the same sections as "pp. 52–64". Which pagination is right? I did not open the notes.

## Previous findings

- R01 — repaired: §R07.P5 list now "(§6.1)", "(§7.3)"; §R07.3.0 "§§6.1–6.3 invariant functors … §§7.1–7.4"; scope bullet "(§§4.1–4.3)", "(§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4)", "§§1.4, 2.2–2.4". A fourth passage with the same defect is C01.
- C01 (previous) — repaired: "The `O_{ℂ_p}` carrier `A_cris` of PadicPeriodRings §§4.1–4.3."
- C02 (previous) — partly repaired: the description now says stale bare references in supplier tables and prose were corrected; one bullet was not (C02 above).
- N01 (previous) — partly repaired: "PadicPeriodRings §§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3 ; §R07.P2" (stray space, N01 above).
- N02 (previous) — partly repaired: "sequence of PadicPeriodRings §7.4"; `B_st` and `tateSen` citations unchanged (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P3 pullback `0→ℚ_p→B_cris^(φ=1)⊕B_dR^+→B_dR→0`, last map `x−y` (now cites §7.4) | kernel; surjectivity | kernel `{x=y}` = `B_cris^{φ=1}∩B_dR^+` = `ℚ_p` (§7.4 kernel); for `b`, take `x≡b mod B_dR^+` (§7.4 onto), `y=x−b` | follows from §7.4 | none |
| §R07.P3 companion sequence, last map `((1−φ)x, x−y)` | kernel; surjectivity | kernel: `x=y`, `φx=x`, `x∈B_dR^+` gives `ℚ_p`; onto needs `1−φ` onto `B_cris` (§F.6) plus §7.4 to adjust `x` by `B_cris^{φ=1}` | consistent; §7.4 is the only PadicPeriodRings input | none |
| §R07.P5 list: `D_cris`, `D_dR` "(§6.1)"; predicates and dimension criterion "(§7.3)" | `V=ℚ_p(1)`, ramified `K` | README Check n=1: `t⁻¹`, `p⁻¹`, jump `−1`; §7.3 Check: `t⁻¹`, `p⁻¹σ`, `−1`. §6.1: scalars `K₀`, `K`; §7.3: `IsCrystalline` ⇔ dim equality for continuous finite-dimensional `V` | agree | none |
| §R07.3.0 Construction: "§§6.1–6.3 invariant functors", "§§7.1–7.4" | `N=eN_p`; fixed fields | README `D_cris=D_st^{N=0}`, `N=eN_p`; §6.2 proves it for `N_p` and `eN_p`. §7.1 fixed fields `K₀`, `K`; §7.2 regularity; §7.3 predicates; §7.4 sequence | agree | none |
| Scope bullet: "§§1.4, 2.2–2.4 own the trace-ideal formula, upper-break spacing and Sen tower estimates" | `L=ℚ₂(√2)/ℚ₂`, `e=2`, `d=3` | §1.4 formula: `⌊3/2⌋=1`, `⌊4/2⌋=2`; direct: `Tr(a+b√2)=2a` gives `2ℤ₂`, `Tr(√2(a+b√2))=4b` gives `4ℤ₂`. §2.2 general base, §2.3 `senUpperBreaks`, §2.4 tower | resolve | none |
| §R07.P2 list: `A_cris` "of PadicPeriodRings §§4.1–4.3"; `B_cris` by inverting `p` and `t` (§5.1) | head §4.3, §5.1 | §4.3 defines the completed envelope and its `(ξ)`-presentation; §5.1 localizes at the Tate period line, with presentation `B_cris^+[1/t]` for each basis | agree (presentation) | none |
| Supplier-contract bullet, lines 9019–9029 | head §1.3, Layer 3, §§4.1–4.3 | head §1.3 = unit-filtration reciprocity; Layer 3 = de Rham; §§4.1–4.3 = envelope; cited content is §§1.4, 2.2–2.4; 4.1–4.3; 5–7 | former numbering | C01 |

Rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text: 0 (the diff changes no source locator and no statement; none of the 15 sampled targets lies in a changed passage; §R07.P5a, sampled, is named by two changed passages and its heading resolves).
- Supplier sections opened at this head: PadicPeriodRings §§1.4, 2.2–2.4, 4.1–4.3, 5.1, 5.2, 6.1–6.3, 7.1–7.4; its headings on `main` for the former numbering; its five commits since `a7a9df2` (canonical `ACris`, `BCris` carriers) checked against §R07.P2's wording.
- Cross-roadmap citations resolved: all 17 changed lines; every other line naming PadicPeriodRings re-read (22 lines); 1 stale passage (C01).
- Record: the diff changes no heading, layer, item or Lean declaration.
- Dependency check: `depcheck: 52 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else. The file is unchanged.
- No file outside the roadmap folders named for this pull request is changed.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, PadicDifferentialEquationsAndRigidCohomology (as in the previous review; PadicPeriodRings Layers 4–7 again at this head); PadicPeriodRings owns the period rings, functors and rational predicates and this roadmap imports their finite-`K` specializations; crystalline ⇒ de Rham at finite `K` is put to the author as a question; nothing else shared. The open pull requests listed as conflicting conflict in other folders' files only; no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 17 changed lines compared, all section numbers of another roadmap with no prose from any source, none shared; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The 15 sampled targets' source locators: not re-read, since none lies in a passage this change touches.

## Source issues

- none

## For the human reviewers

- none
