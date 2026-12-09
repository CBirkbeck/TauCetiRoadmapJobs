# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 90b3692)

**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the previous review; this round read the pull request's title and description against the head, and they agree with it: the one small correction of the previous review (TemperleyLieb called an open pull request) is repaired, and every supplier section, headline and `Suggested.lean` declaration the description names is there as described. No finding and no small correction; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel and Ulbrich 1989 are still cited by the work alone, and §§5.2 and 6.2 still name no source.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994. Does Bruguières state this for a noncommutative `L` under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; the passage is unchanged.

## Previous findings

- C01 — repaired: the description now reads "the TemperleyLieb roadmap §8.2 (on main), which owns the strong monoidal forgetful functor to `ModuleCat` and monoidal corestriction for every bialgebra"; TemperleyLieb §8.2 is on main.
- N01 — not repaired: the five works carry no theorem or section number, and §§5.2 and 6.2 name no source (N01 here).

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| Description and §2.6: `B(E)` is the coend of a Temperley–Lieb fiber functor at loop value `tr(Eᵗ E⁻¹)`, and `O(SL_q(2))` is the case matching QuantumGroupsAtRootsOfUnity §10.2 | `E_q = [[0, 1], [−q⁻¹, 0]]`; `E = I_n`; index form `Σ_ij E_ij (E⁻¹)_ij` | `E_q⁻¹ = [[0, −q], [1, 0]]`, `E_qᵗ E_q⁻¹ = diag(−q⁻¹, −q)`, trace `−q − q⁻¹ = −[2]_q`; `I_n`: `n`; `tr(Eᵗ E⁻¹) = Σ_ij E_ji (E⁻¹)_ji` | agrees with §2.6 (`δ_E = −[2]_q`, loop value `n` for `I_n`) and with the supplier's loop value |
| Description and §7.3: Bichon's equivalence under the trace condition | `E = I₃`; `E = E_q` | condition `q² + tr(Eᵗ E⁻¹) q + 1 = 0` is `tr = −(q + q⁻¹)`; `I₃`: `q² + 3q + 1 = 0`; `E_q`: `q² − (q + q⁻¹) q + 1 = 0` identically | description's "matching trace condition" is the README's; consistent |
| Description and §2.5: tensor automorphisms are the points of the abelianization when every object has a dual | `H = k[S₃]`, `char k ≠ 2` and `char k = 2` | algebra maps `k[S₃] → k` are `Hom(S₃, kˣ) = Hom(ℤ/2, kˣ)`: 2, resp. 1; points of `H_ab = k[ℤ/2]`: 2, resp. 1 | both sides equal in each characteristic |
| Description: "the surjectivity criterion is Tau Ceti's `CoalgHom.surjective_iff_forall_exists_mono_epi`" | the declaration at the pin; `f : 0 → D`, `D ≠ 0` | declared in `Finite/Corestrict/Surjective`; `0 → D` not surjective and a nonzero `D`-comodule is no subquotient of a `0`-comodule | cited correctly; not restated in `Suggested.lean` |

The rows for statements this round does not touch stand as in the previous review, of `90b3692`.

- The description against the head: 9 supplier citations resolved (MotivesAndAlgebraicCycles §§5.2, 6.1–6.3, 6.5, 6.6, 6.8; TemperleyLieb §§2.6, 3.1a, 8.2 on main; QuantumGroupsAtRootsOfUnity §10.2 at its open head; ReductiveGroups Layers 0–1, 3; QuantumGroups §0.1, §§6.1–6.2; HopfologicalAlgebra §7.3; PivotalSpherical §8.1; PresentationsOfMonoidalCategories §3.4), each matching the README's supplier contracts.
- The description's list of `Suggested.lean` statements against the file: 12 theorems and the structure `CoquasitriangularStructure`, all named by the description; its list of headlines not statable (base-algebra reconstruction, Radford, Ulbrich and bi-Galois, twisting) equals the module docstring's four bullets.
- The summary block against the README: base-algebra reconstruction by comatrix corings, faithfully flat descent and filtered colimits (§1.0); antipode from one-sided duals, bijectivity from both (§§2.3–2.4); Bichon's equivalence over any field (§7.3). No sentence contradicted.
- Source locators checked this round: 0 (no passage of the folder changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Finite/Corestrict/Surjective`), Mathlib `Monoidal.fromInducedMonoidal` (`CategoryTheory/Monoidal/Transport`), the files `Finite/Preadditive` and `Finite/FiberFunctor`.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12 of them); no `set_option`.
- Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed. Nothing is changed outside the roadmap folder against main.

Overlap check: read TannakianCategories, HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories (open) and TemperleyLieb (main); the scopes of HopfologicalAlgebra and OcneanuRigidity stand as in the earlier reviews. Reconstruction over a base and over `k`, coquasitriangular structures with braided reconstruction (Layer 3), general Yetter–Drinfeld modules (§5.4) and cocycle twists (§4.2): this roadmap, and each of the five open roadmaps cites it for them and restates none (HopfBraidingAndDoubles §1.3 adds only finite-dual and left/right adapters; `CoquasitriangularStructure` is declared in no other `Suggested.lean`). Monoidal forgetful functor and corestriction: TemperleyLieb §8.2. Symmetric fiber functors over a base: TannakianCategories. Nothing owned twice.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share EGNO, 65 of about 139 source mentions; no layer added, removed or reordered, so the contents comparison with EGNO stands: independent. Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4): cited by locator only; the theorem number could not be confirmed against a text.
- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; the flatness statement is unconfirmed (see the question).
- Deligne 1990; Ulbrich 1989; Schauenburg 1996 (read only as restated in Bichon 2003, §3, which the README says).

## Source issues

- none

## For the human reviewers

- none
