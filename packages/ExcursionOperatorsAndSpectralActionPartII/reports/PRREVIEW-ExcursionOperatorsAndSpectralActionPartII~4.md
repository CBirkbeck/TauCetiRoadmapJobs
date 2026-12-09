# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 74 changed lines since `6efc72c`. I checked the five rewired supplier contracts against the sections they now cite, every untouched passage that relies on them, the locators in the changed text and the description; the closures through EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.19 are mathematically sound. The one finding concerns the direction of supply, not the mathematics: the new citation of SmoothRepresentationsOfLocalGroupsPartII §3.2 makes this roadmap and that one suppliers of each other, with the cited roadmap later in the merge order. There are two small corrections and two format notes, none blocking, and one scope question is left to the human reviewers.

## R01 (P2) — Citing SmoothRepresentationsOfLocalGroupsPartII §3.2 makes this roadmap and that one suppliers of each other, and the cited roadmap comes later in the merge order

With this change, no merge order can put every supplier before its consumers. SmoothRepresentationsOfLocalGroupsPartII already consumes this roadmap: its §7.2 *Needs:* line names "ExcursionOperatorsAndSpectralActionPartII §0.0 and the semisimple-parameter contract", and its supplier subsection consumes §§0.0, 3.3 and 4.1–4.3. This change makes that roadmap a supplier here as well. It cites §3.2 in the *Needs:* lines of §§1.1 and 4.1, in the dependencies of Layers 1 and 4, in the Scope and in a new subsection "From TauCetiRoadmap.SmoothRepresentationsOfLocalGroupsPartII". In the merge order this roadmap is #214 and SmoothRepresentationsOfLocalGroupsPartII is #320. Without the exemption for roadmaps on `main`, the dependency check moves this roadmap to just after #320, which puts it after a roadmap that consumes it. The section-level graph has no cycle, as the description says: §3.2 needs only its §3.1 and SmoothRepresentationsOfLocalGroups SR.1, and §3.1 needs EndoscopicTransferAndUnitaryTraceComparison §2.16. But the binding rule is one direction of supply between roadmaps.

The smallest repair is to take linear independence of irreducible characters from an earlier owner. One way keeps `gap:irreducible-character-independence` declared on EndoscopicTransferAndUnitaryTraceComparison (#161), as on `main`. The other adds a unit stating it to EndoscopicTransferAndUnitaryTraceComparison, next to the §§2.17–2.21 this pull request already adds there, and cites that unit. Its route would be the Hecke-algebra density argument (Casselman, Proposition 2.3.1) from SmoothRepresentationsOfLocalGroups SR.1, and SmoothRepresentationsOfLocalGroupsPartII §3.2 could later cite it too. The new citations of §SR.3a.1 for admissibility of irreducibles can stay.

## C01 — The Conventions, §0.2 and §3.2 still credit to `gap:kazhdan-cuspidal-decomposition` what the revised contract says §§2.20–2.21 provide

The sentence appended to that contract (line 683) says that EndoscopicTransferAndUnitaryTraceComparison §2.20 provides the common kernel of characters, orbital integrals and commutators, and §2.21 the orbital-integral criterion for cuspidal classes. It adds that the gap is "for the rest". Untouched passages that this change contradicts still send the reader to the gap for those statements:

- the Conventions' definition of I(G)_cusp (line 33);
- the GL_n Check of §0.2, "Kazhdan density makes z∗f null" (line 133), and its *Needs:* line (line 136);
- the route of §3.2 (line 417), its *Needs:* line (line 425) and the Layer 3 dependencies (line 445).

No *Needs:* line names §2.20 or §2.21, although the Scope now lists both among the sections consumed. Point those sentences at §2.20 and §2.21 and add the two sections to those *Needs:* lines. Keep the gap only where the tempered-character kernel or the cuspidal/elliptic splitting is used: the splitting in §3.2, and the tempered kernel in §§0.5 and 3.3.

## C02 — The description does not mention #4629, whose head conflicts with this one in this README

#4629 ("Divide the remaining large layers into sections") rewrites the Layer 0 and Layer 4 dependency lines, renaming AG2.6 to §§AG2.6.12–AG2.6.13. This pull request rewrites the same two lines (lines 181 and 505 at the merge base). The two heads also conflict in seven other READMEs that this pull request edits. The description lists the overlaps with #4811 and #4352 but not this one. Add a line naming #4629 and saying which of the two is rebased on the other.

## N01 — The changed passages cite sources by line numbers of a private text extraction

The new paragraphs that consume EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.19 and SmoothRepresentationsOfLocalGroupsPartII §3.2, and the sentence added to the Kazhdan contract, cite places such as "H26 line 486", "HKW22 line 577", "HKW22 line 891" and "H26 line 218 and line 318". A reader with the published papers cannot find these. The section and printed page are already given beside each one, so the "line N" parts can be dropped.

## N02 — Untouched text: the README uses the same extraction-line locators throughout

In 65 lines outside the changed passages (Conventions, every layer, the contracts), "H26 line N", "FS24 line N", "HKW22 line N" and "FU25 line N" stand beside the published locators. This is for a separate pull request: keep the theorem, section and page, and drop the line numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Contract on SRU-II §3.2: independence of irreducible characters | GL₁, unramified χ(ϖ)=2, 3; tests 1_(ϖ𝒪^×), 1_(𝒪^×) | matrix [[2,3],[1,1]]·vol, det −vol²≠0; pair (1,1),(2,2): det 0; one π: Θ_π(e_K)=dim π^K≥1 | agree | none |
| Same, "K₀⊗ℂ ≅ D(G)" | GL₂: i_B(δ_B^(1/2)) and 1⊕St | equal characters, non-isomorphic; equal classes in K₀ (same semisimplification) | agree | none |
| Contract on §2.17: compact orbital support | GL₂, diagonal T, f=1_K; SL₂(ℚ₃) elliptic γ | nonvanishing set {diag(a,b): a,b∈𝒪^×, a≠b}, closure T(𝒪) compact, T(F) not; conjugates of γ have entries of valuation ±2n, unbounded | agree; H26 p.10 matches | none |
| Contract on §2.18: finitely many torus classes | GL₂ over ℚ_p (p odd, p=2), ℝ, ℚ | 1+3=4; 1+7=8; 2; infinitely many over ℚ (local hypothesis needed); elliptic for p odd: 3 | agree | none |
| Contract on §2.19: SO_γ(f^∨)=SO_(γ⁻¹)(f) | torus, t²≠1, f(t)=1, f(t⁻¹)=0 | SO_t(f^∨)=0=SO_(t⁻¹)(f); SO_(t⁻¹)(f^∨)=1=SO_t(f); naive rule gives 0=1; inv(γ⁻¹,γ′⁻¹)=inv(γ,γ′), same x | agree | none |
| Sentence added to the Kazhdan contract | H26 §2.1 lists 4 null conditions; §2.20 states 3; §2.21 on GL₂, f=1_K, \|a−b\|=q^(−k) | §2.20 lacks the tempered condition, so a remainder exists; O_γ(1_K)=q^k=\|(a−b)²/ab\|^(−1/2), not cuspidal | agree | none |
| Conventions, §0.2 Check, §3.2: criterion credited to the gap | same GL₂ instance; GL₁ | criterion true either way; the provider named contradicts the line-683 sentence | pointer stale | C01 |
| Downstream: "§3.2 uses nothing from this roadmap" | SRU-II §3.2 → §3.1, SR.1 → EndoscopicTransfer §2.16 → SR.3.3, §§2.1, 2.13, SR.3a.2, SR.2.2 | no section of this roadmap in the closure | agree at section level | none |
| Supply direction (R01) | merge order; SRU-II §7.2 line 1390; this README §§1.1, 4.1 | this roadmap #214 cites SRU-II #320; SRU-II cites §0.0; moving either breaks the other | roadmap-level two-way supply | R01 |
| §3.1 route: finite union of embedded C_T is compact | SL₂(ℚ₃), γ=[[0,−1],[1,0]], γ′=[[0,−3],[1/3,0]] | D(T,G;F) has 2 classes; U=C_T∪Ad(diag(3,1))C_T compact; full class unbounded | agree | none |
| §SR.3a.1 for admissibility of irreducibles | SmoothRepresentationsOfLocalGroups on `main` | SR.3a.1 has *admissibility-of-irreducibles* (G reductive over F, complex coefficients) | agree | none |
| Headline `weightPushforward_sum_abs_sub_uniform_le` (unchanged) | A₁, φ: ℤα→ℤ/2, m=1, 2; m=0 | masses (2m+1)/(4m+1), 2m/(4m+1); ℓ¹ error 1/(4m+1)=1/5, 1/9 ≤ (1/4)/m; m=0: error 1, excluded | agree | none |

- Source locators checked against the text: 13. H26 at lines 39, 48, 181–187, 188, 204–206, 209–210, 218, 283–287, 318, 486 and 505; HKW22 Lemma 3.1.1 at lines 577–584 (p. 13) and §3.4 at line 891 (p. 19). Printed pages agree with each locator.
- Seeded sample, where it falls in changed or affected text: §0.3 (only its *Needs:* line changed), §0.2 (its Check, see C01) and §3.1 (route). All are verified. The other twelve targets are untouched and unaffected.
- Cross-roadmap citations resolved: 14. EndoscopicTransferAndUnitaryTraceComparison §§2.16–2.21 at this head; SmoothRepresentationsOfLocalGroupsPartII §§3.1, 3.2 and 7.2 and its supplier subsection on `main`; SmoothRepresentationsOfLocalGroups §§SR.3a.1 and SR.3a.2 on `main`; this README at #4629's head.
- Library declarations opened: 0. Lean is unchanged, and the elaborated signature is the same as in the previous review.
- Automatic checks: all passed. The note that `Suggested.lean` imports all of Mathlib is form and not raised. Re-elaborated with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51.
- Dependency check as given: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`. Without the main exemption: `moved: ExcursionOperatorsAndSpectralActionPartII moved in the merge order from #214 to #320, right after its last supplier SmoothRepresentationsOfLocalGroupsPartII`. Neither run reads the reverse edge.
- Previous findings: none open (the review of #1832 accepted). Files outside the folder: only the 36 roadmap folders that are this pull request's own.

Downstream use (incremental, for the statement whose providers changed): very stability of Z_FS(G) (§3.3), 6 clauses. Z_FS(G) → §0.0 with AG2.6; very stable → §0.2; T_μ on D(G) → §1.1 with HS1, HS3.10, the all-weight shriek trace gap, and SRU-II §3.2 (R01); averaging → §2.4 with Tau Ceti `formalCharacter`, `twoWeylVector` and EndoscopicTransfer §2.18; compact representatives → §3.1 with EndoscopicTransfer §§1.14 and 2.18; cuspidal integral → §3.2 with EndoscopicTransfer §§2.16–2.17, the Kazhdan gap and the stable-projection gap. Every clause has a provider.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and GlobalShtukasAndFunctionFieldLanglandsPartII, the third list being empty. None states linear independence of characters, compact orbital support, finiteness of torus classes or inversion of stable orbital integrals, so nothing in the change is shared with them. Those objects are owned by EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.19 and by SmoothRepresentationsOfLocalGroupsPartII §3.2 (R01). #4629 conflicts textually (C02).

Source independence: changed passages only; 6 passages compared with 2 sources (H26 §§1.1, 2.1, 2.3; HKW22 Lemma 3.1.1, §3.4); the longest shared run is 4 words ("regular semisimple orbital integrals"), forced by the terms. Largest share: H26, 43 of about 67 locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: The roadmap builds Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre consists of very stable distributions, with the inner-form map τ_G. It rests on Hansen–Kaletha–Weinstein's character formula (HKW22) and Fu's weight equidistribution (FU25), and sits on Fargues–Scholze's geometrization (FS24). This rests on the README's motivation and on H26 §1.1.

## Not verifiable

- Casselman, Proposition 2.3.1 (the route of SmoothRepresentationsOfLocalGroupsPartII §3.2): not opened, because this roadmap does not cite it directly.
- Kazhdan 1986, Theorem 0: not opened, because it is cited through H26 §2.1 only.

## Source issues

- **Misprint** in H26 at §2.1, p. 5: the source says the subgroup K in its constant-term formula f ↦ f_M may be any open compact subgroup; it should be a maximal compact K with G(E)=P(E)K (for instance a special one), without which the trace identity fails; affects nothing.

## For the human reviewers

- **Scope.** The description says that 83 dependencies are dropped for cycles in 28 components of the roadmap graph. This review raises the two-way citation it adds (R01). Whether a two-way citation between two roadmaps already on `main` is acceptable when it is acyclic section by section is a policy question for the humans.
