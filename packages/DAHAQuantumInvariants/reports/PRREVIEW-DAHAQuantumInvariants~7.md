# Review of DAHAQuantumInvariants (pull request #4845 at 97bb31d)

**Verdict:** accepted

**Summary.** Accepted: the small correction of the previous review is repaired. The comparison in 2.3 now has a stated field embedding, module isomorphism and braiding identity, and its arithmetic is right: `ι(z)=Q^(−1/2)=√(Q⁻¹)`, and `ι(s)c_gen` has the eigenvalues `√Q_T` and `−1/√Q_T` of the native Jimbo generator at `q=√Q_T`. QuantumEnvelopingAlgebras Layer 1 and §2.3 are on the Needs line and are on main as described. There is one format note and no small correction; two points are left for a human.

## N01 — `T_Jimbo` in the braiding identity of 2.3 would be clearer with its eigenvalues

In the bridge paragraph of 2.3 (line 284), `(F⊗F)∘(ι(s)c_gen) = T_Jimbo∘(F⊗F)` refers to "the checked-R and basis-order normalization of §4.7". TypeAHeckeAlgebras uses two levels there: the native `Tᵢ` with `(T−q)(T+q⁻¹)=0` and the checked-R level `gᵢ=√Q Tᵢ` with eigenvalues `Q`, `−1`. The identity holds at the first (both sides have eigenvalues `Q^(−1/2)`, `−Q^(1/2)`) and fails by the scalar `√Q_T` at the second. A clause such as "`T_Jimbo` the native generator at `q=√Q_T`, eigenvalues `q`, `−q⁻¹`" would fix the reading; the next sentence, on the normalized Hecke generator, already agrees with it.

## Previous findings

- C01 — repaired: "define `ι:K_z↪ℂ` by `s↦Q^(−1/(2N))`, so `ι(z)=Q^(−1/2)`. Use the §4.7 fibre `Q_T=Q⁻¹` … Prove the module isomorphism `F:ℂ⊗_(K_z,ι)V_gen(ω₁)≅V_QEA(ω₁;√Q_T)`"; Needs line adds "QuantumEnvelopingAlgebras Layer 1 and §2.3".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3: `ι:ℚ(s)↪ℂ`, `s↦Q^(−1/(2N))` | `Q>0` transcendental; `Q` algebraic as control | `Q^(−1/(2N))` transcendental iff `Q` is, so `ι` is injective; `ι(z)=ι(s)^N=Q^(−1/2)`; algebraic `Q` gives no field map | true | none |
| 2.3: fibre `Q_T=Q⁻¹`, `√Q_T=ι(z)` | `Q=4` as arithmetic control; hypotheses of §4.7 | `√(1/4)=1/2=4^(−1/2)`; `Q_T>0`, `Q_T≠1` since `Q≠1`; §4.7 takes `U` at parameter `√Q_T` | true | none |
| 2.3: `(F⊗F)∘(ι(s)c_gen)=T_Jimbo∘(F⊗F)` | eigenvalues for general `N`; `N=2` against the supplier's example; two-colour block | `c_gen`: `q^(1−1/N)`, `−q^(−1−1/N)` (`N=2`, `q=t²`: `t`, `−t⁻³`, as the supplier prints); times `q^(1/N)`: `q`, `−q⁻¹`. Native Jimbo: `q`, `−q⁻¹` | true at the T level | N01 |
| same, matrix | `v₁` highest, `Θ=1+(q−q⁻¹)F⊗E`, `c=τDΘ` | block on `(v₁v₂,v₂v₁)`: `[[q−q⁻¹,1],[1,0]]`; native Jimbo block `[[0,1],[1,q−q⁻¹]]`: equal after reversing the colour order, no sign | true with `F` order-reversing | none |
| same, at the g level (control) | `gᵢ=√Q Tᵢ` | right side eigenvalues `Q_T`, `−1`; left `√Q_T`, `−1/√Q_T`; differ by `√Q_T` | false in that reading | N01 |
| 2.3: "normalized Hecke generator = `z^(1/N)` × checked braiding" (cites the changed text) | `s=z^(1/N)` | eigenvalues `z`, `−z⁻¹`; the same operator as `s·c_gen` | consistent | none |
| 2.3: intertwining `E_i,F_i,K_y` and the coproduct | both suppliers' conventions read | both: `Δ(E_i)=E_i⊗1+K_i⊗E_i`, `Δ(F_i)=F_i⊗K_i⁻¹+1⊗F_i`, `Δ(K_y)=K_y⊗K_y`; `K_y` on weight `λ` is `q^⟨λ,y⟩` | same convention | none |

The rows for the statements this change does not touch stand as in the previous review, of `2df0a3a`.

- Source locators checked against the text: none new; the change adds no locator and alters none.
- Library declarations opened at the pin: none new; the change names no library declaration.
- Cross-roadmap citations resolved: TypeAHeckeAlgebras §4.7 with its Conventions 1, §2.4, §3.10, §3.11 (main); QuantumEnvelopingAlgebras Conventions, §§1.1, 1.2, 2.3 (main: arbitrary field `k`, `q` not a root of unity; presentation, Hopf structure, category O and integrable highest-weight modules); GenericQuantumGroupTensorCategories Conventions, §1.1 and worked examples (open head: `s^L=q`, `c=τR`, Cartan factor `b(λ,μ)`).
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. QuantumEnvelopingAlgebras is on main and earlier in the merge order.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; the file is unchanged since the previous review, so the signatures and the one-tactic probe stand. No change outside the folder.
- Pull-request text: "This revision changes only README§2.3", the embedding `s↦Q^(−1/(2N))`, `Q_T=Q⁻¹`, the naming of QuantumEnvelopingAlgebras Layer 1/§2.3 and "Suggested.lean and metadata are byte-identical" agree with this head; no sentence contradicted.
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, TypeAHeckeAlgebras, GeometricTopology, DiagrammaticCoherence; the principal evaluation and Hall norm are DoubleAffineHeckeAlgebras §3.2 (cited); the Hecke algebra, characters and Jimbo action are TypeAHeckeAlgebras §§1.2, 1.7, 2.4 (cited); the real-parameter commutant equality is TypeAHeckeAlgebras §4.7 (cited); the generic-parameter bridge and its comparison with the §4.7 fibre are stated nowhere else (owner: this roadmap).
- Source independence: changed passages only; 2 passages compared (the bridge paragraph and the Needs line of 2.3); they describe roadmap sections and a computed parameter dictionary and take no wording from a source, none shared; largest share Gorsky–Neguț, about 20 of about 100 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.
- Research link: The headlines are Cherednik's DAHA–Jones construction (2011, 2014), its stabilization and tableau formula by Gorsky–Neguț (2013), the skein and cabling comparisons of Morton–Samuelson (2014) and Samuelson (2014), and the Lin–Zheng torus formula (2006); rests on the README's references and the texts read.

## Not verifiable

- The description's external arithmetic record ("69-check finite arithmetic report") and its supplier check at another commit refer to records outside the repository.
- No source text was reopened in this round: the change adds no locator.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/DAHAQuantumInvariants/README.md` line 565 credits "Original drafting assistance: **sol 6.1**" beside a person. Whether that credit stays in the folder is yours to decide.
- **Scope.** Headline 4 and §3.2 depart from the printed Theorem 1.1 of Gorsky–Neguț (factor `(1−u/χ_i)` for `(1−uχ_i)`); the support is the unknot and symmetry computations, no published correction was found. The README states the DAHA comparison as its own proof obligation.
