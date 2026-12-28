<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48315#issuecomment-8150031353 -->
Red team round 2 pass a (claude) of e82bdb0

Verdict: needs_changes

**Source independence:** 11 passages compared with 4 sources (MilneADT III 5.6, 5.8 with its remark, 5.9, B.4; SGA3-VIIA 4.2.1, 4.3.3, 6.1; OAI26TCD §13.2.1, §13.2.2; the module docstring of CartierSpec.lean against the Summary and against 2.4), none shared beyond what the mathematics forces (longest run 5 words, OAI26lib line 23); largest share OAI26lib, 56 files of about 84 locators; contents compared with OAI26lib: only one of its files is held, so the arrangement was compared with the folder names of the Provenance section alone; the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines (1.2 needs 1.1; 2.3 needs both; 2.4 needs 2.3; 3.5 needs 2.3, 2.4): independent as far as read.

**Research link:** (Cart), (Pulse) and (RV) are steps of the OpenAI collection's formal proof (2026) that a primary part of Ш is finite for abelian varieties over global function fields; the units sequence is the ring form of Milne (2006), III, Example 5.9. Rests on the README Summary and 2.4, and on MilneADT.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics: (Cart), (Pulse), (RV) and their notions are carried by github.com/openai/math, unrefereed. Field: arithmetic geometry. 2.7 and 2.8 generalise them by routes from SGA 3, Exposé VII_A (SMF 2011, read). No author match. Fit: Tau Ceti has `Derivation.pPow`, strict henselisations, invariant derivations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two notes of the filed text on what the formal library contains are not carried, so the status of 1.1 claims more than was filed

   A reader of 1.1 is told that everything in it is proved in the formal library, and a reader of 3.5(e) is
   not told where the hypotheses of the closed term of (UV) are recorded; the filed text says otherwise in
   the first place and gives the pointer in the second.

   How I know. (1) The filed text, §1(e) (board issue 45402), ends "For 𝔾_a it is x ↦ Dx (edge_D(x) − x =
   ε·Dx; not in the Lean)". The README, in 1.1(e) (line 189), has "For `𝔾_a` it is `x ↦ Dx`
   (`edge_D(x) − x = ε·Dx`)" without the note, and the status of 1.1 (line 226) reads "All proved in the
   formal library, with no class argument", which now covers that sentence. The status the filer gave this
   sentence is thus made stronger than filed. (2) The filed text, §5(e), after "(RV) holds given (Dual),
   (Rig), (UV) and (Pulse); it is proved in the collection's Lean development", has the sentence "What the
   closed term of (UV) takes is said in AbelianDualityAndLiftingPartII §2(e)". The README's theorem of
   3.5(e) (lines 928–930) has no such sentence; the theorem of 3.5(d) does say it for (Dual), (AS) and (FV),
   so (UV) is the one class of the four whose closed term is left without a word. Neither note is in the
   accepted design either, and no row of the package's or the repairs' tables records them as corrected or
   not carried; the formal library's file for `dlog` is not among the texts I could open, so the filed
   status stands as filed.

   Smallest repair. In 1.1(e) write "(`edge_D(x) − x = ε·Dx`; this case is not in the formal library)". In
   the theorem of 3.5(e), after "it is proved in the formal library", add "what the closed term of (UV)
   there takes is recorded in AbelianDualityAndLiftingPartII §1.2(e)" (the section the filed §2(e) became;
   at that package's head its status reads "(e): complete route, proved in the formal library given (Rig),
   (BC) and the lower bound"). Tested on the instance: with the first change the status "All proved in the
   formal library" no longer covers a sentence filed as absent from it; with the second every class named
   in the theorems of 3.5(d), (e) has its closed term accounted for.

**Summary.** Every finding, small correction and format note of round 1 is repaired at this head, and no
repair introduced an error (table below). The second pass found no false statement: each theorem, Check and
worked example of the README, of `Suggested.lean` and of the three supplier units was recomputed on the
instances listed, the 45 cited library declarations exist at the pins, and the sections cited from other
roadmaps say what is used. One finding (P2), a departure from the filed text that both earlier passes
missed: two notes of the filed text on what the formal library does and does not contain are not carried,
so the status line of 1.1 now claims more than was filed. One small correction and one format note, neither
blocking.

## Round 1: the earlier findings at this head

| earlier remark | state | the repaired passage, and the witness |
|---|---|---|
| pass a, F01 (P2), and pass b, C01: the unit §A4.15 rested on "the biextensions of Layer A2" | repaired | The unit now opens "a biextension of `(X, Y)` by `𝔾_m` (A2.12)" and "by A2.12 (2), the Baer sum of the rows at `x` and `x′` is the row at `x + x′`"; its needs line is "A4.2, A2.12; SchemeAndStackFoundations §1.15". The README says "§A2.12, the section that AbelianDualityAndLifting adds at the end of that roadmap's Layer A2" in the Conventions, the Scope list and the contract, and the needs line and Dependencies of 3.5 list it. Witness: the unit *Biextensions by the multiplicative group* of the AbelianDualityAndLifting package, read at that package's head, carries the id A2.12, defines the row extension at an `S`-point and states in its clause (2) the three facts the unit uses (rows under a morphism `(1 × g)^*B ≅ (f × 1)^*C`, the Baer sum of the rows at `x` and `x′`, the splitting of the row at `0`). |
| pass b, F01 (P2): the `p`-basis of a ring and its coefficient maps stated as this roadmap's own | repaired | 1.2(a): "This is the `p`-basis of a ring of DerivedDeRhamCohomology §0.27 … for the one-element family `{t}`, and is cited from there"; "the laws of the Cartier coefficients stated in DerivedDeRhamCohomology §0.27, cited from there"; 1.6: "a `p`-basis of `R` in the sense of DerivedDeRhamCohomology §0.27, with Cartier coefficients `c_e`". Witness: at the head of the open pull request that adds ResolutionInPositiveCharacteristicPartV, DerivedDeRhamCohomology §0.27 defines `p`-independent, `p`-spanning and `p`-basis families of a ring with `p = 0` by the map `(c_e) ↦ Σ_e c_e^p·x^e` and says the Cartier coefficients are additive with `c_e(a^p·r) = a·c_e(r)`; at the head of the one that adds ResolutionInPositiveCharacteristicPartII, the section *p-bases of rings* has in (a) "a ring with a p-independent family is reduced" and passage to every localisation, and in (b) that a derivation is determined by its values on a `p`-basis, which may be prescribed freely. The three clauses the README now cites from it (reducedness, localisation, `δ` and `δ_j`) are there. |
| pass a, C01: 2.8 drew (Cross) for a group over any `k` from a statement with `p = 0` on the base | repaired | "apply the identity to `A ⊗ k/p` over `Spec k/p`, through which every `s` factors since `p = 0` in `R`; the points, tangent modules and restricted `p`-powers of `A` over `s` are those of `A ⊗ k/p` over the induced map". Recomputed for `𝔾_m` over `ℤ`: `J = dV = id` over `𝔽_p`, the `J` of the route of 2.4(6)–(10). |
| pass a, C02: the module docstring did not say the three theorems also follow from the two units | repaired | "These clauses also follow from the two sections the roadmap adds to its suppliers: (5) from the case `𝔾_aⁿ` … with `π(x^p) = x`, and (6)–(10) from clauses (1), (3), (4) and (5)". Checked clause by clause against the unit §2.5. |
| pass b, C02: needs lines cited the three added sections by layer and description | repaired (applied differently) | The needs lines now read "GaussManinAndKatzPCurvature Layer 2 (its section 2.5 on …)", "ReductiveGroupsPartII Layer RG2.3 (its section RG2.3.11 on …)", "AbelianSchemesAndArithmeticModuli Layer A4 (its section A4.15 on …)". The section check accepts this form (output below). |
| pass b, C03: 2.8 took `V` and `dV` from sections that treat groups over `Spec k` | repaired | "both are taken for the base change `Y_R` of `Y` along `s`, a smooth commutative group over `Spec R`, with `k = R`". Agrees with CrystalsAndSyntomicWindows §2.3(b), (c) as read at that package's head (its (c) reads `Fr` and `V` on the base change along `s`). |
| pass b, C04: "equivalently" for two forms of which one direction is derived | repaired | "and also `w^[p] = dV(Frob_* w)`"; the bullet is now "*The first form from the second.*" |
| pass b, N01: bare ids of the family in Scope and contracts | repaired | "(its §2.3(a))", "(§3.4)", "Its §1.1(a), (b), (f), (g)", "§2.4 ((Dual))", "§1.2(e) ((UV))". |

No repair changed a Lean signature (the seven elaborated types are those of round 1) and none added a
sentence I found false; the new sentences are in the adversarial table below.

## C01 — The definition of a commutative group over a base is cited from AbelianDualityAndLifting §1.1(a), which does not hold it

The Conventions (line 57) say "A commutative group over a scheme `S` is one of AbelianDualityAndLifting
§1.1(a): a scheme separated and of finite type over `S` with a commutative group law on its points …", and
the Dependencies of Layer 1 give "its clauses (a) and (g): commutative groups over a base and their
tangent modules". At the head of that package the definition stands in its Conventions, under *Groups
over a base* (a commutative group object of `Over S` whose structure morphism is separated and of finite
type, with the sections over ring points as its points), and §1.1(a) proves three statements on good
projective groups and abelian schemes. A reader sent to §1.1(a) finds no definition. The two descriptions
agree (a group law on the points over all ring points, natural in ring maps, is a group object), so nothing
stated is affected. Cite "AbelianDualityAndLifting, Conventions (*Groups over a base*)" for the definition,
and keep §1.1(a) where abelian schemes are meant. Pass b of round 1 asked this as a question; the package
of that roadmap now answers it.

## N01 — A Check that smoothness is needed in 2.4(4) would be cheap

Suggested extra Check for 2.4: `A = μ_p` over `𝔽_p`, with the tangent basis `1 + bε ↦ b` and `J = id`
((Cross) holds, `v^[p] = v^p`). As `R` is reduced, `μ_p(R) = 1`, so `dlog = 0`, while `C = π − 1` kills
`1`: clauses (1)–(3) and (5) hold and (4) fails over every nonzero strictly henselian `R` with (PB).

## Verified sound

Counts: 7 declarations read (4 definitions, 3 theorems) against their elaborated types; 8 README sections
and 3 supplier units read in full, every line; 12 source locators opened; 43 Checks recomputed (35 of the
README, 8 of the units); 45 library declarations located at the pins (README and units); 37 supplier citations checked.

Dependency check:

```text
depcheck: 157 roadmaps, 1033 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline theorems (README Summary): the Cartier sequence of a commutative group (2.4, étale form 2.7); the
identity `v^[p] = Frob_*(dV v)` (2.8, and (RV) of 3.5(e)); the existence of a pulse (3.5(d)). None is
statable at the pins, and the module docstring names each with the missing carrier: the pinned Tau Ceti
has Verschiebung for Witt vectors, formal groups, Dieudonné complexes and elliptic curves only, no
biextensions, and no group over a scheme with points over ring maps and tangent modules. The ring-only
clauses (5)–(10) of (Cart) are stated. One-tactic probe: none of the three theorems is a library lemma, a
restatement of a definition or a mirror of a Check (`HasUnitPBasis` has no API at the pins;
`Derivation.exists_unit_horizontal_iff` gives (9) only after the change `D = t⁻¹δ` and needs `D^p = 0`).
No `set_option`, no sorry'd data, `theorem` throughout, a docstring on every declaration, one import, which
exists at the pin. No pull-request number, process word, machine path or extraction line number in the
README, the Lean file or the units. The pull request changes only the package folder.

### Declarations of `Suggested.lean`

| declaration | context (own binders) | README | instances computed | result |
|---|---|---|---|---|
| `HasUnitPBasis p t` | `p : ℕ`, `R` commutative ring, `t : R` | 1.2(a), (PB) | zero ring: three fields hold; `𝔽_p`, `t = 1`: `1 = 1^p·t^0 = 1^p·t^1`, not injective; `𝔽_p[T, T⁻¹]`, `t = T`: bijective | as README |
| `HasUnitPBasis.coeff` | `h` explicit | inverse of the bijection | real body; `coeff(T^p) = (T, 0, …)` | definition |
| `HasUnitPBasis.pi` | `[Fact p.Prime]` gives the index `0` | `π x = c_0` | `π(T^p) = T`, `π(1 + T) = 1`, `π(T) = 0` | definition |
| `HasUnitPBasis.euler` | `h` explicit | `Σ i·c_i^p t^i` | `δ(T^j) = j·T^j`; `δ(T^p) = 0` | definition (a function, as its docstring says) |
| `cartier_surjective` | prime, strictly henselian, `Fintype I`, `L` linear | 2.4(5) in coordinates | `I = ∅`: a point; `L = 0`: `π(y^p) = y`; `|I| = 1`, `L = λ`: `y = c^p` with `c − λc^p = z`, a root of `λX^p − X + z`, derivative `−1` | holds |
| `cartier_units_complex` | prime, any `R` with (PB) | 2.4(6)–(8) | `𝔽_p[T, T⁻¹]`: `a = cT^n`, `a⁻¹δa = n`, `0` iff `p ∣ n` iff `a` a `p`-th power, `π(n) = n`; general `a`: `b = a⁻¹δa` has `(δ − b)^p = δ − b` and `(δ − b)^p = δ − b^p − (b − (πb)^p)`, so `πb = b` (also `p = 2`) | holds |
| `cartier_units_exact` | prime, strictly henselian | 2.4(9), (10) | (10): `x^p − x = −c`, `b = x^p`, `πb − b = x − x^p = c`; fails on `𝔽_p[T, T⁻¹]` (`(πb − b)_0 = 0`) | holds; hypothesis needed |

### Adversarial pass (values computed this round)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1(b), recurrence of the route | `n = 1, 2, 3` | `D(c_(n,k)x_k) = D(c_(n,k))x_k + a·c_(n,k)x_(k+1)`; `D²x_0 = Da·x_1 + a²x_2`; `D³x_0 = D²a·x_1 + 3a·Da·x_2 + a³x_3` | uses `Dx_k = a·x_(k+1)` only for `k < p` | none |
| 1.1(d), clause on `D^p` for a non-affine `S` | `s` through an affine open on `Spec R_f` | `D_f ∘ s_f = 0` gives `D_f^p ∘ s_f = 0`, and the opens glue | holds | none |
| 1.1(f), both directions | `R → M⁻¹R`, `P = Q ∩ R`; `Q` the unit ideal | `s·a ∈ P²` with `s ∉ P` gives `s/1 ∉ Q`; `(a/b)f ∈ Q²` gives `m·a·f ∈ P²` with `m·a ∉ P`; unit ideal: both sides false | iff holds | none |
| 1.2(a), new citation of §0.27 | `{T}` in `𝔽_p[T, T⁻¹]`; the empty family in a ring | `Σ c_i^p T^i` on both sides, `c_0 = π`; empty family `p`-independent iff `c ↦ c^p` injective iff reduced | (PB) is the one-unit case | none |
| 1.2(b), `E ∘ f = f ∘ D` | (PB) on the source only | `E(f(Σ c_i^p t^i)) = Σ i·f(c_i)^p f(t)^(i−1)·E(f t)` | holds | none |
| 1.2(d) | `p = 2`; `D = 0` | `X² − X = X(X − 1)`, projectors exist as `1` is a unit; `D = 0` has no unit with `Dt = t` unless `R = 0` | holds | none |
| 1.2(e), tower | two expansions equal at the top | coefficients from one stage, equal at a later stage, unique there | holds | none |
| 1.2(f), "only if" for a non-affine `X` | `x` through an affine open on `D(f) = D(f^p)` | values of `x` lie in `(R_f)^p = (R^p)_(f^p)`; `Spec R^p` and `Spec R` have the same opens | holds | none |
| 1.2 *Lifting*, fibre product | `c ∈ I ∩ pC` | `c = pc′`, `p·r(c′) = 0`, so `c′ ∈ I` and `c = 0`; onto by correcting a lift by `p·(lift)` | `C = R ×_k C/p` | none |
| 1.2 *Lifting*, section | `i + j ≥ p` | `(cdt)^p t^(i+j−p) ↦ (xyu′)^p u^(i+j−p)` and `u′^p = u^p` | multiplicative | none |
| 1.2 *Laurent examples*, end `∞` | `t = T⁻¹` | `δ(T⁻¹) = T⁻¹` gives `δ(T^i) = −i·T^i`, `ε_∞ = −1` | agrees with CrystalsAndSyntomicWindows §1.1(h) | none |
| 1.6, Check | `(T, T²)`, `p = 2` and `p > 2` | `T² = T²·1 = 1²·t_2`; `T² = t_1² = t_2` | two expansions each | none |
| 2.3(a), factorisation through `Spec A` | `y′` over `A[ε]` reducing to `x` | `Frob` of `A[ε]` factors through `ε ↦ 0`, so `F_Y ∘ y′` is `F_Y ∘ x` on the reduction, which lies in the zero section | holds | none |
| 2.3(b), scaling | `𝔾_a`: `Fy = v`, `(aF)y = av` | `(aF)^p y = a^p F^p y + (aF)^(p−1)(a)·Fy` | 1.1(b)(i) | none |
| 2.3(b), on groups that are not smooth | `α_p`, `μ_p` | `Θ_D v = D^(p−1)v`; `Θ_D v = v^p + D^(p−1)v` | defined, as for `𝔾_a`, `𝔾_m` | none |
| 2.3(f), descent step | `A = R ⊗_(R^p) ker E` | `r = id ⊗ ρ` has `δ ∘ r = r ∘ E`; `dlog_δ(G(r)x) = r_*(v_A) = v` | holds | none |
| 2.4(3), types | `v ∈ Tan_(s′)`, `J v ∈ Tan_s`, `Frob_* : Tan_s → Tan_(s′)` | `coord Θ_δ v = (coord_s Jv)^(p) + coord v − (π coord v)^(p)` | `Θ_δ v = v` iff `C(coord v) = 0` | none |
| 2.4(4), smoothness | `μ_p` over `𝔽_p`, `J = id` | `μ_p(R) = 1`, `dlog = 0`, `(π − 1)(1) = 0` | (4) fails without smoothness | N01 |
| 2.4, Check of the twisted action | `e ⊗ dT/T`, `p = 2` and odd | twisted: `(T − T^p)` twice; plain: `(T^p − T^(p²))` against `(T − T^p)` | as said | none |
| 2.8, types of both forms | `v ∈ Tan_t`, `w ∈ Tan_s` | `v^[p]`, `Frob_*(dV v) ∈ Tan_t`; `w^[p]`, `dV(Frob_* w) ∈ Tan_s` | consistent with (Cross) and with (restricted power) of 3.5(c) | none |
| 2.8, the computation | `d^(⊗p) ∘ N`; `c·h^(⊗p)` | `p!·d^(⊗p) = 0`; `c·d(h)^p`; `ε ∘ δ_w^n = d^(*n)` | coefficient of `dV(Frob_* w)` is `d^(*p)` | none |
| 2.8, reduction to `ker F` | a point over `R[ε]` reducing to `0` | `F(x)` is `x` after `Frob` of `R[ε]`, which factors through the reduction | lies in `ker F` | none |
| 2.8, hypotheses of ShimuraCompactifications §6.18 | smooth, separated, of finite type | locally of finite presentation, quasi-compact, quasi-separated: of finite presentation, flat | covered | none |
| 3.5(c), laws against each other | (ink) with (Cartier); (vectors) with (Frobenius) | `β − D^(p−1)β − β^p = 0` for `β = u⁻¹Du`, `D^p = D`; `0 − w^(p)·0 = 0` | consistent | none |
| 3.5, lifting of fixed points | `Z = X ×_Y Spec R` | `y ∘ edge_D = y ∘ edge_0` identifies the two pullbacks of `Z` to `R[ε]`; `R → O_(Z,z)` flat and local, so injective | holds | none |
| 3.5, Check with `α_p` | `X = 0`, `n = 0`, `N = 0` | `gap(L, φ, 0, v) = 0`, `l(0, 0, v) = 0`; `G_B = V(ω_(α_p)) = 𝔾_a` | an ink note | none |
| §2.5 unit, clause (4) in the local case | `D = d/dt`, `a = −t⁻¹b` | `D^(p−1)(t^(i−1)) = −t^(−p)` for `i = 0`, else `0`; `t^p(a^p + D^(p−1)a) = (πb)^p − b^p` | holds, also `p = 2` | none |
| §2.5 unit, clause (2) | `C⁻¹((πb)·t⁻¹dt)` | `(πb)^p t^(−p)·t^(p−1)dt = (πb)^p·dt/t`, and `b·dt/t − (πb)^p·dt/t = d(δ^(p−2)b)` | holds | none |
| §RG2.3.11 unit, Checks | `f = id` on `𝔾_a`; `ℤ/2`; `𝔾_m`, `f = x^p` | `Φ = 0`; `Φ = 1` misses a point; `Φ(x) = x^(1−p)` onto | both hypotheses needed | none |
| §A4.15 unit, against A2.12 and A4.2 | row at `0`; `V(ω_Y)`; `μ_p` over `ℤ` | split by the unit of the first law; `V(F) = Spec Sym(F^∨)` in A4.2, so `V(ω_Y)(T) = Hom(Lie Y_T, O_T)`; `Lie(μ_p)(R) = {b : pb = 0}` | consistent | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §0.3 | main | yes | `Derivation.pPow`, `Derivation.pPow_smul` at the pin |
| 1.1 | PCurvature §1.4 | main | yes | `Derivation.pow_add_iterate_eq_of_unit` at the pin |
| 1.1 | AbelianDualityAndLifting §1.1 (a), (g) | head of its package | (g) yes; (a) see C01 | the definition stands in its Conventions |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes | fields |
| 1.2 | DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*) | head of the open pull request that adds ResolutionInPositiveCharacteristicPartV | yes | definition for any family; Cartier coefficients and their two laws |
| 1.2 | DerivedDeRhamCohomology, section *p-bases of rings* | head of the open pull request that adds ResolutionInPositiveCharacteristicPartII | yes | (a) reduced, localisation; (b) derivations on a `p`-basis |
| 1.2 | PCurvature §§2.0, 2.1 | main | yes | comparison only |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes | `AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius` at the pin |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit of this package | yes | its clause (1) |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (a), (c), (h) | head of its package | yes | `ε_∞ = −1` recomputed |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (b) | head of its package | yes | reductions at `p` |
| 1.6 | SchemeAndStackFoundations §0.29 | main | yes | |
| 1.6 | DerivedDeRhamCohomology §0.27 and *p-bases of rings* | as above | yes | finite family; clauses (a), (b) |
| 2.3 | PCurvature §§0.2, 0.3 | main | yes | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package | yes | tangent bases |
| 2.3 | AbelianDualityAndLifting §1.1 (g) | head of its package | yes | equality tested at localisations at primes |
| 2.4 | PCurvature §2.3 | main | yes | local ring, `D^p = 0`, `Dx = 1` |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit of this package | yes | clauses (3)–(5) |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (§RG2.3.11) | unit of this package | yes | the case `𝔾_aⁿ`, `q = p` |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package | yes | |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | flat of finite presentation; `ker F` finite locally free and `V` unique for `G` smooth; `𝔾_m`, `𝔾_a` |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | flat affine groups over a ring of characteristic `p`; `λ_A`, `N` the sum over permutations |
| 2.8 | AbelianDualityAndLifting §3.5 (a) | head of its package | yes | `G` smooth, `V` unique with `V ∘ F = [p]` |
| 2.8 | CrystalsAndSyntomicWindows §2.3 (a), (b) | head of its package | yes | `V` for `A` smooth over `k`, `p = 0` in `R` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | `E(A)` by `V(ω_(A^∨))`, universal among vector extensions |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | unit of the AbelianDualityAndLifting package | yes | biextensions, rows, clause (2) |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | unit of this package | yes | |
| 3.5 | CrystalsAndSyntomicWindows §2.3 (a), (b), (d)–(i) | head of its package | yes | `pc(i v) = v^(p) − Mv`, totality, `pc ∘ ṽ = 0` |
| 3.5 | CrystalsAndSyntomicWindows §3.4 | head of its package | yes | class (AS) |
| 3.5 | AbelianDualityAndLifting §§1.1 (b), (f), 2.4, 3.5 (a), (b), 3.6 (a), (c) | head of its package | yes | §3.6 reads `(L, l, r)` as a biextension of §A2.12 and does not assert an equivalence, as 3.5(a) says |
| 3.5 | AbelianDualityAndLiftingPartII §1.2 (b), (c), (e) | head of its package | yes | Comparison with `E(A)`; (UV) |
| §2.5 unit | GaussManinAndKatzPCurvature §2.2 | main | yes | §2.2(1) is for any `S`-scheme over an `𝔽_p`-scheme |
| §2.5 unit | PCurvature §§0.3, 1.4, 2.3 | main | yes | |
| §RG2.3.11 unit | ReductiveGroupsPartII RG2.3.7 | main | yes | *lang-theorem*; its locator [Milne AG], Prop. 27.54 is the supplier's own |
| §A4.15 unit | A4.2 | main | yes | |
| §A4.15 unit | A2.12 | unit of the AbelianDualityAndLifting package | yes | applied after that roadmap |
| §A4.15 unit | SchemeAndStackFoundations §1.15 | main | yes | torsors |

The three units: placed at the end of their layers with the next free ids (Layer 2 of
GaussManinAndKatzPCurvature ends at 2.4, Layer A4 of AbelianSchemesAndArithmeticModuli at A4.14, Layer
RG2.3 of ReductiveGroupsPartII at RG2.3.10), in the form of the last unit there, with needs lines, no
record line and no gap wording; no other open pull request or board package adds one of these ids.
DerivedDeRhamCohomology gains a section numbered 0.27 from four open pull requests; the README names each
of the two it uses by its title as well, so the citations follow the text when the later ones are
renumbered.

Sources. Milne, *Arithmetic Duality Theorems*: III Theorem 5.6 (p. 268, MilneADT line 9663), Lemma 5.8
(pp. 269–270, line 9703), the action of `O_X` on the forms of `X′` (p. 270, lines 9713–9715), Example 5.9
(p. 270, line 9722), Proposition B.4 and Corollary B.5 (pp. 314–315, lines 11279, 11317): as reported.
SGA 3, Exposé VII_A: 4.2.1 (SGA3-VIIA line 1251), 4.3.3 (line 1344), 6.1 (line 1873, p. 482): as
reported. OAI26TCD: §13.2.1 (p. 64, line 3170; its citation of Milne III B.4–5 at line 3195), §13.2.2
(p. 64, line 3197), Lemma 13.7 (p. 65, line 3226, with the Poincaré biextension in its proof): as reported;
the printed page numbers are in the running heads. OAI26lib, CartierSpec.lean: `Cross` and the ten fields,
with strict henselianity and smoothness in the fourth field only and strict henselianity alone in the
fifth, as 2.4 has them.

Ownership: no roadmap on main or at an open head states the identity of 2.8, `dlog` of a point along a
derivation, the transport `Θ_D`, or the statements of the three units (searched by object: restricted
`p`-power, `p`-Lie algebra with Verschiebung, biextension with tangent splittings, Lang over henselian
rings); ShimuraCompactifications §6.18 has `V^*` on invariant differentials but not its comparison with
the `p`-power.

Filed text: 5 sections and 3 additions compared (board issue 45402); departures: S01. Rows carried as
corrected by earlier repairs and checked against their findings: the Nearest text of §4 (Milne's `X′`
with `f` acting as `f^p`), the route of §5(a)(i) (§A4.15(d), `Y` need not be smooth), "`q = p^r` with
`r ≥ 1`" in Addition 3, and the range of the induction in the route of §1(b).

Source independence: 11 passages compared with 4 sources (MilneADT III 5.6, 5.8 with its remark, 5.9, B.4; SGA3-VIIA 4.2.1, 4.3.3, 6.1; OAI26TCD §13.2.1, §13.2.2; the module docstring of CartierSpec.lean against the Summary and against 2.4), none shared beyond what the mathematics forces (longest run 5 words, OAI26lib line 23); largest share OAI26lib, 56 files of about 84 locators; contents compared with OAI26lib: only one of its files is held, so the arrangement was compared with the folder names of the Provenance section alone; the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines (1.2 needs 1.1; 2.3 needs both; 2.4 needs 2.3; 3.5 needs 2.3, 2.4): independent as far as read.

Research link: (Cart), (Pulse) and (RV) are steps of the OpenAI collection's formal proof (2026) that a primary part of Ш is finite for abelian varieties over global function fields; the units sequence is the ring form of Milne (2006), III, Example 5.9. Rests on the README Summary and 2.4, and on MilneADT.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics: (Cart), (Pulse), (RV) and their notions are carried by github.com/openai/math, unrefereed. Field: arithmetic geometry. 2.7 and 2.8 generalise them by routes from SGA 3, Exposé VII_A (SMF 2011, read). No author match. Fit: Tau Ceti has `Derivation.pPow`, strict henselisations, invariant derivations.

## Not verifiable

- The file and declaration names of OAI26lib in the Provenance section, other than CartierSpec.lean: only
  that file is held as text. The statuses "proved in the formal library" stay as filed (S01 concerns two
  that the filed text itself qualifies).
- The library's routes of 2.3(a), (f) and 3.5(a), (d), steps 5–8, as transcriptions of the library: the
  statements and each step were tested on the instances of the table, not against the library's files.
- No Lean was run in this pass; the elaborated types are those recorded for this head, which agree with
  the README statement by statement.

## Source issues

- **Misprint** in MilneADT at III, the paragraph after Lemma 5.8, printed p. 270: the source says that property (ii) of the lemma shows the operator to be `p⁻¹`-linear; it should be property (i), the rule for `f^p·ω`; affects nothing.

## For the human reviewers

- Licence: `HasUnitPBasis` and the three theorems of `Suggested.lean` state what the structure `PB` and the fields `injective₁` … `surjective₁` of the class `Cartier` state in github.com/openai/math, lean/OAI/…/SyntomicCohomology/CartierSpec.lean (Apache-2.0); names, binders and form differ.
- Licence: `sources.toml` records MilneADT with `licence_class = "open-repository"` although it was fetched from the author's own page; the filed text gives its electronic version as CC BY-NC-ND 2.5. The README cites it by locator only.
- Not tested: OAI26lib has the largest share of the locators and only one of its files (CartierSpec.lean) could be read; wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e82bdb09e8fce82b4e7e7bf3b3922dcb3aa7bc25", "job": "RT-CrystalsAndSyntomicWindowsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
