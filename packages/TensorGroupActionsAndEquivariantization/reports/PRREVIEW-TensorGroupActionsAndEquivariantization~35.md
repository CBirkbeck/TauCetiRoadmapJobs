# Review of TensorGroupActionsAndEquivariantization (pull request #6873 at 1e4c222)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 108 changed lines since `65685a0`. Checked: the changed passages of the Summary, the Conventions, §0.1, §1.1a, the supplier contract and the reference list, with their sources and supplier citations, and the five new declarations of `Suggested.lean`. Changes are needed for one finding: the tensor equivalence of §1.1a is now claimed for an arbitrary discrete group, but the tensor structure on the equivariant category it lands in is provided only for finite G. There are two small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — For infinite G the target `Rep_all(H)^G` of the §1.1a tensor equivalence has no tensor structure that any section provides

An implementer who builds §1.1 as the Conventions scope it (finite G) cannot state the §1.1a tensor equivalence for G = ℤ, the case the new Checks are about. The Conventions (line 40) now read "G is a finite group except in the basic constructions of §§0.1 and 1.1a", so the tensor product, unit and forgetful functor on `C^G` of §1.1 are finite-G constructions. §1.1a (lines 255–266) asserts a k-linear *tensor* equivalence `Rep_all(H#k[G]) ≃ Rep_all(H)^G` for arbitrary discrete G, whose tensor action is "exactly the equivariant tensor action", and takes the "general discrete equivariant-object category" from SheafTheoreticSmithTheory §7.3. That section defines objects, descent maps and intertwining morphisms for a discrete group acting on an additive category; it gives no tensor product. The `*Needs:*` line cites §1.1 for it, which the Conventions exclude.

The mathematics is not in doubt: the tensor product, unit and forgetful functor on equivariant objects use no finiteness (only induction `⊕_g T_g`, its adjunctions, finiteness, averaging and FP dimension do). The smallest change is to say so: extend the exception in the Conventions to the tensor product, unit and forgetful functor of §1.1 (and say in §1.1 that these are constructed for any discrete group, the induction, finiteness, semisimplicity and FP-dimension statements keeping finite G); or state in §1.1a that it constructs the monoidal structure on the §7.3 category for the action T_g itself.

## C01 — The three new theorems of `Suggested.lean` are the grouplike case of declarations the pinned Tau Ceti already proves, and two close in one tactic

`smashPureAction_one` closes with `simp [smashPureAction]` and `compatibleAction_conjugation` with `simp [hcov g h, mul_assoc, ← map_mul]`; `smashPureAction_mul` is two rewrites by the hypothesis. So they ask an implementer for nothing. They are also stated on a new carrier (`CompatibleAction`, `smashPureAction` in `Module.End k V`) beside the one §1.1a says it consumes: the pinned Tau Ceti has `TauCeti.LeftModuleAlgebra.SmashCompatible` and `IsCompatibleAction` (`TauCeti/Algebra/Bialgebra/ModuleAlgebra/Compatibility.lean`), `SmashProduct.pure_mul_pure` and `pure_one_one` (`.../ModuleAlgebra/SmashProduct.lean`), and `SmashProduct.lsmulAlgHom_pure` and `moduleEquiv` (`.../SmashProduct/Module.lean`). For a grouplike g, with coproduct g⊗g, the library covariance `fH(h)fA(a) = Σ fA(h₁·a)fH(h₂)` is exactly `ρ g * π h = π (φ g h) * ρ g`. The module docstring's "specify the arbitrary-group algebra floor of 1.1a" therefore describes something the pin already has in greater generality.

Would you either mark the three as sanity checks of the orientation (covariance, not inverse covariance), or replace them by the statement they stand for on the library carrier: for the `LeftModuleAlgebra k (MonoidAlgebra k G) H` induced by φ, the uniqueness of the Hopf structure on `SmashProduct μ` for which both inclusions are bialgebra maps ([EGNO] Exercise 5.5.10(i)), or say in the docstring which carrier that statement lacks.

## C02 — Exercise 5.5.10 of [EGNO] is listed in the References but not cited where §1.1a states it

The reference list now names Exercise 5.5.10, yet the `*Needs:*` line of §1.1a (line 304) still says "[EGNO] §4.15 gives the action formalism; the explicit comparison is proved here from these suppliers", so a reader cannot tell which statements the exercise carries. It carries two: (i) the unique Hopf structure on the semidirect product in which H and k[G] are Hopf subalgebras, for an arbitrary group of automorphisms; (ii) the identification of its representations with the equivariantization (EGNO line 5241). Cite 5.5.10(i) at the uniqueness paragraph and 5.5.10(ii) at the equivalence; "proved here" stays true, since the source leaves both as an exercise.

## N01 — New Lean names are not in the README, and three declarations have no docstring

`CompatibleAction`, `smashPureAction` and the three theorems appear nowhere in §1.1a, so the formal statements cannot be matched to prose; the three theorems carry no docstring.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1a antipode labels | general h#g; S₃ = C₃⋊C₂, h=c, g=s | m(S⊗id)Δ = φ_(g⁻¹)(S(h₁)h₂)#e; m(id⊗S)Δ = h₁φ_gφ_(g⁻¹)(S h₂)#e = h₁S(h₂)#e; S(c#s) = φ_s(c⁻¹)#s = c#s = (cs)⁻¹ | corrected labels true | none |
| §1.1a uniqueness of Hopf structure | H=k; G trivial; general | Δ(h#e)=Σ(h₁#e)⊗(h₂#e), Δ(1#g)=(1#g)⊗(1#g) forced; h#g=(h#e)(1#g); antipode = convolution inverse | true, matches EGNO 5.5.10(i), any group | C02 |
| §1.1a equivalence on all modules, arbitrary G | G=ℤ, H=k; G trivial | (h#g)(a#l)v = π(h)u_gπ(a)u_l v = π(hφ_g(a))u_(gl)v; k[t,t⁻¹]-modules = k-spaces with an automorphism | object dictionary true; tensor structure unowned for infinite G | R01 |
| Check G=ℤ, H=k | k infinite; k finite | one-dimensional modules t↦λ, λ∈k×: infinitely many for infinite k; dim k[t,t⁻¹] infinite | true | none |
| Check H=ℚ[x], φ_m(x)=2^m x | m=1, general m | u_mE₁₂ = 2^mE₁₂; π(φ_m x)u_m = 2^mE₁₂u_m = 2^mE₁₂; inverse: π(φ_(−m)x)u_m = 2^(−m)E₁₂ ≠ 2^mE₁₂ for m≠0 | true, separates the two orientations | none |
| covariance orientation in §1.1a | u_g: T_g(V)→V H-linear | u_gπ(φ_(g⁻¹)h) = π(h)u_g ⇔ u_gπ(h) = π(φ_g h)u_g; T_gT_l: π∘φ_(l⁻¹)∘φ_(g⁻¹) = π∘φ_((gl)⁻¹) | matches `CompatibleAction` | none |
| dim formula | G finite, H finite-dimensional; G=ℤ | H⊗k[G] has dimension dim H·|G|; infinite for ℤ | hypothesis "finite G" correctly added | none |
| §0.1 for any discrete group | EGNO Def. 2.7.1, 4.15.1; DGNO Def. 4.13 | each source takes "a group", no finiteness | supported | none |
| `smashPureAction_one` | `simp [smashPureAction]` | closes | padding | C01 |
| `compatibleAction_conjugation` | one `simp` with the hypothesis | closes | padding | C01 |
| `smashPureAction_mul` | two one-`simp` attempts | open goal `π h*(ρ g*(π a*ρ l)) = π h*(π(φ g a)*(ρ g*ρ l))`, one rewrite by `hcov` away | near-padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1a | SheafTheoreticSmithTheory §7.3 | yes, on main | category of equivariant objects for a discrete group: yes; tensor structure: no | R01 |
| 1.1a | HopfologicalAlgebra §§2.1, 3.1 | yes, on main | monoidal category of all H-modules; smash product, universal property, compatible modules: yes | none |
| 1.1a | QuantumGroups §8.5 | yes, on main | tensor and dual of modules: yes | untouched citation |
| 1.1a | HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 | yes, on main | R-matrices, Drinfeld element, ribbon dictionary: yes | untouched citation |

- Source locators checked against the text: 5 (EGNO Def. 2.7.1 line 2158, Def. 4.15.1 line 4601, Exercise 5.5.10 line 5241; DGNO §4.2.1 line 1778, Def. 4.13 line 1786).
- Library declarations opened at the pin: 7 in `TauCeti/Algebra/Bialgebra/ModuleAlgebra/` (`SmashCompatible`, `IsCompatibleAction`, `SmashProduct`, `pure_mul_pure`, `pure_one_one`, `lsmulAlgHom_pure`, `moduleEquiv`).
- Cross-roadmap citations resolved: 4 (table above), all on main.
- Record: 5 layers at the merge base, 5 at the head; no heading removed or retitled; no file changed outside the folder.
- Automatic checks: all passed; dependency check `depcheck: 43 roadmaps, 148 edges, 0 problem(s)`; `Suggested.lean` elaborates with three `sorry` warnings only; `#check` signatures compared, no binder lost.
- Seeded sample: of the thirteen targets, 0.1 and 1.1a fall in the changed text and were checked; the others are untouched and unaffected.
- Pull request text: title and description agree with the head; the description's statement that the EGNO 5.5.10 locator was not reread is settled by this review (it is correct).
- Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData; nothing shared (each defers equivariantization to this roadmap; no other roadmap, open or on main, states the group smash Hopf structure). The other open pull request touching this folder merges cleanly with this one.

Source independence: 5 passages compared with 2 sources, changed passages only, none shared; largest share EGNO, 13 of 33 locators; arrangement not compared (no layer added, removed or reordered).
Research link: §1.1a is Exercise 5.5.10 of Etingof–Gelaki–Nikshych–Ostrik (2015); the roadmap's equivariantization and de-equivariantization theorems are those of Drinfeld–Gelaki–Nikshych–Ostrik (2010) §4, used throughout braided fusion category theory; README sources and the texts read.
Scope: mainstream mathematics — the change generalises an existing target to the form stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys and Monographs 205, 2015, Exercise 5.5.10 (title page and exercise read in the authors' copy); no notion of the contributor's own is added.

## Not verifiable

- The numerical validation counts in the description (225 pure-product cases, twelve antipode words): no artefact in the folder; the identities they test were recomputed by hand above.

## Source issues

- none

## For the human reviewers

- none
