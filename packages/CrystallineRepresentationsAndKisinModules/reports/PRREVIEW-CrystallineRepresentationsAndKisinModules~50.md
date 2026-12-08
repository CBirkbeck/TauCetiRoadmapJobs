# Review of CrystallineRepresentationsAndKisinModules (pull request #4656 at cfef960)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `97abea8`. The three small corrections and the format note of the previous review are repaired: the four pointers into PadicPeriodRings now land on the sections that state the facts, the lift of `ℚ̄_p` to `B_dR⁺` has one owner (PadicPeriodRings §3.1, which at this head states the lift with its uniqueness and equivariance), and the library names of 1.3 are given as requirements of PadicPeriodRings §5.2, with the existing presentations named at their Tau Ceti revision. Accepted: no finding; one small correction (the `*Needs:*` line of 3.1 was narrowed past the section that supplies `B_cris`) and one format note, neither blocking. Three facts about the main source remain for the human reviewers.

## C01 — The `*Needs:*` line of 3.1 no longer lists the section that supplies `B_cris`

The change narrows the line from "PadicPeriodRings §§5.1–5.3, 6.1, 7.2–7.3" to "PadicPeriodRings §5.2, 6.1, 7.2–7.3" (README line 868). But the definitions of 3.1 use `B_cris` itself, not only `B_max`: the canonical crystalline predicate is stated with `B_cris ⊗_{K_0} (B_cris ⊗ V)^{G_K}` (line 744), and the Bloch–Kato condition is the kernel of `H¹(K, V) → H¹(K, B_cris ⊗_{ℚ_p} V)`, "`B_cris ⊗_{ℚ_p} V` carrying the period topology of PadicPeriodRings §§3.1–3.3, 5.1–5.3, 6.1–6.3" (lines 783–784). At this head `B_cris`, its Frobenius and its topology are PadicPeriodRings §5.1; §5.2 is the maximal rings and the comparison maps. So the dependency line now omits a section the text of 3.1 cites two pages earlier. Nothing becomes unowned (§5.2 itself needs §5.1), and no statement changes.

Write "PadicPeriodRings §§5.1–5.2, 6.1, 7.2–7.3", or list what line 784 cites.

## N01 — Three `*Needs:*` lines still pair "5.1–5.3" with the title of the former section

In the `*Needs:*` lines of 1.3 and 7.1 (lines 300, 2398), "5.1–5.3 (period carriers and their structure maps)" keeps the heading of the section of the old division; the range is correct and contains the facts used. The same line of 3.1 writes "§5.2, 6.1, 7.2–7.3" with a single "§" for a list.

## Previous findings

The previous report had no finding (no R-numbered remark). Its small corrections and format note:

- C01 — repaired: 1.6 now reads "of §1.6 only the bound for the normalised traces"; 3.1 "(§6.1 there)"; 4.1 (e) "(PadicPeriodRings §3.2)" and "(PadicPeriodRings §§6.1, 6.3)". Each section states the fact cited.
- C02 — repaired: 1.5, 7.1 (b), its proof route and the list of results from other roadmaps all cite PadicPeriodRings §3.1, which now states "the unique `K₀`-algebra lift `K̄→B_dR^+`", `G_K`-equivariant; the `*Needs:*` line of 7.1 lists §§3.1–3.3.
- C03 — repaired: 1.3 reads "PadicPeriodRings §5.2 requires the public carriers … to be defined from `ker θ`"; the library list names `AMaxPre`, `AMax`, `BMaxPlus`, `AMaxPre.adjoinRootEquiv` at revision `f98bd9c` as presentations taking `ε`.
- N01 — partly repaired: the citations for single facts now give §5.2 or §5.3; the `*Needs:*` line of 2.5 has titles of the new sections; two lines keep the old title (N01 above). The narrowing went one step too far in 3.1 (C01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 (b), 7.1 (b): the embedding of `ℚ̄_p` is the lift of PadicPeriodRings §3.1 "by its uniqueness" | `α = √p`, `p` odd and `p = 2`; general separable `α` | roots of `X² − p` in `B_dR⁺` are `±a`; `θ(a) = √p ≠ −√p` in `ℂ_p`, also for `p = 2` (characteristic 0); `f'(α) ≠ 0`, so Hensel gives one lift | two `ℚ_p`-algebra sections of `θ` on `ℚ̄_p` agree; §3.1 states the unique `K₀`-algebra lift, `K₀ = ℚ_p` | none |
| 1.4 (f): `ι : A_cris → A_max`, `φ(A_max) ⊆ ι(A_cris)`, cited at §5.2 | `γ_n(ξ)` for `n = p`; `φ(ξ/p)` with `φ(ξ) = ξ^p + pc`; `p = 2` | `p^p/p!` has valuation `p − 1 ≥ 1`; `φ(ξ)/p = (p−1)!·γ_p(ξ) + c ∈ A_cris`; `p = 2`: `γ_2(ξ) + c` | §5.2 states the formula `γ_n(ξ) ↦ (p^n/n!)(ξ/p)^n` and both inclusions | none |
| 1.4 (g): `B_max^{φ=1} ⊆ ι(B_cris)`, cited at §5.2 | `x = φ(x)` | `x ∈ φ(B_max) ⊆ B_cris` by §5.2; no use of §5.1 or §5.3 in this step | the single section suffices | none |
| 7.1 (e): Frobenius injective on `B_max`, cited at §5.3 | `x = [p^♭]/p`; `p = 2` | `φ(x) = [p^♭]^p/p = p^{p−1}x^p`; for `p = 2`, `2x² ≠ 0` in the `p`-torsion-free `A_max` | §5.3 proves injectivity for all `p`; §5.2 also lists it | none |
| 1.6 (a): only the bound for normalised traces, now at §1.6 | section titles at the head | §1.6 "Normalized cyclotomic traces and almost trace surjectivity" has `R_n` bounded uniformly in `n`; §1.3 is reciprocity and upper breaks | pointer lands on the fact | none |
| 3.1: the predicate for a group over `G_p`, now "(§6.1 there)" | `Γ → G_K` surjective, `K = K_Γ` | §6.1: pulled-back action on the period ring, `Γ`-invariants, scalar fields `K₀` and `K` unchanged | pointer lands on the fact | none |
| 3.1 `*Needs:*`: PadicPeriodRings §5.2 in place of §§5.1–5.3 | the objects of 3.1's definitions | predicate uses `B_cris` (§5.1); `H¹_f` uses the topology of `B_cris ⊗ V` (§§5.1, 6.1, 6.3); §5.2 is `A_max`, `B_max` | §5.1 used and not listed | C01 |
| 4.1 (e): topology of `B_dR` at §3.2, of `B_dR ⊗ V` at §§6.1, 6.3 | Hausdorff, additive `ℚ_p`-module, joint continuity; no global `ContinuousMul` | §3.2: both rings Hausdorff topological additive `ℚ_p`-modules with jointly continuous action; §6.1 finite-product topology; §6.3 joint continuity on `B ⊗ V`; route uses only the additive structure | holds | none |
| 1.3 and the library list: `AMaxPre`, `AMax`, `BMaxPlus`, `AMaxPre.adjoinRootEquiv` "take `ε`" at `f98bd9c` | the file at that revision; the pin | `abbrev AMaxPre (ε : S)`, `abbrev AMax (ε : S)`, `abbrev BMaxPlus (ε : S)`, `def adjoinRootEquiv (ε : S)`; none of them at pin `2fd255d` | sentence true as written | none |

The rows of the previous review for untouched statements stand as in that review, of `97abea8`.

- Source locators checked against the text: 0 new; the changed lines cite PadicPeriodRings and one Tau Ceti revision only, and no sampled section's external locator is touched (Caruso2019, Theorem 4.3.6, in 3.5 stands as checked at `97abea8`). The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: all 22 changed citations of PadicPeriodRings, against its §§1.6, 3.1, 3.2, 5.2, 5.3, 6.1, 6.3 read in full; PadicHodgeTheory §0.3 (now "Use the unique `K₀`-algebra lift … supplied by PadicPeriodRings §3.1", so supplier and consumer agree on the owner).
- Library declarations opened: `TauCeti/RingTheory/Perfectoid/AMax.lean` at Tau Ceti `f98bd9c` (`AMaxPre`, `AMaxPre.adjoinRootEquiv`, `AMax`, `BMaxPlus`); the pinned Tau Ceti `2fd255d` has no `AMaxPre`.
- Record: no heading, layer or item removed or retitled since the merge base (7 layers on both sides); the change since `97abea8` touches the README only; `Suggested.lean` declares nothing (single `import Mathlib`, no `set_option`), so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 47 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no error and no warning; the automatic checks all passed; the pull request changes nothing outside its roadmap folders.
- The pull request's text against this head: "The full algebraic-closure lift `K̄→B_dR⁺` … is supplied in §3.1; PadicHodgeTheory retains the full logarithm" and "its period presentations consume the generator-independent carriers" are what the head shows; the correspondence table matches the citations of this folder; no sentence contradicted.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings; `A_max`, `B_max⁺`, `B_max`, `A_cris`, `B_cris`, the lift `K̄ → B_dR⁺` and the crystalline predicate are owned by PadicPeriodRings §§3.1, 5.1–5.3, 6.1, 7.3 and consumed here; the `B_max`-admissibility predicates, `H¹_f(Γ, T)`, charts, `M(L)` and `N(L)` are owned here; nothing has two owners.

Source independence: changed passages only; 2 passages of new prose (the sentence of 1.3 on the public carriers and the new bullet of the library list) compared with 1 source (Caruso2019), none shared, the other changed lines being section numbers; largest share [ShortProof], about 41 of 50 source locators, whose text is not in the sources cache; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Fontaine's crystalline representations and period rings (Fontaine 1994), Colmez's `B_max` (Colmez 1998), the comparison of `B_max`- and `B_cris`-admissibility (Caruso 2019, Theorem 4.3.6), the Bloch–Kato condition `H¹_f` (Bloch–Kato 1990) and the Breuil–Kisin embedding (Kisin 2006); from the README's summary and references and from Caruso2019.

## Not verifiable

- The [ShortProof] file and declaration names under the changed sections: the repository's text is not among the sources held for this roadmap; the change does not touch these lines.
- The sources PadicPeriodRings §§3.1, 5.2–5.3 cites (Fontaine, Colmez, Brinon): not opened; this review checked that the supplier states what is cited.
- Whether Tau Ceti's main branch today still has `AMaxPre (ε)` in this form: only the pin and revision `f98bd9c`, which the README names, were read.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The new PadicPeriodRings numbers were taken as they stand; this review checked that each changed citation lands on the section stating what is cited (all do) and that nothing of this folder's record is lost.
- **Scope.** The README's main source, [ShortProof], is a public Lean repository pinned by commit in References, not a refereed publication; about 41 of 50 source locators point into it.
- **Licence.** The licence of that repository was not read in this review; the README cites its file and declaration names.
- **Not tested.** The text of [ShortProof] is not in the sources cache, so wording and arrangement were not compared with it; the changed passages cite PadicPeriodRings only.
