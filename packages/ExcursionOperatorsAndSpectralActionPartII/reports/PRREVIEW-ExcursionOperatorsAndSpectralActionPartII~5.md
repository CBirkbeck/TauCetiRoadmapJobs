# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `6efc72c`. I checked every changed citation against the section it now names (EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.21 at this head, SmoothRepresentationsOfLocalGroups §SR.3a.1 on `main`), the untouched routes that rely on them, the source locators in the changed text and the description. The earlier finding is repaired: linear independence of irreducible characters is again a declared contract on EndoscopicTransferAndUnitaryTraceComparison and no later roadmap is cited. Both earlier small corrections and the earlier format note on the changed passages are repaired too. No finding and no small correction remain; there is one format note on untouched text, and nothing is left for a human to decide.

## N01 — Untouched text: the README still cites sources by line numbers of a private text extraction

In 64 lines outside the changed passages (for example the definition of U(G) in the Conventions, the locator of §0.3, and the contracts for character independence and inner-form character transfer), "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" and "KAL18 line N" stand beside the published locators. A reader with the papers cannot find these. This is for a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions: I(G) = H(G) modulo the kernel of regular orbital integrals (§2.20) | GL₁; f = h − h^x | GL₁: kernel 0, I = C_c^∞(F^×); h − h^x: nonzero function, all characters and orbital integrals 0 | agrees with §2.20 (a)–(c) | none |
| Conventions: cuspidal iff non-elliptic regular orbital integrals vanish (§2.21) | GL₂, f = 1_K, γ = diag(a,b), \|a−b\| = q^(−k); torus | O_γ(1_K) = q^k = \|(a−b)²/ab\|^(−1/2)·f^B(γ), f^B = 1 on T(𝒪): not cuspidal both ways; torus: both conditions empty | agrees with §2.21(b) | none |
| §0.2 Check: Z_vst(GL_n) = Z(GL_n) by Kazhdan density (§2.20) | null f, z central | Θ_π(z∗f) = z_π·Θ_π(f) = z_π·0 = 0 for all π; (a)⇒(b) gives O_γ(z∗f) = 0 | agrees; H26 §2.1 p. 4 states it | none |
| §0.3 and contract on §2.19: SO_γ(f^∨) = SO_(γ⁻¹)(f) | torus, t² ≠ 1, f(t) = 1, f(t⁻¹) = 0 | SO_t(f^∨) = 0 = SO_(t⁻¹)(f); SO_(t⁻¹)(f^∨) = 1 = SO_t(f); rule without inversion gives 0 = 1 | agrees with §2.19 | none |
| Contract on §2.18: finitely many classes of maximal tori | GL₂ over ℚ_p (p odd), ℚ₂, ℝ, ℚ | 1+3 = 4; 1+7 = 8; 2; infinitely many over ℚ, so "E/ℚ_p finite" is needed and present | agrees with §2.18 | none |
| Contract on §2.17 and §3.2 route: compact closure C_T in T(E) | GL₂ diagonal T, f = 1_K; SL₂(ℚ₃), γ = [[0,−1],[1,0]] | nonvanishing set {a,b ∈ 𝒪^×, a ≠ b}, closure T(𝒪) compact; class of γ contains entries 3^(±2m), unbounded | agrees: claim is about T(E), not the class | none |
| §3.1 route: finite union over §2.18 types and §1.14 embeddings | SL₂(ℚ₃), γ and γ′ = [[0,−3],[1/3,0]] | 2 rational classes in the stable class; union of 2 compact images compact | agrees | none |
| §3.2 Check on GL₂ (untouched, now resting on §2.21) | a, b units, \|a−b\| = 1 | O_γ(1_K) = q⁰ = 1; constant term 1 on T(𝒪_E) | agrees with the §2.21 Check at k = 0 | none |
| Kazhdan contract, appended sentence: what §§2.20–2.21 state and what remains | H26 §2.1 lists 4 equivalent null conditions and the cuspidal/elliptic splitting | §2.20 has 3 of the 4 (no tempered-character condition); §2.21 has the criterion, not the splitting | remainder is non-empty and named exactly | none |
| Character independence, kept as a declared contract | GL₁, unramified values 2, 3; tests 1_(ϖ𝒪^×), 1_(𝒪^×) | matrix [[2,3],[1,1]]·vol, determinant −vol² ≠ 0; rows (1,1), (2,2): determinant 0 | contract text identical to `main` | none |
| §SR.3a.1 cited for admissibility of irreducibles | SmoothRepresentationsOfLocalGroups on `main` | the item *admissibility-of-irreducibles* (G reductive over F, complex coefficients) stands under SR.3a.1 | citation resolves | none |
| Headline `weightPushforward_sum_abs_sub_uniform_le` (unchanged) | A₁, φ: ℤα → ℤ/2, highest weight 2m·α, m = 1, 2; m = 0 | dimension 4m+1; masses (2m+1)/(4m+1), 2m/(4m+1); ℓ¹ error 1/(4m+1) = 1/5, 1/9 ≤ (1/4)/m; m = 0: error 1, excluded by 1 ≤ m | agrees | none |

- Previous review: R01 (two-way supply with SmoothRepresentationsOfLocalGroupsPartII) repaired, the README names that roadmap only as a consumer and "gap:irreducible-character-independence" is back in the *Needs:* lines of §§1.1 and 4.1; C01 repaired, the Conventions, the §0.2 Check and the §3.2 route now cite "EndoscopicTransferAndUnitaryTraceComparison §2.20" and "§2.21"; C02 repaired, the description names #4629 and says "This pull request is rebased on #4629 before either merges"; N01 repaired, no changed line carries a "line N" locator; N02 is untouched text (N01 above).
- Source locators checked against the text: 7. H26 §2.1 p. 4 (line 181–191), p. 5 (line 209–211, line 218), §2.3 p. 10 (line 486), p. 12 footnote 4 (line 597), §1.1 pp. 1–2 (line 39–50); HKW22 Lemma 3.1.1 p. 13 (line 577–584), §3.4 p. 19 (line 890). Printed pages agree.
- Seeded sample, where it falls in changed or affected text: §§0.2, 0.3, 1.1, 3.1, 3.2 and 5.1 (only *Needs:* lines or routes changed; statements unchanged and consistent with the sections now cited). The other targets are untouched and unaffected.
- Cross-roadmap citations resolved: 7. EndoscopicTransferAndUnitaryTraceComparison §§2.16–2.21 at this head, SmoothRepresentationsOfLocalGroups §SR.3a.1 on `main`.
- Record: the README has the same 7 layers and the same headings as at the merge base; no layer, item or Lean declaration removed or retitled. The 13 gap slugs in the README are the 13 declared.
- Library declarations opened: 0; the Lean file is unchanged. Elaborated with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the elaborated signature keeps all its binders.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 182 edges, 0 problem(s)`. Files outside the folder: only the 36 other roadmap folders that are this pull request's own.
- Description against the head: three contracts here become citations (§§2.17, 2.18, 2.19), the Kazhdan contract stays with one appended sentence, the independence contract stays; all as the description says.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and GlobalShtukasAndFunctionFieldLanglandsPartII (the third list is empty); nothing shared. The objects the change cites are owned by EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.21. #4629 conflicts in the Layer 0 and Layer 4 dependency lines; the description states the order.

Source independence: changed passages only; 6 passages compared with 2 sources (H26 §§1.1, 2.1, 2.3; HKW22 Lemma 3.1.1, §3.4), none shared beyond forced terms (longest run 4 words); largest share H26, 56 of the 98 README lines that carry a source locator; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- Kazhdan 1986, Theorem 0: not opened; it is cited only through H26 §2.1 and EndoscopicTransferAndUnitaryTraceComparison §2.20.

## Source issues

- **Misprint** in H26 at §2.1, p. 5: the source says the compact subgroup K in the constant-term formula may be any open compact subgroup; it should be a maximal compact K with G(E)=P(E)K, for instance a special one; affects nothing.

## For the human reviewers

- none
