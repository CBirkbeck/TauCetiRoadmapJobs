# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #9283 at 3c75d60)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `19d1e78`. I recomputed the restated group-structure bullet of §1.1 and both new Checks (the `H⁰` product, the connecting map for `A₃ → S₃`, the order-4 class in `H¹(C₂, ℤ/2 → ℤ/2)`) and they are correct; no other passage of the README relies on the claim the change removes. Accepted with one small correction, carried over from the previous review of this same head: the pinned Tau Ceti already has the `H⁰` group and the homomorphism from `H^Γ`, and §1.1 does not name them. No format notes, and nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already realises the new sentence on the `H⁰` group, and §1.1 does not name the declarations

The previous review raised this and the head is unchanged, so it is not repaired. The sentence added at line 67 gives the product `(h, u)(h′, u′) = (hh′, u″)`, `u″_σ = (h′⁻¹·u_σ)u′_σ`, and says `H⁰(H) → H⁰(H̃→H)` is a homomorphism for every crossed module. In the pinned Tau Ceti, module `TauCeti.RepresentationTheory.Homological.ContCohomology.Nonabelian.CrossedModule.H0`, the `Mul` instance on `TauCeti.CrossedModule.ZeroCocycle` is this product, `TauCeti.CrossedModule.H0` is the quotient group, and `TauCeti.CrossedModule.H0.ofFixedPoints` has type `FixedPoints.subgroup G H →* H0 G M`. The two maps the bullet says need not be homomorphisms are plain functions there: `TauCeti.CrossedModule.H0.toH1` and `TauCeti.CrossedModule.H1.ofH1`. A reader of §1.1 cannot tell that this part is in the library.

One line after the section's statement would say it:

```
*In Tau Ceti:* `TauCeti.CrossedModule.H0`, `TauCeti.CrossedModule.H0.ofFixedPoints`, `TauCeti.CrossedModule.H0.toH1`, `TauCeti.CrossedModule.H1`, `TauCeti.CrossedModule.H1.ofH1`.
```

The statement stays as it is; rerun the fingerprint check after adding the line.

## Verified sound

Previous review (same head): no findings; its one small correction is C01 above, not repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 new: product on 0-cocycles, any crossed module | general `(h,u)`, `(h′,u′)` | `∂(u″_σ) = h′⁻¹(h⁻¹σ(h))h′ · h′⁻¹σ(h′) = (hh′)⁻¹σ(hh′)`, matching the 0-cocycle condition of line 51 | holds; equals the pinned `ZeroCocycle` product | none |
| 1.1 new: `H⁰(H) → H⁰(H̃→H)` is a homomorphism | `h, h′ ∈ H^Γ` | `(h,1)(h′,1) = (hh′, (h′⁻¹·1)·1) = (hh′,1)` | holds; pin `H0.ofFixedPoints` is `→*` | none |
| 1.1 new: first connecting map multiplicative when `H` acts trivially | trivial action | `u″_σ = u_σu′_σ`; trivial action forces `H̃` abelian (`∂(x)·y = xyx⁻¹`), so `H¹(H̃)` is a group | holds | none |
| 1.1 new: trivial braiding case | axioms `∂{x,y}=[x,y]`, `{∂a,y}=a(y·a)⁻¹` | trivial braiding gives `[x,y]=1` and `y·a=a`: exactly the two-term commutative complex, where the sequence is the hypercohomology sequence | holds; the two descriptions agree | none |
| 1.1 new Check: `A₃ → S₃`, commutator braiding, `Γ=ℤ/3` by conjugation by `c` | transposition `t` | `{x,y}{y,x}=1`; `[S₃,S₃]=A₃`; `t⁻¹ctc⁻¹ = c⁻¹c⁻¹ = c`; `Γ` trivial on `A₃`, `H¹ = Hom(ℤ/3, A₃) = ℤ/3`; `∂` injective, `H⁰ = (S₃/A₃)^Γ = ℤ/2`; image of `[t]` is `g ↦ c`, order 3 | holds: order 2 ↦ order 3 | none |
| 1.1 new Check: `C₂` trivial on `[ℤ/2 →0 ℤ/2]`, `{x,y}=xy` | `p ≠ 0`, 1-cocycle `(1,p)` in the `(u,h)` order of line 51 | `{x,y}+{y,x}=2xy=0`; `∂=0` and trivial action satisfy both braiding axioms; `(1,p)² = (p∪p, 0)`, `p∪p ≠ 0` in `H²(C₂,𝔽₂)` (`H* = 𝔽₂[x]`); 2·2 = 4 classes | holds: `ℤ/4`; `p` of order 2 maps to order 4 | none |
| 1.5 (cites 1.1 (5)) | `H^i_ab` abelian, iso to `H^i(F, T_sc → T)` | uses only abelian-group structure and the two-term torus complex, both kept by the new bullet | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | `TauCetiRoadmap.SchemeAndStackFoundations` §1.24 | yes (main) | yes | unchanged by the diff; crossed modules |
| 1.1 | `TauCetiRoadmap.ProfiniteCohomology` Layer 10 | yes (main) | yes | unchanged; continuous cohomology in all degrees |
| 1.1 | `TauCetiRoadmap.ProfiniteCohomology` Layer 5 | yes (main) | yes | unchanged; exact sequences |

- Source locators opened this round: Kisin (3.2.7) items (1)–(2) p. 41 and (3)–(4) p. 42 (Kisin line 1854–1872); Labesse §1.2 p. 15 onwards, Lemme 1.2.1, Proposition 1.2.2 (Labesse lines 575–665). As cited. The diff adds no locator; no seeded target lies in changed or affected text.
- Library declarations opened at the pinned Tau Ceti (f98bd9c): the `Mul` instance of `TauCeti.CrossedModule.ZeroCocycle`, `TauCeti.CrossedModule.H0`, `H0.ofFixedPoints`, `H0.toH1`, `TauCeti.CrossedModule.H1`, `H1.ofH1`.
- Affected text: a search of the README for homomorphism claims about the sequence finds none outside §1.1; §1.5 uses only that `H^i_ab` is an abelian group.
- Automatic checks: all passed. Dependency check: `depcheck: 156 roadmaps, 832 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, no messages; the file declares nothing, so there is no padding and no signature to compare.
- Fingerprints: §1.1 recorded `strengthened`, read so by the check; right, since the new text adds an `H⁰` group law for every crossed module and two Checks.
- Record: no heading, layer or declaration removed; nothing changed outside the folder but the pull request's own fingerprint record. `metadata.toml` has `core = true`. Description read against the head: no sentence contradicted.
- Headline theorems (fundamental lemma, stable–twisted unitary trace comparison, trace characterization of local Langlands for `GL_n`): not statable at the pins, as the module docstring says; unchanged.
- Downstream use: `ab⁰ : G(F) → H⁰_ab(F,G)` a homomorphism into an abelian group, 3 clauses: group law → §1.1 new sentence (pin `TauCeti.CrossedModule.H0`); commutativity → §1.1 (5) via `[T_sc → T]`, §1.5; homomorphism → §1.1 new sentence (pin `H0.ofFixedPoints`).

Overlap check: read IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII, AutomorphicSpectralTheory; nothing shared (none states crossed-module cohomology; SchemeAndStackFoundations §1.24 owns the crossed module, this §1.1 its Galois cohomology).

Filed text: none found.

Source independence: changed passages only. 3 passages (the bullet, the two Checks) compared with 2 sources (Labesse §1.2, Kisin (3.2.7)): none shared; the sources contain neither counterexample. Largest share as the previous review counted: Shin, 29 of 474 linked citations. Arrangement not compared: no layer added, removed or reordered.

Research link: Layer 1's crossed-module and abelianized Galois cohomology is the input of Labesse (1999, §1) and Kisin's (3.2.7), feeding the roadmap's fundamental lemma and unitary trace comparison; from the README's statement of purpose and the two texts read.

Scope: mainstream mathematics — the change is a correction adding no target or source; §1.1 rests on Labesse, Astérisque 257 (1999), read on Numdam, and Kisin, read from the author's page (its journal not verified this round). No cited author matches the pull request's author.

## Not verifiable

- `TauCeti.CrossedModule.TwoTermComplexExample.ofH1_mk_sign_mul_self_ne`, named in the description, is not in the pinned Tau Ceti; the counterexample was recomputed by hand instead.
- Borovoi, Mem. AMS 626 (1998), §3 was not opened; the group law and the braided product were checked by computation and against the pinned Tau Ceti.

## Source issues

- **Error** in Kisin2017 at (3.2.7)(4), p. 42: the source says an abelian cokernel gives `H^i(Δ, H̃→H)` a canonical abelian group structure; it should require a symmetric braiding, since `∂ = 1 : ℤ/3 → ℤ/2` with inversion gives `H⁰ ≅ S₃`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
