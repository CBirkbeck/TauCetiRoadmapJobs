# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 53c2e8d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `edc08cd`. Both findings of the previous report are repaired: the decay of every smooth vector in §4.8 (3) now rests on Arthur's truncation estimate, read at its locator, and the route of §4.8 (1) now states admissibility correctly. No finding remains; there are two format notes, neither blocking, and the two points for the human reviewers stand.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars (`Res_{F/ℚ}G` has the same adelic points, `F`-characters, Siegel sets and heights), so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator would tell an implementer which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here if it is special to this roadmap.

## Previous findings

- R01 — repaired: "A cuspidal function is its own Arthur truncation … so Arthur's truncation estimate bounds `sup_{g∈𝔖}‖g‖^N|φ(g)|` … by finitely many derivative seminorms of exponent `N₀`"; ALS.F.6 is now cited for compact-finite vectors only.
- R02 — repaired: "a smooth representation of `∏_{v|∞}G(F_v)` in which each `K_∞`-type occurs with finite multiplicity" (route of §4.8 (1)).
- C01 — repaired: the clause on restriction to a closed subgroup `H` is gone; (3) now ends with the general bound for cuspidal functions of a fixed piece of `T_sm([G])`.
- C02 — repaired: the description's row reads "§§2.10–2.14, 2.17, 2.18, 2.21, 2.23, 2.24, 2.26, §4.7, §4.8, §6.9, §7.8" and says of GanGrossPrasadUnitaryGroups that it "declares no supplier gap".
- N01 — repaired: "real (in the real form `i𝔱_{M,0}^*⊕𝔞₀^*` of §2.10 for `P=G`, on which the roots are real)"; §2.10 defines that real form in the same words.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again above as N02.
- N03 — repaired: "(3) is trivial, a Siegel set of `GL₁(𝔸)^1` being compact".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.8 (3), general bound for cuspidal `φ` in a fixed-`J`, `N₀` piece of `T_sm([G])` | Arthur Prop. 13.2(b) with `Ω` a point; `Λ^T` on a function with zero proper constant terms | (13.5) = `sup_{𝔖¹}‖x‖^N|Λ^Tφ|` ≤ (13.6) = `sup_y‖y‖^{−N₀}Σ_i|X_iφ(y)|`; `Λ^Tφ` = the `P=G` term = `φ` | holds; matches the seminorms named in (3) |
| §4.8 (3) route, level-`J` vectors of `π^∞` lie in one piece | two globalizations of one Harish-Chandra module, both mapping to `L²_loc` | maps agree on the dense compact-finite vectors, target Hausdorff, so the §2.7 extension is the identity of functions; §3.1 piece `A∞(G)^J[I]` is Fréchet | route sound |
| §4.8 (3), negative control | constant function on `[SL₂]` | Borel constant term = 1 ≠ 0, so `Λ^Tφ ≠ φ`; no decay | cuspidality needed; Check 2 true |
| §4.8 (1) route, finite multiplicity | `SL₂/ℚ`, `π ∋ Δ`, level `SL₂(ẑ)` | `SO(2)`-types 12, 14, 16, …, each of multiplicity 1 | new clause true |
| §4.8 Check 1, `GL₁` | `GL₁(𝔸)^1 = F^×·C` with `C` compact | no split torus direction in `GL₁(𝔸)^1`, Siegel set = compact `ω`; `sup|χ| = 1` | "trivial" is right |
| §2.18, "real" for `Λ` | `GL₂(ℝ)`, `D_k⊗|det|^{it}`, `t ≠ 0`; `D_k` | central part `it` lies in `i𝔞₀^*`, outside `i𝔱₀^*⊕𝔞₀^*`: excluded; `D_k`: `Λ` real on roots and centre: included | the clause now decides the case |
| Description row for this roadmap | headings added against `main` | 15 added; row lists the same 15, §4.8 included | agrees |

Rows for untouched statements stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.8 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | constant terms `f_P`, cuspidality, cusp forms; no longer used for decay of non-`K_∞`-finite vectors |
| §4.8 | AdelicAlgebraicGroups §2.2 | yes | yes | homogeneous and quotient integration |
| §4.8 | AdelicAlgebraicGroups §3.4 | yes | yes | adelic Siegel sets |
| §4.8 | AdelicAlgebraicGroups §3.5 | yes | yes | heights and their comparison on Siegel sets |
| §4.8 | NoncommutativeGeometry N1.Tensor | yes, on `main` | yes | completed projective tensor over ℝ or ℂ |
| §2.18 | RootSystems Layer 4 | yes | as in the previous review | *Needs:* line unchanged |

- Source locators checked against the text: 1 (Arthur, Proposition 13.2(b), printed p.71, `arthur-intro-trace-formula` lines 4011–4036; `Λ^Tφ = φ` for cuspidal `φ` at line 3838; uniform temperedness at lines 4004–4008). The README's reference entry for Arthur already gives §13, pp.69–71. Seeded sample: none of the fifteen targets lies in a changed passage.
- Library declarations opened at the pin: `TauCeti/Analysis/Normed/Module/PiTensorProduct/Projective/Completion.lean` exists.
- Cross-roadmap citations resolved: the six of the table; GanGrossPrasadUnitaryGroups cites §4.8 for "completed smooth factorization, local pairings and uniform decay", which the head still states.
- Internal citations of the changed text: §0.4 (pieces of fixed level and exponent with derivative weighted-supremum seminorms), §2.7 (Casselman–Wallach globalization), §2.10 (the real form), §3.1 (`A∞(G)^J[I]` as the SAF globalization): each states what is used.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the file is unchanged.
- Record check: no heading added, removed or retitled since `edc08cd`; 15 headings added against `main`, none removed.
- Title and description read in full as they stand on the pull request: the row for this roadmap and the GanGrossPrasadUnitaryGroups paragraph agree with the head.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here.

Source independence: changed passages only; 2 passages compared with 1 source (the route of §4.8 (3) and the general bound of (3) against Arthur §13), none shared beyond the formula; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- The description's totals (139 declarations, 106 new units, 27 supplier and 28 consumer roadmaps, 34 contracts of GanGrossPrasadUnitaryGroups) were not recounted; only the entries on this roadmap were compared with the head.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
