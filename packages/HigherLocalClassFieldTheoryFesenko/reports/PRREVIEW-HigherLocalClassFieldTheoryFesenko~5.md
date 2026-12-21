# Review of HigherLocalClassFieldTheoryFesenko (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, and this round read the pull request's title and description against it: every sentence about this roadmap (its layers, the restriction to odd `p` in mixed characteristic of dimension `n ≥ 2`, the supplier list, the Lean sentence, the sources note) agrees with the head. One format note is carried from the previous review, not blocking; there is no small correction. The question for the human reviewers is unchanged: this roadmap and HigherLocalClassFieldTheoryKato each construct a reciprocity map for the same fields, with their comparison in no roadmap.

## N01 — In the route of 5.2, "in the order of the exponents" does not say which way the triangular system is solved

In the route paragraph of 5.2 (line 848), the value of `t^{−j}` on the basis symbol of exponent `i` is nonzero only when `j = k·i` with `k ≥ 1`, so the coefficient of `t^{−i}` in `w` is determined after those of `t^{−ki}`, `k ≥ 2`: multiples first. For each `i` only finitely many multiples `ki` occur, so the recursion is well founded. A clause such as "starting from the multiples `ki`, of which finitely many occur for each `i`" would let an implementer see that.

## Previous findings

The previous review, of this same head, had no finding and no small correction; its one format note is accounted for here.

- N01 — not repaired: 5.2 still reads "Solving the triangular system of the values of 2.5 term by term, in the order of the exponents, gives `w ∈ F` with `χ = P_1(w, ·)`". Carried above as a format note.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `iInf_openSubgroup_finiteIndex_units_eq_bot` (the statement the description's Lean sentence cites) | `F = ℚ_p`; `F = 𝔽_q((t))`; `x = π^a u` | subgroups `⟨π^k⟩·U^(m)` are open of finite index; `x` in all of them forces `k ∣ a` for all `k`, so `a = 0`, and `u ∈ ⋂ U^(m) = 1` | true; a sanity case as the description and docstring say | none |
| Description: "`p > 2`" for Vostokov's map and "from 2.7 on" | symbol property `V(a, a)`; sections 2.1–2.6 against 2.7–5.5 | `V(a, a)` is `2`-torsion, zero only for odd `p`; 2.1–2.4 carry no parity hypothesis, 2.7, 2.8, 5.3, 5.4 carry `p > 2` or `n = 1` | description agrees with the Conventions and the scope section | none |
| Description: supplier list | each named section against the `*Needs:*` lines and the supplier contracts | Foundations §§0.1–0.6, 1.1–1.2, 2.3; K2SymbolsBrauer §§5.4, 9.11, 9.16, 9.17, 10.24; KTheoryFiniteLocalFields §§3.0, 3.0a, 3.5, 6.10; ProfiniteCohomology Layers 10, 12; FunctionFieldArithmetic §§3.1, 4.2, 4.3; ClassFieldTheory §7.3; FormalLaurentPuiseux L2–L3: all present at the head, none extra | agrees | none |

The rows for the other statements stand as in the previous review, of `ec5c0ab`; the folder has not changed since.

- Pull request text: the title, the opening list, the section on this roadmap (five layers, the `p = 2` paragraph, suppliers, Lean), the sources note on 5.2 and the checks sentence were each read against the head; no sentence is contradicted and no change to this folder is left unstated (a new roadmap, 49 headings and one Lean declaration added, none removed).
- Elaborated signature: `∀ (F : Type) [Field F] [ValuativeRel F] [TopologicalSpace F] [IsNonarchimedeanLocalField F], ⨅ U, ⨅ (_ : (↑U).FiniteIndex), ↑U = ⊥`; no binder lost. Elaboration of `Suggested.lean`: the `sorry` warning only.
- Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The supplier-gap check and the text scanners pass; the targeted build passes.
- Cross-roadmap citations: none found nowhere; no open pull request drops an id this roadmap cites; FunctionFieldArithmetic, K2SymbolsBrauer, KTheoryFiniteLocalFields, FormalLaurentPuiseux and ClassicalArithmeticCompletion are on main.
- Changes outside the folder: none beyond the pull request's own five other folders and its fingerprint-change record.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read KTheoryFiniteLocalFields, FunctionFieldArithmetic, LocalAnabelianGeometryPartII, LocalFieldsRamification, NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin as in the previous review; nothing changed, nothing shared beyond what that review records: the reciprocity map of higher local fields is owned here on `K_n^top(F)` and by HigherLocalClassFieldTheoryKato on `K_n(F)` (see the human reviewers' section).

Source independence: changed passages only; the folder has no changed passage, so no passage was compared again; largest share Fesenko 2000a, about 20 of 74 bracketed citations, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline theorems are the higher local class field theory of Parshin (1984), Kato (1979–1982) and Fesenko (1991–2001); Fesenko 2001 Remark 5 to §4.7 and Fesenko 2000c §10.5 state the kernel of the reciprocity map and the existence theorem as proved here. Rests on the sources read.

Scope: mainstream mathematics — *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), sections 1, 6, 7, 8, 10 (series, volume and pages printed on each arXiv copy); Fesenko, Algebra i Analiz 13 (2001) and St. Petersburg Math. J. 3 (1992), as the monograph's reference lists give them; no source is the pull request author's.

## Not verifiable

- Parshin 1984, Vostokov 1985, Fesenko 1991a and 1991b, Kurihara 1998, Beliaeva–Vostokov 1998, Serre's *Local Fields* XIV and Bloch–Kato Theorem (5.12): as in the previous review; nothing changed that rests on them.
- The description's generated dependency block names FunctionFieldArithmetic as a supplier still open; that roadmap is on main. The block is generated by a tool and was not reviewed.

## Source issues

- none

## For the human reviewers

- This roadmap (lines 979–981) and HigherLocalClassFieldTheoryKato each construct a reciprocity map named `Ψ_F` and an existence theorem for the same fields; both say the comparison is in no roadmap. Whether that is acceptable is yours to decide.
