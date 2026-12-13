# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The change replaces eleven citations of the layer AutomorphicGaloisRepresentationsPartII AG2.6 with its sections §AG2.6.12 (the Hecke functor) and §AG2.6.13 (the spectral action, excursions and semisimple parameter). Each new id resolves on `main` to the section that states what the citing passage uses, and the FS24, H26 and HKW22 locators on the changed lines agree with the texts. Accepted with no finding. There are two non-blocking small corrections: the supplier contract still cites the same two sections by title under the layer id, and fourteen supplier gaps are inherited from `main`. There is one format note, on untouched text. Nothing is left for a human to decide.

## C01 — The supplier contract still cites the two AG2.6 sections by title under the layer id, although the description says such citations now name the section

The description says that "Citations elsewhere that name a single section's title or object now name that section". In this README, §0.0, §4.3 and the Dependencies of Layers 0 and 4 now cite §AG2.6.12 and §AG2.6.13. The subsection "From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII" (line 725) still reads "Consume AG2.6, “Bundle strata, lisse categories and the geometric Hecke action”" and "Consume AG2.6, “The parameter stack and geometric spectral action”". Those are the titles of §AG2.6.12 and §AG2.6.13 on `main` (headings at lines 2497 and 2596 of that README). So the one place that sets out what is consumed is left with the coarser citation.

The same holds for the mentions that name one section's object:
- the torus Check of §AG2.6.12, line 39;
- the Chevalley involution θ, the universal equivalence and `excursionOperator`/`geometricSpectralAction` of §AG2.6.13, line 39;
- the two-leg test of §AG2.6.13, line 47;
- `HeckeFunctor`, line 56;
- the excursion/function identification, line 62;
- the imported parameter, line 491;
- the imported action, line 729.

None of these is false, since a layer citation reaches every section. The smallest repair is to write `§AG2.6.12` and `§AG2.6.13` before the two titles at line 725 (and, if wanted, at the other mentions). Alternatively, narrow the description's sentence to the *Needs:* and Dependencies lines.

## C02 — Untouched text: README, Exact supplier contracts (lines 637–707): fourteen supplier gaps inherited from `main` stay declared

The README declares 14 `gap:` slugs with "What … must provide" contracts:
- SmoothRepresentationsOfLocalGroups: 2;
- HeckeStacksAndLocalShtukas: 2;
- EndoscopicTransferAndUnitaryTraceComparison: 9;
- BunGAndNewtonStrata: 1.

This change introduces none of them; it touches the contract of gap:general-parabolic-excursion-comparison (line 653) only to retarget its citation to §AG2.6.13. Each gap would be closed by stating it in its supplier as a new section at the end of the layer whose subject it is, and citing that section. A statement special to this roadmap would be stated here instead. The open pull request that closes declared gaps of the automorphic roadmaps already does this here for three of them: gap:elliptic-torus-representatives, gap:stable-orbital-inversion-duality and gap:bounded-elliptic-orbital-integrals, as EndoscopicTransferAndUnitaryTraceComparison §§2.18, 2.19 and 2.22. It also conflicts with this head in the Dependencies lines of Layers 0 and 4. The description's rule that the second to merge rebases onto the first covers that conflict.

## N01 — Untouched text: README, 71 lines from Conventions to the supplier contracts cite sources by line numbers of a private text extraction

There are 98 locators of the form "H26 line N", "FS24 line N", "HKW22 line N", "FU25 line N" and "KAL18 line N" beside the published theorem and page numbers. A reader holding the papers cannot use them. In a separate pull request, keep the theorem, section and printed page, and drop the line numbers.

## Previous findings

- The previous review of this folder (of another pull request's head) had no finding (R) and no small correction.
- N01 (format note, line-number locators): not repaired, untouched text; given again as N01 above.
- D01 (the declared supplier gaps): stands; given as C02 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 39) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, heading on `main` | yes | declares `HeckeFunctor`; its GL₁ Check: `T_1` takes degree d to d+1, Kottwitz invariant a to a−1 |
| Conventions (line 39) | HeckeStacksAndLocalShtukas §HS1.2 | yes, at this head | yes | identifies its lisse `T_V` with §AG2.6.12's `HeckeFunctor` |
| Conventions (line 39) | HeckeStacksAndLocalShtukas §HS3.10 | yes | yes | torus test: nonzero exactly for κ(b)=κ(b′)−n |
| Conventions (line 39) | HeckeStacksAndLocalShtukas §HS4.2 | yes | yes | creation/annihilation; says excursions are AG2.6's `excursionOperator`, not built there |
| §0.0, import paragraph (line 54) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | `geometricSpectralAction`, Z_spec central, Hecke-commuting, Ψ_G^b, finite wild level per compact object; char-0 field drops ℓ∤\|π₀Z(G)\| |
| §0.0, import paragraph (line 54) | HeckeStacksAndLocalShtukas §HS3.10 | yes | yes | basic-stratum embedding, unchanged citation |
| §0.0(a) *Needs:* (line 60) | §AG2.6.13; §HS3.10; BunGAndNewtonStrata §§1.13, 1.18–1.19; SR.3.2; LanglandsParameterStacks §1.2; RG2.5 | all headings found | yes | only the AG2.6 item changed |
| §0.0(a) *Needs:* (line 60) | SmoothRepresentationsOfLocalGroups §SR.3.2 | yes, on `main`; this pull request leaves that README unchanged | yes | its *bernstein-centre-blocks* is the smooth centre Z(G_b) that Ψ_G^b lands in |
| §0.0(a) *Needs:* (line 60) | ReductiveGroupsPartII §RG2.5 | yes, on `main`; unchanged | yes | *l-group-change-of-pinning*: ᴸG depends only on (Ψ₀(G), μ_G); an inner twist preserves both, so the spectral centres of G and G_b agree |
| §0.0(b) *Needs:* (line 64) | §AG2.6.13 | yes | yes | imports SR.6.1–SR.6.3's excursion/invariant-function comparison |
| §0.0(b) *Needs:* (line 64) | SmoothRepresentationsOfLocalGroups §§SR.1.3, SR.2.2 | yes, on `main`; unchanged | yes | SR.2.2: Jacquet functor, normalized induction with chosen q^(1/2); SR.1.3: centre as bimodule endomorphisms |
| §0.0(b) *Needs:* (line 64) | ReductiveGroupsPartII §RG2.5 | yes, on `main`; unchanged | yes | *l-group-levi-subgroup*: dual Levi M̂ ⊂ Ĝ from a Galois-stable set of simple roots, used for res_M |
| §0.0(b) *Needs:* (line 64) | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality” | yes, heading at this head; this pull request's 13 changed lines there all come before that layer | yes | §4.19: Levi naturality with Weil correction (2ρ̂_G−2ρ̂_M)(κ(w)), the twist in the parabolic contract |
| §0.0 FS parameter (line 80) | §AG2.6.13 `semisimpleParameter` | yes | yes | parameter of a Schur-irreducible object over any algebraically closed field over ℤ_ℓ[√q] |
| §4.3 *Needs:* (line 497) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, heading on `main`; unchanged | yes | `semisimpleParameter`; LanglandsParameterStacks §§3.6, 3.9 found |
| Layer 0 Dependencies (line 181) | §§AG2.6.12, AG2.6.13 with both titles | yes | yes | ids and titles agree |
| Layer 4 Dependencies (line 505) | §AG2.6.13 | yes | yes | |
| Scope and ownership (line 607) | §AG2.6.12 `HeckeFunctor`; §AG2.6.13 | yes | yes | titles match the headings |
| HeckeStacksAndLocalShtukas contract (line 651) | §AG2.6.12 `HeckeFunctor` | yes | yes | |
| gap contract (line 653) | §AG2.6.13 `excursionOperator` | yes | yes | inherited gap, C02 |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions: supplier `T^AG_(χ_n)` takes κ to κ−n; Hansen's `T_V` = `T^AG_(V^∨)` | GL₁, n=1 and n=−1; Hansen's reverse for μ=1 | §AG2.6.12 Check: a→a−1 for n=1 ✓; `T^AG_(χ₋₁)`: 0→1 = μ^♯ ✓; `T^AG_(χ₁)`: 0→−1 ∉ B(GL₁,1) | consistent with §AG2.6.12 and §HS3.10 | none |
| Conventions: `T^AG_(V^∨)` = `T^AG_(θ*V)` for char-0 irreducibles | GL₂, λ=(1,0); GL₃, λ=(2,1,0) | −w₀λ=(0,−1) = top weight of std^∨; −w₀λ=(0,−1,−2) = top weight of V_λ^∨ | true; §AG2.6.13's PGL₂, ℓ=2 lattice shows failure only integrally, excluded here | none |
| Check line 47 against §AG2.6.13's two-leg test | G_m, E=ℚ₁₁, ℓ=5, χ(11)=2 | normalized 2; raw 2⁻¹ = 3 in 𝔽₅ (2·3=6≡1); README over ℚ̄_ℓ: 2 and 1/2 | agree | none |
| §0.0 import (FS24 Prop. IX.5.1, Thm IX.5.2) | coefficients ℚ̄_ℓ; FS24 line 12683, line 12745 | IX.5.1: compact A, open P ⊂ wild inertia, all I, V; IX.5.2 needs \|π₀Z(G)\| invertible, automatic over ℚ̄_ℓ | supports the statement; pp. 327, 329 printed | none |
| FS parameter (FS24 Def./Prop. IX.4.1) | L = ℚ̄_ℓ ⊇ ℤ_ℓ[√q] via fixed √q; FS24 line 12667 | Schur-irreducible A, unique semisimple φ_A matching all excursion scalars | supports; p. 327 printed; Prop. I.9.1 p. 34 ✓ | none |
| gap contract twist `w ↦ (2ρ_Ĝ − 2ρ_M̂)(√q)^\|w\| φ(w)` | GL₂, Borel, σ=χ₁⊗χ₂, geometric Frobenius | 2ρ(√q)=diag(√q,1/√q); δ_B^(−1/2)(diag(ϖ,1))=q^(1/2): parameter diag(χ₁(ϖ)√q, χ₂(ϖ)/√q) both ways | consistent with FS24 line 12973; Cor. IX.7.3 p. 337 | none |
| §4.3 (sampled; *Needs:* changed): equal FS parameter on an atomic support | H26 Cor. 1.2, H26 line 77, printed p. 2; diag(2,3) vs diag(3,2) vs diag(2,4) | source: φ_(π_i) independent of i; traces 5, 5, 6; determinants 6, 6, 8 | statement and Check true | none |
| Headline (Suggested.lean, §2.4(a)): weight push-forward within C/m of uniform | A₁, A=ℤ/2, m=1 and m=2; general m | m=1: dim 5, masses 3/5, 2/5, ℓ¹ 1/5; m=2: dim 9, 5/9, 4/9, ℓ¹ 1/9; general 1/(4m+1) ≤ (1/4)/m | true with C=1/4 in A₁; dim (4m+1)^N ✓ | none |

- The change: 11 README lines, each replacing "AG2.6" by §AG2.6.12, §AG2.6.13 or both; no heading, layer, item, statement or Lean declaration added, removed or retitled; `Suggested.lean` unchanged. `main` has not changed this folder, AutomorphicGaloisRepresentationsPartII, HeckeStacksAndLocalShtukas or LanglandsParameterStacks since `66d1f26`.
- Suppliers this pull request also changes: HeckeStacksAndLocalShtukas, BunGAndNewtonStrata, GeometricSatakeAndFusion, IgusaVarietiesAndTorsionConcentration and ReductiveGroups. None removes or retitles a heading this README cites. ReductiveGroups adds §§5.1–5.3 to its Layer 5, which this README does not cite. The 23 cited ids were found at this head: HS0.6, HS1.1–HS1.3, HS1.5–HS1.7, HS3.8, HS3.10, HS4.1–HS4.3 and HS4.6; BunGAndNewtonStrata 1.13, 1.18, 1.19, 1.44, 1.46, 1.48 and 1.49; GS4 by title; Igusa 3.0i and 7.9a.
- Source locators checked on the changed lines: 13. These are FS24 Prop. I.9.1, Def./Prop. IX.4.1, Prop. IX.5.1, Thm IX.5.2, §IX.7.1, Thm IX.7.2 and Cor. IX.7.3, with printed pages 34, 327, 327, 329, 334, 335 and 337; H26 Cor. 1.2 and the inner-form Hecke operators before Prop. 2.7 in §2.2, p. 9 (H26 line 77, line 408, line 410); HKW22 Lemma 6.4.4, Fact 3.2.3 and Prop. 6.4.5 (HKW22 line 2991, line 637, line 3004). All agree.
- Seeded sample: of the 15 targets, only §4.3 falls in changed text (its *Needs:* line); it was checked against H26 Cor. 1.2. The others lie in untouched, unaffected text.
- Description: "87 READMEs" ✓ (87 changed, no other file); "AutomorphicGaloisRepresentationsPartII: no longer added here … takes main's README" ✓ (identical to `main`); the citation sentence overclaims for this README (C01).
- Overlap with open work: the pull request closing gaps of the automorphic roadmaps conflicts with this head in two hunks, the Dependencies of Layers 0 and 4 (three-way merge computed). The description fixes the order rule: whichever merges second rebases. The meta pull request marking core roadmaps merges cleanly. No id this README cites is dropped by an open pull request.
- Automatic checks: all passed (the bare `import Mathlib` note is form only). Dependency check: `depcheck: 34 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: AutomorphicGaloisRepresentationsPartII 179 < HeckeStacksAndLocalShtukas 203 < this roadmap 214.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option` and no sorry'd data. The elaborated signature of `weightPushforward_sum_abs_sub_uniform_le` keeps every binder.

Downstream use: FS parameter constancy on atomic supports (§4.3, H26 Cor. 1.2), 4 clauses: atomically stable Θ → §4.1; very stability of Z_FS → §3.3; equal scalars on the support → §4.2; semisimple parameter of i_(1!)π and its characterization → AutomorphicGaloisRepresentationsPartII §AG2.6.13 `semisimpleParameter`, LanglandsParameterStacks §§3.6 and 3.9. Only the last clause's citation changed, and it resolves.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and BunGAndNewtonStrata (the list by results and headings is empty). The spectral action, excursions and parameter are owned by AutomorphicGaloisRepresentationsPartII §AG2.6.13 and imported here and by HeckeStacksAndLocalShtukas. Igusa §3.0i restricts the action and §7.9a proves Levi compatibility for GL_n only; this roadmap owns the general comparison in §0.0(b). Nothing has two owners.

Source independence: changed passages only; 5 passages compared (lines 39, 54, 80 and 653, and the §4.3 statement) with 3 sources (FS24, H26, HKW22). The longest shared run is 4 words ("an open subgroup P"); the formula of line 653 is forced by the mathematics. Largest share H26, 110 of 194 source-key mentions. No layer was added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, its atomic-packet corollary and the inner-form map τ_G. It rests on Fargues–Scholze's geometrization (FS24), the Hansen–Kaletha–Weinstein character formula (HKW22) and Fu's weight equidistribution (FU25). This line rests on the README's summary and on H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (48 unsectioned layers, the `check_sections.py` totals, the per-roadmap section counts) were not recounted: they concern other folders, each reviewed separately.
- The locators in untouched text (the rest of the seeded sample) were not rechecked: the change does not affect them.

## Source issues

- none

## For the human reviewers

- none
