# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The change replaces eleven citations of the layer AutomorphicGaloisRepresentationsPartII AG2.6 with its sections §AG2.6.12 (the Hecke functor) and §AG2.6.13 (the spectral action, excursions and semisimple parameter); each new id resolves on `main` to the section that states what the citing passage uses, and the FS24, H26 and HKW22 locators on the changed lines agree with the texts. The folder and the suppliers it cites are unchanged since the head reviewed last. Accepted with no finding; two small corrections (the supplier contract still cites the two sections by title under the layer id; fourteen supplier gaps inherited from `main`) and one format note on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contract still cites the two AG2.6 sections by title under the layer id, although the description says such citations now name the section

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and has no entry for this roadmap. In this README, §0.0, §4.3, the Dependencies of Layers 0 and 4, the scope paragraph and the HeckeStacksAndLocalShtukas contract now cite §AG2.6.12 and §AG2.6.13. The subsection "From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII" (line 725) still reads "Consume AG2.6, “Bundle strata, lisse categories and the geometric Hecke action”" and "Consume AG2.6, “The parameter stack and geometric spectral action”". Those are the titles of §AG2.6.12 and §AG2.6.13 on `main`. So the one place that sets out what is consumed keeps the coarser citation, and a reader of the description expects otherwise.

The same holds for mentions that name one section's object: the torus Check and the Chevalley involution, universal equivalence and `excursionOperator`/`geometricSpectralAction` (line 39), the two-leg test (line 47), `HeckeFunctor` (line 56), the excursion/function identification (line 62), the imported parameter (line 491) and the imported action (line 729).

None of these is false, since a layer citation reaches every section. The smallest repair is to write `§AG2.6.12` and `§AG2.6.13` before the two titles at line 725 (and, if wanted, at the other mentions). Alternatively, add an entry for this roadmap to the description saying that these mentions stay layer citations.

## C02 — Untouched text: README, Exact supplier contracts (lines 637–707): fourteen supplier gaps inherited from `main` stay declared

The README declares 14 `gap:` slugs with "What … must provide" contracts: SmoothRepresentationsOfLocalGroups 2, HeckeStacksAndLocalShtukas 2, EndoscopicTransferAndUnitaryTraceComparison 9, BunGAndNewtonStrata 1. This change introduces none of them; it touches the contract of gap:general-parabolic-excursion-comparison (line 653) only to retarget its citation to §AG2.6.13. Each would be closed by stating it in its supplier as a new section at the end of the layer whose subject it is and citing that section, or by stating it here if it is special to this roadmap.

The open pull request that closes declared gaps of the automorphic roadmaps already does this for three of them (gap:elliptic-torus-representatives, gap:stable-orbital-inversion-duality and gap:bounded-elliptic-orbital-integrals; its head has 11 slugs left in this README). It conflicts with this head in two places, the Dependencies lines of Layers 0 and 4; the description's rule that whichever merges second is rebased onto the first covers that.

## N01 — Untouched text: README, 71 lines from Conventions to the supplier contracts cite sources by line numbers of a private text extraction

Locators such as "H26 line 594", "FS24 line 12683" or "HKW22 line 2991" stand beside the published theorem and page numbers (141 occurrences of "line N"). A reader holding the papers cannot use them. In a separate pull request, keep the theorem, section and printed page, and drop the line numbers.

## Previous findings

- The previous review (at 233ef48) had no finding. The folder is byte-identical at this head; the four READMEs the branch changed since (AdicCoefficientsAndComparisons, EllipticCohomology, EllipticCurveModularityTotallyReal, EllipticCurves) are not cited here.
- Its C01 (title citations under the layer id at line 725): not repaired; given again as C01.
- Its C02 (inherited gaps) and N01 (line-number locators): untouched text, not repaired; given again as C02 and N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 39) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, heading on `main` (identical at this head) | yes | constructs `HeckeFunctor`; GL₁ Check: `T_1` takes degree d to d+1, Kottwitz invariant a to a−1 |
| Conventions (line 39) | HeckeStacksAndLocalShtukas §HS1.2, §HS3.10, §HS4.2 | yes, at this head | yes | lisse `T_V` identified with `HeckeFunctor`; torus test κ(b)=κ(b′)−n; creation/annihilation |
| §0.0, import paragraph (line 54) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | `geometricSpectralAction`, Z_spec central and Hecke-commuting, Ψ_G^b, finite wild level per object; characteristic-zero field needs no prime restriction |
| §0.0, import paragraph (line 54) | HeckeStacksAndLocalShtukas §HS3.10 | yes | yes | basic-stratum embedding; citation unchanged |
| §0.0(a) *Needs:* (line 60) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | only this item changed |
| §0.0(a) *Needs:* (line 60) | HeckeStacksAndLocalShtukas §HS3.10; BunGAndNewtonStrata §§1.13, 1.18–1.19 | yes, at this head | yes | unchanged items; headings present |
| §0.0(a) *Needs:* (line 60) | SmoothRepresentationsOfLocalGroups §SR.3.2; LanglandsParameterStacks §1.2; ReductiveGroupsPartII §RG2.5 | yes, on `main` | yes | Bernstein centre; clopen finite-wild pieces; dual data depend only on the based root datum, shared by G and G_b |
| §0.0(b) *Needs:* (line 64) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | imports the excursion/invariant-function comparison |
| §0.0(b) *Needs:* (line 64) | SmoothRepresentationsOfLocalGroups §§SR.1.3, SR.2.2; ReductiveGroupsPartII §RG2.5 | yes, on `main` | yes | Hecke-module centre; Jacquet functor and normalized induction; dual Levi |
| §0.0(b) *Needs:* (line 64) | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality” | yes, layer heading at this head | yes | Levi naturality with the Weil correction 2ρ̂_G−2ρ̂_M |
| §0.0 FS parameter (line 80) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 `semisimpleParameter` | yes | yes | Schur-irreducible object over any algebraically closed field over ℤ_ℓ[√q] |
| §0.0 FS parameter (line 80) | SmoothRepresentationsOfLocalGroups §SR.3a.1; LanglandsParameterStacks §§3.6, 3.9 | yes, on `main` | yes | unchanged items |
| Layer 0 Dependencies (line 181) | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 with both titles | yes | yes | ids and titles agree with the headings |
| §4.3 *Needs:* (line 497) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; LanglandsParameterStacks §§3.6, 3.9 | yes | yes | `semisimpleParameter` and its characterization |
| Layer 4 Dependencies (line 505) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | |
| Scope and ownership (line 607) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 `HeckeFunctor`; §AG2.6.13 | yes | yes | titles match |
| HeckeStacksAndLocalShtukas contract (line 651) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 `HeckeFunctor` | yes | yes | |
| gap contract (line 653) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 `excursionOperator` | yes | yes | inherited gap, C02 |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions: supplier `T^AG_(χ_n)` takes κ to κ−n; Hansen's `T_V` = `T^AG_(V^∨)` | GL₁, n=1 and n=−1; Hansen's reverse for μ=1 | §AG2.6.12 Check: a→a−1 for n=1; `T^AG_(χ₋₁)`: 0→1 = μ^♯; `T^AG_(χ₁)`: 0→−1, not in B(GL₁,1) | consistent with §AG2.6.12 (target κ(b)=−μ^♯) and §HS3.10 | none |
| Conventions: `T^AG_(V^∨)` = `T^AG_(θ*V)` for characteristic-zero irreducibles | GL₂, λ=(1,0); GL₃, λ=(2,1,0) | −w₀λ=(0,−1), highest weight of std^∨; −w₀λ=(0,−1,−2), highest weight of V_λ^∨ | true; §AG2.6.13's PGL₂, ℓ=2 lattice fails only integrally, excluded here | none |
| Check line 47 against §AG2.6.13's two-leg test | G_m, E=ℚ₁₁, ℓ=5, χ(11)=2 | supplier: normalized 2, raw 2⁻¹=3 in 𝔽₅ (2·3=6≡1); README over ℚ̄_ℓ: 2 and 1/2 | agree | none |
| §0.0 import (FS24 Prop. IX.5.1, Thm IX.5.2) | coefficients ℚ̄_ℓ; FS24 line 12683, line 12745 | IX.5.1: compact A, open P in wild inertia, all I and V; IX.5.2 assumes \|π₀Z(G)\| invertible, automatic over ℚ̄_ℓ | supports the statement | none |
| §0.0(a) (FS24 §IX.7.1, Thm IX.7.2) | b basic; FS24 line 12950, line 12977, line 12994 | Ψ_G^b defined via the embedding of the b-stratum; basic case by Bun_G ≅ Bun_(G_b), Hecke-equivariant; printed p. 335 | supports | none |
| FS parameter (FS24 Prop. I.9.1, Def./Prop. IX.4.1) | L=ℚ̄_ℓ ⊇ ℤ_ℓ[√q]; FS24 line 1253, line 12667 | Schur-irreducible A (End(A)=L), unique semisimple φ_A matching the excursion scalars | supports | none |
| gap contract twist `w ↦ (2ρ_Ĝ − 2ρ_M̂)(√q)^\|w\| φ(w)` | GL₂, Borel, σ=χ₁⊗χ₂, geometric Frobenius | 2ρ(√q)=diag(√q,1/√q); δ_B^(−1/2)(diag(ϖ,1))=q^(1/2); parameter diag(χ₁(ϖ)√q, χ₂(ϖ)/√q) both ways | consistent with FS24 Cor. IX.7.3 (unnormalized induction, FS24 line 13097) | none |
| §4.3 (sampled; *Needs:* changed): equal FS parameter on an atomic support | H26 Cor. 1.2 (H26 line 77); diag(2,3), diag(3,2), diag(2,4) | source: φ_(π_i) independent of i; traces 5, 5, 6; determinants 6, 6, 8 | statement and Check true | none |
| Headline (Suggested.lean, §2.4(a)): weight push-forward within C/m of uniform | A₁, A=ℤ/2, m=1, 2 and general m | m=1: dim 5, masses 3/5, 2/5, ℓ¹ distance 1/5; m=2: dim 9, 5/9, 4/9, distance 1/9; general 1/(4m+1) ≤ (1/4)/m | true with C=1/4 in A₁; dim (4m+1)^N for N=1 | none |

- The change: 11 README lines, each replacing "AG2.6" by §AG2.6.12, §AG2.6.13 or both; no heading, layer, item, statement or Lean declaration added, removed or retitled (7 layers at the merge base, 7 at the head); `Suggested.lean` unchanged. AutomorphicGaloisRepresentationsPartII, LanglandsParameterStacks and SmoothRepresentationsOfLocalGroups READMEs are identical at this head and on `main`.
- Cross-roadmap ids resolved at this head: §AG2.6.12, §AG2.6.13 (headings on `main`); HS0.6, HS1.1–HS1.3, HS1.5–HS1.7, HS3.8, HS3.10, HS4.1–HS4.3, HS4.6; BunGAndNewtonStrata 1.13, 1.18, 1.19, 1.44, 1.46, 1.48, 1.49; SR.1.3, SR.2.2, SR.3a.1, SR.3.2; RG2.5; LanglandsParameterStacks 1.2, 3.6, 3.9; GS4 by title. 31 in all, each found once.
- Source locators checked on the changed lines: 13. FS24 Prop. I.9.1, Def./Prop. IX.4.1, Prop. IX.5.1, Thm IX.5.2, §IX.7.1, Thm IX.7.2 (printed p. 335), the z-embedding reduction and Cor. IX.7.3; H26 Cor. 1.2 and the inner-form Hecke operators (H26 line 408, line 410); HKW22 Lemma 6.4.4, Fact 3.2.3 and Prop. 6.4.5 (HKW22 line 2991, line 637, line 3004). All agree.
- Seeded sample: of the 15 targets, none falls in changed text; §4.3 (its *Needs:* line changed) was checked in their place against H26 Cor. 1.2. The 15 lie in untouched text the change does not affect.
- Description: "against `main` it changes 87 READMEs" agrees with the change set; "AutomorphicGaloisRepresentationsPartII: no longer added here … takes main's README" holds (identical to `main`); the citation sentence overstates for this README (C01). No section, headline or supplier is added or dropped in this folder, so nothing further needs stating.
- Overlap with open work: three-way merges computed at the two open heads that change this README. The pull request closing gaps of the automorphic roadmaps conflicts in 2 hunks (Dependencies of Layers 0 and 4); the pull request marking core roadmaps merges with 0 conflicts. Both are open. No cited id is dropped by an open pull request and none is defined only by an open revision.
- Automatic checks: all passed (the bare `import Mathlib` is form only). Dependency check output: `depcheck: 31 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option`, no sorry'd data. The elaborated type of `weightPushforward_sum_abs_sub_uniform_le` keeps every binder and matches §2.4(a).

Downstream use: FS parameter constancy on atomic supports (§4.3, H26 Cor. 1.2), 4 clauses: atomically stable Θ → §4.1; very stability of the FS centre → §3.3; equal scalars on the support → §4.2; semisimple parameter of i_(1!)π and its characterization → AutomorphicGaloisRepresentationsPartII §AG2.6.13 `semisimpleParameter`, LanglandsParameterStacks §§3.6 and 3.9. Only the last clause's citation changed, and it resolves.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and BunGAndNewtonStrata (the list by results and headings is empty). The Hecke functor, spectral action, excursions and parameter are owned by AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.13 and imported here and by HeckeStacksAndLocalShtukas; Igusa §3.0i restricts the action and §7.9a proves Levi compatibility for GL_n only, while this roadmap owns the general comparison in §0.0(b). Nothing has two owners.

Source independence: changed passages only; 5 passages compared (lines 39, 54, 80 and 653, and the §4.3 statement) with 3 sources (FS24, H26, HKW22), none shared beyond a 4-word run ("an open subgroup P") and a formula the mathematics forces; largest share H26; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, its atomic-packet corollary and the inner-form map of centres. It rests on Fargues–Scholze (FS24), Hansen–Kaletha–Weinstein (HKW22) and Fu (FU25). Rests on the README's summary and H26 §1.

## Not verifiable

- The description's counts for the whole pull request (48 unsectioned layers, the section-check totals, the per-roadmap section counts) were not recounted: they concern other folders, each reviewed separately.
- The locators of the 15 sampled targets were not rechecked: they lie in untouched text the change does not affect.

## Source issues

- none

## For the human reviewers

- none
