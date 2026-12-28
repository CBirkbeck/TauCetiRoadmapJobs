# Design report: NeronModelsAndHeightsPartII

## What the design covers

`packages/NeronModelsAndHeightsPartII/design/README.md` plans Part II of NeronModelsAndHeights in three
layers, with section ids that keep the filed numbering (the minor id is the filed §, as the consumers'
briefs cite it) and new sections numbered after it:

- Layer 1, Frobenius polynomials: §1.1 (filed §1 (a)–(d): fitted polynomials, `P_G`, trace and
  arithmetic polynomial; the theorem for `G`; the Frobenius-polynomial hypothesis; the consequences,
  T1), §1.6 (new: the hypothesis holds for every good group, T1 given addition (1)).
- Layer 2, local factors: §2.1 (new: the residue tests in equal positive characteristic, for every
  henselian integrally closed local domain of characteristic `p` with finite residue field, T1), §2.2
  (filed §2 (a)–(g): local Galois data, local polynomials, the local factors theorem (T2), the
  comparison with the Tate module (T2), the library's route (e1)–(e5) (T2), the reading in equal
  characteristic, the local setup (T1)), §2.7 (new: the "read with addition (1)" clauses of additions
  (3) and (4) over every nonarchimedean local field), §2.8 (the filed Comparison statement of §2, moved
  to its own section, T1 given §2.2 (d)).
- Layer 3, heights: §3.3 (filed §3: absolute degree, height, witness with the uniqueness remark,
  regulators), §3.4 (filed §4: the weak Mordell–Weil hypothesis; the Mordell–Weil package, T2 by the
  library's route, with a T1 route through the tree given additions (2) and (5)), §3.5 (filed §5, T2),
  §3.6 (new: sections of abelian schemes over a connected Dedekind scheme with function field finitely
  generated over its prime field are finitely generated; hence the weak Mordell–Weil hypothesis).
- Seven supplier additions, the filed additions (1)–(5) with clauses (3b), (3c), each a `gaps` entry of
  `design/plan.json` and a subsection of "Exact supplier contracts":
  - addition (1), AbelianVarietiesOverFiniteFields, end of Layer 1;
  - addition (2), SchemeAndStackFoundations, end of Layer 3, stated at the generality of EGA IV₄
    21.4.13 with the filed form as its special case;
  - additions (3c) and (3), NeronModelsAndSemistableAbelianVarieties, end of Layer 5 ((3c) first);
  - addition (3b), AbelianSchemesAndArithmeticModuli, end of Layer A4;
  - addition (4), NeronModelsAndSemistableAbelianVarieties, end of Layer 6;
  - addition (5), HeightsRationalPointsAndObstructions, end of Layer 1 (filed as "new §1.11a").

`Suggested.lean` is not a deliverable of this lane. Two headlines can be stated on the pins with simple
definitions only, and the package should state them: §1.6 in the form "existence and uniqueness of the
fitted polynomial" for a `CommGrp (Over (Spec k))` with `SmoothOfRelativeDimension d`,
`GeometricallyConnected` and `LocallyOfFinitePresentation` structure morphism (Mathlib
`AlgebraicGeometry.SmoothOfRelativeDimension` exists at the pin), and §2.1 for a henselian integrally
closed local domain (`integralClosure`, `AlgebraicClosure`, roots of unity as `∃ n > 0, x^n = 1`). The
local factors theorem needs pullback on étale cohomology (SchemeAndStackFoundations §2.1, not pinned) and
Néron models over the base curves (NeronModelsAndHeights), and the height statements need the base
curves; those stay in the README.

### Identifiers for the consumers

| Consumer citation (board briefs) | Here |
|---|---|
| NH II 1.1(a)–(d), 1.1(c) | §1.1 (a)–(d), (c) |
| NH II G1 | §1.6 |
| NH II 2.2(b), (c), (g) | §2.2 (b), (c), (g) |
| NH II G2 | §2.7 (the local-field form; with §2.8 for the global form) |
| NH II 3.3, 3.3(b) | §3.3, §3.3 (b) |
| NH II 3.4(b); "steps (1)–(3)" | §3.4 (b) and its route steps (1)–(3) |
| NH II G4 | the route through the tree of §3.4 (b) |
| NH II G3 | §3.6 |
| NH II 3.5 | §3.5 |
| addition (1); addition (5)(e) "at HRPO §1.11a" | addition (1); addition (5) (e), at the end of HeightsRationalPointsAndObstructions Layer 1 |

TransferToTheTorus asked for an existence clause for heights that does not import weak Mordell–Weil:
the height and witness clauses of §3.4 (b) are proved by steps (1)–(3), and §3.4 needs no consumer, so
TransferToTheTorus can cite §3.4 (b) without a cycle.

## Adversarial-pass table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (a) fitted polynomial | `𝔾_m`, `𝔾_a`, trivial group, elliptic `E` over `𝔽_2` with `a = 1`; `n = 0`; arithmetic convention | `𝔾_m`: counts `1 − 2^(−n)`… in general `1 − q^(−n)`, `P = X − 1/q`, `|1/q|² = q^(−2) ≤ q^(−1)`; arithmetic `X − q` has `|q|² = q² > 1/q`; `𝔾_a`, trivial: counts `1`, `P = 1`; `E`: `P = X² − X/2 + 1/2`, roots of modulus `2^(−1/2)`, `|α|² = 1/2 = 1/q` (bound attained); `n = 0` forces `#k′ = 1`, impossible for a field, so vacuous | holds; the bound separates geometric from arithmetic | Check "Direction of Frobenius" added |
| §1.1 (a) trace, arithmetic polynomial | degree 0, `𝔾_m`, `E` | trace `0`, `1/q`, `a/q = 1/2`; arithmetic: `−q(1 − X/q) = X − q`; `2(1 − X/2 + X²/2) = X² − X + 2 = X² − aX + q` | holds | none |
| §1.1 (b) (iv) characteristic polynomial | `𝔾_m`, `E` | geometric Frobenius sends `ζ ↦ ζ^(1/q)`, acts on `ℚ_ℓ(1)` by `q⁻¹`: charpoly `X − 1/q = P`; on `V_ℓ E` it is `π⁻¹`, eigenvalues `α⁻¹, ᾱ⁻¹`: `X² − (a/q)X + 1/q = P_E` | holds | witness in Conventions |
| §1.1 (b) (v)–(vi) | `E` | degree `2 = 2·1`; `P_E(0) = 1/2 = q^(−1)` | holds | none |
| §1.1 (d) consequences | `E` over `𝔽_2`, `𝔾_m`, extension to `𝔽_4` | `P_E(1) = 1 = #E(𝔽_2)/2` with `#E = 2`; arithmetic at `1`: `1 − 1 + 2 = 2 = #E`; `𝔾_m` arithmetic at `1`: `−1 ≠ 1 = #𝔾_m(𝔽_2)`; `P_(E′) = X² + (3/4)X + 1/4`, `P_(E′)(1) = 2 = 8/4`, `#E(𝔽_4) = 4 + 1 + 3 = 8` | holds; the value `#G(k)` is for abelian varieties only, as stated | Checks added |
| §1.6 hypothesis holds | `𝔾_m × E`; constant `ℤ/2`; `𝔾_a` with arbitrary `Ω` | product polynomial `(X − 1/q)(X² − (a/q)X + 1/q)`; `ℤ/2`: counts `2` for every `n`, while `∏(1 − α^n) → 1` (or `= 1` with no roots), so nothing is fitted; `𝔾_a(Ω)[ℓ] = 0`, `V_ℓ = 0`, charpoly `1 = P` | holds for good groups; connectedness needed | negative-control Check added |
| §1.6 route, step (iii) | `Ω` transcendental over `k` | `G[ℓ^m]` has finitely many `k̄`-points, so it is finite over `k`; its `Ω`-points lie in the algebraic closure of `k` in `Ω` | holds without étaleness of `[ℓ]` | route chosen so (no need of an undesigned addition) |
| §2.1 (a) locality | `𝔽_q[[t]]`; the non-henselian localization of `𝔽_q[t]` at `(t)` | henselian: one maximal ideal; non-henselian: `x² = 1 + t` has roots `≡ ±1`, two maximal ideals above `(t)` in the integral closure | henselian needed | hypothesis kept |
| §2.1 (b) residue test ⇔ roots of unity | `O = 𝔽_q[[t]]` with tame inertia; `O = ℤ_p` | tame `σ`: `σ(x) − x ∈ m` for all `x`, fixes `C`; `ℤ_p`: inertia `σ` moving `ζ_p` (totally ramified `ℚ_p(ζ_p)`), residue test holds, root test fails | char `p` needed | Check added |
| §2.1 (c) existence | `O = 𝔽_p + t·𝔽_(p²)[[t]]`; `m = 2`, `p` odd; `q = 2` | non-normal `O`: `F ∩ C = 𝔽_(p²) ≠ 𝔽_p`, every `σ` fixes `𝔽_(p²)`, so `σ(ζ)^p = ζ` fails; `m = 2`: inverse squaring not additive; `q = 2`: `σ = 1 ⊗ Frob₂⁻¹` exists | integrally closed needed; exponent must be the residue cardinality | hypothesis "integrally closed" added; two Checks |
| §2.2 (b) normalization `t/q` | split multiplicative | `σ` acts on `H^I` by `q·q⁻¹ = 1`: `det(1 − tσ) = 1 − t`, value `0` at `t = 1`; with `t/q`: `1 − t/q`, value `(q − 1)/q > 0` | the clause `P(1) > 0` pins the normalization | Check added |
| §2.2 (c) local factors theorem | split `I_n`, nonsplit `I_n`, additive, good, `A = 0` | split: `P = 1 − t/q_v`, `P(1) = (q_v − 1)/q_v`, `c_v = n`, `#N_k(k) = n(q_v − 1)`, volume `n(q_v − 1)/q_v = P(1)·c_v`; nonsplit: `#T(𝔽_(q^n)) = q^n − (−1)^n`, `P_T = X + 1/q`, `P = 1 + t/q_v`, `P(1) = (q_v + 1)/q_v`; additive: `P = 1`; good: `P = 1 − (a/q_v)t + (1/q_v)t²`, `P(1) = (q_v + 1 − a)/q_v > 0` as `|a| ≤ 2√q_v`; `A = 0`: `P = 1`, `c_v = 1`, volume `1/1` | holds | Checks added |
| §2.2 (d) comparison `e` | abelian variety over a finite field | geometric Frobenius: eigenvalues `α_i⁻¹` on `V_ℓ`, `α_i` on `H¹` (WeightsInEtaleCohomology §2.1); `q·α_i⁻¹ = ᾱ_i`, same multiset | consistent with `σ(e(x)) = q·e(σ_*x)` | none |
| §2.2 (e) route | (e1) for `Ô_v = k_v[[t]]` | `R = ⋃_n k_(v,n)[[t]]`, union of discrete valuation rings with common uniformizer `t`, henselian, residue field `k̄_v` | holds | none |
| §2.2 (g) local setup | as §2.1 with `O = Ô_v` | `Ô_v` complete, hence henselian (`IsAdicComplete.henselianRing`), a discrete valuation ring hence integrally closed, characteristic `p`, residue field `𝔽_(q_v)` | follows from §2.1 | route through §2.1 |
| §2.7 local formula | split `I_n`, nonsplit, additive, good; evaluation at `T` | reverse of `X − 1/q` at `qT`: `1 − T`; of `X + 1/q`: `1 + T`; of `1`: `1`; of `X² − (a/q)X + 1/q`: `1 − aT + qT²`; `P_v(1/q)·n = n(q − 1)/q = #N_k(k)/q`; at `T`: `1 − T/q`, excluded by NeronModelsAndSemistableAbelianVarieties §5.6 | holds | Checks added |
| §2.8 comparison with `P_v` | split, good, `A = 0` | `P(t) = 1 − t/q_v = P_v(t/q_v)` with `P_v = 1 − T`; good `P_v(t/q_v) = 1 − (a/q_v)t + (1/q_v)t²`; arithmetic homological convention `1 − qT` gives `1 − t` and fails | holds | Checks added |
| §3.3 (a) absolute degree | `ℙ¹` over `𝔽_4`; natural logarithm | `deg B = 2`, `O(1)` has absolute degree `2`; place of degree `3`: `q_v = 64`, weight `6`; natural log weight `6 log 2 ∉ ℤ` | integer-valued as stated | Check added |
| §3.3 (b)–(c) height, witness | no good model; values in a group with torsion | with no admissible `(G, H, L)` every `h` is a height (vacuous), so uniqueness needs a witness; `mn(h − h′) = 0` forces `h = h′` in `ℚ`, not in `ℚ/ℤ` | holds as stated | none |
| §3.3 (d) regulator | `A = 0`; `M = ℤ ⊕ ℤ/2`, `M′ = ℤ`, `h = 2ac`; `M = ℚ`; `P ↦ −P` | `r = 1`; bases `(1,0)`, `(1,1)` both give `r = 2`; `ℚ/tors = ℚ` not free, no regulator; `|det(−M)| = |det M|` | holds | Checks added |
| §3.4 (b) Mordell–Weil package | `A = 0`; constant `E₀` over `𝔽_q(E₀)` | `A = 0`: `h = 0`, witness `(X, X, 0)`, `r = 1`; constant curve: constant points `E₀(𝔽_q)` finite of height `0`, the identity map `E₀ → E₀` a point of infinite order | holds | none |
| §3.4 route (2) | regularity and factoriality of `G ×_X J` | smooth over regular `X` ⇒ regular (Tau Ceti `IsRegular.of_smooth`), regular local rings factorial (PurityForFlatCohomology §7.4); generic fibre inclusion a flat monomorphism with noetherian source | inputs of SchemeAndStackFoundations §3.9 met | inputs added to the route and *Needs:* |
| §3.4 route (5) | identity model versus identity component | an open subgroup scheme with connected fibres containing the generic fibre is `N⁰` | `absdeg = λ/log p`, `λ = log q·deg_k`, `log q_v = [k_v : k] log q` | holds |
| §3.5 heights on proper models | `A = D = 0`; non-flat model; twist by `π^*O(v)` | `C = 0`; disjoint union with a point over `v` has the same sections (`X` connected); twist changes `absdeg(s^*L)` by `deg v` for every section | holds; constant depends on `(M, L)` | Checks added |
| §3.6 sections over the torus | constant `E₀ × 𝕋_p`; `n = 0`; `E₀ × E₀ → E₀` | `A(𝕋_p) = E₀(𝔽_p)` (maps `𝔾_m → E₀` constant); `n = 0` asks `A(S)` finite, false for `E₀ × E₀ → E₀` (diagonal of infinite order) | holds for `n ≥ 1` | generalized from the torus to Dedekind `S` with finitely generated function field |
| Addition (1) | split and nonsplit tori | `#T(k_n) = det(q^n − φ^n | X_* ⊗ ℚ)`: `φ = 1`: `q^n − 1`; `φ = −1`: `q^n − (−1)^n`; roots `ζ/q`: `1/q`, `−1/q` | holds | AdelicAlgebraicGroups §2.4 cited for the torus count |
| Addition (2) | regular model of a curve over a discrete valuation ring with reducible special fibre | `O(C₁)` of one component is trivial on the generic fibre and not pulled back from `Pic(Spec R) = 0`; so integral fibres over codimension-one points are needed | holds as stated (EGA 21.4.11's hypothesis) | general form stated |
| Addition (3) | split multiplicative | `det(1 − qT·q⁻¹ | ℚ_ℓ(1)) = 1 − T` | holds | none |
| Addition (3b) | elliptic `E` | Weil pairing `V × V → ℚ_ℓ(1)` perfect ⇒ `Hom(V, ℚ_ℓ) ≅ V(−1)`; geometric eigenvalues on `V(−1)`: `q·α⁻¹ = ᾱ` = those on `H¹` | holds | none |
| Addition (3c) | `𝔾_m` over `ℤ_p`, `n` prime to `p`; `𝔾_a`, `n = p` | `μ_n(ℤ_p) = μ_n(𝔽_p)`; `𝔾_a(ℤ_p)[p] = 0 ≠ 𝔽_p = 𝔾_a(𝔽_p)[p]` | invertibility of `n` needed | none |
| Addition (4) | split `I_n`; nonsplit `I_n`, `n` odd | `#N_k(k) = n(q − 1)`; nonsplit, `n` odd: `#Φ(k) = 1`, `#N_k(k) = q + 1` | holds | none |
| Addition (5) | normalization | `λ(E) = log q·deg_k E = Σ_v log q_v·ord_v` since `q_v = q^([k_v:k])`; HeightsRationalPointsAndObstructions §0.10 weights `[k_v : k]`, so `⟨ , ⟩ = log q ×` that height | holds | none |

## Notions moved down from later roadmaps

None. TransferToTheTorus §3(c) (the restricted model) appears in the filed route of §4(b) step (5) as a
statement taken by name from a later roadmap; it is not moved down and not cited: §3.4 (b) has a
complete route through the tree (finite generation from HeightsRationalPointsAndObstructions §5.13b,
positivity of the regulator from addition (5) (d)), and the library's step (5) is described in prose,
with the model named only as constructed downstream (Downstream consumers). This breaks the cycle the
TransferToTheTorus brief describes in the way it prefers.

## Proposed Part IIs

None. One revision for another roadmap: DivisorClassesOnSurfacesOverFiniteFields §4.4 (b)–(d) (open
pull request) states a Néron–Tate pairing through the Poincaré bundle, its nondegeneracy and
`Reg(A/K) ≠ 0`; once addition (5) is on HeightsRationalPointsAndObstructions (on main), that roadmap can
cite it there.

## Gaps

The seven entries of `plan.json` `gaps`, each a supplier addition to a roadmap on main, general in the
supplier's own terms:

- `avff-frobenius-polynomial-smooth-connected-groups`: AbelianVarietiesOverFiniteFields, Layer 1.
- `ssf-picard-faithfully-flat-family`: SchemeAndStackFoundations, Layer 3.
- `nm-henselian-torsion-smooth-groups`: NeronModelsAndSemistableAbelianVarieties, Layer 5.
- `nm-local-polynomial-identity-component`: NeronModelsAndSemistableAbelianVarieties, Layer 5.
- `asam-etale-h1-separably-closed`: AbelianSchemesAndArithmeticModuli, Layer A4.
- `nm-special-fibre-point-count`: NeronModelsAndSemistableAbelianVarieties, Layer 6.
- `hrpo-neron-tate-pairing-by-neron-models`: HeightsRationalPointsAndObstructions, Layer 1.

Order inside the suppliers: none of these supplier roadmaps cites this roadmap or its consumers; the
additions' routes cite only roadmaps on main, except addition (3c), whose route uses Addition 6 of
AbelianDualityAndLifting (a GroupSchemesOverABase Layer 5 section that design plans), and addition (5),
whose route uses SchemeAndStackFoundations §3.9 (added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII)
and addition (A2) of NeronModelsAndHeights. On the *Needs:* lines the additions are cited by the layer
(`NeronModelsAndSemistableAbelianVarieties Layer 5 (addition (3c))`), which the section check accepts;
the labels addition (1)–(5), (3b), (3c) are kept for the consumers.

## Suppliers not on main, and ids that only an open revision defines

- NeronModelsAndHeights (Part I, the parent) and AbelianDualityAndLifting are board targets with a
  triage and no design; they are in no merge-order line and in no content pull request. They are cited
  at the ids their briefs propose: NeronModelsAndHeights §2.2 (a), (b) (filed Part I §2(a), (b)), §2.3
  (b), (c) (filed §3(b), (c)), §3.4 (c) (filed §4(c)), §1.1 (d) (filed §1(d), prose only), addition
  (A2); AbelianDualityAndLifting §2.4 (filed "ADL §4"), §1.1 (filed "ADL §1", Conventions prose only),
  Addition 6 (route of addition (3c) only). Their designs must keep these ids or this README must follow
  them. The section check reports these citations as UNRESOLVED (below): a sequencing matter, as for the
  family's other designs whose suppliers were board targets.
- SchemeAndStackFoundations §3.9 (surjectivity of `Pic` along flat monomorphisms) is defined only at
  the head of the open pull request of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864, checked:
  `### 3.9 Surjectivity of Pic along flat monomorphisms` in SchemeAndStackFoundations/README.md at that
  head). It is listed here under "only an open revision defines"; DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  is earlier in the merge order and a supplier anyway.
- DivisorClassesOnSurfacesOverFiniteFields (#8015), DivisorClassesOnSurfacesOverFiniteFieldsPartII
  (#8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864) and TwistedBundlesAndHermitianPencils
  (#7673) are read at their heads (`roadmaps show`); every cited section exists there (§§4.3–4.5, 10.4,
  10.6; §§1.1, 1.2; §1.1 and the Conventions; Conventions (i)).

## Ownership against open pull requests

Searched by object with `roadmaps grep -i --fixed --readme-only` over main and the 547 open heads:
"fitted to the counts" and "point counts of tori" (no match); "residue test" (21 lines, none about
inertia or Frobenius tests); "identity component of the special fibre" (17 lines: semistability and
reductive models, no local polynomial); "Néron–Tate pairing" (69 lines: number fields,
GrossZagierAndArithmeticHeights §8.7, DivisorClassesOnSurfacesOverFiniteFields §4.4, none by degrees on
Néron models over finite constants); "pairing by degrees" and "21.4.13" (no match); "weak Mordell–Weil" (36 lines: number fields, HeightsRationalPointsAndObstructions §1.6 and
its users) and "absolute degree" (55 lines: number-field heights); "Frobenius
polynomial" and "roots of unity of" exceed the tool's output cap and were checked on main by direct
search instead, which found AdelicAlgebraicGroups §2.4 (the order of a torus over a finite field), now
cited on the route of addition (1). The closest planned owners are cited, not duplicated:
DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 and 10.4 (Scope and ownership lists what each kept
section adds), HeightsRationalPointsAndObstructions §§0.27a, 0.31–0.35, 1.6, 1.10, 1.11, 5.13b, and
NeronModelsAndSemistableAbelianVarieties §§2.6, 5.0a, 5.6, 6.8. `roadmaps overlaps` was not run: the
roadmap has no pull request yet.

## Sources

All five manifest sources were read from the worker's cache (no new fetch was needed):

- OAI26lib: the 22 files used were read through the sources service at commit 25d68c0 (Defs, Spec, API,
  Tate, Extension; LocalPoly, LocalFactors, Definition, Volume; LocalSetup; NeronTateHeight, Witness,
  Reg, MWSpec, Weak, ProperSpec, Pairing, Extension; WeilRestriction/MordellWeil;
  LocalFactors/Residue and InertiaInvariants; Assembly/BirchSwinnertonDyer). The closed terms were
  rechecked: FFPoly.Available.functionBSD, WeakMW.functionBSD, MWPackage.functionBSD,
  LocalFactors.functionBSD, ProperHeights.functionBSD and StatementComparison.LocalSetup.functionBSD
  (OAI26lib extraction lines 146–155, 182–187, 193–201, 468–473, 522–527, 529, file line = extraction
  line − 4, matching the filed ASM:142–151, 178–183, 189–197, 464–469, 518–523, 525). The README cites
  the library by file and declaration, not by line.
- OAI26TCD: §1.2 (p. 2), Definition 13.3 (p. 63), Lemma 13.7 and its proof (pp. 65–67), Lemma 13.12 and
  its proof (p. 70; OAI26TCD lines 3476–3500, all after the page marker of p. 70). The manifest's former
  locator "Lemma 13.12 (p. 69) with its proof (pp. 69-73)" was corrected to p. 70.
- EGA4-4: Proposition 21.4.9 (p. 358), Corollaires 21.4.11 (p. 360) and 21.4.13 (p. 361) (EGA4-4 lines
  14692, 14771, 14791; printed page numbers read from the running heads).
- MilneADT: Chapter III, Proposition 9.2 (p. 295; MilneADT line 10583) and Chapter III, Appendix C,
  Proposition C.12 (p. 323; MilneADT line 11568).
- Conrad06: the locators recorded by the triage (Theorem 7.1, Corollary 7.2, Remark 9.9, Theorems 9.10
  and 9.15, Corollary 9.17); cited through addition (5) and the manuscript's citation in §3.4.

Sources not read: Serre–Tate, *Good reduction of abelian varieties* (Ann. of Math. 88, 1968), §1, the
classical source for the identification of inertia invariants of the Tate module with the Tate module
of the special fibre (additions (3) and (3c)); paywalled, not cited by the manuscript for this fact, and
cited by NeronModelsAndSemistableAbelianVarieties §5.0a for the abelian-scheme case. The additions carry
the filer's routes; the fact is left with the citations it has. No `needs-references.toml` is written.

Classical citations: the residue tests of §2.1 and the routes of §1.1 (d), §1.6, §2.2 (g) and of the
additions are elementary or the filer's own; the counts of tori (AdelicAlgebraicGroups §2.4, after
Dudas–Michel), Lang's theorem (ReductiveGroupsPartII §RG2.3.7, after Milne's *Algebraic Groups*), the
Chevalley decomposition (NeronModelsAndSemistableAbelianVarieties §2.3, after Conrad) and unipotent
groups as affine spaces (AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3) carry their suppliers'
sources. The forms of the formal library (fitted polynomials, local polynomials with root-of-unity
tests, heights tested on all good models, witnesses) are new formulations of classical objects.

## Dependency-check output

`gate --candidate` (final README):

```
candidate: NeronModelsAndHeightsPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1080 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The candidate is placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII;
NeronModelsAndHeights and AbelianDualityAndLifting are in no list and are ignored by this check; the
intake must place this roadmap after both once they are designed.

`gate --sections` (final README):

```
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:519: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:681: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:681: NeronModelsAndHeights §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:683: SchemeAndStackFoundations §3.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:727: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:727: NeronModelsAndHeights §2.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 9 finding(s) against 54969b2750a1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every UNRESOLVED line names NeronModelsAndHeights or AbelianDualityAndLifting (no roadmap of that name
on main or in a pull request: board targets without a design) or SchemeAndStackFoundations §3.9
(defined at the head of #8864, above). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Other checks run: `plan.json` passes the lane's `validate_plan` (no problem); the README scans
(process residue, LaTeX, TeX residue, pull-request numbers, private paths, layer ids, target ids, long
fences) report 0 hits; `tauceti-roadmap signs` reports 0 problems; `roadmaps resolve` lists only
`AbelianDualityAndLifting §1.1` and `NeronModelsAndHeights §2.2` as found nowhere (the two board
targets); every backticked Lean name (31 dotted names and three undotted ones) was found at the pins
(`AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` checked by hand); `sources check`
reports 0 problems.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph (two parts, headline classes, users) | Summary, Downstream consumers, Scope and ownership | reworded |
| Statuses T1/T2, Notation | Conventions (Statuses, Bases, Commutative groups, Tate modules, Dual pairs) | reworded; "DIV-III §1(a)–(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; "DIV-III §2(b)" → its Conventions and AbelianDualityAndLifting §1.1; "DIV-II §2(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b); "ADL §4" → AbelianDualityAndLifting §2.4 |
| §1 (a) fitted polynomials, `P_G`, trace, arithmetic polynomial | §1.1 (a) | reworded |
| §1 (b) the theorem for `G` | §1.1 (b) | reworded |
| §1 (c) the Frobenius-polynomial hypothesis | §1.1 (c) | reworded; status "definition" kept; §1.6 added beside it |
| §1 (d) consequences, route of (d), Check | §1.1 (d) and its Checks | reworded; T1 kept |
| §1 Needs, addition (1) | AbelianVarietiesOverFiniteFields, end of Layer 1 (Exact supplier contracts; gap) | moved |
| §1 Needs, addition (2) | SchemeAndStackFoundations, end of Layer 3 | moved; stated with EGA IV₄ 21.4.13's general form, the filed form as its special case |
| §1 Needs, addition (3) | NeronModelsAndSemistableAbelianVarieties, end of Layer 5 | moved; its "read with addition (1)" sentence → §2.7 (a) |
| §1 Needs, clause (3b) | AbelianSchemesAndArithmeticModuli, end of Layer A4 | moved |
| §1 Needs, clause (3c) | NeronModelsAndSemistableAbelianVarieties, end of Layer 5, before addition (3) | moved |
| §1 Needs, addition (4) | NeronModelsAndSemistableAbelianVarieties, end of Layer 6 | moved; its "read with additions (1) and (3)" sentence → §2.7 (b) |
| §1 Needs, addition (5) ("new HRPO §1.11a") | HeightsRationalPointsAndObstructions, end of Layer 1 | moved; the label addition (5) kept; placed at the end of the layer as supplier additions are |
| §1 Source and Status lines | §1.1 locators; §1.1 (c) status | reworded |
| §2 (a) local Galois data | §2.2 (a) | reworded |
| §2 (b) local polynomials | §2.2 (b) | reworded |
| §2 (c) the local factors class | §2.2 (c) | reworded; T2 and "proved in the collection's Lean development" kept |
| §2 (d) comparison with the Tate module | §2.2 (d) | reworded; T2 kept; "given the class of the dual" kept |
| §2 (e) route of (c) | §2.2 (e) | reworded; T2 |
| §2 (f) equal characteristic | §2.2 (f) | reworded |
| §2 (g) the local setup | §2.2 (g) | reworded; T1 kept; route now through §2.1; DivisorClassesOnSurfacesOverFiniteFields §10.4 also proves locality and the existence in residue form (said there) |
| §2 Comparison with the tree and the top | §2.8 | moved; T1 given (d) kept |
| §2 The manuscript paragraph | §2.8, last paragraph | reworded |
| §3 (a)–(d), Checks, comparison with the top | §3.3 | reworded; T1 |
| §4 (a) weak Mordell–Weil hypothesis | §3.4 (a) | reworded; its status (a hypothesis with a closed term) kept; §3.6 added beside it |
| §4 (b) the Mordell–Weil package and its route (1)–(7) | §3.4 (b) | reworded; T2 kept for the library's route; steps (1)–(3) kept as numbered steps; steps (4)–(7) recorded in the library's paragraph; step (5) (the restricted model) recorded as provenance without a citation of TransferToTheTorus; a route through the tree added |
| §4 Check | §3.4 Checks | reworded |
| §5 heights from proper models | §3.5 | reworded; T2 kept |
| Not in this part | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- §2.1, the residue tests for every henselian integrally closed local domain of characteristic `p` with
  finite residue field, with four Checks (two of them negative controls for the hypotheses).
- §1.6 (the Frobenius-polynomial hypothesis holds), §2.7 (the local-field form of the two "read with
  addition (1)" clauses), §3.6 (finite generation of sections of abelian schemes over Dedekind schemes
  with finitely generated function field, hence the weak Mordell–Weil hypothesis).
- A route through the tree for §3.4 (b), with the inputs PurityForFlatCohomology §7.4, Tau Ceti
  `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` and NeronModelsAndSemistableAbelianVarieties §2.1.
- The general form of addition (2) (EGA IV₄ 21.4.13) and the citation of AdelicAlgebraicGroups §2.4 in
  addition (1)'s route.
- Checks beyond the filed ones in §§1.1, 1.6, 2.2, 2.7, 2.8, 3.3, 3.5 and 3.6 (all computed in the table
  above); Conventions with the Frobenius witness; supplier contracts and downstream consumers.

## Doubts about the filed text

- The filed §1 (c) and §4 (a) say that no part of the family proves the Frobenius-polynomial hypothesis
  or the weak Mordell–Weil hypothesis. §1.6 derives the first from addition (1), the filed home of the
  theorem, and §3.6 the second from NeronModelsAndSemistableAbelianVarieties §1.8 with
  HeightsRationalPointsAndObstructions §5.13b (the filed text itself names §1.6 there with §1.8 as the
  home). Both hypotheses stay definitions as filed; the README does not repeat the two remarks.
- Plain slips corrected: "RPC §3" for (R₀) → DivisorClassesOnSurfacesOverFiniteFields §10.6 (with
  ResolutionInPositiveCharacteristic §8.1 behind it); "DIV-III §6, Needs" (surjectivity of `Pic` onto
  the generic fibre) → SchemeAndStackFoundations §3.9; the manuscript's "l." numbers fit neither
  `paper.pdf` nor its LaTeX source, so printed numbers are cited.
- Part I's ids: the filed "Part I §§1(d), 2(a), 2(b), 3(b)–(c), 4(c)" follow Part I's brief, which
  proposes the layering 1.1 / 2.2, 2.3 / 3.4 (minor id = filed §); if Part I's design renumbers, these
  citations must follow it.
- Filed §2 (g) holds at every place as stated; its generalization §2.1 needs the base ring integrally
  closed (the counterexample `𝔽_p + t·𝔽_(p²)[[t]]` in the table), which `Ô_v` is.
