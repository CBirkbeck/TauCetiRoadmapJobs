# FIX-RT-StefanichRings~2: repair of red-team round 2 (passes a and b)

Files changed: `packages/StefanichRings/README.md`,
`packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md` and `packages/StefanichRings/sources.toml`
(Gest locator list: "Sections 8.1-8.5" → "8.1-8.6", since §8.6 is cited). `Suggested.lean`, `metadata.toml`,
`additions.json` and `design/plan.json` are unchanged.

## RT-StefanichRings~2b/F01 (P2) — applied

§1.4 route: "through the pseudofunctors it induces … (PresentableNCategories §7.2; …)" → a pseudofunctor
`h₂^κ(Fun(M, 1Pr)) → h₂^κ(Fun(M, N))` built as §7.2 builds it, from the §3.5 (first bullet) maps of internal Homs.
These are morphisms of `1Pr`, so κ-good. Witness kept: `x = Fun(I, Ani)`, `|I| ≥ κ`. *Needs:* gains §3.5. The §3.5
contract now names the induced maps.

## RT-StefanichRings~2a/C01 (small correction) — applied

§4.2, second Check: "(Gest §8.6, p. 67)" now follows `G_a = Gest(D(k[x]))`, and "as RationalAnalyticPrismatization
§0.4 (Checks) also finds" covers "not 0-suave". Layer 4 Examples: "1-étale (Gest §8.6, p. 67) and not 0-suave (§4.2,
Checks)"; the final locator is now "Gest §§8.1–8.3, p. 66". Gest line 2590–2593 gives only "0-affine, 0-proper,
1-étale".

## RT-StefanichRings~2a/C02 (small correction) — applied

Layer 5 Examples: "`B^{n+1}(ℤ/2)` is 0-proper and not n-affine" → "… not n-affine over `Gest(D(ℚ))`". Witness checked
for char k = 2: `Fun(B(ℤ/2), D(k)) = D(k[ε]/ε²)`. Invariants are `RHom(k, −)`, and k is not perfect, so they fail to
preserve sums. Hence `B(ℤ/2)` is not 0-prim. No other example omits its base: Layer 1 Examples and §5.5 Checks name
`D(ℚ)`.

## RT-StefanichRings~2b/C01 (small correction) — applied

I took the review's second repair and dropped the norm. In §5.5, `e = |G|⁻¹ Σ g` cuts out the trivial summand R of
`R[G]`, so invariants are a natural retract of the underlying object. Restriction along the finite free `R → R[G]`
preserves colimits and κ-compacts and is `D(R)`-linear, and so is its retract. No new supplier edge.

## RT-StefanichRings~2a/N01, RT-StefanichRings~2b/C02 (small correction) — not actionable in this package: which of two open changes merges second is decided outside it

At the open revision's head, EnhancedDerivedSheaves `### E5:abstract.6` is "Bar and cobar resolutions of an
adjunction". On main the layer ends at `E5:abstract.5`, so this package's id is the next free one. Whichever change
merges second renumbers its addition and its citations; the worker does this at the port. Pass b marks this settled
and does not re-raise it.

## RT-StefanichRings~2a/N02 (format note) — applied

Addition, second unit: "So L comes with natural maps …" → "So `L : D → C` is an oplax symmetric monoidal functor: it
comes with natural maps … of the adjunction. Moreover L carries …". In the README contract for §E5:abstract.6, "so that
L is oplax symmetric monoidal" is added. This matches HabiroCohomologyFoundations' direction `F(1) → 1`.

## RT-StefanichRings~2a/N03 (format note) — applied

Scope table: "kept variant: every regular κ" → "stated here for every regular κ; agrees for uncountable κ" (six
rows); "kept for every regular κ" → "stated here …" (four rows). The ownership paragraph now says
"stated here for every regular κ and agreeing with those sections for uncountable κ"; "keep … as variants" →
"state … again".

## RT-StefanichRings~2b/N01 (format note) — applied

§5.5 *Needs:* "§§1.3, 2.1–2.2, 5.2–5.4" → "§§1.3, 2.1–2.2, 3.1, 3.3, 5.2–5.4". Layer 5's Dependencies ("Layers 0–4")
already cover them. I ran a script over every `### k.n` section, comparing its own § references with its *Needs:*
line. The remaining hits are Gest locators (§§0.1, 1.4) or forward pointers marked "below" (§§0.3, 0.5, 3.6, 4.3),
which are not inputs.

## RT-StefanichRings~2b/N02 (format note) — applied

§0.4, second Check: "For `|I| ≥ κ`, …" → "For κ uncountable and `|I| ≥ κ`, …". The reason it gives (κ-presented iff
the underlying object is κ-compact) is §0.4's statement for uncountable κ. At κ = ℵ₀, `k[x]` is a compact algebra
whose underlying space `⊕_ℕ k` is not compact. The first Check already carries the label.

## Checks run

- Elaboration, from the content checkout: `lake env lean packages/StefanichRings/Suggested.lean` gave exit 0, no
  output, 1.1 s. The file is unchanged and declares nothing, so the `#check @name` comparison has no rows. Every
  backticked library name I added or moved (`CategoryTheory.Pseudofunctor.mapAdjunction`) was already in the README
  and checked at the pin in round 1.
- Dependency check (command of the brief), output:

      depcheck: 37 roadmaps, 166 edges, 0 problem(s)

  No UPWARD or CYCLE line. The counts are unchanged: §3.5 of PresentableNCategories and §0.4 of
  RationalAnalyticPrismatization are sections of suppliers the README already names.
- Scratch gate (README, Suggested.lean, metadata.toml in a scratch repository, base = the unedited files), run after the
  last edit: `gate StefanichRings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0
  private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0
  dirty=0 outside-folder=0 source-material=0 OK`.
- `roadmaps resolve packages/StefanichRings/README.md`: no cross-roadmap citation and no Lean name found nowhere.
- No gap token, "must provide" or HTML comment in the README or the addition (grep).

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 (route, *Needs:*) | PresentableNCategories §3.5, first bullet | yes (open head) | yes | "A morphism `Φ : D → D′` of `Mod_C(PrL)` (C-linear and colimit-preserving, not necessarily κ-good) induces maps `Hom_D(X, Y) → Hom_{D′}(ΦX, ΦY)` compatible with composition and units"; with C = `1Pr` these are morphisms of `1Pr` |
| §1.4 (route) | PresentableNCategories §7.2 | yes | yes, as now cited | the construction from §3.5's maps, for morphisms of `nPr`; cited as the model, not applied |
| §1.4 (route) | PresentableNCategories §1.5, Examples | yes | yes | `Fun(I, Ani)` κ-compact in `Pr^L_κ` exactly when `|I| < κ` |
| §1.4 (route) | PresentableNCategories §2.2, Checks | yes | yes | the unit `Ani` is κ-compact in `Pr^L_κ`, so `c ↦ c ⊗ x` sends a κ-compact object to x |
| §4.2, second Check | RationalAnalyticPrismatization §0.4 (Checks) | yes (main) | yes | "the affine line Gest(D(k[x])) is 0-proper and therefore 1-étale …, but it is not 0-suave" |
| Exact supplier contracts | PresentableNCategories §3.5 | yes | yes | the contract now names the induced maps the §1.4 route uses |

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.4 route: `c ↦ c ⊗ x` not κ-good | N = `1Pr`, M = ∗, x = `Fun(I, Ani)`, `|I| ≥ κ`; x = Ani | unit Ani (κ-compact) ↦ `Fun(I, Ani)`, not κ-compact (§1.5 Examples); for x = Ani the functor is the identity, κ-good | §7.2 does not apply in general | F01 |
| §1.4 route: maps of Homs κ-good | D = `Fun(M, 1Pr)`, D′ = `Fun(M, N)`, C = `1Pr` | `Hom_D(X, Y) ∈ 1Pr`; the map is adjoint to `Hom_D(X, Y) ⊗ ΦX ≅ Φ(Hom_D(X, Y) ⊗ X) → ΦY`, a morphism of `1Pr`, i.e. κ-good; n = 2, so `h₂^κ` is locally full and the 2-cells impose nothing | κ-compact 1-cells ↦ κ-compact 1-cells | F01 |
| §1.4 route on the witness | x = `Fun(I, Ani)`, L two points | fold `x × x → x` = image of the fold of Ani; left adjoint to the diagonal, both κ-good (`(∗)_{i}` on a κ-small support ↦ the same) | adjunction transported | none |
| §5.5 retract | G = ℤ/2, R = ℚ; R = 𝔽₃; G = 0; X = `⊕_ℕ R[G]` | `e = (1 + g)/2`, `e·ℚ[ℤ/2] = ℚ(1 + g) = ℚ^{hℤ/2}`; in 𝔽₃, `e = 2(1 + g)`; G = 0: e = 1, identity; `e(⊕ R[G]) = ⊕ eR[G]` | invariants a natural retract of the underlying object | C01 (b) |
| §5.5 retract excluded case | G = ℤ/2, R = 𝔽₂ | `1 + g` is nilpotent (`(1 + g)² = 0`), so no idempotent; `RHom_{𝔽₂[ε]/ε²}(𝔽₂, −)` misses sums | hypothesis `|G|` invertible needed | none |
| Layer 5 Examples, base | k of char 2, `B(ℤ/2)`; k = ℚ | `k[ℤ/2] = k[ε]/ε²`, k not perfect, invariants fail on `⊕_ℕ`; over ℚ invariants exact | the base `D(ℚ)` is needed | C02 (a) |
| §0.4 Check 2 at ℵ₀ | κ = ℵ₀, I = ℕ; κ = ℵ₁, `|I| = ℵ₁` | ℵ₀: `k[x]` compact as an algebra, `⊕_ℕ k` not compact as a module, so the stated reason fails; ℵ₁: dimension ℵ₁, not ℵ₁-compact (PresentableNCategories §5.5) | label needed | N02 (b) |
| §4.2 Check 2, locator | Gest §8.6 | Gest line 2590–2593: "0-affine and hence 0-proper and 1-étale", no suaveness claim; failure computed: `(x^i)_i ∉ (∏_ℕ k) ⊗ k[x]` | locator moved to the object | C01 (a) |
| addition, L oplax | diagonal `D∞(k) → D∞(k)²`, L = ⊕ | `L((a,b) ⊗ (c,d)) = (a⊗c) ⊕ (b⊗d) → (a ⊕ b) ⊗ (c ⊕ d)`, the inclusion of diagonal terms; `L(1) = k ⊕ k → k` the fold; not invertible, so oplax, not strong | wording true | N02 (a) |
| Scope wording | §3.2 (ii) row | `CAlg(A_{m+1})` here against `CAlg(A_m)` printed: "agrees" would be false for this item, so the paragraph says "agreeing … for uncountable κ" only of the definitions and laws | no false agreement claim | N03 (a) |

## For the maintainer

- No name that another roadmap cites changed. The addition keeps its id `E5:abstract.6`, its title and its *Provide*
  names. Its second unit gains one sentence ("an oplax symmetric monoidal functor").
- Ownership: no new construction was added. The norm map of §5.5 is no longer used, so ChromaticHomotopyTheory §4.2
  stays "compared, not consumed". Ownership was checked against main, the open heads of PresentableNCategories and
  EnhancedDerivedSheaves among the 39 sibling checkouts, and the overlap report.
- Pass a's "Questions for the author" are not findings, and nothing was changed for them. (1) §3.5's hypothesis "f is
  (n + 1)-affine" does follow from g being (n + 1)-affine with `f ∘ g = id` (§2.2 (iii)). It is kept, as in Gest
  Lemma 6.15. (2) §6.1 does not use the stability of V; §6.2 needs it, through AnalyticStacks §7.3.
- No `needs-references.toml` was written: every locator used is in the cached Gest text.
