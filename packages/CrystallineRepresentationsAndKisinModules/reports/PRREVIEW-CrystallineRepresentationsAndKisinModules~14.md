# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `3bbfe1e`. Every changed passage was read against the definition of `N(L)` in 5.6, against 5.1 (c), 5.8 and 5.9, and against the formal proof's declarations at the commit the References give; the citations of the retitled sections were resolved on `main`, at this head and at the open heads, and the build and the direction check were run. Accepted, with no finding: the change renames `N(L)` and nothing else, the sentence that defines the new name agrees with the definition, and every layer and section keeps its id and subject. There is one small correction (the titles of the README and of `Suggested.lean` still name Kisin modules) and one format note on untouched text, neither blocking. Whether to rename the folder is left to the human reviewers, as the description asks.

## C01 — The titles of the README and of `Suggested.lean` still announce Kisin modules, which no object of the roadmap is now called and which its scope section says it does not own

A reader who opens "Crystalline representations and Kisin modules" (README, line 1; `Suggested.lean`, docstring line 4) expects Kisin modules among the roadmap's objects. At this head 5.6 (lines 1246–1252) calls `N(L)` the value-field module and says no section identifies it with the Kisin modules of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, and the scope section (lines 2013–2016) leaves Breuil–Kisin modules and Kisin's functor to that roadmap. Before the change the title named the route's own "Kisin modules"; it now names only the literature's, which the roadmap excludes.

The description says the titles were left for the reviewers to decide, so this is offered, not required. The heading can change without the folder: citations and the Lean namespace use the folder name. "Crystalline representations and value-field modules over Kummer charts" would serve on README line 1, `Suggested.lean` line 4 and the link text of the family index (`TauCetiRoadmap/ShortGRH/README.md`, line 362); or the title stays and one clause of the opening overview says that the title's Kisin modules are the literature's, against which 5.6 and 7.6 set `N(L)`.

## N01 — Untouched text: README notation table, line 96

The row for `ι` gives only the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (1.6 (b), line 352; 4.1 (b), line 894) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4 (line 1512). "(Layer 7)" in that row would remove the clash.

## Previous review

The previous review read this same head and had no finding.

- Its C01 (the titles, README line 1 and `Suggested.lean` line 4): not repaired, the head being unchanged; carried as C01 above.
- Its N01 (the row for `ι`, line 96): not repaired; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6, new sentence: `N(L)` is the `S`-module of the elements of `M(L)` on which every form has values in `𝒦_0` | `L = 0`; `L = ℤ_p` with trivial action | bullet "The modules" (line 1269): `N(L) = M(L)^𝒦`, `λ(x) ∈ 𝒦_0` for all forms; `L = 0` gives `M = N = 0` | 5.8 (i): `N(L)` free over `S` of rank `rk L` = 0, resp. 1 | agrees |
| same: `N(L)` is closed under `S` | `s ∈ S`, `x ∈ N(L)` | `λ(sx) = ι_0(s)·λ(x)`; `ι_0(s) = 1·ι_0(s) ∈ 𝒦_0` by 5.1 (c) with `b = 1` | [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` lines 253–262: closure proved from `phiInvToBdR_mem_valueField` at `a = 0` | holds |
| 5.6: "[ShortProof] calls it the Kisin module (`…JumpLattice.kisinModule`)" | the file at commit `72fead1` | cites `New.Lift.KummerChart.JumpLattice.kisinModule` | `Modules.lean` line 266: `abbrev kisinModule := valueFieldPoints L.kisinAinf`, docstring line 264 names it the Kisin module | agrees |
| 5.6: `M(L)` as the source's `A_inf`-module | exponent of `φ` | `λ(φ^{n+1}x) ∈ B_dR⁺` for `n ≥ 0`, `τ^N x ∈ A_inf ⊗ L` | `Modules.lean` lines 237–242: `saturateBy (powers tau)` ⊓ `μ(φ^(n+1) • x) ∈ hodgeFil 0` | agrees |
| 5.6: literature's Kisin module (§R07.4.2) | definition on `main` | finite free `𝔖`-module, cokernel of the linearised Frobenius killed by a power of `E(u)` | FiniteFlatGroupsAndIntegralPadicHodgeTheory README line 5180: same three clauses | agrees |
| 5.1 Origin (changed): the `𝒦_a` hold the values of forms on value-field modules | `a = 0`, `a = 2` | values on `N(L)` lie in `𝒦_0` by definition | 5.1 (c) `𝒦_0 ⊆ 𝒦_a`; [ShortProof] `KummerChartDeRham.lean` line 346 `valueField_zero_le` | holds |
| 5.1 (b) (sample) | `a = 0`: `r = E`, `r = p` | `E ∣ E`, so `ι_0(E) ∈ Fil^1`; `θ(p) = p ≠ 0`, so `ι_0(p) ∉ Fil^1` | (b): `φ^a(E) ∤ p`; source line 291 `phiInvToBdR_mem_hodgeFil_one_iff` is the same iff | agrees |
| 5.8 (a)–(i) (sample; heading changed) | count and clause (h) | nine clauses; (h) `E^a φ(N(L)) ⊆ N(L)` with `E` a unit of `W(C♭)` | [ShortProof] `FrameTheorem.lean` lines 684–729: nine fields; (h) uses `frobEUnit 0 ^ jumpBound • φ • x` | agrees |
| 5.8 (i), rank | `L = 0`, `rk L = 1` | `rk_{ℤ_p} L` vectors spanning `N(L)` over `S`, `M(L)` over `A_inf` | source line 725: `Fin (finrank ℤ_[p] L.Carrier)`; `Fin 0` gives the zero modules | agrees |
| 5.9 (b) (heading changed) | `x ∈ N(L)`, direction ⇒ | needs `E^n λ(x) ∈` image of `S_B` for crystalline `λ` | 5.8 (d) gives it with `n = a`; 5.8 (f) gives `τ^a x ∈ A_inf ⊗ L` | consistent |
| Overview line 37, 7.6 lines 1910–1912, scope lines 2013–2016: `N(L)` not identified with Breuil–Kisin modules | the four places | `N(L)` an `S`-submodule of `W(C♭) ⊗ L` with `E^a φ(N) ⊆ N` only | 5.8 Origin: no finite height, no `E^n N ⊆ S·φ(N)`; source docstring lines 731–734 says the same | consistent |
| Downstream consumers: SelmerBoundsForAnticyclotomicTwists uses 5.8, 5.9 | that roadmap at this head | sections 5.8, 5.9 | its lines 768, 900, 1834 cite §§5.6–5.9 as value-field modules | agrees |
| `Suggested.lean` docstring: 5.8 not statable | elaboration at the pins | names `B⁺`, `A_max`, `S_B`, `M(L)`, `N(L)` as missing | file elaborates with no message; it declares nothing | agrees |
| C01: title against scope | README line 1; `Suggested.lean` line 4 | title names Kisin modules | lines 2013–2016: not owned; line 1251: not identified | title stale |
| Description: 15 headings retitled, 5 `Suggested.lean` files, index in 3 places | diff `3bbfe1e..06d5fff` of the family | 15 headings removed and 15 added, 4 here; 5 Lean files, docstring lines only | 3 hunks in the family index | agrees |

- Source locators checked against the text: the [ShortProof] lines of 5.1 (14 names in `Lib/PadicHodge/Kisin/KummerChartDeRham.lean`), 5.6 (`kisinAinf`, `valueFieldPoints`, `kisinModule`, `forms`, `crysForms` in `Kisin/Modules.lean`), 5.8 and 5.9 (13 names in `Kisin/FrameTheorem.lean`): every name is declared in the file cited. Of the seeded sample, 5.1 and 5.8 lie in changed passages and were checked; the other thirteen lie in untouched, unaffected text and were not read again.
- Library declarations opened at the pin: none needed by the change; `Suggested.lean` has no declaration, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.16 on `main` (README lines 5102, 5178, 5773); SelmerBoundsForAnticyclotomicTwists §3 (lines 767–771, 900, 1834) at this head. No file on `main`, at this head or at an open head links to an anchor of the four retitled headings, and none cites them by their former titles except `main`'s own copies and the generated target list, which the description says prints the former titles until regenerated.
- Automatic checks: all passed on this head. Direction check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Record: 7 layers at the merge base, none missing at the head; Layer 5, 5.6, 5.8 and 5.9 are retitled with the same ids and subjects; no item and no Lean declaration removed or added.
- Outside the folder: 14 files, all in the family's folders named as the pull request's own or in the family index; nothing elsewhere.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`), by search for the renamed object; the change adds no object. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here. "Value-field module" occurs in no roadmap outside this pull request.

Source independence: changed passages only; 14 changed passages compared with 2 sources ([ShortProof], three files of `Lib/PadicHodge/Kisin`, and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2), none shared beyond a four-word run forced by the definition ("on which every form"); largest share [ShortProof], 36 of the README's locator lines; no layer added, removed or reordered, so contents not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` (1994), Colmez's `B_max` (1998; Caruso 2019), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006); 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- Kisin (2006), Bhatt–Morrow–Scholze (2018), Berger (2004) and Wach (1996), named in the Origin lines of 5.7 and 5.8 whose wording changed by the name of `N(L)` only: not opened; they are not in the sources cache and the change does not touch the attributions.

## Source issues

- none

## For the human reviewers

- The description leaves open whether to rename the folder and titles. After this change no object of the roadmap is called a Kisin module (README lines 1246–1252); a folder rename changes the namespace and every citation of the roadmap.
- Licence: [ShortProof] was read from its public repository at the commit the References give; the sources service places that host in no licence class.
