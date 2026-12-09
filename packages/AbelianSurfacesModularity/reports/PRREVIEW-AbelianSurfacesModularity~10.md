# Review of AbelianSurfacesModularity (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `6efc72c`. I checked the rewritten route of §0.3, its Needs line, the three supplier-contract passages and the scope sentence the change touches, each against the cited supplier sections and against BCGP21 and BCGP25 at their locators; the passages that consume §0.3 (§§6.3–6.6, with the sampled §§6.4 and 6.5); the supplier order, the build and the pull request's text. The previous finding is repaired: the gap is closed by the deduction from ModularityAndLanglandsExtensions §3.28, GSp4NonregularModularityLifting §2.5 and ArithmeticGaloisRepresentations §5.3, and every step of it resolves. Accepted; one small correction (the pull request's count of closed gaps) and one format note on untouched text, none blocking. Nothing new is left for a human to decide.

## C01 — The title and the opening of the description count 53 closed gaps, while the head closes 54

A reader who checks the count against the diff is one off and cannot tell whether the gap of this roadmap is among the 53. The title reads "Close 53 declared supplier gaps", and the description says "53 gap declarations become ordinary citations: 49 of the new units and 4 of sections that `main` already had"; the later note "A gap closed by a deduction" then describes this roadmap's `gap:forward-singular-spin-transfer` as closed as well. Comparing the gap tokens of the 37 READMEs at the merge base with those at this head, 54 tokens are gone, one of them this roadmap's, and it is closed by sections `main` already had (ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28 and ArithmeticGaloisRepresentations §5.3). The text that would be right: "54" in the title and the opening, and "49 of the new units and 5 of sections that `main` already had" (or one clause saying the 53 do not include the gap closed by a deduction).

## N01 — Untouched text: README, source parentheses throughout and the Mathlib contract, line-number locators

83 lines cite a source by a line of a text extraction (for example "BCGP25 Theorem A, §1.1, pp. 2–3, line 100"), which a reader holding the arXiv version cannot resolve, and the Mathlib contract gives library line numbers after declaration names. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both. The passages this pull request adds cite by section and page only.

## Previous findings

- R01 (the narrowed contract asked EndoscopicTransferAndUnitaryTraceComparison for what ModularityAndLanglandsExtensions §3.28 already gives): repaired. The contract paragraph and its gap are gone from the EndoscopicTransferAndUnitaryTraceComparison subsection; §0.3's route now reads "If π were not of general type, that section would give a reducible compatible system … So π is of general type", and its Needs line lists "ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28; ArithmeticGaloisRepresentations §5.3".
- C01 (passages describing the contract out of date): repaired. The sentence "The forward singular-weight extension below retains…" is removed; the ModularityAndLanglandsExtensions contract now states what §§3.9 and 3.28 give; the ArithmeticGaloisRepresentations contract states §5.3; the scope paragraph names §§3.9, 3.26 and 3.28.
- N01 (line-number locators): not repaired; it lies in untouched text and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 route: weight two is the case `k_v = l_v = 2` of §3.28 | (k,l) = (2,2), (3,2) | (2,2): parameter `φ_(2;1,0)`, parity holds, `k ≥ l ≥ 2` holds; (3,2): parity fails. BCGP21 p. 33: parallel weight 2 = L-packet of `φ_(2;1,0)` | true | none |
| §0.3 route: nongeneral type ⇒ `ρ_(π,p)` reducible | Yoshida π from two weight-two newforms; elliptic product | §3.28: system 2+2, matches `rec_GT,p(π_v⊗|ν|^(−3/2))^ss` a.e.; §2.5: `ρ_π` semisimple, same match away from p; §5.3 (density one): `ρ_π ≅ system^ss` | true; contradiction with absolute irreducibility | none |
| §0.3 route: transfer `Π⊗|det|⁻¹` of `π⊗|ν|⁻¹`, trivial central character | central character `|·|²`, `ν(z) = z²` | `|z|²·|z²|⁻¹ = 1`; twist by `χ∘ν` transfers to `χ∘det`; `L(s, Π⊗|det|^(−3/2)) = L(s − 1/2, Π⊗|det|⁻¹)`, centre 1 | true; agrees with the Checks of §0.3 | none |
| §0.3 statement against the route | absolutely irreducible `ρ_(A,p)`; E₁×E₂ | irreducible: general type by row 2, Π from §§3.9, 3.26 (no weight bound, every-place match); E₁×E₂: hypothesis fails, r = 2 | true | none |
| ArithmeticGaloisRepresentations contract sentence on §5.3 | `Γ = G_ℚ`, two 4-dimensional p-adic representations | §5.3 asks unramified with equal Frobenius polynomials on a density-one set; "almost all places" is such a set; conclusion `W₁^ss ≅ W₂^ss` | contract states what §5.3 gives | none |
| ModularityAndLanglandsExtensions contract sentence on §3.28 | hypotheses compared clause by clause | totally real F, discrete π, infinitesimal character of `φ_(2;k_v−1,l_v−2)`, `k_v ≡ l_v` mod 2, `k_v ≥ l_v ≥ 2`, a.e. match after semisimplification: all six present | matches §3.28 | none |
| Removed contract: nothing else consumed it | search of the README for the slug and for "forward singular" | 0 occurrences; 13 gaps remain, each once in the README; none addressed to EndoscopicTransferAndUnitaryTraceComparison | consistent | none |
| §6.4 against BCGP25 Theorem 9.5.3 (sample) | hypotheses (1)–(4) | 15 subgroups and End = ℤ; good ordinary at 2; good ordinary at 3; 3-distinguished; printed p. 208 | matches | none |
| §6.5 against BCGP25 Theorems B and 9.5.4 (sample) | hypotheses (1)–(3); surjective case | deg f = 5, 15 subgroups and End = ℤ, good ordinary at 2 and 3; Theorem B has surjectivity, pp. 3–4; distinguishedness from the rational Weierstrass point (proof, p. 208) | matches | none |

The rows for statements the change does not touch stand as in the earlier reviews. Sampled targets outside the changed and affected passages (§§0.2, 1.1, 1.4, 2.5, 3.1, 4.3, 4.7, 4.12, 4.13, 5.2, 7.2, 9.2, 9.3) were not re-read: the change does not reach them.

- Downstream use: §0.3 general type and transfer, 5 clauses: weight-two ordinary cuspidal π with semisimple `ρ_π` and local match → GSp4NonregularModularityLifting §2.5; nongeneral ⇒ reducible system → ModularityAndLanglandsExtensions §3.28; recognition → ArithmeticGaloisRepresentations §5.3; cuspidal transfer with every-place parameters → ModularityAndLanglandsExtensions §§3.9, 3.26 (EndoscopicTransferAndUnitaryTraceComparison §11.1); twist to the algebraic normalisation → this roadmap.
- Source locators checked against the text: 8. BCGP21 §2.6 definition of parallel weight 2 (BCGP21 line 1660, printed p. 33), Lemma 2.9.1 (line 1909, p. 38), proof of Lemma 8.3.2 (line 11864, p. 247: irreducible ⇒ general type); BCGP25 Definition 1.8.16 (line 636), Theorem 1.8.17 (line 641), Theorem B (line 150, pp. 3–4), Theorem 9.5.3 (line 9642, p. 208), Theorem 9.5.4 (line 9656, p. 208).
- Cross-roadmap citations resolved: ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28; ArithmeticGaloisRepresentations §5.3; GSp4NonregularModularityLifting §§2.5–2.6. All three READMEs are identical on main and at this head; merge-order positions 270, 63 and 309 against 437 for this roadmap.
- Library declarations opened at the pin: none (the change names no library declaration; `Suggested.lean` has none).
- Supplier order: `depcheck: 48 roadmaps, 207 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier roadmap (ArithmeticGaloisRepresentations and ModularityAndLanglandsExtensions were suppliers already) and drops none.
- Automatic checks: all pass for this folder; the only note is the bare `import Mathlib`, which is form and not raised.
- Elaboration of `Suggested.lean`: exit 0, no output; unchanged by the pull request; no declarations, so no signature comparison and no one-tactic probe applies. Its module docstring names each headline as not statable.
- Record and scope of the change: no layer or heading removed, retitled or added; no file outside the 37 roadmap folders the pull request owns. The three other open pull requests that conflict with this one do so in other folders, not in this README.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty), and for the change ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28 and ArithmeticGaloisRepresentations §5.3; nothing shared. The exclusion of nongeneral types is owned by ModularityAndLanglandsExtensions §§3.26 and 3.28 and is now cited, not requested elsewhere.

Source independence: changed passages only. 3 passages (the route of §0.3, the two new contract sentences) compared with 2 sources (BCGP21 §2.6, Lemma 2.9.1 and the proof of Lemma 8.3.2; BCGP25 §1.8.22) and with the wording of the cited supplier sections; none shared beyond standard names and the forced list of hypotheses. Largest share: BCGP25, 171 of 202 source-key mentions. The diff adds, removes or reorders no layer, so the contents were not compared again (previous result: independent).

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

Automatic checks set aside as false positives: run by hand on the whole pull request, the check for changes outside the folder lists the 36 other roadmap READMEs this pull request itself changes; they are the pull request's own folders, each with its own review, and the diff contains no file outside those folders.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, which the cited BCGP21 Lemma 2.9.1 covers and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 171 of 202 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
