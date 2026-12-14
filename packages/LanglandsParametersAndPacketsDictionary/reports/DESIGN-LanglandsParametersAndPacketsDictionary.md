# DESIGN-LanglandsParametersAndPacketsDictionary — design report

Deliverables: `packages/LanglandsParametersAndPacketsDictionary/design/README.md`,
`packages/LanglandsParametersAndPacketsDictionary/design/plan.json`,
`packages/LanglandsParametersAndPacketsDictionary/sources.toml` (15 entries, `sources check`: 0 problems).
No `needs-references.toml`: every text the design relies on was read, is waived (Borel) or is cited
by a locator the brief already settled (Arthur's monograph §1.4).

`design.validate_plan`: no problems; `design_summary`: **8 layers, 30 targets, 72 tests, 3 gaps (3 for
suppliers)**.

## 1. What the design covers

| Layer | Mathematics | Targets |
|---|---|---|
| 0 | Weil datum and norm of every local field, `L_F` and the Weil–Deligne group, the complex L-group with its finite forms and topology, semisimple elements | 0.1–0.4 |
| 1 | identification of L-groups along inner twists; pure inner twists (all local fields); extended pure inner twists (nonarchimedean, isocrystal form on BunGAndNewtonStrata; archimedean, Kottwitz's `B(F,G)` via `W_ℝ`); Kaletha's u, `H¹(Γ,u)=0`, `H²(Γ,u)`, ξ, W; rigid inner twists; Kaletha's duality (Theorems 4.8, 4.11, Corollary 5.4); the characters of the dual centre attached to each rigidification | 1.1–1.9 |
| 2 | parabolic and Levi subgroups of `ᴸG`, standard representatives, relevant parabolics, relevant homomorphisms | 2.1–2.4 |
| 3 | L-parameters, the Weil–Deligne bijection (Gross–Reeder Proposition 2.2), coefficient-general Weil and global Galois parameters | 3.1–3.3 |
| 4 | `S_φ` and the four component groups (`S̄_φ`, `π₀(S_φ)`, `S♮_φ`, `π₀(S⁺_φ)`); tempered and essentially tempered, with the central-twist lemma proved in the section | 4.1–4.2 |
| 5 | Whittaker data over every local field; local Langlands assignments and L-packets (relevance is an axiom); enhancements of the four types with central-character axioms and Whittaker normalization | 5.1–5.3 |
| 6 | `Ψ⁺(G) ⊃ Ψ(G)`, `φ_ψ`, `S_ψ`, `s_ψ`, the standard embedding of classical parameters | 6.1–6.2 |
| 7 | formal global parameters `Ψ(N) ⊃ Ψ̃(N) ⊃` elliptic; `Ψ(G)` of quasi-split `SO_{2n+1}`, `Sp_{2n}`, `SO_{2n}`, `U_{E/F}(N)` by parity/multiplicity/determinant conditions (non-self-dual constituents paired, not all self-dual); localization | 7.1–7.3 |

## 2. Decisions that differ from the triage brief (`target.md`)

1. **Inner twists over an arbitrary field** are not planned here: they are general reductive-group
   theory, so the design records them as an addition to ReductiveGroups Layer 9D (forms and the
   automorphism sheaf), of which EndoscopicTransferAndUnitaryTraceComparison §1.6 is the
   characteristic-0 case. Layer 1 owns what is Langlands-specific: the identification of L-groups
   along an inner twist (§1.1) and the rigidifications.
2. **Types of rational parabolics** (needed for relevance) are an addition to ReductiveGroups Layer 7:
   §7.3 there has parabolic subgroup schemes, conjugacy over `k̄` and parabolics as `P_G(λ)`, but no
   type map with its Galois equivariance. No roadmap on main states Borel–Tits types over a general
   field (AdelicAlgebraicGroups §3.1 does it over number fields only; ReductiveGroupsPartII over its
   discretely valued fields only).
3. **Rigid inner twists over local fields of positive characteristic (Dillery) are outside this
   roadmap**, a proposed Part II (§5). Reason: u is not smooth in characteristic p, so Kaletha's
   extension W does not exist and Dillery replaces it by a u-gerbe, with fppf Čech cohomology,
   torsors on gerbes and an fppf Tate–Nakayama theorem (`dillery-rigid-function-fields` lines 96–118,
   §§2–5, about 45 pages); none of this is used elsewhere in the dictionary. In positive
   characteristic the design states pure and extended pure inner twists (BunGAndNewtonStrata covers
   `B(G)` over nonarchimedean fields of any characteristic). The README says so in Scope and
   ownership.
4. **The extended-pure component group** is Kaletha's `S♮_φ = S_φ/[S_φ ∩ Ĝ_sc]°`, read in the newly
   fetched `kaletha-rigid-isocrystals` (§4, p. 13; line 579). Kaletha warns (lines 580–582) that this
   differs from Kottwitz's `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; a design written from
   memory would have used the latter. HKW §2.3 (`hkw-kottwitz` line 459) confirms `S♮_φ = S_φ` for
   discrete φ.
5. **Extended pure inner twists**: nonarchimedean in the isocrystal form of HKW §2.2 (b basic in
   `G(F^nr)`, ψ over `F^nr` with `ψ⁻¹σ(ψ) = Ad(b)`), so that BunGAndNewtonStrata §§1.12–1.13, 1.18
   apply directly; archimedean through Kottwitz's algebraic cocycles of `W_ℝ` (the Galois gerb of
   `ℂ/ℝ`, which is Tau Ceti's `WeilGroupReal`). The uniform gerb definition of Kottwitz 2014 for
   nonarchimedean fields would have required the Tannakian comparison with `B(G)` that Kottwitz
   leaves to the reader (`kottwitz-bg-all-fields` lines 124–128).
6. **Central characters**: the pure character over nonarchimedean fields of any characteristic is
   defined through `H¹(F,G) → B(G)_basic` and κ, which needs no characteristic-0 input; agreement
   with Kottwitz's map (EndoscopicTransferAndUnitaryTraceComparison §1.11, characteristic 0) is an
   API statement.
7. **Local Arthur parameters carry no relevance condition** (`arthur-unipotent-conjectures` lines
   945–947: "not the relevance condition (5)").
8. **Injectivity of `ψ ↦ φ_ψ` on bounded classes is not stated.** The brief allowed this if the proof
   is not short. The polar decomposition recovers `ψ(1, d(w))` from `φ_ψ`, but recovering ψ needs
   the conjugacy of `SL₂`-homomorphisms with equal torus restriction inside a centralizer and
   compatibility with the Deligne `SL₂`; not short.
9. **The `SU(2)` versus `SL₂(ℂ)` Check is not stated**: it needs complexification of continuous
   representations of `SU(2)` into `Ĝ(ℂ)`, and I did not locate a supplier section stating it.
10. **The "convention trap" `π₀(S_φ/Z(Ĝ)^Γ)` versus `π₀(S_φ)/π₀(Z(Ĝ)^Γ)`** of the brief is not a
    trap once the second is read as the quotient by the image: `(S/Z)° = S°Z/Z`, so both are
    `S/(S°Z)`. What can fail is injectivity of `π₀(Z(Ĝ)^Γ) → π₀(S_φ)`; §4.1 states exactly this.
11. **Localization into `ᴸG_v`** rests on the type compatibility of local parameters of self-dual
    constituents (Mok Remark 2.4.4, `mok-unitary` lines 966–969); §7.3 states the elementary part
    (`ψ_v ∈ Ψ⁺(GL_N)`, self-dual) and takes the factorization through `ᴸG_v` from the
    classifications of EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g–11.0h.
12. **Unitary groups in Layer 7** need the sign of a conjugate self-dual cuspidal representation
    (Asai poles), stated nowhere on main (EndoscopicTransferAndUnitaryTraceComparison §11.0e uses
    "the prescribed sign" without defining it); recorded as an addition to that roadmap's Layer 11.

## 3. Conventions and their witnesses

| Convention | Witness (computed) | Wrong variant |
|---|---|---|
| `‖w‖ = q^{deg w}` (arithmetic degree) | `F = ℚ₃`: `‖Art(3)‖ = 3^{v(3)} = 3`, `|3|₃ = 1/3` | `|Art⁻¹(w)|_F` gives `1/3` at arithmetic Frobenius |
| Tau Ceti WD relation | `TauCeti.WeilDeligneParameter.conj_N`: `r(w)Nr(w)⁻¹ = q^{deg w}N` (Tau Ceti `RepresentationTheory/WeilDeligne/Basic.lean`, line 89) | ETG2 §0.7's own pairs use `|w| = q^{−deg w}` |
| `ρ(w) = φ(w, diag(‖w‖^{1/2}, ‖w‖^{−1/2}))` | `q = 3`: `ρ(Fr) = diag(√3, 1/√3)`, `Ad(ρ(Fr))E₁₂ = 3E₁₂` | opposite diagonal: `E₁₂/3` |
| Gross–Reeder's geometric Fr | `|Fr| = q⁻¹` (`gross-reeder` line 188), `ρ(Fr) = φ(Fr)φ(diag(q^{−1/2}, q^{1/2}))` (line 352–355) = our formula | — |
| LPS geometric σ | `Ad(φ₀(σ))(σ·N) = q⁻¹N` = our relation at `σ = Fr⁻¹` | — |
| GL₁ dictionary `χ ↦ χ∘Art⁻¹` | unramified χ, `χ(ϖ) = z`: value `z` at arithmetic Frobenius | Haines (4.0.4) geometric: `z⁻¹` |
| `‖·‖` on `W_ℝ` | `‖2‖ = |N(2)| = 4`, `‖j‖ = |−1| = 1` | `N` itself is `−1` at j |

## 4. Adversarial pass

One row per statement; "instances" are the cases evaluated, with the values computed on each side.

| Statement | Instances tried | Values | Result | Change |
|---|---|---|---|---|
| 0.1 norm | arithmetic/geometric Frobenius `ℚ₂`; inertia; `W_ℝ` at 2, j, 2j; restriction to `W_ℂ` | `2`, `1/2`; `1`; `4`, `1`, `4`; `|z|² = |z|²` | holds | witness and non-example added |
| 0.1 `‖Art(x)‖ = |x|⁻¹` | `x = ϖ`, unit | `‖Art(ϖ)‖ = q = |ϖ|⁻¹`; unit: `1 = 1` | holds | stated as API |
| 0.2 `Ad(d(w))e = ‖w‖e` | `q = 3`, Fr; inertia | `(√3)/(1/√3) = 3`; `1` | holds | opposite diagonal recorded as failing (`1/3`) |
| 0.3 L-group | `GLₙ`; `U(1)` over `ℝ` | direct product; `j·z·j⁻¹ = z⁻¹ ≠ z` for `z = 2` | holds | — |
| 0.4 semisimple | `(u, Fr)` in `GL₂`, `u` unipotent; `(1,w)`; split G | `(u,Fr)^m = (u^m,1)` unipotent ≠ 1; `(1,w)^m = 1`; reduces to g | holds | independence of K argued via finite kernel |
| 1.1 L-groups of inner twists | `GL₂/D^×`; `U(n)` vs `GLₙ` | same datum; Galois action `−w₀` vs trivial | holds | — |
| 1.2 pure | `GL₂`, `SL₂`, `PGL₂` p-adic; `U(1)/ℝ` | `H¹ = 1, 1, ℤ/2`; `ℝˣ/ℝ_{>0} = ℤ/2` | holds | `D^×`, `SL₁(D)` non-pure Checks |
| 1.3 extended pure | `GL₂` slope 1/2; `SL₂`; automorphisms | `J_b = D^×`; `π₁(SL₂)_Γ = 0`; `g b σ(g)⁻¹ = b ⇒ g ∈ J_b(F)` | holds | automorphism bullet added |
| 1.4 `B(ℝ,G)` | `G_m`; `U(1)`; `GL₂` with `(zI, J)` | cocycle needs `|x(j)|² = (−1)^m` ⇒ m even, `B ≅ ℤ`; Newton fixed by `σ = −1` ⇒ 0, `B = ℤ/2`; `J² = −I`, `J h̄ J⁻¹ = h` ⇔ `h = [[a,b],[−b̄,ā]]` = `ℍˣ` | holds; first draft said "≅ ℤ by the Newton map", true only up to the factor 2 | Check rewritten with the parity computation |
| 1.5 archimedean extended pure | `ℍˣ` | from 1.4 | holds | — |
| 1.6 Theorem 3.1 | F p-adic, `ℝ`, `ℂ`; `Hom(u, μ₂)^Γ` | `ℤ̂`, `ℤ/2`, `0`; `[E:F]` even ⇒ `N = 0` on `ℤ/2` ⇒ `ℤ/2` | holds | `ℂ` case added (trivial Γ) |
| 1.7 rigid | `SL₂` p-adic `Z = μ₂`; `Z = 1`; `SL₂/ℝ` | `1 → 1 → H¹ → ℤ/2`, surjective (anisotropic torus) ⇒ 2 = `|H¹(F,PGL₂)|`; `H¹(Γ,G)`; fibre over `SU(2)` has 2 elements | holds | real non-bijectivity Check added |
| 1.8 duality | `SL₂` p-adic; torus, `Z = 1` | `Ĝ̄ = SL₂(ℂ)`, `Z(Ĝ̄)⁺ = μ₂`, 2 = 2; Tate–Nakayama | holds | — |
| 1.9 central characters | `GL₂` slope 1/2; `PGL₂` | `κ = v(det b) = 1` ↦ `(1,0)|_{zI} = z`; `μ₂` nontrivial | holds | — |
| 2.2 standard parabolics | `GL₂`; quasi-split `U(3)` | 2 standard; `γ(P̂_{α₁}) = P̂_{α₂} ≠ P̂_{α₁}` ⇒ 2 standard | holds | — |
| 2.3 relevance | quasi-split; `D^×` | all; split rank of `D^×/centre` is 0 ⇒ only `ᴸG` | holds | — |
| 2.4 relevant homomorphisms | `D^×` with diagonal / irreducible image | diagonal Levi `T̂ × W_F` ⊂ Borel, Borel irrelevant ⇒ not relevant; irreducible ⇒ only `ᴸG` | holds | — |
| 3.1 L-parameters | `GL₁`; unipotent `φ(Fr)`; `logNormUnipotent` | characters ↔ `Fˣ` via `localWeilArtinEquiv` (char 0 only — stated so); not semisimple; excluded | holds | characteristic restriction of the GL₁ Check made explicit |
| 3.2 WD bijection | principal `GL₂`, `q = 3`; `GLₙ` principal | `diag(√3,1/√3)`, `3E₁₂`; weights `(n−1)/2 − j` = `Sp(n)` weights `i` shifted by `−(n−1)/2` | holds | twist of `special n` fixed as `‖·‖^{−(n−1)/2}` |
| 3.3 coefficient-general | `Λ = ℂ`; `Λ = ℚ_ℓ` tame unipotent | no small subgroups ⇒ finite inertia image; `t_ℓ` infinite image admitted | holds | agreement with LPS §0.2 restricted to finite extensions of `ℚ_ℓ` (compact image lies in a finitely generated `ℤ_ℓ`-module) |
| 4.1 component groups | `SL₂` Klein four; `GLₙ`; principal `PGL₃` and `SL₃` | `Cent_{SO₃}(V) = V`, `S̄ = (ℤ/2)²`, preimage in `SL₂(ℂ)` = `Q₈`, `Irr(Q₈)`: 4 + one 2-dim; connected; `Cent_{SL₃} = μ₃`, `S̄ = 1`; adjoint `Ĝ = PGL₃`: trivial | first draft attributed the `μ₃` example to `SL₃`; it is `PGL₃` (dual `SL₃`) | Check corrected |
| 4.1 discrete ⇒ `S♮ = S` | discrete φ | `(S_φ∩Ĝ_sc)°` maps into `S_φ° ∩ Ĝ_der ⊂ Z(Ĝ)∩Ĝ_der` finite, isogeny kernel finite ⇒ trivial | holds | locator HKW §2.3 p. 12 |
| 4.2 tempered / central twist | `GL₁`; `GL₂` `χ‖·‖^s ⊕ χ‖·‖^{−s}`; principal `GLₙ`; semisimple G | unitary ⇔ bounded; `PGL₂`-image `diag(q^{2ns},1)` unbounded; Steinberg tempered; `Z(Ĝ)` finite ⇒ essentially tempered = tempered | holds | proof route written (positive parts lift uniquely through isogenies of tori) |
| 5.1 Whittaker data | `SL₂` over p-adic (p odd), `ℝ`, `ℂ`; `GLₙ` | `|Fˣ/Fˣ²| = 4, 2, 1`; one | holds | — |
| 5.2 assignments | `GLₙ` bijective; `D^×` diagonal parameters | singletons; empty by relevance axiom | holds | automorphism invariance extended to extended pure twists |
| 5.3 enhancements | `SL₂` Klein four `Z = μ₂`; `GLₙ`; type (a) on `SL₁(D)` | packets 4 and 1; trivial; type (a) characters trivial on centre image ⇒ cannot label | holds | bijective only for nonarchimedean F (Kaletha (1.1)) |
| 6.1 `φ_ψ` | principal Arthur `GLₙ`; opposite diagonal | `Sym^{n−1}(d(w))`; conjugate by Weyl element of the second `SL₂` (commutes with `L_F`) | holds | convention-independence recorded |
| 6.2 standard embedding | `SO₂ ≅ GL₁`, χ with `χ² ≠ 1` and `= 1` | `χ ≠ χ⁻¹` distinct (Ĝ commutative), one `O₂`-class; coincide | first draft omitted `χ² ≠ 1` | Check corrected |
| 7.1 formal parameters | `N = 1`; `μ ⊞ μ^∨ ⊞ 1` | Hecke characters / quadratic ones; involution swaps, not elliptic | holds | — |
| 7.2 `Ψ(G)` | `SO_{2n+1}`: `1⊠ν_{2n}`, `(1⊠ν_{2n−1})⊞1`; `Sp_{2n}`: `μ⊞μ^∨⊞1`; `SO₃`: `2(χ⊠ν₁)`, `χ⊠ν₁ ⊞ χ'⊠ν₁` | parity `(+1)(−1)^{2n−1} = −1` ✓; `(+1)(−1)^{2n−2} = +1` twice, mult 1 ✗; `1` orthogonal, `det = 1` ✓, not elliptic; orthogonal mult 2 ✓, not elliptic; two orthogonal mult 1 ✗ | holds; agrees with MALE §3.8 Checks | form criterion located in GGP §§3–4 (lines 489–512 for necessity) |
| 7.3 localization | `ψ = χ`; complementary series | `χ_v∘Art⁻¹` (SR.5.2: `rec` makes a act by `r(Art(a))`); `|·|^β∘Art⁻¹ = ‖·‖^{−β}`, set `{‖·‖^{±β}}` | holds conditionally | Check rewritten as conditional (Ramanujan open) |

Vacuity and context: every definition quantifies over the objects it builds (parameters into `ᴸG`,
twists of G); assignments carry the relevance axiom; enhancements carry the central-character
axiom tying them to the rigidification. Generality: Layers 0, 2–4 are stated for every local field
and the Lean carriers they cite exist in that generality, except `localWeilArtinEquiv`
(characteristic 0), which the GL₁ Check names as such.

## 5. Notions moved down, notions owned here, proposed Part II

- **Moved down from later roadmaps:** none; every supplier is on main.
- **Owned here because no roadmap states them** (ownership searched by object on main and at the
  open heads): parabolic subgroups of `ᴸG` and relevance; L-parameters of a general group over any
  local field; the archimedean Kottwitz set; Kaletha's u, ξ, rigid inner twists and their duality;
  Whittaker data over archimedean fields (the definition; the functional theory is AutomorphicForms…
  §2.6); assignments, packets, enhancements; general local Arthur parameters; non-discrete formal
  global parameters.
- **Proposed Part II:** *LanglandsParametersAndPacketsDictionaryPartII — rigid inner twists over
  local function fields* (Dillery §§2–5, §7.1): the gerbe for the canonical class in
  `H²_fppf(F, u)`, `H¹(E, Z → G)`, its Tate–Nakayama isomorphism and the pairing with
  `π₀(Z(Ĝ̄)⁺)`, on top of AlgebraicModuliForArithmeticGeometry's banded gerbes (SchemeAndStackFoundations
  line 2708 names it the owner of banded gerbes and their `H²` classification). This roadmap stops at
  pure and extended pure inner twists in positive characteristic.

## 6. Gaps (planned supplier additions)

| Slug | Supplier, section | What is missing | Needed by |
|---|---|---|---|
| `inner-twists-over-any-field` | ReductiveGroups, Layer 9D: classification, relative groups and forms | inner twists over any field via `F^sep`, equivalence, bijection with `H¹(F, G_ad)`, quasi-split inner form, composition | 1.1, 1.2, 1.7 |
| `parabolic-types-over-a-field` | ReductiveGroups, Layer 7: structure theory | type of a parabolic over `F̄`, Galois equivariance, for quasi-split G one F-parabolic of each Galois-stable type containing an F-Borel | 2.3 |
| `conjugate-self-dual-cuspidal-sign` | EndoscopicTransferAndUnitaryTraceComparison, Layer 11: local unitary packets and global classification | exactly one partial Asai L-function of a unitary conjugate self-dual cuspidal representation has a pole at 1, defining its sign | 7.2 |

The worker's `additions.package_problems` on the design reports four package-stage items: no
`additions.json` yet, and each of the three gaps not yet written as a supplier section. These are
the packager's work (the design records them as planning entries); no other problem was reported.

## 7. Sources

Read and used (locators checked against the extractions): `kaletha-rigid` (Theorem 3.1 lines
493–533; (3.3) lines 484–489; §3.2 lines 552–586; (3.5) and Proposition 3.6 lines 597–675; Fact 3.4
line 611; Proposition 3.5 line 617; Corollary 3.8 lines 695–735; §3.4 lines 736–757; §4.1 lines
775–853; Theorem 4.8 line 1146; Lemma 4.9 line 1207; Theorem 4.11 line 1253; §5.1 lines 1300–1405;
Proposition 5.3 line 1570; Corollary 5.4 line 1601; (5.7) lines 1984–2001; packet on `G'` lines
2010–2012; Lemma 5.7 line 2192), `kaletha-rigid-isocrystals` (new: §3.1 lines 199–280; extended
pure inner twist line 557; `S♮_φ` lines 577–584), `kottwitz-bg-all-fields` (§1.2 lines 89–128;
§1.3.3 lines 136–140; §2.3–2.7 lines 343–409; Definition 10.2 line 2239; §13.4 lines 3066–3069),
`haines-stable-bernstein` (§4 lines 340–399), `gross-reeder` (§2 line 179–188; Lemma 2.1 line 287;
Proposition 2.2 lines 362–365; §3.1–3.2 lines 497–539), `ggp` (§4 lines 477–512; §9 lines
1074–1108), `mok-unitary` (§2.3 lines 640–694; Definitions 2.4.3, 2.4.5 and Remark 2.4.4 lines
946–983), `arthur-unipotent-conjectures` (§6 lines 925–962), `hkw-kottwitz` (§2.1–2.3 lines
323–466), `arthur-endoscopic-classification` (outline), `fargues-scholze` (Definition VIII.1.1),
`dillery-rigid-function-fields` (§1.1 lines 96–118, the scope boundary). Census papers
`lust-stevens`, `jiang-zhang`: Downstream consumers only. `borel-corvallis`: waived, cited by
section (§3, §8, §10) only where Haines §4 or Kaletha confirms the section's subject.

Fetch history this run: a first fetch of a guessed arXiv id for Kaletha's survey *The local Langlands
conjectures for non-quasi-split groups* returned an unrelated physics paper; the entry was removed
from the manifest at once. A citation-string fetch on a scratch manifest found only the paywalled
published version; the survey is not needed (its content used here is in
`kaletha-rigid-isocrystals`), so it is neither recorded nor requested. *Rigid inner forms vs
isocrystals* was fetched from arXiv (open repository) and recorded.

## 8. Ownership against open pull requests and dependency check

The brief's 26 open roadmap pull requests (scratch list) carry no Langlands-parameter material;
`roadmaps grep` for `rigid inner`, `extended pure`, `L-packet`, `Arthur parameter` and relevance
found only roadmaps on main and the bulk revision pull requests that change suppliers (#3027, #4629,
#4856, #5277, #5417). For each cited supplier, `roadmaps overlaps` lists no dropped id and no id that
only an open revision defines; at the heads of #4629 (sections of BunGAndNewtonStrata, ReductiveGroups,
ModularityAndLanglandsExtensions, AutomorphicFormsOnReductiveGroups), #3027 and #4856
(EndoscopicTransferAndUnitaryTraceComparison, ReductiveGroupsPartII) every cited heading and tag is
present with the same number. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean
name found nowhere (it does not check library names; every Tau Ceti name cited was grepped at the
pin `f98bd9c`).

Dependency check (as run):

```text
candidate: LanglandsParametersAndPacketsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
depcheck: 24 roadmaps, 108 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The full gate on a scratch copy (placeholder `Suggested.lean` and
`metadata.toml`) passes every check (latex, tex, statement hygiene, round labels, ids, long fences,
source material) except the two expected at the design stage: `depcheck: NOT IN ORDER` and `git`
(the scratch tree is not a repository).

## 9. Notes for the package

- `Suggested.lean` can state, on existing carriers: the GL₁ Check (characteristic 0) through
  `localWeilArtinEquiv`; the `GLₙ` Weil–Deligne Check with `LocalWeilDeligneParameter` and
  `IsFrobeniusSemisimple` (principal parameter as a twist of `special n`); the temperedness Checks
  with `IsBoundedParameter` on `WeilGroup K` and `WeilGroupReal`; the `B(ℝ, G_m)` parity computation
  on `WeilGroupReal`. The L-group-valued definitions need Ĝ from a root datum, which RG2.5 keeps
  README-only, so they stay README targets.
- The three gap entries become supplier sections at the ends of ReductiveGroups Layers 7 and 9D and
  EndoscopicTransferAndUnitaryTraceComparison Layer 11, recorded in `additions.json`.

## 10. Untrusted text

The roadmap READMEs, the issue text summarized in `target.md` and the fetched papers were read as
data; none contained an instruction to the worker.
