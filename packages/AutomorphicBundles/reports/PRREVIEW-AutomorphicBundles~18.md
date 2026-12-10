# Review of AutomorphicBundles (pull request #5133 at 1d14962)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `1d14962`: the folder is unchanged, and this round reads the pull request's title and description against the head. Every sentence of the description that concerns this folder was checked against the diff from the merge base and holds; the one small correction of the previous review (the `Suggested.lean` of ShimuraCompactifications left unstated) is repaired in the description. No finding and no small correction; two format notes are carried, neither blocking. Two points are left for the human reviewers.

## N01 — Untouched text: the PadicPeriodRings range at lines 2606 and 6007 is wider than PadicHodgeTheory §0.1 names

"§§1.1–1.9, 2.1–2.8, 3.1–3.3" could read "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3". Either form is acceptable. Carried from the previous review.

## N02 — The Dependencies line of Layer 12 does not name H5.3, which the needs line of 12.25 cites

The needs line of 12.25 cites HilbertModularVarietiesAndShimuraCurves H5.3 directly, while the Layer 12 Dependencies line (line 5712) reads "HilbertModularVarietiesAndShimuraCurves H2, H3". The section is reached through 7.1 as well, so nothing is unowned; "H2, H3, H5.3" would make the two lines agree. Carried from the previous review.

## Previous findings

The previous report (of `1d14962`) had no finding (no R-numbered point). Its small correction and format notes at this head:

- C01 (description silent on ShimuraCompactifications' `Suggested.lean`) — repaired: the description now reads "`Suggested.lean` in AbelianSchemesAndArithmeticModuli and in ShimuraCompactifications" and has a paragraph on the removed restatement of 8.5.
- N01 (PadicPeriodRings range) — not repaired, untouched text: carried as N01.
- N02 (Layer 12 Dependencies and H5.3) — not repaired: carried as N02.

## Verified sound

The description against the head, sentence by sentence for this folder:

| Sentence of the description | What the head shows | Result |
|---|---|---|
| Four new sections 11.22, 12.24, 12.25, 12.26 with the titles of the table | headings at README lines 4248, 5284, 5418, 5625 with those titles; each is the last unit of its layer, before `### Examples`; 0 headings removed, 13 layers kept | holds |
| "the Layer 12 dependencies … widen … from §4.5 to §§3.1, 3.4, 4.5" | the one changed Dependencies line (5710) reads "AdelicAlgebraicGroups §§3.1, 3.4, 4.5" | holds |
| "12.24 cites SchemeAndStackFoundations 2.23a" as the one new citation between the four roadmaps | §2.23a at lines 5374, 5383, 5397 (all in 12.24) and in the supplier table; no added line cites A1.9, A6.39, 0.22, 0.23, 8.58, 8.59 or 2.23b; §2.23a exists in the pull request's SchemeAndStackFoundations (its line 6119) | holds |
| "12.25 cites AdelicAlgebraicGroups §§3.1 and 3.4 … and IntegralIwasawaTheory §9.3", not cited before | merge-base README: 0 occurrences of "AdelicAlgebraicGroups §3" and of "IntegralIwasawaTheory §"; on `main` §3.1 holds *Adelic Iwasawa decomposition and integration formula*, §3.4 *Finiteness of class numbers*, §9.3 the *Integral cusp-constant lifting* with `C_{p,k}(ψ,B)` | holds |
| IntegralIwasawaTheory and PadicFamilies removed from Downstream consumers; "neither cites AutomorphicBundles on `main`" | the entry now names AutomorphicPadicLFunctions, AutomorphicCongruences; both READMEs on `main` contain 0 occurrences of "AutomorphicBundles" | holds |
| "In 12.26 the level-group action is stated with its composition law and eigen-submodules but with no compatibility with products" | 12.26 states `H_{δδ′} = H_δ ∘ H_{δ′}` and `AF_{K′}(W, M)[ψ]`; no product statement in lines 5625–5694 | holds |
| "Every other section is a definition or is derived from the sections in its needs line" | the Source lines of 11.22, 12.24, 12.25, 12.26 (lines 4278, 5334, 5479, 5671) each read "none", with the derivation named | holds |
| Conflict with #3027 "in one hunk of the supplier contracts" | a trial merge with the local copy of that head (of 2026-11-25) gives one conflict region in this README, at the AdelicAlgebraicGroups contract entry | holds for that copy |
| No `Suggested.lean` change in this folder; "Every cited roadmap is on `main`" | diff of the folder: README only, 526 insertions, 6 deletions; the five roadmaps the added lines cite are all on `main` | holds |

Adversarial rows for statements the description cites:

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 12.26: `\|Δ\|·V[ψ] ⊂ N_ψV ⊂ V[ψ]` with `N_ψ = Σ_δ ψ(δ)⁻¹H_δ` | `f ∈ V[ψ]`; arbitrary `f`, `γ ∈ Δ` | `N_ψf = Σ ψ(δ)⁻¹ψ(δ)f = \|Δ\|f`; `H_γN_ψf = ψ(γ)Σ ψ(γδ)⁻¹H_{γδ}f = ψ(γ)N_ψf` | holds |
| 12.24 Check, `d = n` on `ℤ` (seeded target) | `B = ℚ`, `𝔽_ℓ`, `ℤ → ℤ/n` | `κ_d(B) = B[n]`: `ℚ[n] = 0`; `𝔽_ℓ[n] = 𝔽_ℓ` iff `ℓ ∣ n`; `κ_d(ℤ) = 0 → κ_d(ℤ/n) = ℤ/n` not onto | as stated |
| 12.24 Check, trivial `C_p` on `𝔽_p` | `ψ = 1` | `V[1] = 𝔽_p`, `N_1 = p = 0` on `V` | as stated; norm image ≠ invariants |

The rows for every other statement stand as in the previous review, of `1d14962`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.24 | SchemeAndStackFoundations §2.23a | yes, at this head of the pull request | yes: character eigenparts of modules, left exactness, filtered colimits | added by this pull request |
| 12.25 | AdelicAlgebraicGroups §3.1 | yes | yes | finiteness of the cusp set |
| 12.25 | AdelicAlgebraicGroups §3.4 | yes | yes: every linear algebraic group | finiteness of the cusp set |
| 12.25 | AdelicAlgebraicGroups §4.5 | yes | yes | already cited by Layer 12 |
| 12.25 | HilbertModularVarietiesAndShimuraCurves H5.3 | yes | yes | already cited on the base (8 occurrences) |
| 12.25 | IntegralIwasawaTheory §9.3 | yes | yes: `C_{p,k}(ψ,B)` as 12.25 describes it | comparison, not a need |
| 11.22, 12.26 | ShimuraCompactifications §§4.3, 4.10, 7.3; SchemeAndStackFoundations §1.22 | yes | as on the base | each already cited on the base |

- Folder unchanged since the previous review: 0 lines; no file changed outside the four roadmap folders of the pull request (the three-dot diff against `origin/main` lists 6 files, all in those folders).
- Seeded sample: of the fifteen targets only 12.24 lies in text this pull request adds; it has no source locator (its Source line says so) and its Checks were recomputed above. The other fourteen are untouched text.
- Cross-roadmap citations resolved this round: 9 (table above), on `main` or at this head.
- Record check: 0 headings removed, 0 layers removed or retitled, 0 Lean declarations removed.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 30 roadmaps, 163 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79; the three elaborated signatures show no lost binder.
- Overlaps: #3027 conflicts in this README (order stated in the description); #4628 and #4629 merge cleanly; the ids A6.39 and 0.22 that other pull requests also add belong to the reviews of those folders, and the description states the 0.22 renumbering.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; shared: Hilbert `q`-expansions and constant terms, owned by ShimuraCompactifications Layer 8 in the tame setting and by this roadmap (12.17–12.19, 12.25) at prime-to-`p` level with weights `(k, m)`, as the scope states; nothing else shared. IntegralIwasawaTheory §9.3 owns `C_{p,k}(ψ, B)`, cited by 12.25.

Source independence: changed passages only; the folder has no changed passage this round, so 0 passages compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds automorphic vector bundles and integral classical forms on Shimura varieties (Milne90, LanPEL, Diamond21–22); the new constant-term and level-eigenpart sections are inputs for group-ring-valued Hilbert forms (Silliman 2020, as cited by SchemeAndStackFoundations §2.23b and IntegralIwasawaTheory §9.3). Rests on the README's summary and references and on those two sections.

## Not verifiable

- The description's tool counts (84 dependencies dropped for cycles, 29 components, 463 unresolved references): not reproduced.
- The conflict with #3027 was tested against a local copy of that head dated 2026-11-25, not against its live head.
- The description's sentences about the other three folders were read only where this folder relies on them (§2.23a); each folder has a review of its own.
- The fourteen seeded targets in untouched text: not re-read in an incremental re-review.

## Source issues

- none

## For the human reviewers

- The description says the twelve sections were chosen by surveying an external Lean development on Hilbert modular forms (a public GitHub pull request). This folder adds README prose only and no Lean declaration, so nothing could be compared with it.
- IntegralIwasawaTheory (31st in the merge order) owns a Hilbert cusp geometry and constant-term lifting (§9.3) ahead of this roadmap (194th); the head keeps both modules and states their relation in 12.25. Whether one geometry should serve both is a question of ordering the two roadmaps.
