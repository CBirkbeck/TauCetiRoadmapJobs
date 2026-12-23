# Review of GradedCentresAndHQFTComparison (pull request #6725 at 274c0d9)

**Verdict:** needs changes

**Summary.** Needs changes: two findings, both about ownership. Section 0.2 plans the relative centre of a monoidal inclusion as a new carrier, but OcneanuRigidity §§1.1–1.2 on main already owns it and the pinned Tau Ceti already has it (`CategoryTheory.Functor.RelativeCenter`), which also makes the one Lean declaration and two sentences of its docstring out of date. Section 3.3 claims the χ = (1 → G) specialization that the open CrossedModuleHomotopyStateSums §3.1 constructs, and says that §3.1 consumes it, which that text denies. The earlier finding on the surgery graph HQFT is repaired, and every formula I recomputed is right. Five small corrections and one format note, none blocking; one question on unread texts is left for a human.

## R01 (P2) — The relative centre of 0.2 is planned again here although OcneanuRigidity §§1.1–1.2 on main owns it and the pinned Tau Ceti has it

An implementer of 0.2 would build a second relative centre beside the library's. Section 0.2 asks to "construct Z(C;D) on pairs (A,σ)", its morphisms, "identities, composition, the extensionality lemma and the conservative monoidal forgetful functor", the tensor half-braiding "moving B then A past Y", its unit, finite sums, and to "recover native `Center C` when D=C"; its Sources paragraph says "the relative construction and its graded carrier are targets here".

OcneanuRigidity §1.1 on main defines the relative centre Z(F) of a monoidal functor F, monoidal, with faithful monoidal forgetful functor, preadditive, linear and with finite biproducts, and its §1.2 the monoidal equivalence Z(id_C) ≌ `Center C`. The pinned Tau Ceti realises both for a lax monoidal F: `CategoryTheory.Functor.RelativeHalfBraiding`, `CategoryTheory.Functor.RelativeCenter` with its category and `MonoidalCategory` instances, `RelativeCenter.ext`, `RelativeCenter.forget` (faithful, reflecting isomorphisms, monoidal), the tensor half-braiding `RelativeHalfBraiding.tensor` (it moves Y, then X) and `tensorUnit` (file `TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`); `HasFiniteBiproducts`, `Preadditive`, `Linear` (`Relative/Preadditive.lean`); `RelativeCenter.centerEquiv : Center C ≌ (𝟭 C).RelativeCenter`, monoidal (`Relative/Functoriality.lean`). The conventions agree with 0.2: `β U : X ⊗ F.obj U ≅ F.obj U ⊗ X`, and a morphism satisfies `f ▷ F.obj U ≫ β_Y = β_X ≫ F.obj U ◁ f`, the square of 0.2. Taking F the inclusion D → C gives Z(C;D), full or not.

The same holds in `Suggested.lean`: `relativeCentreHom_comp` is the commutation proof of the composite in that `Category` instance, written for families without laws, and the module docstring says the "relative-centre carrier and those laws" are construction targets and that the headline signatures need the "relative-centre carriers constructed in Sections 0.1–1.2".

The smallest change: in 0.2 define Z(C;D) as the relative centre of the inclusion, citing OcneanuRigidity §§1.1–1.2 on the *Needs:* line and the Tau Ceti declarations in the supplier contracts; keep as targets what is new (duals, the pivotal structure and traces, idempotent splittings, the abelian case, the homogeneous components, the identification of the neutral component with Z(C_e), the trivial subcategory). In `Suggested.lean`, drop the declaration or say that it is the library's composition, and let the docstring name the carriers that are in fact missing: a G-graded monoidal category with its crossing, and the G-surface and graph-cobordism category.

## R02 (P2) — The χ = (1 → G) specialization has two owners: 3.3 here and CrossedModuleHomotopyStateSums §3.1

Section 3.3 says "This section owns the entire χ-specialization/K(G,1) comparison" and asks to construct `[Σ,B(1→G)]_σ ≅ [Σ,BG]_*`, "the compatible bordism-category equivalence", and to "identify the χ-fusion input with the spherical G-fusion input". The open CrossedModuleHomotopyStateSums (pull request #6715, `TauCetiRoadmap/CrossedModuleHomotopyStateSums/README.md` §3.1, first paragraph, lines 408–416 at its head) constructs exactly these: the comparison Bχ ≃ BG, the equivalence of χ-surfaces and bordisms with pointed ones over BG, the comparison of the filtered with the pointed homotopy relation, and of the graded input with spherical G-fusion categories, and it specializes the closed invariants and the HQFT of its §§1.2 and 2.2. Its scope (lines 501–504) gives this roadmap only the G-skeleton state sum for arbitrary G and "every comparison of it with the χ = (1 → G) specialization of §3.1", and adds that it "neither consumes nor rebuilds them".

So three objects are built twice, and one sentence here is untrue of that text: under "From CrossedModuleHomotopyStateSums" (lines 732–733), "its aspherical-comparison section consumes this result". §3.1 there needs nothing from this roadmap, and if it did the two roadmaps would supply each other.

The smallest change: in 3.3 cite CrossedModuleHomotopyStateSums §3.1 for the three identifications and the specialized HQFT (it needs nothing from here, so no cycle arises), keep as this section's own target the symmetric monoidal isomorphism between that specialized HQFT and the G-skeleton state-sum HQFT built in the next paragraph (the "K(G,1)-presentation theory", which the text names before it is defined), and correct the ownership sentences in 3.3, in Scope and ownership and in the supplier contracts. The χ-surface maps, Bχ and the χ-fusion input that the paragraph uses are that roadmap's §§2.1, 0.3 and 0.2; the *Needs:* line lists only §§1.2 and 2.2, and the citation of §3.1 covers them.

## C01 — The quotient construction of 3.2 is the library's universal construction, which the section does not cite

The free module on fillings, the radical of the pairing with caps, the quotient, the map `[N] ↦ [W∘N]` with its descent, identity and composition laws, the value k on the empty surface, the separating pairing and the lax disjoint-union maps are proved once and for all in the pinned Tau Ceti for an R-linear category with an evaluation on the endomorphisms of a distinguished object: `TauCeti.UniversalConstruction.radical`, `State`, `stateMap_id`, `stateMap_comp`, `stateFunctor`, `statePairing_injective`, `unitEquiv`, `stateFunctorLaxMonoidal`, and the strong-monoidality criterion `stateFunctorMonoidalOfIdEqSum` (directory `TauCeti/CategoryTheory/Linear/UniversalConstruction`). Applied to the k-linear envelope of the graph-cobordism category with τ_B as evaluation they give these steps. Citing them under the supplier contracts, and keeping as targets what is specific (the envelope, finite projectivity, the handlebody comparison, invertibility of the tensor maps), would spare an implementer the generic part.

## C02 — Section 3.1 builds the comparison of pointed maps to K(G,1) with homomorphisms without citing its owner, and 3.3 cites a section it does not use

"Build the comparison with fundamental-group homomorphisms, relative base points and conjugation" (3.1): for a path-connected Hausdorff CW source the existence and the uniqueness relative to the base point are ClassifyingSpaces §§1.1–1.2 on main, which 3.3 already cites; 3.1's *Needs:* line names only Mathlib for it. Conversely 3.3 lists ClassifyingSpaces §2.2 (cohomology with trivial coefficients), and nothing in 3.3 uses cohomology. Add §§1.1–1.2 to 3.1 and drop §2.2 from 3.3.

## C03 — The description says the supplier's aspherical-comparison section consumes this roadmap

"its aspherical-comparison section consumes this result and is not a dependency": at the head of pull request #6715 that section needs nothing from this roadmap and its scope says it neither consumes nor rebuilds the comparison. Once R02 is settled the sentence would read: "CrossedModuleHomotopyStateSums §3.1 states the χ = (1 → G) specialization; this roadmap compares it with the G-skeleton state sum."

## C04 — `metadata.toml` lacks `core = true`

The roadmap is in algebra and topology (its suppliers BraidedFusionAndModularData, PivotalSpherical, TensorMoritaAndCentres and DiagrammaticCoherence all carry the key), and without it workers that choose core roadmaps pass it over. Add the line `core = true` after the topic.

## C05 — The only Lean declaration still closes in one line

`relativeCentreHom_comp` is proved by `intro Y; simp [hg, reassoc_of% hf]` on a copy of the file. Its docstring now marks it as a sanity check on the direction of the square, which answers the earlier remark; with R01 it is also the library's own composition law, so it can go, or stay marked as that.

## N01 — "Charter" for the roadmap

Lines 448 and 665 call the roadmap "this charter"; "this roadmap" is the word used elsewhere.

## Questions for the author

- 3.2 cites [UC] Proposition 3.5 (printed pp. I–5–I–6), Theorem 7.1 and §§7.1–7.2 (pp. I–33–I–35) and Theorem 7.9. I could not read the notes, so I do not know whether these numbers and pages are right. Can you confirm them against the publisher's file?

## Verified sound

Earlier findings (review at 56fc70a): R01 (surgery graph HQFT unsupported, non-degeneracy not a target) repaired: 3.2 now defines τ_B(Σ) and the cobordism maps, states the filling-span target "in the sense of [III] §8.1", and gives [HQFT] Chapter VII and [TU00] §§10.2–10.4 as locators. R02 (two owners of the finite-G state sum) partly repaired: the χ-core is now consumed, but the specialization is claimed by both texts (R02 above). C01–C05 and N01–N03 repaired (docstring names the headlines and marks the sanity check; [Mü] Theorem 1.2 and [TV] added; the Vec_(C₂) control says G = {e}; wording and namespace fixed).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 graded carrier, G-fusion | SV Remark 4.11; χ = (1→G) | χ-fusion with E = 1 is G-fusion, neutral dimension dim(C¹₁) = D | agrees | none |
| 0.2 relative centre and morphism square | Tau Ceti `RelativeCenter.Hom.comm`; Lean statement | README `(id⊗f)σ = ρ(f⊗id)`; library `f ▷ F U ≫ β_Y = β_X ≫ F U ◁ f`; tensor moves Y then X on both sides | same object, already in library | R01 |
| 1.1 crossing degrees and adapters | G arbitrary, g,h,k ∈ G | `φ_gφ_h(C_k) = C_(g⁻¹h⁻¹khg) = φ_hg(C_k)`; `T_g = φ_(g⁻¹)`: `T_gT_h = φ_((gh)⁻¹) = T_gh`; τ target degree `|B|·|B|⁻¹|A||B| = |A||B|` | agrees | none |
| 1.1 controls | V = ℂ², A = 𝟙; Vec_(C₂), sign half-braiding | `2π = [[1,1],[1,1]]`; sign case `(−1)^(i+j)` gives `2π = [[1,−1],[−1,1]]` | agrees | none |
| 1.2 coend degrees | Y ∈ C_g, V ∈ C_h | `Y*⊗X⊗Y ∈ C_(g⁻¹hg)` for X ∈ C_h; `V⊗Y ∈ C_hg` so `Z_gZ_h → Z_hg`; GC §10.1 prints `F_α(C_β) ⊂ Z_β(C)` | agrees; source wrong as README says | none |
| 2.1 neutral modularity, Gauss sums | [Mü] Theorem 1.2 | algebraically closed F, spherical, End(𝟙) = F, semisimple, finitely many simples, dim ≠ 0 ⟹ Z modular, `dim Z = (dim C)²`, `Δ₊ = Δ₋ = dim C`; printed pp. 160–161 | agrees | none |
| 2.2 extension examples | S₃ → C₂; ℤ → ℤ; char 3 | D = 3, `dim Z_e = 9`, total 18, `2·18 = 36 = |S₃|²`; D = 0 in char 3; GC §5.6 prints `σ_(k[s(α)])`, degree α ≠ 1 | agrees | none |
| 3.1 G-surfaces | [III] §8.2 relation | `∏(α_j⁻¹β_j⁻¹α_jβ_j)∏μ_i^(ε_i) = 1`; maps ↔ homomorphisms is ClassifyingSpaces §§1.1–1.2 | agrees; citation missing | C02 |
| 3.2 closed invariant | [II] §13.2 display; S³; S¹×S² | `Δ₋^σ D^(−σ−n−1) F`; n = 0: r⁻¹; unknot, σ = 0: `r⁻²·Σ dim(J)² = 1`; Δ₋ = r gives `r^(−n−1)` = [III] (9) | agrees | none |
| 3.2 quotient construction | W: Σ→Σ′, cap P | `⟨P, W∘v⟩ = ⟨P∘W, v⟩`; F_∅/R_∅ = k by N ↦ τ(N), empty ↦ 1; same as `TauCeti.UniversalConstruction.State` | sound; generic part in library | C01 |
| 3.2 handle module H_Σ | [III] (8); J_t ∈ B_(β_t) | `(φ_(α_t)J_t)*⊗J_t` has degree `α_t⁻¹β_t⁻¹α_t·β_t`; handles first, then U_Σ, as in (8) | agrees | none |
| 3.2 matrices K_Σ, B_W | W: Σ→Σ′, V: Σ′→Σ″ | coordinates `K⁻¹(τ(P_i∘N))`; matrix of W `K′⁻¹B_W`; `K″⁻¹B_(VW) = K″⁻¹B_V K′⁻¹B_W`; `B_id = K`; dual cap bases: `K ↦ P⁻¹KP` | agrees | none |
| 3.2 gluing multiplier, encircling | [TU00] (10.2.a), (10.2.b), Lemma 10.5 | `(DΔ₋⁻¹)^n`, n a Maslov index; `D²·id` for V = 𝟙, 0 otherwise; left crossing `φ_α(C_β) ⊂ C_(αβα⁻¹)`; "we skip the details" in §10.4 | agrees | none |
| 3.2 non-degeneracy | [III] §8.1 | Z(Σ) spanned by images of Z(∅) → Z(Σ) from morphisms ∅ → Σ; holds by construction for the quotient | agrees | none |
| 3.3 χ-core consumption | CrossedModuleHomotopyStateSums §§1.2, 2.2, 3.1; SV §8.8 | supplier: arbitrary E, H, field, finite I_h, D invertible, weights `D^(−b)∏d^Euler`, `D^v(σ₁)d(d₁)⁻¹`; SV: `[Σ,B(1→G)]_σ = [Σ,BG]_*` | consumed correctly; specialization owned twice | R02 |
| 4.1 torus vector | [III] §11.2, (14), (16) | loops ↦ (α, 1); [X] for X ∈ B_α; `w_α = D⁻¹Σ dim(J)[J]` | agrees | none |
| 4.2 linear argument | fillings v, caps P | `|P|(a(v)) = Σc_N|P∘N| = Σc_Nτ(P∘N) = τ(P)(b(v))`; `dim τ ≤ dim im(a) ≤ dim |Σ| = dim τ` | agrees | none |
| 4.2 surgery expansion | n components | `Σ∏(dim J_q/D)·D⁻¹F = D^(−n−1)Σ∏dim·F` = [III] (9) at Δ = D | agrees | none |
| `relativeCentreHom_comp` | one-tactic probe; `#check` | closes with `intro Y; simp [hg, reassoc_of% hf]`; elaborated type keeps `[Category C] [MonoidalCategory C]` | padding, marked as sanity check | C05, R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorGroupActionsAndEquivariantization §3.1 | yes, main | yes | "Definition and equivariantization" |
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4, 6.1–6.2 | yes, main | yes | scalar traces over a ring; field case; global dimension |
| 0.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | ordinary finite centre; the relative centre is OcneanuRigidity §§1.1–1.2, not cited (R01) |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | yes, main | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §§0.1, 3.1 | yes, main | yes | left convention |
| 1.2 | PivotalSpherical §§3.1–3.4, 11.1–11.2 | yes, main | yes | induction functor, averaging identity |
| 2.1 | PivotalSpherical §§3.1–3.4, 11.1–11.5 | yes, main | yes | §11.5 ribbon centre |
| 2.1 | BraidedFusionAndModularData §§1.2, 2.1, 2.3, 3.1 | yes, main | yes | square identity, modular centre, Gauss sums |
| 2.2 | ConcreteFusionCategories §§0.1–0.2 | yes, main | yes | group-graded carriers |
| 2.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1b, 3.1 | yes, main | yes | §1.1b finite normal extensions |
| 3.1 | DiagrammaticCoherence §§1.1–1.4, 6.1, 7.1, 8.1–8.2 | yes, main | yes | |
| 3.1 | GeometricTopology §§1.1, 1.3, 1.5, 1.7, 5.1–5.2, 11.2–11.3 | yes, main | yes | ClassifyingSpaces §§1.1–1.2 missing (C02) |
| 3.2 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1 | yes, open (#6675) | yes | closed invariant, Kirby colours |
| 3.2 | ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4 | yes, open (#6794) | yes | relative graph surgery, handlebody maps, anomaly-free descent; its scope leaves the graded comparison here |
| 3.2 | BraidedFusionAndModularData §3.1 | yes, main | yes | |
| 3.3 | TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3 | yes, open (#6681) | yes | |
| 3.3 | CrossedModuleHomotopyStateSums §§1.2, 2.2 | yes, open (#6715) | yes | the specialization used is its §3.1, not cited (R02) |
| 3.3 | ClassifyingSpaces §§1.1–1.3, 2.2 | yes, main | §§1.1–1.3 yes; §2.2 not used | C02 |
| 4.2 | TuraevViroCentreComparison §3.1 | yes, open (#6718) | yes | comparison criterion and G = {e} case |

- Source locators checked against the text this round: 27 (in [III] 7, [TU00] 7, [SV] 5, [GC] 4, [II] 2, [Mü] 1, [I] 1).
- Library declarations opened at the pin: `CategoryTheory.Functor.RelativeHalfBraiding`, `RelativeCenter`, `RelativeCenter.forget`, `RelativeCenter.centerEquiv` (`TauCeti/CategoryTheory/Monoidal/Center/Relative`); `TauCeti.UniversalConstruction.State`, `stateFunctor`, `stateFunctorLaxMonoidal` (`TauCeti/CategoryTheory/Linear/UniversalConstruction`); Mathlib `CategoryTheory.Center.Hom`. No G-graded monoidal category with crossing and no G-cobordism category in either library.
- Cross-roadmap citations resolved: 19 rows, 12 roadmaps (7 on main, 5 at open heads).
- Dependency check: `depcheck: 103 roadmaps, 445 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: `sorry` the only warning; `#check @relativeCentreHom_comp` compared with 0.2, nothing lost. No change outside the folder.
- Pull-request text read against the head: one sentence contradicted (C03); `Suggested.lean` is unchanged since the previous head, as the description says.
- Downstream use: G-modularity of Z_G(C) (Summary; [GC] Theorem 5.1), 5 clauses: spherical G-fusion C → 0.1; algebraically closed field, D ≠ 0 → Conventions; Z_G(C) → 0.2 (carrier: OcneanuRigidity §1.1, R01) with crossing and braiding → 1.1; G-ribbon and finite components → 2.1; neutral S-matrix invertible → 2.1 through [Mü] Theorem 1.2.
- Downstream use: `|·|_C ≅ τ_(Z_G(C))` as graph HQFTs (Summary; [III] Theorem 8.2), 6 clauses: coloured G-cobordism category → 3.1; state-sum graph HQFT → 3.3; surgery graph HQFT as a functor → 3.2; its filling span → 3.2; equal surface dimensions → 3.2 and 4.1; closed equality and comparison lemma → 4.2. Not statable at the pins, as the docstring says.
- Filed text: none found.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, ModularFunctorsAndAnomalyReconstruction, TuraevViroStateSum, DiagrammaticCoherence, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData, and OcneanuRigidity; the χ = (1 → G) specialization is shared with CrossedModuleHomotopyStateSums, whose §3.1 is its owner (R02); the relative centre of a monoidal functor is owned by OcneanuRigidity §§1.1–1.2 (R01); the ungraded centre comparison stays with TuraevViroCentreComparison and the weighted TQFT with ModularFunctorsAndAnomalyReconstruction, both of which leave the graded comparison here.

Source independence: 13 passages compared with 7 sources, none shared (the README states constructions as instructions in its own order; the formulas are forced); largest share [III], 16 of 44 citations, then [GC] 11; contents compared with [III] and [GC]: independent (Layers 0–2 draw on [GC], Layer 3 interleaves [I], [II], [III] and [TU00], and only Layer 4 meets [III] §§11–12); [UC] could not be read.

Research link: Layers 0–2 are the graded centre and its modularity of Turaev–Virelizier 2013 ([GC] Theorems 4.1, 5.1); Layers 3–4 are the state-sum and surgery HQFTs (2012, 2014) and their comparison (2020, [III] Theorems 1.1–1.2), extended to crossed modules by Sözer–Virelizier; rests on the sources read.

Scope: mainstream mathematics — headline targets are in Turaev–Virelizier, J. Pure Appl. Algebra 217 (2013), and Internat. J. Math. 23 (2012), 25 (2014), 31 (2020); Müger, J. Pure Appl. Algebra 180 (2003). Venues read in the reference lists of [III] and [SV] and on Müger's title page; no cited author is the pull request's author.

## Not verifiable

- [UC] Costantino's Winter Braids notes (Proposition 3.5, Theorems 7.1 and 7.9, printed pages): the publisher's host is not one the sources service reads; the DOI and the URL were both refused.
- [HQFT] Turaev's book, Chapter VII, and [TV] the Turaev–Virelizier monograph (Theorems 5.4, 15.7, 16.1–16.2, §17.4, Lemma 17.2): not read; the numbers are those [II] §13.3 and [III] give, which I checked there.
- The tensorator and unit diagrams of [GC] before Lemma 4.3 are figures the text extraction does not show.

## Source issues

- **Misprint** in GC (arXiv:1208.5696v1) at Lemma 4.6(a), printed p. 16: the source says δ^(U,V) is a monoidal natural isomorphism from φ_U to φ_V; it should be from φ_V to φ_U, as in the display defining it; affects nothing.
- **Misprint** in GC (arXiv:1208.5696v1) at §5.6, printed p. 28: the source defines the right action of an element of the kernel through the half-braiding at the object of degree s(α); it should be the object whose degree is that element, which is neutral; affects nothing.
- **Error** in GC (arXiv:1208.5696v1) at §10.1, printed p. 44: the source says the α-free functor sends C_β into Z_β(C); it should be Z_(α⁻¹βα)(C), since its underlying functor is Z_α; affects nothing.
- **Misprint** in I (arXiv:1202.6292v2) at Lemma 8.3, printed pp. 19–20: the source writes the glued manifold M in both factors of the gluing identity; it should be M₁ in the first factor and M₀ in the second; affects nothing.

## For the human reviewers

- Not tested: [UC] and the two books ([HQFT] Chapter VII, [TV]) were not read; 3.2 and 4.2 make the statements they are cited for into targets proved here, so only the locators rest on them.
