### 1.33 Good moduli spaces

Let `φ : X → Y` be a quasi-compact quasi-separated morphism (§1.20) from an algebraic stack `X`
with quasi-compact separated diagonal to a quasi-separated algebraic space `Y`, viewed as a stack
by `StackInGroupoids.ofSheaf` (§1.18). These are the conventions of the source (Alper 2013, §2,
p. 2353). Define *Stacks.IsGoodModuliSpace* `φ`: `φ` is cohomologically affine (§1.22a), and the
unit `O_Y → φ_* O_X` of §1.22's *QCoh.pushforward* is an isomorphism (Alper 2013, Definition 4.1,
p. 2362). Over a base scheme `S`, prove for a good moduli space `φ`:

- *IsGoodModuliSpace.surjective* and *.universallyClosed*: `φ` is surjective and universally closed
  in the sense of §1.20;
- *IsGoodModuliSpace.points_bijective*: for an algebraically closed field `k` over `S`, the
  relation `x₁ ∼ x₂` on isomorphism classes of `k`-points of `X`, defined by "the closures of `x₁`
  and `x₂` in `|X ×_S Spec k|` meet", is an equivalence relation, and `φ` induces a bijection from
  its classes onto `Y(k)`;
- *IsGoodModuliSpace.isLocallyNoetherian* and *.pushforward_coherent*: if `X` is locally
  Noetherian, so is `Y`, and `φ_*` carries coherent modules to coherent modules (Alper 2013,
  Theorem 4.16 (i), (ii), (iv), (x), pp. 2367–2368);
- *IsGoodModuliSpace.universal*: if `X` is locally Noetherian, every morphism from `X` to an
  algebraic space factors uniquely through `φ` (Alper 2013, Theorem 6.6, p. 2375).

These four rest on that source and are not derived here. Prove also
*IsGoodModuliSpace.affineQuotient*: for a commutative ring `R`, a linearly reductive group scheme
`G` over `Spec R` (§1.22a's *Groups.IsLinearlyReductive*) and an action of `G` on an affine scheme
`Spec A` over `R`, the morphism `φ : [Spec A/G] → Spec A^G` (§1.21) is a good moduli space. Here
`A^G = Γ([Spec A/G], O)` is the ring of invariants. Route: §1.22a's quotient Check makes
`q : [Spec A/G] → Spec R` cohomologically affine. `q` factors as `φ` followed by the affine
`a : Spec A^G → Spec R`, which is separated, so `φ` is quasi-compact and quasi-separated. The
diagonal of `[Spec A/G]` becomes `G × Spec A → Spec A ×_R Spec A` after base change, a morphism of
affine schemes. `a_*` is restriction of scalars from `A^G`-modules to `R`-modules, which is exact
and reflects epimorphisms and isomorphisms. So `φ_*` is exact because `a_* φ_* = q_*` is. Applied to
`O_{Spec A^G} → φ_* O`, `a_*` gives the identity of `A^G` (Alper 2013, Example 12.9,
pp. 2394–2395).

*Needs:* §1.18–§1.21, §1.22, §1.22a; §1.23 (for the Checks).

**Checks.**
- For `𝔾_m` scaling `𝔸¹_k` with weight one, `[𝔸¹_k/𝔾_m] → Spec k` is a good moduli space by
  *affineQuotient*, since `k[x]^{𝔾_m} = k` and `𝔾_m` is linearly reductive (§1.22a). Its two
  `k`-points, the origin and the open orbit, are identified by *points_bijective*, because the
  closure of the open orbit contains the origin.
- For `𝔾_m` acting on `ℙ¹_k` by `t·[x : y] = [tx : y]`, the unit `k → Γ([ℙ¹_k/𝔾_m], O) = k` is an
  isomorphism, but `[ℙ¹_k/𝔾_m] → Spec k` is not a good moduli space. The fixed points `0` and `∞`
  are closed and distinct, and both lie in the closure of the open orbit. So the relation of
  *points_bijective* is not transitive (Alper 2013, Examples 8.2 and 8.4, p. 2380).
- The coarse space `ρ` of a tame stack (§1.23) is a good moduli space (Alper 2013, Remark 4.2,
  p. 2362). Over `𝔽_p`, `B(ℤ/p) → Spec 𝔽_p` is not a good moduli space although its unit is an
  isomorphism: it is not cohomologically affine (§1.22a). `Bμ_p → Spec 𝔽_p` is a good moduli space.
