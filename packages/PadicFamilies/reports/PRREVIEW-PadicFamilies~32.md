# Review of PadicFamilies (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `3d2f4bb`: accepted, with no finding, no small correction and no format note. The pull request's own change is one sentence, the closing paragraph of §5.15, which now states the tame-level fact as the previous review offered; the other 66 lines are the text of `main`, merged into the branch, where §4.0 takes the finite-level modular zeta classes, their reciprocity and the single-form bounds from KatoEulerSystems, and every section those passages cite exists at this head and states what is used. The licence question of the previous review is left for the human reviewers.

## Previous findings

- The previous review, of `3d2f4bb`, raised no finding (no R-numbered point).
- Its C01 (the closing paragraph of §5.15 spoke of a "condition" the third bullet no longer states) — repaired: "In the proof of §5.12, `𝔫` being the prime-to-`p` part of the conductor of `χ` takes the place of `cond(χ) = 𝔫` in excluding tame oldforms." The repair introduces nothing new.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15 closing paragraph, the tame-level sentence | `F = ℚ`, `p = 2`, `χ = χ₋₇`; `p = 3`, `χ = ω⁻¹` | `χ₋₇`: conductor 7, `𝔫 = 7`, `𝔣_2 = 1`; a form old at 7 needs tame conductor dividing 1, `χ` has 7. `ω⁻¹`: `𝔫 = 1`, nothing to exclude | true; agrees with bullet 3, which states the same fact as a remark | none |
| §4.0.1 as a citation of KatoEulerSystems §0.0 | the classes §4.5 uses: `(M,N) = (1, Np^t)`, weight `k ≥ 2` | §0.0 defines classes for `M,N ≥ 1`, `M+N ≥ 5`, with moment maps and norm factors `1 − ℓ^(−r)A_ℓ + ℓ^(k−1−2r)B_ℓ` (`ℓ ∤ N`), `1 − ℓ^(−r)A_ℓ` (`ℓ ∣ N`) | §0.0 supplies the units, symbols, Chern classes, moments and norm relations that §4.5 names | none |
| §4.0.2 as a citation of KatoEulerSystems §§3a.3–3a.4 | `p ∣ M`; `p ∤ M`, `p ∣ N`; `p ∤ MN` | §3a.3: factors `1`, `1 − p^(−r)T′(p)⟨1/p,1⟩⁎`, and that plus `p^(k−1−2r)⟨1/p,1/p⟩⁎`: three operators, degrees 0, 1, 2; §3a.4 the eigenform formula | "its three Euler operators" and the single-form identities of §§4.5–4.6 are there | none |
| §4.0.3, family Euler-system bound (statement unchanged) and its Checks | a CM family; a height-one DVR with `ϖⁿ`, `n ≥ 1`, and with `0` | induced image: index-2 subgroup diagonalizable, complement of trace 0; `(1 P; 0 1)` has trace 2, so `P = 0`. `length(R/ϖⁿ) = n`; `R/0 = R` not torsion | both Checks true; the CM Check now points to KatoEulerSystems §4.4a, which carries the CM hypotheses | none |
| §4.6 Check, `L_M` for `M` finite free over `ℤ_p` | `M = ℤ_p` trivial | `M` unramified, so crystalline; PadicHodgeRegulators §8.8 defines the crystalline `L_V = (Mellin⁻¹ ⊗ 1)∘(1−φ)∘h_Iw⁻¹`; kernel `ℤ_p` as in the neighbouring Check | the re-pointed citation names the section that defines the regulator | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.0.1 | KatoEulerSystems §0.0 | yes, at this head and on `main` | yes: theta and Siegel units, the ordered Beilinson symbol, its Chern class, moment and norm relations | on `main`; later in the merge order (392 against 184), which a roadmap on `main` may be |
| §4.0.2 | KatoEulerSystems §§3a.3–3a.4 | yes | yes: two-index reciprocity with the three Euler operators; labelled classes and the eigenform formula | |
| §4.0.3 | KatoEulerSystems §§4.2b, 4.4–4.4a, 7.3a | yes | yes: non-torsion of the geometric zeta submodule; module structure; the height-one bound `length H² ≤ length(H¹/Z_geom) + length H²_loc`; the ordinary Selmer bound with good periods | CM hypotheses stated in §§4.4, 7.3a |
| §4.0.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6–8.7 | yes, on `main` | yes: twisting by finite-order characters, Rubin's hypotheses, the `Λ`-adic index of divisibility | merge order 113 |
| §4.0.3 | SelmerIwasawaCohomology §§3.1–3.2 | yes | yes: Iwasawa cohomology and Shapiro's lemma | merge order 93 |
| §3.0 and the supplier contracts | AlgebraicModularFormsAndSerreWeights §6.2 and R15.5 | yes, on `main` | yes: §6.2 attaches `ρ_{f,λ}` to eigenforms of weight `k ≥ 2`; that README says R15.5 names its Layer 5, Deligne–Serre eigenvalue lifting | re-pointed from §R15.5A.2, which that README maps to §6.2 |
| §4.6 and the supplier contracts | PadicHodgeRegulators §8.8 | yes, on `main` | yes: the crystalline Perrin–Riou regulator | merge order 357, on `main` |
| supplier contracts | KatoEulerSystems §§3.1, 3a.1–3a.4 | yes | yes: the modular filtration and dual exponential; the local symbol calculation, comparison of dual exponentials, reciprocity | |
| §5.15 | NoncommutativeAndEquivariantIwasawa §F.9 | yes, at this head | yes, as in the previous review; §F.9 follows §F.5 and names PadicFamilies §5.15 among its consumers | citation unchanged by the diff |

- Source locators checked against the text: none this round; the change adds or alters no locator of this roadmap (the Kato and Ochiai locators of the family bound in §4.0.3 are unchanged), and the seeded sample falls in no changed passage (§§4.5 and 4.8 change by one capital letter and not at all).
- Library declarations opened: none; `TauCetiRoadmap/PadicFamilies/Suggested.lean` is unchanged since `3d2f4bb`.
- Cross-roadmap citations resolved: 9 rows above, each at this head; neither KatoEulerSystems nor PadicHodgeRegulators cites PadicFamilies, so the new edges close no cycle.
- Record kept: against the merge base (`0d4c554`) the folder changes by 21 lines, one heading added (§5.15), none removed or retitled, no layer id changed. The shortening of §4.0 is the text of `main` at the merge base, not a change of this pull request; the heading of §4.0 keeps its former anchor on the line before it.
- Dependency check: `depcheck: 29 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else. The other automatic checks pass, apart from the two set aside below.
- Changes outside the folder: none beyond the 23 other roadmap folders the pull request owns, each with a review of its own.
- Overlaps: the pull requests that also change this README (#3027, #5417) merge cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none. SmoothRepresentationsOfLocalGroups §SR.5.4 is added both by this pull request and by #4856 (the second to merge renumbers its addition and its citations); PadicFamilies does not cite it. The description's sentences about PadicFamilies (the row for §5.15, §F.9 after §F.5, the 35 units in 16 roadmaps) are true at this head.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 consume §§5.10–5.13 and §5.15, which PadicFamilies owns; the finite-level modular zeta classes are owned by KatoEulerSystems and cited from §4.0).

Source independence: 1 passage compared with 1 source (changed passages only: the rewritten closing sentence of §5.15 against DKV §4, arXiv v1), nothing shared; largest share of linked citations Hida, 37; contents not compared (no layer added, removed or reordered).

Research link: §5.15 extends to `p = 2` and to characters ramified above `p` the Hilbert Hida families and Eisenstein localization that Dasgupta–Kakde–Ventullo (2018) use for the Gross–Stark conjecture; the other layers rest on Hida (1986, 1988), Emerton–Pollack–Weston (2006) and Kings–Loeffler–Zerbes (2017). From the README's citations, with DKV read.

## Not verifiable

- The Annals text of Dasgupta–Kakde–Ventullo that §5.15 cites was not read (arXiv v1 was, by an earlier review); the journal's equation numbers (50)–(51) and p. 857 were not seen.

Automatic checks set aside as false positives: the anchor on the line before the heading of §4.0 is the former anchor of a retitled heading, kept for links to it, and is already on `main`; the changes reported outside the folder all lie in roadmap folders that this pull request owns and that are reviewed separately.

## Source issues

- none

## For the human reviewers

- Licence: the README cites Dasgupta–Kakde–Ventullo through the Annals' free PDF on annals.math.princeton.edu (in `## References` of `TauCetiRoadmap/PadicFamilies/README.md`), a host this review could not classify; the arXiv v1 text (1605.08169v1) was read instead.
