# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `3bbfe1e`. Every changed passage was read against the definition of `N(L)` in 5.6, against 5.1 (c) and 5.8, and against the formal proof's declaration. The citations of Layer 5 and the four retitled headings were checked on `main`, at this head and at the open heads, along with the build and the direction check. Accepted, with no finding: the new name and the sentence that defines it match the definition, every layer keeps its id and subject, and no citation or link breaks. There is one small correction (the titles of the README and of `Suggested.lean` still name Kisin modules, which the roadmap now says it does not treat) and one format note on untouched text, neither blocking. Whether to rename the folder, which the author left open, is for the human reviewers.

## C01 — The titles of the README and of `Suggested.lean` still announce Kisin modules, which after this change no object of the roadmap is called and its scope says it does not own

A reader who opens "Crystalline representations and Kisin modules" (README line 1; `Suggested.lean` docstring, line 4) expects Kisin modules among the roadmap's objects. At this head, 5.6 (lines 1246–1252) names `N(L)` the value-field module and says that no section identifies it with the Kisin modules of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2. "Not owned here" (lines 2013–2015) assigns Breuil–Kisin modules and Kisin's functor to that roadmap. Before the change, the title named the route's own "Kisin modules"; now it names the literature's, which the roadmap excludes.

The heading can change without renaming the folder, since citations and the Lean namespace use the folder name. "Crystalline representations and value-field modules" would serve, or "… and Kummer charts", on README line 1, `Suggested.lean` line 4 and the link text in the family index (`TauCetiRoadmap/ShortGRH/README.md`, line 362). If the author would rather keep the title, one clause in the opening overview could say that the title's Kisin modules are the literature's, which 5.6 and 7.6 set against the value-field modules.

## N01 — Untouched text: README notation table, line 96

The row for `ι` gives only the inclusion of `B_cris` in `B_max`. `ι` is also a finite index set (1.6 (b), line 352; 3.3, line 656; 4.1 (b), line 894) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4 (line 1512). Writing "(Layer 7 only)" in that row would remove the clash.

## Previous review

The previous review had no finding.

- Its C01 (4.1, lines 917–918, citing PadicHodgeRegulators §1.1 for stability under corestriction): no change needed. §1.1 on `main` (its README, line 73) states that for finite `L/K` corestriction maps the `H¹_f` of `L` back into that of `K`, so the citation resolves. The remark is withdrawn.
- Its N01 (the row for `ι`, line 96): not repaired. The text is untouched, and the remark is carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6, new sentence: `N(L)` is the `S`-module of the `x ∈ M(L)` on which every form takes values in `𝒦_0` | `L = 0`; `L = ℤ_p` trivial, `O = ℤ_p`, `ζ = 1`, `a = 0` | bullet "The modules": `N(L) = M(L)^𝒦`, cut out by `λ(x) ∈ 𝒦_0`; `L = 0` gives `M = N = 0` | 5.8 (i): `N(L)` free over `S` of rank `rk L`: 0, resp. 1; trivial `L`: `M(L) = A_inf` by 5.8 (f), (g) | agrees |
| same: closure under `S` | `s ∈ S`, `x ∈ N(L)` | `λ(sx) = ι_0(s)λ(x)`, and `ι_0(s) = 1·ι_0(s) ∈ 𝒦_0` by 5.1 (c), `1 ∈ S_B` | [ShortProof] `Modules.lean` lines 250–252: `𝒦₀` is a subfield of `B_dR` containing the image of `S` | holds |
| same, trivial `L` | `x = s ∈ S` | a form is `λ(x) = c·ι_0(x)` with `c ∈ B_dR^{Γ'} = K' ⊂ 𝒦_0` (1.6), so `S ⊆ N(L)` | 5.8 (i): `N(L) = S·n` with `n` spanning `A_inf`, containing `1` | agrees |
| 5.6: "[ShortProof] calls it the Kisin module" | `kisinModule` at the commit the References give | 5.6 cites `New.Lift.KummerChart.JumpLattice.kisinModule` | `Lib/PadicHodge/Kisin/Modules.lean` line 266: `valueFieldPoints L.kisinAinf`, with the docstring "The Kisin module of L" | agrees |
| 5.1 Origin: the `𝒦_a` are the fields "in which the values of forms on value-field modules lie" | `a = 0`, `a = 2` | values on `N(L)` lie in `𝒦_0` by definition | 5.1 (c): `𝒦_0 ⊆ 𝒦_a` for every `a ≥ 0` | holds |
| 5.1 (b) (sample; its Origin changed) | `a = 0`; `r = E`, `r = p` | `E` is a unit times `ξ`, so `ι_0(E) ∈ Fil^1`; `θ(p) = p ≠ 0`, so `ι_0(p) ∉ Fil^1` | (b): `ι_0(r) ∈ Fil^1` iff `E ∣ r`; and `E ∤ p` | agrees |
| 5.9 (b) (sample; heading changed) | trivial `L`, chart of 7.6, `x = s ∈ S` | a crystalline form gives `c·s` with `c ∈ B_max^{G_K} = K_0 = Λ[1/p] ⊂ S_B` (7.1 (g)); `n = 0` works | `s ∈ N(L)` by the third row | agrees |
| 7.6 (sample; cites 5.6) | `K/ℚ_p` unramified, `π = −p` | `E(u) = u + p`, `w = −1`, `A = 1`; `X + p = 1·E(X)` | (b): `A(π) = −p/π^e = −p/(−p) = 1`; §R07.4.1 on `main`, line 5102, under the cited title | agrees |
| Overview (line 37), 7.6 (lines 1911–1912), scope: `N(L)` is not identified with Breuil–Kisin modules | §R07.4.2 on `main`, line 5178 | `N(L)` is an `S`-module inside `W(C♭) ⊗ L` with `E^a φ(N(L)) ⊆ N(L)` (5.8 (h)) | a Kisin module is finite free over `𝔖`, with `coker(1 ⊗ φ)` killed by `E(u)^h`; 5.6, line 1251: no identification | consistent in all four places |
| Downstream consumers: SelmerBoundsForAnticyclotomicTwists uses 5.8, 5.9 | that roadmap at this head | 5.8, 5.9 | its lines 900 (§§2.3, 5.6–5.9) and 1060 (§§2.3, 5.9), both saying "value-field module" | agrees |
| `Suggested.lean` docstring: the carriers are absent at the pins | grep of pinned Mathlib and Tau Ceti | docstring, lines 13–19 and 32–34 | 0 hits for `kisinModule`, `KisinModule`, `BreuilKisin`, `AMax`, `BMax`; `BDeRhamPlus` at `Mathlib/RingTheory/Perfectoid/BDeRham.lean:75` | agrees |
| C01: the title against the scope | README line 1; `Suggested.lean` line 4 | the title names Kisin modules | lines 2013–2015: Breuil–Kisin modules not owned; 5.6: `N(L)` not identified with them | title stale (C01) |
| Description: 15 headings retitled, 5 `Suggested.lean` files, index in 3 places | diff `3bbfe1e..06d5fff` | 15 headings retitled, 4 of them here; 5 Lean files, docstrings only | index hunks at lines 134, 277, 364 | agrees |

- Source locators checked against the text: Caruso2019 Theorem 4.3.6, p. 54 (Caruso2019 line 2663), for the Origin of 7.2, and Caruso2019 §3.2, p. 37 (line 1807). No source locator lies in a changed passage. The seeded targets of Layers 1–4, 5.3 and 6.4 lie in untouched, unaffected text and were not checked again.
- Library declarations opened at the pin: `BDeRhamPlus` and `BDeRham` (`Mathlib/RingTheory/Perfectoid/BDeRham.lean:75, 88`), plus a grep for the carriers the docstring calls absent. Also read: [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean`, lines 234–266, at the commit the References give.
- Cross-roadmap citations resolved: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2 and R07.4.16 (lines 5102, 5178, 5773) and PadicHodgeRegulators §1.1 (line 73), on `main`; SelmerBoundsForAnticyclotomicTwists lines 768, 900 and 1060 at this head. Nothing links to the four old heading anchors on `main`, at this head or at the open heads.
- Automatic checks: all passed on this head. Direction check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message. The file has no declaration, so there is no `#check @` and no one-tactic probe. Its docstring names 1.5 (c), 2.4 (b), 4.2 (a), 5.4, 5.5, 5.8, 6.2 (c), 6.4, 7.2 (b), 7.4 (c) and 7.5 (a) as not statable, each with its missing carrier, and 1.6 (a) as stated in PadicPeriodRings.
- Record: the merge base has 7 layers and the head lacks none. Layer 5, 5.6, 5.8 and 5.9 are retitled, each with the same id and subject; no item is removed; no Lean declaration is removed or added.
- Outside the folder: 14 files, all in the family's folders that the brief names as the pull request's own or in the family's index; nothing elsewhere.
- Title and description: every sentence about this roadmap agrees with the head. The generated target list still prints the former titles of 5.6, 5.8 and 5.9, as the description says it will until regenerated.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`). The change adds no object. `N(L)` is owned by this roadmap (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here (SelmerLengthBoundsAndLocalLifting takes its Breuil–Kisin modules from prismatic `F`-crystals, not from this roadmap). "Value-field module" occurs in no other roadmap.

Source independence: changed passages only. 14 changed passages were compared with 1 source (Caruso2019) and with FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 for the definition 5.6 recalls; nothing is shared beyond the standard definition of a Kisin module. The largest share of the Origin attributions is Fontaine (1994), 14 mentions in 42 Origin paragraphs, not opened. No layer was added, removed or reordered (Layer 5 is retitled only), so the arrangement was not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and his `D_pst` recipe (1994), Colmez's `B_max` (1998; Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). The frame theorem of 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). This rests on the README's Origin lines and References and on Caruso's text.

## Not verifiable

- Kisin (2006), Bhatt–Morrow–Scholze (2018), Berger (2004) and Wach (1996), named in the Origin lines of 5.7 and 5.8 whose wording changed: not opened. They are not in the sources cache, and the change alters only the name of `N(L)` around these attributions.
- Fontaine (1994, three papers), Colmez (1998) and Liu (2007): not opened; no changed passage cites them.

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the family's other folders and its index as changes outside the folder. They are the pull request's own.

## Source issues

- **Misprint** in Caruso2019 at the proof of Theorem 4.3.6, p. 54: the source says `B_µ ⊂ B_cris ⊂ B_{p−1}` for each `µ < p − 1`; it should be `µ > p − 1`, as in §3.2, p. 37, where the rings decrease as `µ` grows; affects nothing.

## For the human reviewers

- The pull request's description leaves open whether to rename the folder. A rename would change the namespace and every citation of the roadmap, and now no object of the roadmap is called a Kisin module (C01 covers the title alone).
- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the Origin attributions (14 mentions in 42 Origin paragraphs) and were not opened. No changed passage cites them.
