# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 104 changed lines since `ffd6ddd`. The change renumbers this README's citations of PadicPeriodRings to that roadmap's new Layers 0–7; each of the 52 rewritten lines was read against PadicPeriodRings at this head, and all but one resolve to sections that state what is cited. One finding: three passages still cite PadicPeriodRings by its former numbering (`§4.2`, `§4.3`, `§3`, `§§4.1–4.3`, `§§1.3 and 2`), and at this head those numbers are different mathematics. There are also two small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — Three passages still cite PadicPeriodRings by its former section numbers, which at this head name other sections

A reader who follows these citations lands on the wrong mathematics: at this head PadicPeriodRings §4.2 is the universal property of the principal divided-power envelope and §4.3 its completion and the integral logarithm, §3 is the de Rham layer, and §1.3 is unit-filtration reciprocity. The invariant functors are now §§6.1–6.3, the predicates, fixed fields, regularity and fundamental sequence §§7.1–7.4, the envelope Layer 4. The passages are untouched by the diff, but the renumbering in this pull request is what breaks them:

- In §R07.P5, the list after "They are:" (lines 1107–1113): `D_cris(V)` and `D_dR(V)` are cited as "(§4.2)", the crystalline and de Rham predicates and the dimension criterion as "(§4.3)". The same section's opening sentence and *Needs:* line were updated to §§6.1–6.3, 7.1–7.4. Correct: §6.1 for the two invariant modules, §7.3 for the predicates and the dimension-equality criterion.
- In the *Construction* of §R07.3.0 (lines 4180–4182): "Apply the §4.2 invariant functors … Use §4.3 for fixed fields, regularity, rational predicates and the underlying fundamental sequence". Correct: §§6.1–6.3, and §§7.1–7.4.
- In the PadicPeriodRings bullet of the scope list (lines 8780–8784): the envelope is "(§3)", the general-base carriers, functors, predicates, fixed fields and fundamental sequence are "(§§4.1–4.3)", and "Its §§1.3 and 2 own the trace-ideal formula, upper-break spacing and Sen tower estimates". Correct: Layer 4 (§§4.1–4.3) for the envelope; §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 for the carriers, functors and identities; §§1.4, 2.2–2.4 for trace ideals, upper-break spacing and tower estimates (§1.4 "Trace ideals and Sen tower estimates over local fields", §2.2 "Trace ideals over a general base", §2.3 "Geometric reciprocity and eventual upper-break spacing", §2.4 "General-base tower estimates"). "(§§1–2)" in the same bullet still covers its content (Layers 1–2), though the completed field for general `K` is §2.1 and the cyclotomic-tower and logarithm definitions moved to §§0.4–0.6.

The smallest change is to replace those numbers as above; no statement changes.

## C01 — The carrier `A_cris` is cited from "PadicPeriodRings §§5.1–4.3", which is not a range

In the first bullet of the list in §R07.P2 (line 989) the former "§3" became "§§5.1–4.3". The sentence two paragraphs above it, and the *Needs:* line, cite the same object correctly from §§4.1–4.3. `A_cris(O_C)` is defined in §4.3 and formed for `C_K` in §5.1, so "§§4.1–4.3" or "§§4.3, 5.1" is what is meant.

## C02 — The description says all consumer citations and supplier-contract prose were updated; in this folder three passages were not

The description's validation list says "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers. Supplier-contract prose and documentation-only citations were also updated." At this head the three passages of R01 keep the former numbers, among them this README's own ownership bullet for PadicPeriodRings. Once R01 is repaired the sentence is true; until then it should say that bare `§n` citations inside prose lists were not covered.

## N01 — "PadicPeriodRings §§… ; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P2" cites this roadmap by its own name

In §R07.3.6 (lines 4550 and 4569), §R07.3.14 (line 4835) and the *Needs:* line at 5840, the former "PadicPeriodRings §§1–2 and §R07.P2" became a list with a stray space before the semicolon and the roadmap's own name before a local section. "PadicPeriodRings §§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3 and §R07.P2", or simply "; §R07.P2", reads as every other local citation does.

## N02 — Several rewritten citations name every successor of a former section where one section holds the object

For example `B_st` is cited from "§§3.1–3.3, 5.1–5.6" (lines 5126, 5159, 6521) and is §5.5; `tateSen` and `PadicFieldCompletion` are cited from "§§2.1–2.8" (line 1325) and are §2.8 and §2.1; the fundamental sequence is cited from "§§7.1–7.4" (lines 1014, 1061) and is §7.4. The citations are correct; narrowing them would give the per-section prerequisites the renumbering was made for.

## Questions for the author

- PadicHodgeTheory at this head now says that crystalline ⇒ de Rham "follows from the semistable⇒de Rham argument of §3.5 here", while §R07.P5 of this README proves `crystalline_isDeRham` for finite `K/ℚ_p` and its scope list says §§R07.P2–R07.P5 "supply the crystalline-to-de Rham implication". Which roadmap owns the implication at finite `K`, and does the other cite it? I did not read PadicHodgeTheory §3.5 in full, and the sentence here is untouched, so this is not raised as a remark on this folder.
- Untouched text: the *Construction* of §R07.3.0 cites Brinon–Conrad "§§4.3–4.4, pp. 49–55", while PadicPeriodRings §5.1 cites the same sections as "pp. 52–64". Which pagination is right? I did not open the notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P5 Check: `D_cris(ℚ_p(n))` generated by `t^−n`, Frobenius `p^−n`, jump `−n` (cites §§6.1–6.3, 7.1–7.4) | n = 1, n = 0 | `g(t⁻ⁿ⊗eₙ)=χ⁻ⁿχⁿ·=1`; `φ(t⁻ⁿ)=p⁻ⁿt⁻ⁿ`; `t⁻ⁿ∈Fil⁻ⁿ∖Fil⁻ⁿ⁺¹`. Supplier §7.3 Check at n=1: `t⁻¹`, `p⁻¹σ`, `−1` | agree | none |
| §R07.P3 sequence `0→ℚ_p→B_cris^(φ=1)⊕B_dR^+→B_dR→0`, map `x−y` (cites §§7.1–7.4) | kernel; cokernel | kernel `B_cris^{φ=1}∩B_dR^+=ℚ_p`; onto iff `B_cris^{φ=1}→B_dR/B_dR^+` onto: both are supplier §7.4 | pullback of §7.4 as claimed | none (N02) |
| §R07.P4 fixed fields and bounds (cites §§7.1–7.2) | V = ℚ_p, ramified K | README: `(B_dR^+)^G=B_dR^G=K`, `B_cris^G=K₀`; supplier §7.1 same identities; bounds and line criterion in §7.2 | agree | none |
| §R07.P2 imports (cites §§4.1–4.3; §§3.1–3.3, 5.1–5.6) | each imported item | envelope, completion, `θ_cris`, `log[ε]`: §§4.1–4.3; `φ(t)=pt`, `K₀` embedding, `B_cris→B_dR`: §5.1; `K⊗_{K₀}B_cris→B_dR` injective: §5.4 | resolve | C01 for line 989 |
| §R07.P5 list, §R07.3.0 Construction, scope bullet | head §4.2, §4.3, §3, §1.3 | head §4.2 = envelope universal property; §4.3 = completion; §3 = de Rham; §1.3 = unit-filtration reciprocity; cited content is §§6–7, Layer 4, §§1.4, 2.2–2.4 | wrong sections | R01 |
| Tate–Sen citations (lines 65, 180, 1316, 1325) | names `tateSen`, `PadicFieldCompletion` | `PadicFieldCompletion` constructed in §2.1; `tateSen`, `tateSen_H0`, `tateSen_H1` in §2.8 | resolve | none (N02) |
| Former "§§1–2" → "§§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3" | base headings 1.1–1.6, 2 | base 1.1–1.4 → head Layer 1; base 1.5 → 3.1–3.3; base 1.6 → 0.4–0.6; base 2 → 2.1–2.8 | complete | none |
| Former "§§4.1–4.3" → "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4"; `generalBasePeriodRings` | base headings 4.1, 4.2, 4.3 | base 4.1 → 3.x, 5.x; 4.2 → 6.x; 4.3 → 7.x; the name is in §5.1 at head | complete | none |
| Sampled: Integral Tate-module pairing (§R07.4.18; its *Needs:* line changed) | p = 2, p > 2 | *Needs:* resolves (`generalBasePeriodRings` §5.1); Kisin 2006 (2.2.4) and Faltings Theorem 7 not read | citation sound; source not verified | none |

- Source locators checked against the text: 0 (the diff changes no source locator; Kisin 2006 could not be read).
- Supplier sections opened at this head: PadicPeriodRings §§2.1, 2.8, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 5.4–5.6, 6.1–6.3, 7.1–7.4 and its scope section; its headings at the merge base.
- Cross-roadmap citations resolved: all 52 rewritten lines; 1 malformed (C01); 3 untouched passages stale (R01).
- Record of the README at the merge base: no heading or layer removed, retitled or added; no Lean declaration changed.
- Dependency check: `depcheck: 51 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only. The file is unchanged and does not cite PadicPeriodRings.
- No file outside the roadmap folders named for this pull request is changed.
- Sampled targets outside the changed and affected passages (14 of 15) were not re-read, as a review of the change provides.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, PadicDifferentialEquationsAndRigidCohomology (scope and the lines naming this roadmap); PadicPeriodRings owns the period rings and functors and names §§R07.P2–R07.P5, R07.3.0 and R07.P5a as this roadmap's, consistent with this README; crystalline ⇒ de Rham at finite `K` is stated here (§R07.P5) and derived again in PadicHodgeTheory §3.5 at this head: put to the author as a question; nothing shared with PadicDifferentialEquationsAndRigidCohomology in the changed passages. Open pull requests listed as conflicting conflict in other folders' files only.

Source independence: changed passages only; 52 changed lines compared, all section numbers of another roadmap with no prose from any source, none shared; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006), (2.2.4), cited in the sampled target §R07.4.18: the sources service found only the publisher's paywalled page and recorded the citation as uncertified; the locator and the statement were not checked.
- Faltings 1999, Theorem 7 (same target): not fetched; the target's statement is untouched by this change.

## Source issues

- none

## For the human reviewers

- none
