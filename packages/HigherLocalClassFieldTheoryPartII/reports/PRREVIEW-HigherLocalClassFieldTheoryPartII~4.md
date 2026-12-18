# Review of HigherLocalClassFieldTheoryPartII (pull request #1813 at 0904e7f)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the degree-one statement of `Suggested.lean` is now a single existence theorem, `exists_katoHp_zero_equiv`, with no `sorry`-bodied data, and the README's Check of §0.1 names it. One format note is carried (the imports of the Lean file), not blocking. The two points for the human reviewers stand as before.

## N01 — `Suggested.lean` imports all of Mathlib and the `Suggested` module of HigherLocalClassFieldTheory (for `IsHigherLocalField`), so `nonempty_katoHp_top_equiv` is tested against another roadmap's file and not against the pins alone. The module docstring says so; the project's form asks for Mathlib and `TauCeti.*` modules only. Options as before: name that headline in the docstring as waiting for the predicate, or state it over pinned carriers.

## Previous findings

- R01 — repaired: `theorem exists_katoHp_zero_equiv : ∃ e : KatoHp p i 0 k ≃+ TruncatedWittVector p i k ⧸ (TauCeti.truncatedArtinSchreierWitt p i k).range, ∀ w, e (mk (katoTmul w Fin.elim0)) = mk w`; the two earlier declarations are gone.
- N01 — not repaired: carried as N01 (format only).
- N02 — repaired: second Check of §0.1 now reads "through `[w] ↦ w` (`exists_katoHp_zero_equiv` in `Suggested.lean`)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `exists_katoHp_zero_equiv` (§0.1, second Check) | `r = 0` general; `i = 0`; `k = 𝔽_p`, `i = 1`; `k = 𝔽_4`, `i = 1` | families 1, 2 need an index in `Fin 0`: empty; family 3 is `truncate i (Fw − w) ⊗ 1`; pinned `℘_i = map(frob) − id`, range `= truncate(F − 1)W` since truncation is onto; `i = 0`: both `0`; `𝔽_p`: `℘ = 0`, both `ℤ/p`; `𝔽_4`: `℘` has kernel `𝔽_2`, both of order 2 | true; map pinned on generators `w ⊗ 1`, so `e` unique | none |
| §0.1 Check text against the Lean statement | `[w]` with `q = 1` | README: class of `w` with no unit factor `↦ w` in `W_i(k)/(F − 1)W_i(k)`; Lean: `mk (katoTmul w Fin.elim0) ↦ mk w`; same map | agree | none |

The rows for the untouched statements stand as in the previous review, of `d1d9cf1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ProfiniteCohomology Layer 10 | yes | yes | continuous cohomology in all degrees; `*Needs:*` line untouched by the change |
| 0.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | finite Tate twists |
| 0.1 | SchemeAndStackFoundations §2.15 | yes | yes | étale cohomology of fields |
| 0.1 (Lean docstring) | FunctionFieldArithmetic §3.1 | yes | yes | Artin–Schreier–Witt characters; cited for what is not restated |

- Source locators checked against the text: 0; the change adds or alters no locator, and none of the seeded sections is touched by it.
- Library declarations opened at the pin: `TauCeti.truncatedArtinSchreierWitt`, `TauCeti.truncatedArtinSchreierWitt_apply`, `TauCeti.truncatedArtinSchreierWitt_wittVector_truncate` (TauCeti/RingTheory/WittVector/ArtinSchreier/Quotient.lean).
- Cross-roadmap citations resolved: 4 rows above.
- Dependency check: `depcheck: 41 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: `sorry` the only warning (3 theorems, lines 72, 81, 88). `#check @exists_katoHp_zero_equiv` gives `∀ (p : ℕ) [Fact p.Prime] (i : ℕ) (k : Type) [Field k] [CharP k p], ∃ e, ∀ w, e ↑(katoTmul w Fin.elim0) = ↑w`: every binder the statement needs is present. One-tactic probe: `simp` makes no progress on it; not padding.
- Automatic checks: two failed. The import of a roadmap module is N01; the other is set aside below.
- Pull request text: the Part II "Lean" paragraph ("its degree-one identification with Tau Ceti's Artin–Schreier–Witt cokernel `W_i(k)/℘W_i(k)`") and "compile … with only `sorry` warnings" hold at this head; no correction.
- No layer, section, target or source was added, removed or reordered; the overlap facts list nothing for this roadmap.

Overlap check: read LocalExplicitReciprocity, QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII (main) and K2SymbolsBrauerPartII, KTheoryFiniteLocalFields (open and main); Kato's group in characteristic two is QuadraticFormInvariantsPartII §3.1's, cited in §0.3; the Artin–Schreier–Witt character isomorphism is FunctionFieldArithmetic's, cited in §0.3 and not restated in Lean; Kato's norm is K2SymbolsBrauer §10.24's; nothing else shared. The change bears on none of these.

Source independence: changed passages only; the 2 changed passages (the second Check of §0.1 and the docstring of `exists_katoHp_zero_equiv`) describe the roadmap's own Lean statement and a pinned operator and have no counterpart in a source, so 0 were compared with sources this round; largest share Kato 2000, 33 of 62 source mentions; the arrangement was not compared again, no layer having changed.

Research link: Layers 0–2 are Kato's class field theory of higher local fields (Kato 1979–1982), Layers 3–5 his existence theorem and duality (Kato 2000, Theorems 1–3); the pull request names higher-dimensional anabelian geometry of local fields as the consumer. Rests on the README's references and on Kato 2000 and Kurihara 2000 as read.

Scope: mainstream mathematics — number theory; headlines in Kato, J. Fac. Sci. Univ. Tokyo 26–29 (1979–1982), and Kato and Kurihara, Geometry & Topology Monographs 3 (2000), venue read on the volume's pages; Bloch–Kato, Publ. Math. IHÉS 63 (1986), read on its Numdam copy. No cited work is the pull request author's. The diff adds only repairs.

## Not verifiable

- Kato 1980 (§1, §2.2, §3, p. 669) and Kato 1982 (§1, Theorem 3, Lemma 2): not read; untouched by the change.
- Graham 1972 Lemma 6, Deligne 1966, Serre *Local Fields* V §3 and XII §3: not opened; untouched by the change.
- The sign in "`{χ, a}` goes to the class of the cyclic algebra `(χ, a)`" under `brauerGroupEquivBr` (§0.3): not computed.

Automatic checks set aside as false positives: the report of TeX syntax outside code at lines 378–379 of the README, where one code span runs over a line break and was read as pieces of plain text.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Sections 3.2, 3.3, 3.5, 3.6, 4.1–4.4, 5.2, 5.3 of `TauCetiRoadmap/HigherLocalClassFieldTheoryPartII/README.md` pair in order with §§1.1, 1.2, 2, 3, 4.1, 4.2, 5.1, 5.2 of Kato 2000, the only source for these results; the dependency lines force the order.
- **Not tested.** Kato 1980 and Kato 1982, cited for §§0.3, 0.4, 1.1, 1.2, 1.4, 2.2, 2.3, were not read; wording and statements were compared only with Kato 2000, Kurihara 2000 and Bloch–Kato 1986.
