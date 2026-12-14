# Review of RefinedTraceMethods (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. Checked: the four re-pointed citations (§2.1, the relative THH unit of §2.6, §2.11 and the EnhancedDerivedSheaves supplier contract), the two supplier sections they now cite as they stand at this head, the source locators beside them, the dependency check and the elaboration of `Suggested.lean`. Accepted with no finding: each changed line cites the section its passage uses, §E5:spectra-comparison.1 for `Mod_{HR}(Sp) ≃ D(R)` with R commutative and §E5:spectra-comparison.2 for the comparison of symmetric spectra with `Sp`, and each section states that under hypotheses covering the use. The previous review had no finding to repair; this folder and EnhancedDerivedSheaves are unchanged since the head it read. Two small corrections (both about untouched text) and one format note remain, none blocking; nothing new is left for a human to decide.

## C01 — Untouched text: README, citations of AInfCohomology §AI.7.2 (lines 539 to 4146): four Lean names are attributed to AInfCohomology, which declares none of them

`AInf.Trace.tate`, `AInf.Trace.tateFinite`, `AInf.Trace.tateOrbit` and `AInf.Trace.completedTateComparison` appear at README lines 539, 821, 825, 1193, 1197, 1258, 1380, 1418, 2102, 2331 and 4146. A reader who searches for them to find the supplier's statement finds nothing: AInfCohomology's README and `Suggested.lean` at this head contain no `AInf.Trace` name, and the pinned Tau Ceti has none either. §AI.7.2 does state the objects, in its unit *Circle actions, homotopy fixed points and Tate constructions* (AInfCohomology README line 3529).

A separate pull request could cite that unit by its title, as line 4146 already does, or write the names in prose as proposed names. The change under review does not touch these lines.

## C02 — Untouched text: README §2.11, *Needs:* line of the genuine G-spectra unit (line 930): BordismFormalGroups §F6.5 states no free contractible G-CW space

The line cites "BordismFormalGroups §F6.5 (the free contractible bar G-CW space for the Check)". A reader who opens F6.5 to find the space EG that the C₂ Check uses finds none: F6.5 builds Borel actions as projective BG-diagrams of spectra, with orbits, fixed points, norm and Tate cofiber, and BordismFormalGroups mentions a free contractible G-CW space nowhere (searched at this head and on main). No stated result is touched, since only the Check uses the space.

A separate pull request could name the space in the Check itself (for C₂, the infinite sphere with the antipodal action, which needs no supplier) and drop the clause, or cite a section that states EG. The change under review does not touch this line.

## N01 — The *Needs:* lines beside three of the re-pointed citations still cite the whole layer E5:spectra-comparison

The prose of §2.1 (line 444), the relative THH unit of §2.6 (line 666) and §2.11 (line 885) now cite §E5:spectra-comparison.2, .1 and .2, while their *Needs:* lines (468, 684 and 903) cite the layer. That is true, since the layer covers both sections, and the description says such citations stay layer citations; but it makes the relative THH unit wait on the concrete-tower comparison of .2, which needs EnhancedDerivedSheaves E4.2. The three lines could name .2, .1 and .2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| EnhancedDerivedSheaves §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)` (changed lines 666, 4137) | R=ℤ, M=N=ℤ/p; R=0; control: 𝕊-modules | `Hℤ/p ∧_{Hℤ} Hℤ/p`: π₀=π₁=ℤ/p; `ℤ/p ⊗ᴸ ℤ/p`: H⁰=H⁻¹=`Tor₁`=ℤ/p. R=0: both zero. Control: π₁𝕊=ℤ/2 but `Ext⁻¹_ℤ(ℤ,ℤ)=0`. | Pass. |
| Same, symmetric monoidal clause (contract, line 4137) | R=𝔽₂; R noncommutative | `H𝔽₂ ∧_{H𝔽₂} H𝔽₂=H𝔽₂`, `𝔽₂⊗ᴸ𝔽₂=𝔽₂`; over 𝕊, π₁(H𝔽₂∧H𝔽₂)=𝔽₂≠0. Noncommutative R: no tensor on either side; the section assumes R commutative, as HA 7.1.2.13 does. | Pass; §2.6 and the contract use commutative R only. |
| §E5:spectra-comparison.2, `DK(SpΣ,W_st) ≃ Sp` (changed lines 444, 885) | sphere; control: naive π_* of symmetric `F₁S¹` | 𝕊: π₀=ℤ, π₁=ℤ/2 both sides. `F₁S¹` level n is `Σ_n₊∧_{Σ_{n−1}}Sⁿ`=∨ⁿSⁿ: naive π₀=⊕_ℕℤ, true π₀=ℤ. | Pass; localizing at `W_st`, as stated, is needed. |
| §2.11 route: orthogonal → symmetric → `Sp` (changed line 885) | orthogonal `F₁S¹` | Level n is `O(n)₊∧_{O(n−1)}Sⁿ ≃ Sⁿ∨S^{2n−1}`; naive π₀=ℤ=true π₀, so the forgetful functor detects equivalences; G2.5 supplies the topological/simplicial step. | Pass. |
| §2.6, THH(HA/HR) ≃ HH(A/R) through .1 (changed line 666) | R=ℤ: A=ℤ[x], 𝔽_p, ℤ | ℤ[x]: π₀=ℤ[x], π₁=ℤ[x]dx, π_{≥2}=0. 𝔽_p: HH(𝔽_p/ℤ)=divided powers, `x^p=0`; THH(𝔽_p)=𝔽_p[u], `u^p≠0`. A=ℤ: ℤ. | Pass; relative and absolute differ as the unit says. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 Spectra with an action of a group (line 444) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (EnhancedDerivedSheaves README line 1926) | yes | Symmetric monoidal `DK(SpΣ,W_st) ≃ Sp`, sphere unit, shifts, mapping spectra. |
| §2.1 (line 444) | GeneralizedCohomology G2–G3; StableHomotopyKTheory Layer 5 | yes | yes | Unchanged citations: symmetric spectra with the smash product. |
| §2.1 (line 444) | EnhancedDerivedSheaves §E5:presentability.3; BordismFormalGroups §F6.5 | yes | yes | Unchanged citations in the changed line. |
| §2.6 THH relative to an `E_∞-ring` (line 666) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes (line 1910) | yes | Stated for every commutative R; used for k=HR, R commutative. |
| §2.11 Orthogonal spectra (line 885) | EnhancedDerivedSheaves §E5:spectra-comparison.2; GeneralizedCohomology G2–G3; StableHomotopyKTheory Layer 5 | yes | yes | G2.5 gives the Quillen comparison the route passes through. |
| §2.6 Topological Hochschild homology of an `E_1-ring` (*Needs:*, line 633) | KTheoryFiniteLocalFields §4.0 (Cyclic homology foundations) | yes (KTheoryFiniteLocalFields README line 628) | yes | Untouched line. Cyclic structure on Hochschild chains, mixed complex, HH, HC⁻, HP; used for the ordinary cyclic bar. |
| §2.6 (line 633) | GeneralizedCohomology G2.8 | yes (GeneralizedCohomology README line 842) | yes | Untouched line. Γ-objects, their symmetric spectra and the rectification to commutative symmetric ring spectra. |
| §2.6 (line 633) | GeneralizedCohomology Layers 2–3; StableHomotopyKTheory Layer 5 (smash product) | yes (Layer 2 line 418, Layer 3 line 1938; Layer 5 line 1851, §5.10 line 1984) | yes | Untouched line. Symmetric spectra and the derived smash product, closed symmetric monoidal. |
| §2.6 The cyclotomic Frobenius of THH (prose, line 635) | KTheoryFiniteLocalFields §4.0 (Genuine cyclotomic foundations); AInfCohomology §AI.7.2 | yes (line 616; AInfCohomology README line 3527) | yes | Untouched line. §4.0 gives the modern cyclotomic category and says its commutative-ring models agree with §AI.7.2; §AI.7.2 states THH of an `E∞`-ring as a cyclotomic spectrum. |
| §2.6 The cyclotomic Frobenius (*Needs:*, line 658) | AInfCohomology §AI.7.2 (Spectral Tate diagonal) | yes (unit of that title in §AI.7.2) | yes | Untouched line. Exact Tate tensor-power functor and its lax symmetric monoidal transformation, fixed by the sphere value. |
| §2.6 (line 658) | BordismFormalGroups §F6.5; AInfCohomology §AI.7.2 (lax symmetric monoidal Tate functor, residual `C_p` form) | yes (BordismFormalGroups README line 3216; §AI.7.2 unit *Circle actions, homotopy fixed points and Tate constructions*) | yes | Untouched line. F6.5: Borel finite-group norm, Tate cofiber and coherent Tate product with lax monoidal naturality; §AI.7.2: lax symmetric monoidal fixed points and Tate with the residual `𝕋/C_p` action. |
| §2.6 (lines 653, 658) | KTheoryFiniteLocalFields §4.5 (Eilenberg–Mac Lane/Tate comparison, for the Check) | yes (line 715) | yes | Untouched lines. §4.5 Check: trivial-action Hℤ has π₀ of Tate ℤ/p and π₀ of fixed points ℤ, the values the Check of §2.6 uses. |
| §2.6 THH relative to an `E_∞-ring` (line 660) | AInfCohomology §AI.7.2 (the base `𝕊[z]`) | yes (unit *Relative cyclotomic traces over the sphere polynomial ring*) | yes | Untouched line. `THH(A/𝕊[z])=THH(A)⊗_{THH(𝕊[z])}𝕊[z]` with a Frobenius semilinear for z↦`z^p`. |
| §2.6 Bökstedt periodicity (lines 698, 704, 718) | AInfCohomology §AI.7.2 (Bökstedt periodicity; Dyer–Lashof operations and the dual Steenrod input) | yes (units of those titles in §AI.7.2) | yes | Untouched lines. Both units are stated there; the first lists the second in its own *Needs:*. |
| §2.6 (line 718) | StableHomotopyKTheory Layer 5 | yes (line 1851) | yes | Untouched line. The symmetric-spectra comparisons and smash pairings on π-groups (§§5.6, 5.10, 5.11). |
| §2.11 Genuine G-spectra (*Needs:*, line 930) | BordismFormalGroups §F6.5 (the free contractible bar G-CW space for the Check) | yes (line 3216) | no | Untouched line, used by the Check only. F6.5 builds Borel actions as projective BG-diagrams and states no G-CW space EG; BordismFormalGroups has none anywhere. See C02. |
| §2.11 Orthogonal spectra (*Needs:*, line 903) | GeneralizedCohomology Layers 2–3; StableHomotopyKTheory Layer 5 (stable model structure, omega spectra and Eilenberg–Mac Lane, naive homotopy groups) | yes | yes | Untouched line. Same layers as the prose citation of line 885. |
| Supplier contract, EnhancedDerivedSheaves bullet (line 4137) | §E5:spectra-comparison.1; §E5:abstract.4; §E5:presentability.3; §E5:animation.4 | yes | yes | Only the first id changed. |

- Previous review (accepted, no finding): nothing to repair. Its small correction on the `AInf.Trace` names is unrepaired in untouched text (C01); its format note stands (N01). This folder and EnhancedDerivedSheaves do not differ from the head it read.
- Source locators checked against the text: 3. ns Definition II.2.1 (ns line 1637); bms Lemma 2.5 (bms line 731: `THH(A) ⊗_{THH(ℤ)} ℤ ≃ HH(A)`, T-equivariant); ha Theorem 7.1.2.13, p. 1212 (ha line 46530: R commutative, symmetric monoidal).
- Cross-roadmap citations resolved at this head: EnhancedDerivedSheaves §§E5:spectra-comparison.1, .2 (both read in full), AInfCohomology §AI.7.2 (line 3529), PrismaticCohomologyPartIII's `Prismatic.Trace` API on main (line 912).
- Library: no `AInf.Trace` name in the pinned Tau Ceti (`completedTateComparison`, `tateOrbit` searched).
- Automatic checks: all passed on this head, with a note on the bare `import Mathlib` (never a finding). Dependency check output: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The change adds no `gap:` token and no "must provide".
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file (33 lines, unchanged) declares nothing and its docstring names the headlines as not statable, so no binder comparison or one-tactic probe applies. The downstream-use check is not run in a review of a change.
- Record and pull request text: 9 layers at the merge base and 9 here; no heading, item or declaration removed; no supplier added or dropped. The description's entry "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and its sentence that single-section citations name the section while the rest stay layer citations match this folder; "changes 87 READMEs" matches the diff (87 files, all READMEs, all in the folders the pull request owns). The other open pull request that changes this folder merges cleanly with this one.
- Seeded sample: none of the 15 targets lies in a changed or affected passage (the changed lines are in §2.1, §2.6, §2.11 and the supplier contracts).

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII, HabiroCohomologyFoundations; nothing shared. The change adds no object: the module and spectra comparisons are owned by EnhancedDerivedSheaves §§E5:spectra-comparison.1–.2.

Source independence: changed passages only. 4 changed passages; the three whose unit carries a locator were compared with 2 sources (ns Definition II.2.1, bms Lemma 2.5), none shared beyond the formula the mathematics forces; the changed lines carry no locator of their own. Largest share w, 66 of 318 locators. Contents not compared: the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

## Not verifiable

- The page of bms Lemma 2.5 cited in §2.6 (p. 15) is a page of the arXiv version; the cached text is the published version, where the lemma has the same number. The page of that untouched locator was not compared.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
