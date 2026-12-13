# Review of AlgebraicModuliForArithmeticGeometry (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `382c87f`. The one finding of the previous review is repaired: §8.4 now cites the finiteness of coherent cohomology with proper support and the two inputs of Artin's criterion its route uses, and the new argument for the diagonal is correct. Both small corrections are repaired as well. No finding remains; there are three format notes, none blocking, and nothing new is left for a human to decide.

## N01 — Untouched text: `AlgebraicGeometry.Scheme.Pullback` in the `*Needs:*` line of §7.6a is a namespace

Line 9333 cites Mathlib `AlgebraicGeometry.Scheme.Pullback`, which at the pin is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`, not a declaration. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used. Carried over; for a separate pull request.

## N02 — Two other open pull requests add a §7.10.3 to this roadmap with other statements

#4856 and #5289 each add a section numbered 7.10.3 at the end of Layer 7, and both conflict with this head in this README. The second to merge renumbers its addition and its citations (here those of AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.5 and of the Downstream consumers paragraph).

## N03 — The two new sentences on nefness name the pinned commit by its hash

The sentence added to §9.10 (line 10091) and the one added to the Tau Ceti contracts (line 10462) say "the Tau Ceti commit `f98bd9c` that `lake-manifest.json` pins". The hash is right today (the manifest's revision is `f98bd9c3c2…`) and goes out of date at the next change of the pin, while the declaration stays. "the pinned Tau Ceti" would say the same without ageing.

## Previous findings

- R01 — repaired: the `*Needs:*` line of §8.4 now lists "§7.3 (`cohStackFiniteTypeModel` (ii), `coherentModuleHom`, `coherentModuleIsom`)" and "EnhancedDerivedSheaves §E1.9 (*spaceProperSupport_coherent* …)"; the route represents the diagonal and derives the finite dimension; Layer 8's Dependencies name §E1.9.
- C01 — repaired: the docstring reads "Weil and Cartier divisors and nef line-bundle classes (`TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`), but neither big divisors nor multiplier ideals"; §9.10 names the declaration.
- C02 — repaired: "the source states the theorem without proof: it refers to Raynaud's exposé, which gives Grothendieck's proof (its reference [Ra71], Theorem 1.1), and names the two main ingredients".
- N01 — not repaired: line 9333 still reads "Mathlib `AlgebraicGeometry.Scheme.Pullback`"; untouched text, written again above as a format note.
- N02 — not repaired (nothing to repair at this head): #4856 and #5289 still add a §7.10.3; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §8.4, diagonal (new route) | `Z_1 = Z_2`; `Z_1 ≠ Z_2` over a field; `Z_1 = ∅` | `φ = id` unique; `φ∘q_1 = q_2` forces `ker q_1 = ker q_2`, so empty locus; `Isom(0, O_{Z_2})` nonempty iff `Z_2 = ∅` | Equaliser in `Hom(O_{X_T}, O_{Z_2})`, affine hence separated over T, so closed; a monomorphism to T. True |
| §8.4, hypotheses of §7.3 for the diagonal | `F = O_{Z_1}`, `G = O_{Z_2}`; `F = O_{X_T}`, `G = O_{Z_2}` | `O_{Z_i}` finitely presented, T-flat, proper support (both Isom hypotheses); `coherentModuleHom` needs neither flatness nor proper support of `F` | Covered by `coherentModuleIsom` and `coherentModuleHom` as stated at lines 8950, 8964 |
| §8.4, finite-type model | `B = Spec Λ`, `Λ = colim` of finite-type ℤ-algebras | every ring is such a colimit; (ii) gives separated finitely presented `X_i → Spec Λ_i` with `X ≅ X_i ×_{Λ_i} Λ` | Agrees with `cohStackFiniteTypeModel` (ii), line 8915 |
| §8.4, finite dimension | `C = Spec k[x]/(x²) ⊂ A¹`; `C = ∅`; `X_K` not proper | `Hom((x²), k[x]/(x²))` dim 2; `0`; support of `Hom(I_C, O_C)` killed by `I_C`, so inside `C`, proper over `K`; `X_K` locally of finite type, quasi-separated, `Spec K` Noetherian | Hypotheses of §E1.9 met with `q = 0`; true |
| §9.10, new sentence on `IsNef` | `O(n)` on `P¹` | `χ(O(n)) − χ(O) = (n+1) − 1 = n = deg c_1`; `IsNef` quantifies over integral closed curves proper over `k` with `0 ≤ intersectionNumber`, which is `eulerDegree` of the pullback | Agrees with the pin; §5.3 `c1_degree_curve` gives the equality through §3.3's degree `χ(E) − r·χ(O)` |
| §7.10.3, proof paragraph | Kleiman after Theorem 4.18.5 | the source credits [Ra71, Thm. 1.1] with Grothendieck's proof and names Oort dévissage and nonflat descent | Agrees (`kleiman_picard` line 1677, printed p. 35) |
| Docstring of `Suggested.lean` | nef, big, multiplier ideals at the pin | `LineBundleClass.IsNef` present; no big classes, no multiplier ideals | True |

The rows for the untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.4 | EnhancedDerivedSheaves §E1.9 | yes | yes | on `main`, not changed here; *spaceProperSupport_coherent*: `f` locally of finite type and quasi-separated, `Y` Noetherian, coherent `M` with proper scheme-theoretic support, every `R^q f_*M` coherent |
| §8.4 | SchemeAndStackFoundations §0.9 | yes | yes | limits and Noetherian approximation; the model of the space `X` is now taken from §7.3 |
| §8.4 | SchemeAndStackFoundations §§1.9–1.11 | yes | yes | the gloss of §1.11 now reads "quasi-coherent modules on spaces", as the section has it |
| §9.10 (nefness sentences) | SchemeAndStackFoundations §5.3 | yes | yes | `c1_degree_curve`: on a proper curve the degree of `c_1(L) ∩ [C]` is §3.3's degree |
| §9.10 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | on `main`, not changed here; *Divisorial log structures*: `X` regular Noetherian, `D` strict normal crossings, `M_D = O_X ∩ j_*O_U^×`, étale-local chart `ℕ^s → O_X` from the local equations; §9.10's regular Noetherian base places `(X,D)` in this scope |
| §9.10 | CrystallineCohomology §CR.5.1 | yes | yes | on `main`, not changed here; *Logarithmic differentials* (presentation `Ω¹ ⊕ B⊗P^gp` modulo `dα(p) − α(p)⊗p`), *Log de Rham complexes* (`Ω^q_log = ∧^q Ω¹_log`, `d(dlog m) = 0`), *Logarithmic Cartier isomorphism* (fine log smooth of Cartier type, characteristic p) |
| §9.10 | StableReduction Layer 2 | yes | yes | on `main`, not changed here; §2.1: over locally Noetherian bases, coherent higher direct images under proper morphisms, cohomology and base change, Grauert, semicontinuity; used for the spreading-out step of the degeneration |
| Supplier contracts | EnhancedDerivedSheaves §E1.9 | yes | yes | same target as above |

- **Source locators checked against the text:** 3 (Stacks Proposition 99.9.4, tag 0D01, `stacks_quot` line 1177; Remark 99.7.10, tag 0CZV, line 969; Kleiman Theorem 4.18.5 and the paragraph after it, lines 1672–1678).
- **Seeded sample.** Two of the fifteen targets lie in changed passages: §8.4, whose two locators were checked as above, and §9.10, whose changed sentence carries no source locator (its supplier citation and its library declaration were checked instead). The README flags no locator as unverified.
- **Library declarations opened at the pin:** 3 (`TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`, `TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Basic.lean`; `LineBundleClass.intersectionNumber`, `IntersectionNumber/Basic.lean`; `InvertibleSheaf.eulerDegree`, `LineBundle/Degree.lean`); the manifest pins Tau Ceti at `f98bd9c3c2…`.
- **Cross-roadmap citations resolved:** 8 (table above); EnhancedDerivedSheaves, SchemeAndStackFoundations, CrystallineCohomology and StableReduction are on `main` and the pull request does not change them.
- **Record.** Against the merge base: 0 headings removed, 3 added, 9 layers kept under their ids; no Lean declaration added, removed or restated. The change since `382c87f` touches no heading and no declaration (the Lean file changes two docstring lines).
- **Automatic checks and elaboration.** The worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 51, 76, 90, 122, 134) and nothing else. No statement changed, so the one-tactic probe was not repeated.
- **Changes outside the folder.** Every file the pull request changes against `main` lies in a roadmap folder that is the pull request's own; the other files changed since `382c87f` come from the merge of `main`.
- **Pull request text.** The sentences of the description on this roadmap that were read (the §9.10 projection formula, the three corrected glosses, the nefness sentence) agree with the head; this round adds no section, supplier or declaration that they would have to state.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero; nothing shared. #4856 and #5289 share the id 7.10.3 (N02).

Source independence: changed passages only; 3 passages compared with 2 sources (Stacks, Kleiman), none shared beyond forced terminology (at most 3 consecutive words); the argument for the diagonal of §8.4 is the roadmap's own. Arrangement not compared: no layer added, removed or reordered.

Research link: §9.12 is Ein and Lazarsfeld's global division theorem (1999), the algebraic Skoda theorem behind their geometric effective Nullstellensatz; §7.10.3 is the Grothendieck–Raynaud relative representability behind Murre–Oort's Picard scheme of a proper variety (Kleiman 2005); §8.4 is the Hilbert space of the Stacks project. Rests on the README and the sources read.

## Not verifiable

- Raynaud's proof of the theorem of §7.10.3 (Kleiman's reference [Ra71], an exposé of SGA 6, Springer Lecture Notes 225): no legal copy found; only Kleiman's statement and attribution were read.
- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6 (secondary locator of §9.12): a paywalled book, recorded as uncertified; not read.
- The end of the pull request's description (after its paragraph on AdelicHeightsAndSuccessiveMinima) was not available to this review; its sentences on §§7.10.3, 8.4 and 9.12 were read by the previous review and this round changes nothing they describe.

## Source issues

- none

## For the human reviewers

- The decision on sections of the family that a general roadmap states in full was applied: §9.12 states Ein–Lazarsfeld's theorem in full, and MultiplierIdealsOfPairsAndPointSeparation 9.12 cites it on a `*Corollary of:*` line.
