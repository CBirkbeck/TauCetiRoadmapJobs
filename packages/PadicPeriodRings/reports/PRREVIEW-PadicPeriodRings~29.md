# Review of PadicPeriodRings (pull request #4656 at 5ae1938)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `30a5c54`, so the three findings of the previous review stand and changes are still needed. No section states the injectivity of `K⊗_{K₀}B_st→B_dR` that §§7.1–7.3 and BreuilKisinModules rely on; the embedding of the divided-power presentation into `A[1/p]` is no longer a target; and section and layer ids of `main` are reused for other subjects. The consumer edits made since then (BreuilKisinModules, DerivedDeRhamCohomology, SelmerIwasawaCohomology) cite sections that exist and say what is cited, with the one exception under R01. There are seven small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — No section proves that `K⊗_{K₀}B_st→B_dR` is injective, yet §7.3 uses it and §7.1 needs it

The semistable step of §7.3 (line 725) builds `K⊗_{K₀}D_st(V)→D_dR(V)` "using the injective map `K⊗_{K₀}B_st→B_dR`", with *Needs:* §§5.4–5.5. Section 5.4 (line 575) proves injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺` and deduces the crystalline tensor embedding only; §5.5 (line 584) gives "the injective `B_st→B_dR`" without the tensor with `K`. The tensor statement is strictly stronger: it is the transcendence of the logarithmic variable over `Frac(B_cris)` after extending scalars to `K` (Fontaine, Le corps des périodes `p`-adiques, Theorem 4.2.4, p. 86; Brinon–Conrad, Theorem 9.2.10, p. 143). It is also what gives `B_st^{G_K}=K₀` in §7.1 for ramified `K` (Fontaine, Représentations `p`-adiques semi-stables, Proposition 5.1.2, p. 155, which §7.1 cites). An implementer of §7.1, or of `Frac(B_st)^{G_K}=K₀` in §7.2, has no target to cite.

The commits since the previous review widen the gap instead of closing it: BreuilKisinModules now lists "PadicPeriodRings §§5.4–5.5" in four more *Needs:* lines, and its Conventions (line 116) and supplier contract (line 1322) take "the embedding `K ⊗_{K₀} B_st → B_dR`" from those sections, where it is not stated. The description records the point as an open question for the author; it is a missing target, and no decision about ownership is needed to add it, since §5.5 already owns `B_st` and its map to `B_dR`.

The smallest change: add to §5.5 the target "for each branch of the logarithm the induced `K`-algebra map `K⊗_{K₀}B_st→B_dR` is injective", with the two locators above and its route (transcendence of the logarithm of `[p^♭]/p` over `Frac(B_cris)`, then the tensor embedding of §5.4), and list §5.4 in the *Needs:* of §5.5. The implication of §7.3 itself does not use injectivity (the map `K⊗_{K₀}D_st(V)→D_dR(V)` exists for any `K`-algebra map, the composite to `B_dR⊗V` is the scalar extension of the semistable isomorphism, and `α_dR,V` is injective by §7.2), so "injective" can be dropped from that sentence.

## R02 (P1) — The embedding of the divided-power presentation into `A[1/p]` is no longer a target

The README on `main` asks, in its §3: "Prove that the presentation embeds into `A[1/p]` by the regular-sequence argument, with image `D`, that `D` has no `p`-torsion", after "Construct the principal PD structure, impose `x=ξ`". At the head, §4.1 (lines 462–466) defines `D(I)` directly as a subalgebra of `A[1/p]` and §4.2 keeps the universal property, but neither sentence is there. This is the step that gives existence in the universal property: uniqueness of a divided-power map out of `D(I)` is clear from the generators `ξⁿ/n!`, while existence needs the quotient of the divided-power algebra by `x=ξ` to map isomorphically onto `D(I)`. Restore the two sentences in §4.1, next to "Consume the augmentation API of DerivedModuleAlgebra §0.DP.3".

## R03 (P1) — Section and layer ids of `main` are reused for other subjects

On `main`, §1.3 is the normalized traces, §1.4 Tate cohomology, §1.5 the de Rham rings, §1.6 the logarithm, inertia and tower definitions, §2 Tate–Sen over a general `p`-adic field, §3 the divided-power envelope, §4 the general-base period rings with §4.1 carriers, §4.2 functors, §4.3 fixed fields. At the head, §1.3 is reciprocity, §1.4 trace ideals, §1.5 algebraic descent, §1.6 normalized traces, Layer 2 presentation comparisons, Layer 3 the de Rham rings, Layer 4 the envelope, and §§4.1–4.3 are parts of the envelope. A citation by id written against `main` now resolves, silently, to a different statement. The roadmaps in this pull request were updated, but others cannot be found by a missing id: the open LocalAnabelianGeometry roadmap (README lines 568, 578, 581) cites "PadicPeriodRings §1.4" for `tateSen_H0` and the class of `log χ`, which is §1.9 at this head, and the open RationalAnalyticPrismatization roadmap (README lines 1683, 1918) cites §§1.3 and 1.4.

The finer division can be kept without moving any id: leave each subject of `main` under its id and number the new divisions below it or after it. For instance §1.3 keeps the trace material with the head's §§1.3–1.6 as its numbered parts, §1.4 keeps the head's §§1.7–1.9, §§1.5 and 1.6 keep the de Rham rings and the definitions, Layer 3 keeps the envelope with the head's §§4.1–4.3 as §§3.1–3.3, §§4.1, 4.2, 4.3 keep carriers, functors and fixed fields with the head's Layers 5, 6, 7 as their parts, and the layers that are new get ids `main` does not use.

## C01 — Declarations and files called "existing" are not in the pinned Tau Ceti

Sections 4.1, 4.3, 5.1 and 5.2 ask to "retain the existing" `TauCeti.periodPDEnvelope` with `xiIdeal` and `pdIdeal`, `TauCeti.periodPDEnvelopeCompletion`, `TauCeti.Perfectoid.AMaxPre`, `AMax`, `BMaxPlus`, `toAMaxPre` and the Frobenius maps to `ACris` and `BCrisPlus`. At the Tau Ceti commit the supplier table names (`2fd255d`), `AMaxPre`, `toAMaxPre`, `ACris`, `BCris` and `BCrisPlus` occur in no file, and the links go to the library's moving `main` branch. Cite them at a commit where they exist, or describe them as constructions the canonical carriers must be compared with, without "existing".

## C02 — §1.2 is stated for every `K`, but its supplier is still the local-field one

§1.2 proves Ax–Sen–Tate for every `K` of the Conventions, while its *Needs:* (line 144) gives "LocalFieldsRamification Layer 3 (valuation estimates)", which the supplier table (line 772) describes as "On nonarchimedean local fields (finite residue field)". Say that the Ax–Sen estimate is proved here at the stated generality (Fontaine–Ouyang, Proposition 4.3, p. 89, already cited, assumes no finite residue field), and keep the local-field supplier for the specialization only. DerivedDeRhamCohomology now cites "§1.2's general fixed-point theorem", so the point has a consumer.

## C03 — The Check "the same carriers as §1" compares Layer 3 with a layer that has no de Rham rings

The first Check of §3.2 (line 441), repeated in §5.6 (line 604), says that `K=ℚ_p` gives "the same Mathlib PadicComplex, BDeRhamPlus and BDeRham as §1". At the head Layer 1 has no de Rham rings. State what is compared: the carriers obtained through the identification of §2.1 are Mathlib's.

## C04 — §§2.2 and 2.3 ask for "compatibility" without saying what is to be proved

§2.2 asks to prove compatibility of the trace-ideal formula with valued isomorphisms and completed maximal unramified base change, and §2.3 the same for the upper breaks, but neither gives the statement. For a finite `L/F` with a residue extension, `L⊗_F F̂^un` is a product of fields. The intended statements seem to be: for each factor `L′`, `e(L′/F̂^un)=e(L/F)` and `d(L′/F̂^un)=d(L/F)`; and the breaks `y_m` of a totally ramified `ℤ_p`-extension are unchanged by passing to `F̂^un`. Write these out.

## C05 — The sources given for the implications of §7.3 are described inaccurately

The source line of §7.3 (line 729) cites Fontaine, Représentations `p`-adiques semi-stables, "§§5.1–5.2" for the implications and Brinon–Conrad "for the finite-base presentation". In Fontaine they are in §5.1.7, p. 157, with the theorem on p. 158; §5.2 is about the dependence on the valuation and the logarithm, which belongs with §5.5. Brinon–Conrad (Proposition 9.1.9, p. 133; Lemmas 9.2.12 and 9.2.13, p. 145) work over an arbitrary perfect residue field, not a finite base.

## C06 — The page for the open image of the cyclotomic character is 8, not 9

§0.4 (line 76) and §0.6 (line 104) cite Brinon–Conrad "§1.3, p. 9" for the images `pℤ_p` and `4ℤ₂` and the openness of the cyclotomic image. The passage is on printed p. 8; p. 9 begins after it.

## C07 — Two sentences of the description do not match the head

The last paragraph says "The elementary implication proof consumes this tensor theorem". It does not: as computed under R01, semistable ⇒ de Rham in §7.3 needs only a `K`-algebra map `K⊗_{K₀}B_st→B_dR` and the injectivity of `α_dR,V`; the tensor injectivity is needed for the fixed field of `B_st` (§7.1) and for the consumers that pull a filtration back along it. Right text: "§7.1 and BreuilKisinModules consume this tensor theorem; the implication of §7.3 does not."

The description also says the roadmap is reorganised "into eight layers with 42 numbered sections" without saying that §§1.3–1.6 and Layers 2–4 of `main` change subject and that the regular-sequence embedding of `main`'s §3 is dropped. If any of the new numbering stays, add the correspondence between the numbering of `main` and the head, so that authors of open roadmaps can update their citations.

## N01 — Code-maintenance instructions in §§4.3, 5.1 and 5.2

Sentences such as "Refactor every in-repository period-ring use to these names" and "update all in-repository uses together without compatibility-only aliases" describe how to edit the library as it is today, not what is to be proved. The mathematical content is already stated beside them.

## N02 — Proposed names in code font that `Suggested.lean` does not declare

`crystalline_isSemistable`, `semistable_isDeRham`, `crystalline_isDeRham`, `IsCrystalline`, `PadicFieldCompletion`, `TauCeti.Perfectoid.ACris`, `BCrisPlus` and `BCris` are in code font, which elsewhere in this README marks a declared name. They are proposals; write them in prose.

## Previous findings

- R01 — not repaired: §7.3 still reads "using the injective map `K⊗_{K₀}B_st→B_dR`"; §5.5 still gives only "the injective `B_st→B_dR`"; the description refers the point to the author. Raised again as R01.
- R02 — not repaired: §4.1 still defines `D(I)` as a subalgebra of `A[1/p]` with no presentation-embedding target. Raised again as R02.
- R03 — not repaired: headings unchanged (§1.3 "Reciprocity and upper-break spacing", Layer 3 "De Rham period rings", Layer 4 the envelope). Raised again as R03.
- C01–C06, N01, N02 — not repaired: the folder is unchanged; each is written again above under its number.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.3 semistable ⇒ de Rham, arbitrary `V` | `V=0`; general `V` | `B_dR⊗_{K₀}D_st→B_dR⊗_K D_dR→B_dR⊗V`: composite is `B_dR⊗_{B_st}α_st`, iso; second map injective; so both iso; tensor injectivity unused | true | R01 wording; C07 |
| `K⊗_{K₀}B_st→B_dR` injective | search of §§5.1–5.6, 7.1–7.2 at head | §5.4: `B_max⁺` and crystalline only; §5.5: `B_st→B_dR` only; Fontaine 4.2.4 p. 86 and B–C 9.2.10 p. 143 state it | no target | R01 |
| §4.1–4.2 universal property, existence | presentation `A⟨x⟩/(x−ξ)`; `A=ℤ₂[X]` | uniqueness from generators; `6γ₃(X)=X³`; existence needs presentation ≅ `D(I)`, on `main` line 381, absent at head | item removed | R02 |
| Ids of `main` against head | §§1.3–1.6, Layers 2–4, §§4.1–4.3 | `main` §1.4 Tate cohomology ↔ head §1.4 trace ideals; `main` §3 envelope ↔ head Layer 3 de Rham rings | subjects changed | R03 |
| §1.9 `tateSen_H0`, cited as general by DerivedDeRhamCohomology | `i=0`; `i≠0`; infinite residue field | `i=0`: `K̂_∞^{Γ}=K`; `i≠0`: on `K_m`, `γ` has finite order and `χ(γ)^{-i}` is no root of unity (image of `χ` open, §0.6), so 0 | true for `K` of the Conventions | none |
| §2.1 comparison with `ℂ_p`, cited by DerivedDeRhamCohomology | finite `K/ℚ_p`; `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | relative algebraic closure contains `ℚ̄_p`, dense, so `C_K≃ℂ_p`; third has residue field transcendental over `𝔽_p`, no valued embedding | true; citation matches | none |

The rows for the statements not listed here stand as in the previous review, of `30a5c54`.

- Change since `30a5c54`: 0 lines in the folder (checked with the diff of the two commits); 4 files outside it, 39 insertions and 33 deletions, all in roadmaps this pull request owns.
- Cross-roadmap citations resolved at this head: the 14 changed citation passages of BreuilKisinModules, DerivedDeRhamCohomology and SelmerIwasawaCohomology name §§1.1–1.2, 1.9, 2.1, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5, 5.1–5.6, 6.1–6.3, 7.1–7.4; every section exists, and `PadicFieldCompletion` (§1.1), `completedGaloisAction` (§1.1), `tateSen_H0` (§1.9), `generalBasePeriodRings` (§5.1) and `periodPDEnvelope` (§4.1) stand where cited. One citation asks for a statement its sections do not make (R01).
- Source locators: none in the changed passages; the 38 of the previous review were not reopened.
- Dependency check: `depcheck: 45 roadmaps, 194 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; the file is unchanged, so no one-tactic probe was run.
- Pull request text: the layer titles of the description now agree with the eight layer headings; the two sentences of C07 do not match the head.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, comparison predicates and crystalline ⇒ semistable ⇒ de Rham are owned here (§§5–7) and imported there; the abstract regular-ring theorem and relative period sheaves are PadicHodgeTheory's. Nothing has two owners. Eight other open pull requests change this README and conflict with this head; the description states the order (this one first, the others rebased).

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared at this head (11 with 6 sources, none shared, at `30a5c54`); largest share Brinon–Conrad, 23 of 55 source mentions; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Serre, Local Fields, III §3, Proposition 7 (§1.4) and I §7, IV §4 (§§0.5, 0.6): no legal copy available; cited by locator only.
- Tate 1967, §3.3, and Ax 1970 (§§1.2, 1.9, 2.8): not read; the statements were checked in Brinon–Conrad and Fontaine–Ouyang in the previous review.
- Whether the declarations of C01 exist on a later commit of Tau Ceti: only the pinned commit was opened.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- none
