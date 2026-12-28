### A3.14 Line bundles with trivial pullback along an isogeny

Prove isogenyPullbackCharacters. Let `f : A → B` be an isogeny of abelian schemes over a scheme `S` with
kernel `H` (A3.1). The rigidified line bundles `M` on `B` whose pullback `f^*M` is trivial as a
rigidified line bundle correspond bijectively and additively to the characters `χ : H → 𝔾_m`: the
rigidified trivialisation of `f^*M` is unique, the sections of `M` over an open `V ⊆ B` are then the
functions `F` on `f^(−1)(V)` with `F(v + h) = χ(h)·F(v)`, and the character `χ` so defined depends on
nothing else; conversely a character `χ` descends the trivial bundle along the `H`-torsor `f`, with
descent datum `χ` on `H ×_S A ≅ A ×_B A`. Every such `M` is a point of `ker f^∨`, and on these points the
correspondence is the isomorphism `β : ker f^∨ ≅ H^D` of A3.5 with its fibre-coordinate convention. The
proof: `f`, finite locally free and surjective, is an fpqc covering and an `H`-torsor in the sense of
SchemeAndStackFoundations §1.15, with `A ×_B A ≅ H ×_S A` (A3.1); a descent datum on `O_A` along `f` is a
unit on `H ×_S A` satisfying the cocycle condition; by A0.3 (1) for the abelian scheme `H ×_S A` over `H`
that unit is pulled back from `H`, and the cocycle condition makes it a character; descent data on
quasi-coherent modules along `f` are effective and morphisms descend (SchemeAndStackFoundations §1.1,
`qcoh_fpqc_descent`), the module descended from `O_A` is invertible, local freeness of rank one
descending along fpqc coverings (AlgebraicModuliForArithmeticGeometry §3.1, `finiteLocallyFreeDescent`),
and it is rigidified along the zero section `f ∘ e_A` of `B`; two rigidified trivialisations of `f^*M`
differ by a unit of `A` equal to `1` along zero, hence by `1` (A0.3 (1)). A rigidified `M` with `f^*M`
trivial is determined by its descent datum, morphisms descending, and every character is `β` of a point
of `ker f^∨` (A3.5), so every such `M` is that point.
*Needs:* A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1.

**Checks.**

- For `f = id`, `H = 0` and only the trivial bundle occurs.
- For `f = [2]` on an elliptic curve `E` over an algebraically closed field of characteristic `≠ 2`, the
  four characters of `E[2]` correspond to the four bundles `O([t] − [0])`, `t ∈ E[2]`, each with
  `[2]^*O([t] − [0])` trivial.
- Characters see nilpotents: for the relative Frobenius `F : E → E^(p)` of a supersingular elliptic curve
  over a field `k` of characteristic `p`, `H = α_p` has only the trivial character over `k`, while over
  `k[t]/(t²)` the character `h ↦ 1 + th` is nontrivial, so a nontrivial line bundle on `E^(p)` over
  `k[t]/(t²)` becomes trivial on `E`.
