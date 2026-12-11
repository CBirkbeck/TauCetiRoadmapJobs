# Review of ShimuraCompactifications (pull request #4856 at e022175)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 236 changed lines since `d2ef351`. The two added sections (§7.35, §7.36), every added list line, their supplier citations as the suppliers stand at this head, the new [MP19] locators and the pull request's text were checked. The repairs of the previous review's route remarks on §7.36(e) are sound, but one finding remains: after `main` was merged, PadicHodgeTheory §8.4 is a different section, and §7.36's *Needs:* line, the Layer 7 Dependencies sentence and the supplier-contract entry still cite §8.4 for the absolute Hodge tensors, which are now §8.5. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §7.36 cites PadicHodgeTheory §8.4 for the absolute Hodge tensors in three places, but at this head §8.4 is the relative crystalline comparison and the statement used is §8.5

An implementer who follows the *Needs:* line of §7.36 is sent to a section that does not state what the route of (e) uses, and the supplier-contract entry describes §8.4 by a title it does not have. At this head PadicHodgeTheory's README has "### 8.4 Relative crystalline comparison over an absolutely unramified base" (proper smooth formal families over `W(κ)`, crystalline local systems) and "### 8.5 Absolute Hodge tensors under the de Rham comparison" (the comparison carries `t_p` to `t_dR` over a complete discretely valued field with perfect residue field), which is the statement the route of (e) needs; the route itself already says "(PadicHodgeTheory §8.5)" (line 3270). The three stale places are the *Needs:* line of §7.36 ("PadicHodgeTheory §§0.5 and 8.4", line 3297), the last sentence of the Layer 7 Dependencies ("PadicHodgeTheory §§0.5 and 8.4", line 3329) and the supplier-contract entry ("§8.4 (absolute Hodge tensors under the de Rham comparison, …)", line 4971).

The smallest change: write `8.5` for `8.4` in those three places. Nothing else in §7.36 depends on it.

## C01 — The description gives two numbers for the PadicHodgeTheory section that this roadmap cites

In the list of roadmaps cited for the first time by a supplier, the description says "PadicHodgeTheory, CrystallineCohomology and ReductiveGroupsPartII (ShimuraCompactifications, §§0.5 and 8.4, §CR.5.3 and §RG2.1.1, for §7.36 …)", while its paragraph on the other pull request that edits PadicHodgeTheory says the added section "is §8.5, and its citations in ShimuraCompactifications and ShimuraVarietiesPartII name §8.5". The head supports neither as written: one citation in this folder names §8.5 and three name §8.4 (R01). Once R01 is repaired the second sentence is true, and the first should read "§§0.5 and 8.5".

## C02 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over unchanged from the two previous reviews. PELModuliPartII on `main` still declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes (its §7 units whose *Needs:* lines name the gap), and the route of §7.35 does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers. Offered, not required.

## N01 — "the cone space of `Φ`" in §7.36(e) (line 3223) occurs nowhere else in the README; the space `U_1(ℝ)(−1)` of the parabolic of `Φ`, in which Layer 1 places the cone `C(X⁰,P_1)`, appears to be what is meant, and naming it so would let a reader match it to Layer 1

## Previous findings

The previous review, of `b503017`, had no finding. Its small corrections:

- C01 (rank of `E_G` bounded from one side only) — repaired: the route of (e) now gives the upper bound `rank E_G ≤ r` and the lower bound by the dimension count, "so `R_G^b` has dimension at most `δ−r+1`" and "at most one more than the rank spanned by the valuations of the torus characters", with [MP19], Lemmas 3.5.7 and 3.5.9, pp. 61 and 63.
- C02 (Steinberg's theorem unnamed) — repaired: "It has a `K₀`-point because `H¹(K₀,G)` vanishes … (Steinberg's theorem, ReductiveGroupsPartII §RG2.1.1)", with the section in the *Needs:* line, the Dependencies sentence and a supplier-contract entry, and named in the description.
- C03 (multichain generality of §7.35) — not repaired; stands as C02 above (not blocking).
- C04 (untouched text: missing *In Tau Ceti:* lines and the 8.5 restatement) — settled by `main`: items 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 carry *In Tau Ceti:* lines at this head and `Suggested.lean` no longer restates 8.5.
- N01 ("the cone space of `Φ`") — not repaired; stands as N01 above.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.36 *Needs:*, PadicHodgeTheory citation | headings of PadicHodgeTheory at this head and on `main` | §8.4 = relative crystalline comparison (formal families over `W(κ)`); §8.5 = absolute Hodge tensors, `t_p ↦ t_dR`; route cites 8.5, three list lines 8.4 | three citations stale | R01 |
| 7.36(e) route, `K₀`-point of the tensor torsor | `K₀=W(𝔽̄_p)[1/p]`, `G` connected reductive | characteristic 0, perfect, complete, residue field algebraically closed: RG2.1.1 gives `H¹(K₀,G)=1`; torsor nonempty by its `B_st`-point (MP19 3.4.1, p. 57) | true; input now named | none |
| 7.36(e) route, rank of `E_G` | improper label `r=0`; modular curve cusp `δ=1`, `r=1` | `r=0`: `dim R_G^b ≤ δ+1 = dim R_G`, fibre dim `≥1`, rank `≥0`. Cusp: `R_G^b=W`, dim `1 ≤ δ−r+1 = 1`; fibre `O_K[[q]]` dim `2 = r+1`; valuations of `q` span rank `1 ≥ 2−1` | both bounds consistent | none |
| 7.36(e) route against MP19 3.5.7, 3.5.9 | hypotheses side by side | 3.5.7: period map unramified, `dim R^sab_G ≤ d−d_wt+1`; 3.5.9: quotient domain `T` of `O_L[[Y_τ]]`, flat over `W`, meeting the open part: `d(T) ≥ dim T − 1`. README: `δ−r+1`; "integral closed subscheme, flat over `O_K`, … meeting the open torus", "at most one more than the rank" | agrees, with `d=δ`, `d_wt=r` | none |
| 7.36(e) route, fibre dimension | `dim R_G = δ+1` (flat over `W`, relative dimension `δ`) | `(δ+1) − (δ−r+1) + 1 = r+1` over a point with values in `O_K` | README's `r+1` correct | none |
| Supplier-contract entry for ReductiveGroupsPartII | RG2.1.1 as it stands | RG2.1.1: `L` complete or henselian for a discrete valuation, algebraically closed residue field, `H` connected reductive: `H¹(L,H)=1` (Steinberg; Borel–Springer when imperfect). Entry: same hypotheses | entry true | none |
| 7.35 and 7.36(a)–(d), statements | text at this head against the text the previous review read | identical line for line outside the route of (e), its locator list and its *Needs:* line | rows of the previous review (chain degrees `(p,p)` forced; Tate-curve graded ranks `1+0+1`; Siegel case tautological) stand | none |
| 8.55 (the one Lean statement; cited by the changed list line on SchemeAndStackFoundations) | elaborated signature | `IsProper`, `Flat`, `LocallyOfFinitePresentation`, `GeometricallyReduced`, `GeometricallyConnected` all in the signature; `T`, `U` explicit | no binder lost; file not changed by the pull request | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.35 | PELModuli M2.2–M2.3 | yes | yes (M2.3 at route level, as in the previous review) | headings re-resolved at this head |
| 7.35 | PELModuli M2.8 | yes | yes | |
| 7.35 | PELModuli M6.1–M6.4 | yes | yes | |
| 7.35 | ShimuraVarieties §P.1, 5.0, 5.13, 8.1, 8.2 | yes | yes | |
| 7.35 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes: Zarhin's trick | |
| 7.35 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | |
| 7.35 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes: rigidity over arbitrary bases | |
| 7.35 | SchemeAndStackFoundations Layer 1, §4.14 | yes | yes: Hilbert and Quot schemes | |
| 7.36 | PELModuli M2.8 | yes | yes | |
| 7.36 | ShimuraVarieties §P.1, §7.0i, 8.1 | yes | yes | |
| 7.36 | NeronModelsAndSemistableAbelianVarieties 3.13–3.14 | yes | yes | |
| 7.36 | NeronModelsAndSemistableAbelianVarieties §5.3 | yes | as a model only; (d) states the `K/K₀` case itself | README says so |
| 7.36 | PadicHodgeTheory §0.5 | yes | yes: semistable periods | |
| 7.36 | PadicHodgeTheory §8.4 (*Needs:*, Dependencies, contract entry) | yes | no: §8.4 is the relative crystalline comparison; the statement used is §8.5 | R01 |
| 7.36 | PadicHodgeTheory §8.5 (route) | yes (added by this pull request) | yes: `t_p ↦ t_dR` over complete discretely valued `K` with perfect residue field | |
| 7.36 | CrystallineCohomology §CR.5.3 | yes | yes | |
| 7.36 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | |
| 7.36 | AdicSpacesPartIII §R2.9 | yes | yes | |
| 7.36 | ReductiveGroupsPartII §RG2.1.1 | yes | yes: `H¹(L,H)=1`, hypotheses cover `K₀` | read in full at this head |
| 7.36 | AlgebraicModuliForArithmeticGeometry Layer 6; SchemeAndStackFoundations §§1.1, 1.8, Layer 4 | yes | yes | |

- Source locators checked against the text: 3 new ones in MP19 (3.4.1, p. 57, MP19 line 2747; Lemma 3.5.7, p. 61, MP19 line 2959; Lemma 3.5.9, p. 63, MP19 line 3027), printed pages read from the running heads; the other MP19, KPZ and Stacks locators of §§7.35–7.36 are unchanged from the text the previous reviews checked.
- Cross-roadmap citations resolved at this head: all 20 rows above by heading; PadicHodgeTheory §§8.4–8.5 and ReductiveGroupsPartII §RG2.1.1 read in full.
- Added list lines (15 entries as quoted to this review): each names only what §§7.35–7.36 cite or the roadmap that uses them, and each is true except the PadicHodgeTheory entry's section number and the same number in the Dependencies sentence (R01).
- Record: no heading, layer or declaration of the README at the merge base is removed or retitled; the change is §§7.35–7.36 and list lines; numbering of the existing units untouched (7.34 is followed by 7.35).
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: one `sorry` warning (line 42), nothing else.
- Headline and padding: the pull request changes no Lean declaration; the one stated theorem (8.55) is unchanged from `main`, and §§7.35–7.36 are not statable at the pins (no Shimura varieties or PEL moduli), as the module docstring says of Layer 7.
- The pull request's text: the table of new units lists "ShimuraCompactifications | §7.35, §7.36"; the Sources paragraph names the MP19 and Stacks locators of §7.36; the merge-order block places this pull request relative to the others touching the folder; the one inconsistency is C01.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups (scope), and by object PELModuliPartII, ShimuraVarietiesPartII, PadicHodgeTheory and ReductiveGroupsPartII. Chain-level Siegel moduli: this roadmap (§7.35; C02). Compactification, log Dieudonné crystals of degenerations and `π₀` of normalized Hodge-type models: this roadmap (§7.36). Absolute Hodge tensors under the de Rham comparison: PadicHodgeTheory §8.5. Steinberg's theorem over `K₀`: ReductiveGroupsPartII §RG2.1.1. Nothing else is shared; no id this README cites is dropped by an open pull request, and no open pull request conflicts in this folder.

Source independence: changed passages only; 3 further passages compared with 1 source (MP19): the torsor sentence of the route of (e) with 3.4.1, the two dimension bounds with Lemmas 3.5.7 and 3.5.9, the locator list; none shared beyond forced hypothesis lists (longest common run under ten words). The comparisons of the previous review for the rest of §§7.35–7.36 stand, that text being unchanged. Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models, with its local theorem and component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on MP19 pp. 3, 57–63 and 73.

## Not verifiable

- The fifteen targets of the seeded sample (0.2, 0.13, 0.14, 4.2, 6.6, 6.11, 7.4, 7.10, 7.28, 8.5, 8.11, 8.20, 8.35, 8.40, 8.45) lie in untouched text; none falls in the changed passages, and their locators were not opened in this review of the change.
- The proofs of MP19 Lemmas 3.5.7 and 3.5.9 were read; the dimension of the target of the period map (MP19 3.5.5) was taken from the statement of Lemma 3.5.7, not recomputed.
- [KPZ], Theorem 7.1.8, p. 74: not reopened; §7.35 is unchanged from the text the earlier reviews checked.

## Source issues

- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be that the quotient by the weight-zero step is, as A.1.10 uses it; affects nothing.

## For the human reviewers

- none
