# Review of PadicPeriodRings (pull request #4656 at 30a5c54)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 590 changed lines since `e13c39f`. Checked: every passage the diff adds or changes, against the README at the merge base, the cited sources and the pinned libraries. Changes are needed for three findings. The semistable-to-de Rham route and the fixed field of `B_st` rest on the injectivity of `K⊗_{K₀}B_st→B_dR`, which no section states as a target; one item of the divided-power layer on `main` is gone; and the new numbering reuses section and layer ids of `main` for other subjects. There are six small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — No section proves that `K⊗_{K₀}B_st→B_dR` is injective, yet §7.3 uses it and §7.1 needs it

The semistable step of §7.3 (line 725) builds `K⊗_{K₀}D_st(V)→D_dR(V)` "using the injective map `K⊗_{K₀}B_st→B_dR`", and its *Needs:* line points to §§5.4–5.5. Section 5.4 proves injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺` and deduces the crystalline tensor embedding only; §5.5 (line 584) gives the injective `B_st→B_dR` without the tensor with `K`. The tensor statement is strictly stronger: it is Fontaine's theorem that the logarithmic variable is transcendental over `Frac(B_cris)` after extending scalars to `K` (Fontaine, Le corps des périodes `p`-adiques, Theorem 4.2.4, p. 86, already in §5.1's source list; Brinon–Conrad, Theorem 9.2.10, p. 143). It is also what gives `B_st^{G_K}=K₀` in §7.1: Fontaine, Représentations `p`-adiques semi-stables, Proposition 5.1.2, p. 155, deduces that equality from exactly this injectivity. For ramified `K` an implementer of §7.1 or of `Frac(B_st)^{G_K}=K₀` in §7.2 has no target to cite. BreuilKisinModules (README line 1318, in this pull request) already imports "the embedding `K ⊗_{K₀} B_st → B_dR`" from §§5.4–5.5, where it is not stated.

The smallest change: add to §5.5 the target "for each branch of the logarithm the induced `K`-algebra map `K⊗_{K₀}B_st→B_dR` is injective", with the two locators above and its route (transcendence of the logarithm of `[p^♭]/p` over `Frac(B_cris)`, then §5.4's tensor embedding), and list §5.5 in the *Needs:* of §7.1. Note that the implication of §7.3 itself does not use injectivity: the map `K⊗_{K₀}D_st(V)→D_dR(V)` exists for any ring map, and the argument (composite surjective, `α_dR,V` injective by §7.2) goes through; "injective" can be dropped from that sentence.

## R02 (P1) — The embedding of the divided-power presentation into `A[1/p]` is no longer a target

The README on `main` asks, in its §3: "Prove that the presentation embeds into `A[1/p]` by the regular-sequence argument, with image `D`, that `D` has no `p`-torsion". The head's §§4.1–4.3 define `D(I)` directly as a subalgebra of `A[1/p]` and keep the universal property (§4.2), but the statement that the quotient of the divided-power algebra by `x=ξ` maps isomorphically onto that subalgebra is gone, and so is "Construct the principal PD structure, impose `x=ξ`". This is the step that gives existence in the universal property: uniqueness of a divided-power map out of `D(I)` is clear from its generators `γ_n(ξ)`, while existence needs the presentation. Restore the sentence in §4.1, next to "Consume the augmentation API of DerivedModuleAlgebra §0.DP.3".

## R03 (P1) — Section and layer ids of `main` are reused for other subjects

On `main`, §1.3 is the normalized traces, §1.4 Tate cohomology, §1.5 the de Rham rings, §1.6 the logarithm, inertia and tower definitions, §3 the divided-power envelope, §4 the general-base period rings with §4.1 carriers, §4.2 functors, §4.3 fixed fields. At the head, §1.3 is reciprocity, §1.4 trace ideals, §1.5 algebraic descent, §1.6 normalized traces, Layer 3 the de Rham rings, Layer 4 the envelope, and §§4.1–4.3 are parts of the envelope. Layer 2 changes from "Tate–Sen over a general `p`-adic field" to presentation comparisons. A citation by id written against `main` now resolves, silently, to a different statement. The roadmaps in this pull request were updated, but others were not and cannot be found by a missing id: the open LocalAnabelianGeometry roadmap (#1811, README lines 568, 578, 581) cites "PadicPeriodRings §1.4" for `tateSen_H0` and the class of `log χ`, which is §1.9 at this head, and RationalAnalyticPrismatization (#2456, README line 1683) cites §§1.3 and 1.4. The generated status file in this folder says the trace-one element "needs the Sen tower estimates of §1.3" and that Section 2 opens the general base "on which Section 4 depends"; both become false under the new numbers.

The finer division into numbered sections can be kept without moving any id: leave each subject of `main` under its id and number the new divisions below it or after it. For instance §1.3 keeps the trace material with the head's §§1.3–1.6 as its numbered parts, §1.4 keeps the head's §§1.7–1.9, §1.5 and §1.6 keep the de Rham rings and the definitions (or stay as one-line sections pointing to where the text now stands), Layer 3 keeps the envelope with the head's §§4.1–4.3 as §§3.1–3.3, §§4.1, 4.2, 4.3 keep carriers, functors and fixed fields with the head's Layers 5, 6, 7 as their numbered parts, and the layers that are new get ids `main` does not use.

## C01 — Declarations and files called "existing" are not in the pinned Tau Ceti

Sections 4.1, 4.3, 5.1 and 5.2 ask to "retain the existing" `TauCeti.periodPDEnvelope` with `xiIdeal` and `pdIdeal`, `TauCeti.periodPDEnvelopeCompletion`, `TauCeti.Perfectoid.AMaxPre`, `AMax`, `BMaxPlus`, `toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris`, `frobeniusToBCrisPlus` and `frobeniusToBCrisPlus_algebraMap`, in `RingTheory/DividedPowers/Padic/PrincipalEnvelope.lean`, `RingTheory/Perfectoid/AMax.lean` and `Perfectoid/AMax/ACris.lean`. At the Tau Ceti commit the supplier table names (`2fd255d`), none of these declarations or files exists: `TauCeti/RingTheory/Perfectoid/` has no `AMax` file or folder, and no file contains `periodPDEnvelope`. The links go to the `main` branch of the library, which moves. The new docstring in `Suggested.lean` ("the existing general principal constructions") has the same problem, and the file defines `periodPDEnvelope` itself because the pin lacks it. Either cite these at a commit where they exist, or describe them as constructions the canonical carriers must be compared with, without "existing".

## C02 — §1.2 is now stated for every `K`, but its supplier is still the local-field one

§1.2 now proves Ax–Sen–Tate for every complete discretely valued `K` with perfect residue field, while its *Needs:* line (line 144) still gives "LocalFieldsRamification Layer 3 (valuation estimates)" and the supplier table says of that roadmap "§§1.2–1.3 consume these for finite extensions of `ℚ_p`". That supplier covers finite residue fields only. Say that the Ax–Sen estimate is proved here at the stated generality (Fontaine–Ouyang, Proposition 4.3, p. 89, is already cited and assumes no finite residue field), and keep the local-field supplier for the specialization only.

## C03 — The Check "the same carriers as §1" now compares Layer 3 with a layer that has no de Rham rings

The first Check of §3.2 (line 441), repeated in §5.6 (line 604), says that `K=ℚ_p` gives "the same Mathlib PadicComplex, BDeRhamPlus and BDeRham as §1, with the same `θ` and `t`". On `main` §1.5 built the de Rham rings for finite `K`; at the head Layer 1 has none, and in §3.2 the Check compares the construction with itself. State what is compared: the carriers obtained through the identification of §2.1 are Mathlib's. The neighbourhood Check is likewise printed twice, once with `ξ` and once with `t`; one copy suffices.

## C04 — §§2.2 and 2.3 ask for "compatibility" without saying what is to be proved

§2.2 asks to "prove compatibility with valued isomorphisms and completed maximal unramified base change" of the trace-ideal formula, and §2.3 the same for `senUpperBreaks`, but neither gives the statement. For a finite `L/F` with a residue extension, `L⊗_F F̂^un` is a product of fields, so the statement is not evident. The intended one seems to be: for each factor `L′` of `L⊗_F F̂^un`, `e(L′/F̂^un)=e(L/F)` and `d(L′/F̂^un)=d(L/F)`, so both sides of the formula of §1.4 have the same exponent; and for §2.3, the breaks `y_m` of a totally ramified `ℤ_p`-extension are unchanged by passing to `F̂^un`. Write these out.

## C05 — The sources given for the implications of §7.3 are described inaccurately

The source line of §7.3 (line 729) cites "Fontaine, Représentations p-adiques semi-stables, §§5.1–5.2 (the period comparison implications at perfect-residue base)" and Brinon–Conrad "for the finite-base presentation". In Fontaine the implications are in §5.1.7, p. 157, with the theorem that follows on p. 158, for finite-dimensional `p`-adic representations and by a dimension count; §5.2 is about the dependence on the valuation and the logarithm, which belongs with §5.5. Brinon–Conrad (Proposition 9.1.9, p. 133; Lemmas 9.2.12 and 9.2.13, p. 145) work over an arbitrary perfect residue field, not a finite base. Correct the two descriptions; the README's own remark that its proof avoids the dimension count is accurate.

## C06 — The page for the open image of the cyclotomic character is 8, not 9

§0.4 (line 76) and §0.6 (line 104) cite Brinon–Conrad "§1.3, p. 9" for the images `pℤ_p` and `4ℤ₂` of the logarithm and the openness of the cyclotomic image. The passage (the closed infinite image of `χ` is open; the logarithm identifies `1+pℤ_p` with `pℤ_p` and `1+4ℤ₂` with `4ℤ₂`) is on printed p. 8 of the notes; p. 9 begins after it.

## N01 — Code-maintenance instructions in §§4.3, 5.1 and 5.2

Sentences such as "Refactor every in-repository period-ring use to these names", "update all in-repository uses together without compatibility-only aliases" and "removing obsolete specialized names rather than retaining compatibility aliases" describe how to edit the library as it is today, not what is to be proved. A reader a year from now cannot act on them. The mathematical content (the canonical carrier is generator-free; each principal presentation is canonically equivalent to it) is already stated beside them.

## N02 — Proposed names in code font that `Suggested.lean` does not declare

`crystalline_isSemistable`, `semistable_isDeRham`, `crystalline_isDeRham`, `IsCrystalline`, `PadicFieldCompletion`, `TauCeti.Perfectoid.ACris`, `BCrisPlus` and `BCris` are in code font, which elsewhere in this README marks a declared name. They are proposals; write them in prose, as §7.3 does once ("the predicate with proposed Lean name").

## Questions for the author

- The description does not give the correspondence between the numbering of `main` and the new one. If the numbering stays as it is in any part, would you add that table to the description, so that authors of open roadmaps can update their citations?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.3 semistable ⇒ de Rham, arbitrary `V` | `V=0`; trivial `V=ℚ̄_p`; general `V` | `B_dR⊗_K(K⊗D_st)→B_dR⊗_K D_dR→B_dR⊗V`: composite iso, second map injective, so both iso; injectivity of `K⊗B_st→B_dR` unused | true | R01 (wording) |
| `K⊗_{K₀}B_st→B_dR` injective | search of §§5.1–5.6, 7.1–7.2 | §5.4: `B_max⁺` and crystalline only; §5.5: `B_st→B_dR` only; Fontaine 4.2.4 p. 86, B–C 9.2.10 p. 143 state it | no target | R01 |
| §7.3 scalar extension `E⊆E′` | `E′` free over `E` on basis `(e_i)` | `(B⊗⊕V e_i)^G=⊕(B⊗V)^G e_i`; `α_{V⊗E′}=α_V⊗E′`; iso iff `α_V` iso | true | none |
| §7.3 Check `ℚ_p(1)` | covariant, contravariant | `D_cris=K₀t⁻¹⊗e`, `φ(t⁻¹)=p⁻¹t⁻¹`, `t⁻¹∈Fil⁻¹∖Fil⁰`; dual: `t`, `φ=p`, jump `+1` | true | none |
| §7.2 injectivity of `α_B,V`, arbitrary `V` | `B=B_dR` field; `B_cris`, `B_st` domains | shortest relation over `Frac(B)` forces coefficients in `Frac(B)^G`; needs `Frac(B)^G=B^G`, which for `B_st` uses R01 | true given R01 | R01 |
| §6.2 `D_cris=D_st^{N_p=0}`, arbitrary `V` | `V` free over `ℚ_p` | `ker(N⊗1)` on `B_st⊗V` is `B_cris⊗V`; invariants commute | true | none |
| §5.6 plus inclusion not an embedding | `x_n=γ_{p^n−1}(ξ)`, `p=2,3` | digits of `p^n−1` all `p−1`: image in `A_cris/p` is a unit times `ξ^{p−1}∏γ_{p^i}(ξ)^{p−1}≠0`; `ξx_n=p^nγ_{p^n}(ξ)→0`; `t/ξ∈A_cris` | true; Colmez98 line 1247, p. 24 | none |
| §3.2 multiplication on `B_dR` not jointly continuous | pair `p⁻ᵐξᴺ`, `pᵐξ⁻ᴺ` | first lies in every `V` once `ξᴺA⊆V∩A`; second →0 in `ξ⁻ᴺA`; product 1 | true | none |
| §5.6 multiplication on `B_cris` jointly continuous | LB stages `t⁻ʳB⁺` | balls multiply `ball_r·ball_s⊆ball_{r+s}`; lattice `Σε_r ball_r` with `ε_r≤min_{s≤r}δ_{r+s}` works | true | none |
| §1.3 `senUpperBreaks` | `ℚ₂(ζ₄)` cyclotomic tower; unramified tower | `φ_{K/ℚ₂}(w)=1+(w−1)/2`; `Γ^w=1+2ⁿ` for `w≤2n−1`; `y_m=2m+3`, spacing `2=e`; unramified: empty set | true; B–C Lemma 13.1.6, p. 201 | none |
| §1.3 conductor = last break + 1 | tame quadratic, `c=0` | `G^0≠1`, `G^1=1`: conductor 1; Serre61 Prop. 9, p. 137 | true | none |
| §1.4 `periodTraceIdeal` | `ℚ₂(√2)/ℚ₂`, `e=2,d=3`; unramified | `Tr(O_L)=2ℤ₂=𝔪^{⌊3/2⌋}`, `Tr(𝔪_L)=4ℤ₂=𝔪^{⌊4/2⌋}`; unramified `𝔪^r` | true | none |
| §1.5 Check `F(p^{1/p²})` | `p=2,3` | `d=3p²−1`, `e=p²`, `⌊d/e⌋=2`: `Tr(O_M)=p²O_F` | true | none |
| §0.6 open cyclotomic image, general `K` | infinite residue field | `v(ζ_{pⁿ}−1)=v(p)/(pⁿ⁻¹(p−1))`: discrete value group bounds `n`; closed infinite subgroup of `ℤ_p^×` is open | true | none |
| §2.1 comparison with `ℂ_p` | `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | relative algebraic closure contains `ℚ̄_p`, dense; second has residue field transcendental over `𝔽_p`, no embedding | true | none |
| §2.4 `γ−λ` invertible | `λ=1`; `λ=ζ_{pⁿ}∈K` | kernel `K`; `K_n≅K[Γ/pⁿ]` has `ζ`-eigenvector; B–C Lemma 14.1.9, p. 242 | true | none |
| §2.5 `completedUnramifiedDescent` | `M=R′^r`; `η(Frob)=1+p` | invariants `R^r`; unit solution of `σ(x)=(1+p)⁻¹x`; B–C Lemma 3.2.6, p. 36 | true | none |
| §2.8 character criterion | hypothesis on image | "finite or open `ℤ_p`" = B–C 14.3.4 "`p`-adic Lie of dimension ≤ 1", p. 253 | matches | none |
| §4.1 `D(I)=A[ξⁿ/n!]` | `x=aξ` | `xⁿ/n!=aⁿξⁿ/n!`; `A=ℤ₂[X]`: `6γ₃=X³` | true | none |
| §4.1–4.2 universal property, existence | presentation `A⟨x⟩/(x−ξ)` | uniqueness from generators; existence needs presentation ≅ `D(I)`, on `main`, absent at head | item removed | R02 |
| §5.1 localization at the period line | two bases `ε`, `ε^a` | `log[ε^a]=a·log[ε]`, `a∈ℤ_p^×` unit of `B_cris^+`: same localization | true | none |

- Source locators checked against the text: 38 (Brinon–Conrad 22, Fontaine–Ouyang 5, Fontaine 1994 two papers 7, Serre 1961 3, Colmez 1998 1); 37 match, one page off (C06).
- Library declarations opened at the pins: 9 found (`subsingleton_limOne_of_isMittagLeffler` in `Algebra/Category/ModuleCat/Tower/MittagLeffler.lean`, `exists_continuous_lift` in `Topology/Discrete.lean`, `explicitInfRes_exact` in `ContCohomology/Inflation/Basic.lean`, `IsLocalRing.ramificationGroup` in `RingTheory/LocalRing/RamificationGroup.lean`, `ModuleTower.lim`, the `Tower/Exact` and `Tower/Milnor/Basic` modules); 11 named as existing and absent (C01).
- Cross-roadmap citations resolved at this head: 21 section ids in 10 roadmaps (PadicHodgeTheory §§0.4, 0.5, 2.5, 3.1–3.6; PadicLocalLanglandsForGL2Qp §0.2; CrystallineRepresentationsAndKisinModules §§1.3, 7.1, 7.2; DerivedDeRhamCohomology §PD.7, §§5.11–5.15; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3, 4a.1–4a.3; DerivedModuleAlgebra §0.DP.3; NoncommutativeAndEquivariantIwasawa §F.6; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2, R07.P5a, R07.3.0), all present.
- Merge base against head: 107 lines of the base README are not verbatim in the head; each read. Removed item: R02. Ids with changed subject: R03. Roadmaps untouched by the pull request cite only §§0.1, 0.2, 1.1, 1.2, whose subjects are unchanged.
- Dependency check: `depcheck: 45 roadmaps, 194 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else. Its change is docstrings only (no statement added, removed or restated), so no one-tactic probe was needed.
- Pull request text: 8 layers and 42 numbered sections confirmed by count (6+9+8+3+3+6+3+4); "documentation only" for the Lean file confirmed.
- Downstream use: semistable ⇒ de Rham for a `ℚ_p`-space `V` with linear `G_K`-action, 5 clauses: `B_st`, `B_dR` → §§5.5, 3.1; `D_st`, `D_dR`, `α` → §6.1; injectivity of `α_dR` → §7.2; `K⊗_{K₀}B_st→B_dR` → no provider (R01); the predicates → §7.3.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, comparison-map predicates and crystalline ⇒ semistable ⇒ de Rham are owned here (§§5–7) and imported there (PadicHodgeTheory §§0.5, 3.3; CrystallineRepresentationsAndKisinModules §1.3); the abstract regular-ring theorem and relative period sheaves are PadicHodgeTheory's (§§3.1, 2.5). Nothing has two owners. Eight other open pull requests change this README (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) and conflict with this head; the description states the order (this one first, the others rebased).

Source independence: changed passages only; 11 passages compared with 6 sources, none shared; largest share Brinon–Conrad, 23 of 55 source mentions; contents compared with Brinon–Conrad (its order: Hodge–Tate, `B_dR`, admissibility, crystalline and semistable rings, then the almost étale and Tate–Sen proofs last): independent, the README puts the Tate–Sen proofs in Layers 1–2 and the envelope in a layer of its own.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Serre, Local Fields, III §3, Proposition 7 (§1.4) and I §7, IV §4 (§§0.5, 0.6): no legal copy available; cited by locator only.
- Tate 1967, §3.3, and Ax 1970 (§§1.2, 1.9, 2.8): not read; the statements were checked in Brinon–Conrad and Fontaine–Ouyang instead.
- Whether the declarations of C01 exist on a later commit of Tau Ceti: only the pinned commit was opened.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- none
