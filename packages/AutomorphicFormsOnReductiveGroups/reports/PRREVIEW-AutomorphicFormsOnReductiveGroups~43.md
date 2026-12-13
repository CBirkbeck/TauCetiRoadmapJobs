# Review of AutomorphicFormsOnReductiveGroups (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 51 lines changed since `61d121e` found no finding. The change replaces the two supplier gaps by citations of CompactGroupsPartII §2.1 and LieHighestWeight §9.2 and the two unresolvable lattice names by the pinned ones; every new citation and every new declaration name resolves and states what is used. Two small corrections and two format notes remain, none blocking: the pinned Tau Ceti now proves the one theorem of `Suggested.lean`, and one pointer to "ModularForms Layer 8G" is left. One point is left to the human reviewers, as before.

## C01 — The pinned Tau Ceti already proves §2.1's locally convex density theorem, so the one statement of `Suggested.lean` asks an implementer for nothing

The contract paragraph for CompactGroupsPartII (line 1428) says that §2.1 "owns only their complete locally convex extension", and `Suggested.lean` states that extension as `compactFinite_dense_locallyConvex` with `sorry`. At the pin, `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` in `TauCeti/RepresentationTheory/Compact/LocallyConvex/GFiniteDensity.lean` proves it under weaker hypotheses: scalars `ℝ` or `ℂ`, a compact group that need not be Hausdorff, and continuity of each orbit map rather than joint continuity. The Banach theorem `ContRepresentation.dense_gFiniteSubmodule` that the README now cites is deduced there from it. On a copy of the file, the statement closes with one term: `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace π fun v => hπ.comp (Continuous.prodMk_left v)` (elaborated with no error and no `sorry`).

The item is this roadmap's own and stays in §2.1 with its statement. The smallest repair: add to it a line `` *In Tau Ceti:* `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` `` and take the restatement out of `Suggested.lean`, whose docstring then says that the theorem is in the library and that the other headlines are not statable.

## C02 — One pointer to "ModularForms Layer 8G" remains

The change corrects "ModularForms Layer 8G" to "§8.2" in Layer 5's Dependencies (line 961), but the ModularForms contract paragraph still reads "coefficient fields Layer 8G" (line 1418). ModularForms has no unit of that name on main; its Layer 8 has §§8.0–8.2, and the coefficient-field and Galois-orbit statements are in §8.2 (*Galois stability and rational Hecke algebras*). Writing "§8.2" there as well makes the pointer resolvable.

## N01 — The letter `E` changes meaning within §7.5a

In §7.5a's first paragraph (line 1325) `E` is "a field `E` of characteristic zero with an involution `c`"; in §7.4 and in §7.5a's second paragraph `E` is a finite extension of `ℚ_ℓ`. Another letter for the field with involution would remove the clash.

## N02 — A sentence of CompactGroupsPartII §2.1 now describes names this README no longer uses

CompactGroupsPartII §2.1 on main says that this roadmap's §2.1 "names the closure and equivariance facts gFinite_add, gFinite_smul and gFinite_map". After this change §2.1 names the pinned `Representation.IsGFinite.add`, `Representation.IsGFinite.smul` and `Representation.IsGFinite.map` instead. Nothing in this folder is wrong; the sentence there can be brought into line when that roadmap is next revised.

## Questions for the author

- Does the description say that this folder now cites CompactGroupsPartII §2.1 (a supplier it did not name on main) and LieHighestWeight §9.2 in place of the two gaps, and in which order this pull request and the open pull request that closes the declared supplier gaps of the automorphic roadmaps merge? Both rewrite the same lines of this README and their heads conflict. The description as quoted to this review is cut short before any such sentence, so this could not be read.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 (previous) — repaired: §5.6 (line 864) and the EtaleCohomologyFoundations contract (line 1420) now name `TauCeti.ContinuousRep.exists_stable_lattice`, `Subgroup.isCompact_closure_iff_exists_stable_lattice` and `TauCeti.GaloisLattice.IntegralModel.genericFiberIso`, all at the pin.
- C02 (previous) — repaired: no `gap:` token and no "must provide" line remains; the contracts read "CompactGroupsPartII §2.1 supplies" and "LieHighestWeight §9.2 supplies", and both sections state what is listed. The repair brought C01 of this report to light.
- N01 (previous) — not repaired: line 1325 still has `E` "of characteristic zero with an involution `c`"; written again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.1 Banach density, as cited: `ContRepresentation.dense_gFiniteSubmodule` "over `ℝ` or `ℂ` for every compact group, Hausdorff or not" | signature at the pin; `E=0`; trivial action | Binders: `[RCLike 𝕜] [CompactSpace G]`, no `T2Space G`, `[CompleteSpace E]`, orbit continuity. `E=0`: `{0}` dense. Trivial action: every orbit span has dimension ≤1, all of `E` | true as written |
| §2.1 locally convex density, `compactFinite_dense_locallyConvex` (touched by C01) | one-term probe against the pin | Joint continuity gives orbit continuity by composing with `k↦(k,v)`; set `{v | FiniteDimensional (span orbit)}` is definitionally `gFiniteSubmodule`; probe elaborates, no `sorry` | true; already in the library (C01) |
| §2.2 new sentence: `χ_λ=χ_μ` iff `μ∈Wλ`, from §9.2's evaluations and §7.1's orbit theorem on `𝔤'` | `𝔤=gl₁` (`𝔤'=0`); `sl₂`; `gl₂` | `gl₁`: `W=1`, `Z=S(𝔷)`, `χ_λ=χ_μ` iff `λ=μ`. `sl₂`, `ρ=1`: Verma weights `λ−1`, `μ−1`; dot orbit `t↦−t−2` gives `μ−1=−(λ−1)−2`, i.e. `μ=−λ`. `gl₂`: central coordinate equal, derived coordinate `±` | true; `vermaCentralCharacter_eq_iff` is the dot form, translation by `ρ` correct |
| §2.2 "the degree-one part `𝔷` of `S(𝔷)` separates the points of `𝔷^*`" | `λ,μ∈𝔷^*`, `λ≠μ` | some `z∈𝔷` has `λ(z)≠μ(z)`; `z⊗1` is central and acts by `λ(z)` resp. `μ(z)` | true |
| §5.6 stable lattice: `TauCeti.ContinuousRep.exists_stable_lattice` for compact `J` | `n=0`; `J=1`; `J=GL_n(O_E)` | Statement at the pin: compact `Γ`, finite-dimensional `V`, gives a full lattice stable under all `g`. `n=0`: `L=0`. `J=1`: any lattice. `GL_n(O_E)`: `O_E^n` | resolves; hypotheses cover the use |

The rows for untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 (`*Needs:*`, line 301) | CompactGroupsPartII §2.1 | yes, on main | yes: `IsGFinite`, `gFiniteSubmodule`, closure, invariance, equivariant maps, Banach density for compact Hausdorff `G` with continuous orbits | realised at the pin by the named declarations |
| §2.1 (`*Needs:*`, line 301) | CompactGroups Layer 5 | yes, on main (*the Peter-Weyl theorem*) | yes: Peter–Weyl approximation | — |
| §2.2 (`*Needs:*`, line 329) | LieHighestWeight §9.2 | yes, on main | yes: `U(L)≃Sym(z(L))⊗U([L,L])` with generator formula and PBW compatibility, its restriction to centres, reductive raw/dot and translated/ordinary isomorphisms, both filtration directions, central-character evaluations | the orbit criterion is derived in the README from §7.1, as it says |
| §2.2 (`*Needs:*`, line 329) | LieHighestWeight §§7.1, 7.2 | yes, on main | yes: §7.1 has `χ_λ=χ_μ ⟺ μ∈W·λ` (dot action), native as `TauCeti.vermaCentralCharacter_eq_iff` | — |
| §2.1 (`*Needs:*`, line 301) | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes, on main and at this head (*Lie algebra cochains, relative cochains and invariant forms*) | yes for the carrier: `(𝔤, K)`-modules for compact `K` with Lie algebra `𝔨 ⊂ 𝔤`, as coefficients of `C^q(𝔤, K; W)` | the compatibility law `k(Xw) = (Ad(k)X)(kw)` is spelled out in ALS.F.7, which attributes the modules to ALS.F.5; clause unchanged since `61d121e` |
| §2.1 (`*Needs:*`, line 301) | LieGroups Layers 0 and 2 (RepresentationTheory/LieGroups) | yes, on main | yes: Layer 0 has `lieExp` and that its image generates a connected group (`TauCeti.closure_range_lieExp_eq_top`); Layer 2 has smoothness of continuous homomorphisms (`TauCeti.Lie.contMDiff_of_continuous_monoidHom`) | these give the infinitesimal criterion on a connected compact Lie group, as line 299 uses it; clause unchanged since `61d121e` |
| §2.2 (`*Needs:*`, line 329) | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, on main and at this head (*Algebraic weights and cohomological representations at infinity*) | yes: the finite-fibre theorem for `G(F_∞)` and its full maximal compact `K_∞`, each character of `Z(𝔤)` in finitely many classes of irreducible admissible compatible modules; proposed name `…finiteInfinitesimalCharacter` | same hypotheses as §2.2 states; clause unchanged since `61d121e` |
| §5.6 (line 864) and contract (line 1420) | EtaleCohomologyFoundations F.4.0 | yes, at this head and on main | yes: names the same three declarations, `IntegralModel.nonempty` and `exists_pow_le` | — |
| §5.6 (`*Needs:*`, line 868) | AdelicAlgebraicGroups §§1.1, 1.5, 3.4 | yes, at this head (this pull request revises that folder; ids unchanged from main) | yes: §1.1 `IntegralModel` away from `S` and *Spreading out*; §1.5 *Compact open subgroups and product levels*; §3.4 *Component decomposition of a level quotient* with `Reduction.levelArithmetic x U = G(F) ∩ x U x⁻¹` | — |
| §5.6 (`*Needs:*`, line 868) | ArithmeticLocallySymmetricSpaces ALS.F.7, ALS.1.1 | yes, on main and at this head | yes: ALS.F.7 has the algebraic representations `V_λ` and coefficient lattices; ALS.1.1 forms the arithmetic local system of an `R[G(F) × K_S]`-module | — |
| Layer 5 Dependencies (line 961) | ModularForms §8.2 | yes, on main | yes: Galois conjugates of newforms and Hecke algebras over `ℚ(χ)` and `ℚ` | see C02 for the other pointer |
| Downstream consumers, Scope (lines 1386, 1402) | CompactGroupsPartII §2.1 | yes | yes, as above | — |

- What changed since `61d121e`: 42 lines of `README.md` and 9 of `Suggested.lean` (its module docstring only; no declaration changed). No heading, layer or locator changed.
- Library declarations opened at the pin: 12 (`Representation.IsGFinite`, `.add`, `.smul`, `.map`, `gFiniteSubmodule`, `apply_mem_gFiniteSubmodule` in `TauCeti/RepresentationTheory/GFinite.lean`; `ContRepresentation.dense_gFiniteSubmodule`; `dense_gFiniteSubmodule_of_locallyConvexSpace`; the two stable-lattice theorems; `genericFiberIso`; `TauCeti.vermaCentralCharacter_eq_iff`).
- Cross-roadmap citations resolved: 12 rows above; CompactGroupsPartII and LieHighestWeight are on main and unchanged by this pull request, and CompactGroupsPartII names this roadmap as a consumer only.
- Seeded sample: none of the 15 targets lies in a changed passage; they stand as previously reviewed. No locator is flagged unverified; no source locator changed.
- Record check: 8 layers at the merge base, none removed or retitled; no heading removed; no Lean declaration removed or restated.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (line 48). `#check` types compared: one declaration, all binders in its own signature.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheoryPartII; nothing shared (as in the previous review). The orbit-span predicate and Banach density are owned by CompactGroupsPartII §2.1 and cited here; no open pull request drops an id this roadmap cites, and this pull request drops none.
- Pull request text: its sentence on this roadmap (§7.5a "for every group meeting its §7.4 hypotheses, with the proof in the section") agrees with the head.
- Source independence: changed passages only; they cite sections of other roadmaps and library declarations and reword no source; 0 passages compared, none shared; shares and contents as in the previous reviews (no layer added, removed or reordered).
- Research link: §7.5a is the duality behind Thorne (2012), Lemma 6.4, the freeness of algebraic modular forms over a diamond group ring used in Taylor–Wiles patching on definite unitary groups; §6.8a is Harish-Chandra's (1955–56) holomorphic discrete series, feeding Layer 6's coherent cohomology (Harris; Boxer–Pilloni). Rests on the README and Thorne's text.

## Not verifiable

- Harish-Chandra, *Representations of semisimple Lie groups V* and *VI*, Amer. J. Math. 78 (1956), and Knapp, *Representation theory of semisimple groups* (1986), Ch. VI, §4, Theorem 6.6: no legal open copy; as in the previous reviews, confirmed only through restatements. Not re-read: no locator changed.
- The pull request's description beyond the part quoted to this review (the question above).

## Source issues

- none

## For the human reviewers

- Not tested: Harish-Chandra V and VI and Knapp 1986 (`TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, §6.8a and the references) have no legal open copy; their locators were confirmed through restatements in Taïbi and Chenevier–Lannes, not in the texts.
- No decision of the human reviewers recorded for this pull request bears on this folder; none was applied.
