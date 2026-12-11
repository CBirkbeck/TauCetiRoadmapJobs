# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at 4b6d70e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `8671a3a`. I checked every rewritten line: the new route of §6.3 with the two inputs it now owns (the Lubin–Tate mapping property and the uniqueness of formal group laws of exact height n over strictly henselian local rings), their two Checks, the thirteen changed Needs and Dependencies lines, the scope paragraph, the Mathlib and EllipticCohomology contracts and the two new references, against Lurie's Theorem 5.0.2(ii), Lecture 13 Theorem 11, Yuan §4 and the cited supplier sections. The previous finding is repaired and no finding remains. There are two small corrections and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

Previous review (at 1b86216), remark by remark:

- R01 (§6.3 cited EllipticCohomology E2 for a mapping property it does not state): repaired. §6.3 now says "The route uses two inputs that no supplier states; this target owns them", and states the mapping property for "a K(n)-local E∞ ring that is complex orientable and weakly 2-periodic" and the uniqueness for "a strictly henselian local ring … and F, F′ formal group laws over A of exact height n≥1", each with a locator and a Check. Both statements agree with their sources (table below).
- C01 (fifteen inherited supplier gaps): untouched text, unchanged; it is C02 below.
- N01 (bare supplier entries beside specific ones): repaired. §§6.3 and 8.5 and the Dependencies of Layers 6 and 8 read "EllipticCohomology E2 items 2–3 and 6"; §4.31 has one E5 entry.
- N02 (line numbers of text extractions in locators): untouched text, unchanged; it is N01 below. The locators this change adds carry none.
- The question on the K(2)-local Galois property in §8.6: answered by the description (the level-three Galois extension is stated only in ChromaticHomotopyTheory §5.1, which is downstream).

## C01 — The last step of §6.3's new route passes from T(n)- to K(n)-localization, which purity does not give, and the section that gives it is not in the Needs line

The route (line 1648) ends: the K(n)-localization of R^sh_𝔭 "has nonzero T(n+1)-local K by purity". §5.5 gives L_T(n+1)K(R^sh_𝔭)≃L_T(n+1)K(L_(T(n)∨T(n+1))R^sh_𝔭), and since R^sh_𝔭 is T(n+1)-acyclic the right-hand ring is L_T(n)R^sh_𝔭. To reach the K(n)-localization one needs L_T(n)R^sh_𝔭≃L_K(n)R^sh_𝔭, which holds because R^sh_𝔭 is complex orientable; Yuan's proof cites exactly this at that step (yuan line 350, manuscript p.9). For a ring that is not an MU-module it fails: a ring telescope T(n) is T(n)-local, and it is K(n)-local only if the telescope conjecture holds at height n. An implementer following the Needs line finds §5.5 and §4.4 (acyclicity of rings only), and neither bridges the two localizations.

The owner exists: BordismFormalGroups F6.4 proves L_n^fN≃L_nN for every homotopy MU_(p)-module N, and applying L_F(n) to both sides gives the comparison. The smallest change is to say so in the sentence ("…by purity and the agreement of T(n)- and K(n)-localization on complex-orientable rings, BordismFormalGroups F6.4") and to add F6.4 to §6.3's Needs and to Layer 6's Dependencies, which name F1–F3 and F6.2 only. In the same line, the new route's "L_K(n+1)R=0" is §4.25 with §4.4, also not listed in §6.3's Needs (Layer 6's Dependencies cover it through "Layer 4").

## C02 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts`. The tokens gap:multiplicative-postnikov, gap:nilpotent-kzero, gap:spectral-etale-descent, gap:spectral-strict-henselian-detection, gap:suslin-algebraically-closed-comparison, gap:elliptic-level-three-galois, gap:elliptic-spectral-affineness, gap:localizing-nisnevich-descent, gap:localizing-derived-blowup, gap:abstract-blowup-noetherian-approximation, gap:abstract-blowup-platification-domination, gap:kh-simplicial-model, gap:kh-regular-comparison, gap:kv-relative-comparison and gap:kh-nilpotent-invariance were on `main` and this change leaves them as they were. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it (as the description explains for the level-three Galois extension), and cite that section.

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout (274 occurrences, for example "yuan line 58, Theorems A and C" at the head of §6.3). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem and the printed page, so dropping "line N" loses nothing. The locators added by this change (lurie-ell2, lurie-252x-13, yuan Lemma 4.6) are already in the right form.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.3 mapping property | n=1, k=𝔽_p, Ĝ_m; R=E₁, R=0 | R=E₁: π₀R/I₁=𝔽_p, pairs=Aut(Ĝ_m/𝔽_p)=ℤ_p^×=E∞ self-maps of KU_p. R=0: one pair, Map=point. Over π₀R: no map 𝔽_p→ℤ_p | sound; matches lurie-ell2 line 7449 (Thm 5.0.2(ii), printed p.217), yuan line 287 |
| §6.3 mapping property, hypotheses | "complex periodic" in the source | Lurie: complex orientable and weakly 2-periodic, K(n)-local; README states the same three; Yuan's strict 2-periodicity is a special case | sound |
| §6.3 uniqueness over strictly henselian rings | A=𝔽_p; A=𝔽̄_p[[u]] | 𝔽_p: forms of Ĝ_m are Hom(Ẑ,ℤ_p^×)=ℤ_p^×, nontrivial ones not isomorphic. 𝔽̄_p[[u]]: v₁=u non-unit; v₁′=b^(1−p)v₁ (lurie-252x-13 line 64, Remark 4), so ≠ unit 1 | sound; lurie-252x-13 lines 149–155 (Thm 11 and next paragraph, printed p.4) |
| §6.3 uniqueness, route | finite étale A→B injective, A strictly henselian | B≅A^r, injective forces r≥1 on each component of the previous stage, so a section extends stage by stage | sound |
| §6.3 route, height at 𝔭 | n=1, R=E₂^tCp | height >1 excluded: L_T(2)R=0 (§4.25, §4.4); height 0: p unit in local ring, R^sh T(1)∨T(2)-acyclic, K vanishes by §5.5. So I₁=(p)⊂𝔭, v₁ unit | sound; yuan lines 362–373 (Lemma 4.6, p.9) |
| §6.3 route, last step | ring telescope T(n) vs MU-module | purity reaches L_T(n)R^sh; L_T(n)=L_K(n) needs MU-module (F6.4); fails for T(n) itself unless telescope conjecture | C01 |
| §6.3 theorem (headline) | n=1, E₁=KU_p | L_T(2)K(KU_p)≠0; lower bound uses two-height purity | sound (unchanged statement) |
| §6.1a setting | h=1, k=𝔽_p | E2 item 6: A(k,Γ₀)=ℤ_p, 𝔪=(p), π₀/𝔪=k; matches §6.1a's 𝔪=(p,u₁,…,u_(n−1)) at n=1 | sound |
| §8.6 setting (changed sentence) | p=2, p=3 | E6 item 1 and E3 item 1 exist at this head and state the equivariant comparison and E₂^hG₂₄; orders 48 and 12·2=24 | sound |
| §4.46 Theorem A, §5.5 purity (headlines) | A=H𝔽_p, n=1 | L_(T(0)∨T(1))H𝔽_p=0 and L_T(1)K(𝔽_p)=0 | sound (untouched) |
| Lean James theorems (headline) | unchanged file | elaboration: five `sorry` warnings only | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableHomotopyKTheoryPartII §§4.4–4.5 | yes | yes | P_p on R⁰(X) for an E∞-ring R; the transfer ideal I_p(R,X); entry unchanged by this pull request |
| §4.26 | EllipticCohomology E2, item 6 | yes | yes | E∞ realization with marking at every finite height |
| §4.26 | BordismFormalGroups F1–F3 | yes | yes | Layers 1–3: formal-group algebra, orientations, Honda law, E(n), K(n); entry unchanged |
| §4.26 | EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3 | yes | yes | limits and stability; algebras, modules, stable monoidal structures; compact generation, presentability; entry unchanged |
| §4.27 | EllipticCohomology E2, item 6 | yes | yes | as for §4.26 |
| §4.27 | BordismFormalGroups F6.2–F6.3 | yes | yes | nilpotence; finite height, periodicity and telescopes; entry unchanged |
| §4.29 | EllipticCohomology E2, item 6 | yes | yes | as for §4.26 |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes | yes | plus construction, group completion, deloopings, the K-theory spectrum, completion; entry unchanged |
| §4.31 | BordismFormalGroups F6.1 | yes | yes | spectral Bousfield localization; entry unchanged |
| §4.31 | EllipticCohomology E5 items 1–3 | yes | yes | R-lines and BGL₁R, Thom R-modules, E_n structure with its mapping property |
| §4.32 | EllipticCohomology E5, items 2–3 | yes | yes | stable J-homomorphism; E₁ Thom rings on ΩJ_rS² |
| §4.32 | BordismFormalGroups F6.3 | yes | yes | periodicity, Margolis homology, Adams comparisons; entry unchanged |
| §6.1a | EllipticCohomology E2, item 6 | yes | yes | E(k), k perfect |
| §6.1a | RefinedTraceMethods §6.1 | yes | yes | its statement "Spherical lifts of perfect δ-rings": S_B with the mapping-space universal property; entry unchanged |
| §6.1a | PrismaticCohomology §0.65 | yes | yes | perfect δ-rings and Witt vectors of perfect rings; entry unchanged |
| §6.1a | BordismFormalGroups F1–F3, F6.2 | yes | yes | Morava E-theory coefficients; nilpotence; entry unchanged |
| §6.1a | EnhancedDerivedSheaves E5:abstract.1–4, E5:presentability.1–3 | yes | yes | commutative algebra and module objects, compact objects, presentability; entry unchanged |
| §6.2 | EllipticCohomology E2, item 6 | yes | yes | E(k), k perfect |
| §6.3 | EllipticCohomology E2 items 2–3 and 6 | yes | yes | E(k,G₀) with its marking; the same-height mapping statement is the special case R=E(k′,G₀′) |
| §6.3 | BordismFormalGroups F1.5 | yes | yes | height ideals over any ring, Araki p-series, Lazard over separably closed fields, Galois twists of 𝔾_m |
| §6.3 | BordismFormalGroups F2.1 | yes | yes | E^*(CP^∞)=E^*[[x]] and the formal group law of an orientation |
| §6.3 | Mathlib `HenselianLocalRing`, `IsSepClosed` | yes | yes | `Mathlib/RingTheory/Henselian.lean`, `Mathlib/FieldTheory/IsSepClosed.lean` at the pin |
| §6.3 | RefinedTraceMethods §§2.3, 2.9 | yes | yes | Postnikov bounds and the Tate fixpoint lemma; TC and its fiber formula; entry unchanged |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | circle actions, Tate constructions, relative cyclotomic traces; entry unchanged |
| §6.3 | KTheoryFiniteLocalFields §§1.6, 6.5a | yes | yes (fields; the spectral case is the two inherited gaps the line names) | entry unchanged |
| §6.3 (route, not in Needs) | BordismFormalGroups F6.4 | yes | yes | L_n^fN≃L_nN for homotopy MU_(p)-modules; C01 asks for the citation |
| §8.4 | EllipticCohomology E2, item 6 | yes | yes | semilinear 𝔾(k,Γ₀)-action |
| §8.4 | GeneralizedCohomology G2, G5.1 | yes | yes | the spectral model; finite spectra and Spanier–Whitehead duality; entry unchanged |
| §8.5 | RefinedTraceMethods §4.10 | yes | yes | K-theory as tensor unit of finitary invariants; entry unchanged |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | pairings, the graded ring, transfers and the projection formula; entry unchanged |
| §8.5 | EllipticCohomology E2 items 2–3 and 6 | yes | yes | finite H⊂𝔾(k,Γ₀) |
| §8.6 | EllipticCohomology E1–E4, E6; E6 item 1; E3 item 1 | yes | yes | K(2)-local level-three comparison at 2; E₂^hG₂₄ at 3; the level-three Galois extension stays the inherited gap the line names |
| Layers 4, 6, 8 Dependencies | the items above | yes | as in their sections | mirror the Needs lines |

- Source locators checked against the text: 6 (lurie-ell2 Theorem 5.0.2(ii), printed pp.216–217; lurie-252x-13 Theorem 11 and the following paragraph, printed p.4, and Remark 4; yuan Theorem 4.2, pp.7–8; yuan Lemma 4.5; yuan Lemma 4.6 and the end of the proof of Theorem A, p.9).
- Library declarations opened at the pin: `HenselianLocalRing` (`Mathlib/RingTheory/Henselian.lean`), `IsSepClosed` (`Mathlib/FieldTheory/IsSepClosed.lean`).
- Cross-roadmap citations resolved at this head: EllipticCohomology E2 item 6 (read in full), BordismFormalGroups F1.5, F2.1 and F6.4; the remaining supplier items of the changed lines as resolved in the previous round, their text unchanged since.
- Record: headings 0 removed, 0 added; 10 layers kept with their titles; Lean declarations unchanged.
- Seeded sample: none of the fifteen targets (§§2.1, 3.4, 4.4, 4.10, 4.14, 4.15, 4.16, 4.22, 4.28, 4.40, 5.2, 7.1, 8.1, 9.3, 9.6) lies in changed or affected text; §4.4, §4.22 and §5.5 were read as context for the route of §6.3.
- Automatic checks: every check passed. Dependency check, my run: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`. Nothing changed outside the pull request's own folders.
- Elaboration: `lake env lean` exits with five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged by this pull request, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175.
- The pull request's text: the note "Two inputs that GeneralAlgebraicKTheoryPartII §6.3 now states itself" matches the head sentence by sentence; the kept token gap:elliptic-level-three-galois is listed with its reason. Downstream-use check: not run (a review of the change).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups. Morava E-theory at every finite height and maps between realizations of one height: EllipticCohomology E2 item 6. Maps from a Morava E-theory into an arbitrary complex-periodic K(n)-local ring, and formal group laws of exact height over strictly henselian rings: no other roadmap states either; §6.3 here owns them (BordismFormalGroups F1.5 owns the field case). Agreement of finite and Johnson–Wilson localization on MU-modules: BordismFormalGroups F6.4. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. Spherical lifts: RefinedTraceMethods §6.1.

Source independence: changed passages only. 7 passages (the route of §6.3, its two input statements, its two new Checks, the new scope sentence, the Mathlib contract sentence) compared with 3 sources (lurie-ell2 Theorem 5.0.2, lurie-252x-13 Theorem 11, yuan §4), none shared beyond formulas. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which I read.

## Not verifiable

- lmmt Corollary 4.21(iv) and its proof (§8.6, whose setting sentence changed): settled as uncertified, so there is no text to read.
- The seeded sample targets lie in untouched text that the change does not affect and were not reread this round.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it; in the changed text it backs §8.6.
