### 6.16 The localization description over a Dedekind scheme of finite type over `ℤ`

Let `B` be an integral regular scheme of dimension one and of finite type over `ℤ`, with function field
`K` and generic point `η : Spec K → B`, and let `A` be a commutative group scheme locally of finite
presentation over `K`, with `H¹` the étale cohomology of the sheaf of points of `A`. For a closed point
`v` of `B` write `O_v` for the local ring, `κ(v)` for the residue field, `O^h_v` and `Ô_v` for the
henselization and the completion, and `K^h_v`, `K_v` for their fraction fields. Prove that
`H¹(B, η_*A) → H¹(Spec K, A)` is injective and maps the classes trivial at every `Spec κ(v)`, `v` a
closed point of `B`, bijectively onto the classes trivial over every completion `K_v`; the same holds
with the henselizations `K^h_v`. For `A` smooth, as for an abelian variety, the groups over `K`, `K_v`
and `K^h_v` are also the fppf groups of 6.4b by the smooth-group comparison it names; for `B` an open
subscheme of `Spec 𝒪_F` and `A` an abelian variety, the second group is the kernel `L_B(A)` of 6.4b.
Neither smoothness nor separatedness of `A` enters. Route: injectivity, and exactness against the Leray
edge into `H⁰(B, R¹η_*A)`, are the five-term sequence (SchemeAndStackFoundations §2.2). The stalk of
`R¹η_*A` at a geometric point over `v` is `H¹(K^sh_v, A)`, `K^sh_v` the fraction field of the strict
henselization `O^sh_v` (a discrete valuation ring with the uniformiser `ϖ` of `O_v`, so
`O^sh_v ⊗_(O_v) K = O^sh_v[1/ϖ] = K^sh_v`), and it is `0` at the generic geometric point
(SchemeAndStackFoundations §2.15, `etale_cohomology_limits`). If `y ∈ H¹(B, η_*A)` with image `x` is
trivial at `Spec κ(v)`, it is trivial on `Spec O^h_v` (SchemeAndStackFoundations §2.27), so `x` is
trivial over `K^h_v` and over `K_v`. The map `H¹(K^h_v, A) → H¹(K_v, A)` is injective: `O^h_v → Ô_v`
is regular (SchemeAndStackFoundations §0.31, with §0.13), so `Ô_v` is a filtered colimit of smooth
`O^h_v`-algebras `C` (SchemeAndStackFoundations §0.15); a class dying over `K_v` dies over some
`C[1/ϖ]` (`etale_cohomology_limits`), and `C → Ô_v → κ(v)` lifts to a section `C → O^h_v`
(SchemeAndStackFoundations §0.14), along which the class is the pullback of its restriction to
`C[1/ϖ]`. So if `x` is trivial over every `K_v`, it is trivial over every `K^h_v` and `K^sh_v`, its
Leray edge vanishes and `x` comes from `B`; and `y` is then trivial on every `Spec O^h_v`, because `η_*`
commutes with the base change to the limit `Spec O^h_v` of étale neighbourhoods and
`H¹(O^h_v, j_*A) → H¹(K^h_v, A)` is injective (SchemeAndStackFoundations §2.2) for
`j : Spec K^h_v → Spec O^h_v`. Sources: Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and
(5.5.1), pp. 201–202; I, Remark 3.10, p. 47; III, Proposition 9.2, pp. 295–296. *Needs:* 6.4b;
SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 and 2.27.

**Checks.**

- For `A = 0` all groups vanish.
- For `A = 𝔾_m`, `H¹(B, η_*𝔾_m) = 0` and `H¹(Spec K, 𝔾_m) = 0`.
- For `B` a smooth projective curve over a finite field `k` of odd characteristic, `A = ℤ/2` and the
  class pulled back from the quadratic extension of `k`, the pullback to `Spec κ(v)` is nonzero exactly
  when `[κ(v) : k]` is odd, and so is its restriction to `K_v`, the unramified quadratic extension of
  `K_v`, as the bijection requires.
