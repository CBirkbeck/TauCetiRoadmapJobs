# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** Accepted with no findings. Since the last reviewed head the two remaining declared supplier contracts are gone because the routes that used them were rewritten: §PA.0.6 now reduces flattening of a finite-type morphism to the module theorem piece by piece, as the proof of Stacks 081R does, and §PA.4.6 takes the log smoothness of the quotient from the chart computation in the proof of ILO X Theorem 1.1; both routes agree with the sources and are mathematically sound. The other changed lines are the section-id citations brought in from main, all of which resolve. One small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The Dependencies of Layer PA.0 still name the factorization contract that this head removes

In the Dependencies paragraph of Layer PA.0 (line 349) the list still contains "TauCetiRoadmap.SchemeAndStackFoundations §0.9, finite-type factorization contract". The contract it points to (the factorization of a finite-type quasi-separated morphism through a closed immersion into a finitely presented one) is deleted from the supplier contracts at this head, the *Needs:* line of §PA.0.6 no longer lists it, and the new route of §PA.0.6 does not use it; SchemeAndStackFoundations §0.9 states no such factorization. A reader of the layer's Dependencies is sent to a contract that exists nowhere.

Deleting that one item from line 349 makes the paragraph agree with §PA.0.6.

## N01 — The proviso on strict localizations is always met

The contract on LefschetzPencilsAndVanishingCycles §0.16 restricts the strict-localization instance to quasi-excellent strict local rings (line 1724), while the route of §PA.4.4 (line 949) lists strict localizations without proviso. For the X of §PA.4.4 the proviso always holds, since quasi-excellence is stable under strict henselization (ilo14, Exposé I, §8); a clause saying so would remove the apparent mismatch.

## Previous findings

- none: the previous report (of `1e7b061`) had no findings. Its two small corrections and one format note:
- C01 (two declared contracts) — repaired: neither "must provide" paragraph nor any `gap:` token remains; §PA.0.6 and §PA.4.6 carry routes that need neither statement. One stale pointer to the first contract is left (C01 above).
- C02 (merge-order block omits #4629) — not repaired: deferred (D01).
- N01 (strict localizations) — not repaired: the route of §PA.4.4 is unchanged (N01 above).

## Deferred findings

- D01 — resolved: #4628 is on main and merged into this branch; #4629 at its present head no longer changes this folder; only #5417 does, and it merges cleanly.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §PA.0.6 route: an affine open W of X has an S-immersion into `A^n_S`, closed in a quasi-compact open V | S qcqs not affine; W = Spec B; affine opens `S_j` of S | `W ×_S S_j` is covered by finitely many D(g), g ∈ B; coordinates g and numerators of generators of `B_g` give closed immersions D(g) → D(x_g) | True; as Stacks 081R proof (flat.pdf line 4265) | None |
| §PA.0.6 route: (ii) applies to `i_*O_W` on V | Hypotheses of Stacks 0815 | V quasi-compact, open in `A^n_S` so locally of finite presentation; `i_*O_W` of finite type; over U, `W_U → V_U` closed and locally of finite presentation, so the module is finitely presented, and flat over U | Hypotheses met | None |
| §PA.0.6 route: the blow-up of the product ideal flattens every W | Ideals I, J with flat strict transform W′ over `Bl_I` | `Bl_{IJ}` = blow-up of `Bl_I` in J·O; V(IJ) = V(I) ∪ V(J), disjoint from U; exceptional equation is a nonzerodivisor on the flat base change of W′, so no torsion: strict transform = base change | True | None |
| §PA.0.6: Bl₀ A² → A² flattened by blowing up the origin | X = Bl₀A², S = A², U = A² ∖ 0 | Strict transform of X along Bl₀A² → A² is the diagonal component, isomorphic to S′ = Bl₀A²: flat | Agrees with the Example | None |
| §PA.4.6 route: quotient log smoothness is a chart check, cover composed afterwards | ilo14 lines 6628–6773 (X §1.8), 6774–6781 (Remark 1.10, Theorem 1.11) | Claim of §1.8 covers both (X′,Z′) and (X′/G,Z′/G); (*) proves g on `Y′₁` log smooth first (Q^gp → R′^gp injective, torsion of cokernel invertible), then gβ by composition; Remark 1.10 says exactly this order | Route as in the source; Theorem 1.11 not needed | None |
| §PA.4.6 route: checks are local and extend to inertia specializing actions | ilo14 lines 7218–7222 (X Theorem 3.1.5, proof) | The proof says the verification of the properties of 1.1 is local on X and applies to non-separated schemes; part (i) gives the modification for inertia specializing actions | Supported | None |
| §PA.4.6 locators: "proof §§1.3–1.8, pp. 139–148; Remark 1.10, p. 148" | Running heads | §1.8 opens under head 146 (file 152); Remark 1.10 under head 148 (file 154) | Correct | None |
| §PA.4.6 sanity instance: trivial G | G = 1, X′ = X, cover the identity | Quotient = X′, log smooth over (S, W) by hypothesis; cokernel of the Kummer map trivial | Consistent | None |
| *Needs:* lines now citing LocalFieldsRamificationPartII by section | 13 ids: §§0.1–0.4, 1.1, 2.1, 2.3, 2.4, 2.8, 2.10, 5.3, 5.4, 6.4–6.5 | Each is a heading or bold label there; the supplier's former-identifier table maps the old slugs to the same sections (tame-extension → §2.4, tower-laws → §2.8, abhyankar-and-rank → §5.3, maximal-p-extension → §0.4, …) | All resolve to the object formerly cited | None |
| *Needs:* lines now citing this roadmap's own units as §n.m | 50 distinct bare ids in 64 *Needs:* lines | 37 are `###` headings, 13 numbered bold labels (1.2–1.4, 1.6, 1.7, 2.2, 2.3, 2.5, 2.6, 3.2, 3.5–3.7); 0 missing | All resolve | None |
| Description: "4 more declarations are settled in their consumer, AdicCoefficientsAndComparisonsPartII"; title "Close 54" | Contract slugs on main against head | main: 7 slugs; head: 0; 3 became citations (LocalFieldsRamificationPartII §0.4, LefschetzPencilsAndVanishingCycles §§0.13, 0.16), 4 settled here. 35 + 4 + 6 + 4 + 1 + 2 + 2 = 54 | True | None |
| Layer PA.0 Dependencies (line 349) | Item "§0.9, finite-type factorization contract" | Contract absent at head; §PA.0.6 *Needs:* drops it | Stale | C01 |

The rows for untouched statements stand as in the previous review, of `1e7b061`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §PA.0.6 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 strict transforms, §4.12 generic flatness and flattening | — |
| §PA.0.6 | SchemeAndStackFoundations §§0.9, 0.16–0.21 | yes, on main | yes: limits and approximation; the new route itself uses only §4.11–4.12 | harmless surplus |
| §PA.0.6 | StableReduction Layer 4 | yes, on main | yes: blow-ups | — |
| §PA.4.6 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | yes: very tame quotient exists and is a Kummer étale cover; relative theorem with log smooth quotient pair in the separated case | — |
| §PA.4.6 | CrystallineCohomology CR.5:log-algebra.3 (Log smooth morphisms) | yes, on main | yes: definition and composition, used for g∘β | — |
| §PA.4.6 | CrystallineCohomology CR.5:log-algebra.3 (Kummer étale morphisms) | yes, on main | yes: Kummer étale = Kummer and log étale | — |
| §PA.4.6 | CrystallineCohomology CR.5:log-algebra.4 (Log smoothness over log regular schemes) | yes, on main | yes | untouched |
| §PA.0.4, §§PA.2.1–PA.2.6, §PA.5.2a, §PA.5.2b | LocalFieldsRamificationPartII §§0.1–0.4, 1.1, 2.1, 2.3, 2.4, 2.8, 2.10, 5.3, 5.4, 6.4–6.5 | yes, on main | yes: the sections its former-identifier table assigns to the slugs previously cited | ids only changed |
| 0.3 | SchemeAndStackFoundations §§0.9, 0.16–0.21; §§4.11–4.20 | yes, on main | yes: §0.9 limits and approximation, §§0.16–0.21 catenary, Cohen–Macaulay, Nagata, excellent; §4.11 modifications and strict transforms, §4.12 flattening and Chow, §4.16 alterations | local id only changed |
| 0.4 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 modifications and strict transforms, §4.12 flattening and Chow, §4.16 alterations | local id only changed |
| 0.6 | SchemeAndStackFoundations §4.11, §§4.11–4.20, §§0.9, 0.16–0.21, §0.9 | yes, on main | yes: §4.11 strict transforms, §4.12 generic flatness and flattening, §0.9 approximation | route changed; rows above |
| 0.6 | StableReduction Layer 4 | yes, on main | yes: blow-ups of quasi-coherent ideals and strict transforms | — |
| 0.7 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.12 flattening, domination and Chow's lemma | local id only changed |
| 0.7 | StableReduction Layer 2; Layer 4 | yes, on main | yes: §2.5 projective morphisms and relative Proj; Layer 4 blow-ups | local id only changed |
| 0.9 | StableReduction Layer 2 | yes, on main | yes: §2.5 projective morphisms, for the projective variant | local id only changed |
| 0.10 | SchemeAndStackFoundations §§0.9, 0.16–0.21; §§4.11–4.20 | yes, on main | yes: §0.20 finite normalization of Nagata schemes, §4.13 regular one-dimensional schemes, §4.16 | local id only changed |
| 0.11 | SchemeAndStackFoundations §§0.9, 0.16–0.21; §§4.11–4.20 | yes, on main | yes: §0.21 quasi-excellence, §4.13 regularity, §4.17 snc divisors | local id only changed |
| 0.11 | StableReduction Layer 4 | yes, on main | yes: blow-ups and resolution on surfaces | local id only changed |
| 0.12 | SchemeAndStackFoundations §§0.9, 0.16–0.21; §§4.11–4.20 | yes, on main | yes: §0.21 quasi-excellence, §4.16 alterations, §4.17 snc divisors | local id only changed |
| 0.12 | StableReduction Layer 2 | yes, on main | yes: §2.5 projective morphisms | local id only changed |
| 1.7 | ClassicalAdicEtaleCohomology §2.4 | yes, on main | yes: normal models and the Zariski–Riemann limit | local id only changed |
| 1.8 | ClassicalAdicEtaleCohomology §2.4 | yes, on main | yes: normal models and the Zariski–Riemann limit, the object compared with | local id only changed |
| 1.8 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 modifications, the index category of the limit | local id only changed |
| 2.5 | LocalFieldsRamificationPartII §§6.4–6.5, §0.4, §0.2 | yes, on main | yes: tameness of p-closed valued fields and its separable export; maximal prime-supported extensions; prime-supported algebraic extensions | ids only changed; row above |
| 2.6 | LocalFieldsRamificationPartII §§6.4–6.5, §0.3, §2.10, §0.4 | yes, on main | yes: prime-supported closed fields; the tame tower under perfection; maximal prime-supported extensions | ids only changed; row above |
| 3.4 | SchemeAndStackFoundations §0.20 | yes, on main | yes: Japanese and Nagata rings, finiteness of normalization in a finite extension | local id only changed |
| 3.6 | SchemeAndStackFoundations §0.20; §§4.11–4.20 | yes, on main | yes: §0.20 finite normalization; §4.12 flattening by blow-up, §4.11 strict transforms | local id only changed |
| 4.1 | CrystallineCohomology CR.5:log-algebra.1 (Étale log structures, Saturated monoids, Fine monoids); CR.5:log-algebra.4 (Divisorial log structures, Log regular schemes) | yes, on main: each a bold label of the named section | yes | local id only changed |
| 4.2 | CrystallineCohomology CR.5:log-algebra.1 (Log charts, Saturated monoids); CR.5:log-algebra.2 (Log fiber products) | yes, on main | yes | local id only changed |
| 4.2 | LefschetzPencilsAndVanishingCycles §0.10; §0.13 | yes, on main | yes: §0.13 log blow-ups and saturation; §0.10 logarithmic actions | local id only changed |
| 4.2 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 modifications | local id only changed |
| 4.2 | StableReduction Layer 4 | yes, on main | yes: blow-ups of ideals | local id only changed |
| 4.3 | CrystallineCohomology CR.5:log-algebra.1 (Log charts, Saturated monoids) | yes, on main | yes | local id only changed |
| 4.3 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | yes: fs log regular schemes with logarithmic actions | local id only changed |
| 4.3 | ResolutionOfSingularitiesCharacteristicZero §§7.5–7.6 | yes, on main | yes: strong non-embedded resolution, functorial for all regular morphisms | local id only changed |
| 4.4 | LefschetzPencilsAndVanishingCycles §0.10 (very tame quotients, logarithmic actions); §0.16 | yes, on main | yes: §0.10 very tame actions and their quotients; §0.16 functoriality of the equivariant log resolution | local id only changed |
| 4.4 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 modifications | local id only changed |
| 4.6 | CrystallineCohomology CR.5:log-algebra.3 (Log smooth morphisms, Kummer étale morphisms); CR.5:log-algebra.4 (Log smoothness over log regular schemes) | yes, on main | yes | rows above |
| 4.6 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | yes: very tame quotient is a Kummer étale cover; separated relative theorem | rows above |
| 4.7 | CrystallineCohomology CR.5:log-algebra.3 (Kato chart criterion) | yes, on main | yes | local id only changed |
| 4.8 | CrystallineCohomology CR.5:log-algebra.3 (Kato chart criterion) | yes, on main | yes | local id only changed |
| 5.2 | SchemeAndStackFoundations §2.20 | yes, on main | yes: relative dualising complexes and their base change | local id only changed |
| 5.2 | StableReduction Layers 2–3 | yes, on main | yes: §2.4 degrees of the dualizing sheaf on components; §3.3 pointed stability | local id only changed |
| 5.2a | LocalFieldsRamificationPartII §1.1, §2.4, §2.3, §5.3 | yes, on main | yes: prolongations; tame extensions; the six extension classes; Abhyankar inequality | ids only changed; row above |
| 5.2b | LocalFieldsRamificationPartII §2.3, §5.4, §5.3 | yes, on main | yes: extension classes; unramified and tame extensions under composition; Abhyankar inequality | ids only changed; row above |
| 5.3 | SchemeAndStackFoundations §4.16 | yes, on main | yes: alterations | local id only changed |
| 5.4 | SchemeAndStackFoundations §4.16 | yes, on main | yes: alterations | local id only changed |
| 5.5 | CrystallineCohomology CR.5:log-algebra.3 (Kato chart criterion); CR.5:log-algebra.4 (Log smoothness over log regular schemes) | yes, on main | yes | local id only changed |
| 5.6 | CrystallineCohomology CR.5:log-algebra.4 (Logarithmic Abhyankar lemma, Log smoothness over log regular schemes) | yes, on main | yes | local id only changed |
| 5.6 | SchemeAndStackFoundations §0.20; §§4.11–4.20 | yes, on main | yes: finite normalization; §4.12 flattening, §4.16 alterations | local id only changed |
| 6.1 | CrystallineCohomology CR.5:log-algebra.2 (Log fiber products); CR.5:log-algebra.4 (Log smoothness over log regular schemes) | yes, on main | yes | local id only changed |
| 6.1 | SchemeAndStackFoundations §0.9; §§4.11–4.20 | yes, on main | yes: noetherian approximation and finite-presentation descent; flattening, alterations | local id only changed |
| 6.2 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.16 alterations, §4.17 snc divisors | local id only changed |
| 6.2 | StableReduction Layer 4 | yes, on main | yes: blow-ups | local id only changed |
| 6.3 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.16 alterations, §4.19 de Jong over a field | local id only changed |
| 6.11 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.18 curve-family alteration, §4.19 de Jong over a field | local id only changed |
| 6.11a | AlgebraicModuliForArithmeticGeometryPartII §4.6 | yes, on main | yes: Zariski's lemma for fibres of fibrations of regular surfaces | local id only changed |
| 6.11a | PurityOfBranchLocus §0.3 | a former section: its table of former sections sends §0.3 to the Tau Ceti declaration `TauCeti.IsRegularLocalRing.free_of_isCohenMacaulay` | yes: the declaration named is the one used | resolves through the table |
| 6.11a | SchemeAndStackFoundations §4.9; §§0.9, 0.16–0.21; §§2.4, 2.6, 2.11; §§3.3–3.4; §3.6; §5.9; §§4.11–4.20 | yes, on main | yes: Stein factorisation; depth and Cohen–Macaulay; cohomology and Hilbert 90; curve degrees and Picard groups (`classGroup_picard_locallyFactorial` in §3.4); relative intersection pairing | local id only changed |
| 6.11a | StableReduction Layer 4 | yes, on main | yes: negative semidefiniteness of the fibre intersection matrix | local id only changed |
| 6.11b | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.11 modifications, §4.16 alterations | local id only changed |
| 6.11b | StableReduction Layer 2 | yes, on main | yes: §2.5 projective morphisms, §2.6 ampleness and global generation | local id only changed |
| 6.12 | SchemeAndStackFoundations §§4.11–4.20 | yes, on main | yes: §4.18 curve-family alteration, §4.20 traits and the semistable alteration theorem | local id only changed |

- Incremental re-review of 128 changed lines since `1e7b061` (59 insertions, 69 deletions, README only): two rewritten routes with their locators and *Needs:* lines, two contracts with their three Checks deleted, and section-id citations taken over from main. Layers: 7 at the merge base, 7 at the head; no heading and no Lean declaration added, removed or restated.
- Source locators checked against the text: Stacks 081R with its proof (Stacks "More on Flatness" lines 4250–4275), ilo14 X §1.8, Remark 1.10, Theorem 1.11 and the proof of Theorem 3.1.5 (lines 6628–6781, 7218–7222), with the printed pages read from the running heads.
- Seeded sample: the sampled targets change only in their *Needs:* ids (for example §0.3, §0.12, §5.3, §6.2, §6.7–6.9); each id resolves (table above).
- Library declarations opened: none new; the generic-étaleness predicate named at line 1690 is declared in SchemeAndStackFoundations' `Suggested.lean`.
- Cross-roadmap citations resolved: 7 in the two rewritten sections and 13 section ids of LocalFieldsRamificationPartII (tables above).
- Pull request text: title and the sentences about this roadmap read against the head; counts computed (table above). No section, headline or declaration is removed; no supplier added or dropped.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0; the only warnings are two `sorry` (lines 127, 137); 6 declarations, unchanged.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder are main's own, brought in by the merge, and the 24 folders the pull request names. AlgebraicModuliForArithmeticGeometry §7.10.3, added by three pull requests (the second to merge renumbers its addition and its citations), is not cited by this roadmap.

Overlap check: read LocalUniformization (main), ToroidalSemistableReduction (main), LogicAndDefinabilityInNumberTheoryPartII (main); nothing shared with the change, which rewrites two proof routes and citation ids; the owners recorded in the earlier reviews stand.

Source independence: changed passages only; 2 changed passages (the routes of §PA.0.6 and §PA.4.6) compared with 2 sources (Stacks 081R proof; ilo14 X §1.8 and Remark 1.10), none shared; largest share ilo14, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers PA.2–PA.6 lead to desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); rests on the README's summary and temkin17 §§2–3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reported the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract as found nowhere; it is declared in that roadmap's own `Suggested.lean`, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
