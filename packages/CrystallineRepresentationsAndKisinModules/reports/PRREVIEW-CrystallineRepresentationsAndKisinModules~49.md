# Review of CrystallineRepresentationsAndKisinModules (pull request #4656 at 97abea8)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 189 changed lines since `0898baf`. The change replaces the old PadicPeriodRings section numbers by the new ones, rewrites one bullet of 1.3 on the generator-independent `A_max`, `B_max⁺`, `B_max`, and moves the lift of `ℚ̄_p` to `B_dR⁺` from PadicHodgeTheory §0.3 to PadicPeriodRings §3.1 in two bookkeeping lines; every PadicPeriodRings citation of the README and of `Suggested.lean` was resolved against that roadmap at this head, and no stated result changes. Accepted: no finding; three small corrections (four pointers that do not land on the section holding the fact, the owner of the lift of `ℚ̄_p` given two ways, library names that are not at the pin) and one format note, none blocking. Three facts about the main source are left for the human reviewers.

## C01 — Four pointers into PadicPeriodRings do not land on the section that states the fact

A reader who follows them finds other mathematics. Two were left in the old numbering, and two were renumbered to the wrong section:

- in 1.6, after (c) (README line 490), "and of §1.3 only the bound for the normalised traces": at this head §1.3 is "Reciprocity and upper-break spacing"; Tate's normalised traces `R_n` and their uniform bound are §1.6, as the `*Needs:*` line two lines below already says;
- in 3.1, in the bullet on the canonical crystalline predicate (line 746), "with the pulled-back action on `B_cris` (§4.2 there)": §4.2 is now "The universal property and independence of presentation" of the divided-power envelope; the construction for a group mapping onto `G_K`, with the pulled-back action and `Γ`-invariants, is in §6.1 (and §7.3 applies the predicate to it);
- in the proof route of 4.1 (e) (line 1409), "`B_dR` is a Hausdorff topological additive `ℚ_p`-module on which `G_K` acts jointly continuously (PadicPeriodRings §§5.1–5.3)": §§5.1–5.3 are the crystalline and maximal rings; the topology of `B_dR`, that it is a Hausdorff additive `ℚ_p`-module, and the jointly continuous action are §3.2;
- two lines later (line 1411), the jointly continuous action of `G_K` on `B_dR ⊗_{ℚ_p} V` is cited to §6.1, which gives the finite-product topology; the joint continuity is §6.3.

Write "§1.6" at line 490, "(§6.1 there)" at line 746, "(PadicPeriodRings §3.2)" at line 1409 and "(PadicPeriodRings §§6.1, 6.3)" at line 1411. The `*Needs:*` line of 4.1 already lists §§3.2, 6.1 and 6.3, so no dependency changes.

## C02 — The lift of `ℚ̄_p` to `B_dR⁺` has two owners in the text, and 7.1 no longer lists the one its statement names

Statement 7.1 (b) ends "the embedding of `ℚ̄_p` of 1.5 (b) is the lift of `ℚ̄_p` of PadicHodgeTheory §0.3" (line 2375), its proof route uses "the uniqueness of that lift" (line 2363), and 1.5 says the same (line 434). The change removes PadicHodgeTheory §0.3 from the `*Needs:*` line of 7.1 and rewrites the list of results taken from other roadmaps to say "the lift of `ℚ̄_p` to `B_dR⁺`: PadicPeriodRings §3.1 (used in 7.1). PadicHodgeTheory §0.3 supplies the full logarithm" (lines 2653–2654). So an implementer of 7.1 (b) is sent by the statement to a section its `*Needs:*` line does not list, and by the list to a section that does not state the lift.

At this head PadicHodgeTheory §0.3 still has it: "Construct the unique `K₀`-algebra lift `K̄→B_dR⁺` of `K̄⊂C` by Hensel lifting", `G_K`-equivariant. PadicPeriodRings §3.1 constructs, for one `K` at a time, the constant embedding `K → B_dR⁺` lifting `K → C_K`, with its uniqueness; the phrase "algebraic-closure embedding" there is the map `K̄ → ℂ_p` used to compare `C_K` with `ℂ_p`, not a lift into `B_dR⁺`. The lift of `ℚ̄_p` follows from §3.1 by taking the union over finite `L/ℚ_p`, but §3.1 does not state it.

The smallest change: put PadicHodgeTheory §0.3 back in the `*Needs:*` line of 7.1, and in the list write "the lift of `ℚ̄_p` to `B_dR⁺`: PadicHodgeTheory §0.3, which extends the embeddings `K → B_dR⁺` of PadicPeriodRings §3.1 (used in 7.1)". Alternatively, cite §3.1 in 7.1 (b), its proof route and 1.5 and say there that the lift is the union of §3.1's embeddings over the finite extensions; either way one owner is named throughout.

## C03 — `TauCeti.Perfectoid.AMax`, `BMaxPlus` and `BMax` are stated as existing generator-free definitions; the library has none

The new sentences of 1.3 (lines 249–251), "The public carriers are `TauCeti.Perfectoid.AMax`, `BMaxPlus` and `BMax`, defined from `ker θ` and the full cyclotomic period line. Their definitions choose neither a generator of `ker θ` nor a Tate basis", read as a fact about the library. At the pinned Tau Ceti (`2fd255d`) no declaration `AMax`, `BMaxPlus` or `BMax` exists. At the later Tau Ceti revision that PadicPeriodRings §5.2 links (`f98bd9c`), `TauCeti/RingTheory/Perfectoid/AMax.lean` has `AMaxPre (ε : S)`, `AMax (ε : S)` and `BMaxPlus (ε : S)`: they take the element `ε` and are the presentation at `ξ = xi p ε`. The generator-free carriers under these names are what PadicPeriodRings §5.2 requires the library to provide, and §5.2 says so itself ("not assertions that those declarations exist at the pin").

Say that: "PadicPeriodRings §5.2 requires the public carriers `TauCeti.Perfectoid.AMax`, `BMaxPlus` and `BMax` to be defined from `ker θ` and the full cyclotomic period line, choosing neither a generator nor a Tate basis". The list "On Tau Ceti's main branch, later than the revision pinned here" under "What the library already provides" is the place to add that the existing `AMaxPre`, `AMax`, `BMaxPlus` and `AMaxPre.adjoinRootEquiv` there are the presentations at `ξ = xi p ε` that 1.3 asks for.

## N01 — The `*Needs:*` line of 2.5 pairs the new numbers with the titles of the former sections

Lines 727–728 read "§§5.1–5.3 (Period carriers and their structure maps), §§7.1–7.2 (Fixed fields, regularity and the fundamental period identity)"; at this head those sections are "Crystalline carriers, Frobenius and de Rham embeddings", "Maximal period rings and comparison maps", "Injectivity of Frobenius on maximal periods", "Fixed fields and constant embeddings" and "Regularity, injective comparison maps and dimension bounds". Several citations still give "§§5.1–5.3" where §5.2 or §5.3 alone holds the fact (lines 325, 326, 354, 380, 395, 703, 2370, 2377, 2388); the ranges contain the right section.

## Previous findings

- The previous review had no finding. Of its remarks: the pointer "§1.4 computes `H⁰` and `H¹`" is gone (repaired), "(§4.2 there)" in 3.1 remains (not repaired: C01); the library names of 1.3 were reworded and still read as existing declarations (not repaired: C03); the citation ranges were narrowed in most places (§5.2, §5.3, §7.3, §7.4 now cited singly; partly repaired, the rest in N01); the old headings in the `*Needs:*` lines of 7.1, 7.2 and 7.4 were replaced (repaired), those of 2.5 remain (N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3, generator-independent `A_max` against the presentation at `ξ` | `I = (ξ)`, `x = aξ`; `p = 2` | `x/p = a·(ξ/p)`, so `A[I/p] = A[ξ/p]`; `pX − ξ` vanishes at `X = ξ/p` for every `p` | agrees with PadicPeriodRings §5.2; library names not at the pin | C03 |
| 1.3, `B_max ≃ B_max⁺[1/log[ε]]` as a presentation | nonzero element of the line `ℚ_p·t`; basis `ε^a`, `a ∈ ℤ_p^×` | each is `a·t`, `a ∈ ℚ_p^×` a unit of the `ℚ_p`-algebra `B_max⁺`; `t ↦ a·t`; same localisation | agrees with §5.2 | none |
| 1.3, `ι : A_cris → A_max`, `γ_n(ξ) ↦ (p^n/n!)(ξ/p)^n` (cited at §5.2) | `n = 2`, `p = 2`; general `n` | `(4/2)(ξ/2)² = ξ²/2 = γ_2(ξ)`; `v_p(n!) ≤ n − 1`, so `p^n/n! ∈ pℤ_p` | same formula in §5.2 | none |
| 1.3, `μ^{p−1} ∈ p²A_max` (context of the changed bullet) | `μ^{p−1} = ξ^p b + pa`, `a = ξa'`; `p = 2` | `ξ^p = p^p(ξ/p)^p`; `pa = p²(ξ/p)a'`; both in `p²A_max`, also for `p = 2` | consistent | none |
| 1.4 (g), `B_max^{G_K} = K_0` from §§7.1–7.2, §§5.1–5.3 | `x` fixed by `G_K` | `φ(x) ∈ B_cris^{G_K} = K_0` (§7.1, §5.2); `σ` bijective on `K_0`, `φ` injective (§5.3): `x ∈ K_0` | inputs are where cited | N01 |
| 1.5 (c), 7.1 (g), sequence `0 → ℚ_p → B_cris^{φ=1} → B_dR/B_dR⁺ → 0` at §7.4 | `Fil⁰` against `B_dR⁺`; the kernel | §7.4 states it with `Fil⁰ B_dR = B_dR⁺`; its Check: kernel `ℚ_p`, not `K_0` | same sequence | none |
| 1.6 (a), Tate's vanishing at §1.9, trace bound at §1.6 | `i = 0`, `i ≠ 0` | §1.9: `H⁰(G_K, C_K(i))` is `K` for `i = 0`, `0` otherwise; 1.6 (a) uses `u ≠ v` only; "§1.3" is reciprocity | holds; one stale pointer | C01 |
| 3.1, crystalline predicate imported from §7.3 | `V = 0`; `V = ℚ_p`; `V = ℚ_p(1)`; a group over `G_p` | zero map of zero modules; `B_cris ⊗_{K_0} K_0 → B_cris`; `t⁻¹ ⊗ e` spans; `K = K_Γ` in §6.1 | §7.3 defines exactly this; "§4.2 there" stale | C01 |
| 3.1 (a), 7.2 (g), injectivity of the comparison map at §7.2 | arbitrary `V`, no continuity | §7.2: shortest relation over `Frac(B)`, every linear action | supplier states it at the generality used | none |
| 3.5 (c), (d), 7.2 (a), (b); Caruso, Theorem 4.3.6, `μ = 1` | `μ = 1`; `V` finite-dimensional | Caruso2019 line 2663: crystalline iff `B_μ`-admissible, `μ ≥ 1`; line 2679: `max` is `μ = 1`; line 2693: `D_μ → D_max` bijective | source supports the statement | none |
| 3.5 proof route, `dim_{K_0} D_max ≤ dim_{K_0} D_cris ≤ dim V` at §7.2 | `V` continuous, finite-dimensional | §7.2 states dimension bounds on that domain | hypotheses match | none |
| 3.5 (h), `ker N = B_cris` on `B_st` at §5.5, `D_cris = D_st^{N=0}` at §6.2 | `N = e·N_p`, `e ≠ 0` | §5.5: `ker N_p = B_cris`; §6.2: `D_cris(V) = D_st(V)^{N_p=0}`, same for `eN_p` | holds | none |
| 4.1 (e), topology of `B_dR` and of `B_dR ⊗ V` | Hausdorff, additive `ℚ_p`-module, joint continuity | §3.2 states all three for `B_dR`; §6.1 the finite-product topology; §6.3 joint continuity | holds; cited to §§5.1–5.3 and §6.1 | C01 |
| 7.1 (b), lift of `ℚ̄_p` to `B_dR⁺` | PadicHodgeTheory §0.3; PadicPeriodRings §3.1 | §0.3: unique `K₀`-algebra lift of `K̄`, equivariant; §3.1: `K → B_dR⁺` for one `K`, unique | statement true; owner given two ways | C02 |

- Source locators checked against the text: 1 (Caruso2019, Theorem 4.3.6 and the paragraph after it, lines 2663–2698), the one external locator in the sampled sections the change touches (1.4, 3.2, 3.5, 7.1); the other changed passages cite [ShortProof] and PadicPeriodRings only. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: every citation of PadicPeriodRings in the README (96 lines) and in `Suggested.lean` (5 lines), against §§1.1, 1.2, 1.6, 1.9, 3.1–3.3, 4.3, 5.1–5.3, 5.5, 6.1–6.3, 7.1–7.4; PadicHodgeTheory §0.3 read in full.
- Library declarations opened: none of `AMax`, `BMaxPlus`, `BMax` anywhere in the pinned Tau Ceti (`2fd255d`); `TauCeti/RingTheory/Perfectoid/AMax.lean` at Tau Ceti `f98bd9c` (`AMaxPre (ε : S)`, `AMax (ε : S)`, `BMaxPlus (ε : S)`, `AMaxPre.adjoinRootEquiv`); `tateSen_H0`, `tateSen_H1` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Record: 7 layers at the merge base and 7 at the head, no heading removed, retitled or added, no item removed; `Suggested.lean` changes its module docstring only and declares nothing (single `import Mathlib`, no `set_option`), so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 47 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no error and no warning; the worker's automatic checks all passed; the pull request changes nothing outside its 45 roadmap folders.
- The pull request's text against this folder: it says ShortGRH's citations are migrated by subject and that its period presentations consume the generator-independent carriers, which the head does; its correspondence table gives old §1.3 → §1.6, §1.4 → §1.9, §1.5 → §§3.1–3.3, §4.2 → §§6.1–6.3, §4.3 → §§7.1–7.4, the mapping the README follows except at the four places of C01.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings; `A_max`, `B_max⁺`, `B_max`, `A_cris`, `D_cris` and the crystalline predicate are owned by PadicPeriodRings §§4.3, 5.1–5.3, 6.1, 7.3 and consumed here and by BreuilKisinModules; the `B_max`-admissibility predicates, `H¹_f(Γ, T)`, charts, `M(L)` and `N(L)` are owned here and consumed by the other two; nothing has two owners.

Source independence: changed passages only; 2 passages of new prose (the bullet of 1.3 and the two rewritten lines of the list of results from other roadmaps) compared with 1 source (Caruso2019), none shared, the other changed lines being section numbers; largest share [ShortProof], about 41 of 50 source locators, whose text is not in the sources cache; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Fontaine's crystalline representations and period rings (Fontaine 1994), Colmez's `B_max` (Colmez 1998), the comparison of `B_max`- and `B_cris`-admissibility (Caruso 2019, Theorem 4.3.6), the Bloch–Kato condition `H¹_f` (Bloch–Kato 1990) and the Breuil–Kisin embedding (Kisin 2006); from the README's summary and references and from Caruso2019.

## Not verifiable

- The [ShortProof] file and declaration names under 1.3, 1.4, 1.5, 1.6, 2.5, 3.1, 3.2, 3.5 and 7.1: the repository's text is not among the sources held for this roadmap; the change does not touch these lines.
- The sources PadicPeriodRings §§5.2–5.3 cites for `B_max` (Colmez, Brinon): not opened; this review checked that the supplier states what is cited, not the supplier's own sources.
- Whether Tau Ceti's main branch today has a declaration `BMax`: only the pin and revision `f98bd9c` were read.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The new PadicPeriodRings numbers were taken as they stand; this review checked only that each citation lands on the section stating what is cited (four do not: C01) and that nothing of this folder's record is lost.
- **Scope.** The README's main source, [ShortProof], is a public Lean repository pinned by commit in References, not a refereed publication; about 41 of 50 source locators point into it.
- **Licence.** The licence of that repository was not read in this review; the README cites its file and declaration names.
- **Not tested.** The text of [ShortProof] is not in the sources cache, so wording and arrangement were not compared with it; the changed passages cite PadicPeriodRings only.
