# Review of ShimuraCompactifications (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 236 changed lines since `b7f7393`. The change is the two new sections 7.35 (Siegel moduli at lattice-chain level) and 7.36 (connected components of normalized Hodge-type models) with the entries they add to the Layer 7 dependencies, the downstream consumers, the supplier contracts and the references; its statements, routes, Checks, 28 supplier citations and source locators were checked, and line for line it is the change the previous review read, the difference since then being the merge of `main`. No finding; one small correction and one format note, both carried over and neither blocking, and nothing is left for a human to decide.

## C01 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over. PELModuliPartII on `main` (§ on the RSZ moduli, lines 1345–1353) still declares `gap:bad-prime-projectivity` on ShimuraCompactifications: quasi-projectivity of PEL moduli with a polarized lattice multichain at bad primes. The route of §7.35 (forget to one member, Zarhin's trick, finiteness over principally polarized moduli, a relative Hilbert scheme for the other members) nowhere uses that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers. Offered, not required.

## N01 — Untouched text: `README.md`, the *Needs:* line of 7.3 (line 2361) lists its SchemeAndStackFoundations sections out of order

Carried over. The list reads "§§1.14a, 1.6, 1.20, 1.21 and 1.22"; "§§1.6, 1.14a, 1.20, 1.21 and 1.22" is the supplier's order. For a separate pull request.

## Previous findings

- The previous report had no finding (R).
- C01 (multichain generality of §7.35) — not repaired; stands as C01 above (not blocking).
- C02 (unstated conflict with #6292) — deferred (D02); see below.
- N01 (order of sections in the *Needs:* line of 7.3) — not repaired; it lies in untouched text and stands as N01 above (not blocking).

## Deferred findings

- D01 — stands
- D02 — resolved: #6292 is on `main` and this head has merged it; the AbelianSchemesAndArithmeticModuli contract entry keeps both its A-sections and this pull request's sentence.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.35 representability and hyperspecial case | chain `p^nΛ`, `Λ` self-dual; `dim V=2` Iwahori chain; a member with `Λ^∨/Λ≅(ℤ/p)²` | hyperspecial: `[Λ^∨:Λ]=1`, chain is one `A`, M2.8 moduli. Iwahori: `Λ₀` self-dual, extra datum a subgroup of order `p`. Paramodular: degree `p²`, a square as M6.4 requires | consistent | none |
| 7.35 Check 2 (`Γ₀(p)`) | supersingular point, neat `K′^p` | special fibre: two copies of the level-`K′^p` curve meeting at supersingular points; local ring `W[[x,y]]/(xy−p)`, whose special fibre `k[[x,y]]/(xy)` is a node, so not smooth over `W` | true | none |
| 7.36(b) Stein factor | `S=B`; `S=B⊔B`; `Spec O[t]/(t²−ϖ)` | ranks 1 and 2, both étale; third: fibre `k[t]/(t²)` non-reduced, `f_*O` ramified, excluded by hypothesis. Stacks 0A1C = Theorem 76.36.5, 0E0D = Lemma 76.36.9 (opened) | true | none |
| 7.36(c) components over `O_{F_w}`, `O_Ĕ` | Siegel, `dim V=2`, level `n=5`, `p=11`; finite étale algebra over a henselian DVR | `11≡1 mod 5`: `ℤ_(11)[ζ₅]` connected (1), `𝔽₁₁[ζ₅]=𝔽₁₁⁴` (4), `ℤ₁₁[ζ₅]=ℤ₁₁⁴` (4), `ℚ₁₁[ζ₅]` (4). Over localization 1≠4; over completion 4=4=4 | true as stated over completions; fails over the localization, as the README says | none |
| 7.36(c) last sentence | connected noetherian scheme with local rings domains | connected + locally integral ⇒ irreducible; residue field of `O_Ĕ` algebraically closed, so geometric = actual special fibre | true | none |
| 7.36 Check 3 (reducedness) | `S=Spec O[t]/(t²−ϖ)`, `F_w=E_v(√ϖ)`, `π²=ϖ` | generic: `(t−π)(t+π)`, `π≠−π` in characteristic 0, 2 components; special: `k[t]/(t²)`, 1 component | true | none |
| 7.36 Check 1 | Siegel datum, `K=K′` | `π₀` of the geometric generic fibre `ℚ^×_{>0}\𝔸_f^×/ν(K′)`; smooth model with (c) gives the same in the special fibre | true | none |
| 7.36(d) weight filtration | graded pieces 0, 1, 2 | ranks `rk Y`, `2·dim B`, `rk X`; total `2·dim A` when `rk X=rk Y=t`, `dim B=g−t`: `2t+2(g−t)=2g` | consistent with `H¹_dR` of rank `2g` | none |
| 8.55 (the one Lean statement; untouched) | elaboration at this head | one `sorry` warning, line 46; no other message | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.35 | PELModuli M2.2–M2.3 | yes | yes | adelic neatness; no automorphisms at neat level |
| 7.35 | PELModuli M2.8 | yes | yes | principally polarized Siegel moduli |
| 7.35 | PELModuli M6.1–M6.4 | yes | yes | M6.4: degree `d²` stack of finite type over `ℤ`, space at level |
| 7.35 | ShimuraVarieties §P.1 | yes | yes | pure data |
| 7.35 | ShimuraVarieties 5.0 | yes | yes | rational polarized Siegel moduli |
| 7.35 | ShimuraVarieties 5.13 | yes | yes | Siegel canonical model |
| 7.35 | ShimuraVarieties 8.1 | yes | yes | canonical level tower |
| 7.35 | ShimuraVarieties 8.2 | yes | yes | right translations |
| 7.35 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | relative Zarhin's trick |
| 7.35 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | Néron–Ogg–Shafarevich; isogeny invariance with descent from the henselization |
| 7.35 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes | rigidity over arbitrary bases |
| 7.35 | SchemeAndStackFoundations Layer 1 | yes | yes | algebraic spaces |
| 7.35 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes, noetherian base: the moduli of `A_Λ` is of finite type over `ℤ_(p)` |
| 7.36 | PELModuli M2.8 | yes | yes | |
| 7.36 | ShimuraVarieties §P.1 | yes | yes | |
| 7.36 | ShimuraVarieties §7.0i | yes | yes | absolute Hodge tensors with family form |
| 7.36 | ShimuraVarieties 8.1 | yes | yes | |
| 7.36 | NeronModelsAndSemistableAbelianVarieties 3.13–3.14 | yes | yes | Raynaud extension, polarized uniformization |
| 7.36 | NeronModelsAndSemistableAbelianVarieties §5.3 | yes | yes | comparison over `p`-adic fields; 7.36 says its own is over extensions of `K₀` |
| 7.36 | PadicHodgeTheory §0.5 | yes | yes | `B_st` |
| 7.36 | PadicHodgeTheory §8.5 | yes (this pull request adds it) | yes | perfect residue field, covers `K/K₀` |
| 7.36 | CrystallineCohomology §CR.5.3 | yes | yes | log crystalline site and crystals |
| 7.36 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | Dieudonné crystal |
| 7.36 | AdicSpacesPartIII §R2.9 | yes | yes | Berthelot-type generic fibre on locally noetherian formal schemes |
| 7.36 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | `H¹(L,H)=1`, complete, algebraically closed residue field, connected reductive |
| 7.36 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes | yes | Artin approximation |
| 7.36 | SchemeAndStackFoundations §§1.1, 1.8 | yes | yes | descent and étale-local properties, from which the relative normalization is derived |
| 7.36 | SchemeAndStackFoundations Layer 4 | yes | yes | §4.9 Stein factorisation |

- Source locators checked against the text: 12 in MP19 (Theorem 1, p. 3; Proposition 1.3.5, p. 14; Propositions 1.4.8 and 1.4.10, p. 18; Corollary 3.3.9, p. 56; Theorem 3.4.3, p. 57; Lemmas 3.5.7 and 3.5.9, pp. 61 and 63; Theorem 4.1.5, p. 71; Corollary 4.1.11, p. 73; §§3.5–3.7, 4.2 and A.1–A.2 by the contents, pp. 59, 65, 67, 74, 89, 94), printed pages read from the running heads (MP19 lines 117, 623, 652, 845, 867, 2722, 2770, 2959, 3027, 3406, 3479, 3497); 2 Stacks tags opened.
- Cross-roadmap citations resolved at this head: 28 rows above, all found.
- Added list lines (the Layer 7 dependencies, the consumer entry, eight grown contract entries, three new contract entries, two references): each names only sections that 7.35 or 7.36 cites, with a descriptive gloss that matches the cited heading; none carries a statement, a proof, an instruction or a change to an old entry. ShimuraVarietiesPartII cites §§7.35, 7.36 and 7.36(d) as the consumer entry says.
- Record: no layer, heading or item removed or retitled; ids 7.1–7.34 untouched; 7.35–7.36 stand after 7.34 and before the layer's Examples. `Suggested.lean` is `main`'s.
- The pull request's text: its sentences on ShimuraVarietiesPartII and on §§7.35–7.36 agree with the head. Changes outside the folder: only the fifty other roadmap folders the pull request owns.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: one `sorry` warning, nothing else.
- Padding probe and downstream-use line: not repeated; the Lean file is unchanged against `main` and the change adds no headline. Downstream use: ShimuraVarietiesPartII §4.7 (irreducible special fibres of components), 3 clauses: `N` as normalization in M2.8 → 7.36 preamble; bijections on `π₀` over `O_Ĕ` → 7.36(c); locally integral ⇒ irreducible → 7.36(c) last sentence.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and AbelianSchemesAndArithmeticModuli (scope); nothing shared by the changed passages. PELModuli M4.5–M4.6 owns normalizations at higher `p`-level for a fixed lattice, not the chain moduli of 7.35; no other roadmap states MP19's Corollary 4.1.11 or the log Dieudonné crystal. No cited id is dropped by an open pull request; #5417 merges cleanly.

Source independence: changed passages only; 7 passages compared with 2 sources (MP19 at Theorem 1, Proposition 1.3.5, Corollary 4.1.11 with its proof, Lemmas 3.5.7 and 3.5.9, Theorem 4.1.5; Stacks 0E0D), none shared beyond the formulas; KPZ not read. Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models with its component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on MP19 pp. 3 and 73.

Scope: mainstream mathematics — §7.36 is stated in Madapusi Pera, Ann. Sci. Éc. Norm. Supér. 52 (2019) (known venue; arXiv v6 read); §7.35 in Kisin–Pappas–Zhou, Forum Math. Pi (arXiv 2409.03689 lists it as to appear there) and classically in Rapoport–Zink. No cited author is the pull request's author.

## Not verifiable

- KPZ, Theorem 7.1.8, p. 74 of the publisher PDF, and the volume and article number "14 (2026), e14": the text was not read; only the arXiv listing (venue: to appear in Forum Math. Pi) was opened.
- The fifteen targets of the seeded sample lie in untouched text that the change does not affect; their locators were not opened in this review of the change.

## Source issues

- **Error** in MP19 at Corollary 4.1.11, p. 73: the source says the maps on connected components are bijections over the localization of `O_F` at `w`; it should be over the completion (or henselization), since for the Siegel modular curve of level 5 at `p=11` the counts are 1 and 4; affects a stated result.
- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be the weight-one graded piece, the Dieudonné crystal of the abelian part, as A.1 uses it; affects nothing.

## For the human reviewers

- none
