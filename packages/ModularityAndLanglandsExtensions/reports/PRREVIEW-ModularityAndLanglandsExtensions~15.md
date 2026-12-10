# Review of ModularityAndLanglandsExtensions (pull request #4856 at 05cc492)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `cc01c42`. Checked: the new §3.34 against Mœglin–Renard's §4.2, Theorem 17.5, Proposition 17.6, Corollary 18.2, Proposition 18.3 and Remarque 18.4, its four Checks, its proof route, its supplier citations, and the two added list lines. The previous review's finding is repaired: §3.34 now defines `Wh_δ` as the source does, and a new Check pins the labelling on `SL₂(ℝ)`. No finding remains. There are one small correction (two steps of the proof route name no owner for their tools) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The proof route of §3.34 names no owner for the tools of two of its steps

An implementer following the route (line 1987) finds two steps whose tools are named only through the source. The first is that the global theta lift of the character is nonzero and square-integrable. In the proof of Mœglin–Renard's Proposition 17.6 (p. 41) this comes from the stable range `n≥2m`. The second is the "induction on the rank", which the source runs at the places other than the two being compared, using Kudla's filtration and Jacquet modules (proof of Theorem 17.5, p. 42). The needs line (line 1998) cites MetaplecticAutomorphicForms §5.6 only, which defines the lift and its convergence for an anisotropic group.

MetaplecticAutomorphicForms has units on these subjects: §3.9 (persistence and the stable range, stated there for nonarchimedean fields) and §3.12 (Kudla's Jacquet filtration). Naming the two tools in the route and adding the units that cover them to the needs line would complete it. The statement of §3.34 rests on the locator of Proposition 18.3 and is not affected.

## N01 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4, while the supplier contracts name only that roadmap's §F.2.5 and its Hodge-type loci in prose. A line naming §3.4 would match. This text is on `main` and the change does not touch it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.34, definition of `Wh_δ` | MR (4.1)–(4.2); `g=1`, `X_α=E₁₂` | README: `exp(Σx_αX_α)↦exp(2πiδΣ_{simple}x_α)`; MR: `χ_N=ψ_{ℝ,δ}(Σ_{α∈Δ}x_α)`, `ψ_{ℝ,1}=exp(2πix)` | agree | none |
| §3.34, class well defined for `g>1` | torus `diag(t,t⁻¹)` acting on simple root vectors | short roots scale by `t_i/t_{i+1}` (any sign), long root by `t_g²>0`: two classes, by sign on the long root | two classes, as stated | none |
| Check 4, `g=k=1`, `ψ=1⊕sgn⊕sgn` | `η₁=1,η₂=sgn`; `η₁=sgn,η₂=1` | first: `ε₁ε₂=δ`, `ε₂ε₃=1`, so `(1,δ,δ)`; second: `ε₁ε₂=ε₂ε₃=δ`, block `1` gets `1`, both `sgn` get `δ` | consistent under exchange | none |
| Check 4, genericity | `f(z+x)=Σa_ne^{2πin(z+x)}`; MR proof of Thm. 17.5, `m=n=1` | holomorphic limit: `ψ`-coefficients only for `e^{2πinx}`, `n>0`; MR: `δ=+1` gives the holomorphic limit with trivial character | agree: `π₁(1)^∗` is `Wh_1`-generic | none |
| §3.34, discrete-block formula vs MR Prop. 18.3 | `a_i=1,2,3`, `σ_i=±1` | `(−1)^{⌊σa/2⌋}`: `a=1`: `1,−1`; `a=2`: `−1,−1`; `a=3`: `−1,1` | matches `(−1)^{⌊δ_ia_i/2⌋}` | none |
| §3.34, case (2) products vs MR Cor. 18.2 | `s=0`, `a=k`; both parameters; `δ=±1` | first: `ε₁ε₂=(−1)^{⌊δk/2⌋}`, `ε₂ε₃=1` both sides; second: `δ(−1)^{k+1}` vs `(−1)^{(1+δ)/2+k}`: equal for `δ=±1` | agree | none |
| Check 1 | `a=1,2,3` | `⌊a/2⌋+⌊−a/2⌋`: `−1`, `0`, `−1` | true | none |
| Check 2 | `g=k=2`, `ψ=1⊕δ₁⊠R[2]` | `σ₁=δ`, `⌊2δ/2⌋=δ`, value `−1`; product one gives `−1` on block `1` | true | none |
| Check 3 | dimension count | case (2): `2Σa_i=2k−2a`, `σ′=(−1)^{k−a}δ`; case (3): `(−1)^{k−a−1}δ`; MR Rem. 18.4(ii) the same | true | none |
| Proof route of §3.34 | MR Thm. 17.5, Prop. 17.6, Lemma 17.1, §18 | Howe lift for `ψ_{ℝ,1}` of the trivial character of `O(2m,0)` is `π_n(m)^∗`; product formula `∏_vε_{i,v}=1`; reduction to `m=n=1`, tempered | matches; two tools unowned | C01 |
| Consumer line 2827 | LevelOneAutomorphicFormsForClassicalGroups §§3.9, 3.11, 3.12 | their needs lines (1043, 1076, 1091) each cite "§§3.22 and 3.34" | true | none |
| Supplier line 3021 | MetaplecticAutomorphicForms §5.6 | heading "5.6 Global theta lift" on `main`; allows anisotropic `H` | true, names only what §3.34 cites | none |
| Headline §4.34 `satoTate_elliptic` (unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.34 | ModularityAndLanglandsExtensions §3.17 | yes | yes: localizations and the product condition `∏_v⟨·,π_v⟩=ε_ψ` | same roadmap |
| §3.34 | ModularityAndLanglandsExtensions §3.22 | yes | yes: membership of `π_g(k)`, branches (i)–(ii), `a(ψ_u)∈{2(g−k)+1, 2(g−k)+3}` | same roadmap |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes, unchanged from `main` | yes: local packets of split symplectic groups with pairings defined by the endoscopic character relation | the Whittaker dependence enters through its §2.5 Whittaker-normalised transfer factors |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes, unchanged from `main` | yes: the global multiplicity formula with `ε_ψ` | |
| §3.34 | MetaplecticAutomorphicForms §5.6 | yes, unchanged from `main` | yes: the global theta lift, convergent for anisotropic `H` | nonvanishing and square-integrability are not there: C01 |

- Previous review's remarks. R01 (`Wh_δ` undefined): repaired; the statement now reads "the class of the character `exp(Σ_{α>0}x_αX_α)↦exp(2πiδΣ_{α simple}x_α)` of the unipotent radical of the Borel subgroup of the standard pinning" with the locator §4.2, (4.1)–(4.2), p. 13, and the fourth Check pins the labelling. C01 (global argument missing): repaired; the route now globalises, lifts and applies "the product formula over all places that Arthur's multiplicity formula gives", and the needs line cites ET §11.0h and MetaplecticAutomorphicForms §5.6. N01 (two meanings of δ): repaired; the signs are `σ_i` and `σ′`. N02 (LocalGaloisDeformationRings §3.4): not repaired, untouched text: N01 above.
- Source locators checked against the text: 9 in moeglin-renard-2018. §4.2 (4.1)–(4.2), p. 13 (lines 682–712); Lemma 17.1, p. 40 (line 2171); Theorem 17.5 and Proposition 17.6, p. 41 (lines 2199–2214) with the proof on pp. 41–44; Proposition 18.1 and Corollary 18.2, pp. 44–45 (lines 2393–2417); Proposition 18.3 and Remarque 18.4, p. 46 (lines 2440–2449). The printed page numbers were read from the page feet.
- Cross-roadmap citations resolved: 3 supplier sections (ET §§11.0g, 11.0h; MetaplecticAutomorphicForms §5.6) and 3 consumer units at this head.
- Library declarations opened: none; the change adds no Lean declaration and `Suggested.lean` is unchanged.
- The automatic checks all passed on this head. Elaboration of `Suggested.lean`: the only warning is the `sorry` at line 65. The dependency check printed `depcheck: 30 roadmaps, 182 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: EndoscopicTransferAndUnitaryTraceComparison (161) and MetaplecticAutomorphicForms (163) < this roadmap (270) < LevelOneAutomorphicFormsForClassicalGroups (404).
- Record: the 6 layers at the merge base are kept with their titles. One heading is added, §3.34, after §3.33 at the end of Layer 3; no existing unit is renumbered. The two grown list lines each append one sentence; neither states, proves, instructs or changes an old entry.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text. The README flags no locator as unverified.
- Pull request's text: its sentences about this folder (one new unit, §3.34; Mœglin–Renard's Proposition 18.3; the consumer's citations) agree with the head. Duplication: on `main` and at this head only this README and its consumer cite that proposition; §3.22 calls the packet character "separate", so §3.34 is its one owner.

Downstream use: LevelOneAutomorphicFormsForClassicalGroups §§3.9 and 3.11–3.12 (packet characters in cases (I) and (H)), 5 clauses: `ψ` and `π_g(k)∈Π_ψ` → §3.22; `π_g(k)^∗∈Π_ψ` → §3.34; the Whittaker class `Wh_δ` → §3.34 (defined, with a Check); values on discrete blocks and products on the unipotent pairs → §3.34; packets and pairings → ET §11.0g.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared (none states packet characters of lowest-weight modules of `Sp_{2g}(ℝ)`). The other open pull requests listed as changing this pull request's folders conflict in other roadmaps' files, not in this folder.

Source independence: changed passages only; 7 passages compared with 1 source (the definition of `Wh_δ`, the discrete-block formula, the unipotent products with the `a=1` remark, the proof route, Checks 1, 3 and 4, against moeglin-renard-2018 pp. 13 and 40–46), none shared beyond formulas and the forced description of the function on blocks; largest share in the changed text moeglin-renard-2018, 7 of 7 locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, read here.

## Not verifiable

- The case (3) formulas of §3.34 were checked against Mœglin–Renard's statement only; Corollary 18.2's unipotent parameters all fall in case (2), so they could not be recomputed from it.
- The quoted copy of the pull request's description stops inside its list of declared gaps; the rest of the description was not compared with the head.
- The text of MetaplecticAutomorphicForms §3.12 was not read; C01 names it by its heading only.

## Source issues

- **Misprint** in moeglin-renard-2018 at the paragraph before Proposition 18.3, printed p. 45: the source says ε₁ and ε₂ are values of the character of `π_n(m)`; it should be the character of `π_n(m)^∗`, as for ε₃ and as Corollary 18.2 requires; affects nothing.

## For the human reviewers

- none
