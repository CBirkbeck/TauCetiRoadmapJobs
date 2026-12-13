# Review of RefinedTraceMethods (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. Checked: the four changed lines and the passages around them (§2.1, the relative THH unit of §2.6, §2.11, the EnhancedDerivedSheaves supplier contract), the supplier sections they now cite, the dependency check and the elaboration of `Suggested.lean`. Accepted with no finding. This pull request divides EnhancedDerivedSheaves Layer E5:spectra-comparison into two sections, and each changed line now cites the one its passage uses: §E5:spectra-comparison.1 (the symmetric monoidal equivalence `Mod_{HR}(Sp) ≃ D(R)` for commutative R) in the relative THH route and the contract, and §E5:spectra-comparison.2 (the equivalence of symmetric spectra with `Sp`) in §2.1 and §2.11. At this head each section states what its citing passage uses, under hypotheses that cover that use. The previous review had no finding to repair. There is one small correction (about untouched text) and one format note; nothing new is left for a human to decide.

## C01 — Untouched text: README, citations of AInfCohomology §AI.7.2 (lines 539 to 4146): four Lean names are attributed to AInfCohomology, which declares none of them

`AInf.Trace.tate`, `AInf.Trace.tateFinite`, `AInf.Trace.tateOrbit` and `AInf.Trace.completedTateComparison` appear at README lines 539, 821, 825, 1193, 1197, 1258, 1380, 1418, 2102, 2331 and 4146. A reader who searches for them to find the supplier's statement finds nothing. AInfCohomology's README and `Suggested.lean` at this head contain no `AInf.Trace` name, and neither does the pinned Tau Ceti or Mathlib. §AI.7.2 does state the objects, in its unit *Circle actions, homotopy fixed points and Tate constructions* (AInfCohomology README line 3529).

A separate pull request could cite that unit by its title, as line 4146 already does, or write the names in prose as proposed names. The change under review does not touch these lines.

## N01 — The *Needs:* lines next to three of the re-pointed citations still cite the whole layer E5:spectra-comparison

The prose of §2.1 (line 444), the relative THH unit of §2.6 (line 666) and §2.11 (line 885) now cite §E5:spectra-comparison.2, .1 and .2. Their *Needs:* lines (468, 684 and 903) still cite the layer. That is not wrong, because the layer covers both sections. But it makes the relative THH unit wait on the concrete-tower comparisons of .2, which need EnhancedDerivedSheaves E4.2. If you want the finer dependencies, those three lines could name .2, .1 and .2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| EnhancedDerivedSheaves §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)` (cited by changed lines 666, 4137) | R=ℤ, M=N=ℤ/p; R=0; control: modules over 𝕊 | `Hℤ/p ∧_{Hℤ} Hℤ/p`: π₀=π₁=ℤ/p; `ℤ/p ⊗ᴸ ℤ/p`: H⁰=H⁻¹=ℤ/p. R=0: both zero. Control: π₁𝕊=ℤ/2, but `H⁻¹RHom_ℤ(ℤ,ℤ)=0`. | Pass; HR-modules, not spectra, are needed. |
| Same, unit and relative tensor (contract, line 4137) | R=𝔽₂; control: smash over 𝕊 | `H𝔽₂ ∧_{H𝔽₂} H𝔽₂ = H𝔽₂` and `𝔽₂ ⊗ᴸ 𝔽₂ = 𝔽₂`. Over 𝕊, π₁(H𝔽₂∧H𝔽₂)=𝔽₂ (ξ₁): not the relative tensor. | Pass. |
| Same, commutativity of R | R noncommutative (matrices over a field) | Only the underlying equivalence holds (HA Remark 7.1.1.16, p. 1206); symmetric monoidal needs R commutative (HA 7.1.2.13, p. 1212). §2.6 and the contract assume commutative R. | Pass; hypotheses cover both uses. |
| §E5:spectra-comparison.2, `DK(SpΣ,W_st) ≃ Sp` (cited by changed lines 444, 885) | sphere; control: naive π_* on symmetric F₁S¹ | 𝕊: π₀=ℤ, π₁=ℤ/2 on both sides. F₁S¹: level n is ∨ⁿSⁿ, so naive π₀=⊕_ℕℤ while true π₀=ℤ. | Pass; the localization must be at W_st, as stated. |
| §2.11 route: orthogonal → topological symmetric → GeneralizedCohomology G2 → `Sp` (changed line 885) | orthogonal F₁S¹; GeneralizedCohomology G2.5 | Level n is `O(n)₊∧_{O(n−1)}Sⁿ ≅ Sⁿ∨S^{2n−1}`, so naive π₀=ℤ, which is the true π₀ (semistable). G2.5 supplies topological symmetric spectra and the realization ⊣ Sing Quillen equivalence. | Pass; no step is missing. |
| §2.6, THH(HA/HR) ≃ HH(A/R) through .1 (changed line 666) | R=ℤ: A=ℤ[x], A=𝔽_p, A=ℤ | ℤ[x]: π₀=ℤ[x], π₁=ℤ[x]dx, π_{≥2}=0, while absolute THH(ℤ[x]) has π₃⊇ℤ/2. 𝔽_p: Γ_{𝔽_p}[x] with x^p=0, versus 𝔽_p[σ] with σ^p≠0. A=ℤ gives ℤ. | Pass; agrees with the Checks of §2.6. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 Spectra with an action of a group (line 444) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (README 1926, added by this pull request) | yes | Symmetric monoidal `DK(SpΣ,W_st) ≃ Sp`, sphere unit, shifts, mapping spectra. |
| §2.1 Spectra with an action of a group (line 444, *Needs:* 468) | GeneralizedCohomology G2–G3 (G2.2–G2.4) | yes (GC 418, 478, 517, 550; G3 at 1938) | yes | Symmetric sphere modules, stable model structure, closed symmetric monoidal derived smash with sphere unit (G2.4). |
| §2.1 Spectra with an action of a group (line 444, *Needs:* 468) | StableHomotopyKTheory Layer 5 | yes (SHKT 1851) | yes | Comparisons for the supplied symmetric spectra: shifts, stable equivalences, derived smash (§§5.1–5.12). |
| §2.1 Homotopy orbits and homotopy fixed points (*Needs:* 495) | GeneralizedCohomology G2.7 (Eilenberg–Mac Lane spectrum) | yes (GC 795) | yes | HA for every abelian group A (reduced free A-modules on spheres), with stable π equal to A in degree 0: the HM of `π_{−i}(HM^{hG})=H^i(G,M)`. |
| §2.1 Homotopy orbits and homotopy fixed points (*Needs:* 495) | StableHomotopyKTheory §5.14 (Layer 5, Eilenberg–Mac Lane spectrum) | yes (SHKT 2055) | yes | HR for every unital ring, HM for a module M; covers the abelian-group coefficients of the dictionary. |
| §2.1 Spectra with an action of a group (line 444) | EnhancedDerivedSheaves §E5:presentability.3 | yes (EDS 1699) | yes | Finite-group action framework. Unchanged citation in the changed line. |
| §2.1 Spectra with an action of a group; Homotopy orbits and homotopy fixed points (lines 444, 470) | BordismFormalGroups §F6.5 | yes (BFG 3216) | yes | Borel BG-diagram category, homotopy orbits/fixed points, norm and Tate cofibre for finite G. Unchanged citation in the changed line. |
| §2.6 THH relative to an `E_∞-ring` (line 666) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes (README 1910, added by this pull request) | yes | For commutative R; the unit statement is used for k=HR with R commutative. |
| §2.6 Topological Hochschild homology of an `E_1-ring` (line 606) | AInfCohomology §AI.7.2, *Topological Hochschild homology as a cyclotomic spectrum* | yes (AInf 3573, at this head) | yes | THH of a connective E∞-ring with its E∞ structure and T-action; §2.6 extends to E₁-rings and agrees on that class. |
| §2.6 Topological Hochschild homology of an `E_1-ring` (*Needs:* 633) | KTheoryFiniteLocalFields §4.0, *Cyclic homology foundations* | yes (KTFLF 626) | yes | Ordinary cyclic structure on Hochschild chains over a named base, kept apart over ℤ and over a field: the Checks `π₀THH(R)=HH₀(R/ℤ)`, `HH₂(𝔽_p/𝔽_p)=0`. |
| §2.6 Topological Hochschild homology of an `E_1-ring` (*Needs:* 633) | GeneralizedCohomology G2.8; G2–G3 (smash product) | yes (GC 842, 550) | yes | G2.8: E∞ ring spectra rectified to commutative symmetric ring spectra; G2.4: closed symmetric monoidal derived smash. |
| §2.6 Topological Hochschild homology of an `E_1-ring` (*Needs:* 633) | StableHomotopyKTheory Layer 5 (smash product) | yes (SHKT 1984, 1998) | yes | §5.10 derived smash on the stable homotopy category, §5.11 its pairing on π-groups. |
| §2.6 The cyclotomic Frobenius of THH (lines 635, 641; *Needs:* 658) | AInfCohomology §AI.7.2, *Spectral Tate diagonal*; *Circle actions, homotopy fixed points and Tate constructions* | yes (AInf 3561, 3529) | yes | Lax symmetric monoidal `X→(X^⊗p)^{tC_p}` for each prime p; the `C_p` Tate construction keeps its residual `T/C_p` action and is lax symmetric monoidal. |
| §2.6 The cyclotomic Frobenius of THH (*Needs:* 658) | BordismFormalGroups §F6.5 | yes (BFG 3216, item 1) | yes | Lax symmetric monoidal finite-group Borel Tate functor with `can: hG→tG`. |
| §2.6 The cyclotomic Frobenius of THH (line 635) | KTheoryFiniteLocalFields §4.0, *Genuine cyclotomic foundations* | yes (KTFLF 616) | yes | Modern cyclotomic category: circle spectra with equivariant Frobenius `T→T^{tC_p}`; TC as the mapping spectrum from the sphere. |
| §2.6 The cyclotomic Frobenius of THH, Check (line 653; *Needs:* 658) | KTheoryFiniteLocalFields §4.5 | yes (KTFLF 715; its Check at 735) | yes | Trivial-action Hℤ: π₀ of Tate is ℤ/p against π₀ of homotopy fixed points ℤ, the Check's `ℤ→ℤ/p` with norm multiplication by p. |
| §2.6 THH relative to an `E_∞-ring` (line 660) | AInfCohomology §AI.7.2, *Relative cyclotomic traces over the sphere polynomial ring* | yes (AInf 3593) | yes | `𝕊[z]=𝕊[ℕ]` as a cyclotomic base with Frobenius semilinear for `z↦z^p`, as the prose says. |
| §2.6 Bökstedt periodicity (lines 698, 704; *Needs:* 718) | AInfCohomology §AI.7.2, *Bökstedt periodicity*; *Dyer–Lashof operations and the dual Steenrod input* | yes (AInf 3638, 3628) | yes | `π_*THH(𝔽_p)=𝔽_p[u]`, `π_*THH(R;ℤ_p)=R[u]` for perfectoid R; mod-p Dyer–Lashof operations, dual Steenrod algebra, `Q^{2^i}ξ̄_i=ξ̄_{i+1}`. |
| §2.6 Bökstedt periodicity (*Needs:* 718) | StableHomotopyKTheory Layer 5 | yes (SHKT 2025, 2055) | yes | §5.13 E∞-algebras in symmetric spectra; §5.14 H𝔽_p and its modules. |
| §2.11 Orthogonal spectra (line 885) | EnhancedDerivedSheaves §E5:spectra-comparison.2; GeneralizedCohomology G2–G3; StableHomotopyKTheory Layer 5 | yes | yes | G2.5 supplies the topological/simplicial symmetric-spectra comparison that the route passes through. |
| §2.11 Genuine G-spectra, genuine and geometric fixed points (Check at 926; *Needs:* 930) | BordismFormalGroups §F6.5 | yes (BFG 3216, item 2) | yes, for G=C₂ | Item 2 models `EC_p` by the free spheres `S(kχ)`, a free contractible C₂-space as the Check needs. The "bar" carrier the parenthesis names is GeneralizedCohomology G2.9 (GC 908, used at 1678); untouched line. |
| Supplier contract, EnhancedDerivedSheaves bullet (line 4137) | §E5:spectra-comparison.1; §E5:abstract.4; §E5:presentability.3; §E5:animation.4 | yes (1910, 1513, 1699, 2060) | yes | Only the first id changed; the others resolve at this head. |

- Previous review of this folder (of another pull request): no finding. Of its two small corrections, the one on the `AInf.Trace` names is still unrepaired in untouched text (C01). The other concerned a sentence that pull request had changed, and is not repeated.
- Source locators checked against the text: 5. ns Definition I.1.13, Acta p. 218 (ns line 583); ns Definition II.2.1, Acta pp. 246–247 (ns line 1637); bms Lemma 2.5 (bms line 731). As cited by the supplier sections: ha Theorem 7.1.2.13, p. 1212 (ha line 46530) and Remark 7.1.1.16, p. 1206 (ha line 46277).
- Cross-roadmap citations resolved: 11. EnhancedDerivedSheaves §§E5:spectra-comparison.1/.2, E5:abstract.4, E5:presentability.3, E5:animation.4; GeneralizedCohomology G2.5 (lines 608–632, 742); StableHomotopyKTheory Layer 5; BordismFormalGroups §F6.5; AInfCohomology §AI.7.2 (3529); PrismaticCohomologyPartIII's `Prismatic.Trace` API on main (912). The other suppliers this pull request changes (AInfCohomology, GeneralAlgebraicKTheoryPartII, HabiroRings, PrismaticCohomology, SolidAnalyticRings) change no heading.
- Library: the four `AInf.Trace.*` names are not in the Tau Ceti or Mathlib pins; the only substring hit is the unrelated `stateOrbitEquiv`.
- Automatic checks: the run on this head passed, with one note on the bare `import Mathlib`, which is never a finding. Dependency check output: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The diff outside the folders the pull request names as its own is empty. The change adds no `gap:` token and no "must provide".
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing: its docstring names each headline as not statable, with the missing carriers. So no binder comparison and no one-tactic probe apply. The downstream-use check is not run in a review of a change.
- Record and pull request text: 9 layers at the merge base and 9 here; no heading, item, headline or declaration removed; no supplier added or dropped. The description says single-section citations now name their section and the rest stay layer citations. That matches this folder: four prose citations are re-pointed, and the *Needs:* and Dependencies citations at 468, 684, 903, 2455 and 2491 stay. "Changes 87 READMEs" matches the diff. The other pull request that touches this folder leaves its README identical to main.
- Seeded sample: none of the 15 targets lies in a changed or affected passage.

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII, HabiroCohomologyFoundations and GeneralAlgebraicKTheoryPartII (scope and ownership); nothing shared. The change adds no object: the module and spectra comparisons are owned by EnhancedDerivedSheaves §§E5:spectra-comparison.1–.2.

Source independence: changed passages only. 4 changed passages; the three with a locator in their unit were compared with 2 sources (ns Definitions I.1.13 and II.2.1, bms Lemma 2.5). No run is shared beyond terms the mathematics forces, and the changed lines carry no locator of their own. Largest share w, 66 of 318 locators. Contents not compared: the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

## Not verifiable

- The page of bms Lemma 2.5 that §2.6 cites (p. 15) is a page of the arXiv version. The cached text is the published version, where the lemma has the same number and is on printed p. 216. That untouched locator line was not compared page by page.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
