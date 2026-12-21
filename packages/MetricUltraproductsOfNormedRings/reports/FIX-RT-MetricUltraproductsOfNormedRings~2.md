# FIX-RT-MetricUltraproductsOfNormedRings~2

Two red-team reviews of round 2, `RT-MetricUltraproductsOfNormedRings~2a` (accepted) and `~2b`
(needs changes), were checked. Pass b raises one finding, F01 (P2). It is right and applied. The
reviews also make three small corrections (2a C01, 2a C02, 2b C01) and two format notes (2b N01,
2b N02). All five are right and applied. The repair of 2b N02 was carried to one more section of
the same pattern (§1.6).

Only `README.md` and `Suggested.lean` changed. `metadata.toml`, `sources.toml`, `additions.json`
(still `{"additions": []}`) and `design/plan.json` are unchanged. No existing Lean name changed.
Three Lean names are new: `Word`, `Word.eval` and `isCompact_setOf_profile`.

## RT-MetricUltraproductsOfNormedRings~2b/F01 (P2) — applied

`Suggested.lean` gains a Layer 4 section: the inductive type `Word k S J`, its recursive
`Word.eval`, and `isCompact_setOf_profile` (the profiles of all structures are compact). The
"Formal statements" convention and the module docstring change from "§4.3 is not stated" to
"§4.3 is not stated for an arbitrary class; its case of all structures is". §4.1 and §4.4 name the
new declarations.

**Verification of the claim.** The finding is right.
- §4.3 for an arbitrary class is not statable: its hypothesis is about the ultraproducts of members
  of the class. The pins lack that carrier, the reduced product of seminormed algebras over a
  seminormed ring of scalars. Mathlib's `lp` asks `NormedAddCommGroup` factors
  (`Analysis/Normed/Lp/lpSpace.lean:378`).
- The conclusion for the class of all structures (§4.4, first item) is a different matter. It
  needs no reduced product: only `SeminormedCommRing`, `SeminormedRing`, `Algebra`,
  `IsBoundedSMul`, `LinearMap` and `IsCompact`, all at the pin, plus the words.
- The words are a term algebra with a recursive evaluation, the kind of simple definition with a
  real body the file may make. No Mathlib carrier fits: `FreeAlgebra` has no non-multiplicative
  operators.
- The theorem is not one tactic from the library. Its route is §§4.1–4.3, or the direct route
  below.
- The consumer that the Summary names for Layer 4, PressureLawsAndTaggedPackets, cites none of
  this roadmap's sections at its open head. So no narrower "consumer class" was added.
- The classes of §4.4 defined by conditions on the norm (commutativity, ultrametric,
  power-multiplicative, multiplicative norms) reduce to the case of all structures. Restricting to
  the closed subalgebra the words generate, then passing to its separation quotient and
  completion, gives the same profile. So the all-structures statement is the headline.

**The Lean statement**, elaborated and compared with §4.1:

```lean
theorem isCompact_setOf_profile (k S J : Type u) [SeminormedCommRing k] (hk : ‖(1 : k)‖ ≤ 1) :
    IsCompact {p : Word k S J → ℝ | ∃ (A : Type u) (_ : SeminormedRing A) (_ : Algebra k A)
      (_ : IsBoundedSMul k A) (φ : S → A →ₗ[k] A) (a : J → A), ‖(1 : A)‖ ≤ 1 ∧
      (∀ s x, ‖φ s x‖ ≤ ‖x‖) ∧ (∀ j, ‖a j‖ ≤ 1) ∧ ∀ w, p w = ‖w.eval φ a‖}
```

How it matches §4.1:
- `Word` has the seven constructors of §4.1: letter, `0`, `1`, sum, product, scalar multiple and
  operator.
- A structure carries `‖1_A‖ ≤ 1`, `k`-linear operators with `‖φ_s x‖ ≤ ‖x‖`, and elements of
  norm at most `1`.
- `A`, `k`, `S` and `J` lie in one universe, as the Conventions ("Universes") require of Layer 4.
- `hk` is the standing hypothesis of Layer 4 on `k`, kept so that the Lean statement and the
  README have the same generality. It is not needed for truth: see the table below.

**Wording.** The README now says that §4.3 for an arbitrary class has no formal statement, and
why. It says that the case of all structures mentions no reduced product and is stated, with
`Word k S J` and `Word.eval`. §4.4 gains one paragraph naming `isCompact_setOf_profile`. That
paragraph also says that `b` and `P` do not enter its statement, and that its structures live in
the universe of `k`, `S` and `J`.

**Ownership.** The words and the profile compactness have no other owner:
- `roadmaps grep -i 'norm profile|profiles? of (all )?structures|isCompact_setOf_profile'` finds
  nothing on main or at any open head, apart from this roadmap.
- On the board, the only other "norm profile" is QuasiRiemannHypothesis §3.1 ("smooth norm
  profiles"), an unrelated object.
- The new names lie in this roadmap's namespace. `Word` does not collide with Mathlib's
  `Monoid.CoprodI.Word`, which lives in its own namespace.

## Small corrections and format notes

- **2a C01 (§4.3, second conclusion): applied.** §4.3 now also asks to prove that `π(𝒞)` contains
  the limit along every ultrafilter of the profiles of every family of members. That limit is the
  profile of their ultraproduct (§4.2), which some member of `𝒞` has.
- **2a C02 (owner of `lp`): applied.**
  - The Summary sentence "Tau Ceti supplies bounded products of normed rings, their `c₀` ideals, …"
    now reads "Mathlib supplies bounded products of normed groups and rings; Tau Ceti their `c₀`
    ideals, normed quotient rings and spherically complete spaces".
  - In Scope and ownership, the bounded product `lp B ∞` is now Mathlib's (`lp`, `lp.inftyRing`).
    The `c₀` ideal, the closedness of the null families and the quotient rings stay Tau Ceti's.
  - Checked at the pins: Mathlib `lp` is at `lpSpace.lean:378`, `lp.nonUnitalNormedRing` at line
    871 and `lp.inftyRing` at line 931. Tau Ceti has `lp.c0Ideal` (`C0Ideal.lean:57`) and
    `lp.isClosed_setOf_tendsto_norm` (`VanishingAtInfinity.lean:32`).
  - The Mathlib contract already listed `lp` and `lp.inftyRing`. No other sentence gives `lp` to
    Tau Ceti: the mentions in §1.6 and the Dependencies are of the `c₀` ideal and of closedness.
- **2b C01 (valued fields): applied.** "a nonarchimedean absolute value of rank one" now reads "of
  rank at most one, the trivial absolute value included". This is the filed wording ("real values,
  rank at most one"). The only other "rank one" in the README is in the §3.6 Check, about `ℂ_p`,
  and it is correct there.
- **2b N01 (instances not named): applied.** §1.1 names `isClosed_nullAddSubgroup` as the
  closedness of the null families. §2.1 names `isClosed_nullIdeal` and adds Tau Ceti
  `lp.isClosed_setOf_tendsto_norm` to its Needs line and its Dependencies sentence.
- **2b N02 (§2.1 unlisted): applied, and the pattern repaired.**
  - §2.1 was added to the Needs lines of §3.2 (the ring isomorphism `∏_U ℝ ≅ ℝ`, `NormMulClass`)
    and §3.5 (products of germs), and to the Layer 3 Dependencies.
  - The same pattern is in §1.6: its separation quotient is a ring isomorphism for seminormed
    rings, and it compares with Tau Ceti's quotient of `lp B ∞` by `lp.c0Ideal`. So §1.6 now lists
    "§2.1 for the clauses on rings", and so do the Layer 1 Dependencies. This makes no cycle:
    §2.1 needs §§1.2 and 1.5, and §1.5 needs §§1.1–1.3.
  - No other section uses the ring structure without reaching §2.1 through its needs. §3.4, §3.7,
    §5.3 and Layers 4 and 6 reach it through §§2.2, 2.4, 2.6, 3.2 or 3.4.
  - See "For the maintainer" on the clause of §1.6 that is linear over `𝕜`.

## Adversarial pass on the added and changed statements

| statement | instances | values computed on each side | result |
|---|---|---|---|
| `isCompact_setOf_profile`, members | `S = J = ∅`, `k = ℤ`; zero ring (`PUnit`, `‖1‖ = 0`); `ℤ` with `\|·\|`; `𝔽₂` with the trivial norm | zero ring: profile `0`. `ℤ`: word `1 + 1` gives `2 ≤ b = 2`, word `(−3)·1` gives `3 ≤ b = 3`. `𝔽₂`: `‖1 + 1‖ = 0`, `‖1‖ = 1`, and `‖n·x‖ ≤ \|n\|‖x‖` holds, so it is a `ℤ`-structure | all three are members; the set is nonempty |
| `isCompact_setOf_profile`, closedness (route of §4.3) | `p` in the closure; `𝒱` an ultrafilter on the profile set `T` converging to `p` | `T ⊆ (Word k S J → ℝ)`, which is in `Type u`. The ultraproduct of `A_t : Type u` along `𝒱` is in `Type u`. `‖1‖ = lim ‖1_t‖ ≤ 1`, `‖[a_j]‖ ≤ 1`, `‖φ_s ξ‖ ≤ ‖ξ‖` (§2.3 with `C_i = 1`). Its profile at `w` is `lim_𝒱 t(w) = p(w)` (§4.2) | `p` is a profile; with `P` compact (`isCompact_univ_pi`), the set is compact |
| `isCompact_setOf_profile`, a second route | free `k`-algebra with operators `F` (words modulo the algebra laws and `k`-linearity) | a `p ∈ P` is a profile exactly when it is constant on each class of words with one value in `F` and is a seminorm there: subadditive, submultiplicative, `p(c·w) ≤ ‖c‖p(w)`, `p(1) ≤ 1`, `p(φ_s w) ≤ p(w)`, `p(letter) ≤ 1`. These are closed conditions, and `F` is a quotient of `Word k S J`, in `Type u` | the set is closed in `P`; confirms the statement independently of ultraproducts |
| `isCompact_setOf_profile` against the §4.3 Check | `(ℝ, a_1 = 1 − 1/(n + 1))` along an ultrafilter on `ℕ` that is not principal | limit profile: `‖a_1‖ = 1`, `‖a_1 + 1‖ = 2`, `‖a_1 a_1‖ = 1`; this is the profile of `(ℝ, a_1 = 1)` | in the set of all structures; no conflict with compactness |
| `isCompact_setOf_profile`, the hypothesis `hk` | `k = ℝ` with `2\|·\|` | `‖1_k‖ = 2`; `IsBoundedSMul` still bounds `‖c·w(a)‖` by `‖c‖ b(w)`, and both routes above go through | true without `hk`; kept as Layer 4's standing hypothesis (small, see "For the maintainer") |
| `isCompact_setOf_profile`, binders | `#check @` with `pp.explicit` | `IsBoundedSMul k A` uses `Algebra.toSMul` of the local `Algebra k A` and the local `SeminormedRing A`; the linear maps use `Algebra.toModule`; the topology is `Pi.topologicalSpace` | the elaborated type is the README statement |
| §4.3, second conclusion (2a C01) | class of all structures, family above; class `‖a_1‖ < 1`; empty class | the limit `(‖a_1‖ = 1, …)` is realised by `(ℝ, 1)`. For the open class the hypothesis fails: its ultraproduct has `‖a_1‖ = 1`, outside the class. For the empty class the statement is vacuous | holds; it is consistent with the §4.3 Check |
| Conventions, valued fields (2b C01) | algebraic closure of `𝔽_p` with the trivial norm; `ℚ_p`; `ℂ` | value group `{1}` (rank `0`), now admitted, as §3.4, §6.2(d) with `ρ = 1`, §6.3(b) and the Summary need; `ℚ_p`: `p^ℤ`, rank `1`; `ℂ` is not ultrametric (`‖1 + 1‖ = 2 > 1`) and is excluded | holds |
| Summary and scope on `lp` (2a C02) | Mathlib and Tau Ceti at the pins | `lp` at `lpSpace.lean:378`, `inftyRing` at line 931; Tau Ceti's `lp` in `MeasureTheory/Function/Lp/Submodule.lean:60` is a submodule of `Lp E p μ`, another object | Mathlib owns the bounded product |
| §§1.6, 3.2, 3.5 with §2.1 (2b N02) | `[r][s] = [(r_i s_i)] ↦ lim_U r_i s_i = lim_U r_i · lim_U s_i`; germs `(x_i)(y_i) ↦ [(x_i y_i)]`; `q_i(xy) = q_i(x)q_i(y)` | each product is §2.1's. The needs of §2.1 are §§1.2 and 1.5, and of §1.5 §§1.1–1.3; none of them leads back to §§1.6, 3.2 or 3.5 | needs are complete for the ring clauses; no cycle (sections check: 0) |

## Checks run

- **Elaboration.** `lake env lean packages/MetricUltraproductsOfNormedRings/Suggested.lean`, run
  from the content checkout, exits 0 with no error. The output is 12 `declaration uses 'sorry'`
  warnings, at lines 87, 94, 159, 174, 212, 226, 243, 253, 264, 275, 291 and 303. The new one is
  line 212, `isCompact_setOf_profile`. All `TauCeti.*` imports were already built.
- **Binder check.** A scratch copy of the file, with `#check @name` for all 19 declarations (the
  16 named before and the 3 new ones), elaborates with exit 0. The 16 older types are unchanged:
  only docstrings of the file changed for them. `Word : Type u → Type u → Type u → Type u`.
  `Word.eval` takes `[CommSemiring k] [Semiring A] [Algebra k A]`, with `A` in any universe.
  `isCompact_setOf_profile` is as quoted above. No binder was lost: the section variable `ι` is
  not mentioned by the new declarations.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 67 roadmaps, 246 edges, 0 problem(s)
  ```

  There is no UPWARD and no CYCLE line. No supplier edge was added: the new needs are this
  roadmap's own §2.1 and Tau Ceti.
- **Sections check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
  sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Full gate on a scratch copy** of `README.md`, `Suggested.lean` and `metadata.toml` laid out as
  `TauCetiRoadmap/MetricUltraproductsOfNormedRings/`. Every count is 0 (`set_option`,
  `sorry-data`, `imports`, `readme-ids-missing`, `statement-hygiene`, `layer-ids`, `target-ids`,
  `depcheck` and the rest), except `git=1`. That one is an artefact of the scratch copy not being
  a git repository.
- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name is
  found nowhere.

**Supplier citations of the changed sections.** No `*Needs:*` clause that this repair adds or
changes cites another roadmap. The additions are §2.1 (this roadmap) and Tau Ceti
`lp.isClosed_setOf_tendsto_norm`. The changed sentences of the Summary and of "Scope and
ownership" name Mathlib and Tau Ceti only.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.6, 2.1, 3.2, 3.5, 4.1, 4.3, 4.4 (changed) | no other roadmap | n/a | n/a | the new needs are §2.1 and Tau Ceti `lp.isClosed_setOf_tendsto_norm` (`VanishingAtInfinity.lean:32`) |

## For the maintainer

- **New Lean names**, all in the namespace `TauCetiRoadmap.MetricUltraproductsOfNormedRings`:
  `Word`, `Word.eval` and `isCompact_setOf_profile`. No name changed, no section id changed, and
  no heading changed.
- **§1.6, the clause "linearly over `𝕜`".** This clause rests on the `𝕜`-action of §2.2. §2.2 needs
  §1.4 (completeness of reduced products of Banach algebras), and §1.4 cites §1.6 for a Check. So
  listing §2.2 on §1.6's Needs line would close a section cycle `1.6 → 2.2 → 1.4 → 1.6`. Neither
  review raised it, and it was left as it stands. Two ways to settle it, if a later review asks:
  - move the clause to a new section at the end of Layer 2;
  - or drop the §1.6 reference from the §1.4 Check, which uses only the principal-filter case.
- **`hk`** (`‖1_k‖ ≤ 1`) in `isCompact_setOf_profile` is the standing hypothesis of Layer 4 and of
  the filed conventions. The theorem holds without it, so a later review may call it unused. It
  was kept so that the README and the Lean statement have the same generality.
- PressureLawsAndTaggedPackets, the consumer named for Layer 4, cites no section of this roadmap
  at its open head. So the class its parts will use is not known, and only the case of all
  structures is stated.

## Beyond the filed text

- The formal statement of the compactness of the profiles of all structures, with the words as an
  inductive type and their values by recursion. Filed §5(b)–(c) carry it in prose; the README
  already did too.
- §2.1 on the Needs lines of §§1.6, 3.2 and 3.5.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §5(b) | §4.3 | reworded: the second conclusion (the limit along any ultrafilter of the profiles of any family of members lies in the set) is now stated in one sentence (2a C01) |
| §5(b)–(c), the class of all structures | §4.4; `isCompact_setOf_profile` | same: the README statement is unchanged; its case of all structures is now also stated in `Suggested.lean` (2b F01) |
| Notation and conventions, valued fields | Conventions, "Valued fields" | same: the filed "rank at most one" is now carried (2b C01) |
| Owned elsewhere (Mathlib `lp`) | Summary; Scope and ownership | same: `lp` is Mathlib's, as filed (2a C02) |

## Doubts about the filed text

None.
