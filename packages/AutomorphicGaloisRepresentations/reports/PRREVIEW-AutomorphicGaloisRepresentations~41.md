# Review of AutomorphicGaloisRepresentations (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 97 lines changed in the folder since `7bbc75a`. All of them come from merges of main (a progress report, the regenerated status file, `core = true`, and citation edits in the README that main made); the pull request's own change to the folder is the earlier one less two citation edits that main now carries. Accepted: no finding. Two small corrections, neither blocking: the description no longer mentions the removal of the pinned commit hashes, and one Dependencies paragraph of untouched text lists another roadmap's layers without a sign. One ownership question in untouched text stays with the human reviewers.

## C01 — The description does not say that this roadmap's library baseline sentence and the `Suggested.lean` docstring lose their commit hashes

The description names one correction in this folder, "AutomorphicGaloisRepresentations (pages of Skinner §§2.3.1–2.3.2)", and says of the remaining READMEs that "only citations change, or names and numbers that belong to one". The change from the merge base `b25317f` also rewrites the first sentence of the library contract ("The baseline is the pinned Mathlib and Tau Ceti.", in place of two commit hashes) and removes the sentence "The pins are Mathlib … and Tau Ceti …" from the module docstring of `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean`, which is one of the 15 Lean files the description counts. A reader of the description cannot tell why that Lean file is in the change.

A clause beside the entries under "Declarations of the pinned Tau Ceti" would do, for example: "AutomorphicGaloisRepresentations' library contract and `Suggested.lean` docstring name the pins without their commit hashes."

## C02 — Untouched text: `README.md`, Layer 3 Dependencies (line 2004), lists other roadmaps' layers after a bare name

The paragraph reads "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII AG2.0 and AG2.P". Each id is a layer of the roadmap named (for instance "Layer R18.4: Coefficient cohomology, Ihara's lemma and finite-level comparisons", "Layer R17.3: Global Jacquet–Langlands", "Layer AG2.P" on main), but with no `Layer` or `§` the tools that read these paragraphs cannot attach the ids after the first to the roadmap named and may drop them, so a supplier edge can be lost without notice. The line is the same on main and at `7bbc75a`; this pull request does not touch it, and the point is for a separate pull request.

The form that is read as meant: "HilbertModularVarietiesAndShimuraCurves Layers R18.2, R18.4 and R18.5; GL2AutomorphicRepresentationsAndTransfer Layers R16.3 and R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII Layers AG2.0 and AG2.P".

## Previous findings

The previous review, of `7bbc75a`, had no finding (no R-numbered point), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 good-prime crystalline factor, now citing PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | `V = ℚ_p(−1)`, `n = πe`, `q = φ(π)/π ≡ p mod π`; weight `k = 2` | `φ(n) = qn`: reduction has `φ = p`, jump 1 (`φ(n) ∈ qN`, `∉ q²N`); `D_cris(ℚ_p(−1)) = ⟨t⊗e⟩`, `φ = p`, `Fil¹` whole, `Fil² = 0`. Newton sum `v(ψ(p)p^{k−1}) = k−1` = Hodge sum `0+(k−1)` | §6.4a's filtered reduction gives the README's degrees and Frobenius polynomial | none |
| §1.5a labelled Fontaine–Laffaille comparison (Layer 1 Dependencies now name LocalGaloisDeformationRings §1.6) | constant rank-one jump `i = 1` over `ℚ_p`, `p ≥ 3`; the dual character | README: jump `i` ↦ `ε^{−i}`, so jump 1 ↦ `ε⁻¹`. Supplier Check: `𝒪⊕𝒪(ε⁻¹)` has jumps `{0,1}`; its dual needs `{−1,0}`, outside `[0,p−2]` | same sign convention on both sides | none |
| Layer 0 Example cited beside the changed *Needs:* of §0.7 | cyclotomic character of `G_{ℚ_p}` | `D_cris(ℚ_p(1)) = ⟨t⁻¹⊗e⟩`, `φ(t⁻¹) = p⁻¹t⁻¹`: crystalline Frobenius `p⁻¹`; `ε(Art(p)) = 1` | as the README says | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | elaboration at the pins | exit 0; only warning `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | finite-coefficient period adapter with commuting `E`-action, base change, `D_pst` | wording of the parenthesis is main's |
| §0.5 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes, main | Wach modules `N_F(V)`, `N_F(T)` over `W(k)[1/p]`, finite `E`; unramified base change | unchanged ids |
| §0.5 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, main | filtered comparison `D_cris(V) ≅ N(V)/πN(V)` with `Fil^i = {x : φ(x) ∈ q^iN}` | added by main; §6.0 itself defers the filtered comparison to §6.4a |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes, main | as above | added by main |
| §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | finite-coefficient crystalline periods | wording is main's |
| §1.5a (Layer 1 Dependencies) | LocalGaloisDeformationRings §1.6 | yes, main | common coefficient Fontaine–Laffaille category, covariant realization on free lattices and torsion objects; names §1.5a as its consumer | added by main |
| §0.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main | `B_dR` with its filtration, crystalline and semistable rings, invariant modules, comparison predicates and the fundamental exact sequence | untouched citation |
| §0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes, main | period functors with finite coefficient field `E` keeping the `K⊗E`-action; labelled Sen operators | untouched citation |
| §0.4 | RigidAnalyticGeometry Layers 1 and 6 | yes, main | affinoid algebras and their topology; G-topologies and rigid gluing | untouched citation |
| §0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | part (ii): Wach module of a lattice in a crystalline representation in the cyclotomic frame, compared with the Kisin–Ren module | untouched citation |
| §0.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main | crystalline period ring, `D_cris` and the crystalline predicate | untouched citation |
| §0.7 | ShimuraVarieties Layers 1–4 and §§8.18–8.23 | yes, main | complex tower, algebraicity, canonical models; minimal compactification descent and functoriality (8.18–8.19), general-data tower (8.22–8.23) | untouched citation |
| §0.7 | PELModuli M0–M4 | yes, main (Layers M0–M4) | PEL linear algebra, relative families, representability, uniformization, canonical models | untouched citation; layer ids written without `Layers` |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes, main | the quaternionic PEL bridge datum `(B′, V′, ψ′, *)` and its moduli problem | untouched citation |
| §0.7 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7, F.8 | yes, main | adic realization and finiteness, duality, purity and cycle classes, weak Lefschetz, perverse t-structures | untouched citation |
| §0.7 | LefschetzPencilsAndVanishingCycles LPV.0–LPV.2 | yes, main (Layers LPV.0–LPV.2) | nearby and vanishing cycles, the monodromy operator, Picard–Lefschetz | untouched citation; layer ids written without `Layers` |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes, main | Weil theorem for smooth projective varieties; purity of `H^i` for proper smooth `X₀` over `𝔽_q` | untouched citation |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes, main | Jordan strings, tensor monodromy `N⊗1 + 1⊗N'` with its string lengths, monodromy filtration and purity | the tensor comparison of §0.7 rests on this |
| §1.5a | LocalGaloisDeformationRings §1.6 | yes, main | Fontaine–Laffaille deformation condition and its coefficient category | untouched citation |
| §1.5a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.9, R07.3.12–R07.3.17 | yes, main | tame inertia weights on simple objects; essential image, strongly divisible lattices, lattices of crystalline representations with weights in `[0, p−2]` | untouched citation |
| §1.5a | ArithmeticGaloisRepresentations §2.3 | yes, main | characters of inertia | untouched citation |
| §4.2 | DeligneWeightsAndPurity §§4.3, 7.15 | yes, main | as for §0.7 | untouched citation, written `Name:§§…` in code font |
| §4.2 | HilbertModularVarietiesAndShimuraCurves Layer R18.4 | yes, main | coefficient cohomology and finite-level comparisons | untouched citation |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer Layers R16.2, R17.4, R17.5 | yes, main | local classification and newvectors; cyclic and solvable base change; automorphic induction | untouched citation |
| §4.2 | ArithmeticGaloisRepresentations §§2.1–2.6 | yes, main | decomposition groups, Frobenius, Weil–Deligne adapter, local factors, monodromy filtration and purity | untouched citation |
| §5.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | as for §0.5 | untouched citation |

- Change since `7bbc75a`: 97 lines in four files. `PROGRESS.md` (+16), `STATUS.md`, `metadata.toml` (`core = true`, right for a `math.NT` roadmap in number theory) and 34 README lines all come from main; the README at this head differs from main's in 15 inserted and 17 deleted lines, the pull request's earlier change less the two AG2.P.2 edits of §§0.4 and 1.5a that main now has. No heading and no Lean declaration added or removed; 8 layers before and after.
- In-roadmap needs changed by main: §0.7 now needs §3.10 for the tensor identification and §4.2 needs §§0.7 and 3.10; §3.10's own *Needs:* (§§3.3a, 3.7 and suppliers) does not return to §0.7, and the section check reports no cycle.
- Cross-roadmap citations resolved: 4 section ids in changed lines (PhiGammaModulesAndIwasawaCohomology §§6.0, 6.1, 6.4a; LocalGaloisDeformationRings §1.6) and 5 in the pull request's own lines (AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4, AG2.0.15), each a heading of its README on main. The remaining supplier citations of the *Needs:* lines of the changed sections (§§0.4, 0.5, 0.7, 1.5a, 4.2, 5.2), 20 rows of the table above, were each opened on main at the cited heading.
- Pull request text: the counts "91 READMEs and 15 `Suggested.lean` files" and the one added record file were recomputed against main and hold; the entry for this roadmap is C01.
- Source locators: none newly checked; no source line changed since `7bbc75a` and none of the fifteen seeded targets lies in a changed passage.
- Dependency check: `depcheck: 108 roadmaps, 515 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- Filed text: none found.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity, as in the previous review; the pull request's own text in the folder did not grow, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_p` and classicality (last section). The two other open pull requests that change this roadmap conflict with this one in other folders' files, not in this folder; the ids two pull requests both add (ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) are not cited by this README.

Source independence: changed passages only: the lines changed since `7bbc75a` are *Needs:* and Dependencies citations, one guide paragraph and generated or progress files, with no source locator, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

Scope: mainstream mathematics — number theory; headlines in Deligne–Serre (Ann. Sci. ÉNS 7, 1974) and Carayol (Ann. Sci. ÉNS 19, 1986), read from the Numdam title pages; Kisin (J. Amer. Math. Soc. 21, 2008), from the AMS file; Skinner (Documenta Math. 14, 2009), from its EMS Press address. No cited author is the pull request's author; `Suggested.lean` is stated on Tau Ceti's newforms.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of fingerprint changes could not be made for this head, so the kinds the pull request's record file under `goals/fingerprint-changes/` gives were not checked.
- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read; as in the previous reviews.
- The description's tree-wide counts of altered fingerprints (2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed; they state nothing particular to this folder.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
