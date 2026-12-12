# FIX-RT-StefanichRings~1: repair of red-team round 1 (passes a and b)

Files changed: `packages/StefanichRings/README.md`,
`packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md`,
`packages/StefanichRings/sources.toml`. `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json`
are unchanged. Pass b's tables call its findings R01, R02; they are F01, F02 below.

## RT-StefanichRings~1b/F01 (P2) — applied

§0.5 "The comparison maps are equivalences" → "For κ uncountable, the comparison maps…", "For n-suave B" → "For κ
uncountable and n-suave B". §2.1 "for an n-affine Y" → "for κ uncountable and an n-affine Y". §4.1 gains
"*Every regular κ.*". Same pattern repaired in §5.1's bullet (§2.2) and §4.2's third Check (§§3.4, 4.7).

## RT-StefanichRings~1b/F02 (P2) — applied

Addition, first unit: "`Cᵒᵖ` carries a symmetric monoidal structure, unique up to contractible choice, whose tensor
product…" → "the symmetric monoidal structure of C determines one on `Cᵒᵖ`, the opposite structure, well defined up
to contractible choice, whose tensor product…" (HA Remark 2.4.2.7's sense). The README's contract makes no
uniqueness claim; grep finds no other occurrence.

## RT-StefanichRings~1a/C01 (small correction) — applied

§1.4, fourth Check: `B(ℤ/2)`, which is not ℵ₀-small, → `L = S¹`, a finite anima. The colimit is `Fun(S¹, Ani)`
and the limit in `Pr^L_{ℵ₀}` is `Ind(Fun(S¹, Ani^ω))`. The free ℤ-anima ℤ is compact and receives no map from a
nonempty local system of compact anima. A scan of the other Checks found no further witnesses outside their
hypotheses.

## RT-StefanichRings~1a/C02 (small correction) — applied

§0.2: structure map "(§1.1)" → PresentableNCategories §5.1 (`CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`). §0.3: initial ring
"(§1.1)" → PresentableNCategories §5.3 (Checks). Both Needs lines and Layer 0's Dependencies drop §1.1. Same pattern:
§1.6's second bullet uses the definitions of §§2.1–4.4. That dependency is now stated in the bullet, its Needs
line and Layer 1's Dependencies.

## RT-StefanichRings~1a/C03, RT-StefanichRings~1b/C02 (small correction) — applied

"(HA Remark 5.2.2.19, p. 828)" for commutative coalgebras → "the commutative analogue of the associative coalgebras
`Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19, p. 828" in the addition's first unit and the README's contract for
EnhancedDerivedSheaves §E5:abstract.6. In `sources.toml`, HA cited_for now separates Remark 2.4.2.7 (opposite
structure) from 5.2.2.19 (associative case).

## RT-StefanichRings~1a/C04, RT-StefanichRings~1b/C01 (small correction) — not actionable in this package: which of two pull requests merges second is decided outside it

The open revision of EnhancedDerivedSheaves adds `### E5:abstract.6 Bar and cobar resolutions of an adjunction` (read
at its head). On main the layer ends at `E5:abstract.5`, so this package's id is the next free one. Whichever
merges second renumbers its addition and citations; the worker does so at the port.

## RT-StefanichRings~1b/C03 (small correction) — applied

Addition, third unit: "equivalences when X or Y is dualizable" → "…is dualizable, that is, has a dual with
evaluation and coevaluation maps satisfying the triangle identities in the homotopy category of C". Checked:
`E5:abstract` on main defines no dualizable objects. The first occurrence is §E5:presentability.4, for presentable
stable categories only.

## RT-StefanichRings~1a/N03, RT-StefanichRings~1b/C04 (small correction) — applied

Addition, first Checks: "would give commutative monoids, which are not all anima" → "For commutative algebras of
`Spaces`, the commutative monoids in anima, the forgetful functor to `Spaces` is not an equivalence: the empty anima
carries no commutative monoid structure, and a two-point set carries several."

## RT-StefanichRings~1b/C05 (small correction) — applied

§2.1: "(Gest §7.4, p. 65)" → "(Gest §7.4, p. 65, for the notation; the term is that of the proof of Proposition
8.1, p. 67, and of Corollary 8.14, p. 74)". Gest line 2473–2476 gives the notation only for n-affine Y; Gest line 2571
and Gest line 2843 use "n-affine truncation". `sources.toml` Gest cited_for gains this entry.

## RT-StefanichRings~1a/N01, RT-StefanichRings~1b/N03 (format note) — applied differently

The forward pointers are marked ", below" in the Checks themselves: §§0.1, 1.1, 1.6, 3.1, 4.2, 4.3 (two), plus
§0.5's and §4.3's statement pointers. §2.1's Checks 3–4 now cite PresentableNCategories §5.3 instead of §2.2 (i).
Needs lines stay unchanged. A later section listed there would read as a layer cycle, and the statements do not
need these sections.

## RT-StefanichRings~1a/N02 (format note) — disputed

At the pin, `Mathlib/CategoryTheory/Bicategory/Opposites.lean` opens `namespace Bicategory.Opposite` with no
enclosing `CategoryTheory` namespace (lines 40–42, 137, 154). Elaborated: `#check @Bicategory.Opposite.bicategory`
succeeds. `#check @CategoryTheory.Bicategory.Opposite.bicategory` fails with "Unknown constant". The README's name is
correct.

## RT-StefanichRings~1a/N04, RT-StefanichRings~1b/N02 (format note) — applied

Layer 4 Examples: "Gest §§8.1–8.2, 8.6" → "§§8.1–8.3, 8.6" (Gest §8.3, p. 66: over `Gest(D(k))` finite sets are
0-affine, 0-proper, 0-étale; Gest line 2535–2536). Layer 0 Dependencies gain "PresentableNCategories … 5.5 (Checks, for
the Check of §0.4)".

## RT-StefanichRings~1b/N01 (format note) — applied

Conventions, Statement level: "states definitions and the notes' numbered results with their locators" → "states
definitions and theorems, each with its locator".

## RT-StefanichRings~1b/N04 (format note) — disputed

No change. The note calls the import harmless and leaves the choice open. `Mathlib.SetTheory.Cardinal.Regular`
declares `Cardinal.IsRegular`, which the module docstring names for κ. The file elaborates with it (exit 0).

## Checks run

- Elaboration, from the content checkout: `lake env lean packages/StefanichRings/Suggested.lean` → exit 0, no
  output, 1.0 s. The file declares nothing, so the elaborated-signature comparison has no rows. A scratch file
  checked the README's library names: `Bicategory.Opposite.bicategory`, `CategoryTheory.Pseudofunctor.mapAdjunction`,
  `CategoryTheory.Bicategory.Adjunction` and `SSet.opFunctor` all elaborate. `CategoryTheory.Bicategory.Opposite.bicategory`
  does not exist.
- Dependency check (command of the brief), output:

      depcheck: 37 roadmaps, 166 edges, 0 problem(s)

  No UPWARD or CYCLE line. The counts equal those both reviews quote for the unedited package.
- Scratch gate (README, Suggested.lean, metadata.toml in a scratch repository, base = unedited README):
  `gate StefanichRings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0
  private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0
  readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0
  metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- `roadmaps resolve packages/StefanichRings/README.md`: no cross-roadmap citation and no Lean name found nowhere.
  Lean names outside TauCetiRoadmap were checked by hand at the pin (above).

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 | PresentableNCategories §5.1 | yes (open head) | yes | first bullet: `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`, giving the structure map `nPr → A_{n+1}` |
| §0.3 | PresentableNCategories §5.3 (Checks) | yes | yes | "the image of the initial object ∗ of `CAlg(Ani)` is `(∗, Ani, 1Pr, 2Pr, …)`"; the insertion is a left adjoint (§5.3 body) |
| §2.1 (Checks 3–4) | PresentableNCategories §5.3 | yes | yes | insertion `A_n ↦ (…, A_n, Mod_{A_n}(nPr), …)`, fully faithful, every regular κ; at n = 0 first term `Mod_M(Ani)` |
| Layer 0 Dependencies | PresentableNCategories §5.5 (Checks) | yes | yes | `k[x_i : i ∈ I]`, `|I| ≥ ℵ₁`: underlying space not ℵ₁-compact in `D(k)` |
| addition E5:abstract.6 | HA Remark 5.2.2.19 | yes (HA line 31404–31413) | yes, as now cited | associative `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ`; the commutative case is cited as its analogue |
| addition E5:abstract.6 | HA Remark 2.4.2.7 | yes (HA line 11127–11142) | yes | "determines a symmetric monoidal structure on `Cᵒᵖ` … unique up to contractible ambiguity" |

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.5 comparison, n-affine B | κ = ℵ₀; A = Gest(D(R)), B = Gest(D(S)), C = Gest(D(T)), κ uncountable | at m = n the map is `g^*_n G L R → G_C L_C g^*_n R` (`g^* L_A ≅ L_C g^*_n` by uniqueness of adjoints); iso needs the units η, i.e. full faithfulness, proved via `Mod_R(A_n) → A_n` preserving κ-compacts, false at ℵ₀ (`k[x] ↦ ⊕_ℕ k`); uncountable: `S ⊗_R T → S ⊗^L_R T` iso | restricted to κ uncountable | F01 |
| §2.1 second bullet | adjunction L ⊣ G not fully faithful (free group ⊣ forgetful, S = ∗) | counit `LGL(R) → L(R)` split by `L(η_R)`; for groups `F(UF(∗)) = F(ℤ)`, free on countably many generators, ≠ `F(∗) = ℤ` | identity needs η iso: κ uncountable | F01 |
| §2.1 first clause (kept every κ) | n, n + 1 | `G_{n+1} = T ∘ G_{n+2}` (§0.3), so `L_{n+1} ≅ L_{n+2} ∘ T^L` | holds every κ | none |
| §4.1 at κ = ℵ₀ | M = `1Pr`, X = Ani, Y = Ani × Ani | PresentableNCategories Conventions: statements hold for every regular κ incl. ℵ₀; fold ⊣ Δ (both ℵ₀-good: Δ(∗) = (∗, ∗) compact); `Map(L(∗), (∗, ∗)) = ∗` vs `∗ ⊔ ∗` | label "Every regular κ" true | F01 |
| §5.1 bullet | κ uncountable; B = Gest(D(S)) over Gest(D(R)) | `B_2 = Mod_{D(S)}(1Pr) = Mod_{(B/A)_1}(A_2)` | uses §2.2 (i), uncountable | label added |
| §4.2 third Check | κ uncountable, `k → k × k` | `k × k` 2-dimensional, κ-compact; `(B/A)^!_0 = k ⊕ k`, dual `k × k`; 0-proper by §3.4 (i), 1-étale by §4.7 (i) | consistent | label added |
| §1.4 Check 4 (new) | κ = ℵ₀, L = S¹, M = ∗, N = `1Pr` | S¹ finite (one 0-cell, one 1-cell); colim = `Fun(S¹, Ani)`, lim = `Ind(Fun(S¹, Ani^ω))`; ℤ-torsor compact (`Map(ℤ, Y) = Y(pt)`); equivariant `π_0 X → ℤ` with σ of order m: `f(x) = f(σ^m x) = f(x) + m`, impossible for X ≠ ∅; π_0 of a compact anima finite | comparison not essentially surjective, `φ_* ≠ φ_!` | C01 |
| §1.4 Check 3 (kept) | κ uncountable, L = B(ℤ/2) | homotopy groups countable, so ℵ₁-small; colim = lim = `Fun(B(ℤ/2), Ani)` | in hypothesis | none |
| §0.2 structure map | A = Gest(D(k)), n = 0 | `Ani → D(k)`, `S ↦ k[S]`, right adjoint `Ω^∞`; `(B/A)_0 = k[x] ↦ (k[x], ·) = B_0` | agrees with Conventions' witness | C02 |
| §0.3 initial ring | n = 1, 2 | insertion left adjoint preserves initial objects: `∗ ↦ (∗, Ani, 1Pr, …)`; `A_1 = 0Pr = Ani`, `A_2 = 1Pr` | `A_n = (n−1)Pr` | C02 |
| §1.6 second bullet | dependencies of the five definitions | §2.1 uses §0.3; §3.1, §4.2 use §0.2; §3.3 uses §§0.5, 3.1; §4.4 uses §§3.3, 4.2; none uses §1.6; §§3.5, 5.4 use §1.6 | no section cycle | dependency stated |
| §2.1 Checks 3–4 via PresentableNCategories §5.3 | over 𝟙: M = ∗; Sp; ∅ | insertion `M ↦ (M, Mod_M(Ani), …)`; `Mod_∗(Ani) = Ani`, ∅ ≠ ∗; Sp: initial = terminal; `(∅/𝟙)_0 = ∗` so 0-affine ∅ would be `ins(∗) = 𝟙 ≠ ∅` | true every κ | N01 |
| addition unit 1 (F02) | ℤ/2-graded ℚ-vector spaces, Koszul vs plain symmetry | symmetry on `Π ⊗ Π` (Π the odd line): −1 vs +1, same tensor on objects; new wording gives each its own opposite; unit of `Cᵒᵖ` = unit of C; `R² ≃ id` | no uniqueness claimed | F02 |
| addition unit 1 Check (C04/N03) | ∅; two-point set | ∅ has no unit map `∗ → ∅`; on {a, b}: ℤ/2 with unit a or b, `({0,1}, ·)` with unit a or b | forgetful `CAlg(Spaces) → Spaces` not an equivalence | wording |
| addition unit 3 (C03) | X = k², Y = ⊕_ℕ k; X = Y = ⊕_ℕ k in `D∞(k)` | dualizable: `(k²)^* ⊗ ∏_ℕ k = ∏_{2×ℕ} k = [k² ⊗ ⊕_ℕ k, k]` iso; neither dualizable: image = finite-rank matrices | equivalence exactly as stated | definition added |
| HA 5.2.2.19 (C03/C02) | cartesian `Spaces` | `CAlg(Spacesᵒᵖ)ᵒᵖ ≃ Spaces` (cocartesian opposite); remark's `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ` is associative | analogue, as now cited | wording |
| Layer 4 Examples (N04) | `Gest(D(k × k))` over `Gest(D(k))` | `k × k = ∏_I k`, I two points: Gest §8.3 finite sets, 0-affine, 0-proper, 0-étale | locator §8.3 | added |

## For the maintainer

- No name that another roadmap cites changed. The addition keeps its id `E5:abstract.6`, title and *Provide* names.
  The open revision of EnhancedDerivedSheaves also adds an `E5:abstract.6` (bar and cobar resolutions), so the
  second of the two to merge renumbers.
- §1.6's second bullet uses the definitions of the five classes, which come in Layers 2–4. No section cycle
  arises (the definitions use only Layer 0 and one another), but Layer 1's Dependencies now say so.
- Ownership: no new construction was added. The addition's text changed only in wording. Ownership was checked
  against main, the open heads of PresentableNCategories and EnhancedDerivedSheaves among the 39 sibling checkouts,
  and the overlap report. No second owner of the opposite symmetric monoidal structure was found.
- No `needs-references.toml` was written: every locator used is in the cached Gest and HA texts.
