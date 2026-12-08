# Review of CrystallineRepresentationsAndKisinModules (pull request #4656 at 30a5c54)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 103 changed lines since `e13c39f`. The change replaces the old PadicPeriodRings section numbers by the new ones and adds three sentences to 1.3 on the canonical `A_max`, `B_max⁺`, `B_max`; every changed citation was resolved against PadicPeriodRings at this head, the new sentences were compared with its §5.2, and no stated result changes. Accepted: no finding; three small corrections (two pointers left in the old numbering, a library name that is not at the pin, citation ranges wider than the section that holds the fact) and one format note, none blocking. Two facts about the roadmap's main source are left for the human reviewers.

## C01 — Two pointers still use the old PadicPeriodRings numbering and now name sections on other subjects

A reader who follows them lands on the wrong mathematics. In 1.6, after (c) (README line 388), the sentence "§1.4 computes `H⁰` and `H¹` of `ℂ_p(i)` for `G_K`" follows a citation the change did update to §§1.7–1.9; at this head PadicPeriodRings §1.4 is "Trace ideals and Sen tower estimates", and the calculation of `H⁰` and `H¹(G_K, C_K(i))` is in §1.9 ("Tate cohomology and the cyclotomic Banach calculation"). In 3.1, in the bullet on the canonical crystalline predicate (line 588), "with the pulled-back action on `B_cris` (§4.2 there)" meant the old §4.2 (the invariant functors); at this head §4.2 is "The universal property and independence of presentation" of the divided-power envelope, and the construction for a group `Γ` over `G_K` with the pulled-back action is in §6.1.

Write "§1.9 computes …" at line 388 and "(§6.1 there)" at line 588.

## C02 — `TauCeti.Perfectoid.AMax` and `BMaxPlus` are not in the pinned Tau Ceti, and on its main branch they are the generator-based rings

The new sentence of 1.3 (line 213), "Use the canonical ideal-based `TauCeti.Perfectoid.AMax` and `BMaxPlus` required by PadicPeriodRings §5.2", reads as naming an available declaration. At the pin (`2fd255d`) there is no `TauCeti/RingTheory/Perfectoid/AMax.lean` and no declaration `AMax` anywhere in the library. The file the sentence links to exists on Tau Ceti's main branch, where `AMaxPre (ε : S)` is the affine blowup of `(p, xi p ε)` and `AMax p ε`, `BMaxPlus p ε` take the element `ε`: the ideal-based carrier is what PadicPeriodRings §5.2 asks the library to refactor these names into, not something either revision has.

The README already has the place for this: the list "On Tau Ceti's main branch, later than the revision pinned here" under "What the library already provides". Add there that `TauCeti.Perfectoid.AMaxPre`, `AMax`, `BMaxPlus` (with `AMaxPre.adjoinRootEquiv`, the presentation `W(S)[X]/(pX − ξ) ≃ W(S)[ξ/p]` that 1.3 asks for) are the `ξ = xi p ε` presentations, and say in 1.3 that the ideal-based carriers under these names are the ones PadicPeriodRings §5.2 plans.

## C03 — Many changed citations give a range of sections where one section holds the fact

The old §4.1 and §4.3 were replaced uniformly by "§§3.1–3.3, 5.1–5.6" and "§§7.1–7.4", so a reader looking for `B_max` is first sent to the de Rham sections, and the `*Needs:*` lines of 1.3, 3.1, 7.1, 7.2 and 7.4 put an implementer behind sections the target does not use (the ramified rings of §5.4 and the semistable ring of §5.5 for 1.3, for instance). At this head the facts are in single sections:

- `A_max`, `B_max⁺`, `B_max`, the map `A_cris → A_max` with `γ_n(ξ) ↦ (p^n/n!)(ξ/p)^n`, and `φ(B_max) ⊆ B_cris`: §5.2 (lines 211, 1646, 1655, 1667, 1672, 1680, 2036, 2074; `Suggested.lean` line 29); injectivity of `φ` on `B_max`: §5.3 (line 1690);
- the discrete valuation ring `B_dR⁺`, `θ` and its kernel: §3.1 (line 285); topology and filtration: §§3.2–3.3;
- `ker N = B_cris` on `B_st`: §5.5 (line 1862); the invariants `D_cris,L(V)`: §6.1 (line 1863);
- `B_cris^{G_K} = K_0`: §7.1 (line 1664); regularity, injectivity of the comparison map and `dim_{K_0} D_cris(V) ≤ dim V`: §7.2 (line 1716);
- the crystalline predicate and the comparison isomorphism: §7.3 (lines 833, 867, 1709, 1721, 1771, 1776; `Suggested.lean` line 20);
- the fundamental exact sequence: §7.4 (lines 341, 346, 1696).

The ranges contain the right section in every case, so nothing is wrong; narrowing them would make each citation checkable at once.

## N01 — The `*Needs:*` lines of 7.1, 7.2 and 7.4 keep the old headings in parentheses

Lines 1700–1702, 1805–1806 and 1909 pair the new numbers with the titles of the former sections ("The topological de Rham period rings", "Period carriers and their structure maps", "The general-base invariant functors", "Fixed fields, regularity and the fundamental period identity"), list §§3.1–3.3 twice in line 1700, and write "§3.1–3.3", "§7.1–7.4" with a single section sign; the new bullet of 1.3 (lines 211–215) is not wrapped like the rest of the file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3, canonical `B_max` = localisation at all nonzero cyclotomic periods, presented as `B_max⁺[1/log[ε]]` | nonzero element of the line `ℚ_p·t`; another basis `ε^a`, `a ∈ ℤ_p^×` | each is `a·t`, `a ∈ ℚ_p^×`, a unit of the `ℚ_p`-algebra `B_max⁺` times `t`; both localisations invert exactly `t` | agrees with PadicPeriodRings §5.2 | none |
| 1.3, ideal-based `A_max` versus the presentation at `ξ` | `I = (ξ)`, `x = aξ`; `p = 2` | `x/p = a·(ξ/p)`, so `A[I/p] = A[ξ/p]`; `pX − ξ` kills `X ↦ ξ/p` for every `p` | agrees with §5.2; library name not at the pin | C02 |
| 1.3, `log[ε] = μ·u` (context of the changed bullet) | `n = 2`, `p = 2`; general term | `u = 1 + Σ_{n≥2} (−1)^{n+1} μ^{n−1}/n` from `log(1+μ)/μ`; `μ ∈ 4A_max` gives `μ/2 ∈ 2A_max` | consistent | none |
| 1.5, sequence `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ → 0` cited at §§7.1–7.4 | `Fil⁰` against `B_dR⁺`; kernel | §7.4 states it with `Fil⁰ B_dR = B_dR⁺`; kernel `ℚ_p`, not `K_0` (its Check) | same sequence; section is §7.4 | C03 |
| 1.6, Tate's vanishing cited at §§1.3–1.6 and §§1.7–1.9 | `i = 0`, `i ≠ 0` | §1.9 and `tateSen_H0`: invariants `K` for `i = 0`, `0` otherwise; 1.6 (a) uses `i ≠ 0` only; "§1.4" is now trace ideals | holds; one stale pointer | C01 |
| 3.1, crystalline predicate imported from §7.3 | `V = ℚ_p`; `V = 0`; `V = ℚ_p(1)`; group `Γ` over `G_p` | `α_cris` is `B_cris ⊗_{K_0} K_0 → B_cris`, an isomorphism; zero map of zero modules; `t⁻¹ ⊗ e` spans; `j(Γ)` open, so closed, equals `G_{K_Γ}`: §6.1's surjectivity holds | §7.3 defines exactly this; "§4.2 there" stale | C01 |
| 3.2 and 7.2 (g), injectivity of the comparison map from §§7.2–7.3 | arbitrary `V`, no continuity | §7.2: shortest-relation argument for every linear action; §7.3 repeats it for `α_cris` | supplier states it at the generality used | none |
| 3.5, regularity of `B_cris` from §§7.1–7.2 | `Frac(B)^{G_K}` | §7.1: `B_cris^{G_K} = K_0`; §7.2: `Frac(B)^{G_K} = B^{G_K}` | resolves | none |
| 7.1 (c), `A_cris → A_max`, `γ_n(ξ) ↦ (p^n/n!)(ξ/p)^n` | `n = 2`, `p = 2`; general `n` | `4/2 = 2`; `v_p(p^n/n!) ≥ n − (n−1)/(p−1) ≥ 1`; `(p^n/n!)(ξ/p)^n = ξ^n/n!` | same formula in §5.2 | C03 |
| 7.1 (f), `B_max^{G_K} = K_0` through `B_cris^{G_K} = K_0` | `φ(B_max) ⊆ B_cris`, `φ` injective | §7.1 fixed field `K_0`; §5.2 inclusion; §5.3 injectivity, not surjectivity | inputs present where cited | C03 |
| 7.2 (b), `B_max` criterion; Caruso, Theorem 4.3.6, `μ = 1` | `μ = 1`; `V` finite-dimensional | Caruso2019 line 2663: crystalline iff `B_μ`-admissible for `μ ≥ 1`; line 2679: `μ = max` is `μ = 1`; following paragraph: `dim_{K_0} D_μ(V) = dim V` | source supports (b) and the bijection of (a) | none |
| 7.2 proof route, `dim_{K_0} D_cris(V) ≤ dim V` | `V` continuous, finite-dimensional (Layer 7 convention) | §7.2 states the bound for finite-dimensional continuous `V` | hypotheses match | C03 |
| 7.4, `ker N = B_cris` on `B_st` | `N = e·N_p` | §5.5: `ker N_p = B_cris`; `e ≠ 0`, same kernel | holds; section is §5.5 | C03 |

- Source locators checked against the text: 1 (Caruso2019, Theorem 4.3.6 and the paragraph after it, the one external locator in a sampled section the change touches); the other sampled sections the change touches (1.3, 1.4, 1.5, 3.1, 3.2) cite only [ShortProof] and PadicPeriodRings.
- Cross-roadmap citations resolved at this head: all 58 citations of PadicPeriodRings in the README and the 4 in `Suggested.lean`, against its 42 sections; PadicHodgeTheory §§0.3, 0.5, 3.1, 3.3, 3.5, 5.3 keep their numbers and titles (its README changed in this pull request, no heading did).
- Library declarations opened: none of `AMax`, `BMaxPlus` at the pinned Tau Ceti (`2fd255d`); `TauCeti/RingTheory/Perfectoid/AMax.lean` read on Tau Ceti's main branch (`AMaxPre (ε : S)`, `AMaxPre.adjoinRootEquiv`); `tateSen_H0`, `tateSen_H1` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Record: 7 layers at the merge base, 7 at the head, no heading removed, retitled or added; `Suggested.lean` changed in its module docstring only and declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` ends with no error and no warning; the worker's automatic checks all passed.
- The pull request's text, read against this folder: it says consumer citations were updated and that `Suggested.lean` edits are documentation only, which the head confirms; it states the order with the other open pull request that changes this folder (land this one first, rebase the ShortGRH revision onto it).
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings; `A_max`, `B_max⁺`, `B_max`, `D_cris` and the crystalline predicate are owned by PadicPeriodRings §§5.2, 6.1, 7.3 and consumed here; the `B_max`-admissibility predicates, `β_{s,m}`, charts and value-field modules are owned here and consumed by SelmerBoundsForAnticyclotomicTwists; nothing has two owners.

Source independence: changed passages only; 2 passages of new prose (the bullet of 1.3 and the `B_max` clause before it) compared with 1 source (Caruso2019), none shared, the other 50 changed lines being section numbers; largest share [ShortProof], 41 of about 50 source locators, whose text is not in the sources cache; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Fontaine's crystalline representations and period rings (Fontaine 1994), Colmez's `B_max` (Colmez 1998), the comparison of `B_max`- and `B_cris`-admissibility (Caruso 2019, Theorem 4.3.6), the Bloch–Kato condition `H¹_f` (Bloch–Kato 1990) and the Breuil–Kisin embedding (Kisin 2006); from the README's summary and references and from Caruso2019.

## Not verifiable

- The [ShortProof] file and declaration names under 1.3, 1.4, 1.5, 3.1 and 3.2: the repository's text is not among the sources held for this roadmap; the change does not touch these lines.
- The author-posted copies PadicPeriodRings §5.2 cites for `B_max` (Colmez): not opened; this review checked that the supplier states what is cited, not the supplier's own sources.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's main source, [ShortProof], is a public Lean repository (`grh` in `lsernau/grh-lean`, pinned by commit in References), not a refereed publication; 41 of about 50 source locators point into it.
- **Licence.** The licence of that repository was not read in this review; the README cites its file and declaration names.
- **Not tested.** The text of [ShortProof] is not in the sources cache, so wording and arrangement were not compared with it; the changed passages cite PadicPeriodRings only.
