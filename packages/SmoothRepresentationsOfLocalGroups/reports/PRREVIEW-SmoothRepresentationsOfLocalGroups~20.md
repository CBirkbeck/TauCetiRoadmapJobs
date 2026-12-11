# Review of SmoothRepresentationsOfLocalGroups (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `d2ef351`. The folder's change is the one the previous review read: §SR.5.4 (the K-types σ(τ) of inertial types for GL_n), its two Checks, one row of the downstream-consumers table and the [CEGGPS] reference. I read the statement again against CEGGPS Theorem 3.7, §1.8, §3.6 and §3.13, recomputed the passage from the source's geometric normalisation to this roadmap's arithmetic one and both Checks, and resolved the sections it cites and the consumer that cites it. Nothing is false or unsupported, so there is no finding. There are five small corrections and two format notes, none blocking: §SR.5.4 applies rec in the wrong direction, the Scope paragraph does not mention the new K-types, another open pull request adds a different §SR.5.4, and two remarks concern text the change does not touch. Nothing is left for a human to decide.

## C01 — §SR.5.4 applies rec to a representation, but this README's rec goes from parameters to representations

An implementer who writes §SR.5.4 against the README's rec finds that the types do not match and has to guess that the inverse bijection is meant. *classical-llc-normalization* says "rec sends a parameter over ℂ to a smooth representation of GL_n(F)" (lines 4389–4390). §SR.5.4 writes "rec(π)|_{I_F}" and "the monodromy operator N of rec(π)" for a representation π of G (line 4552), and again at line 4561. Writing "the parameter ρ_π with rec(ρ_π) ≅ π" in both places would make the section agree with the definition; the consumer's contract already says "the classical parameter of π".

## C02 — The Scope paragraph on types does not mention §SR.5.4, whose K-types are built from semisimple Bushnell–Kutzko types

The Scope says that Bushnell–Kutzko types beyond the Iwahori case "are not here, with one exception" (lines 5059–5060). σ(τ) is not itself such a type (for trivial τ it is the trivial representation of K, which the Steinberg representation does not contain), so the sentence is still true; but CEGGPS §3.6, p. 40, constructs σ(τ) as the Schneider–Zink summand σ_P(λ) of Ind_J^K λ for the semisimple type (J, λ) of the component (CEGGPS lines 1602–1618), and a reader of the Scope cannot tell whether that construction is planned here. One clause in §SR.5.4 after "it is not derived in this section" would settle it: the statement is an input theorem here, like the classical correspondence of *classical-llc-normalization*, and its construction from semisimple types is outside this roadmap.

## C03 — Another open pull request adds a different §SR.5.4 to this README, and the two heads conflict

Pull request #4856 puts "SR.5.4 Unitary principal series of GL_k" and a §SR.5.5 in the same place, after §SR.5.3, and its head conflicts with this one in this README. The description lists this folder as "Also changed by #4856" but does not say that the two add the same id. The second to merge renumbers its addition and its citations: for this pull request, the heading at line 4544, the consumers row at line 4949 and the citations of §SR.5.4 in CompletedCohomologyAndLocalGlobalCompatibilityPartII (its §§6.2–6.3, its Layer 6 dependencies and its supplier contracts).

## C04 — Untouched text: README §SR.6.1, line 4647, names the Weil group under a namespace that does not exist

The sentence after *crossed-cocycles* places the discretized subgroup "inside the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`". At the Tau Ceti pin the carrier is `TauCeti.ClassFieldTheory.WeilGroup`, in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`. The change does not affect this sentence; writing the Tau Ceti name is for a separate pull request.

## C05 — Untouched text: two later roadmaps state special cases of the §SR.5.4 K-type

LocalGaloisDeformationRings §2.26.1 constructs "the `GL_d(𝒪_K)` and `𝒪_D×` types for the inertial classes used by 2.27, including the Schneider–Zink partition refinements" (its line 2182), and PadicLocalLanglandsForGL2Qp §4.4 states Henniart's σ^cr(τ) for GL_2(ℚ_p) under geometric reciprocity (its line 1320), which is σ(τ∨) here for n = 2. Neither restates §SR.5.4 in full, and both roadmaps consume this one, so the change duplicates nothing. When they are next revised, citing §SR.5.4 for the N = 0 type would give the object one owner.

## N01 — TeX subscripts and superscripts in §SR.5.4 stand outside code spans

`rec(π)|_{I_F}` (lines 4552 and 4561), `σ(τ)_C ⊗_{C,ι} ℂ` (line 4557) and `τ^{−1}` (line 4567) would read correctly in code spans or in Unicode.

## N02 — The restriction of a parameter to inertia is a pinned Tau Ceti declaration

`TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`) restricts a Weil–Deligne parameter to inertia. Naming it where §SR.5.4 restricts the parameter of π would tie the section to the pinned carrier, as the README does with `WeilDeligneParameter.IsFrobeniusSemisimple`.

## Verified sound

Previous review of this folder (at beb795b; the folder has not changed since): no finding. Its small corrections: C01 (direction of rec) not repaired, C01 above; C02 (Scope) not repaired, C02 above, reworded since the Scope sentence is literally true; C03 (description without this addition) repaired: the description's table of new units has the row "SmoothRepresentationsOfLocalGroups | §SR.5.4 | CompletedCohomologyAndLocalGlobalCompatibilityPartII", its count "31 new units in 15 supplier roadmaps" agrees with the table (31 units in 15 rows), and the sentence on eight kept declarations is replaced by "keeps no declaration"; C04 (second §SR.5.4 in #4856) stands, C03 above; C05 and C06 lie in untouched text, C04 and C05 above. N01 and N02 stand.

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4 against CEGGPS Thm 3.7 | clause by clause | source: finite-dimensional irreducible σ(τ) of K; contained iff rec_p(π) on I_F is τ and N = 0; unique copy; Hecke ring commutative. README: the same four clauses | agrees | none |
| SR.5.4, n = 1 | π = χ, τ a character of I_F | parameter_arith(χ) = χ∘Art_arith⁻¹; restriction τ iff χ on O_F^× is τ∘Art_arith; N = 0 automatic; multiplicity 1 | holds | none |
| SR.5.4, transport to arithmetic rec | n = 1, then general n | Art_arith(x) = Art_geom(x)⁻¹ gives param_arith(χ) = param_geom(χ)⁻¹; general n: dual parameter, (r, N)∨ = (r∨, −Nᵗ), N = 0 iff −Nᵗ = 0; σ_CEGGPS(τ) = σ(τ∨) | holds | none |
| SR.5.4, N = 0 clause | n = 2, τ trivial | 1_G: unramified parameter, N = 0, contains 1_K once; St: N ≠ 0, St^K = 0; unramified principal series: dim π^K = 1 | holds | none |
| SR.5.4, commutative Hecke algebra | n = 1; n = 2 with τ trivial | `End(c-Ind_{O^×}^{F^×} χ) ≅ ℂ[t^{±1}]`; spherical algebra `ℂ[T₁, T₂^{±1}]`; source: isomorphic to the centre Z_Ω (Dat) | holds | none |
| SR.5.4, rationality clause | C = ℚ_p; C = ℝ | σ factors through a finite quotient K/K(m), realisable over ℚ(ζ_N); C(ι⁻¹ζ_N) is finite over C; for ℝ the extension is ℂ | holds | none |
| Check 1 | n = 1 | geometric source: τ∘Art_geom = (τ∘Art_arith)⁻¹ = τ⁻¹∘Art_arith = σ(τ⁻¹) | holds | none |
| Check 2 | n = 2, N = 0 dropped | 1_G forces σ(1) = 1_K; St would then have to contain 1_K, but St^K = 0 | holds | none |
| rec direction | lines 4389 and 4552 | rec: parameters → representations; §SR.5.4 writes rec(π) | notation slip | C01 |
| Consumers row (line 4949) | n = 1 | consumer's r_p-type of τ is τ∘Art_geom = σ(τ∨) here; consumer cites §SR.5.4 in §§6.2–6.3 (its lines 423, 437) | true | none |
| Reference [CEGGPS] (line 5448) | arXiv v5 printed pages | Thm 3.7 under the running head of p. 41 (CEGGPS line 1651); model σ(τ)_E on p. 48 (lines 1950–1952); p. 49 begins at line 1980 | true | none |
| §SR.6.1 Weil group name | Tau Ceti pin | `def WeilGroup` in namespace `TauCeti.ClassFieldTheory`, `.../WeilGroup/Basic.lean` | untouched | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | this roadmap *classical-llc-normalization* | yes (line 4361) | yes | rec over ℂ, arithmetic reciprocity, transport by inversion; direction is C01 |
| SR.5.4 | this roadmap *bernstein-components*, *bernstein-decomposition* | yes | yes | complex coefficients |
| SR.5.4 | this roadmap *compact-induction* | yes | yes | `End_G(c-Ind_K^G σ)` for open K |
| SR.5.4 | this roadmap *distinguished-cuspidal-types* | yes | route context only | maximal simple types; semisimple types are not here (C02) |
| CompletedCohomologyAndLocalGlobalCompatibilityPartII §§6.2–6.3 (consumer, this head) | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes (line 4544) | yes | its contract (line 592) converts through τ∨ as §SR.5.4 says |

- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §6.2 with §SR.5.4, 5 clauses: inertial type τ → §SR.5.4's definition; nonzero K-type σ(τ) → §SR.5.4; occurrence iff `r_p(π)|_{I_F} ≅ τ` and N = 0 → §SR.5.4 at τ∨ with its transport sentence; finite coefficient model → the rationality clause with C the coefficient field; `c-Ind` and its Hecke algebra → *compact-induction*.
- Source locators read at the text: 4 in CEGGPS (Theorem 3.7 with Remark 3.8, lines 1651–1668; §1.8 conventions, lines 481–497 and 533–535: Art geometric, rec Harris–Taylor's; §3.6, lines 1602–1628; the model of §3.13, lines 1950–1952). The locator of the unit is the one the consumer's README on `main` gives (its line 578).
- Seeded sample: none of the 15 targets lies in the change or is cited by it; they are untouched text the change does not affect. The sections the change cites were read for what §SR.5.4 uses.
- Library declarations opened at the pin: `TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`), `TauCeti.ClassFieldTheory.WeilGroup` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`). The pinned Tau Ceti has no local Langlands correspondence and no inertial K-type.
- Cross-roadmap citations resolved: 7 (the consumer's lines 423, 437, 484, 590, 592 at this head, its contract on `main`, and the §SR.5.4 heading at the head of #4856).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: one form check failed (TeX in §SR.5.4), which is N01.
- Elaboration of `Suggested.lean` (not changed by the pull request): 12 `sorry` warnings, no error. No declaration was added, so no signature was compared anew.
- Record: 30 insertions, no deletion; no heading, layer, item or Lean declaration removed; §§SR.5.1–SR.5.3 keep their ids. §SR.5.4 is a `###` unit after §SR.5.3's last text and before the layer's Examples. Added list lines: the consumers row (line 4949) and the reference (line 5448); each names only the new unit, its consumer and its source, and carries no statement beyond the normalisation note that the transport row confirms.

Overlap check: read LocalFactorsOfTwistsAndTypes (under RiemannHypothesisForDirichletLFunctions), SmoothRepresentationsOfLocalGroupsPartII and LocallyAnalyticRepresentationsOfLocalGroups; none states inertial K-types (PartII's K-types are those of unitary representations, §§0.8, 3.6), nothing shared. Beyond those lists, LocalGaloisDeformationRings §2.26.1 and PadicLocalLanglandsForGL2Qp §4.4 state special cases; both consume this roadmap, so §SR.5.4 is the earlier owner (C05). #4856 adds another §SR.5.4 and conflicts (C03); #3027 and #5417 merge cleanly.

Source independence: changed passages only; 6 passages compared (the statement of §SR.5.4, its definition of an inertial type, its model sentence, its normalisation sentence, its Checks, the consumers row) with 1 source (CEGGPS); the longest shared runs are the one-line standard definition of an inertial type (about 15 words, forced by the mathematics) and about 7 words of the theorem's statement; largest share Ber92, 43 bracketed citations; no layer added, removed or reordered, so contents were not compared.

Research link: §SR.5.4 is the inertial local Langlands correspondence for GL_n in the potentially crystalline case (Schneider–Zink 1999 and Dat 1999, as stated by Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, Theorem 3.7), used in patching and in density of potentially crystalline points; rests on CEGGPS §3.6 and Remark 3.8 and on the consumer's §§6.2–6.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
