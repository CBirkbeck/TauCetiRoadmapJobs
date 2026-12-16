# Review of DrinfeldAssociatorsAndQuantization (pull request #6420 at 337296f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no finding, and its two small corrections are both repaired at this head: 1.3 now fixes the coproduct, counit and antipode of `U_h(𝔤)`, 4.3 states the comparison with the generic algebra as an algebra map intertwining the generic coproduct with the opposite formal one, and the Jimbo references are separated. The new formulas were recomputed (antipode axioms, compatibility of the coproduct with `[E_i,F_j]`, the opposite-coproduct and inverse-antipode identities against the supplier's conventions) and hold. One small correction remains, on the pull request's description; nothing is left for a human to decide.

## C01 — The description does not state the change of 4.3 and still calls `9f3eea2` the current head

The description says "At current head 9f3eea257ff20be9c7ed88657ed4aa36a9a0840d, the complete CI succeeded", and a later paragraph calls `337296f` the current head; only the second is true. Its account of the repairs ("the generic comparison is injective with its positive-rank non-surjectivity and rank-zero exception") also leaves out what this head changes: 1.3 fixes the source's coproduct `Δ(E_i)=E_i⊗K_i+1⊗E_i`, and 4.3 no longer claims a Hopf homomorphism but an algebra map compatible with the opposite formal coproduct and the inverse antipode, with tensor compatibility of restricted modules only through the flip.

Text that would be right: replace "At current head 9f3eea2…" by "At head 9f3eea2…", and add a sentence such as "Section 1.3 fixes the Etingof–Kazhdan coproduct, counit and antipode; the comparison of 4.3 is an injective algebra map intertwining the generic coproduct with the opposite formal coproduct (and the generic antipode with the inverse formal one); the Jimbo 1985 paper is cited on its own, apart from the 1986 paper that Etingof–Kazhdan VI cites."

## Previous findings

The previous report (of `9f3eea2`) had no finding; its small corrections at this head:

- C01 — repaired: "Choose the source convention … Δ(E_i)=E_i⊗K_i+1⊗E_i, Δ(F_i)=F_i⊗1+K_i⁻¹⊗F_i"; 4.3: "Prove j∘(f⊗f)∘Δ_generic=Δ_formal^op∘f, ε_formal∘f=ε_generic and f∘S_generic=S_formal⁻¹∘f", with `E_i↦E_i`, `F_i↦F_i`.
- C02 — repaired: "Drinfeld, Quantum groups, Example 6.2, as cited by EK VI Theorem 3.7, and Jimbo (1985) for the full presentation … EK VI’s Jimbo reference is the different 1986 paper listed below."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 antipode on `E_i` | `m(S⊗1)Δ(E)`, `m(1⊗S)Δ(E)` with `S(E)=−EK⁻¹` | `−EK⁻¹K+E = 0`; `EK⁻¹−EK⁻¹ = 0`; both equal `ε(E)=0` | true | none |
| 1.3 antipode on `F_i` | `S(F)=−KF`, `S(K⁻¹)=K` | `−KF+KF = 0`; `F−K⁻¹KF = 0`; both equal `ε(F)=0` | true | none |
| 1.3 `Δ` respects `[E_i,F_j]` | `i=j` and `i≠j` | cross term `EK_j⁻¹⊗K_iF − K_j⁻¹E⊗FK_i`: factors `q^(−(α_i,α_j))·q^((α_i,α_j)) = 1`, cancels; rest `(K⊗K−K⁻¹⊗K⁻¹)/(q_i−q_i⁻¹)` for `i=j`, 0 otherwise | true | none |
| 1.3 `Δ(K_i)`, `S(K_i)`, `ε(K_i)` | `K_i=exp(d_i hH_i/2)`, `H_i` primitive, `S(H_i)=−H_i`, `ε(H_i)=0` | `exp(a⊗1+1⊗a)=K⊗K`; `exp(−a)=K⁻¹`; `exp(0)=1` | consistent with the stated values | none |
| 4.3 coproduct identity | supplier `Δ(E)=E⊗1+K⊗E`, `Δ(F)=F⊗K⁻¹+1⊗F` | `Δ_formal^op(E)=K⊗E+E⊗1`; `Δ_formal^op(F)=1⊗F+F⊗K⁻¹`; equal to the images | true | none |
| 4.3 antipode identity | supplier `S(E)=−K⁻¹E`, `S(F)=−FK` | `S_formal(K⁻¹E)=−EK⁻¹·K=−E`, so `S_formal⁻¹(E)=−K⁻¹E`; `S_formal(FK)=K⁻¹·(−KF)=−F`, so `S_formal⁻¹(F)=−FK` | true; `S_formal` itself fails (`−EK⁻¹ ≠ −K⁻¹E`, ratio `q_i²`) | none |
| 4.3 tensor order of restricted modules | `V`, `W` formal modules, `x` generic | `x` acts on `V⊗W` by `Δ_formal^op(f(x))`, i.e. as on `W⊗V` conjugated by the flip | restriction reverses tensor order, as stated | none |
| 4.3 target of `j` | `U_h[h⁻¹]⊗_(k((h)))U_h[h⁻¹] → (U_h⊗̂U_h)[h⁻¹]` | `Δ_formal(E)` lies in `U_h⊗̂U_h` (`K_i` is an h-adic series); the algebraic tensor maps in by `h⁻ᵃx⊗h⁻ᵇy ↦ h⁻ᵃ⁻ᵇ(x⊗y)` | well defined | none |
| References, Jimbo | 1985 and 1986 papers | LMP 10 (1985) 63–69, "q-difference analogue of U(𝔤)"; LMP 11 (1986) 247–252, "q-analog of U(gl(N+1))", the one in EK VI's list (previous review) | agree | none |

The rows for statements the change does not touch stand as in the previous review, of `9f3eea2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1 | yes, on main | yes | Conventions fix `Δ(E_i)=E_i⊗1+K_i⊗E_i`, `Δ(F_i)=F_i⊗K_i⁻¹+1⊗F_i`, and that opposite-coproduct sources are transported by the flip; antipode `S(E_i)=−K_i⁻¹E_i`, `S(F_i)=−F_iK_i` in QuantumEnvelopingAlgebras §1.2, whose coproduct that roadmap adopts |
| 4.3 | GenericQuantumGroupTensorCategories §§0.2, 1.1 | yes, on main | yes, as conventions | citation unchanged; 0.2 highest weights, 1.1 braiding `c=τR` with `RΔ=Δ^op R` |

- Source locators checked against the text: none new in this round; the coproduct of Etingof–Kazhdan VI Theorem 3.3 and its Jimbo reference were read in the previous review, and the changed text agrees with what was recorded there.
- Library declarations opened at the pin: none; the change touches no Lean statement and names no library declaration.
- Cross-roadmap citations resolved: 2 (table above), on main, plus the antipode convention in QuantumEnvelopingAlgebras §1.2 on main.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with no error and no warning (two definitions, no theorem, no `sorry`, no `set_option`); nothing to probe with one tactic.
- Headlines: unchanged; the three headline statements remain not statable at the pins and the module docstring names the missing carriers.
- Pull request text: read against this head; one small correction (C01).

Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared.

Source independence: changed passages only: 3 passages compared with 1 source (Etingof–Kazhdan VI, as recorded in the previous review), none shared beyond formulas; largest share Etingof–Kazhdan I, as in the previous review; the change adds, removes and reorders no layer, so the contents comparison stands.

Research link: Layers 1–2 are Drinfeld (1991) and Kohno (1987); Layers 3–4 are Etingof–Kazhdan I, II (1996, 1998), VI (2008 revision), Enriquez–Geer (2007) and Gavarini (2002). EK VI uses the comparison for characters of quantized Kac–Moody algebras. Rests on the README's references and the texts read.

## Not verifiable

- Drinfeld, Quantum groups (ICM 1986), Example 6.2: not read (no legal copy at hand); that Example 6.2 is the presentation rests on the reference in Etingof–Kazhdan VI, Theorem 3.7.
- Jimbo, Letters in Mathematical Physics 10 (1985), 63–69, and 11 (1986), 247–252: not read; that the 1985 paper gives the presentation with `F_i`, `[E_i,F_j]` and the antipode was not checked against its text. The formulas of 1.3 were verified by computation instead.
- The `F_i` coproduct and the antipode of 1.3 are not in Etingof–Kazhdan VI §§3.2–3.3 (Borel part only); they were checked by the Hopf axioms, not against a source.
- Etingof, Gelaki, Nikshych, Ostrik, Tensor Categories; Drinfeld (1991); Kohno (1987); Brochier arXiv v2: not opened in this round, the change does not touch these locators.

## Source issues

- **Misprint** in Etingof–Kazhdan VI at Theorem 3.3, p. 5: the source says the coproduct of a Cartan element `h` is zero; it should be the primitive coproduct `h⊗1+1⊗h`; affects nothing.

## For the human reviewers

- none
