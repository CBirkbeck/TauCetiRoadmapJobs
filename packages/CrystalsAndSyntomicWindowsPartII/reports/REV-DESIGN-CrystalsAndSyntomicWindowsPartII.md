<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48181#issuecomment-8136804742 -->
Review (codex) of f2fd8a4

Verdict: needs_changes

**Source independence:** 15 passages compared with 4 sources; no copied expression identified. Largest share OAI26lib, 56 of 68 distinct README source locations, counting a formal file once and a numbered print/manuscript locator once, excluding library and roadmap citations. Contents comparison used the formal module inventory and imports rather than a nonexistent book table of contents: independent mathematical layers.

**Research link:** The README and OpenAI (2026), OAI26TCD §13.2.1 and §13.2.2, connect height-one groups and biextension duality to the function-field BSD leading coefficient. OAI26lib's assembly uses Cartier, PulseTheory and RestrictedV in that formal route. SGA3-VIIA 6.1 and 4.3 supply the classical group-scheme foundation.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed pulse and Cartier targets. The field is algebraic geometry; SGA3-VIIA supplies the classical restricted-Lie and Verschiebung background. The assembly connects the formal targets to function-field BSD. Native derivations, schemes and invariant derivations are already present at the pins.

1. **F01** (P1) The integration, transport and restricted-power targets form a dependency cycle.

   The implementer cannot start any of these three scheduled targets. In `packages/CrystalsAndSyntomicWindowsPartII/design/plan.json`, target `2.3.a` needs `2.3.c` (line 516), `2.3.c` needs `2.3.b` (line 562), and `2.3.b` needs `2.3.a` (line 537). This is a real distinction between the two integration assertions: the first assertion in README §2.3(a), line 410, constructs an integrator without a restricted power; its local companion, lines 413–415, also asserts the identity involving `v^[p]`, which is defined only in (c). The construction of transport in (b), line 430, needs only the first assertion.

   Keep the basic integration assertion as `2.3.a`, without the edge to `2.3.c`, and schedule the local companion's restricted-power identity separately after (c), retaining it as a target. The resulting dependencies are basic integration → transport → restricted power → the local companion. This preserves the local statement of the filed text, board issue 45402, §3(a), and agrees with the source division between OAI26lib `SyntomicCohomology/Integrator.lean`, `PAction.lean`, `Restricted.lean` and `LocalIntegrator.lean`. The README section check does not inspect the three clause-level edges inside the single heading §2.3.

2. **F02** (P2) The proof of note existence invokes a tangent-splitting construction with a stronger smoothness hypothesis.

   The route supplied for §3.5(a)(i) does not cover its stated inputs. The theorem in `packages/CrystalsAndSyntomicWindowsPartII/design/README.md`, lines 728–731, assumes a locally Noetherian base and a finite tangent basis for `Y`; the construction invoked at lines 735–743 is Addition 2(a), whose hypothesis at line 1194 is that `Y` is smooth. A tangent basis does not imply smoothness: over `𝔽_p`, `Y = α_p` has `Tan(Y)(R) = {εa : a ∈ R} ≅ R` naturally for every `𝔽_p`-algebra `R`, since `(εa)^p = 0`, but `α_p` is not smooth. Taking `X = 0`, the trivial biextension and the rank-zero universal extension gives an instance of (i) to which the stated Addition 2(a) cannot be applied. OAI26lib `Biextensions/NoteMatrix.lean`, `InkNote.exists_note`, extraction lines 97–102, likewise has no smoothness assumption on `Y`.

   Plan the missing general form of the tangent-splitting construction alongside Addition 2, and record it in the same `gaps` entry: a finite locally free cotangent module at the identity, with the corresponding base-change identification, suffices. The row torsor is smooth over `Y` even when `Y` is not smooth over the base, and its tangent sequence splits when the target tangent module is locally free. Cite that general form in (i), keeping the filed smooth form of Addition 2 and the filed theorem (i). On the test case, the row is `𝔾_m × α_p`, its tangent sequence is `0 → R → R² → R → 0`, and its splittings form an affine line, so this repair includes the omitted instance.

3. **F03** (P2) The tensor map in the comparison with Milne requires the Frobenius-twisted action on closed forms.

   With the ordinary scalar action, the displayed map in the Nearest text paragraph of §2.4, README lines 556–562, is not a map on the asserted tensor product. MilneADT III, Theorem 5.6, printed p. 268, uses forms on `X′`; the explanation following Lemma 5.8, printed p. 270 (extraction lines 9713–9721), specifies that `a ∈ O_X` acts on this first form module by `a^p`. The roadmap drops both `X′` and that convention.

   For a concrete witness take `X = Spec 𝔽_p[T,T⁻¹]`, `N = μ_p`, a Lie generator `e` with `e^[p] = e`, and `ω = dT/T`. In the ordinary tensor product, `(T^p e) ⊗ ω = e ⊗ T^pω`. The proposed formula sends these representatives to `(T^p − T^(p²))e ⊗ ω` and `(T − T^p)e ⊗ ω`, respectively. They differ, also at `p = 2`. Write the first term as `𝔫 ⊗_(O_X) F_*Z¹` in this absolute example, or retain Milne's `Ω¹_(X′/S),closed` and define its scalar action. With `a·ω = a^pω`, the balanced representatives `(ae) ⊗ ω` and `e ⊗ a^pω` both map to `(a − a^p)e ⊗ ω`. The units example can keep its simpler additive-sheaf notation. This corrects mathematics also present in the filed text, board issue 45402, §4, Nearest text; it is not a request to weaken the filed Cartier theorem.

4. **F04** (P2) The family supplier references omit the section signs needed to preserve their dependency edges.

   The explicit convention in README lines 95–98 defeats the required interpretation of supplier references. For example the Needs paragraph of §3.5, lines 875–881, writes `CrystalsAndSyntomicWindows 2.3(a)` and `AbelianDualityAndLiftingPartII 1.2(b)`; the Dependencies paragraph, lines 896–903, repeats this form. Sections 1.1, 1.2, 2.3, 2.4 and 2.8 use it as well. These are prerequisite references, not merely names in explanatory prose: an unsigned id can be read as an internal id, and future sections with the same number can cause a supplier edge to disappear.

   Replace that convention and put the full roadmap name and `§` before every individual section, or use `§§` for a list belonging to one roadmap. For example use `CrystalsAndSyntomicWindows §§2.3(a), 2.3(b), 2.3(d)–2.3(i) and 3.4` and `AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) and 1.2(e)`. Apply the same correction to the plan's roadmap prerequisites. This preserves the intended owners and statements. The zero counts printed by the automatic checks do not establish that these unsigned edges were checked.

5. **F05** (P2) The finite-basis Check does not give two admissible expansions when p is two.

   The second Check of §1.6 claims to refute uniqueness using two allowed coefficient tuples, but one tuple is outside its definition in characteristic two. README lines 375–376 use exponent `(2,0)` for the family `(T,T²)`, whereas §1.6, lines 349–351, requires every exponent to be strictly less than `p`. At `p = 2`, the equality of monomials is true but the first expression is not a permitted expansion.

   Keep this negative control and distinguish the two cases. For `p > 2` the existing witness works. For `p = 2` use `T² = T^2·t_1^0 t_2^0 = 1^2·t_1^0 t_2^1`: the coefficient at `(0,0)` is `T` in the first tuple, while the coefficient at `(0,1)` is `1` in the second. Both tuples are admissible and distinct, and both sums are `T²`.

**Summary.** The design needs changes for five findings: a cycle in the target plan, a smoothness mismatch in the note construction, a missing scalar twist in the comparison with Milne, unsigned supplier citations, and an invalid characteristic-two Check. The three headline results and all five numbered sections of the filed text are retained. There are no small corrections or format notes; elaboration is unavailable in this design lane, and three family suppliers could be compared only with their filed targets.

## Questions for the author

The contracts in README lines 1069–1089 name CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII. Their supplied board folders contain filed targets and target-stage text, but no designed README was available; the named roadmaps were absent from main and the supplied open-head catalogue. Which designed supplier heads fix these section ids? The target texts describe the relevant mathematics, but do not let this review certify the contracts or their final order. This is recorded as a verification limitation rather than a finding that the mathematical owners do not exist.

## Filed text

Compared the filed text of board issue 45402, including hypotheses, class arguments, status paragraphs and supplier ownership. No earlier correction report applies.

| filed section | design location | result |
|---|---|---|
| §1, derivations and logarithmic derivatives, clauses (a)–(f) | §1.1(a)–(f) | Reworded; the finite-chain form, locality, absolute derivations and source statuses remain. The already-owned powers, localisation and rank-one identities are cited. |
| §2, unit p-bases, clauses (a)–(f), Laurent examples, lifting and dual numbers | §1.2 | Reworded; retains arbitrary rings, the separate unit condition, coefficient roots, strict-local stability, non-Noetherian generality, elementwise square-zero lifting kernel and the all-natural-number dual-number assertions. |
| §3, transport, restricted power and integration, clauses (a)–(f) | §2.3 | Reworded; local integrator and its restricted-power identity remain. R01 concerns scheduling, not a missing filed result. |
| §4, all ten Cartier clauses and Nearest text | §2.4 | Reworded; point exactness, smooth/strictly-henselian hypotheses and the class-free formal instance remain. R03 corrects the inherited comparison notation. |
| §5, notes, pulse definition and ten laws, (Pulse), (RV), lifting route | §3.5 | Reworded; keeps (Dual), (Rig), (FV), (AS) for (Pulse), and (Dual), (Rig), (UV), (Pulse) for the filed proof of (RV). The stronger §2.8 result is additional; it does not replace the filed theorem. |
| Addition 1 | GaussManinAndKatzPCurvature planned addition, README lines 1126–1157 | Reworded; all three clauses retained, including the rank-one-projective hypothesis and the local-ring citation of PCurvature §2.3. |
| Addition 2 | AbelianSchemesAndArithmeticModuli planned addition, lines 1193–1224 | Reworded; smooth form and all three clauses retained. R02 asks for an additional general form to support the broader note theorem. |
| Addition 3 | ReductiveGroupsPartII planned addition, lines 1164–1185 | Reworded; retains general smooth groups, connected closed fibre, `df = 0`, and the vector-group specialization. |

The opening end goal and the intermediate roadmap chain are carried in the Summary, lines 3–9. The shift from the filed section numbers to `1.1`, `1.2`, `2.3`, `2.4`, `3.5` preserves subjects. Family supplier numbering is provisional to the extent described under Not verifiable; no replacement by a different owner was found.

## Beyond the filed text

The substantive additions are §1.6's finite-family theory (including rank zero), §2.7's small-étale-sheaf sequence, §2.8's general smooth-group Verschiebung comparison, and the invariant-derivation comparison in §2.3(c). Additional Checks distinguish the Frobenius twist, the transport correction term and sheaf exactness from exactness on global sections. The existing filed special cases remain targets. The three supplier additions themselves were already in the filed text.

## Verified sound

Read the three design inputs, all five filed sections and their three additions. The plan has 32 targets in three mathematical layers and three declared supplier additions. The manifest contains the four cited works. No unverified-locator flag was found. The source and library checks below are readings at the supplied versions, not a claim to have rebuilt the external formal development.

Filed text: 5 sections compared, plus 3 additions; departures: none.

The generality is appropriate: no restriction to good primes, perfect base fields for the group statements, or finite-type p-basis rings was substituted. There is no algorithmic deliverable, machine path, sorry-valued data or `set_option` in the design. This is an extension of the first part, with the first part's objects imported, not a second plan for them. No second copy of this roadmap on main was found.

The headline list is: the pointwise Cartier theorem and its étale-sheaf extension (§§2.4, 2.7); the restricted-power/Verschiebung theorem (§2.8, with the filed dual-pair version retained in §3.5(e)); and pulse existence with its ten laws (§3.5(c), (d)). This is a design, with no `Suggested.lean` supplied. Consequently there are zero sorried Lean declarations to probe for padding, and no declaration/import/docstring correspondence to test yet. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean command was run and no passing-build claim is made.

The adversarial computations use `δ = T∂/∂T`, with `π` extracting the p-th root of the exponent-zero residue class. `F` denotes Frobenius. These are explicit test computations, not substitutes for the source/theoretical checks.

| statement | instances tried | values on the two sides | result / change |
|---|---|---|---|
| Conventions: logarithmic sign and tick | `𝔾_m`, `x=T`; dual unit `2+ε` over `𝔽₃` | `(T+εT)/T = 1+ε`, tangent value `1`; reversed quotient gives `−1=2` at `p=3`. `tick(2+ε)=2`, not `1`. | Sign and unit normalization fixed. |
| 1.1(a): p-th iterate, constant scaling | `∂` and `δ` on `𝔽₂[T]`, `𝔽₃[T]`; scale by `c∈𝔽_p` | `∂^p(T^m)=m(m−1)…(m−p+1)T^(m−p)=0`; `δ^p(T^m)=m^pT^m=mT^m`; `(cδ)^p(T^m)=c^pmT^m`. | Agrees; characteristic-zero control `∂²(T²)=2`, Leibniz RHS `0`. |
| 1.1(b): finite chain | `p=2,3`, `Dx_i=a x_(i+1)` | At 2: `D²x₀=a²x₂+(Da)x₁`; at 3: `D³x₀=a³x₃+3aDa x₂+(D²a)x₁`, with middle term `0`. | Agrees; no division by `a` in the final statement. |
| 1.1(c): edge | `R=𝔽₃[T]`, `D=∂`, `x=y=T` | `edge(T²)=T²+2Tε=(T+ε)²`; reduction gives `T²`. Replacing `D` by the nonderivation `∂²` gives `T²+2ε` versus `T²`. | Real ring-map condition excludes the wrong model. |
| 1.1(d): fixed points | `s=id` on `𝔽_p[T]`, `D=∂`; `s′=F` | `D(s(T))=1`, while `D^p(s(T))=0` and `D(s′(T))=D(T^p)=0`. | Forward implication holds; converse correctly absent. |
| 1.1(e): dlog and naturality | `𝔾_m`, units `T,T²`, `δ`; map `T↦U²` with `δ′=(1/2)U∂_U` at `p=3` | `dlog(T³)=0=1+2`; `δ′(U²)/U²=1`, the image of `dlog_δ(T)`. For `𝔾_a`, `dlog_δ(T)=T`. | Additive-frame and multiplicative-unit conventions agree. |
| 1.1(f): localisation and detection | `P=(T)` in `k[T]`; invert elements outside `P` | For `f=Tg`, `∂f mod P=g mod P`; hence derivative zero iff `f∈P²`. For the zero family, `f=T` passes derivative test but `sT∉P²` for `s∉P`. `∂(T⁻¹)=−T⁻²`. | Both detection directions and denominator rule agree. |
| 1.2(a),(b): PB, coefficients and Euler identity | `p=2`, `R=𝔽₂[T,T⁻¹]`, `x=T²+T` | Coefficients `(T,1)`, `πx=T`, `δx=T`, `δ^(p−1)x=T=x−(πx)^p`; `π(T²)=T`. | Agrees; `π` cannot be the coefficient projection without taking roots. |
| 1.2(a): reducedness and zero ring | `𝔽_p[ε]/ε²`; zero ring; nonzero perfect field | `ε^p=0^p=0` destroys coefficient uniqueness in the first ring. Zero ring has one element and one coefficient tuple. In a perfect field `t=(t^(1/p))^p=1^p t`. | Correct boundaries, no hidden domain requirement. |
| 1.2(c),(d): free Frobenius and constants | Laurent ring at `p=2,3` | Frobenius bases `{1,T}`, `{1,T,T²}` have sizes `2,3`; `ker δ=𝔽_p[T^p,T^−p]`; `δ(T^i c)=iT^i c` for `δc=0`. | Rank and eigenspace calculation agree. |
| 1.2(e),(f): stability and descent | Localise Laurent ring to `𝔽_p(T)`; `X=𝔾_a,𝔾_m` | `T⁻¹=(T⁻¹)^p T^(p−1)`; `δ(T^p)=0` and its Frobenius preimage is `T`; `δT=T≠0`, so `T` has no such preimage. | Tests both implications and localisation coefficients. General schemes use effective descent. |
| 1.2 Laurent ends | At infinity write `U=T⁻¹`; at zero use `T` | `δ(U)=−U`, `δ(T)=T`; `π(U^p)=U`, `π(T^p)=T`. | End sign agrees with the filed normalization. |
| 1.2 lifting negative control | `R=ℤ[T,T⁻¹,X]`, target `ℤ/p²`, fixed image of `T=1` | Maps with `X↦0` and `X↦p` have the same reduction and same `T` but differ on `X` by nonzero `p`. | Shows why prescribing one coordinate requires the one-element basis. |
| 1.2 dual numbers | `R=ℤ`, `p=0,1,2`, `a+bε` | At `p=0`, divisibility means `(a,b)=(0,0)` on both sides; at `1`, both sides always true; at `2`, `2+4ε=2(1+2ε)`, whereas `2+ε` is not divisible. | All-natural-number statement survives junk values. |
| 1.6: finite and empty families | Perfect `k`, two Laurent variables, `p=2`; empty family | Basis `{1,T₁,T₂,T₁T₂}` has rank `4=2²`; `δ₁(T₁T₂)=δ₂(T₁T₂)=T₁T₂`; joint constants are `k[T₁^±2,T₂^±2]`. Empty expansion map is `c↦c^p`, bijective iff perfect, rank `p⁰=1`. | Generalization checks; separate bad-family witness is R05. |
| 1.6: dependent family | `(t₁,t₂)=(T,T²)`, `p=2` | Exponent `(2,0)` is outside `{0,1}²`; repaired tuples give `T²·1=T²=1·t₂`. | R05. |
| 2.3(a): integration | Over `R` of characteristic `p`, base derivation zero, `v=1` | For `𝔾_a`, `A=R[z]/z^p`, `E(z)=1`, `x=z`: `dlog_E x=1`, `dlog_(E^p)x=0`. For `𝔾_m`, `A=R[z]/(z^p−1)`, `E(z)=z`: values `1,1`. | Integrates both different p-maps; final identity belongs after (c), R01. |
| 2.3(b),(d): transport and scaling | `𝔾_a`, `D=∂`, `a=T`, `v=1`, `p=2,3` | `Θ_(TD)(T)=(TD)^(p−1)T=T`; RHS `T^p D^(p−1)1+(TD)^(p−1)T=T`; omitted-correction RHS `0`. | Nontrivial positive and negative controls. |
| 2.3(c),(e): restricted power | `𝔾_a,𝔾_m`, `v=1,T` | Additive group gives `0,0`; multiplicative group gives `1,T^p`. For `δ_v=vT∂_T`, `(δ_v)^p(T)=v^pT` when `v` is a base scalar. | Excludes zero and identity p-maps; matches invariant derivations. |
| 2.3(f): strict-local integration | `𝔾_m`, `v=1`, and `𝔾_a`, `v=T`, over a strict henselisation of the Laurent ring | Multiplicative solution `x=T`: `dlog_δx=1`, `Θ_δ1=1`. Additive solution `x=T`: `δx=T`, `Θ_δT=δ^(p−1)T=T`. | Fixed-transport condition has the expected values. |
| 2.4: Cartier and Cross | `𝔾_a,J=0`; `𝔾_m,J=id`; wrong `𝔾_m,J=0` | For `𝔾_a`, `C=π`, `πδ(T)=0`, `π(T^p)=T`. For `𝔾_m`, `C(dlog T)=π1−1=0`. Wrong `J=0` gives `C(dlog T)=1`, and Cross gives `1≠0`. | Cross is essential, not a vacuous parameter. |
| 2.4: units and last surjectivity | Laurent ring; strict henselian extension | `dlog(cT^m)=m mod p`; its kernel is exactly units with exponent divisible by `p`. Constant coefficient of `πb−b` is `0`, so `1` is missed globally. If `x^p−x=−1`, then `π(x^p)−x^p=x−x^p=1`. | Separates pointwise exactness from surjectivity. |
| 2.4: Milne comparison | `μ_p` over Laurent ring, scalar `T^p` | Ordinary balanced representatives give coefficients `T^p−T^(p²)` and `T−T^p`; twisted balancing gives `a−a^p` on both. | R03. |
| 2.7: étale exactness | `R′=R[x]/(x^p−x+1)` | Polynomial derivative `−1` is a unit; `C(x^p)=1` although `1∉C(R)` for Laurent `R`. Additive case has `ker π=im δ`, coefficient by coefficient. | Sheaf statement is strictly stronger than a global-sections assertion and has the stated local witness. |
| 2.8 and 3.5(e): Verschiebung twist | `𝔾_m`, `v=T`; `𝔾_a`, `v=T` | Multiplicative: `v^[p]=T^p=F_*(dVv)` while `dVv=T`. Additive: both sides `0` because `V=0`. | Directions and semilinearity agree; no untwisted equality. |
| 3.5(a): note laws and hypothesis gap | Trivial biextension, zero note; `Y=α_p` | Both move/add equations are `0=0`; `Tan(α_p)(R)=R`, but smoothness is false. | Definition is consistent; construction gap is R02. |
| 3.5(b),(c),(d): rank-zero pulse and ink | `X=Y=0`, trivial biextension, `R=𝔽₃(T)`, `D=δ`, frame units `T,T²` | `P(T)=1`, `P(T²)=2`, `P(T³)=0=1+2`; Frobenius frames give `0`. Cartier at `T`: `1−0−1=0`, RHS empty dot product `0`. | Tests actual ink sign, Frobenius and Cartier normalization; rank-zero laws agree. |
| 3.5(c): transpose in pc-on-vectors | Formal coordinate comparison over `𝔽₃`, `M=[[1,1],[0,1]]`, `w=(1,0)`, `v=(0,1)` | `(Mw)·v=0=w·(Mᵀv)`; replacing `Mᵀ` by `M` gives `1`. | A coordinate test of the stated law, not an assertion that this matrix is an abelian scheme's `dV`. |
| Addition 1 | Laurent ring, `b=m∈𝔽_p`; constants eigenspace | `πm=m=dlog(T^m)`; for `b=1`, `ker(δ−1)=T R^p`, a rank-one summand, and `R=⊕_(i<p)T^i R^p`. | Kernel, eigenspace rank and logarithmic sign agree. |
| Addition 2(c) | Trivial torsor over zero group, `μ(a,b)=a+b+c` | Associativity gives `a+b+d+2c` both ways; identity `−c` satisfies `μ(−c,−c)=−c`; inverse of `a` is `−a−2c`, with sum `−c`. | No missing normalization assumption on the factor set. |
| Addition 3 | Strict henselian field, `G=𝔾_a`, `f=0` or `F`; disconnected `μ₂` in odd characteristic | `Φ=id` for `f=0`; for `F`, derivative `1−0=1`, and `x−x^p=y` has a root. On `μ₂`, `Φ(±1)=1`, missing `−1`. With `q=1,f=id`, `df=1`, so the theorem's `df=0` premise fails. | General theorem passes; retain `df=0` when reading its specializations. |

The transport and invariant-derivation constructions have actual universal properties, with split integrators witnessing uniqueness; they are not arbitrary maps constrained only by the desired conclusion. The finite-basis descent argument uses Frobenius faithful flatness, rather than assuming a scheme affine. Smoothness is used for strict-local integration and finite-presentation descent in §2.7, not imposed unnecessarily on every group in §2.3.

Source verification of the seeded sample:

| target | source text opened and result |
|---|---|
| 1.1 | OAI26lib `SY/DerPower.lean`, declarations `iterate_prime_mul`, `frobIter`, `frobIter_map`, `frobIter_smul`; `SY/DerScale.lean`, `iterate_prime_chain` and its scale/unit forms; `SY/Edge.lean`, `Dlog.lean`, `DlogAdd.lean`, `FixedLocal.lean`; `RingTheory/AbsoluteDerivation/Localization.lean`, `DetectsLinearTerms` and `detectsLinearTerms_localization_iff`. Hypotheses and directions agree. The source chain is infinite; the README explicitly supplies the finite-chain polynomial argument, as filed. |
| 1.2 | OAI26lib `SY/PB.lean` (PB at extraction line 29, `exists_δ`, `δ_iterate`), `PBBasis.lean` (`pushout_iff`, `faithfullyFlat`), `PBFro.lean`, `EulerBasis.lean` (`euler_basis`), `PBEtale.lean` (`stalk`), `PBFixed.lean`, `PBLaurent.lean`, `PBPad.lean`, `DualPad.lean`. The lifting kernel is elementwise square-zero and p-killed, not silently replaced by an ideal-square-zero condition. Perfect commutative coefficients suffice for the Laurent examples. |
| 1.6 | OAI26lib `RingTheory/Frobenius/PBasis.lean` defines finite-family coefficient bijectivity; the source and pinned field notion are distinguished. The general Euler/descent theorems are explicitly the design's added argument, not falsely attributed to that file. The positive multi-index argument works; R05 concerns its negative Check. |
| 2.3 | OAI26lib `SY/Integrator.lean` (`split_patch`, `integrate_nil`, `integrate`), `LocalIntegrator.lean` (`local_integrate`), `PAction.lean` (`pAction`), `PFormula.lean`, `Restricted.lean` (`rpower`), `GMTan.lean`, `GM.lean`, `PBIntegrate.lean` (`integrate`). In particular `Θ_D` is not asserted linear, and scaling includes its correction. SGA3-VIIA 6.1, printed p. 482, supports the invariant-derivation comparison. OAI26TCD §13.2.1, printed p. 64, makes only the stated coordinate contact. |
| 2.4 | OAI26lib `SY/CartierSpec.lean`, extraction lines 46–96, has all ten clauses; `SY/Cartier.lean` supplies the class-free instance. `SY/PBLog.lean` gives `C` and its naturality, and `SY/Lang.lean`, `lang`, gives precisely the strict-henselian vector-group case. MilneADT III Theorem 5.6 p. 268, Lemma 5.8 pp. 269–270 and Example 5.9 p. 270 were read: the cited numbers are correct, with the omitted twist reported in R03. |
| 2.7 | This is a new sheaf target, not a theorem falsely claimed in OAI26lib. Read the §2.4 source and the pinned conservative-point, strict-henselisation and finite-presentation interfaces used for its stalk argument. Naturality of `J` on every étale algebra is explicitly required. |
| 2.8 | SGA3-VIIA 4.2.1 p. 470, 4.3 p. 471, 4.3.3 pp. 472–473 and 6.1 p. 482 were read. They give symmetric tensors/Verschiebung and the invariant p-map. The README supplies the finite-Frobenius-kernel argument linking them, rather than claiming SGA states its exact formula at one of those locators. In the tensor calculation, the norm evaluates to `p!` times a scalar, hence `0`, including at `p=2`; primitiveness gives `δ_v^p` by iteration. |
| 3.5 | OAI26lib `BX/Note.lean` defines both note structures; `NoteMatrix.lean` and `NotePerfect.lean` prove existence with the stated assumptions. Read the supporting `TwillLift`, `FrameDetect`, `NoteDetect`, `NoteUnique`, `TickForm`, `NoteTick`, `NoteV`, `NoteF`, `Tau`, `NotePulse`, `NotePower`, `Cartier`, `Horizontal` declarations and the indicated frame/integral-model files. `PulseSpec.lean` has exactly the ten laws; `PulseProof.lean` takes the four named classes. `RestrictedSpec.lean` and `RestrictedProof.lean` give the filed (RV) form with its four inputs. `FF/Assembly/BirchSwinnertonDyer.lean`, extraction lines 234–269, supplies the three closed terms with the dependency distinctions stated in the README. OAI26TCD §13.2.2, proof of Lemma 13.7, printed p. 65, concerns the Poincaré pairing, not these pulse statements. |

Here `SY`, `BX` and `FF` denote the source paths expanded by the README's Provenance paragraph, lines 927–930. The OpenAI formal text was read at commit `25d68c0`; the manuscript's printed page 64 and page 65 headings were checked, not inferred from extraction page positions. Milne's Appendix B.4 starts on p. 314, continues on p. 315, and B.5 is on p. 315; their regular quasi-projective hypotheses are not used to prove the general group theorem here.

Pinned-library declarations opened (paths below are within the named library, at the plan's pins):

| use | declaration, file and line; relevant boundary |
|---|---|
| powers and rank-one formulas | Tau Ceti `Derivation.pPow`, `RingTheory/Derivation/PPow.lean:174`; `Derivation.pPow_smul`, same file:300; `Derivation.rankOne_pCurvature_eq`, `RingTheory/Derivation/PCurvature/RankOne.lean:148`; `Derivation.pow_add_iterate_eq_of_unit`, same file:160; `Derivation.exists_unit_horizontal_iff`, same file:273. Last theorem requires local characteristic-p ring and the specified nilpotent derivation/coordinate. |
| edges and localisation | Tau Ceti `Derivation.toDualNumberAut`, `RingTheory/Derivation/DualNumber.lean:124`; `TauCeti.derivationEquivInfinitesimalDualNumberAut`, same file:340; `IsLocalization.eq_of_leibniz`, `RingTheory/Derivation/Localization.lean:64`; `Derivation.extendOfIsLocalization`, same file:89, and its algebra-map theorem:99; `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`, `RingTheory/Derivation/Ideal.lean:75`. |
| p-basis boundary | Tau Ceti `TauCeti.IsPBasis`, `FieldTheory/Frobenius/PBasis.lean:97`, is for fields; `TauCeti.IsPBasis.coordDerivation`, `RingTheory/Derivation/PBasis.lean:108`; `TauCeti.sum_pow_mul_pMonomial_bijective`, `RingTheory/Frobenius/PMonomial.lean:143`, and the injectivity theorem in `RingTheory/Derivation/PMonomialOperator.lean:175`. The bijectivity theorem uses a normal domain, fraction-field generation and dual coordinates; it is used only for the perfect-field Laurent instance, not all PB rings. |
| affine descent | Mathlib `AlgebraicGeometry.Flat.epi_of_flat_of_surjective`, `AlgebraicGeometry/Morphisms/Flat.lean:155`; `AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`, `AlgebraicGeometry/EffectiveEpi.lean:120`. The latter has affine source and target, as the Frobenius cover does. |
| étale Frobenius | Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`, `AlgebraicGeometry/Frobenius/Etale.lean:107`. |
| strict local rings and stalks | Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, `RingTheory/Henselian/Strict.lean:99`, and `existsUnique_algHom_comap_maximalIdeal_of_etale`, same file:141; `TauCeti.StrictHenselization.algebra` and `algebraIsoColimitDiagram`, `RingTheory/StrictHenselization/Algebra.lean:75,88`; `isStrictlyHenselianLocalRing_algebra_of_residueField`, `RingTheory/StrictHenselization/AffineResidueField.lean:101`. The last construction uses a separable, separably closed extension of the residue field; such geometric points suffice for the conservative-family argument. |
| finite-presentation sheaf argument | Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale` and `isConservative_pointSmallEtale`, `AlgebraicGeometry/Sites/EtalePoint.lean:64,124`; `CommRingCat.preservesFilteredColimits_coyoneda`, `Algebra/Category/Ring/FinitePresentation.lean:164`. The algebra is finitely presented in the latter, supplied by smoothness in §2.7. |
| invariant derivations | Tau Ceti `TauCeti.Bialgebra.leftInvariantDerivation`, `counit_leftInvariantDerivation`, `iterate_leftInvariantDerivation_apply`, `eq_leftInvariantDerivation`, `Algebra/AlgebraicGroup/Tangent/InvariantDerivation.lean:92,129,168,198`. These are affine bialgebra statements; the open-subscheme construction in §2.3(c) handles the nonaffine case separately. |
| Lang's route | Tau Ceti `TauCeti.AlgebraicGeometry.formallyEtale_iff_existsUnique_lift_quotient`, `AlgebraicGeometry/Morphisms/FormallySmooth.lean:286`; `etale_of_formallyEtale`, `AlgebraicGeometry/Morphisms/Etale/FormallyEtale.lean:58`; `TauCeti.GroupScheme.formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id` and its étale theorem, `AlgebraicGeometry/GroupScheme/Lang/Etale.lean:56,112`; the surjectivity theorem, `AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:86`. The last three are finite-field comparisons, not the general strict-henselian theorem. |
| Baer sums and vector extensions | Tau Ceti `CategoryTheory.ShortComplex.baerSum` and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`, `Algebra/Homology/Ext/BaerSum.lean:69,138`; `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`, `Algebra/AlgebraicGroup/VectorExtension/Section.lean:265`; `vectorFactorSet`, `Algebra/AlgebraicGroup/Representation/PointsAction/VectorExtension.lean:129`. The last two start from an affine extension, unlike Addition 2(c). |
| logarithmic and Laurent comparisons | Tau Ceti `TauCeti.MilnorK.dlog`, `RingTheory/MilnorK/DifferentialSymbol.lean:87`, and `dlog_ofUnit_eq_zero_iff`, same file:164 (field case); `TauCeti.KaehlerDeRham.inverseCartier_units_inv_smul_ι_D`, `RingTheory/Kaehler/DeRham/InverseCartier.lean:305`; `LaurentSeries.sum_single_mul_contract_pow_card`, `RingTheory/LaurentSeries/Cartier.lean:92` (finite coefficient field). |

The baseline hashes in `design/plan.json` agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Object searches distinguished these existing field/affine constructions from the arbitrary-ring PB theory, the general tangent comparison and the pulse objects. No duplicate new declaration in a `Suggested.lean` can arise at this stage because no such file is present.

Supplier and ownership audit:

| supplier or neighbouring owner | text read | disposition |
|---|---|---|
| PCurvature | `TauCetiRoadmap/PCurvature/README.md`, §§0.2 (line 118), 0.3 (144), 1.4 (310), 2.0 (371), 2.1 (397), 2.3 (446); scope at 720. Also the revision in pull request 6810. | Owns restricted Lie algebra infrastructure, derivation p-powers and rank-one p-curvature. The design cites these; its group comparison is additional. The smooth Cartier-descent references in §1.2(d) are explicitly comparisons. |
| GaussManinAndKatzPCurvature | `TauCetiRoadmap/GaussManinAndKatzPCurvature/README.md`, §2.3 (494), Layer 2 and scope (988); also pull request 6810. | Smooth relative logarithmic forms are already owned here; arbitrary unit-PB rings are the planned Addition 1. The cited layer exists and the addition is not a duplicate. |
| DerivedDeRhamCohomology | `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, §0.23, line 296. | Field p-bases, not the arbitrary-ring unit-PB theory. |
| SchemeAndStackFoundations | `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §§0.29 (2458), 1.15 (3473). | Étale relative Frobenius and torsors/representability supply the uses stated. |
| ShimuraCompactifications; FiniteFlatGroupsAndIntegralPadicHodgeTheory | `TauCetiRoadmap/ShimuraCompactifications/README.md`, §6.18, line 2229; `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, §R07.1.1, line 188. | Own Verschiebung, including the nonaffine smooth-group and finite-flat-kernel inputs; §2.8 adds the tangent p-map comparison. |
| ReductiveGroupsPartII; ReductiveGroups | `TauCetiRoadmap/ReductiveGroupsPartII/README.md`, §RG2.3.7, line 4871; `TauCetiRoadmap/ReductiveGroups/README.md`, §7a.2 (3663), Layer 9E (6591). | Finite-field Lang and Lang–Steinberg remain there. Addition 3 is the new relative `df=0` statement; its destination Layer RG2.3 exists and ends at RG2.3.10. |
| AbelianSchemesAndArithmeticModuli; its Part II | `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, §A4.2, line 1716, Layer A4 through A4.14; Part II §P1.1, line 311. | Universal vector extensions and the Poincaré universal connection are existing objects. Addition 2 owns the general tangent-splitting extension; its missing applicability is R02, not duplication of `E(A)`. |
| KTheoryFiniteLocalFields; CrystallineCohomology | `TauCetiRoadmap/KTheoryFiniteLocalFields/README.md`, §3.0, line 462; `TauCetiRoadmap/CrystallineCohomology/README.md`, §CR.4.8, lines 7182 and 7240. | Field differential symbols and regular locally Noetherian logarithmic Hodge–Witt sheaves are comparison statements, accurately distinguished from arbitrary PB rings. |
| GroupSchemesOverABase | `TauCetiRoadmap/GroupSchemesOverABase/README.md`, scope lines 1395–1413. | Explicitly excludes the restricted Lie algebra over a base, so it does not already own §2.8's construction. |
| CrystalsAndSyntomicWindows; AbelianDualityAndLifting; AbelianDualityAndLiftingPartII | Board filed/target-stage texts, especially the first part's proposed numbering, `packages/CrystalsAndSyntomicWindows/target.md`, lines 79–86. | Intended subjects match the design's imports; current designed section ids and scheduling could not be certified. See Not verifiable. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII | Pull request 8864, `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, scope at line 916. | Étale Sha/Brauer and cohomological interfaces, not PB rings or pulses. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartII | Pull request 8589, `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartII/README.md`, scope at line 710. | Picard, tangent and geometric base objects; the design imports the relevant base theory rather than claiming it anew. |
| PolynomialsInWittCoordinatesPartII | Pull request 7273, `TauCetiRoadmap/PolynomialsInWittCoordinatesPartII/README.md`, scope at line 869. | Witt-coordinate polynomial calculus, not the one-unit Frobenius coefficient theory here. |
| ModularCurves | `TauCetiRoadmap/ModularCurves/README.md`, scope at line 4943, including Layer 7. | Owns elliptic-curve Frobenius/Verschiebung applications. The general smooth-group comparison here does not re-plan that elliptic theory. |

No conflicting change to this roadmap, dropped cited id or dependency on an open revision's new numbering was found. The revisions of PCurvature and GaussManinAndKatzPCurvature were inspected as overlap context; their main versions supply the cited contracts. All three additions have main-branch destinations with the named layers, and their `gap:` prerequisites have matching plan entries. Their being unwritten is correct for a design.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PCurvature, GaussManinAndKatzPCurvature, DivisorClassesOnSurfacesOverFiniteFieldsPartII, PolynomialsInWittCoordinatesPartII and ModularCurves; derivation p-powers/restricted Lie infrastructure belong to PCurvature, smooth logarithmic forms to GaussManinAndKatzPCurvature, Picard base theory to DivisorClassesOnSurfacesOverFiniteFieldsPartII and its named suppliers, elliptic applications to ModularCurves; arbitrary-ring unit PB, group transport, the tangent comparison and pulses are the present extension. No competing owner was found among these scopes.

The prescribed dependency and section checks printed:

```text
candidate: CrystalsAndSyntomicWindowsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1024 edges, 0 problem(s)
```

```text
sections: 0 finding(s) against 21904a4b5b90 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no reported UPWARD or CYCLE line. R01 is the separately read target cycle; R04 and the inaccessible supplier texts limit what the automatic results establish. No tooling or merge-order file was changed.

Downstream use: Cartier sequence, 7 clauses: arbitrary unit-PB ring → §1.2; natural finite tangent coordinates → first part §2.3(g), contract not independently accessible; restricted p-map and Cross → §§2.3(c), 2.4; first-two-place exactness → §1.2(f) and §2.4(1),(2); strict-local integration → §2.3(f); last surjectivity → planned Addition 3 and §2.4(5); natural étale sheaf version → §2.7 plus the pinned stalk/colimit declarations. The mathematical clauses are specified; R01 and the supplier-access limitation prevent certification of the whole implementation order.

Downstream use: pulse existence, 7 clauses: dual pair and four named classes → AbelianDualityAndLifting §§1.1(b), 2.4, 3.5(b), 3.6 and first part §3.4, contracts not independently accessible; universal vector extension → AbelianDualityAndLiftingPartII §1.2; note construction → §3.5(a) and planned Addition 2, with R02; frame derivative → §3.5(b); ten laws → §3.5(c); proof with exact class arguments → §3.5(d) and OAI26lib `BX/PulseProof.lean`; closed-term dependency status → Provenance and the assembly declarations. No law was replaced by a free predicate or by the existence assumption itself.

Downstream use: restricted power versus Verschiebung, 5 clauses: smooth separated finite-type commutative group in characteristic p → §2.8; p-map → §2.3(c); actual Verschiebung → ShimuraCompactifications §6.18; symmetric-tensor computation → §2.8 with FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 and SGA3-VIIA 4.2.1, 4.3.3; Frobenius-twisted tangent map and naturality → §§2.8, 3.5(e) and the first-part fibre-map contract. The untwisted false variant is explicitly excluded by the `𝔾_m` computation.

For wording, compared the eight sampled targets at their indicated source locations and seven additional passages: the finite-chain route, detection of linear terms, the Euler eigenspace route, the one-step lifting route, strict-local integration, and the two manuscript-contact paragraphs. Mathematical formulas and standard names agree as they must; no copied expressive passage, table or list of exercises was identified. The predominant source is a formal module collection, not a chapter sequence: its module definitions/imports were compared with the three layers. Layer 1 supplies derivations and coefficient descent needed by Layer 2; Layer 3 uses Layer 2's transport and Cartier formulas. The extra sheaf and symmetric-tensor targets cross the source's module grouping; SGA's 6.1 is used before 4.3.3 because the constructed p-map precedes its Verschiebung comparison. R01 concerns the finer scheduling inside that mathematical order.

Source independence: 15 passages compared with 4 sources; no copied expression identified. Largest share OAI26lib, 56 of 68 distinct README source locations, counting a formal file once and a numbered print/manuscript locator once, excluding library and roadmap citations. Contents comparison used the formal module inventory and imports rather than a nonexistent book table of contents: independent mathematical layers.

Research link: The README and OpenAI (2026), OAI26TCD §13.2.1 and §13.2.2, connect height-one groups and biextension duality to the function-field BSD leading coefficient. OAI26lib's assembly uses Cartier, PulseTheory and RestrictedV in that formal route. SGA3-VIIA 6.1 and 4.3 supply the classical group-scheme foundation.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed pulse and Cartier targets. The field is algebraic geometry; SGA3-VIIA supplies the classical restricted-Lie and Verschiebung background. The assembly connects the formal targets to function-field BSD. Native derivations, schemes and invariant derivations are already present at the pins.

## Not verifiable

- No `Suggested.lean` exists in this design submission. Elaboration, `#check` binder inspection and one-tactic probes are unavailable in this lane, and no external formal library was built.
- CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII had no readable designed README in the supplied board package index, main checkout or open-head catalogue. Their filed targets were read, so their intended ownership is known; exact designed section ids, changed hypotheses and their complete outgoing dependencies remain unverified. This also limits checking the final consumer chain beyond the source assembly.
- The pull-request author's identity was not supplied, so a personal-name comparison with source authors could not be made. The sources identify OpenAI, Milne and Gabriel/Demazure/Grothendieck; this review makes no identity inference.
- All four cited source texts were accessible. No missing-reference request was needed. Reading the external Lean proofs establishes the displayed statements and instance arguments, not a local compilation result.

## Source issues

- **Misprint** in MilneADT at III, paragraph following Lemma 5.8, printed p. 270: the source attributes Cartier semilinearity to clause (ii); it should refer to clause (i); affects nothing.
- **Error** in MilneADT at III, proof of Theorem 5.6, printed p. 269: the source says connected schemes étale over the smooth perfect-base scheme are integral; it should use reducedness, which suffices; affects the proof. A connected reducible perfect scheme, with the identity smooth map and identity étale cover, refutes integrality.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f2fd8a44c155217c76ca04665ad95212cc3dc22e", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
