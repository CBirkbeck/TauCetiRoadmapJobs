### E5:presentability.8 Spectra as an idempotent algebra of PrL

**Stabilization as a tensor product** (*spectraIdempotent*, *spectraModules_equiv_stable*). Prove that for presentable C, with `C_∗` its pointed objects, there is an equivalence `C ⊗ Sp ≃ Sp(C_∗)` (*presentableTensor*, *stabilization*), under which the functor `C ≃ C ⊗ Spaces → C ⊗ Sp` induced by `Σ^∞_+ : Spaces → Sp` is `Σ^∞_+ : C → Sp(C_∗)`, adding a disjoint base point and then applying `Σ^∞`; in particular `C ⊗ Sp` is stable (HA Example 4.8.1.23, p. 715). Prove that `Sp`, with the unit `Σ^∞_+ : Spaces → Sp`, is an idempotent object of *PrL*: the map `Sp ≃ Sp ⊗ Spaces → Sp ⊗ Sp` it induces is an equivalence. Prove that `Sp` is a commutative algebra of *PrL* (its role as the unit of the tensor product of stable presentable ∞-categories being Section E5:presentability.2), and that the forgetful functor from `Sp`-modules in *PrL* (*leftModuleObjects*) to *PrL* is fully faithful with essential image the stable presentable ∞-categories: a presentable C admits an `Sp`-module structure exactly when it is stable, the structure is then unique up to contractible choice, and every colimit-preserving functor between stable presentable ∞-categories is `Sp`-linear (HA Proposition 4.8.2.18, p. 722).

Provide *spectraIdempotent* and *spectraModules_equiv_stable*.

**Checks.**

- The multiplication `Sp ⊗ Sp → Sp` is an equivalence, as idempotence requires; the equivalence `Sp ⊗ Sp ≃ Sp` itself is an instance of `Sp ⊗ C ≃ C` (Section E5:presentability.2, Checks).
- `Δ[0] ⊗ Sp ≃ Δ[0]`, the zero category being stable, and `Spaces ⊗ Sp ≃ Sp`.
- `Spaces` is not in the essential image: it is not stable, having no zero object, since its initial object `∅` and its terminal object `∗` differ. So the unit `Spaces → Sp` is not an equivalence, although `Sp` is idempotent.

*Needs:* *PrL*; *presentableTensor*; *presentableTensorUniversal*; *spectra*; *stabilization*; *sigmaInfinity*; *commutativeAlgebras*; *leftModuleObjects*.
