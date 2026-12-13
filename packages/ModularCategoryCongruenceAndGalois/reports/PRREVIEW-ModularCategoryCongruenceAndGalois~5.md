# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at e083367)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: the Galois theorem ([DLN] Theorem II(iii)) is now stated in `Suggested.lean` and agrees with the source and with the instances computed below, and Layer 2 cites the pinned Tau Ceti level comparison instead of planning [DLN] Lemma A.1 again. There are two small corrections and no format note, none blocking; a licence question and one untested source are left for a human.

## C01 — The description calls the generic suppliers "main-roadmap contracts", and does not say that the pull request adds §3.3 to BraidedFusionAndModularData

The description says "Generic construction suppliers are main-roadmap contracts" and "This commit changes only the congruence roadmap's README and Suggested file". The second is true of the last commit only. The pull request as a whole also adds `### 3.3 Modular identities over algebraically closed characteristic-zero fields` to `TauCetiRoadmap/BraidedFusionAndModularData/README.md` (61 lines; the README on main stops at §3.2), and §0.1 and Layer 4 rest on that section. A reader of the description does not learn that a supplier section is part of the change. Add a sentence: "The pull request also adds §3.3 (modular identities over general `k`) to BraidedFusionAndModularData, which §0.1 and Layer 4 consume."

## C02 — `categorical_lift_galois` and `categorical_lift_cyclotomic_entries` take `N` and `hN`, which their conclusions do not mention

In both statements (lines 120–135 and 140–163 of `Suggested.lean`) the exponent `N` occurs only in the hypothesis `hN : IsUniformFSExponent k C N`; the conclusions speak of `orderOf (ρ ModularGroup.T)` alone. Since §0.3 proves that a uniform exponent always exists, the hypothesis restricts nothing, and a user must produce an exponent to apply a theorem that does not use it. Dropping `N` and `hN` from these two statements (they stay in `categorical_lift_exact_level`, whose conclusion is `N ∣ n ∣ 12N`) would state the same theorems; or say in the docstrings that the binder is kept for uniformity.

## Previous findings

- R01 — repaired: `categorical_lift_galois` states `(R S).map σ = G * R S` and `∀ γ, (R γ).map (σ∘σ) = G * R γ * G⁻¹` with `G` a signed permutation matrix over `ℚ⟮ζ⟯`; the docstring names Theorem II(iv) as a README target.
- R02 — repaired: "Consume the existing native normal-congruence level comparison rather than rebuilding [DLN] Lemma A.1: `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem`"; `level_eq_translation_order` is gone from the Lean file, primes in progressions from the needs line.
- C01 — repaired: the docstring sentence is deleted; the description now reports the hosted build of this head.
- C02 — repaired: the `variable` line ends "[Simple (𝟙_ C)] [Fintype (SimpleClasses C)]", and universe `w` is removed.
- C03 — repaired: "ModularRepresentationCertificates §§1.1–1.2 and 4.1–4.2 receive the complex specialization as downstream consumers in Layer 5; they do not supply the general-k categorical construction."
- C04 — repaired: "the needed general-k center modularity, using [Müger] Theorem 1.2 … Retain its spherical, semisimple, finite-simple and nonzero-global-dimension hypotheses".
- N01 — repaired: "Source: [DLN] §1.3, printed pp. 2128–2129, equations (1-3), (1-4) and (1-6)."
- N02 — repaired: the summary now states exact level `n = ord(ρ(t))` with `N | n | 12N`, entries in `ℚ(ζₙ)`, and the signed-permutation square Galois law.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `categorical_lift_galois` ([DLN] Theorem II(iii), Layer 4) | semion, `n = 24`, `σ₅`; rank 1 (`Vec`), `n ∣ 12` | semion: `σ₅(√2) = −√2`, `G = −I`, `π = id`, `σ² = id` (25 ≡ 1), `GtG⁻¹ = t`. Rank 1: `s = x⁻³`, `G = s^(a−1) ∈ {±1}` for `a` odd; `a² ≡ 1 mod n` | holds; DLN lines 131–134 | none |
| same: junk values | `orderOf = 0`; `G⁻¹` | `IsPrimitiveRoot ζ 0` unsatisfiable under the hypotheses since `n > 0` by Theorem II(i); `G` signed permutation, invertible, so `⁻¹` is the true inverse | no junk case reachable | none |
| same: hypotheses | `N`, `hN` | conclusion mentions neither; an exponent exists by §0.3 | redundant binder | C02 |
| Layer 2: exact level = order of `T` mod `H`, from the pin | `H` normal, `Γ(ν) ≤ H`, `ν ≠ 0` | `strictLevel H = orderOf (T mod H.normalCore)`; normal: `strictLevel ∣ m ⇔ Tᵐ ∈ H`; congruence: `Γ(N) ≤ H ⇔ strictLevel ∣ N`; `Γ(m)`: strict level `m` | README sentence true; matches Lean `Gamma M ≤ ker ↔ n ∣ M` | none |
| 0.1 source line (sample) | DLN (1.3), (1.4), (1.6) | (1.3): `(s̃t̃)³ = p⁺s̃²`, `s̃² = p⁺p⁻C`; (1.4): `p⁺p⁻ = dim A ≠ 0`; (1.6): projective representation (DLN lines 305, 310, 315) | locators right | none |
| 0.2 (sample; text unchanged) | DLN (1.7), (1.8) | `ρ_ζ: s ↦ (ζ³/p⁺)s̃, t ↦ t̃/ζ`; `ρ(s)² = x⁶C`; anomaly-free `s ↦ s̃/p⁺` (DLN lines 327–340) | as in the previous review | none |
| 0.3 centre modularity (sample) | Müger Theorem 1.2 | hypotheses: alg. closed, spherical, `End(1) ≅ F`, semisimple, finitely many simples, `dim C ≠ 0`; conclusion: `Z(C)` modular, `dim Z = (dim C)²`, `Δ± = dim C` (Muger line 79–84) | README states these | none |

The rows for untouched statements stand as in the previous review, of `d3fe092`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | BraidedFusionAndModularData §3.3 | yes (added by this pull request) | yes: `S² = DE`, characters, Verlinde, `τ⁺τ⁻ = D` over `k` | not on main: C01 |
| 0.1 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, main | yes | — |
| 0.3 | PivotalSpherical §§6.9, 10.1, 11.1–11.5 | yes, main | yes: nonvanishing, ribbon converse, induction, finite semisimple and ribbon centre | — |
| 0.3 | BraidedFusionAndModularData §§0.2, 1.2 | yes, main | yes | — |
| Layer 2 | RepresentationTheory/InductionRestriction §7.2 | yes, main | yes | — |
| Layer 2 | CohomologyOfGroups §6.4 | yes, main | yes | — |
| supplier contracts | ModularRepresentationCertificates §§1.1–1.2, 4.1–4.2 | yes, main | named as downstream consumers, not suppliers | — |

- Source locators checked against the text: 5 (DLN arXiv v7 (1.3), (1.4), (1.6), Theorem II(iii); Müger arXiv v1 Theorem 1.2).
- Library declarations opened at the pin: `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem`, `CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_iff_strictLevel_dvd` (`TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.lean`), `Subgroup.strictLevel`, `Subgroup.strictLevel_dvd_iff_of_normal`, `CongruenceSubgroup.strictLevel_Gamma` (`.../StrictLevel.lean`); all exist with the hypotheses the README names.
- Cross-roadmap citations resolved: 7 rows above; none missing.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings and nothing else. `#check @categorical_lift_galois` on a scratch copy: the elaborated type carries all seventeen instance binders and agrees with Layer 4.
- One-tactic probe of `categorical_lift_galois`: `intros; rfl`, `simp_all`, `infer_instance` and the trivial witness `π = 1, ε = 1` all fail; no padding.
- Changes outside the folder: none besides the supplier addition to BraidedFusionAndModularData, which has its own review.

Overlap check: read BraidedFusionAndModularData (main and this head), QuantumGroupModularData and QuasiHopfAlgebrasAndTwists as in the previous review; the change adds no object. Level of a normal congruence subgroup: Tau Ceti (now cited). General-field modular identities: BraidedFusionAndModularData §3.3. Congruence and Galois theorem: this roadmap.

Source independence: changed passages only; 4 passages compared with 2 sources (DLN, Müger), none shared beyond formulas and standard names; largest share DLN, about 25 of 54 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008); on main, QuantumGroupModularData and QuasiHopfAlgebrasAndTwists apply it and ModularDataClassificationCertificates §2.1 assumes its conclusions for low-rank classification. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages 160–161 of [Müger] Theorem 1.2: the arXiv version (v1) was read, where the theorem is on its second page with the cited content; the journal's pagination was not read.
- The printed pages and hyphenated equation numbers of [DLN]: arXiv v7 was read; the publisher's copy linked in the README is on a host that could not be classified.
- [Beyl] Theorem 3.9, Corollary 3.10 and Lemma 1.13: paywalled; known only through [DLN]'s citations, as the README says.

## Source issues

- **Misprint** in NS10 at Lemma 6.6 (arXiv v3; printed page not read): the source says the representation `ρ_A^(λ,ζ)` acts on the Grothendieck algebra of `Z(C)`, with no `C` declared; it should be the Grothendieck algebra `K_k(A)` of `A` itself, as its proof and Theorem 6.8 use; affects nothing.

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] on msp.org (`TauCetiRoadmap/ModularCategoryCongruenceAndGalois/README.md`, References); that host could not be classified, so locators were checked against arXiv:1201.6644v7.
- **Not tested.** The published version of [DLN], the source with about 25 of 54 locators: wording and contents were compared with the arXiv version only. [Beyl], the source of the multiplier computation Layer 2 owns, was not read by the author or by this review.
