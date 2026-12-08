# FIX-RT-WeakFactorizationOfBirationalMaps~1

This round answers red-team round 1 of the package `packages/WeakFactorizationOfBirationalMaps`. Both passes
(RT-WeakFactorizationOfBirationalMaps~1a and ~1b) gave the verdict "accepted" and raised no finding (P1 or P2). Pass a
made six small corrections and three format notes. Pass b made two small corrections and three format notes. One note
appears in both passes (1a/N03 = 1b/N01).

I checked every item against the sources, the sibling roadmaps (on main and at the open heads) and the pins. Twelve
are right and are applied. One (1b/N02) is wrong and is disputed: the cited lemma states both directions. `Suggested.lean`
needed no change. I edited only the README and the `needs` sentences of the plan's `gaps` list.

## RT-WeakFactorizationOfBirationalMaps~1a/C01 (small correction) — applied

0.2: "U-admissible blow-ups are those of SchemeAndStackFoundations §4.12" → defined in place (coherent ideal, zero
locus disjoint from U), "the notion of AdicCoefficientsAndComparisonsPartII §0.6". Needs of 0.2, Layer 0 Dependencies,
Scope ("§0.6 U-admissible blow-ups"; §4.12 owns only domination) and the contracts (new AdicCoefficientsAndComparisonsPartII
§0.6 line; §4.12 keeps only `modification_domination`) changed to match.

Evidence. SchemeAndStackFoundations §4.12 on main uses "a `U`-admissible blow-up `S' → S` (StableReduction Layer 4)" and
states `modification_domination` with it, but defines nothing. StableReduction's README never uses the word
"admissible". AdicCoefficientsAndComparisonsPartII §0.6 (main) defines it for quasi-compact U and ideals of finite type.
On a Noetherian X those are every open and every coherent ideal, as the new sentence says.

## RT-WeakFactorizationOfBirationalMaps~1a/C02 (small correction) — applied

0.3, first Check: the parenthesis "(ResolutionOfSingularitiesCharacteristicZero §1.5, Checks)" → the reason computed for
`D = V(xy)` (the parameters of the two branches are unit multiples of x and y, and neither cuts out `V(y − x²)`), plus
the boundary `V(y)` case (`y − x²` and y have the same class in `m/m²`), attributed to the §1.5 Check.

Evidence. The ResolutionOfSingularitiesCharacteristicZero §1.5 Check on main reads "`C={y=x²}` and `H={y=0}`": its
boundary is the single line `V(y)`.

## RT-WeakFactorizationOfBirationalMaps~1a/C03 (small correction) — applied

7.3: "weak factorizations (0.4) of the toroidal blowing up" → "chains as in the second notion of 0.4, read without the
quasi-excellence of X₂, with `D₂ = X₂ ∖ U_{X₂}` the toroidal boundary and the toroidal (normalized) blow-ups along
toroidal ideals `J_i`, `J₀ = J`, `J_l = O_{X₂}`", and 8.3 and 8.4 obtain ordinary ideals from 0.2.

Check. The boundary of a regular toroidal scheme is strict normal crossings (ToroidalEmbeddings §6.1, as 7.3's route
already says). A toroidal ideal is the unit ideal on `U_{X₂}`, so the open of 0.4 is `U_{X₂}`. Toroidal schemes are
Noetherian (ToroidalEmbeddings §2.2), so only quasi-excellence has to be dropped.

## RT-WeakFactorizationOfBirationalMaps~1a/C04 (small correction) — applied

6.3: "is the deformation to the normal cone … of SchemeAndStackFoundations §5.5" → "…; for X₂ locally of finite type
over a field it is the construction of §5.5, … a comparison that no route here uses". §5.5 leaves the Needs of 6.3 and
Layer 6 Dependencies. Scope and the contract mark it as a comparison over a field.

Evidence. SchemeAndStackFoundations Layer 5 on main, "Conventions of this layer": schemes locally of finite type over
one fixed field `k`.

## RT-WeakFactorizationOfBirationalMaps~1a/C05 (small correction) — applied

Downstream consumers: "The destackification Part II proposed by WeightedBlowUps (weak factorization of orbifolds) is a
consumer of 8.4 …" → "Weak factorization of orbifolds, which joins 8.4 and the stack form named below to the
destackification that WeightedBlowUps proposes as its Part II, is a consumer that no roadmap states."

Evidence. At its open head, WeightedBlowUps' Part II is "smooth stacky blow-up sequences, standard pairs,
divisorialification and functorial destackification", and the roadmap excludes "birational cobordisms and weak
factorization". A `roadmaps grep` for weak factorization of orbifolds or stacks finds only the Bergh–Rydh title, in two
reference lists.

## RT-WeakFactorizationOfBirationalMaps~1a/C06 (small correction) — applied

6.1, third Check: the unwitnessed "a cobordism with … a point flowing from F to F has the loop `F ≺ F`" → the second
half, computed. On the cobordisms of 6.2 a non-fixed x has its limits in `P(E_{b_min(x)})` (at 0) and `P(E_{b_max(x)})`
(at ∞). So `F ≺ F′` gives `χ(F) < χ(F′)`, which fails for the inverse action.

Evidence. akmw2002 Definitions 2.1.4 and 2.1.6 (lines 784–796) name the loop and the cycle but give no example. I
found no short explicit non-collapsible witness. The reviewer's second option is therefore taken, and the Check now
pins the orientation of ≺.

## RT-WeakFactorizationOfBirationalMaps~1a/N01 (format note) — applied

7.2: "a proper toroidal birational map (ToroidalEmbeddings §4.5)" → "a toroidal birational map (ToroidalEmbeddings §4.5;
the properness that Abramovich–Karu–Matsuki–Włodarczyk ask of it follows for varieties, as noted there)". The same word
is dropped from the Summary's headline. ToroidalEmbeddings §4.5 (open head) defines "toroidal birational map" and
notes the properness. 7.2's route uses only the toroidal scheme Z.

## RT-WeakFactorizationOfBirationalMaps~1a/N02 (format note) — applied

Scope, "Not treated": "toroidalization of morphisms and semistable reduction (ToroidalSemistableReduction)" →
"toroidalization of morphisms (AdicCoefficientsAndComparisonsPartII §6.1) and its classical forms with semistable
reduction (ToroidalSemistableReduction)". This is the split that ToroidalSemistableReduction's design README draws in
its §8.1 ("Toroidalization of morphisms is AdicCoefficientsAndComparisonsPartII §6.1"). §6.1 on main is the P-altered
desingularization of morphisms.

## RT-WeakFactorizationOfBirationalMaps~1a/N03, RT-WeakFactorizationOfBirationalMaps~1b/N01 (format note) — applied

6.4: "the singular locus of `B_I`, which lies over `P((E_I)₁)`" → "which lies in `B_I ∩ P((E_I)₁)`, the complement of
the regular `(B_I)^{ss}_0 ∪ (B_I)^{ss}_2` (6.3)". Computation: `ss_0 = B ∖ P(E₁ ⊕ E₂)` and `ss_2 = B ∖ P(E₀ ⊕ E₁)`, so
the complement of their union is `B ∩ P(E₁)`.

## RT-WeakFactorizationOfBirationalMaps~1b/C01 (small correction) — applied

Plan `gaps`, `needs` only. functorial-resolution-of-pairs gains "projective birational, X′ regular, preimage of Z
snc, projectively the identity outside Z ∪ Sing(X)". The principalization gap gains "centres over D ∪ V(I), ending with
I invertible" and tori. The Kato gap gains its hypotheses and both cases. Each matches its README contract; the README
is unchanged.

## RT-WeakFactorizationOfBirationalMaps~1b/C02 (small correction) — applied

Contract (SchemeAndStackFoundations §4.12) → "`modification_domination`, used in 8.5 with the open prescribed …: for
every open U of a Noetherian integral scheme over which a modification is an isomorphism, the modification is dominated
by a U-admissible blow-up". The 8.5 route adds "with the open prescribed: `Γ → X₂` is an isomorphism over φ(U), and
`Z₂ → X₁` over U".

Evidence. The Stacks lemma that §4.12 cites as More on Flatness Lemma 31.4 (081T) is used in the Stacks proof of
Lemma 0AHI for a proper f that is an isomorphism over `U = X ∖ T` (`stacks` line 465), with U prescribed. I checked
`Z₂ → X₁` is an isomorphism over U: `Γ_U = Γ_{φ(U)}`, since both map isomorphically onto φ(U).

## RT-WeakFactorizationOfBirationalMaps~1b/N02 (format note) — disputed

The note says Abramovich–Karu–Matsuki–Włodarczyk, Lemma 2.4.1 proves only "χ strictly increasing ⇒ collapsible". The
lemma states both directions. akmw2002 lines 905–907: after the forward direction, "Conversely, suppose B is
collapsible. Then there exists a strictly increasing function χ." 6.1's equivalence is therefore the source's own
statement, and "the converse is elementary" would misattribute it. No edit.

## RT-WeakFactorizationOfBirationalMaps~1b/N03 (format note) — applied

6.2: the closing clauses, which followed abramovich-temkin2019 lines 986–990, are reworded and reordered: "Such a B is
*regular* when it is a regular scheme on which `D_B` … is a strict normal crossings divisor, and it *respects* U
when … has U in its image; this is so as soon as the ideal blown up … restricts to `O`".

## Checks

- **Elaboration.** `lake env lean packages/WeakFactorizationOfBirationalMaps/Suggested.lean`, run from the content
  checkout, exits 0. Its only message is `143:8: warning: declaration uses 'sorry'` (`exists_weakFactorization`).
  `Suggested.lean` is unchanged.
- **`#check` comparison.** One scratch file holds the module plus `#check @…` for all five declarations, elaborated once.
  `IsProperBirational`, `IsBlowupAlongRegularCentre`, `WeakFactorization` and `WeakFactorization.IsProjectivityIndex`
  are as in `signatures.md`. `exists_weakFactorization` carries `IsRegular`, `IsNoetherian` and `IsSeparated` for both
  schemes, the two quasi-excellence hypotheses on affine opens, the two `CharZero` residue-field hypotheses, `φ` and
  `IsProperBirational φ`. This is README 8.5 with `U` the source of `φ`. Nothing changed.
- **Dependency check** (the brief's command):

      depcheck: 50 roadmaps, 205 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The unedited README gives the same line. The reviewers' "49 roadmaps,
  198 edges" reflects an older corpus. The new citations (AdicCoefficientsAndComparisonsPartII §§0.6, 6.1) point to a
  roadmap on main that is already a supplier.
- **Scratch gate.** The package's README, `Suggested.lean` and `metadata.toml` were placed in a scratch git repo, with
  the base commit holding the unedited files and `--base HEAD~1`. Result: every count 0, `OK`.
- **Resolver.** `roadmaps resolve` on the edited README finds no cross-roadmap citation and no Lean name missing.
  The brief's lead `WeakFactorization.IsProjectivityIndex` is declared in `Suggested.lean` (the `#check` above).
- **Ownership.** No new construction is owned here. U-admissible blow-ups now cite their owner on main
  (AdicCoefficientsAndComparisonsPartII §0.6) instead of being attributed to §4.12. Ownership against the open pull
  requests listed in the brief was checked for the one object this round touches across roadmaps, weak factorization of
  orbifolds (C05): no open roadmap states it.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result, change |
|---|---|---|---|
| 0.2 U-admissible blow-up | U = X; U = ∅ on `X ⊔ C`; Noetherian X | U = X: only centre ∅, the identity. U = ∅: zero ideal on C allowed, blow-up X (C dropped). Noetherian: opens quasi-compact, coherent = finite type, so it agrees with AdicCoefficientsAndComparisonsPartII §0.6 | holds; definition owned there |
| 0.3 Check, `V(y − x²)` | `D = V(xy)`; `D = V(y)`; origin; `V(x)` | `V(xy)`: parameters `xe, ye′`, `V(xe) = V(x) ≠ Z`, `V(ye′) = V(y) ≠ Z`: fails. `V(y)`: `y − x²` and y both have class ȳ in `m/m²`, dependent: fails. Origin `= V(xe, ye′)`, `V(x) = V(xe)`: hold | as stated |
| 6.1 Check (orientation of ≺) | `B_I`, `I = (x, y)` on `𝔸²` (6.3); inverse action | fixed: X₁ (χ 0), F = `[0:0:1]` of the exceptional plane `[x:y:s]` (χ 1), X₂ (χ 2). `t·[x:y:s] = [x:y:ts]`: limits `[x:y:0] ∈ X₁` and F, so `X₁ ≺ F`. `(0,0,s)`: limits F and X₂, so `F ≺ X₂`. General points `X₁ ≺ X₂`. Inverse action: every relation reversed, χ decreasing | holds |
| 6.2 regular and respects U (reworded) | `I = O`, `D₂ = ∅`, X₂ regular | `B = ℙ¹_{X₂}`, `B° = 𝔾_{m,X₂}` with quotient X₂ ⊇ U: respects U. B regular, `D_B = ∅` is snc: regular | content unchanged |
| 6.3 comparison with §5.5 | `X₂ = 𝔸²_k`; `X₂ = Spec ℤ_p[x]` | `𝔸²_k`: `Bl_{0×{0}}(𝔸² × ℙ¹)` minus the strict transform of `𝔸² × {0}` is §5.5's `Bl_{X×{∞}}(Y × ℙ¹)` minus the strict transform of `Y × {∞}` under `0 ↔ ∞`. `ℤ_p[x]`: §5.5 states nothing, 6.3 still builds `B_I` | comparison only; Needs drop §5.5 |
| 6.4 singular locus | `I = (x, y)` on `𝔸²`; `I = (x, y²)` (outside `Bl_rs`) | `(x, y)`: `B_I` regular, singular locus ∅ ⊆ `P(E₁)`. `(x, y²)`: X₁ has `y² = xb`, singular, and `ss_0` (over X₁) is singular, so regularity of X₁ (an object of `Bl_rs`) is needed | holds for objects of `Bl_rs` |
| 7.2 without "proper" | Cremona with toric boundary; varieties | Cremona: Z = blow-up of three points, toroidal modifications to both. Varieties: `(p₁, p₂) : Z → X₁ × X₂` proper with image Γ, so `Γ → X_i` proper. Route uses only Z | holds |
| 7.3 `TorFact_rs` via 0.4 | blow-up of the origin of `(𝔸², V(xy))`; `xy = π` over a DVR | `J = (x, y)`, `D₂ = V(xy)` snc, open `U_{X₂}`, `l = 1`, `V₀ = Bl₀𝔸²` (normal, so normalized = ordinary), `J₁ = O`, centre the 0-dimensional stratum. DVR: no quasi-excellence used | holds |
| 8.5 domination with U prescribed | Cremona; general route | Cremona: Γ → X₂ is the blow-up of the three points, iso over φ(U), so `Z₂ = Γ`, `Z₁ = Z₂`. General: `Γ_U = Γ_{φ(U)} ≅ φ(U)`, so `Z₂ → X₁` is iso over U | holds |
| Downstream consumers, orbifolds | `roadmaps grep` over main and 403 open heads | only two reference-list titles (WeightedBlowUps, WeightedResolutionCharacteristicZero) | "no roadmap states" holds |
| Plan `needs` (b/C01) | each gap against its README contract | resolution: projective, regular, snc, identity off `Z ∪ Sing(X)`, regular and toroidal-chart compatibility, nc pairs: all present. Principalization: centres over `D ∪ V(I)`, invertible end, `𝔾_a^k` and tori: present. Kato: hypotheses and both cases: present | agrees |

## For the maintainer

- `design/plan.json` target 7.2 still says "A proper toroidal birational map" in its `statement` and hypotheses. This
  round may edit only the plan's `gaps` list, so it differs from the README by that one word. The word is harmless:
  for varieties properness follows (ToroidalEmbeddings §4.5).
- Pass b asks the author whether the published Abramovich–Temkin 2019 (Algebra Number Theory 13) already corrects
  the chamber charts of §§5.3.4–5.3.6. Only arXiv v1 is held, and the README cites arXiv numbering throughout. This
  round did not check the published text.
- No name that other roadmaps cite changed. The citation of SchemeAndStackFoundations §4.12 now asks only for
  `modification_domination` with the open prescribed. The definition of U-admissible blow-ups is cited from
  AdicCoefficientsAndComparisonsPartII §0.6.
