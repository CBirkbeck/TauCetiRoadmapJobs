# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request #8864 at f01f9a3)
**Verdict:** accepted

**Summary.** Accepted with no findings: an incremental re-review in which the roadmap's own folder is unchanged, the repairs to the four supplier additions leave every citation from this roadmap true, and the checks and the elaboration pass. This round read the pull request's title and description against the head and has three small corrections to the description (two sentences on the Lean file, the renumbering paragraph, and the fingerprint record, which leaves seven units of GaloisActionOnEtaleCohomology unclassified) and three format notes, none blocking. Two facts are left to the human reviewers.

## C01 — Two sentences of the description still describe a Lean file with statements, and the head's file has none

A reader of the description expects headline statements with `sorry` in the roadmap's `Suggested.lean`. At this head the file declares nothing between `namespace` and `end` (its docstring says why none of 4.2, 5.1 and 5.2 is statable at the pins), and it elaborates with no output at all. The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". The other two sentences the earlier review asked for are now right (the two named hypotheses in the summary block, and the Lean statement of SchemeAndStackFoundations §3.9 with its three imports).

Text that would be right: "`Suggested.lean` states no declaration: none of the three headlines is statable at the pins, and its docstring says what each lacks"; "the targeted Lake build succeeds with no warning".

## C02 — The renumbering paragraph names §2.27 alone, and all four section numbers added to SchemeAndStackFoundations are taken by pull requests earlier in the merge order

A reader concludes that §§2.26, 2.28 and 3.9 keep their numbers. The description says "SchemeAndStackFoundations §2.27 … shares its number with different sections that #7685 … and #8268 … add to that roadmap", and nothing of the other three. At their heads, #7673, #7685, #8224 and #8268 each add a §2.26 to that roadmap (the ℓ-adic Kummer sequence; direct images along integral morphisms; layers of modules flat along a multiple divisor; general position), #7685 adds a §2.28 (divisor sequences along nilpotent ideals), and #8224 and #8268 each add a §3.9 (Riemann–Roch along a divisor; negative twists and kernel bundles). All four stand before this pull request in the description's own merge order.

The paragraph would be right if it said that each of §§2.26–2.28 and 3.9 takes the next free number of its layer at the rebase, and that the citations that follow are those of 2.1, 2.3, 3.2, 3.4, 4.1 and 5.2 and the supplier contracts of this roadmap, besides the ones in NeronModelsAndSemistableAbelianVarieties it already lists.

## C03 — The description does not mention the fingerprint record the pull request adds, and that record leaves the seven changed units of GaloisActionOnEtaleCohomology unclassified

The description says "outside the roadmap's folder the diff changes only the supplier additions named above (five files)". The head changes a sixth file there, `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`. It also says of the sentence added to Layer 6's Dependencies in NeronModelsAndSemistableAbelianVarieties that it changes the fingerprints of Layer 6 and of §§6.0–6.15, and says nothing of the same kind for GaloisActionOnEtaleCohomology, where the sentence appended to Layer 2's Dependencies changes the fingerprints of Layer 2 and of §§2.1–2.6.

The record file has 22 entries, all for NeronModelsAndSemistableAbelianVarieties (Layer 6, §§6.0–6.15), each `editorial`. The repository's fingerprint check, run against the merge base, reports "29 sections of 2 roadmaps change fingerprint …: 22 editorial, 0 strengthened, 7 unclassified" and exits with an error; the seven are GaloisActionOnEtaleCohomology Layer 2 and §§2.1–2.6. No unit of this roadmap's folder is among them, so this does not bear on the folder reviewed here; it belongs to the repair of that supplier addition. The repair is a second record file with the seven entries the check prints (a landed or pushed record is not edited), classified by reading the change, and in the description: "six files, the sixth the fingerprint record", with the sentence on Layer 2 beside the one on Layer 6.

## N01 — Two names in SchemeAndStackFoundations §3.9 still cannot be searched for

The theorem added to that roadmap's `Suggested.lean` for §3.9 (`Picard.lineBundleClass_pullback_surjective_of_flat_mono`) is named nowhere in the section, and its *Needs* line writes `LineBundleClass` without its namespace, beside two fully qualified names the repair added.

## N02 — The *Needs* line of NeronModelsAndSemistableAbelianVarieties §6.16 still lists its own 6.4b, used only in the two comparison sentences

The matching entry of GaloisActionOnEtaleCohomology §2.7 (SchemeAndStackFoundations §3.6) was dropped by the repair; dropping 6.4b here would do the same.

## N03 — The supplier contracts describe two repaired sections in their earlier words

The contract for NeronModelsAndSemistableAbelianVarieties §6.16 says "of finite type over `ℤ`", where the section now takes a base whose local rings are G-rings and gives finite type over `ℤ` as its instance; the contract for SchemeAndStackFoundations §2.26 says "the edge map `H¹(C, A) → H⁰(D, R¹f_*A)`", which the section now calls the middle map of the five-term sequence. Both contracts remain true (the first is the case used); the author may wish to match the wording.

## Previous findings

The review of `7eb372a` had no finding (R-numbered point). Its small corrections and format notes at this head:

- C01 (description and the Lean files) — partly repaired: the summary block now reads "given the strong property and Jacobian retracts", and §3.9's Lean statement is named; "`sorry` as the only warning" remains (C01 above).
- C02 (Milne cited for the general §6.16) — repaired: "Sources, for abelian varieties and abelian schemes: Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and (5.5.1), pp. 201–202; I, Remark 3.10, p. 47; III, Proposition 9.2".
- N01 (shared section numbers) — not repaired, and it cannot be before the rebase; the description now speaks of §2.27 only (C02 above).
- N02 (names in §3.9) — not repaired (N01 above).
- N03 (comparison-only entries on two *Needs* lines) — partly repaired: §2.7's line no longer lists SchemeAndStackFoundations §3.6; §6.16's still lists 6.4b (N02 above).

No repair introduced a new problem in what this roadmap uses.

## Verified sound

**Adversarial table** (the folder's diff changes no statement; the rows are the supplier statements the repairs touched and the statements of this roadmap that cite them).

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| NeronModelsAndSemistableAbelianVarieties §6.16, base with G-ring local rings | `B = ℙ¹_(𝔽_q)`, `A = 𝔾_m`; a discrete valuation ring of characteristic `p` with `K_v/K^h_v` inseparable, `A = μ_p` | `H¹(B, η_*𝔾_m) ↪ H¹(K, 𝔾_m) = 0`, both groups `0`; `K^h×/p → K_v×/p` kills an element that becomes a `p`-th power in `K_v`, so the hypothesis is needed | holds | none |
| 2.1(d) and 2.3(b) against the repaired §6.16 | a base of 1.1; a window `U ⊆ B` | of finite type over `𝔽_q`, hence over `ℤ`, local rings G-rings by SchemeAndStackFoundations §0.21 (finite type over the G-ring `ℤ`); same for `U` | holds | N03 |
| SchemeAndStackFoundations §2.26, repaired route | `f = id`; conic `x²+y²+z²=0` over `ℝ`; exactness | `H⁰(R¹) = 0`, onto; image `2ℤ ⊊ ℤ` without a section; degree-2 edge injective ⇒ transgression `H⁰(R¹f_*A) → H²(f_*A)` is `0` ⇒ middle map onto | holds | none |
| 3.2(c),(d) against the repaired §2.26 | `ℙ¹_k → Spec k` with a rational point | `Pic ℙ¹ = ℤ → H⁰(k, R¹) = ℤ` bijective, kernel the image of `H¹(k, 𝔾_m) = 0`; `H¹(k, ℤ) = 0 ↪ Br ℙ¹_k` | holds | N03 |
| SchemeAndStackFoundations §2.28, repaired route | `Spec` of a field, `ℚ`, `d = 0`; closed `Z ⊆ X`, sheaf `i_*W` | `Hⁱ = 0` for `i > 0`; `Hⁱ(X, i_*W) = Hⁱ(Z, W)` since `R^q i_* = 0` for `q > 0` | holds | none |
| SchemeAndStackFoundations §3.9, repaired comparison | `Spec Frac O → Spec O`, `O` a discrete valuation ring | `Pic = 0 → 0`; statement unchanged, `X` noetherian now said where §3.4 is compared | holds | N01 |
| GaloisActionOnEtaleCohomology §2.7, repaired route | `X = Spec k`, `A = ℤ/m`; `M` discrete torsion over `Ẑ` | `H¹ = ℤ/m` from `M/(1−φ)M` with `φ = 1`; `H⁰ = M^φ`, `H¹ = M/(1−φ)M`, `H² = 0` | holds | none |
| MotivesAndAlgebraicCycles §7.28, repaired first Check | `Y = Spec k` | `H²(Ẑ, μ_(ℓⁿ)) = 0` both sides; `Br(k)[ℓⁿ]` a quotient of `0`, so `Br(k)[ℓ^∞] = 0`, finite | holds | none |

The rows of the untouched statements of this roadmap stand as in the previous review, of `7eb372a`.

**Supplier citations the repairs added or changed.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.21 | yes | yes | G-rings; finite type over a G-ring |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.31 | yes | yes | henselization of a G-ring, regular completion map |
| GaloisActionOnEtaleCohomology §2.7 | SchemeAndStackFoundations §2.1 | yes | yes | `derivedPushforward_comp` |
| GaloisActionOnEtaleCohomology §2.7 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| GaloisActionOnEtaleCohomology §2.7 | ProfiniteCohomology §10.7 | yes | yes | "Annihilation and torsion" |
| GaloisActionOnEtaleCohomology §2.7 | ProfiniteCohomology §11.6 | yes | yes | "First values" (`cd Ẑ = 1`) |

- Source locators checked against the text: 0 new (no locator changed; the Milne locators of §6.16 are those the previous review read, now scoped to abelian varieties and abelian schemes).
- Library declarations opened at the pin: 8, all present: `TauCeti.Henselization.completionEquiv` (RingTheory/Henselization/Quotient.lean), `CategoryTheory.Sheaf.H.lerayFiveTermMap` (Sites/SheafCohomology/Leray/FiveTerm/Basic.lean), `lerayEdge_sheafAdjunctionContinuous_bijective` (Leray/Edge/Basic.lean), `weilToLineBundleClassHom_surjective` (CartierDivisor/Factorial.lean), `pullback_surjective_of_isOpenImmersion` (CartierDivisor/Excision.lean), `TauCeti.FiniteField.galoisGroupEquivZHat` (FieldTheory/Finite/GaloisZHat.lean), `TauCeti.zHat.h1AddEquivCoinvariants` (ZHat/Coinvariants/Basic.lean, with the torsion hypothesis), `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` (ZHat/CohomologicalDimension.lean).
- Cross-roadmap citations resolved: the 6 rows above, on main; the 15 lines of this README that cite §§2.26–2.28, 3.9, 6.16, 2.7 and 7.28 read against the repaired sections, all still true.
- Section numbers shared with other open pull requests, read at their heads: §2.26 in #7673, #7685, #8224, #8268; §2.27 in #7685, #8268; §2.28 in #7685; §3.9 in #8224, #8268. The second to merge renumbers its addition and its citations.
- Automatic checks: all passed. Dependency check: `depcheck: 163 roadmaps, 884 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4`. `lake env lean` on the roadmap's `Suggested.lean`: exit 0, no output (no declaration, so no one-tactic probe and nothing to compare with `#check`). Fingerprint check against the merge base: 22 editorial, 7 unclassified, none in this folder (C03).
- Outside the folder the pull request changes the four supplier READMEs, SchemeAndStackFoundations' `Suggested.lean` (three imports and one theorem) and its fingerprint record; nothing else.
- Filed text: 0 sections compared (no passage of the folder changed since `7eb372a`, where 10 sections were compared); departures: none.
- Overlap check: as in the review of `7eb372a` (read DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII, PurityForFlatCohomology, SchemeAndStackFoundations, TateShafarevichFiniteness; shared objects and owners unchanged), the folder being unchanged.

Source independence: changed passages only: no passage of the folder changed; the one changed source line (§6.16) adds seven words of scope and no wording of Milne's; largest share OAI26lib, 15 of 27 locators, as before; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 2–4 give the `ℓ`-primary, sheaf-level half of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of the Jacobian (Tate, Séminaire Bourbaki 306, 1966, Theorem 3.1); 5.2 is the input that OpenAI (2026), Proposition 13.2, and its formal library use for finiteness of Ш over global function fields. Rests on the README, TAT66 §3 and OAI26TCD §13.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and fit: headlines 4.2, 5.1, 5.2, the strong property and Jacobian witnesses are carried by OAI26lib FunctionFieldBSD and OAI26TCD §13.1, neither refereed. Field: arithmetic geometry. No source author matches the pull request's author. Fit: Birch–Swinnerton-Dyer over function fields (Tate, Séminaire Bourbaki 306, 1966).

## Not verifiable

- OAI26lib TateShafarevich/Approx.lean, Cont.lean and HenselCompare.lean, named in the remark of 2.1, and the contents of KummerCohomology/HOne.lean, Descent.lean and FinishSurfaceProof.lean against 5.1's one-line descriptions: as in the review of `7eb372a`, not read.

## Source issues

- none

## For the human reviewers

- 5.1, 5.2 and the minimal statement are stated given Strong(p) (TwistedBundlesAndHermitianPencils §4.2) and JR; the filed §9(c) is written without a hypothesis, with the library's strong statement as a class input. The formal library closes both by its own terms (OAI26lib Assembly/BirchSwinnertonDyer.lean, `MinSha.functionBSD`); the roadmap does not claim that proof.
- The pull request's fingerprint record classifies the 22 changed units of NeronModelsAndSemistableAbelianVarieties and none of the 7 of GaloisActionOnEtaleCohomology (Layer 2, §§2.1–2.6); the repository's fingerprint check exits with an error at this head. No unit of this folder is concerned.
