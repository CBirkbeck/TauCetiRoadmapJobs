# Review of TensorProductCombinatorics (pull request #5317 at 3c6d6ec)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 255 changed lines since `54914d7`. Every changed passage was read against the supplier sections it now cites (SchurWeyl §§7.1, 7.2, 7.5, 7.10, 7.11 at this head; ClassicalGroups Layer 6A and RootSystems §3.2 on `main`) and against the pinned Tau Ceti; the three small corrections of the previous review are repaired, and the title and description agree with the head. Accepted, with no finding and two small corrections, neither blocking: one on the root model that §2.3 now states, one on untouched text. Nothing is left for a human to decide.

## C01 — §2.3 states the type-A root model without saying how it relates to the two type-A models the pinned Tau Ceti already has

An implementer reading "state the type-A root model here" (§2.3, lines 773–777) would build the roots `e_i − e_j` and their reflections from nothing. The pinned Tau Ceti has `TauCeti.SplitTorus.coordinateRootDatum` (`TauCeti/Algebra/AlgebraicGroup/SplitTorus/RootDatum/Basic.lean`): the root datum of all `e_i − e_j` on `σ →₀ ℤ` against `σ → ℤ` with the dot pairing, with its reflection formulas; and `(TauCeti.DynkinType.A n).rationalRootSystem` with `TauCeti.DynkinType.typeARationalWeylGroupEquiv` (`TauCeti/LinearAlgebra/RootSystem/Weyl/TypeA/Basic.lean`), the pinned rational system in fundamental-weight coordinates, which is the model RootSystems §3.2 compares with. Neither is the sum-zero pairing over ℚ, so §2.3's model is not a duplicate, and ℚ is needed because `TauCeti.kostantMultiplicity` asks for `Invertible 2`. One clause would save the rebuild: for instance, that the model is the rational form of `TauCeti.SplitTorus.coordinateRootDatum (Fin n)` restricted to the sum-zero hyperplane, with both declarations listed in the *Needs:* line.

## C02 — Untouched text: the pinned Tau Ceti also proves five Layer 1 and §2.1 statements that `Suggested.lean` still carries with `sorry`, on carriers the file copies

The change takes the four §2.3 restatements out because the pin proves them; the same holds for five statements it did not touch. At the pin, `TauCeti.Hive.boundary_antitone` (`TauCeti/Combinatorics/Hive/Boundary.lean`), `TauCeti.Hive.finite_fixedIntegerHive` (`Hive/Fibre.lean`), and `TauCeti.Hive.gt_reconstruction_iff`, `TauCeti.Hive.gt_completion_of_uniform_input_gap`, `TauCeti.Hive.exists_stable_gt_equiv` (`Hive/GelfandTsetlin.lean`) are proved with the same hypotheses and conclusions as the declarations of those names in `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean` (lines 106, 115, 325, 338, 350). The file's `Hive`, `FixedIntegerHive`, `hiveCount`, `productBoundary` and `gtCompletion` are its own copies of `TauCeti.Hive.*`, so the headlines that remain (associativity, PRV, saturation, stretching, the Hermitian characterization) are stated on a hive count that is not the one §2.3's *In Tau Ceti:* line names. A separate change would give §§1.1, 1.2 and 2.1 their *In Tau Ceti:* lines, drop the five restatements, and state the remaining headlines on `TauCeti.Hive.hiveCount` and `TauCeti.Hive.productBoundary`.

## Previous findings

- none: the previous report (of `685601b`) had no findings. Its three small corrections, all on text then untouched, are accounted for here.
- C01 of that report — repaired: §2.3 has the line "*In Tau Ceti:* the five statements above are `TauCeti.Hive.schur_mul_eq_finsum_hiveCount` (over every commutative semiring), …", and the four restatements are gone from `Suggested.lean`, whose docstring names them.
- C02 of that report — repaired: the first Check of §7.2 reads "would scale the image by 1/(2π) and flip it".
- C03 of that report — repaired: §2.3 reads "state the type-A root model here: the root pairing of type `A (n−1)` on the sum-zero hyperplane of ℚⁿ … its Weyl group is Sₙ by RootSystems §3.2", and §2.6, the Layer 2 Dependencies, the scope list and the RootSystems contract entry cite §3.2 or Layer 3 instead of Layer 5.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 bullet 1 and `TauCeti.Hive.schur_mul_eq_finsum_hiveCount` | n = 2, λ = μ = (1,0); n = 1 | γ = (2,0), (1,1): count 1 each, 3 + 1 = 4 = 2·2; n = 1: x·x = x², only γ = (2) | holds; pin proves it over every commutative semiring, as the line says | none |
| §2.3 bullets 2–4 and the three `TauCeti.Hive` theorems | signatures at the pin against the bullets | Hom from `V_γ` to `V_λ ⊗ V_μ` = `hiveCount (productBoundary λ μ γ)`; invariants = `hiveCount ![λ, μ, ν]`; symmetry in the first two | same statements | none |
| §2.3 bullet 5 and `hiveCount_productBoundary_shift` | a = 0, b = 1 on ((1,0), (0,−1), (0,0)) | count 1 before; after the shift ((1,0), (1,0), (1,1)), count 1 | holds; the pin has shifts (a, b, a+b) | none |
| §2.3 sum-zero root model | n = 2; n = 3 | n = 2: roots ±(1,−1), pairing 2, Weyl group of order 2; n = 3: ⟨e₁−e₂, e₂−e₃⟩ = −1, six roots, S₃ | a root pairing of type A(n−1); dot form is definite on the hyperplane | C01 |
| §2.3 map `ζ = Σ_(k<n) (Σ_(i≤k) ζ_i)(e_k − e_(k+1))` | ζ = (1,−1); (1,0,−1); (2,−1,−1) | 1·(1,−1); (1,−1,0) + (0,1,−1) = (1,0,−1); 2(1,−1,0) + (0,1,−1) = (2,−1,−1) | identity on sum-zero ζ; coefficient of e_j is S_j − S_(j−1) = ζ_j, S_n = 0 | none |
| §2.6 against §2.3's model | N = 3, c = (a,b) | partial sums invert the difference map; count min(a,b) + 1, as the Check says | consistent | none |
| §2.7 and contract entry: H_sc restriction is `V_λ⊗V_μ` twisted by c ↦ c^(∣λ∣) | n = 1, weights a = −1, b = 2, (g,c) = (3,2) | (cg)^a g^b = 6⁻¹·9 = 3/2 = 2⁻¹·3¹ = c^a g^(a+b); ClassicalGroups' Check gives 3/2 | holds | none |
| Contract entry: subgroups H ⊇ Δ correspond to normal N by (g,h) ∈ H iff gh⁻¹ ∈ N | H = Δ, H_det, H_sc, P | N = 1, SLₙ, Z(G), G; (g,g)(a,1)(g,g)⁻¹ = (gag⁻¹,1) gives normality | holds; Layer 6A states both maps and the order comparison | none |
| Contract entry: `c^κ_(μ,ν) = 0` unless ∣κ∣ = ∣μ∣+∣ν∣, by `TauCeti.isEmpty_lrTableau_of_card_ne` | declaration at the pin | hypothesis `outer.card ≠ inner.card + μ.card`, conclusion `IsEmpty (LRTableau inner outer μ)` | as cited | none |
| §6.5 with SchurWeyl §§7.5, 7.10 | Gr₂(ℂ⁴) | s_(1)² = s_(2) + s_(1,1) in Λ_ℤ (§7.10's Check) maps to σ_(1,0)² = σ_(2,0) + σ_(1,1); s_(3) ↦ 0 | consistent | none |
| §8.2 with SchurWeyl §§7.2, 7.11 | T = 0 2 / 1, n = 3 | rotate and complement by i ↦ 2−i: · 1 / 0 2; rectify: 0 1 / 2 = evac(0 2 / 1), as §7.11's Check | holds | none |
| §7.2, first Check | generator iH against −2πiH | iH = −(1/(2π))(−2πiH): range 1/(2π), sign reversed | holds as now written | none |
| Layer 1 and §2.1 restatements (untouched) | five names at the pin | same hypotheses and conclusions under `TauCeti.Hive`, on the library's carriers | proved at the pin | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | SchurWeyl §§7.1–7.2 | yes | yes | skew carrier and content (§7.1); Littlewood–Richardson tableaux, reading word, ballot condition (§7.2) |
| §2.3 | SchurWeyl §7.2 | yes | yes | the rule in every finite alphabet over every commutative semiring |
| §2.3 | ClassicalGroups Layers 3–4 | yes | yes | unchanged citation |
| §2.3 | ReductiveGroups Layer 6 | yes | yes | unchanged citation |
| §2.3 | RootSystems §3.2 | yes | yes | Weyl group of a base of Cartan type A n is `Equiv.Perm (Fin (n+1))`, action on `eᵢ − eⱼ`; no spanning hypothesis |
| §2.4 | SchurWeyl Layer 7 | yes | yes | `ω` and transposition (§7.5), vertical Pieri (§7.2) |
| §2.6 | RootSystems §3.2 | yes | yes | as for §2.3 |
| §2.7 | ClassicalGroups Layer 6A | yes | yes | four subgroups, classification for n ≥ 2, "Restriction and characters": Δ, H_sc (n > 0), H_det |
| §6.5 | SchurWeyl §§7.5, 7.10 | yes | yes | Λ_R for every commutative ring, Schur basis, specialisation; the rule in Λ_R |
| §7.2 | LieGroups Layer 8 | yes | yes | unchanged citation (only the Check of §7.2 changed); §8.1 complete flags, §8.2 Bruhat cells, §8.5 `H⁰(G/B⁺, E_{−λ}) ≃ L(λ)*`, the character §7.2 retains; Layer 8 untouched by this pull request |
| §7.2 | HamiltonianReduction R1, R2 | yes | yes | unchanged citation; R1.3 fixes `ι_(ξ_M) ω = dμ_ξ`; R2.2 the KKS form and orbit moment map, R2.6 the `U(n)` pairing `−i tr(HX)` |
| §7.2 | ComplexKahlerGeometry K7 | yes | yes | unchanged citation; §7.2 (K7.2) normalises `∫_(ℂP¹) ω_FS = 1`, `ω_FS = (i/(2π))∂∂̄ log`, which gives the changed Check its unit interval |
| §7.2 | ConvexityToric Layer 3 (T3) | yes | yes | unchanged citation; T3 is Layer 3 by that README's own labelling; §3.1 chamber quotient `k*/K` and the sign transport `Φ = −μ`, §3.2 Hermitian orbits and Schur–Horn |
| §7.2 | ClassicalGroups Layer 3 | yes | yes | unchanged citation; §3.3 highest weight with one-dimensional weight space and the irreducible `V_λ`, whose highest vector spans it cyclically |
| §8.2 | SchurWeyl §§7.1–7.2, 7.11 | yes | yes | slides and rectification; standard and semistandard evacuation; item 3 of §7.11 |
| §8.2 | ClassicalGroups Layer 6 | yes | yes | unchanged citation |
| §9.2 | SchurWeyl §7.1 | yes | yes | inward and reverse slides, rectification |
| Layer 2, 6, 8, 9 Dependencies | the sections above | yes | yes | same sections as the *Needs:* lines |
| Supplier contracts, SchurWeyl | §§7.1–7.2, 7.5, 7.10, 7.11 | yes | yes | each clause read against its section; the size condition is credited to Tau Ceti, not to §7.2 |
| Supplier contracts, ClassicalGroups | Layer 6A | yes | yes | Goursat maps and order comparison; restriction statements |
| Supplier contracts, RootSystems | Layer 3, §3.2 | yes | yes | no sum-zero model is attributed to RootSystems any more |

- Change against `main`: `README.md` (193 lines) and `Suggested.lean` (62 lines); no heading, layer or item removed or retitled; four Lean declarations removed, each proved at the pin and named in §2.3 and the docstring; nothing changed outside the seven folders the pull request owns. The removed Downstream-consumers bullet named a consumer that ClassicalGroups Layer 6A disclaims ("No tensor-multiplicity computation is a prerequisite").
- Source locators checked: 0 new ones; the change adds no source locator. Of the sampled targets, §§2.6, 2.7, 6.5 and 8.2 fall in changed sections, and only their supplier citations changed.
- Library declarations opened at the pin: 6 cited by the change (five in `TauCeti/Combinatorics/Hive/Multiplicity.lean` and `Hive/GelfandTsetlin.lean`, one in `TauCeti/Combinatorics/Young/LittlewoodRichardson/Basic.lean`), `TauCeti.Hive.hiveCount`, `TauCeti.Hive.productBoundary`, `TauCeti.kostantPartition`, `TauCeti.kostantMultiplicity`, and the declarations named in C01 and C02.
- Cross-roadmap citations resolved: the 21 rows above, against SchurWeyl and LieGroups at this head and ClassicalGroups, RootSystems, HamiltonianReduction, ComplexKahlerGeometry and ConvexityToric on `main`.
- Dependency check: `depcheck: 39 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings, no error and no other warning. The worker's automatic checks all passed (one note of form on `import Mathlib`, not raised).
- Pull request text against the head: the title (6 citations + 5 closed against PDE); the sentences on §2.3's *In Tau Ceti:* line and the four removed restatements, the root model and the RootSystems citations, the §7.2 Check, §8.2, the §2.7 docstring, the removed bullet, the Layer 6A entry and `STATUS.md` left as found. None is contradicted and no change to this folder goes unstated. The description has no summary block.
- Downstream use: not repeated; this is a review of a change, and the change removes no headline that is not proved at the pin.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody. The diagonal overgroups and their restrictions are ClassicalGroups Layer 6A's, which §2.7 cites and which names §2.7 as its consumer: one owner, one direction. Skew tableaux, the Littlewood–Richardson rule, evacuation and Λ_R are SchurWeyl's. The sum-zero type-A model is stated in §2.3 only; RootSystems and Tau Ceti hold other models (C01). SchubertGeometry and KacMoody share nothing the change touches. Three other open pull requests change this folder; the description's shared-folder paragraph gives the order rule.

Source independence: changed passages only; 5 passages (the §2.3 root model, its *In Tau Ceti:* line, the SchurWeyl, ClassicalGroups and RootSystems contract entries) compared with the supplier sections they paraphrase and with no source text, since none cites a source; none shared beyond what the definitions force. Largest share of locators: Henriques–Kamnitzer and Knutson–Tao–Woodward, 23 mentions each of about 94. Contents not compared: the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Littlewood–Richardson cone (Knutson–Tao–Woodward 2004), the octahedron-recurrence proof of the rule (Knutson–Tao–Woodward 2004) and the crystal commutor (Henriques–Kamnitzer 2006). Rests on the README's summary and references.

## Not verifiable

- Buch, *Notes on Grassmannians*, §3 (cited by the sampled §6.5, in a sentence the change does not alter): the sources service could not reach a copy on this run.
- Fulton, *Young Tableaux*, §§9–10 (§6.5) and chapters 1–3, §§5.1–5.3: no legal copy online; the README says so itself.

## Source issues

- none

## For the human reviewers

- none
