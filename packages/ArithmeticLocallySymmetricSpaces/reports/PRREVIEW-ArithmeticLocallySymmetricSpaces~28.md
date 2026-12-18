# Review of ArithmeticLocallySymmetricSpaces (pull request #7144 at 3de13b1)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 117 changed lines since `84200f8`. I checked the new derivation of ALS.4.5 (Kostant's theorem) from CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 step by step, computing it on `GL_2`, `GL_3`, `SL_2`, `PGL_2` and a torus. I also checked the new Checks, the `*In Tau Ceti:*` record of ALS.F.5 against the pin, and every supplier section the changed sections cite. The mathematics is right, and the cohomological form of §4.4 has the hypotheses ALS.4.5 needs. One finding blocks: steps 1–2 of the derivation cite ReductiveGroups 7.2 and 7.3 for facts about the Lie algebra of a split reductive group and the root description of a standard parabolic, and those sections do not state them. There are also six small corrections (one of them on untouched text) and three format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — Steps 1–2 of ALS.4.5 cite ReductiveGroups 7.2 and 7.3 for Lie-algebra facts that neither section states

These steps match the algebraic group with the Kac–Moody data. As written, an implementer has no supplier for them, so the derivation cannot get from `𝐆_E` to the Kac–Moody algebra and its parabolic `𝔭_J`.

Step 2 (README line 3279) gives "(ReductiveGroups 7.3: the roots of `T` on `Lie(P)` are `Δ⁺ ∪ Δ_J`, on `Lie(N)` `Δ⁺ ∖ Δ_J`)". ReductiveGroups 7.3 states the following: the parabolic predicate, completeness of `G/P`, Levi complements, the `k`-unipotent radical, and the cocharacter description `P = P_G(λ)`. It says nothing about the weights of `T` on `Lie(P)`, `Lie(N)` or `Lie(M)`, or about the roots of a Levi `M ⊇ T` being `Δ_J` for a subset `J` of the simple roots. 7.2 gives only the roots of `T` on `Lie(B)` as a positive system. Layer 7b and AdelicAlgebraicGroups §3.1 do not state it either: the latter classifies standard parabolics by subsets of simple relative roots, but says nothing of their Lie algebras.

Step 1 has the same kind of gap. It applies `TauCeti.serreLiftEquiv` to `[𝔤_E, 𝔤_E]` and uses `𝔤_E = [𝔤_E, 𝔤_E] ⊕ 𝔠`. At the pin (`TauCeti/Algebra/Lie/Presentation/Serre/Injective.lean`), that declaration requires `IsKilling`, a splitting Cartan subalgebra, and a Serre system whose `h_i` are the Lie-algebraic coroots. ReductiveGroups 7.2 gives the root datum of `(G, T)`, built from rank-one subgroups. It does not state that `[Lie G, Lie G]` is semisimple, that `[𝔤_α, 𝔤_{−α}]` is spanned by `dα^∨(1)`, or how the centre splits off.

The smallest repair is to add one section at the end of ReductiveGroups Layer 7, after 7.4 (`§7.5` is free), as a supplier addition in this pull request. For a split connected reductive group over a field of characteristic zero, with `T ⊂ B`, it would state the following:
- `Lie(G) = Lie(T) ⊕ ⊕_α 𝔤_α` with one-dimensional root spaces;
- `[𝔤_α, 𝔤_{−α}] = k·dα^∨(1)`;
- `[Lie G, Lie G]` is semisimple, split by its intersection with `Lie(T)`;
- `Lie(G) = [Lie G, Lie G] ⊕ ⋂_α ker dα`;
- for a parabolic `P ⊇ B` with Levi `M ⊇ T`, the roots of `M` are `Δ_J` for the set `J` of simple roots they contain, with `Lie(M) = Lie(T) ⊕ ⊕_{Δ_J} 𝔤_α` and `Lie(R_u P) = ⊕_{Δ⁺∖Δ_J} 𝔤_α`.

Its *Needs:* would be 7.2, 7.3 and Layer 2. Then cite it in steps 1–2 and in ALS.4.5's *Needs:*.

Alternatively, step 1 could rest on ReductiveGroups 9A item 1 and 9D.3. Item 1 gives the rational Chevalley frame, with `[H_y, e_α] = ⟨α, y⟩e_α` and `[e_α, e_{−α}] = H_{α^∨}`, and its comparison with the Lie algebra of the pinned group. 9D.3 gives the isomorphism theorem. Even then, the new section would still need the semisimplicity of the derived algebra and the parabolic root description of step 2. Stating these facts in this roadmap instead is acceptable only if the author regards them as special to this use.

## C01 — The identity `Σ_{β ∈ Φ_w} β = ρ − wρ` is attributed to KacMoody 2.2, which does not state it

Step 2 (line 3283) cites KacMoody 2.2 for this identity, and so does the KacMoody bullet of the supplier contracts (line 4862: "§2.2 (inversion sets, `Σ_{β ∈ Φ_w} β = ρ − wρ`)"). KacMoody 2.2 states the Tits cone and `|{α > 0 real : w(α) < 0}| = ℓ(w)`, and nothing about the sum. CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 asks for a proof of the identity for `w ∈ ᴶW`, which is all step 2 uses, and ALS.4.5 already cites §4.4. Point both places to §4.4 for the identity, and describe KacMoody §2.2 as "inversion sets and their cardinality".

## C02 — The new docstring sentence of `Suggested.lean` says the Weyl group of a realization is absent at the pins

In the module docstring, the second half of the parenthesis "(the Levi subalgebras and nilradicals of a Kac–Moody parabolic and the Weyl group of a realization are absent)" is wrong. The pinned Tau Ceti has `TauCeti.CartanRealization.weylGroup` (`TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl.lean`), with its Coxeter presentation under `Realization/Weyl/`. It also has minimal coset representatives, `CoxeterSystem.IsMinimalCosetRep` (`TauCeti/GroupTheory/Coxeter/Parabolic/Basic.lean`). Keep only the Levi subalgebras and nilradicals of a Kac–Moody parabolic as the missing carriers. Alternatively, since ALS.4.5 is not a headline theorem of this roadmap, drop the parenthesis.

## C03 — Pull request #4856 also edits ALS.4.5's neighbourhood, and its new ALS.4.14 rests on the descent this change removes

The two heads conflict in this README. At its head, #4856 adds "ALS.4.14 Kostant's theorem for split reductive groups", whose proof reads "The proof is ALS.4.5's descent, which uses only the split group". This change deletes that descent. Whichever merges second has to rebase on the other. If this one merges first, #4856's ALS.4.14 should cite ALS.4.5's new derivation from CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 instead of the descent; that derivation also uses only the split group.

## C04 — The description leaves out two of the three new suppliers and one consumer

The description names CohomologyOfGroupSchemesAndCurrentAlgebras and mentions KacMoody 1.1. It does not say that KacMoody and ReductiveGroups become suppliers of this roadmap: both are new bullets of the supplier contracts and of the ALS.4 Dependencies, and neither was cited at `84200f8`. It also does not say that ALS.4.5 no longer uses RepresentationTheory/LieHighestWeight Layers 7 and 9, or the Tau Ceti highest-weight and Casimir declarations.

Its list of consumers of ALS.4.5 also omits ArithmeticLocallySymmetricSpacesPartII, which cites §§ALS.4.5–ALS.4.7. A sentence that would cover both: "ALS.4.5 now consumes CohomologyOfGroupSchemesAndCurrentAlgebras §4.4, KacMoody §§0.2–0.3, 1.1, 2.1–2.2, 3.1 and ReductiveGroups §§6.2, 7.2, 7.3, 10B in place of RepresentationTheory/LieHighestWeight Layers 7 and 9; ArithmeticLocallySymmetricSpacesPartII also keeps citing ALS.4.5."

## C05 — The description says dropping CohomologyOfGroupSchemesAndCurrentAlgebras's citation of this roadmap avoids a supplier cycle, but a loop between roadmaps remains

The description says: "To avoid a supplier cycle, CohomologyOfGroupSchemesAndCurrentAlgebras no longer cites ArithmeticLocallySymmetricSpaces". After the change there is still a loop at the level of roadmaps:
- this roadmap cites CohomologyOfGroupSchemesAndCurrentAlgebras (ALS.4.5 → §4.4, new);
- CohomologyOfGroupSchemesAndCurrentAlgebras cites RationalHomotopyModels 4.2 (its 3.3 and its Layer 3 Dependencies, on main and at this head);
- RationalHomotopyModels cites ALS.F.5 (its 5.2 and its Layer 5 Dependencies, on main).

At the level of sections the chain is acyclic: §4.4 rests only on 3.1, KacMoody and Tau Ceti, and ALS.F.5 does not depend on ALS.4.5. "Avoids a cycle between sections" would be accurate. Since ALS.F.5's absolute complex is now `TauCeti.LieModule.Cohomology.cochainComplex`, a separate change could also let RationalHomotopyModels 5.2 cite Tau Ceti directly.

## C06 — Untouched text: the *Needs:* line of ALS.F.5 (line 621) omits what the invariant-forms comparison uses

The line cites RepresentationTheory/LieGroups Layer 2 and DifferentialGeometry Layers 0 and 6. The comparison of `H`-invariant `W`-valued forms on `H/K` with `C^•(𝔥, K; W)` needs two things that line does not cite:
- the smooth quotient `H/K`, which is LieGroups §6.2; Layer 2 gives only the closed-subgroup theorem;
- the exterior derivative of forms with values in a fixed `W`, which is DifferentialGeometry 1.1 and 1.3; Layer 6 is the real-valued de Rham complex.

Adding "LieGroups §6.2" and "DifferentialGeometry 1.1, 1.3" would cover it. The pull request only adds a record line to ALS.F.5, so this is for a separate change.

## N01 — `TauCeti.serreLiftEquiv` is a *Needs:* item of ALS.4.5 but is missing from `### From Tau Ceti` in the supplier contracts.

## N02 — Step 1's "after transposing Tau Ceti's Cartan matrix convention" names the wrong library.

The transposed matrix is Mathlib's `RootPairing.Base.cartanMatrix`, with entries `α_i(α_j^∨)`. `serreLiftEquiv` already has domain `Matrix.ToLieAlgebra K b.cartanMatrixᵀ`, which is `Matrix.ToLieAlgebra E A` for the `A` of step 1.

## N03 — Step 1 calls the weight lattice `P`, the same letter as the parabolic `P = M ⋉ N`.

As a result, step 3's "`λ` is dominant in `P`" can be read as a statement about the parabolic. Writing `X^*(T)` for the lattice would avoid the clash.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| ALS.4.5, `GL_2`, `P = B`, `λ = (k,0)` | direct `H^*(Ee, V_λ)` | `H⁰` weight `(k,0)`; `H¹ = (Ee)^* ⊗ V/eV`: `(−1,1)+(0,k) = (−1,k+1) = s·λ` | agrees |
| ALS.4.5, `GL_3`, Levi `GL_2×GL_1`, `λ = 0` | `W^P` by `w⁻¹α_1 > 0` | `W^P = {1, s_2, s_2s_1}`, lengths 0,1,2; `𝔫` abelian of dim 2: `Λ^q` dims 1,2,1 | agrees |
| ALS.4.5, degenerate `P = G`; torus `G = 𝔾_m` | `J = I`; `I = ∅` | `ᴶW = {1}`, `H⁰ = V_λ`; torus: realization `ℚ¹`, `𝔤(A) = H` abelian, `𝔫 = 0` | agrees |
| Step 1: realization, minimality | `GL_2`, `SL_2`, `PGL_2` | `GL_2`: `h=(1,−1)`, `α(h)=2`, dim 2 > 2·1−1, not semisimple; `SL_2`: dim 1 minimal; `PGL_2`: lattice `ℤα` allowed by KacMoody 0.3 | agrees |
| Step 1: `𝔱 = span(h_i) ⊕ 𝔠` | `GL_2`; general `A` invertible | `𝔠 = E(1,1)`; `(1,−1),(1,1)` a basis; `span(h_i) ∩ 𝔠 = {c : cA = 0} = 0` | agrees |
| Step 1: `A = (⟨α_j, α_i^∨⟩)` convention | Mathlib `SerreConstruction`, `cartanMatrixIn` | relation `⁅H i, E j⁆ = A i j • E j`, so `A i j = α_j(h_i)` = KacMoody `a_ij`; Mathlib base matrix is `α_i(α_j^∨)` | agrees (N02 wording) |
| Step 2: `W^P = ᴶW` | definitions | both `{w : w⁻¹α_j > 0, j ∈ J}` (ALS.4.5; CGS §4.4; HR15 §4.2.3) | agrees |
| Step 2: `ρ − wρ = Σ_{Φ_w} β` | `wΔ⁺ = (Δ⁺∖Φ_w) ∪ (−Φ_w)` | `wρ = ½(ΣΔ⁺ − 2ΣΦ_w) = ρ − ΣΦ_w`; `A_1`: `ρ − sρ = α` | agrees; source C01 |
| Check "central weights", `GL_2` | `ρ = (½,−½)` vs `(1,0)` | both `ρ(h)=1`; `s·λ = (λ_2−1, λ_1+1)` in both | agrees |
| Step 2: `Lie(P)`, `Lie(N)` by roots | ReductiveGroups 7.2, 7.3, 7b; AdelicAlgebraicGroups §3.1 | 7.3: predicate, `G/P` complete, Levi, `R_u`, `P_G(λ)`; 7.2: `Lie(B)` only | R01 |
| Step 1: `serreLiftEquiv` hypotheses | pin, `Serre/Injective.lean` | `IsKilling`, Cartan, `IsTriangularizable`, Serre system of coroots; 7.2 gives group root datum only | R01 |
| Step 3: §4.4 cohomological form | `A=(2)`, `J=∅`, `λ=n` | `H⁰ = ker e` weight `n`; `H¹` weight `−n−2 = s·n` | agrees |
| Step 4: `X^*(T) → 𝔱^*` injective | char 0; char `p` | char 0 injective; char `p`: weights `0`, `p` of `𝔾_m` same differential | agrees; char `p` excluded |
| Check: no complex embedding | `E = ℚ(t_i)`, `|I| > 2^ℵ₀` | trdeg `E` > trdeg `ℂ`; §4.4 route 2 and 5: over `ℚ`, then base change | agrees |
| ALS.F.5 `*In Tau Ceti:*` | pin | `cochainComplex` (alternating maps, any `CommRing R`), `cohomology` abbrev, `cochainComplexBaseChangeIso` (`L` finite free) | agrees |
| `Suggested.lean` docstring | pin | `TauCeti.CartanRealization.weylGroup` present (`Weyl.lean`) | C02 |
| HR15 locator of ALS.4.5 | HR15 §4.2.3, printed p. 27 (HR15 line 1137) | (4.5) for `GL_N` over `E`; `W^P` by `w⁻¹α > 0` on simple roots of `M_P` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.4.5 | CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 | yes, at this head | yes | cohomological form with coefficients, every char-0 `k`, every `J`, `λ ∈ P⁺` |
| ALS.4.5 | KacMoody §0.2 | yes (main) | yes | rational realizations, enlargements, `𝔠`, central splitting |
| ALS.4.5 | KacMoody §0.3 | yes (main) | yes | lattices `P`, `Y` with perfect pairing, `α_i ∈ P`, `h_i ∈ Y` |
| ALS.4.5 | KacMoody §1.1 | yes (main) | yes | central splitting; `Matrix.ToLieAlgebra` is `[𝔤,𝔤]` |
| ALS.4.5 | KacMoody §2.1 | yes (main) | yes | Weyl group, length |
| ALS.4.5 | KacMoody §2.2 | yes (main) | no (identity) | inversion sets and their cardinality only; identity in CGS §4.4 (C01) |
| ALS.4.5 | KacMoody §3.1 | yes (main) | yes | `L(λ)` the unique simple highest-weight module |
| ALS.4.5 | ReductiveGroups §6.2 | yes (main) | yes | reductive ⇒ linearly reductive in char 0 (pinned) |
| ALS.4.5 | ReductiveGroups §7.2 | yes (main) | partly | group root datum, `Lie(B)` positive system; no Lie-algebra Serre facts (R01) |
| ALS.4.5 | ReductiveGroups §7.3 | yes (main) | no | no root description of `Lie(P)`, `Lie(M)`, `Lie(N)` (R01) |
| ALS.4.5 | ReductiveGroups §10B | yes (main) | yes | simples by `X⁺` for split connected reductive groups |
| ALS.4.5 | Tau Ceti `TauCeti.serreLiftEquiv` | yes, at pin | yes, given its hypotheses | hypotheses not supplied (R01) |
| ALS.F.5 | Tau Ceti `TauCeti.LieModule.Cohomology.*` | yes, at pin | yes | base change for finite free `L` |
| ALS.F.5 | LieGroups Layer 2 (RepresentationTheory/LieGroups) | yes (main) | partly | §2.2: closed `K` embedded, `Lie(K) = 𝔨`; smooth `H/K` is §6.2, not cited (untouched line, C06) |
| ALS.F.5 | DifferentialGeometry Layers 0 and 6 | yes (main) | partly | 0.4: forms with normed coefficients; Layer 6 real-valued de Rham; `W`-valued `d` is 1.1, 1.3 (C06) |

- Library declarations opened at the pin: 8 (Tau Ceti `cochainComplex`, `cohomology`, `cochainComplexBaseChangeIso`, `serreLiftEquiv`, `CartanRealization.weylGroup`, `IsMinimalCosetRep`; Mathlib `RootPairing.Base.cartanMatrixIn`, `Matrix.ToLieAlgebra` relations).
- Cross-roadmap citations resolved: 15 (table above). Also all consumers of ALS.4.5 on main (AutomorphicBundles, AutomorphicFormsOnReductiveGroups, AutomorphicSpectralTheory, ShimuraData, LocallyAnalyticRepresentationsOfLocalGroups, PotentialAutomorphyInfrastructure, ArithmeticLocallySymmetricSpacesPartII): the statement they cite is unchanged.
- Source locators checked: 1 (HR15 §4.2.3, (4.5), printed p. 27), the only locator in the changed text.
- Record check against `84200f8`: no layer, section or item removed, renumbered or retitled; ALS.4.5 and ALS.F.5 keep their ids and statements.
- Automatic checks: all passed. Dependency check output: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`. The roadmap-level loop of C05 involves only roadmaps on main, which the check does not report; it is acyclic at the level of sections.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 55, 62), nothing else. The change leaves the declarations as they were; their elaborated types keep every binder.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups and AdelicAlgebraicGroups, on main and at the open heads of the first two. Shared objects and their owners:
  - Kostant's theorem: CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 owns the Lie-algebra form and ALS.4.5 the algebraic-group form. AutomorphicFormsOnReductiveGroups, PotentialAutomorphyInfrastructure and LocallyAnalyticRepresentationsOfLocalGroups 4.6 cite ALS.4.5.
  - Standard parabolics: owned by AdelicAlgebraicGroups §3.1.
  - #4856 adds ALS.4.14 to this roadmap (C03).
- Seeded sample: all seven targets lie in untouched text that the change does not affect (none cites ALS.4.5 or ALS.F.5), so they were not re-verified. The README flags no locator as unverified.

Source independence: changed passages only: 7 passages compared with 1 source, none shared. The passages are the ALS.F.5 record line, steps 1–4 of ALS.4.5, two new Checks and the scope sentence; the source is HR15 §4.2.3, HR15 lines 1117–1140, the only locator in the changed text. The change adds no locator. The largest share overall is ACC+23, 74 of 244 bracketed locators. Arrangement not compared, since no layer was added, removed or reordered.

Research link: ALS.4.5 is Kostant's computation (Kostant 1961), which Harder–Raghuram use for the boundary cohomology of `GL_N` (HR15 §4.2.3, (4.5)). Through ALS.4.6 it enters the boundary analysis behind Newton–Thorne's (NT16) and Allen et al.'s (ACC+23) results. This rests on the README overview and HR15 §4.2.3.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines are Newton–Thorne's (Forum Math. Sigma 4, 2016) and Allen et al.'s (Ann. of Math. 197, 2023); ALS.4.5 is Kostant's theorem (Ann. of Math. 74, 1961). Venues from the README's references and the published records; not re-fetched.

## Not verifiable

- Kostant 1961 and Kac's *Infinite-dimensional Lie algebras* (cited through KacMoody and CGS §4.4) are not in the sources cache. Not needed: the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
